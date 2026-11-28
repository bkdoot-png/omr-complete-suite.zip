#!/bin/sh
# Optional: bundle the JS libraries inside the app so PDF/scan tools work offline.
# Run once on a computer with internet, then rebuild the app.
set -e
D="$(dirname "$0")/app/src/main/assets/libs"
mkdir -p "$D"
curl -L -o "$D/pdf-lib.min.js"     https://unpkg.com/pdf-lib@1.17.1/dist/pdf-lib.min.js
curl -L -o "$D/pdf.min.js"         https://cdnjs.cloudflare.com/ajax/libs/pdf.js/3.11.174/pdf.min.js
curl -L -o "$D/pdf.worker.min.js"  https://cdnjs.cloudflare.com/ajax/libs/pdf.js/3.11.174/pdf.worker.min.js
curl -L -o "$D/tesseract.min.js"   https://cdn.jsdelivr.net/npm/tesseract.js@5/dist/tesseract.min.js
echo "Done. Rebuild the app."
