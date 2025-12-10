#!/usr/bin/env bash
set -euo pipefail

# Resolve repo root (directory containing this script)
ROOT_DIR="$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"

MASK3D_DIR="${ROOT_DIR}/third_party/Mask3D"
CHECKPOINT_DIR="${MASK3D_DIR}/checkpoints"
CHECKPOINT_URL="https://zenodo.org/records/10422707/files/mask3d_scannet200_demo.ckpt"
CHECKPOINT_PATH="${CHECKPOINT_DIR}/mask3d_scannet200_demo.ckpt"

echo "[INFO] Repo root: ${ROOT_DIR}"
echo "[INFO] Mask3D dir: ${MASK3D_DIR}"

# --------------------------------------------------------------------
# Clone Mask3D
# --------------------------------------------------------------------
if [ ! -d "${MASK3D_DIR}" ]; then
  echo "[INFO] Cloning Mask3D..."
  mkdir -p "${ROOT_DIR}/third_party"
  git clone https://github.com/behretj/Mask3D.git "${MASK3D_DIR}"
else
  echo "[INFO] Mask3D already exists at ${MASK3D_DIR}, skipping clone."
fi

# --------------------------------------------------------------------
# Download checkpoint
# --------------------------------------------------------------------
mkdir -p "${CHECKPOINT_DIR}"
if [ ! -f "${CHECKPOINT_PATH}" ]; then
  echo "[INFO] Downloading Mask3D checkpoint..."
  wget -O "${CHECKPOINT_PATH}" "${CHECKPOINT_URL}"
else
  echo "[INFO] Checkpoint already present at ${CHECKPOINT_PATH}, skipping download."
fi

# --------------------------------------------------------------------
# Pull Docker image
# --------------------------------------------------------------------
echo "[INFO] Pulling Mask3D Docker image..."
docker pull rupalsaxena/mask3d_docker:latest

echo "[INFO] Setup complete. Put your PCD at:"
echo "       ${ROOT_DIR}/data/scene/pcd.ply"
