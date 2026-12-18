const gate = document.getElementById('gate');
const cameraScreen = document.getElementById('camera');
const busyScreen = document.getElementById('busy');
const resultScreen = document.getElementById('result');
const video = document.getElementById('cam');
const view = document.getElementById('view');
const viewCtx = view.getContext('2d');
const pageFrame = document.getElementById('page-frame');
const camStatus = document.getElementById('cam-status');
const preview = document.getElementById('preview');
const rawShot = document.getElementById('raw-shot');
const pageShot = document.getElementById('page-shot');

let stream = null;
let facing = 'environment';
let viewLoop = 0;
let lastPageUrl = '';

function show(screen) {
  for (const node of [gate, cameraScreen, busyScreen, resultScreen]) {
    const on = node === screen;
    node.hidden = !on;
    node.classList.toggle('hidden', !on);
  }
}

function fitCanvas(canvas, width, height) {
  canvas.width = Math.max(1, Math.round(width));
  canvas.height = Math.max(1, Math.round(height));
}

function copyCanvas(from, to) {
  fitCanvas(to, from.width, from.height);
  to.getContext('2d').drawImage(from, 0, 0);
}

function coverMap(srcW, srcH, viewW, viewH) {
  const scale = Math.max(viewW / srcW, viewH / srcH);
  return {
    scale,
    ox: (viewW - srcW * scale) / 2,
    oy: (viewH - srcH * scale) / 2,
  };
}

function frameRectOnScreen() {
  const box = pageFrame.getBoundingClientRect();
  return { x: box.left, y: box.top, w: box.width, h: box.height };
}

function screenRectToSource(rect, srcW, srcH, viewW, viewH) {
  const map = coverMap(srcW, srcH, viewW, viewH);
  const x = (rect.x - map.ox) / map.scale;
  const y = (rect.y - map.oy) / map.scale;
  const w = rect.w / map.scale;
  const h = rect.h / map.scale;
  const left = Math.max(0, Math.min(srcW - 1, x));
  const top = Math.max(0, Math.min(srcH - 1, y));
  return {
    x: left,
    y: top,
    w: Math.max(1, Math.min(srcW - left, w)),
    h: Math.max(1, Math.min(srcH - top, h)),
  };
}

function cropCanvas(source, rect) {
  const canvas = document.createElement('canvas');
  fitCanvas(canvas, rect.w, rect.h);
  canvas.getContext('2d').drawImage(
    source,
    rect.x,
    rect.y,
    rect.w,
    rect.h,
    0,
    0,
    canvas.width,
    canvas.height
  );
  return canvas;
}

function brightness(r, g, b) {
  return 0.2126 * r + 0.7152 * g + 0.0722 * b;
}

function findPageBox(canvas) {
  const maxSide = 220;
  const scale = Math.min(1, maxSide / Math.max(canvas.width, canvas.height));
  const w = Math.max(8, Math.round(canvas.width * scale));
  const h = Math.max(8, Math.round(canvas.height * scale));
  const small = document.createElement('canvas');
  fitCanvas(small, w, h);
  const ctx = small.getContext('2d', { willReadFrequently: true });
  ctx.drawImage(canvas, 0, 0, w, h);
  const { data } = ctx.getImageData(0, 0, w, h);

  const values = new Float32Array(w * h);
  let sum = 0;
  for (let i = 0, p = 0; i < data.length; i += 4, p += 1) {
    const v = brightness(data[i], data[i + 1], data[i + 2]);
    values[p] = v;
    sum += v;
  }
  const mean = sum / values.length;
  const cutoff = Math.max(145, mean + 18);

  const rowHits = new Int32Array(h);
  const colHits = new Int32Array(w);
  for (let y = 0; y < h; y += 1) {
    for (let x = 0; x < w; x += 1) {
      if (values[y * w + x] >= cutoff) {
        rowHits[y] += 1;
        colHits[x] += 1;
      }
    }
  }

  const rowNeed = Math.max(3, Math.round(w * 0.28));
  const colNeed = Math.max(3, Math.round(h * 0.28));
  let top = 0;
  let bottom = h - 1;
  let left = 0;
  let right = w - 1;
  while (top < h && rowHits[top] < rowNeed) top += 1;
  while (bottom > top && rowHits[bottom] < rowNeed) bottom -= 1;
  while (left < w && colHits[left] < colNeed) left += 1;
  while (right > left && colHits[right] < colNeed) right -= 1;

  const boxW = right - left + 1;
  const boxH = bottom - top + 1;
  if (boxW < w * 0.35 || boxH < h * 0.35) {
    return { x: 0, y: 0, w: canvas.width, h: canvas.height };
  }

  const padX = Math.round(boxW * 0.03);
  const padY = Math.round(boxH * 0.03);
  const sx = Math.max(0, left - padX) / scale;
  const sy = Math.max(0, top - padY) / scale;
  const sw = Math.min(canvas.width - sx, (boxW + padX * 2) / scale);
  const sh = Math.min(canvas.height - sy, (boxH + padY * 2) / scale);
  return { x: sx, y: sy, w: sw, h: sh };
}

function makePagePhoto(source) {
  const box = findPageBox(source);
  const cropped = cropCanvas(source, box);
  const canvas = document.createElement('canvas');
  const targetH = 1100;
  const scale = targetH / cropped.height;
  fitCanvas(canvas, cropped.width * scale, targetH);
  const ctx = canvas.getContext('2d', { willReadFrequently: true });
  ctx.drawImage(cropped, 0, 0, canvas.width, canvas.height);

  const image = ctx.getImageData(0, 0, canvas.width, canvas.height);
  const data = image.data;
  let min = 255;
  let max = 0;
  for (let i = 0; i < data.length; i += 4) {
    const v = brightness(data[i], data[i + 1], data[i + 2]);
    if (v < min) min = v;
    if (v > max) max = v;
  }
  const span = Math.max(24, max - min);
  for (let i = 0; i < data.length; i += 4) {
    const v = brightness(data[i], data[i + 1], data[i + 2]);
    let t = (v - min) / span;
    t = t < 0.42 ? t * 0.55 : 0.55 + (t - 0.42) * 1.15;
    t = Math.max(0, Math.min(1, t));
    const ink = Math.round(t * 255);
    data[i] = ink;
    data[i + 1] = ink;
    data[i + 2] = ink;
  }
  ctx.putImageData(image, 0, 0);
  return canvas;
}

function paintViewFrame() {
  const w = view.clientWidth || window.innerWidth;
  const h = view.clientHeight || window.innerHeight;
  if (view.width !== w || view.height !== h) fitCanvas(view, w, h);
  if (video.videoWidth) {
    const map = coverMap(video.videoWidth, video.videoHeight, w, h);
    viewCtx.drawImage(
      video,
      map.ox,
      map.oy,
      video.videoWidth * map.scale,
      video.videoHeight * map.scale
    );
  } else {
    viewCtx.fillStyle = '#000';
    viewCtx.fillRect(0, 0, w, h);
  }
  viewLoop = requestAnimationFrame(paintViewFrame);
}

async function startCamera() {
  stopCamera();
  camStatus.textContent = 'Starting camera…';
  show(cameraScreen);
  try {
    stream = await navigator.mediaDevices.getUserMedia({
      audio: false,
      video: { facingMode: { ideal: facing }, width: { ideal: 1280 }, height: { ideal: 720 } },
    });
    video.srcObject = stream;
    await video.play();
    camStatus.textContent = 'Line the printed page up with the white box, then tap the shutter.';
    if (!viewLoop) viewLoop = requestAnimationFrame(paintViewFrame);
  } catch (err) {
    camStatus.textContent = 'Camera blocked. Go back and pick a photo or the sample page.';
  }
}

function stopCamera() {
  if (viewLoop) cancelAnimationFrame(viewLoop);
  viewLoop = 0;
  stream?.getTracks().forEach((track) => track.stop());
  stream = null;
  video.srcObject = null;
  viewCtx.fillStyle = '#000';
  viewCtx.fillRect(0, 0, view.width || 1, view.height || 1);
}

function canvasFromImage(image) {
  const canvas = document.createElement('canvas');
  fitCanvas(canvas, image.naturalWidth || image.width, image.naturalHeight || image.height);
  canvas.getContext('2d').drawImage(image, 0, 0);
  return canvas;
}

function makeSamplePhoto() {
  const canvas = document.createElement('canvas');
  fitCanvas(canvas, 900, 1200);
  const ctx = canvas.getContext('2d');
  ctx.fillStyle = '#6b4a2b';
  ctx.fillRect(0, 0, canvas.width, canvas.height);
  ctx.fillStyle = '#5a3c22';
  for (let y = 0; y < canvas.height; y += 28) {
    ctx.fillRect(0, y, canvas.width, 8);
  }

  ctx.save();
  ctx.translate(450, 610);
  ctx.rotate(-0.06);
  ctx.fillStyle = '#f7f1e4';
  ctx.fillRect(-250, -340, 500, 680);
  ctx.strokeStyle = '#d7cbb6';
  ctx.lineWidth = 4;
  ctx.strokeRect(-250, -340, 500, 680);

  ctx.fillStyle = '#1d2430';
  ctx.font = 'bold 36px Georgia, serif';
  ctx.fillText('Oak Street News', -210, -270);
  ctx.font = '20px Georgia, serif';
  ctx.fillText('Printed page sample', -210, -232);
  ctx.strokeStyle = '#1d2430';
  ctx.beginPath();
  ctx.moveTo(-210, -214);
  ctx.lineTo(210, -214);
  ctx.stroke();

  ctx.font = '18px Georgia, serif';
  const lines = [
    'The town library opened a new reading',
    'room today. Kids brought drawings,',
    'parents brought cookies, and the',
    'mayor read a story about a lost cat.',
    '',
    'After the story, everyone walked to',
    'the park and flew paper planes.',
    'The longest flight landed by the',
    'oak tree near the fountain.',
  ];
  lines.forEach((line, i) => ctx.fillText(line, -210, -170 + i * 28));

  ctx.fillStyle = '#2a9d8f';
  ctx.fillRect(-80, 160, 160, 110);
  ctx.fillStyle = '#e9c46a';
  ctx.beginPath();
  ctx.arc(0, 200, 28, 0, Math.PI * 2);
  ctx.fill();
  ctx.fillStyle = '#1d2430';
  ctx.font = '16px Georgia, serif';
  ctx.fillText('Park day photo', -62, 292);
  ctx.restore();
  return canvas;
}

async function startFromPhoto(sourceCanvas, framedRect) {
  copyCanvas(sourceCanvas, preview);
  show(busyScreen);
  await new Promise((resolve) => setTimeout(resolve, 280));

  const working = framedRect ? cropCanvas(sourceCanvas, framedRect) : sourceCanvas;
  const pagePhoto = makePagePhoto(working);
  copyCanvas(sourceCanvas, rawShot);
  copyCanvas(pagePhoto, pageShot);
  lastPageUrl = pagePhoto.toDataURL('image/png');
  show(resultScreen);
}

function snapFromVideo() {
  if (!video.videoWidth) {
    camStatus.textContent = 'Camera is not ready yet.';
    return;
  }
  const canvas = document.createElement('canvas');
  fitCanvas(canvas, video.videoWidth, video.videoHeight);
  canvas.getContext('2d').drawImage(video, 0, 0);
  const framed = screenRectToSource(
    frameRectOnScreen(),
    video.videoWidth,
    video.videoHeight,
    view.clientWidth || window.innerWidth,
    view.clientHeight || window.innerHeight
  );
  stopCamera();
  startFromPhoto(canvas, framed);
}

function downloadPagePhoto() {
  if (!lastPageUrl) return;
  const link = document.createElement('a');
  link.href = lastPageUrl;
  link.download = 'page-photo.png';
  link.click();
}

document.getElementById('open-cam').addEventListener('click', startCamera);
document.getElementById('cam-cancel').addEventListener('click', () => {
  stopCamera();
  show(gate);
});
document.getElementById('cam-flip').addEventListener('click', () => {
  facing = facing === 'environment' ? 'user' : 'environment';
  startCamera();
});
document.getElementById('shutter').addEventListener('click', snapFromVideo);
document.getElementById('file-input').addEventListener('change', (event) => {
  const file = event.target.files?.[0];
  event.target.value = '';
  if (!file) return;
  const image = new Image();
  image.onload = () => {
    startFromPhoto(canvasFromImage(image));
    URL.revokeObjectURL(image.src);
  };
  image.src = URL.createObjectURL(file);
});
document.getElementById('sample-btn').addEventListener('click', () => {
  startFromPhoto(makeSamplePhoto());
});
document.getElementById('download-btn').addEventListener('click', downloadPagePhoto);
document.getElementById('scan-again').addEventListener('click', startCamera);
document.getElementById('result-back').addEventListener('click', () => show(gate));
