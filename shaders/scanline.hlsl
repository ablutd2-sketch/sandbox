// Pixel Shader HLSL - efekt skanowania (Scanline) i pulsowania jasnosci
cbuffer FrameConstants : register(b0)
{
    float Time;
    float ScanlineDensity;
    float ScanlineStrength;
    float Padding;
};

struct PSInput
{
    float4 Position : SV_POSITION;
    float2 UV       : TEXCOORD0;
};

Texture2D MainTexture : register(t0);
SamplerState LinearSampler : register(s0);

float4 PSMain(PSInput input) : SV_TARGET
{
    float4 baseColor = MainTexture.Sample(LinearSampler, input.UV);

    // Fala sinusoidalna wzdluz osi Y do efektu linii CRT
    float wave = sin((input.UV.y * ScanlineDensity) + (Time * 4.0f));
    float scanline = 1.0f - (ScanlineStrength * (0.5f + 0.5f * wave));

    baseColor.rgb *= scanline;
    return baseColor;
}
