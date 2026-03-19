#define PI 3.1415926535897932384626433832795

varying vec2 vUv;
varying float vTime;

vec2 fade(vec2 t)
{
    return t*t*t*(t*(t*6.0-15.0)+10.0);
}

vec4 permute(vec4 x)
{
    return mod(((x*34.0)+1.0)*x, 289.0);
}

float cnoise(vec2 P)
{
    vec4 Pi = floor(P.xyxy) + vec4(0.0, 0.0, 1.0, 1.0);
    vec4 Pf = fract(P.xyxy) - vec4(0.0, 0.0, 1.0, 1.0);
    Pi = mod(Pi, 289.0);
    vec4 ix = Pi.xzxz;
    vec4 iy = Pi.yyww;
    vec4 fx = Pf.xzxz;
    vec4 fy = Pf.yyww;
    vec4 i = permute(permute(ix) + iy);
    vec4 gx = 2.0 * fract(i * 0.0243902439) - 1.0; // 1/41 = 0.024...
    vec4 gy = abs(gx) - 0.5;
    vec4 tx = floor(gx + 0.5);
    gx = gx - tx;
    vec2 g00 = vec2(gx.x,gy.x);
    vec2 g10 = vec2(gx.y,gy.y);
    vec2 g01 = vec2(gx.z,gy.z);
    vec2 g11 = vec2(gx.w,gy.w);
    vec4 norm = 1.79284291400159 - 0.85373472095314 * vec4(dot(g00, g00), dot(g01, g01), dot(g10, g10), dot(g11, g11));
    g00 *= norm.x;
    g01 *= norm.y;
    g10 *= norm.z;
    g11 *= norm.w;
    float n00 = dot(g00, vec2(fx.x, fy.x));
    float n10 = dot(g10, vec2(fx.y, fy.y));
    float n01 = dot(g01, vec2(fx.z, fy.z));
    float n11 = dot(g11, vec2(fx.w, fy.w));
    vec2 fade_xy = fade(Pf.xy);
    vec2 n_x = mix(vec2(n00, n01), vec2(n10, n11), fade_xy.x);
    float n_xy = mix(n_x.x, n_x.y, fade_xy.y);
    return 2.3 * n_xy;
}

float random(vec2 st) {
    return fract(sin(dot(st.xy, vec2(12.9898, 78.233))) * 43758.5453);
}

vec2 rotate(vec2 uv, float angle) {
    float cosA = cos(angle);
    float sinA = sin(angle);
    return vec2(
        uv.x * cosA - uv.y * sinA,
        uv.x * sinA + uv.y * cosA
    );
}


void main()

// pattern One 
   // gl_FragColor = vec4(vUv, 1.0, 1.0);

// pattern Two
   // gl_FragColor = vec4(vUv, 0.0, 1.0);

// pattern Three
   // gl_FragColor = vec4(vUv.x, vUv.x, vUv.x, 1.0);

// pattern Four
    //    float strength = vUv.x;
    // gl_FragColor = vec4(vec3(strength), 1.0);

// pattern Five
    // float strength = vUv.y;

// pattern Six
    // float strength = 1.0 - vUv.y;

// pattern Seven
    // float strength = vUv.y * 10.0;

// pattern Eight
    // float strength = mod(vUv.y * 10.0, 1.0);

// pattern Nine
    // step(0.5, mod(vUv.y * 10.0, 1.0));

// pattern Ten
    // float strength =  step(0.8, mod(vUv.x * 10.0, 1.0));

// pattern Eleven
    //  float strengthx =  step(0.8, mod(vUv.x  * 10.0, 1.0));
    //  strengthx += step(0.8, mod(vUv.y * 10.0, 1.0));

// pattern Twelve
    //  float strengthx =  step(0.8, mod(vUv.x  * 10.0, 1.0));
    // strengthx *= step(0.8, mod(vUv.y * 10.0, 1.0));

// pattern Thirteen
    // float strengthx =  step(0.8, mod(vUv.x  * 10.0, 1.0));
    // strengthx -= step(0.8, mod(vUv.y * 10.0, 1.0));

// pattern Fourteen
    // float strengthx =  step(0.4, mod(vUv.x  * 10.0, 1.0));
    // strengthx *= step(0.8, mod(vUv.y * 10.0, 1.0));

// pattern Fifteen
    // float barX =  step(0.4, mod(vUv.x  * 10.0, 1.0));
    // barX *= step(0.8, mod(vUv.y * 10.0, 1.0));
    // float barY = step(0.4, mod(vUv.y * 10.0, 1.0));
    // barY *= step(0.8, mod(vUv.x  * 10.0, 1.0));
    // float strength = barX + barY;

// pattern Sixteen
    // float barX =  step(0.4, mod(vUv.x  * 10.0 , 1.0));
    // barX *= step(0.8, mod(vUv.y * 10.0 + 0.2, 1.0));
    // float barY = step(0.4, mod(vUv.y  * 10.0, 1.0));
    // barY *= step(0.8, mod(vUv.x  * 10.0 + 0.2, 1.0));

    // float strength = barX + barY;

// pattern Seventeen
    //  float strength = abs(vUv.x - 0.5);

// pattern Eighteen
    //  float strength = min(abs(vUv.x - 0.5), abs(vUv.y - 0.5));

// pattern Nineteen
    //  float strength = max(abs(vUv.x - 0.5), abs(vUv.y - 0.5));

// pattern Twenty
    //  float strength = step(0.2, max(abs(vUv.x - 0.5), abs(vUv.y - 0.5)));

// pattern Twenty One
    //  float smallS = step(0.2, max(abs(vUv.x - 0.5), abs(vUv.y - 0.5)));
    //  float bigS = 1.0 - step(0.25, max(abs(vUv.x - 0.5), abs(vUv.y - 0.5)));

    //  float strength = bigS * smallS ;
// pattern Twenty Two
    //  float strength = floor(vUv.x * 10.0) / 10.0;

// pattern Twenty Three
    //  float strength = floor(vUv.x * 10.0) / 10.0;
    //  strength *= floor(vUv.y * 10.0) / 10.0;

// pattern Twenty Four

    // float random(vec2 st) {
    // return fract(sin(dot(st.xy, vec2(12.9898, 78.233))) * 43758.5453);
    // }
    // float strength = random(vUv);

// pattern Twenty Five
    // vec2 grid = vec2(floor(vUv.x * 10.0) / 10.0, floor(vUv.y * 10.0) / 10.0);
    // float strength = random(grid);

// pattern Twenty Six
    // vec2 grid = vec2(floor(vUv.x  * 10.0 + vUv.y * 5.0) / 10.0, floor(vUv.y * 10.0) / 10.0);
    // float strength = random(grid);  

// pattern Twenty Seven
    //  float strength = length(vUv); 

// pattern Twenty Eight
    //  float strength = length(vUv - 0.5);
    // or 
    // float strength = distance(vUv, vec2(0.5));  
    // or
    // float strength = distance(vUv, vec2(0.1, 0.1));  

// pattern Twenty Nine

    //   float strength = 1.0 - length(vUv - 0.5);

// pattern Thirty

    //   float strength = 0.01 / distance( vUv, vec2(0.5) );  
    // the edges are never 0 
    // float strength = 0.01 / distance( vUv, vec2(0.5) ) + 0.2;  

// pattern Thirty One
    // vec2 lightUv = vec2(
    //     vUv.x * 0.1 + 0.45, 
    //     vUv.y * 0.5 + 0.25
    //     );
    // float strength = 0.015 / distance( lightUv, vec2(0.5) );  

// pattern Thirty Two
    // vec2 lightUvX = vec2(
    //     vUv.x * 0.1 + 0.45, 
    //     vUv.y * 0.5 + 0.25
    //     );
    // float lightX = 0.015 / distance( lightUvX, vec2(0.5) );

    // vec2 lightUvY = vec2(
    //     vUv.y * 0.1 + 0.45, 
    //     vUv.x * 0.5 + 0.25
    //     );
    // float lightY = 0.015 / distance( lightUvY, vec2(0.5) );

// pattern Thirty Three

    // vec2 rotatedUv = rotate(vUv - 0.5, 0.25 * PI) + 0.5;

    // vec2 lightUvX = vec2(
    //     rotatedUv.x * 0.1 + 0.45, 
    //     rotatedUv.y * 0.5 + 0.25
    //     );
    // float lightX = 0.015 / distance( lightUvX, vec2(0.5) );

    // vec2 lightUvY = vec2(
    //     rotatedUv.y * 0.1 + 0.45, 
    //     rotatedUv.x * 0.5 + 0.25
    //     );
    // float lightY = 0.015 / distance( lightUvY, vec2(0.5) );

    // float strength = lightX + lightY;

// pattern Thirty Four
    // float strength = step(0.2,distance(vUv, vec2(0.5)));

// pattern Thirty Five
    // float strength = step(0.2,abs(distance(vUv, vec2(0.5)) - 0.25));

// pattern Thirty Six
    // vec2 wavedUv = vec2(
    //     vUv.x,
    //     vUv.y + sin(vUv.x * 30.0) * 0.1
    // );

    // float strength = 1.0 - step(0.01,abs(distance(wavedUv, vec2(0.5)) - 0.25));

// pattern Thirty Seven
    // vec2 wavedUv = vec2(
    //     vUv.x + sin(vUv.y * 30.0) * 0.1,
    //     vUv.y + sin(vUv.x * 30.0) * 0.1
    // );
    //    float strength = 1.0 - step(0.01,abs(distance(wavedUv, vec2(0.5)) - 0.25));


// pattern Thirty Eight
    // float angle = atan(vUv.x, vUv.y);
    // float strength = angle;

// pattern Thirty Nine
    // float angle = atan(vUv.x - 0.5, vUv.y - 0.5);
    // float strength = angle;

// pattern Forty
    // float angle = atan(vUv.x - 0.5, vUv.y - 0.5);
    // angle /= PI * 2.0;
    // angle += 0.5;
    // float strength = angle;

// pattern Forty One
    // float angle = atan(vUv.x - 0.5, vUv.y - 0.5);
    // angle /= PI * 2.0;
    // angle += 0.5;
    // angle *= 21.0;
    // angle = mod(angle, 1.0);
    // float strength = angle;

// pattern Forty Two
    // float angle = atan(vUv.x - 0.5, vUv.y - 0.5);
    // angle /= PI * 2.0;
    // angle += 0.5;
    // float strength = sin(angle * 50.0 * PI);

// pattern Forty Three
    // float angle = atan(vUv.x - 0.5, vUv.y - 0.5);
    // angle /= PI * 2.0;
    // angle += 0.5;
    // float sinId = sin(angle * 100.0);

    // float radius = 0.3 + sinId * 0.05;

    // float strength = 1.0 - step(0.01,abs(distance(vUv, vec2(0.5)) - radius));

// Perlin Noise

// vec4 permute(vec4 x)
// {
//     return mod(((x*34.0)+1.0)*x, 289.0);
// }

// float cnoise(vec2 P)
// {
//     vec4 Pi = floor(P.xyxy) + vec4(0.0, 0.0, 1.0, 1.0);
//     vec4 Pf = fract(P.xyxy) - vec4(0.0, 0.0, 1.0, 1.0);
//     Pi = mod(Pi, 289.0);
//     vec4 ix = Pi.xzxz;
//     vec4 iy = Pi.yyww;
//     vec4 fx = Pf.xzxz;
//     vec4 fy = Pf.yyww;
//     vec4 i = permute(permute(ix) + iy);
//     vec4 gx = 2.0 * fract(i * 0.0243902439) - 1.0; // 1/41 = 0.024...
//     vec4 gy = abs(gx) - 0.5;
//     vec4 tx = floor(gx + 0.5);
//     gx = gx - tx;
//     vec2 g00 = vec2(gx.x,gy.x);
//     vec2 g10 = vec2(gx.y,gy.y);
//     vec2 g01 = vec2(gx.z,gy.z);
//     vec2 g11 = vec2(gx.w,gy.w);
//     vec4 norm = 1.79284291400159 - 0.85373472095314 * vec4(dot(g00, g00), dot(g01, g01), dot(g10, g10), dot(g11, g11));
//     g00 *= norm.x;
//     g01 *= norm.y;
//     g10 *= norm.z;
//     g11 *= norm.w;
//     float n00 = dot(g00, vec2(fx.x, fy.x));
//     float n10 = dot(g10, vec2(fx.y, fy.y));
//     float n01 = dot(g01, vec2(fx.z, fy.z));
//     float n11 = dot(g11, vec2(fx.w, fy.w));
//     vec2 fade_xy = fade(Pf.xy);
//     vec2 n_x = mix(vec2(n00, n01), vec2(n10, n11), fade_xy.x);
//     float n_xy = mix(n_x.x, n_x.y, fade_xy.y);
//     return 2.3 * n_xy;
// }

// pattern Forty Four

    // float strength = step(0.2, cnoise(vUv * 10.0));
// pattern Forty Five
    // float strength = 1.0 - abs(cnoise(vUv * 10.0));

// pattern Forty Six
    // float strength = sin(cnoise(vUv * 10.0) * 20.0);
// pattern Forty Seven
    // float strength = step(0.9, sin(cnoise(vUv * 10.0) * 20.0));

// to avoid the pattern being too strong or too weak, we can clamp the strength value between 0 and 1
    // strength = clamp(strength, 0.0, 1.0);




{
 
    float strength = step (- 0.1 * vTime, sin(cnoise(vUv * 0.1) * 100.0));
    // strength *= 0.5 ;
    // strength /= 0.50 * vTime;

    vec3 blackColor = vec3(0.0);
    vec3 whiteColor = vec3(1.0);
    vec3 uvColor = vec3(vUv , 0.77);
    vec3 color = mix(blackColor, uvColor, strength);
    strength = clamp(strength, 0.0, 1.0);


    gl_FragColor = vec4(color, 1.0);


    
    // gl_FragColor = vec4(strength, strength, strength, 1.0);
}