// @name    orrery
// @uses    background
// @author  R. J. Steinhagen (GSI/FAIR), written with Claude for this deck
// @source  own work
// @licence the deck's own
// @still   40
// @channel0 orrery-slate.jpg wrap=clamp
// @channel1 fair-gsi-logo.png wrap=clamp
// @channel2 orrery-master.png wrap=clamp
// @channel3 orrery-master-takeaway.png wrap=clamp
// @param   style float 0.0 0.0 3.0
// @param   cx    float 0.78 -1.0 2.0
// @param   cy    float 0.62 -1.0 2.0
// @param   scale float 0.42 0.05 3.0
// @param   tilt  float 0.42 0.1 1.0
// @param   year  float 30.0 1.0 600.0
// @param   bar   float 0.0 0.0 1.0
// @param   dim   float 1.0 0.0 3.0

// A small solar system behind a slide's words: the Sun, Mercury to Saturn on their orbits, the main asteroid belt
// (2.0-3.4 AU, about 4 000 bodies) with the Kirkwood gaps that Jupiter's 3:1, 5:2, 7:3 and 2:1 mean-motion resonances
// clear out of it -- the solar system's resonance lines -- and Jupiter's Trojans, 60 degrees ahead of and behind it.
// Every body keeps Kepler's third law (period ~ a^1.5); the radii are compressed (rho ~ a^0.6) so that the inner
// planets and the belt fit beside Jupiter. The belt is 56 rings, each turning at its own rate and cut into cells that
// hold at most one asteroid, so a pixel looks only at the 15 cells around it.
// `style`: 0 chalk on the Rennes keynote's slate, 1 deep space, 2 a pale watermark on the GSI content master,
// 3 the same on the take-away master (the watermark keeps off the logos and the bar); 0 and 1 draw the FAIR/GSI logo
// where the keynote masters have it and, with `bar=1`, the take-away bar. `cx`, `cy`: the Sun in slide widths and
// heights; `scale`: Jupiter's orbit in slide widths; `tilt`: the cosine of the view's inclination; `year`: seconds
// per Earth year; `dim`: the strength of the belt and the orbits.

const float TAU = 6.28318530718;
const float AJ  = 5.2026; // Jupiter's semi-major axis in AU
const float PW  = 0.6;    // the radial compression

float hash12(vec2 p) {
    vec3 p3 = fract(vec3(p.xyx) * 0.1031);
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.x + p3.y) * p3.z);
}

vec3 hash32(vec2 p) {
    vec3 p3 = fract(vec3(p.xyx) * vec3(0.1031, 0.1030, 0.0973));
    p3 += dot(p3, p3.yxz + 33.33);
    return fract((p3.xxy + p3.yzz) * p3.zyx);
}

float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f      = f * f * (3.0 - 2.0 * f);
    return mix(mix(hash12(i), hash12(i + vec2(1.0, 0.0)), f.x), mix(hash12(i + vec2(0.0, 1.0)), hash12(i + vec2(1.0, 1.0)), f.x), f.y);
}

float rhoOf(float a) { return pow(a / AJ, PW); }
float aOf(float rho) { return AJ * pow(max(rho, 1e-4), 1.0 / PW); }
float omegaOf(float a) { return TAU / (year * pow(a, 1.5)); }

float gap(float a, float at, float w, float depth) {
    float x = (a - at) / w;
    return 1.0 - depth * exp(-x * x);
}

// the belt's density over the semi-major axis: its edges and the Kirkwood gaps
float beltDensity(float a) {
    float edges = smoothstep(2.04, 2.22, a) * (1.0 - smoothstep(3.20, 3.42, a));
    return edges * gap(a, 2.502, 0.024, 0.95) * gap(a, 2.825, 0.020, 0.90) * gap(a, 2.958, 0.013, 0.80) * gap(a, 3.279, 0.030, 0.97);
}

// the brightest asteroid at slide pixel u: nr rings of width da from a0, each turning at its own Kepler rate, or with
// trojan = 1 all at Jupiter's rate and gathered 60 degrees ahead of and behind it (thetaJ)
float swarm(vec2 u, vec2 C, float L, float rho, float theta, float t, float a0, float da, float nr, float fill, float trojan, float thetaJ, float sunR) {
    float best = 0.0;
    float k0   = floor((aOf(rho) - a0) / da);
    for (int dk = -2; dk <= 2; ++dk) {
        float k = k0 + float(dk);
        if (k < 0.0 || k >= nr) {
            continue;
        }
        float ak   = a0 + (k + 0.5) * da;
        float rk   = rhoOf(ak);
        float drda = PW * rk / ak;
        float n    = max(16.0, floor(TAU * rk * 130.0));
        float w    = trojan > 0.5 ? omegaOf(AJ) : omegaOf(ak);
        float cw   = TAU / n;
        float c0   = floor((theta - w * t) / cw);
        float p0   = fill * (trojan > 0.5 ? 1.0 : beltDensity(ak));
        for (int dj = -1; dj <= 1; ++dj) {
            float j  = c0 + float(dj);
            vec3  h  = hash32(vec2(k + 101.0 * trojan, mod(j, n)));
            float th = (j + 0.15 + 0.7 * h.y) * cw + w * t;
            float p  = p0;
            if (trojan > 0.5) {
                float d4 = mod(th - thetaJ - TAU / 6.0 + 0.5 * TAU, TAU) - 0.5 * TAU;
                float d5 = mod(th - thetaJ + TAU / 6.0 + 0.5 * TAU, TAU) - 0.5 * TAU;
                p *= exp(-d4 * d4 / 0.13) + exp(-d5 * d5 / 0.13);
            }
            if (h.x >= p) {
                continue;
            }
            float ri  = rk + (h.z - 0.5) * 0.9 * da * drda;
            vec2  pos = C + L * vec2(ri * cos(th), ri * sin(th) * tilt);
            if (sin(th) < 0.0 && length(pos - C) < sunR) {
                continue; // behind the Sun
            }
            float h2 = fract(h.x * 61.7 + h.y * 13.3);
            float r  = 0.55 + 0.75 * h2 * h2 * h2;
            float b  = mix(0.35, 1.0, fract(h.z * 37.1 + h.y * 5.9));
            best     = max(best, b * (1.0 - smoothstep(r - 0.45, r + 0.65, length(u - pos))));
        }
    }
    return best;
}

vec3 deepSpace(vec2 u, float t) {
    vec3  col  = mix(vec3(0.010, 0.013, 0.028), vec3(0.028, 0.032, 0.066), smoothstep(0.0, 900.0, u.y));
    float band = exp(-pow((u.y - 0.32 * u.x - 60.0) / 170.0, 2.0)); // a faint Milky Way across the board
    col += vec3(0.085, 0.080, 0.120) * band * (0.55 + 0.45 * noise(u / 38.0)) * (0.7 + 0.3 * noise(u / 9.0));
    vec2 cell = floor(u / 7.0);
    vec3 h    = hash32(cell + 311.0);
    if (h.x < 0.018) {
        vec2  sp = (cell + 0.2 + 0.6 * h.yz) * 7.0;
        float tw = 0.78 + 0.22 * sin(t * (0.7 + 2.5 * h.y) + 20.0 * h.z);
        float b  = 0.15 + 0.85 * pow(fract(h.x * 911.0), 4.0);
        col += vec3(0.85, 0.88, 1.0) * b * tw * (1.0 - smoothstep(0.25, 1.25, length(u - sp)));
    }
    return col;
}

float sdRoundRect(vec2 p, vec2 c, vec2 hs, float r) {
    vec2 d = abs(p - c) - hs + r;
    return length(max(d, 0.0)) + min(max(d.x, d.y), 0.0) - r;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2  R  = iResolution.xy;
    float s  = R.x / 1600.0;
    vec2  q  = vec2(fragCoord.x, R.y - fragCoord.y); // device pixels from the top left
    vec2  u  = q / s;                                // slide pixels, 1600 x 900
    vec2  uv = vec2(q.x / R.x, 1.0 - q.y / R.y);     // the channels' coordinates
    int   st = int(style + 0.5);
    float t  = iTime + 40.0;
    bool  dark = st < 2;

    vec3  col;
    float canvas = 1.0; // where the solar system may draw
    if (st == 0) {
        col = textureLod(iChannel0, uv, max(log2(iChannelResolution[0].x / R.x), 0.0)).rgb;
    } else if (st == 1) {
        col = deepSpace(u, t);
    } else if (st == 2) {
        col    = textureLod(iChannel2, uv, max(log2(iChannelResolution[2].x / R.x), 0.0)).rgb;
        canvas = smoothstep(0.90, 0.985, min(col.r, min(col.g, col.b)));
    } else {
        col    = textureLod(iChannel3, uv, max(log2(iChannelResolution[3].x / R.x), 0.0)).rgb;
        canvas = smoothstep(0.90, 0.985, min(col.r, min(col.g, col.b)));
    }
    canvas *= smoothstep(105.0, 150.0, u.y); // the title band stays clear

    // the colours of each style: belt, orbits, Sun
    vec3  beltInk  = st == 0 ? vec3(0.93, 0.93, 0.88) : st == 1 ? vec3(0.80, 0.76, 0.70) : vec3(0.34, 0.45, 0.66);
    float beltA    = (st == 0 ? 0.55 : st == 1 ? 0.85 : 0.62) * dim;
    vec3  orbitInk = st == 0 ? vec3(0.90, 0.90, 0.84) : st == 1 ? vec3(0.42, 0.52, 0.75) : vec3(0.55, 0.64, 0.80);
    float orbitA   = (st == 0 ? 0.30 : st == 1 ? 0.32 : 0.40) * dim;
    vec3  sunInk   = st == 0 ? vec3(1.0, 0.97, 0.55) : st == 1 ? vec3(1.0, 0.90, 0.62) : vec3(0.992, 0.702, 0.259);
    float grain    = st == 0 ? 0.55 + 0.45 * noise(u * 0.9) : 1.0; // chalk on a board

    float zoom = clamp(scale / 0.42, 0.6, 2.2);
    vec2  C    = vec2(cx * 1600.0, cy * 900.0);
    float L    = scale * 1600.0;
    vec2  v    = (u - C) / L;
    v.y /= tilt;
    float rho   = length(v);
    float theta = atan(v.y, v.x);
    float gfac  = length(vec2(cos(theta), sin(theta) / tilt)); // turns a step in rho into one on the board
    float sunR  = 12.0 * zoom;

    // the planets: a [AU], radius [px], phase, colour
    float pa[6]  = float[6](0.387, 0.723, 1.0, 1.524, 5.203, 9.537);
    float pr[6]  = float[6](2.2, 3.6, 3.8, 2.8, 9.0, 7.6);
    float pph[6] = float[6](0.3, 2.1, 4.0, 5.3, 1.2, 0.4); // Saturn starts off the board, on the right
    vec3  pc[6]  = vec3[6](vec3(0.66, 0.63, 0.60), vec3(0.94, 0.84, 0.62), vec3(0.36, 0.60, 0.96), vec3(0.90, 0.44, 0.26), vec3(0.88, 0.74, 0.56), vec3(0.92, 0.83, 0.60));

    // orbits
    float orbitLine = 0.0;
    for (int i = 0; i < 6; ++i) {
        float d = abs(rho - rhoOf(pa[i])) * L / gfac;
        float wobble = st == 0 ? 0.35 * sin(theta * 31.0 + float(i) * 7.0) : 0.0;
        orbitLine = max(orbitLine, 1.0 - smoothstep(0.35, 1.25, d + wobble));
    }
    col = mix(col, orbitInk, orbitLine * orbitA * grain * canvas);

    // the asteroid belt and Jupiter's Trojans
    float thetaJ = pph[4] + omegaOf(pa[4]) * t;
    float a      = aOf(rho);
    float rocks  = 0.0;
    if (a > 1.85 && a < 3.6) {
        rocks = swarm(u, C, L, rho, theta, t, 2.0, 0.025, 56.0, 0.24, 0.0, thetaJ, sunR);
    } else if (a > 4.75 && a < 5.65) {
        rocks = swarm(u, C, L, rho, theta, t, 5.05, 0.025, 12.0, 0.30, 1.0, thetaJ, sunR);
    }
    col = mix(col, beltInk, rocks * beltA * grain * canvas);

    // the Sun, with a glow
    float dSun = length(u - C);
    float glow = (st == 1 ? 0.55 : st == 0 ? 0.22 : 0.30) * exp(-dSun / (34.0 * zoom));
    col        = mix(col, sunInk, glow * canvas);
    col        = mix(col, sunInk, (1.0 - smoothstep(sunR - 1.0, sunR + 0.8, dSun)) * (st == 0 ? 0.85 * grain : 1.0) * canvas);

    // the planets, the near ones over the Sun
    for (int i = 0; i < 6; ++i) {
        float th  = pph[i] + omegaOf(pa[i]) * t;
        float rr  = rhoOf(pa[i]);
        vec2  pos = C + L * vec2(rr * cos(th), rr * sin(th) * tilt);
        if (sin(th) < 0.0 && length(pos - C) < sunR + pr[i]) {
            continue;
        }
        float r    = pr[i] * zoom;
        vec2  w    = u - pos;
        float d    = length(w);
        vec3  ink  = st == 0 ? mix(pc[i], vec3(1.0), 0.45) : st == 1 ? pc[i] : mix(pc[i], vec3(0.45, 0.55, 0.72), 0.35);
        float lit  = st == 1 ? 0.55 + 0.45 * clamp(dot(normalize(C - pos), w / max(r, 1.0)), -1.0, 1.0) : 1.0; // lit from the Sun
        if (i == 4 && st == 1) {
            ink *= 0.88 + 0.12 * sin(w.y / r * 9.0); // Jupiter's bands
        }
        if (i == 5) { // Saturn's rings, seen at the view's inclination
            float e    = length(vec2(w.x, w.y / max(tilt, 0.25)));
            float ring = smoothstep(1.45 * r, 1.65 * r, e) * (1.0 - smoothstep(2.2 * r, 2.45 * r, e));
            col        = mix(col, ink, ring * 0.65 * grain * canvas);
        }
        float disc = 1.0 - smoothstep(r - 0.8, r + 0.8, d);
        col        = mix(col, ink * lit, disc * (st >= 2 ? 0.80 : 1.0) * grain * canvas);
    }

    if (dark) {
        if (bar > 0.5) { // the take-away bar of master-takeaway.svg
            float sd = sdRoundRect(u, vec2(635.65, 851.45), vec2(578.55, 22.85), 6.9);
            col      = mix(col, vec3(0.122, 0.247, 0.533), (1.0 - smoothstep(-0.6, 0.6, sd)) * 0.94);
        }
        // the FAIR/GSI logo where the keynote masters have it (as in wavepackets.glsl)
        vec2 size = vec2(181.9, 45.71);
        vec2 lp   = (u - vec2(1377.6, 820.0)) / size;
        if (lp.x >= 0.0 && lp.x <= 1.0 && lp.y >= 0.0 && lp.y <= 1.0) {
            vec4 logo = textureLod(iChannel1, vec2(lp.x, 1.0 - lp.y), max(log2(iChannelResolution[1].x / (size.x * s)), 0.0));
            col       = mix(col, logo.rgb, logo.a);
        }
    }
    fragColor = vec4(col, 1.0);
}
