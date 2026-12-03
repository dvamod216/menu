#ifndef MATHUTILS_HPP
#define MATHUTILS_HPP

struct Vector2 { float x, y; };
struct Vector3 { float x, y, z; };

// viewMatrix is a column-major 4x4 transform from world space to clip space.
Vector2 ProjectToScreen(Vector3 worldPos, float* viewMatrix,
                        float screenWidth, float screenHeight);

#endif
