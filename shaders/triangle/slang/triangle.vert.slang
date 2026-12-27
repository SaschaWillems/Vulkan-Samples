/* Copyright (c) 2019-2026, Arm Limited and Contributors
 * Copyright (c) 2026, Sascha Willems
 *
 * SPDX-License-Identifier: Apache-2.0
 *
 * Licensed under the Apache License, Version 2.0 the "License";
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

struct VSOutput
{
    float4 position : SV_Position;
    [[vk::location(0)]] float3 color;
};

static float2 triangle_positions[3] = {
    float2(0.5, -0.5),
    float2(0.5, 0.5),
    float2(-0.5, 0.5)
};

static float3 triangle_colors[3] = {
    float3(1.0, 0.0, 0.0),
    float3(0.0, 1.0, 0.0),
    float3(0.0, 0.0, 1.0)
};

[shader("vertex")]
VSOutput main(uint vertexIndex : SV_VertexID)
{
    VSOutput output;
    output.position = float4(triangle_positions[vertexIndex], 0.5, 1.0);
    output.color = triangle_colors[vertexIndex];
    return output;
}
