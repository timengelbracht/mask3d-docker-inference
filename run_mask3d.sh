#!/usr/bin/env bash
set -euo pipefail

# Resolve repo root
ROOT_DIR="$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"

MASK3D_DIR="${ROOT_DIR}/third_party/Mask3D"
WORKSPACE="${ROOT_DIR}/data/scene"
INPUT_PCD="${WORKSPACE}/pcd.ply"
MESH_PLY="${WORKSPACE}/mesh.ply"
CONTAINER_NAME="mask3d_docker"

echo "[INFO] Repo root:   ${ROOT_DIR}"
echo "[INFO] Mask3D dir:  ${MASK3D_DIR}"
echo "[INFO] Workspace:   ${WORKSPACE}"

# --------------------------------------------------------------------
# Sanity checks
# --------------------------------------------------------------------
if [ ! -d "${MASK3D_DIR}" ]; then
  echo "[ERROR] Mask3D directory not found at ${MASK3D_DIR}"
  echo "        Run ./setup_mask3d.sh first."
  exit 1
fi

if [ ! -d "${WORKSPACE}" ]; then
  echo "[INFO] Creating workspace directory: ${WORKSPACE}"
  mkdir -p "${WORKSPACE}"
fi

if [ ! -f "${INPUT_PCD}" ] && [ ! -f "${MESH_PLY}" ]; then
  echo "[ERROR] No input point cloud found."
  echo "        Expected either:"
  echo "          ${INPUT_PCD}  (preferred) or"
  echo "          ${MESH_PLY}   (already renamed)."
  exit 1
fi

# If pcd.ply exists but mesh.ply doesn't, rename (or copy) it.
if [ -f "${INPUT_PCD}" ] && [ ! -f "${MESH_PLY}" ]; then
  echo "[INFO] Renaming pcd.ply -> mesh.ply for Mask3D."
  mv "${INPUT_PCD}" "${MESH_PLY}"
fi

# --------------------------------------------------------------------
# Remove any existing container with the same name
# --------------------------------------------------------------------
echo "[INFO] Removing any existing container named ${CONTAINER_NAME}..."
docker rm -f "${CONTAINER_NAME}" 2>/dev/null || true

# --------------------------------------------------------------------
# Run Mask3D in Docker
# --------------------------------------------------------------------
echo "[INFO] Running Mask3D in Docker..."

docker run --gpus all -it --rm \
  --name "${CONTAINER_NAME}" \
  -v "${ROOT_DIR}:${ROOT_DIR}" \
  -w "${MASK3D_DIR}" \
  rupalsaxena/mask3d_docker:latest \
  -c "python mask3d.py --seed 42 --workspace ${WORKSPACE} --pcd && chmod -R 777 ${WORKSPACE}"

STATUS=$?

if [ ${STATUS} -ne 0 ]; then
  echo "[ERROR] Mask3D Docker command failed with status ${STATUS}"
  exit ${STATUS}
fi

echo "[INFO] Mask3D processing complete."
echo "[INFO] Check outputs under:"
echo "       ${WORKSPACE}"

