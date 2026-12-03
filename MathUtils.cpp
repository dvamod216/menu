#include "MathUtils.hpp"

#include <cstddef>
#include <limits>

namespace {

// Multiplies a column-major 4x4 matrix by a homogeneous 4D column vector.
void MultiplyMatrixVector(const float matrix[16], const float vector[4],
                          float result[4]) {
    for (std::size_t row = 0; row < 4; ++row) {
        result[row] = 0.0f;
        for (std::size_t column = 0; column < 4; ++column) {
            result[row] += matrix[column * 4 + row] * vector[column];
        }
    }
}

} // namespace

Vector2 ProjectToScreen(Vector3 worldPos, float* viewMatrix,
                        float screenWidth, float screenHeight) {
    const Vector2 invalidPosition = {0.0f, 0.0f};
    if (viewMatrix == nullptr || screenWidth <= 0.0f || screenHeight <= 0.0f) {
        return invalidPosition;
    }

    const float worldPosition[4] = {worldPos.x, worldPos.y, worldPos.z, 1.0f};
    float clipPosition[4];
    MultiplyMatrixVector(viewMatrix, worldPosition, clipPosition);

    if (clipPosition[3] <= std::numeric_limits<float>::epsilon()) {
        return invalidPosition;
    }

    const float ndcX = clipPosition[0] / clipPosition[3];
    const float ndcY = clipPosition[1] / clipPosition[3];

    return {
        (ndcX + 1.0f) * (screenWidth * 0.5f),
        (1.0f - ndcY) * (screenHeight * 0.5f)
    };
}
