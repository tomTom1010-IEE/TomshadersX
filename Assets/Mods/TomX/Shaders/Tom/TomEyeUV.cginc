#ifndef TOM_EYE_UV_INC
#define TOM_EYE_UV_INC

float2 TomEyeRotate(float2 uv, float turns)
{
    float s, c;
    sincos(turns * 6.28318530718, s, c);
    uv -= 0.5;
    return float2(c * uv.x - s * uv.y, s * uv.x + c * uv.y) + 0.5;
}

#endif
