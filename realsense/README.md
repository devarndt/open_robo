# Hardware:
- Intel RealSense D435i
- (i) models have an IMU

# Available Stream Formats:
- List with `rs-enumerate-devices`
```
    Depth       1280x720       Z16         @ 30/15/6 Hz
    Depth        848x480       Z16         @ 90/60/30/15/6 Hz
    Depth        848x100       Z16         @ 300/100 Hz
    Depth        640x480       Z16         @ 90/60/30/15/6 Hz
    Depth        640x360       Z16         @ 90/60/30/15/6 Hz
    Depth        480x270       Z16         @ 90/60/30/15/6 Hz
    Depth        424x240       Z16         @ 90/60/30/15/6 Hz
    Depth        256x144       Z16         @ 300/90 Hz
```


# Optimal Range: [1]
- 0.3m to 3m 
- The minimum depth distance (Min-Z) is approximately 28 cm at maximum resolution. While the camera can detect objects beyond 3 meters, accuracy decreases with distance.


# Suggested Settings: [2]
 - Post-processing enabled!
 - High Accuracy or Medium Density
 - 30FPS or 60FPS

# Tunning Guide: [2]
1. Start by operating at optimal depth resolution for the camera
   - 848x480
14. Avoid Repetitive structure
   - Mitigation: tilt the camera a few degrees (e.g., 20-30
deg) from the horizontal.

# Sources:
[1] FAQ: https://openelab.io/blogs/learn/intel-realsense-d435i-depth-camera-guide-complete-overview

[2] Tuning Guide: https://dev.realsenseai.com/docs/tuning-depth-cameras-for-best-performance/