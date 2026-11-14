"""Original deterministic synthesis, no samples or third-party dependencies. Run offline."""
import math, random, wave, struct
from pathlib import Path

OUT = Path(__file__).resolve().parents[2] / 'assets/audio/atmosphere'
OUT.mkdir(parents=True, exist_ok=True)
RATE = 22050

def write(name, seconds, voice):
    rng = random.Random(name)
    data = bytearray()
    low = 0.0
    for i in range(int(seconds * RATE)):
        t = i / RATE
        low = low * .97 + rng.uniform(-1, 1) * .03
        fade = min(1, t * 15, (seconds - t) * 15)
        value = max(-.75, min(.75, voice(t, low, rng))) * fade
        data.extend(struct.pack('<h', int(value * 32767)))
    with wave.open(str(OUT / (name + '.wav')), 'wb') as f:
        f.setparams((1, 2, RATE, 0, 'NONE', 'not compressed'))
        f.writeframes(data)

for name, freq, air in [('reception', 55, .12), ('corridor', 42, .2),
                        ('apartment', 73, .08), ('maintenance', 90, .15),
                        ('generator', 60, .1), ('annex', 37, .24)]:
    write(name, 8, lambda t,n,r,f=freq,a=air: .055*math.sin(math.tau*f*t)
          + .022*math.sin(math.tau*(f*2)*t)*(1+.25*math.sin(math.tau*.5*t)) + a*n)
write('wind', 8, lambda t,n,r: n*.7*(.6+.3*math.sin(math.tau*.25*t)))
write('knock', 2, lambda t,n,r: sum(.35*math.exp(-max(0,t-p)*24)*math.sin(math.tau*180*(t-p)) if t>=p else 0 for p in [.12,.65,1.3]))
write('pipe', 2.5, lambda t,n,r: .3*math.exp(-t*3)*math.sin(math.tau*(280-30*t)*t)+n*.2*math.exp(-t*2))
write('creak', 3, lambda t,n,r: .13*math.sin(math.tau*(110*t+8*math.sin(t*4)))*math.sin(math.pi*t/3)**2+n*.1)
write('shift', 1.8, lambda t,n,r: n*.8*math.exp(-t*2)+.2*math.sin(math.tau*64*t)*math.exp(-t*8))
write('interruption', 2.2, lambda t,n,r: n*.5*(.35+.3*math.sin(t*19))+.035*math.sin(math.tau*920*t))
write('soft_step', .65, lambda t,n,r: .25*math.sin(math.tau*95*t)*math.exp(-t*18)+n*.6*math.exp(-t*10))
print('Generated 13 original mono PCM assets:', sum(p.stat().st_size for p in OUT.glob('*.wav')), 'bytes')
