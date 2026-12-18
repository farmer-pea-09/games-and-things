const makeScreen = document.getElementById('make');
const cameraScreen = document.getElementById('camera');
const docScreen = document.getElementById('doc');
const promptBox = document.getElementById('prompt');
const fixBox = document.getElementById('fix');
const textIs = [
  document.getElementById('text-is-1'),
  document.getElementById('text-is-2'),
];
const generateBtn = document.getElementById('generate');
const genStatus = document.getElementById('gen-status');
const slotLook = document.getElementById('slot-look');
const slotIs = [
  document.getElementById('slot-is-1'),
  document.getElementById('slot-is-2'),
];
const finishBtn = document.getElementById('finish');
const video = document.getElementById('cam');
const view = document.getElementById('view');
const viewCtx = view.getContext('2d');
const shotFrame = document.getElementById('shot-frame');
const slotLabel = document.getElementById('slot-label');
const camStatus = document.getElementById('cam-status');
const docPage = document.getElementById('doc-page');

let stream = null;
let facing = 'environment';
let photoTarget = 0;
let aiCanvas = null;
let lookPhoto = null;
let realPhotos = [null, null];
let pageCanvas = null;
let idea = '';

function show(screen) {
  for (const node of [makeScreen, cameraScreen, docScreen]) {
    const on = node === screen;
    node.hidden = !on;
    node.classList.toggle('hidden', !on);
  }
}

function fitCanvas(canvas, width, height) {
  canvas.width = Math.max(1, Math.round(width));
  canvas.height = Math.max(1, Math.round(height));
}

function coverMap(srcW, srcH, viewW, viewH) {
  const scale = Math.max(viewW / srcW, viewH / srcH);
  return {
    scale,
    ox: (viewW - srcW * scale) / 2,
    oy: (viewH - srcH * scale) / 2,
  };
}

function drawContain(ctx, source, x, y, w, h) {
  const sw = source.videoWidth || source.naturalWidth || source.width;
  const sh = source.videoHeight || source.naturalHeight || source.height;
  if (!sw || !sh) return;
  const scale = Math.min(w / sw, h / sh);
  const dw = sw * scale;
  const dh = sh * scale;
  ctx.imageSmoothingEnabled = true;
  ctx.imageSmoothingQuality = 'high';
  ctx.drawImage(source, x + (w - dw) / 2, y + (h - dh) / 2, dw, dh);
}

function drawCover(ctx, source, x, y, w, h) {
  const sw = source.videoWidth || source.naturalWidth || source.width;
  const sh = source.videoHeight || source.naturalHeight || source.height;
  const scale = Math.max(w / sw, h / sh);
  const dw = sw * scale;
  const dh = sh * scale;
  ctx.save();
  ctx.beginPath();
  ctx.rect(x, y, w, h);
  ctx.clip();
  ctx.drawImage(source, x + (w - dw) / 2, y + (h - dh) / 2, dw, dh);
  ctx.restore();
}

function canvasFromImage(image) {
  const canvas = document.createElement('canvas');
  fitCanvas(canvas, image.naturalWidth || image.width, image.naturalHeight || image.height);
  canvas.getContext('2d').drawImage(image, 0, 0);
  return canvas;
}

function loadImage(src) {
  return new Promise((resolve, reject) => {
    const image = new Image();
    image.onload = () => resolve(image);
    image.onerror = () => reject(new Error('The picture did not load.'));
    image.src = src;
  });
}

async function fetchPicture(url, attempt = 0) {
  const response = await fetch(url, { signal: AbortSignal.timeout(90000) });
  const type = response.headers.get('content-type') || '';
  if (response.ok && type.startsWith('image/')) return response.blob();
  let detail = '';
  if (type.includes('json')) {
    detail = (await response.json().catch(() => null))?.error?.message || '';
  }
  const retry = Number(response.headers.get('retry-after')) || 15;
  if (attempt < 2 && (response.status === 402 || response.status === 429 || response.status === 503)) {
    genStatus.textContent = `The picture maker is busy. Trying again in ${retry} seconds.`;
    await new Promise((resolve) => setTimeout(resolve, retry * 1000));
    return fetchPicture(url, attempt + 1);
  }
  throw new Error(detail || 'The picture maker did not answer. Try again in a minute.');
}

const looks = [
  ['comic book', /\b(comic(\s*books?)?|comics|graphic\s+novel)\b/i, /\b((graphic\s+novel|comic\s*books?|comics)(\s+like)?)\b/ig, 'classic superhero comic book page drawn by a comic book illustrator, thick black ink outlines, flat primary colors, printed halftone dots, graphic novel panel, no soft painting, no cute cartoon, no storybook, no photograph', true],
  ['anime', /\b(anime|manga)\b/i, /\b(anime|manga)\b/ig, 'Japanese anime illustration, clean ink lines, cel shading, vivid flat color, no photograph', true],
  ['cartoon', /\bcartoon\b/i, /\bcartoon\b/ig, 'bold cartoon, clean shapes, bright flat colors, animated film frame, no photograph', false],
  ['watercolor', /\bwater\s*colou?rs?\b/i, /\bwater\s*colou?rs?\b/ig, 'watercolor painting on paper, wet washes, soft pigment blooms, white paper showing through, no digital gloss', true],
  ['oil painting', /\boil(\s+paint(ing)?)?\b/i, /\boil(\s+paint(ing)?)?\b/ig, 'oil painting on canvas, thick visible brush strokes, rich color, gallery painting, no cartoon', false],
  ['pixel art', /\b(pixel(\s*art)?|8-?bit|16-?bit)\b/i, /\b(pixel(\s*art)?|8-?bit|16-?bit)\b/ig, 'chunky pixel art, hard pixels, small color palette, video game sprite, no smooth paint', true],
  ['pencil sketch', /\b((pencil|charcoal)[\s-]*(drawn|drawing|drawings|draw|sketch)|drawn\s+(in|with)\s+(a\s+)?(pencil|charcoal)|in\s+(pencil|charcoal)|hand[\s-]*drawn|sketch(es|ed)?|charcoal)\b/i, /\b((pencil|charcoal)[\s-]*(drawn|drawing|drawings|draw|sketch)|drawn\s+(in|with)\s+(a\s+)?(pencil|charcoal)|in\s+(pencil|charcoal)|hand[\s-]*drawn|sketch(es|ed)?|charcoal)\b/ig, 'hand-drawn pencil sketch, graphite lines, paper grain, no color fill, no paint', true],
  ['pencil sketch', /\bpencil\b/i, /\bpencil\b/ig, 'hand-drawn pencil sketch, graphite lines, paper grain, no color fill, no paint', false],
  ['photograph', /\b(realistic|photograph|photo|real\s*life)\b/i, /\b(realistic|photograph|photo|real\s*life)\b/ig, 'realistic photograph, natural light, real camera detail, no cartoon, no illustration', false],
  ['clay', /\b(clay|claymation|plasticine)\b/i, /\b(clay|claymation|plasticine)\b/ig, 'handmade clay model, visible clay texture, studio photo of a clay figure, no flat drawing', false],
  ['storybook', /\b(story\s*book|fairy\s*tale)\b/i, /\b(story\s*book|fairy\s*tale)\b/ig, 'painted storybook illustration, warm light, detailed picture-book art', true],
  ['neon', /\b(neon|cyberpunk)\b/i, /\b(neon|cyberpunk)\b/ig, 'neon night scene, glowing colored light, high contrast, no daylight snapshot', false],
  ['vintage', /\b(vintage|retro)\b/i, /\b(vintage|retro)\b/ig, 'vintage print, aged paper, muted retro ink, old poster, no modern gloss', false],
  ['stained glass', /\bstained\s+glass\b/i, /\bstained\s+glass\b/ig, 'stained glass window, thick lead lines, glowing colored glass pieces, no painting', true],
  ['pop art', /\bpop\s*art\b/i, /\bpop\s*art\b/ig, 'pop art print, bold flats, heavy black outlines, ben-day dots, no soft painting', true],
  ['crayon', /\b(crayon|marker)\b/i, /\b(crayon|marker)\b/ig, 'crayon drawing on paper, waxy crayon strokes, visible paper, no digital paint', false],
  ['low poly', /\blow\s*poly\b/i, /\blow\s*poly\b/ig, 'low poly 3D model, flat facets, simple solid colors, no smooth photo', true],
];

function cleanWords(text) {
  return text
    .replace(/\bsort\s+of\s+look\b/ig, '')
    .replace(/\b(style|look)\b/ig, '')
    .replace(/[,\s]+/g, ' ')
    .trim()
    .replace(/^[,.\s]+|[,.\s]+$/g, '');
}

function pictureRequest() {
  const said = promptBox.value.trim();
  const fix = fixBox.value.trim();
  const raw = [said, fix].filter(Boolean).join(', ');
  const scene = [textIs[0].value.trim(), textIs[1].value.trim()].filter(Boolean).join(', ');
  const asked = /\bsort\s+of\s+look\b|\bstyle\b|\blook\b|\blike\b/i.test(raw);
  const known = looks.find((look) => look[1].test(raw) && (asked || look[4]));
  const named = raw.match(/\b([a-z0-9][a-z0-9' -]{1,30}?)\s+sort\s+of\s+look\b/i);
  const likePhoto = lookPhoto ? ', matching the colors and lines of the reference photo' : '';
  if (!known && !named) return { prompt: `${raw}${likePhoto}`, lookName: '' };
  let subject = raw;
  if (known) subject = subject.replace(known[2], '');
  if (named) subject = subject.replace(named[0], '');
  subject = cleanWords(subject).replace(/^\s*like\s+/i, '').trim();
  const who = subject || scene || 'the subject';
  const art = known
    ? known[3]
    : `a clear ${named[1]} look, made entirely in a ${named[1]} style, no plain photo, no unrelated style`;
  return { prompt: `${art} of ${who}${likePhoto}`, lookName: known ? known[0] : named[1].toLowerCase() };
}

function referenceDataUrl(canvas) {
  let size = 160;
  let quality = 0.5;
  let data = '';
  for (let attempt = 0; attempt < 4; attempt += 1) {
    const small = document.createElement('canvas');
    const scale = Math.min(1, size / Math.max(canvas.width, canvas.height));
    fitCanvas(small, canvas.width * scale, canvas.height * scale);
    small.getContext('2d').drawImage(canvas, 0, 0, small.width, small.height);
    data = small.toDataURL('image/jpeg', quality);
    if (data.length < 7000) return data;
    size = Math.round(size * 0.7);
    quality = 0.4;
  }
  return data.length < 14000 ? data : '';
}

async function generatePicture() {
  idea = promptBox.value.trim();
  if (!idea && !lookPhoto) {
    genStatus.textContent = 'Type what the picture should be, or tap Enter Photo.';
    promptBox.focus();
    return;
  }
  generateBtn.disabled = true;
  generateBtn.textContent = 'Making';
  const request = pictureRequest();
  const prompt = request.prompt;
  genStatus.textContent = request.lookName
    ? `Making a ${request.lookName} picture…`
    : (fixBox.value.trim()
      ? 'Changing the picture to match what you said…'
      : 'Making a picture of exactly what you typed…');
  try {
    const seed = Math.floor(Math.random() * 1e9);
    let url = `https://image.pollinations.ai/prompt/${encodeURIComponent(prompt)}?width=768&height=768&seed=${seed}&nologo=true&private=true&safe=true`;
    const reference = lookPhoto ? referenceDataUrl(lookPhoto) : '';
    if (reference) url += `&image=${encodeURIComponent(reference)}`;
    let blob;
    try {
      blob = await fetchPicture(url);
    } catch (error) {
      if (!reference || /free limit|45 seconds/i.test(error.message || '')) throw error;
      blob = await fetchPicture(url.replace(/&image=[^&]*/, ''));
    }
    if (!blob.type.startsWith('image/')) throw new Error('The picture maker did not send a picture.');
    const blobUrl = URL.createObjectURL(blob);
    try {
      const image = await loadImage(blobUrl);
      aiCanvas = canvasFromImage(image);
    } finally {
      URL.revokeObjectURL(blobUrl);
    }
    slotLook.src = aiCanvas.toDataURL('image/jpeg', 0.95);
    slotLook.hidden = false;
    genStatus.textContent = 'If it still looks wrong, type what to change and tap the button again.';
    fixBox.focus();
    updateFinish();
  } catch (error) {
    const message = error.message || '';
    genStatus.textContent = /free limit|45 seconds/i.test(message)
      ? 'The picture maker needs a minute. Wait, then tap the button again.'
      : (message || 'The picture maker did not answer.');
  } finally {
    generateBtn.disabled = false;
    generateBtn.textContent = 'Make it look like what you said';
  }
}

async function openCameraStream() {
  const tries = [
    { facingMode: { exact: facing }, width: { ideal: 1920 }, height: { ideal: 1080 } },
    { facingMode: { ideal: facing }, width: { ideal: 1920 }, height: { ideal: 1080 } },
    { facingMode: facing },
    true,
  ];
  let lastError = null;
  for (const videoConstraints of tries) {
    try {
      return await navigator.mediaDevices.getUserMedia({ audio: false, video: videoConstraints });
    } catch (error) {
      lastError = error;
    }
  }
  throw lastError || new Error('camera');
}

async function startCamera() {
  stopCamera();
  camStatus.textContent = 'Starting camera…';
  slotLabel.textContent = photoTarget === 0
    ? 'Slot 2. Photograph what it is.'
    : 'Slot 3. Photograph what it is.';
  show(cameraScreen);
  if (!navigator.mediaDevices?.getUserMedia) {
    camStatus.textContent = 'This browser cannot open the camera. Tap Photos and choose the page.';
    return;
  }
  try {
    stream = await openCameraStream();
    video.srcObject = stream;
    video.muted = true;
    await video.play();
    camStatus.textContent = photoTarget === 0
      ? 'Slot 2. Fit what it is in the box, then tap the round photo button. That combines the slots into a printable file.'
      : 'Slot 3. Fit what it is in the box, then tap the round photo button. That combines the slots into a printable file.';
  } catch (err) {
    camStatus.textContent = photoTarget === 0
      ? 'Camera did not open. Tap Photos for slot 2.'
      : 'Camera did not open. Tap Photos for slot 3.';
  }
}

function stopCamera() {
  stream?.getTracks().forEach((track) => track.stop());
  stream = null;
  video.srcObject = null;
}

function frameRectOnScreen() {
  const box = shotFrame.getBoundingClientRect();
  return { x: box.left, y: box.top, w: box.width, h: box.height };
}

function snapshotVideo() {
  const rect = frameRectOnScreen();
  const box = video.getBoundingClientRect();
  const canvas = document.createElement('canvas');
  if (!box.width || !box.height || !rect.w || !rect.h) {
    fitCanvas(canvas, video.videoWidth, video.videoHeight);
    canvas.getContext('2d').drawImage(video, 0, 0);
    return canvas;
  }
  const map = coverMap(video.videoWidth, video.videoHeight, box.width, box.height);
  let x = (rect.x - box.left - map.ox) / map.scale;
  let y = (rect.y - box.top - map.oy) / map.scale;
  let w = rect.w / map.scale;
  let h = rect.h / map.scale;
  x = Math.max(0, x);
  y = Math.max(0, y);
  w = Math.min(video.videoWidth - x, w);
  h = Math.min(video.videoHeight - y, h);
  if (w < 8 || h < 8) {
    fitCanvas(canvas, video.videoWidth, video.videoHeight);
    canvas.getContext('2d').drawImage(video, 0, 0);
    return canvas;
  }
  fitCanvas(canvas, w, h);
  canvas.getContext('2d').drawImage(video, x, y, w, h, 0, 0, canvas.width, canvas.height);
  return canvas;
}

function wrapText(ctx, text, x, y, maxWidth, lineHeight) {
  const words = text.split(/\s+/);
  let line = '';
  let top = y;
  for (const word of words) {
    const next = line ? `${line} ${word}` : word;
    if (ctx.measureText(next).width > maxWidth && line) {
      ctx.fillText(line, x, top);
      line = word;
      top += lineHeight;
    } else {
      line = next;
    }
  }
  if (line) ctx.fillText(line, x, top);
  return top;
}

function slotTexts() {
  return [promptBox.value.trim(), textIs[0].value.trim(), textIs[1].value.trim()];
}

function drawSlot(ctx, source, text, x, y, w, h) {
  ctx.fillStyle = '#ffffff';
  ctx.fillRect(x, y, w, h);
  ctx.strokeStyle = '#1a73e8';
  ctx.lineWidth = 6;
  ctx.strokeRect(x + 4, y + 4, w - 8, h - 8);
  const pad = 18;
  const captionH = 110;
  const photoTop = y + pad;
  const photoH = h - captionH - pad;
  if (source) drawContain(ctx, source, x + pad, photoTop, w - pad * 2, photoH);
  ctx.fillStyle = '#202124';
  ctx.font = '34px Georgia, serif';
  wrapText(ctx, text, x + 28, y + h - captionH + 36, w - 56, 40);
}

function collectPhotos() {
  const photos = [];
  if (lookPhoto) photos.push(['Photo to look like', lookPhoto]);
  if (aiCanvas) photos.push(['Made picture', aiCanvas]);
  if (realPhotos[0]) photos.push(['What it is', realPhotos[0]]);
  if (realPhotos[1]) photos.push(['What it is', realPhotos[1]]);
  return photos;
}

function drawAllPhotos(ctx, photos) {
  ctx.fillStyle = '#ffffff';
  ctx.fillRect(0, 0, 1600, 2060);
  const cols = photos.length > 2 ? 2 : 1;
  const rows = Math.ceil(photos.length / cols);
  const gap = 28;
  const margin = 40;
  const cellW = (1600 - margin * 2 - gap * (cols - 1)) / cols;
  const cellH = (2060 - margin * 2 - gap * (rows - 1)) / rows;
  photos.forEach((photo, index) => {
    const col = index % cols;
    const row = Math.floor(index / cols);
    const x = margin + col * (cellW + gap);
    const y = margin + row * (cellH + gap);
    ctx.fillStyle = '#202124';
    ctx.font = 'bold 34px Georgia, serif';
    ctx.fillText(photo[0], x + 8, y + 40);
    drawContain(ctx, photo[1], x + 8, y + 56, cellW - 16, cellH - 72);
  });
}

function drawPage() {
  const canvas = document.createElement('canvas');
  fitCanvas(canvas, 1600, 2060);
  const ctx = canvas.getContext('2d');
  ctx.fillStyle = '#ffffff';
  ctx.fillRect(0, 0, canvas.width, canvas.height);
  const texts = slotTexts();
  const photos = collectPhotos();
  if (photos.length) {
    drawAllPhotos(ctx, photos);
  } else {
    const rows = [
      ['Slot 1. What it should look like', null, texts[0]],
      ['Slot 2. What it is', realPhotos[0], texts[1]],
      ['Slot 3. What it is', realPhotos[1], texts[2]],
    ];
    rows.forEach((row, index) => {
      const y = 36 + index * 670;
      ctx.fillStyle = '#202124';
      ctx.font = 'bold 40px Georgia, serif';
      ctx.fillText(row[0], 50, y + 42);
      drawSlot(ctx, row[1], row[2], 50, y + 58, 1500, 580);
    });
  }

  pageCanvas = canvas;
  const docCtx = docPage.getContext('2d');
  fitCanvas(docPage, canvas.width, canvas.height);
  docCtx.drawImage(canvas, 0, 0);
}

function updateFinish() {
  const hasText = slotTexts().some(Boolean);
  const hasPicture = Boolean(aiCanvas || lookPhoto || realPhotos[0] || realPhotos[1]);
  finishBtn.disabled = !(hasText || hasPicture);
}

function showRealSlot(index, photo) {
  const img = slotIs[index];
  img.src = photo.toDataURL('image/jpeg', 0.95);
  img.hidden = false;
}

async function addRealPhoto(photo) {
  const index = photoTarget;
  realPhotos[index] = photo;
  showRealSlot(index, photo);
  updateFinish();
  stopCamera();
  camStatus.textContent = 'Combining the slots into a printable file…';
  await makePrintableFile();
}

function snapFromVideo() {
  if (!video.videoWidth) {
    camStatus.textContent = 'Camera is not ready. Tap Photos and choose a picture of the page.';
    return;
  }
  try {
    addRealPhoto(snapshotVideo());
  } catch (err) {
    camStatus.textContent = 'That photo did not save. Tap the round button again, or tap Photos.';
  }
}


async function jpegBytes(canvas) {
  const blob = await new Promise((resolve) => canvas.toBlob(resolve, 'image/jpeg', 0.95));
  return new Uint8Array(await blob.arrayBuffer());
}

function pdfWithPicture(jpeg, pixelW, pixelH) {
  const pageW = 612;
  const pageH = 792;
  const margin = 18;
  const scale = Math.min((pageW - margin * 2) / pixelW, (pageH - margin * 2) / pixelH);
  const dw = pixelW * scale;
  const dh = pixelH * scale;
  const x = (pageW - dw) / 2;
  const y = (pageH - dh) / 2;
  const content = `q\n${dw.toFixed(2)} 0 0 ${dh.toFixed(2)} ${x.toFixed(2)} ${y.toFixed(2)} cm\n/Im0 Do\nQ\n`;
  const encoder = new TextEncoder();
  const chunks = [];
  const offsets = [];
  let length = 0;
  const push = (data) => {
    const bytes = typeof data === 'string' ? encoder.encode(data) : data;
    chunks.push(bytes);
    length += bytes.length;
  };
  const obj = (parts) => {
    offsets.push(length);
    push(`${offsets.length} 0 obj\n`);
    parts.forEach(push);
    push('\nendobj\n');
  };
  push('%PDF-1.4\n');
  obj(['<< /Type /Catalog /Pages 2 0 R >>']);
  obj(['<< /Type /Pages /Count 1 /Kids [3 0 R] >>']);
  obj([`<< /Type /Page /Parent 2 0 R /MediaBox [0 0 ${pageW} ${pageH}] /Resources << /XObject << /Im0 5 0 R >> >> /Contents 4 0 R >>`]);
  const contentBytes = encoder.encode(content);
  obj([`<< /Length ${contentBytes.length} >>\nstream\n`, contentBytes, '\nendstream']);
  obj([
    `<< /Type /XObject /Subtype /Image /Width ${pixelW} /Height ${pixelH} /ColorSpace /DeviceRGB /BitsPerComponent 8 /Filter /DCTDecode /Length ${jpeg.length} >>\nstream\n`,
    jpeg,
    '\nendstream',
  ]);
  const xrefAt = length;
  let xref = `xref\n0 ${offsets.length + 1}\n0000000000 65535 f \n`;
  offsets.forEach((offset) => {
    xref += `${String(offset).padStart(10, '0')} 00000 n \n`;
  });
  xref += `trailer\n<< /Size ${offsets.length + 1} /Root 1 0 R >>\nstartxref\n${xrefAt}\n%%EOF`;
  push(xref);
  return new Blob(chunks, { type: 'application/pdf' });
}

function saveFile(blob, name) {
  const link = document.createElement('a');
  link.href = URL.createObjectURL(blob);
  link.download = name;
  link.click();
  setTimeout(() => URL.revokeObjectURL(link.href), 2000);
}

async function makePrintableFile() {
  drawPage();
  if (!pageCanvas) return;
  const image = await jpegBytes(pageCanvas);
  saveFile(pdfWithPicture(image, pageCanvas.width, pageCanvas.height), 'page-picture.pdf');
  show(docScreen);
}


function openSlot(index) {
  photoTarget = index;
  slotLabel.textContent = index === 0
    ? 'Slot 2. Photograph what it is.'
    : 'Slot 3. Photograph what it is.';
  startCamera();
}

generateBtn.addEventListener('click', generatePicture);
document.getElementById('shot-1').addEventListener('click', () => openSlot(0));
document.getElementById('shot-2').addEventListener('click', () => openSlot(1));
finishBtn.addEventListener('click', () => {
  makePrintableFile();
});
promptBox.addEventListener('input', updateFinish);
textIs[0].addEventListener('input', updateFinish);
textIs[1].addEventListener('input', updateFinish);
updateFinish();
document.getElementById('cam-cancel').addEventListener('click', () => {
  stopCamera();
  show(makeScreen);
});
document.getElementById('shutter').addEventListener('click', snapFromVideo);
document.getElementById('cam-flip').addEventListener('click', () => {
  facing = facing === 'environment' ? 'user' : 'environment';
  startCamera();
});
document.getElementById('file-input').addEventListener('change', (event) => {
  const file = event.target.files?.[0];
  event.target.value = '';
  if (!file) return;
  const image = new Image();
  image.onload = () => {
    addRealPhoto(canvasFromImage(image));
    URL.revokeObjectURL(image.src);
  };
  image.onerror = () => {
    camStatus.textContent = 'That photo could not open. Try a different picture.';
  };
  image.src = URL.createObjectURL(file);
});
document.getElementById('look-file').addEventListener('change', (event) => {
  const file = event.target.files?.[0];
  event.target.value = '';
  if (!file) return;
  const image = new Image();
  image.onload = () => {
    lookPhoto = canvasFromImage(image);
    const entered = document.getElementById('look-photo');
    entered.src = lookPhoto.toDataURL('image/jpeg', 0.92);
    entered.hidden = false;
    genStatus.textContent = 'That photo is the look. Type what it is, then make the picture.';
    updateFinish();
    URL.revokeObjectURL(image.src);
  };
  image.onerror = () => {
    genStatus.textContent = 'That photo could not open. Try a different picture.';
  };
  image.src = URL.createObjectURL(file);
});
document.getElementById('download-doc').addEventListener('click', makePrintableFile);
document.getElementById('retake').addEventListener('click', () => show(makeScreen));
document.getElementById('start-over').addEventListener('click', () => show(makeScreen));
