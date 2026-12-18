const makeScreen = document.getElementById('make');
const cameraScreen = document.getElementById('camera');
const docScreen = document.getElementById('doc');
const promptBox = document.getElementById('prompt');
const generateBtn = document.getElementById('generate');
const genStatus = document.getElementById('gen-status');
const aiWrap = document.getElementById('ai-wrap');
const aiImage = document.getElementById('ai-image');
const toCamera = document.getElementById('to-camera');
const video = document.getElementById('cam');
const view = document.getElementById('view');
const viewCtx = view.getContext('2d');
const shotFrame = document.getElementById('shot-frame');
const slotLabel = document.getElementById('slot-label');
const camStatus = document.getElementById('cam-status');
const docPage = document.getElementById('doc-page');

let stream = null;
let facing = 'environment';
let aiCanvas = null;
let realPhotos = [];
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
  const scale = Math.min(w / sw, h / sh);
  const dw = sw * scale;
  const dh = sh * scale;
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

async function generatePicture() {
  idea = promptBox.value.trim();
  if (!idea) {
    genStatus.textContent = 'Type what the picture should be.';
    promptBox.focus();
    return;
  }
  generateBtn.disabled = true;
  toCamera.disabled = true;
  generateBtn.textContent = 'Making';
  genStatus.textContent = 'The AI image generator is making the picture…';
  try {
    const seed = Math.floor(Math.random() * 1e9);
    const prompt = `${idea}, one clear picture, centered, no words, no letters`;
    const url = `https://image.pollinations.ai/prompt/${encodeURIComponent(prompt)}?width=768&height=768&seed=${seed}&safe=true`;
    const blob = await fetchPicture(url);
    if (!blob.type.startsWith('image/')) throw new Error('The picture maker did not send a picture.');
    const blobUrl = URL.createObjectURL(blob);
    try {
      const image = await loadImage(blobUrl);
      aiCanvas = canvasFromImage(image);
    } finally {
      URL.revokeObjectURL(blobUrl);
    }
    aiImage.src = aiCanvas.toDataURL('image/jpeg', 0.9);
    aiWrap.hidden = false;
    aiWrap.classList.remove('hidden');
    toCamera.disabled = false;
    genStatus.textContent = 'Slot 1 is ready. Next, take two photos of what it is.';
  } catch (error) {
    genStatus.textContent = error.message || 'The picture maker did not answer.';
  } finally {
    generateBtn.disabled = false;
    generateBtn.textContent = 'Make the picture';
  }
}

async function openCameraStream() {
  const tries = [
    { facingMode: { exact: facing }, width: { ideal: 1280 }, height: { ideal: 720 } },
    { facingMode: { ideal: facing }, width: { ideal: 1280 }, height: { ideal: 720 } },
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
  slotLabel.textContent = realPhotos.length === 0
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
    camStatus.textContent = realPhotos.length === 0
      ? 'Slot 2 of 3. Fit what it is in the box, then tap the round button.'
      : 'Slot 3 of 3. Fit what it is in the box, then tap the round button.';
  } catch (err) {
    camStatus.textContent = realPhotos.length === 0
      ? 'Camera did not open. Tap Photos for slot 2, what it is.'
      : 'Slot 2 is saved. Tap Photos for slot 3, what it is.';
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

function cropVideoToFrame() {
  const rect = frameRectOnScreen();
  const box = video.getBoundingClientRect();
  const map = coverMap(video.videoWidth, video.videoHeight, box.width || window.innerWidth, box.height || window.innerHeight);
  let x = (rect.x - box.left - map.ox) / map.scale;
  let y = (rect.y - box.top - map.oy) / map.scale;
  let w = rect.w / map.scale;
  let h = rect.h / map.scale;
  x = Math.max(0, Math.min(video.videoWidth - 1, x));
  y = Math.max(0, Math.min(video.videoHeight - 1, y));
  w = Math.max(1, Math.min(video.videoWidth - x, w));
  h = Math.max(1, Math.min(video.videoHeight - y, h));
  const canvas = document.createElement('canvas');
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

function drawSlot(ctx, source, x, y, w, h) {
  ctx.fillStyle = '#ffffff';
  ctx.fillRect(x, y, w, h);
  ctx.strokeStyle = '#1a73e8';
  ctx.lineWidth = 4;
  ctx.strokeRect(x + 2, y + 2, w - 4, h - 4);
  if (source) drawCover(ctx, source, x, y, w, h);
}

function drawPage() {
  const canvas = document.createElement('canvas');
  fitCanvas(canvas, 816, 1056);
  const ctx = canvas.getContext('2d');
  ctx.fillStyle = '#ffffff';
  ctx.fillRect(0, 0, canvas.width, canvas.height);
  ctx.fillStyle = '#202124';
  ctx.font = 'bold 28px Georgia, serif';
  ctx.fillText('What it should look like', 36, 64);
  drawSlot(ctx, aiCanvas, 36, 84, 744, 470);

  ctx.fillStyle = '#202124';
  ctx.font = 'bold 28px Georgia, serif';
  ctx.fillText('What it is', 36, 610);
  drawSlot(ctx, realPhotos[0], 36, 630, 360, 380);
  drawSlot(ctx, realPhotos[1], 420, 630, 360, 380);

  pageCanvas = canvas;
  const docCtx = docPage.getContext('2d');
  fitCanvas(docPage, canvas.width, canvas.height);
  docCtx.drawImage(canvas, 0, 0);
}

function addRealPhoto(photo) {
  realPhotos.push(photo);
  if (realPhotos.length < 2) {
    slotLabel.textContent = 'Slot 3. Photograph what it is.';
    camStatus.textContent = 'Slot 2 is saved. Now take slot 3, the second picture of what it is.';
    if (!stream && !video.videoWidth) startCamera();
    else show(cameraScreen);
    return;
  }
  stopCamera();
  drawPage();
  show(docScreen);
}

function snapFromVideo() {
  if (!video.videoWidth) {
    camStatus.textContent = 'Camera is not ready. Tap Photos and choose a picture of the page.';
    return;
  }
  try {
    addRealPhoto(cropVideoToFrame());
  } catch (err) {
    camStatus.textContent = 'That photo did not save. Tap the round button again, or tap Photos.';
  }
}

function crc32(bytes) {
  let c = ~0;
  for (let i = 0; i < bytes.length; i += 1) {
    c ^= bytes[i];
    for (let bit = 0; bit < 8; bit += 1) c = (c >>> 1) ^ (0xedb88320 & -(c & 1));
  }
  return ~c >>> 0;
}

function zipStore(files) {
  const encoder = new TextEncoder();
  const parts = [];
  const central = [];
  let offset = 0;
  for (const file of files) {
    const name = encoder.encode(file.name);
    const crc = crc32(file.data);
    const local = new Uint8Array(30 + name.length);
    const view = new DataView(local.buffer);
    view.setUint32(0, 0x04034b50, true);
    view.setUint16(4, 20, true);
    view.setUint32(14, crc, true);
    view.setUint32(18, file.data.length, true);
    view.setUint32(22, file.data.length, true);
    view.setUint16(26, name.length, true);
    local.set(name, 30);
    parts.push(local, file.data);
    const cen = new Uint8Array(46 + name.length);
    const cenView = new DataView(cen.buffer);
    cenView.setUint32(0, 0x02014b50, true);
    cenView.setUint16(4, 20, true);
    cenView.setUint16(6, 20, true);
    cenView.setUint32(16, crc, true);
    cenView.setUint32(20, file.data.length, true);
    cenView.setUint32(24, file.data.length, true);
    cenView.setUint16(28, name.length, true);
    cenView.setUint32(42, offset, true);
    cen.set(name, 46);
    central.push(cen);
    offset += local.length + file.data.length;
  }
  const centralSize = central.reduce((sum, part) => sum + part.length, 0);
  const end = new Uint8Array(22);
  const endView = new DataView(end.buffer);
  endView.setUint32(0, 0x06054b50, true);
  endView.setUint16(8, files.length, true);
  endView.setUint16(10, files.length, true);
  endView.setUint32(12, centralSize, true);
  endView.setUint32(16, offset, true);
  return new Blob([...parts, ...central, end], {
    type: 'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
  });
}

function xml(text) {
  return new TextEncoder().encode(text);
}

async function downloadGoogleDoc() {
  if (!pageCanvas) return;
  const blob = await new Promise((resolve) => pageCanvas.toBlob(resolve, 'image/jpeg', 0.9));
  const image = new Uint8Array(await blob.arrayBuffer());
  const cx = 7772400;
  const cy = 10058400;
  const docx = zipStore([
    {
      name: '[Content_Types].xml',
      data: xml(`<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
  <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
  <Default Extension="xml" ContentType="application/xml"/>
  <Default Extension="jpeg" ContentType="image/jpeg"/>
  <Override PartName="/word/document.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.document.main+xml"/>
</Types>`),
    },
    {
      name: '_rels/.rels',
      data: xml(`<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
  <Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="word/document.xml"/>
</Relationships>`),
    },
    {
      name: 'word/_rels/document.xml.rels',
      data: xml(`<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
  <Relationship Id="rIdImage" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/image" Target="media/page.jpg"/>
</Relationships>`),
    },
    {
      name: 'word/document.xml',
      data: xml(`<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships" xmlns:wp="http://schemas.openxmlformats.org/drawingml/2006/wordprocessingDrawing" xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main" xmlns:pic="http://schemas.openxmlformats.org/drawingml/2006/picture">
  <w:body>
    <w:p>
      <w:r>
        <w:drawing>
          <wp:anchor distT="0" distB="0" distL="0" distR="0" simplePos="0" relativeHeight="251658240" behindDoc="0" locked="0" layoutInCell="1" allowOverlap="1">
            <wp:simplePos x="0" y="0"/>
            <wp:positionH relativeFrom="page"><wp:posOffset>0</wp:posOffset></wp:positionH>
            <wp:positionV relativeFrom="page"><wp:posOffset>0</wp:posOffset></wp:positionV>
            <wp:extent cx="${cx}" cy="${cy}"/>
            <wp:effectExtent l="0" t="0" r="0" b="0"/>
            <wp:wrapNone/>
            <wp:docPr id="1" name="Whole page"/>
            <wp:cNvGraphicFramePr><a:graphicFrameLocks noChangeAspect="1"/></wp:cNvGraphicFramePr>
            <a:graphic>
              <a:graphicData uri="http://schemas.openxmlformats.org/drawingml/2006/picture">
                <pic:pic>
                  <pic:nvPicPr><pic:cNvPr id="0" name="page.jpg"/><pic:cNvPicPr/></pic:nvPicPr>
                  <pic:blipFill><a:blip r:embed="rIdImage"/><a:stretch><a:fillRect/></a:stretch></pic:blipFill>
                  <pic:spPr><a:xfrm><a:off x="0" y="0"/><a:ext cx="${cx}" cy="${cy}"/></a:xfrm><a:prstGeom prst="rect"><a:avLst/></a:prstGeom></pic:spPr>
                </pic:pic>
              </a:graphicData>
            </a:graphic>
          </wp:anchor>
        </w:drawing>
      </w:r>
    </w:p>
    <w:sectPr>
      <w:pgSz w:w="12240" w:h="15840"/>
      <w:pgMar w:top="0" w:right="0" w:bottom="0" w:left="0" w:header="0" w:footer="0" w:gutter="0"/>
    </w:sectPr>
  </w:body>
</w:document>`),
    },
    { name: 'word/media/page.jpg', data: image },
  ]);
  const link = document.createElement('a');
  link.href = URL.createObjectURL(docx);
  link.download = 'page-picture.docx';
  link.click();
  setTimeout(() => URL.revokeObjectURL(link.href), 2000);
}

generateBtn.addEventListener('click', generatePicture);
toCamera.addEventListener('click', () => {
  realPhotos = [];
  startCamera();
});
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
document.getElementById('download-doc').addEventListener('click', downloadGoogleDoc);
document.getElementById('retake').addEventListener('click', () => {
  realPhotos = [];
  startCamera();
});
document.getElementById('start-over').addEventListener('click', () => show(makeScreen));
