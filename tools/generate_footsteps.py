"""Original deterministic impact/scuff Foley. No recordings or external samples.
Offline authoring only; Python is not a runtime dependency.
"""
import array
import math
from pathlib import Path
import random
import wave

RATE = 22050
OUT = Path(__file__).resolve().parents[1] / 'assets/audio/footsteps'
OUT.mkdir(parents=True, exist_ok=True)
SURFACES = {
    'concrete': (920, (95, 245, 810), .28),
    'tile': (2600, (165, 1100, 2460), .27),
    'wood': (1200, (115, 350, 790), .30),
    'metal': (2300, (530, 1270, 2340), .36),
    'carpet': (430, (80, 150, 330), .25),
}

def write(name, data, peak_db=-5.0):
    peak = max(abs(x) for x in data)
    scale = 32767 * 10**(peak_db/20) / max(peak, 1e-9)
    pcm = array.array('h', (round(x*scale) for x in data))
    with wave.open(str(OUT / (name+'.wav')), 'wb') as output:
        output.setparams((1, 2, RATE, 0, 'NONE', 'not compressed'))
        output.writeframes(pcm.tobytes())

for surface_id, (surface, (cutoff, modes, duration)) in enumerate(SURFACES.items()):
    for variant in range(3):
        rng = random.Random(1828 + surface_id*101 + variant)
        samples, low = [], 0.0
        toe_time = .059 + variant*.009
        a = 1-math.exp(-math.tau*cutoff/RATE)
        for frame in range(round(duration*RATE)):
            t = frame/RATE
            low += a*(rng.uniform(-1,1)-low)
            heel = (1-math.exp(-t*700))*math.exp(-t*43)
            toe = max(0,t-toe_time)
            toe_env = (1-math.exp(-toe*380))*math.exp(-toe*45) if toe else 0
            grain = low*(heel*.8 + toe_env*.4 + .06*math.sin(math.pi*min(t/.21,1))**2*math.exp(-t*8))
            modal = sum(math.sin(math.tau*f*(1+variant*.023)*t)*math.exp(-t*(22+i*13))*.14/(i+1) for i,f in enumerate(modes))
            if surface == 'metal': modal *= 1.3
            tail = min(1,max(0,(duration-t)/.025))
            samples.append((grain+modal*(1-math.exp(-t*650)))*tail)
        write(f'{surface}_{variant}', samples)

# Designed, nonverbal air texture; not a recording or a human voice substitute.
rng, low, slow, breath = random.Random(2842), 0.0, 0.0, []
for frame in range(RATE*2):
    t = frame/RATE
    noise = rng.uniform(-1,1)
    low += .29*(noise-low)
    slow += .04*(low-slow)
    breath.append((low-slow)*math.sin(math.pi*t/2)**2*(.8+.2*math.sin(t*19)))
write('air_exhale', breath, -10)
print('Generated 15 surface contacts + one original designed air texture.')
