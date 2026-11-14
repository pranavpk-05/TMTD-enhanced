"""Original periodic score stems. Offline synthesis; no runtime dependency."""
import math, wave, struct, json
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'assets/audio/score'
RATE = 22050
stats = {}
for name, seconds, tones in [('drone',31,[43,65,87]),('metal',37,[173,181,347]),('pressure',41,[52,55,104,207])]:
    count = seconds*RATE
    frequencies = [round(f*seconds)/seconds for f in tones]
    values = []
    for i in range(count):
        t = i/RATE
        phase = 2*math.pi*t/seconds
        slow = .55+.25*math.sin(phase)+.15*math.cos(3*phase)
        pulse = (.5+.5*math.cos(phase*47))**4 if name == 'pressure' else 1
        shimmer = (.5+.5*math.sin(phase*3))**6 if name == 'metal' else 1
        sample = sum(math.sin(2*math.pi*f*t + .18*math.sin(phase*(j+1)))/(j+2) for j,f in enumerate(frequencies))
        values.append(int(8000*sample*slow*(.25+.75*pulse)*shimmer))
    with wave.open(str(OUT/(name+'.wav')),'wb') as f:
        f.setparams((1,2,RATE,0,'NONE','not compressed'))
        f.writeframes(struct.pack('<'+'h'*count,*values))
    stats[name] = {'seconds':seconds,'peak':max(abs(x) for x in values),'rms':math.sqrt(sum(x*x for x in values)/count),'wrap_step':abs(values[-1]-values[0]),'bytes':(OUT/(name+'.wav')).stat().st_size}
(OUT/'measurements.json').write_text(json.dumps(stats,indent=2))
print(json.dumps(stats))
