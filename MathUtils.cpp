#include "MathUtils.hpp"

Vector2 WorldToScreen(Vector3 worldPos, float* matrix, float screenWidth, float screenHeight) {
    Vector2 screenPos = {0, 0};
    float clipX = worldPos.x * matrix[0] + worldPos.y * matrix[4] + worldPos.z * matrix[8] + matrix[12];
    float clipY = worldPos.x * matrix[1] + worldPos.y * matrix[5] + worldPos.z * matrix[9] + matrix[13];
    float clipW = worldPos.x * matrix[3] + worldPos.y * matrix[7] + worldPos.z * matrix[11] + matrix[15];
    
    if (clipW < 0.1f) return screenPos;
    
    float ndcX = clipX / clipW;
    float ndcY = clipY / clipW;
    
    screenPos.x = (screenWidth / 2.0f) * (ndcX + 1.0f);
    screenPos.y = (screenHeight / 2.0f) * (1.0f - ndcY);
    
    return screenPos;
}
