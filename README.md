# Mask3D – Docker Inference (Minimal Wrapper)

This repository provides a lightweight wrapper to run **Mask3D** inside its official Docker container.  
It automatically prepares the Mask3D repository, downloads checkpoints, and runs the model on your point cloud.

---

## Requirements
- Docker
- NVIDIA GPU + nvidia-container-toolkit enabled

---

## Repository Structure
```
mask3d-docker-inference/
├── run_mask3d.sh
├── third_party/
│   └── Mask3D/              # auto-cloned on first run
└── data/
    └── scene/
        ├── compressed_point_cloud.ply   # your input
        └── (outputs written here)
```

---

## Setup

### 1️⃣ Place your point cloud

Your input **must be**:

```
data/scene/compressed_point_cloud.ply
```

The script will automatically rename it to `mesh.ply` (required by Mask3D).

---

## Running Mask3D

Execute:

```bash
./run_mask3d.sh
```

The script will:

1. Clone the Mask3D repo into `third_party/Mask3D/` (if missing)
2. Download `mask3d_scannet200_demo.ckpt` into `Mask3D/checkpoints/`
3. Start the Docker container `rupalsaxena/mask3d_docker:latest`
4. Run:
   ```
   python mask3d.py --seed 42 --workspace data/scene --pcd
   ```
5. Write outputs back into:
   ```
   data/scene/
   ```

---

## Output

Mask3D writes the following into your scene directory:

- **instance masks (.ply / .npz)**
- **colored segmentation point cloud**
- **label mapping file**

The script does not modify your input except renaming `compressed_point_cloud.ply` → `mesh.ply`.

---

## Notes

- You do **not** need to install Mask3D locally — everything runs inside Docker.
- If Mask3D updates, you can manually update the submodule:
  ```bash
  cd third_party/Mask3D
  git pull
  ```
