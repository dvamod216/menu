#ifndef MATHUTILS_HPP
#define MATHUTILS_HPP

struct Vector2 { float x, y; };
struct Vector3 { float x, y, z; };

Vector2 WorldToScreen(Vector3 worldPos, float* matrix, float screenWidth, float screenHeight);

#endif
