import { world, system, ItemStack, GameMode } from "@minecraft/server";
import { ActionFormData, ModalFormData } from "@minecraft/server-ui";

const MAX = 250;
const PAGE = 8;
const CHUNK = 32;
const CHUNKS = 8;

const ITEM_TO_RIG = {
  "lookout:dome_camera": "lookout:dome_rig",
  "lookout:night_camera": "lookout:night_rig",
  "lookout:spy_camera": "lookout:spy_rig"
};
const RIG_TO_ITEM = {
  "lookout:dome_rig": "lookout:dome_camera",
  "lookout:night_rig": "lookout:night_camera",
  "lookout:spy_rig": "lookout:spy_camera"
};
const TYPE_OF = {
  "lookout:dome_camera": "dome",
  "lookout:night_camera": "night",
  "lookout:spy_camera": "spy"
};
const DEFAULT_NAME = {
  dome: "Dome Camera",
  night: "Night Camera",
  spy: "Spy Camera"
};
const PAL_OF = {
  "lookout:call_corn": "lookout:corn",
  "lookout:call_carrot": "lookout:carrot",
  "lookout:call_raddish": "lookout:raddish",
  "lookout:call_potato": "lookout:potato",
  "lookout:call_pea": "lookout:pea",
  "lookout:call_wheat": "lookout:wheat",
  "lookout:call_sunflower": "lookout:sunflower",
  "lookout:call_mini_creeper": "lookout:mini_creeper",
  "lookout:call_mushroom": "lookout:mushroom",
  "lookout:call_wood_potato": "lookout:wood_potato",
  "lookout:call_snowman": "lookout:snowman",
  "lookout:call_sister": "lookout:sister",
  "lookout:call_brother": "lookout:brother"
};
const PAL_NAME = {
  "lookout:corn": "Corn",
  "lookout:carrot": "My Carrot Guy",
  "lookout:raddish": "Raddish",
  "lookout:potato": "Potato",
  "lookout:pea": "Pea",
  "lookout:wheat": "Wheat",
  "lookout:sunflower": "Sunflower",
  "lookout:mini_creeper": "Mini Creeper",
  "lookout:mushroom": "Mushroom Guy",
  "lookout:wood_potato": "Woodlend Potato",
  "lookout:snowman": "SnowMan",
  "lookout:sister": "Sister Elf",
  "lookout:brother": "Brother Elf"
};

const lastUse = new Map();
const sneakWas = new Map();

function cleanName(value) {
  const text = String(value ?? "").replace(/§/g, "").trim().slice(0, 32);
  return text || "Camera";
}

function loadCams() {
  const all = [];
  for (let i = 0; i < CHUNKS; i++) {
    const raw = world.getDynamicProperty(`lookout:c${i}`);
    if (typeof raw !== "string" || !raw.length) continue;
    try {
      const part = JSON.parse(raw);
      if (Array.isArray(part)) all.push(...part);
    } catch (e) {
      // Skip a broken chunk instead of dropping the whole list.
    }
  }
  return all;
}

function saveCams(all) {
  for (let i = 0; i < CHUNKS; i++) {
    const slice = all.slice(i * CHUNK, (i + 1) * CHUNK);
    world.setDynamicProperty(`lookout:c${i}`, slice.length ? JSON.stringify(slice) : "");
  }
}

function nextId() {
  const n = Number(world.getDynamicProperty("lookout:next") ?? 1);
  world.setDynamicProperty("lookout:next", n + 1);
  return String(n);
}

function creativeLock() {
  return world.getDynamicProperty("lookout:creativeLock") === true;
}

function canEdit(player) {
  return !(creativeLock() && player.getGameMode() !== GameMode.creative);
}

function owns(player, cam) {
  return cam.owner === player.name;
}

function canView(player, cam) {
  if (cam.pub) return true;
  if (owns(player, cam)) return true;
  const access = Array.isArray(cam.access) ? cam.access : [];
  return access.some((name) => name.toLowerCase() === player.name.toLowerCase());
}

function cooled(player) {
  const now = system.currentTick;
  const prev = lastUse.get(player.id) ?? -999;
  if (now - prev < 8) return false;
  lastUse.set(player.id, now);
  return true;
}

function giveItem(player, typeId) {
  const stack = new ItemStack(typeId, 1);
  const inv = player.getComponent("minecraft:inventory")?.container;
  if (!inv) {
    player.dimension.spawnItem(stack, player.location);
    return;
  }
  const leftover = inv.addItem(stack);
  if (leftover) player.dimension.spawnItem(leftover, player.location);
}

function consumeHeld(player) {
  if (player.getGameMode() === GameMode.creative) return;
  const inv = player.getComponent("minecraft:inventory")?.container;
  if (!inv) return;
  const slot = player.selectedSlotIndex;
  const item = inv.getItem(slot);
  if (!item) return;
  if (item.amount > 1) {
    item.amount -= 1;
    inv.setItem(slot, item);
  } else {
    inv.setItem(slot, undefined);
  }
}

function flatDistance(a, b) {
  const dx = a.x - b.x;
  const dz = a.z - b.z;
  return Math.sqrt(dx * dx + dz * dz);
}

function ownedPals(player, entityId) {
  const found = [];
  let dim;
  try {
    dim = player.dimension;
  } catch (e) {
    return found;
  }
  let list;
  try {
    list = dim.getEntities({ families: ["lookout_pal"] });
  } catch (e) {
    return found;
  }
  for (const pal of list) {
    if (!pal.isValid) continue;
    if (entityId && pal.typeId !== entityId) continue;
    if (pal.getDynamicProperty("lookout:owner") !== player.id) continue;
    found.push(pal);
  }
  return found;
}

function summonPal(player, itemId) {
  const entityId = PAL_OF[itemId];
  const name = PAL_NAME[entityId];
  if (ownedPals(player).length >= 12) {
    player.sendMessage("§cYou already have 12 pals out.");
    return;
  }
  const view = player.getViewDirection();
  const loc = player.location;
  const spot = { x: loc.x + view.x * 2, y: loc.y, z: loc.z + view.z * 2 };
  let pal;
  try {
    pal = player.dimension.spawnEntity(entityId, spot);
  } catch (e) {
    try {
      pal = player.dimension.spawnEntity(entityId, loc);
    } catch (err) {
      player.sendMessage("§cThat pal could not show up here.");
      return;
    }
  }
  try { pal.nameTag = name; } catch (e) {}
  try { pal.setDynamicProperty("lookout:owner", player.id); } catch (e) {}
  try { pal.setDynamicProperty("lookout:item", itemId); } catch (e) {}
  try {
    const tame = pal.getComponent("minecraft:tameable");
    if (tame) tame.tame(player);
  } catch (e) {}
  try { pal.triggerEvent("lookout:follow"); } catch (e) {}
  try { pal.setRotation({ x: 0, y: player.getRotation().y }); } catch (e) {}
  consumeHeld(player);
  player.sendMessage(`§a${name} is here. §7Sneak and use this again to send one home.`);
}

function sendPalHome(player, itemId) {
  const entityId = PAL_OF[itemId];
  const pals = ownedPals(player, entityId);
  if (!pals.length) {
    player.sendMessage("§7None of those are out.");
    return;
  }
  let nearest = pals[0];
  let best = flatDistance(nearest.location, player.location);
  for (const pal of pals) {
    const dist = flatDistance(pal.location, player.location);
    if (dist < best) {
      best = dist;
      nearest = pal;
    }
  }
  const name = nearest.nameTag || PAL_NAME[entityId];
  try { nearest.remove(); } catch (e) {}
  player.sendMessage(`§7${name} went home.`);
}

function walkPals() {
  for (const player of world.getPlayers()) {
    if (!player.isValid) continue;
    let pals;
    try {
      pals = player.dimension.getEntities({ families: ["lookout_pal"] });
    } catch (e) {
      continue;
    }
    for (const pal of pals) {
      if (!pal.isValid) continue;
      if (pal.getDynamicProperty("lookout:owner") !== player.id) continue;
      const dist = flatDistance(pal.location, player.location);
      const dy = Math.abs(pal.location.y - player.location.y);
      if (dist > 20 || dy > 6) {
        const dir = player.getViewDirection();
        try {
          pal.teleport({
            x: player.location.x - dir.x * 1.5,
            y: player.location.y,
            z: player.location.z - dir.z * 1.5
          });
        } catch (e) {}
        continue;
      }
      if (dist > 3) {
        try {
          const nav = pal.getComponent("minecraft:navigation");
          if (nav && nav.walk) nav.walk(player.location, 1.15);
        } catch (e) {}
      }
    }
  }
}

function raycast(player) {
  const origin = player.getHeadLocation();
  const dir = player.getViewDirection();
  const dim = player.dimension;
  let last = null;
  for (let i = 1; i <= 28; i++) {
    const pos = {
      x: origin.x + dir.x * 0.25 * i,
      y: origin.y + dir.y * 0.25 * i,
      z: origin.z + dir.z * 0.25 * i
    };
    let block;
    try {
      block = dim.getBlock({ x: Math.floor(pos.x), y: Math.floor(pos.y), z: Math.floor(pos.z) });
    } catch (e) {
      return null;
    }
    if (!block) return null;
    if (!block.isAir) return last;
    last = pos;
  }
  return null;
}

function stopWatch(player, quiet) {
  if (!player.isValid) return;
  if (player.getDynamicProperty("lookout:watch") === undefined) return;
  player.setDynamicProperty("lookout:watch", undefined);
  try {
    player.camera.clear();
  } catch (e) {}
  try {
    player.removeEffect("night_vision");
  } catch (e) {}
  clearArea(player);
  if (!quiet) player.onScreenDisplay.setActionBar("§7Back from the camera.");
}

function applyCamera(player, cam, forceAim) {
  const rot = cam.type === "spy" || forceAim ? { x: cam.rx, y: cam.ry } : player.getRotation();
  player.camera.setCamera("minecraft:free", {
    location: { x: cam.x, y: cam.y + 0.35, z: cam.z },
    rotation: { x: rot.x, y: rot.y }
  });
  if (cam.type === "night") {
    player.addEffect("night_vision", 40, { amplifier: 0, showParticles: false });
  }
}

function dimensionOf(id) {
  const name = String(id || "");
  const keys = name.includes("nether")
    ? ["minecraft:nether", "nether"]
    : name.includes("the_end")
      ? ["minecraft:the_end", "the_end"]
      : ["minecraft:overworld", "overworld"];
  for (const key of keys) {
    try {
      return world.getDimension(key);
    } catch (e) {}
  }
  return null;
}

function clearArea(player) {
  const area = player.getDynamicProperty("lookout:area");
  if (typeof area !== "string" || !area.length) return;
  for (const id of ["minecraft:overworld", "minecraft:nether", "minecraft:the_end", "overworld", "nether", "the_end"]) {
    try {
      world.getDimension(id).runCommand(`tickingarea remove ${area}`);
    } catch (e) {}
  }
  player.setDynamicProperty("lookout:area", undefined);
}

function startWatch(player, cam) {
  clearArea(player);
  const dim = dimensionOf(cam.dim);
  const area = `lookout_${cam.id}`.replace(/[^A-Za-z0-9_]/g, "");
  try {
    dim.runCommand(`tickingarea add circle ${Math.floor(cam.x)} ${Math.floor(cam.y)} ${Math.floor(cam.z)} 2 ${area}`);
  } catch (e) {}
  player.setDynamicProperty("lookout:area", area);
  player.setDynamicProperty("lookout:watch", cam.id);
  try {
    player.camera.fade({
      fadeTime: { fadeInTime: 0.15, holdTime: 0.05, fadeOutTime: 0.2 },
      fadeColor: { red: 0.02, green: 0.05, blue: 0.08 }
    });
  } catch (e) {}
  try {
    applyCamera(player, cam, true);
  } catch (e) {
    player.sendMessage("§cThat camera feed could not open.");
    stopWatch(player, true);
    return;
  }
  player.sendMessage(`§bWatching §f${cam.name}§7. Sneak for the next camera. Use the tablet to exit.`);
}

function watchIndex(player, list, dir) {
  const current = String(player.getDynamicProperty("lookout:watch") ?? "");
  const visible = list.filter((cam) => canView(player, cam));
  if (!visible.length) return;
  let index = visible.findIndex((cam) => cam.id === current);
  if (index < 0) index = 0;
  else index = (index + dir + visible.length) % visible.length;
  startWatch(player, visible[index]);
}

function placeCamera(player, itemId) {
  const spot = raycast(player);
  if (!spot) {
    player.sendMessage("§cLook at a block within reach.");
    return;
  }
  if (loadCams().length >= MAX) {
    player.sendMessage("§cLookout can only keep 250 cameras.");
    return;
  }
  const type = TYPE_OF[itemId];
  const form = new ModalFormData()
    .title("Place camera")
    .textField("Name", DEFAULT_NAME[type])
    .toggle("Private camera", false);
  form.show(player).then((res) => {
    if (!res || res.canceled) return;
    const name = cleanName(res.formValues[0] || DEFAULT_NAME[type]);
    const isPrivate = !!res.formValues[1];
    system.run(() => finishPlace(player, itemId, spot, name, isPrivate));
  }).catch(() => {});
}

function finishPlace(player, itemId, spot, name, isPrivate) {
  if (!player.isValid) return;
  const cams = loadCams();
  if (cams.length >= MAX) {
    player.sendMessage("§cLookout can only keep 250 cameras.");
    return;
  }
  const rot = player.getRotation();
  let entity;
  try {
    entity = player.dimension.spawnEntity(ITEM_TO_RIG[itemId], spot);
  } catch (e) {
    player.sendMessage("§cCould not place that camera.");
    return;
  }
  const id = nextId();
  try {
    entity.setRotation({ x: 0, y: rot.y });
  } catch (e) {}
  try {
    entity.nameTag = name;
  } catch (e) {}
  entity.setDynamicProperty("lookout:id", id);
  cams.push({
    id,
    name,
    type: TYPE_OF[itemId],
    dim: player.dimension.id,
    x: Math.round(spot.x * 100) / 100,
    y: Math.round(spot.y * 100) / 100,
    z: Math.round(spot.z * 100) / 100,
    rx: Math.round(rot.x * 10) / 10,
    ry: Math.round(rot.y * 10) / 10,
    pub: !isPrivate,
    owner: player.name,
    access: []
  });
  saveCams(cams);
  consumeHeld(player);
  player.sendMessage(`§aPlaced §f${name}§a. Open the tablet to watch it.`);
}

function onCameraGone(entity, breaker) {
  if (!entity || !entity.isValid) return;
  if (entity.getDynamicProperty("lookout:gone")) return;
  try {
    entity.setDynamicProperty("lookout:gone", true);
  } catch (e) {}
  const id = entity.getDynamicProperty("lookout:id");
  const typeId = RIG_TO_ITEM[entity.typeId];
  const loc = { x: entity.location.x, y: entity.location.y, z: entity.location.z };
  const dim = entity.dimension;
  if (id !== undefined) saveCams(loadCams().filter((cam) => cam.id !== String(id)));
  for (const other of world.getPlayers()) {
    if (String(other.getDynamicProperty("lookout:watch") ?? "") === String(id)) stopWatch(other, true);
  }
  const playerBreaker = breaker && breaker.typeId === "minecraft:player" ? breaker : undefined;
  if (typeId) {
    if (playerBreaker && playerBreaker.getGameMode() !== GameMode.creative) giveItem(playerBreaker, typeId);
    else if (!playerBreaker) {
      try {
        dim.spawnItem(new ItemStack(typeId, 1), loc);
      } catch (e) {}
    }
  }
  try {
    entity.remove();
  } catch (e) {}
  if (playerBreaker) playerBreaker.sendMessage("§6Camera removed.");
}

function openTablet(player) {
  if (player.getDynamicProperty("lookout:watch") !== undefined) {
    const form = new ActionFormData()
      .title("Lookout")
      .body("You are watching a camera.")
      .button("Stop watching")
      .button("Next camera")
      .button("Previous camera")
      .button("Camera list");
    form.show(player).then((res) => {
      if (!res || res.canceled) return;
      system.run(() => {
        if (!player.isValid) return;
        if (res.selection === 0) stopWatch(player);
        else if (res.selection === 1) watchIndex(player, loadCams(), 1);
        else if (res.selection === 2) watchIndex(player, loadCams(), -1);
        else openMain(player);
      });
    }).catch(() => {});
    return;
  }
  openMain(player);
}

function openMain(player) {
  const lockNote = creativeLock() ? "\n§7Creative lock is on." : "";
  const form = new ActionFormData()
    .title("Lookout")
    .body(`Name cameras and watch them from anywhere.\nUp to 250 cameras.${lockNote}`)
    .button("View cameras")
    .button("Manage cameras")
    .button(creativeLock() ? "Turn creative lock off" : "Turn creative lock on");
  form.show(player).then((res) => {
    if (!res || res.canceled) return;
    system.run(() => {
      if (!player.isValid) return;
      if (res.selection === 0) openList(player, "view", 0);
      else if (res.selection === 1) {
        if (!canEdit(player)) {
          player.sendMessage("§cCreative mode is required to manage cameras right now.");
          return;
        }
        openList(player, "manage", 0);
      } else toggleLock(player);
    });
  }).catch(() => {});
}

function toggleLock(player) {
  if (player.getGameMode() !== GameMode.creative) {
    player.sendMessage("§cSwitch to creative to change the creative lock.");
    return;
  }
  const next = !creativeLock();
  world.setDynamicProperty("lookout:creativeLock", next);
  player.sendMessage(next ? "§6Creative lock is on. Survival players can watch, not edit." : "§aCreative lock is off.");
  openMain(player);
}

function openList(player, mode, page) {
  const cams = mode === "manage"
    ? loadCams().filter((cam) => owns(player, cam))
    : loadCams().filter((cam) => canView(player, cam));
  const pages = Math.max(1, Math.ceil(cams.length / PAGE));
  const safe = ((page % pages) + pages) % pages;
  const slice = cams.slice(safe * PAGE, safe * PAGE + PAGE);
  const form = new ActionFormData()
    .title(mode === "manage" ? "Manage cameras" : "View cameras")
    .body(cams.length ? `Page ${safe + 1} of ${pages}` : "No cameras yet. Craft one and place it.");
  for (const cam of slice) {
    form.button(`${cam.name}\n${cam.type} · ${cam.pub ? "public" : "private"}`);
  }
  form.button("Next page");
  form.button("Previous page");
  form.button("Back");
  form.show(player).then((res) => {
    if (!res || res.canceled) return;
    system.run(() => {
      if (!player.isValid) return;
      if (res.selection < slice.length) openCamera(player, slice[res.selection].id, mode);
      else if (res.selection === slice.length) openList(player, mode, safe + 1);
      else if (res.selection === slice.length + 1) openList(player, mode, safe - 1);
      else openMain(player);
    });
  }).catch(() => {});
}

function openCamera(player, id, mode) {
  const cam = loadCams().find((entry) => entry.id === String(id));
  if (!cam) {
    player.sendMessage("§cThat camera is gone.");
    return;
  }
  const access = (cam.access || []).join(", ") || "nobody";
  const form = new ActionFormData()
    .title(cam.name)
    .body(`${cam.type} camera\n${cam.pub ? "Public" : "Private"}\nOwner: ${cam.owner}\nAccess: ${access}\n${Math.floor(cam.x)} ${Math.floor(cam.y)} ${Math.floor(cam.z)}`);
  const buttons = ["watch"];
  form.button("Watch");
  if (owns(player, cam) && canEdit(player)) {
    buttons.push("privacy", "rename", "add", "removePlayer", "delete");
    form.button(cam.pub ? "Make private" : "Make public");
    form.button("Rename");
    form.button("Add player");
    form.button("Remove player");
    form.button("Delete");
  }
  buttons.push("back");
  form.button("Back");
  form.show(player).then((res) => {
    if (!res || res.canceled) return;
    const action = buttons[res.selection];
    system.run(() => {
      if (!player.isValid) return;
      if (action === "watch") {
        const fresh = loadCams().find((entry) => entry.id === String(id));
        if (!fresh || !canView(player, fresh)) {
          player.sendMessage("§cYou cannot view that camera.");
          return;
        }
        startWatch(player, fresh);
      } else if (action === "privacy") flipPrivacy(player, id);
      else if (action === "rename") renameCamera(player, id);
      else if (action === "add") addPlayer(player, id);
      else if (action === "removePlayer") removePlayer(player, id);
      else if (action === "delete") deleteCamera(player, id);
      else openList(player, mode, 0);
    });
  }).catch(() => {});
}

function updateCam(id, mutator) {
  const cams = loadCams();
  const index = cams.findIndex((cam) => cam.id === String(id));
  if (index < 0) return null;
  mutator(cams[index]);
  saveCams(cams);
  return cams[index];
}

function flipPrivacy(player, id) {
  const cam = updateCam(id, (entry) => {
    entry.pub = !entry.pub;
  });
  if (!cam) return;
  player.sendMessage(cam.pub ? "§aCamera is now public." : "§6Camera is now private.");
  openCamera(player, id, "manage");
}

function renameCamera(player, id) {
  const current = loadCams().find((cam) => cam.id === String(id));
  const form = new ModalFormData().title("Rename").textField("Name", current ? current.name : "Camera");
  form.show(player).then((res) => {
    if (!res || res.canceled) return;
    const name = cleanName(res.formValues[0]);
    system.run(() => {
      updateCam(id, (entry) => {
        entry.name = name;
      });
      player.sendMessage(`§aRenamed to §f${name}§a.`);
      openCamera(player, id, "manage");
    });
  }).catch(() => {});
}

function addPlayer(player, id) {
  const form = new ModalFormData().title("Add player").textField("Player name", "Steve");
  form.show(player).then((res) => {
    if (!res || res.canceled) return;
    const name = cleanName(res.formValues[0]);
    system.run(() => {
      updateCam(id, (entry) => {
        entry.access = Array.isArray(entry.access) ? entry.access : [];
        if (!entry.access.some((n) => n.toLowerCase() === name.toLowerCase())) entry.access.push(name);
      });
      player.sendMessage(`§a${name} can view this private camera.`);
      openCamera(player, id, "manage");
    });
  }).catch(() => {});
}

function removePlayer(player, id) {
  const cam = loadCams().find((entry) => entry.id === String(id));
  const names = (cam && cam.access) || [];
  if (!names.length) {
    player.sendMessage("§7Nobody extra has access.");
    openCamera(player, id, "manage");
    return;
  }
  const form = new ActionFormData().title("Remove player").body("Pick a name.");
  for (const name of names) form.button(name);
  form.button("Back");
  form.show(player).then((res) => {
    if (!res || res.canceled) return;
    system.run(() => {
      if (res.selection >= names.length) {
        openCamera(player, id, "manage");
        return;
      }
      const target = names[res.selection];
      updateCam(id, (entry) => {
        entry.access = (entry.access || []).filter((n) => n.toLowerCase() !== target.toLowerCase());
      });
      player.sendMessage(`§6Removed ${target}.`);
      openCamera(player, id, "manage");
    });
  }).catch(() => {});
}

function deleteCamera(player, id) {
  const cams = loadCams();
  const cam = cams.find((entry) => entry.id === String(id));
  if (!cam || !owns(player, cam)) {
    player.sendMessage("§cOnly the owner can delete that camera.");
    return;
  }
  saveCams(cams.filter((entry) => entry.id !== String(id)));
  try {
    const dim = dimensionOf(cam.dim);
    for (const rig of dim.getEntities({ families: ["lookout_camera"] })) {
      if (String(rig.getDynamicProperty("lookout:id") ?? "") !== String(id)) continue;
      try {
        rig.setDynamicProperty("lookout:gone", true);
      } catch (e) {}
      try {
        rig.remove();
      } catch (e) {}
    }
  } catch (e) {}
  for (const other of world.getPlayers()) {
    if (String(other.getDynamicProperty("lookout:watch") ?? "") === String(id)) stopWatch(other, true);
  }
  if (player.getGameMode() !== GameMode.creative) {
    const itemId = Object.keys(TYPE_OF).find((key) => TYPE_OF[key] === cam.type);
    if (itemId) giveItem(player, itemId);
  }
  player.sendMessage("§6Camera deleted.");
}

function onUse(event) {
  const player = event.source;
  const stack = event.itemStack;
  if (!player || !stack) return;
  if (!cooled(player)) return;
  const id = stack.typeId;
  if (id === "lookout:tablet") {
    system.run(() => openTablet(player));
    return;
  }
  if (PAL_OF[id]) {
    system.run(() => {
      if (player.isSneaking) sendPalHome(player, id);
      else summonPal(player, id);
    });
    return;
  }
  if (ITEM_TO_RIG[id]) system.run(() => placeCamera(player, id));
}

if (world.afterEvents.itemStartUse) world.afterEvents.itemStartUse.subscribe(onUse);
world.afterEvents.itemUse.subscribe(onUse);

world.afterEvents.entityHitEntity.subscribe((event) => {
  const hit = event.hitEntity;
  if (!hit || !RIG_TO_ITEM[hit.typeId]) return;
  system.run(() => onCameraGone(hit, event.damagingEntity));
});

world.afterEvents.entityDie.subscribe((event) => {
  const dead = event.deadEntity;
  if (!dead || !RIG_TO_ITEM[dead.typeId]) return;
  const breaker = event.damageSource ? event.damageSource.damagingEntity : undefined;
  system.run(() => onCameraGone(dead, breaker));
});

system.runInterval(() => {
  try { walkPals(); } catch (e) {}
}, 10);

system.runInterval(() => {
  const cams = loadCams();
  for (const player of world.getPlayers()) {
    const watchId = player.getDynamicProperty("lookout:watch");
    if (typeof watchId !== "string") {
      sneakWas.set(player.id, player.isSneaking);
      continue;
    }
    const cam = cams.find((entry) => entry.id === watchId);
    if (!cam) {
      stopWatch(player);
      continue;
    }
    try {
      applyCamera(player, cam, false);
    } catch (e) {
      stopWatch(player);
      continue;
    }
    const sneaking = player.isSneaking;
    if (sneaking && sneakWas.get(player.id) !== true) watchIndex(player, cams, 1);
    sneakWas.set(player.id, sneaking);
    player.onScreenDisplay.setActionBar("§bLookout §7· sneak: next · tablet: menu");
  }
}, 1);

world.afterEvents.playerSpawn.subscribe((event) => {
  if (!event.initialSpawn) return;
  system.runTimeout(() => {
    if (!event.player.isValid) return;
    if (event.player.getDynamicProperty("lookout:welcomed")) return;
    event.player.setDynamicProperty("lookout:welcomed", true);
    event.player.sendMessage("§bLookout Cameras§7: craft a dome, night, or spy camera and a tablet. Craft a caller with paper to bring a plant pal or a Woodlend walker. Sneak and use the caller to send one home.");
  }, 40);
});
