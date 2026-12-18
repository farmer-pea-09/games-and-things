const makeScreen = document.getElementById('make');
const cameraScreen = document.getElementById('camera');
const docScreen = document.getElementById('doc');
const promptBox = document.getElementById('prompt');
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
    slotLook.src = aiCanvas.toDataURL('image/jpeg', 0.9);
    slotLook.hidden = false;
    genStatus.textContent = 'Slot 1 has the picture. You can still type in the slot.';
    updateFinish();
  } catch (error) {
    genStatus.textContent = error.message || 'The picture maker did not answer.';
  } finally {
    generateBtn.disabled = false;
    generateBtn.textContent = 'Fill slot 1';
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
      ? 'Slot 2. Fit what it is in the box, then tap the round button.'
      : 'Slot 3. Fit what it is in the box, then tap the round button.';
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
  ctx.lineWidth = 4;
  ctx.strokeRect(x + 2, y + 2, w - 4, h - 4);
  let textTop = y + 36;
  if (source) {
    drawCover(ctx, source, x + 10, y + 10, w - 20, 140);
    textTop = y + 178;
  }
  ctx.fillStyle = '#202124';
  ctx.font = '22px Georgia, serif';
  wrapText(ctx, text, x + 18, textTop, w - 36, 28);
}

function drawPage() {
  const canvas = document.createElement('canvas');
  fitCanvas(canvas, 816, 1056);
  const ctx = canvas.getContext('2d');
  ctx.fillStyle = '#ffffff';
  ctx.fillRect(0, 0, canvas.width, canvas.height);
  const texts = slotTexts();
  const rows = [
    ['Slot 1. What it should look like', aiCanvas, texts[0]],
    ['Slot 2. What it is', realPhotos[0], texts[1]],
    ['Slot 3. What it is', realPhotos[1], texts[2]],
  ];
  rows.forEach((row, index) => {
    const y = 28 + index * 340;
    ctx.fillStyle = '#202124';
    ctx.font = 'bold 26px Georgia, serif';
    ctx.fillText(row[0], 36, y + 28);
    drawSlot(ctx, row[1], row[2], 36, y + 44, 744, 270);
  });

  pageCanvas = canvas;
  const docCtx = docPage.getContext('2d');
  fitCanvas(docPage, canvas.width, canvas.height);
  docCtx.drawImage(canvas, 0, 0);
}

function updateFinish() {
  finishBtn.disabled = slotTexts().some((text) => !text);
}

function showRealSlot(index, photo) {
  const img = slotIs[index];
  img.src = photo.toDataURL('image/jpeg', 0.85);
  img.hidden = false;
}

function addRealPhoto(photo) {
  const index = photoTarget;
  realPhotos[index] = photo;
  showRealSlot(index, photo);
  updateFinish();
  stopCamera();
  show(makeScreen);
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

function escapeXml(text) {
  return text
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;');
}

function textParagraphs(text) {
  const lines = text.split(/\n/);
  return lines.map((line) => `<w:p><w:r><w:rPr><w:sz w:val="24"/></w:rPr><w:t xml:space="preserve">${escapeXml(line || ' ')}</w:t></w:r></w:p>`).join('');
}

function imageParagraph(relId, docId, name, canvas) {
  const maxCx = 6400800;
  const maxCy = 1645920;
  const scale = Math.min(maxCx / canvas.width, maxCy / canvas.height);
  const cx = Math.max(1, Math.round(canvas.width * scale));
  const cy = Math.max(1, Math.round(canvas.height * scale));
  return `<w:p><w:r><w:drawing>
    <wp:inline>
      <wp:extent cx="${cx}" cy="${cy}"/>
      <wp:docPr id="${docId}" name="${name}"/>
      <wp:cNvGraphicFramePr><a:graphicFrameLocks noChangeAspect="1"/></wp:cNvGraphicFramePr>
      <a:graphic>
        <a:graphicData uri="http://schemas.openxmlformats.org/drawingml/2006/picture">
          <pic:pic>
            <pic:nvPicPr><pic:cNvPr id="${docId}" name="${name}"/><pic:cNvPicPr/></pic:nvPicPr>
            <pic:blipFill><a:blip r:embed="${relId}"/><a:stretch><a:fillRect/></a:stretch></pic:blipFill>
            <pic:spPr><a:xfrm><a:off x="0" y="0"/><a:ext cx="${cx}" cy="${cy}"/></a:xfrm><a:prstGeom prst="rect"><a:avLst/></a:prstGeom></pic:spPr>
          </pic:pic>
        </a:graphicData>
      </a:graphic>
    </wp:inline>
  </w:drawing></w:r></w:p>`;
}

async function jpegBytes(canvas) {
  const blob = await new Promise((resolve) => canvas.toBlob(resolve, 'image/jpeg', 0.9));
  return new Uint8Array(await blob.arrayBuffer());
}

async function downloadGoogleDoc() {
  drawPage();
  const texts = slotTexts();
  const pictures = [
    { canvas: aiCanvas, name: 'slot1.jpg', rel: 'rIdImage1' },
    { canvas: realPhotos[0], name: 'slot2.jpg', rel: 'rIdImage2' },
    { canvas: realPhotos[1], name: 'slot3.jpg', rel: 'rIdImage3' },
  ];
  const labels = [
    'Slot 1. What it should look like',
    'Slot 2. What it is',
    'Slot 3. What it is',
  ];
  const rels = [];
  const media = [];
  const rows = [];
  for (let index = 0; index < 3; index += 1) {
    const picture = pictures[index];
    let imageXml = '';
    if (picture.canvas) {
      rels.push(`<Relationship Id="${picture.rel}" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/image" Target="media/${picture.name}"/>`);
      media.push({ name: `word/media/${picture.name}`, data: await jpegBytes(picture.canvas) });
      imageXml = imageParagraph(picture.rel, index + 1, picture.name, picture.canvas);
    }
    rows.push(`<w:tr>
      <w:tc>
        <w:tcPr>
          <w:tcW w:w="10800" w:type="dxa"/>
          <w:tcBorders>
            <w:top w:val="single" w:sz="12" w:space="0" w:color="1A73E8"/>
            <w:left w:val="single" w:sz="12" w:space="0" w:color="1A73E8"/>
            <w:bottom w:val="single" w:sz="12" w:space="0" w:color="1A73E8"/>
            <w:right w:val="single" w:sz="12" w:space="0" w:color="1A73E8"/>
          </w:tcBorders>
        </w:tcPr>
        <w:p><w:r><w:rPr><w:b/><w:sz w:val="28"/></w:rPr><w:t>${labels[index]}</w:t></w:r></w:p>
        ${imageXml}
        ${textParagraphs(texts[index])}
        <w:p><w:r><w:t xml:space="preserve"> </w:t></w:r></w:p>
      </w:tc>
    </w:tr>`);
  }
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
  ${rels.join('\n  ')}
</Relationships>`),
    },
    {
      name: 'word/document.xml',
      data: xml(`<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships" xmlns:wp="http://schemas.openxmlformats.org/drawingml/2006/wordprocessingDrawing" xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main" xmlns:pic="http://schemas.openxmlformats.org/drawingml/2006/picture">
  <w:body>
    <w:tbl>
      <w:tblPr>
        <w:tblW w:w="10800" w:type="dxa"/>
        <w:tblBorders>
          <w:top w:val="nil"/>
          <w:left w:val="nil"/>
          <w:bottom w:val="nil"/>
          <w:right w:val="nil"/>
          <w:insideH w:val="nil"/>
          <w:insideV w:val="nil"/>
        </w:tblBorders>
      </w:tblPr>
      ${rows.join('\n')}
    </w:tbl>
    <w:sectPr>
      <w:pgSz w:w="12240" w:h="15840"/>
      <w:pgMar w:top="720" w:right="720" w:bottom="720" w:left="720" w:header="0" w:footer="0" w:gutter="0"/>
    </w:sectPr>
  </w:body>
</w:document>`),
    },
    ...media,
  ]);
  const link = document.createElement('a');
  link.href = URL.createObjectURL(docx);
  link.download = 'page-picture.docx';
  link.click();
  setTimeout(() => URL.revokeObjectURL(link.href), 2000);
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
  if (slotTexts().some((text) => !text)) return;
  drawPage();
  show(docScreen);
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
document.getElementById('download-doc').addEventListener('click', downloadGoogleDoc);
document.getElementById('retake').addEventListener('click', () => show(makeScreen));
document.getElementById('start-over').addEventListener('click', () => show(makeScreen));
