# Mask3D – Docker Inference

Minimal wrapper to run **Mask3D** using its official Docker container.

## Requirements
- Docker
- NVIDIA GPU + nvidia-container-toolkit

## Structure
```
mask3d-docker-inference/
├── run_mask3d.sh
├── third_party/Mask3D/
└── data/
    └── scene/
        └── compressed_point_cloud.ply
```

## Usage
1. Place your point cloud at:
```
data/scene/compressed_point_cloud.ply
```

2. Run:
```bash
./run_mask3d.sh
```

Outputs are written into:
```
data/scene/
```
