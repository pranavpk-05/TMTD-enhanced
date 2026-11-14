"""Original Last Occupied Room motif. Offline PCM synthesis; no sampled music."""
from pathlib import Path
import numpy as np, wave, json
out=Path(__file__).resolve().parents[1]/'assets/audio/score95'; out.mkdir(exist_ok=True)
rate=22050; seconds=48; n=rate*seconds; t=np.arange(n)/rate
motif=[(0,62),(3,63),(6,69),(9,65),(12,62),(18,61),(24,62),(27,63),(30,69),(33,68),(36,65),(42,61)]
def note(m): return 440*2**((m-69)/12)
def tone(m,d):
 x=np.arange(int(d*rate))/rate; f=note(m)
 return sum(np.sin(2*np.pi*f*k*x)*np.exp(-x*(.6+k*.22))/k**1.7 for k in range(1,7))*(1-np.exp(-x*90))
def add(a,v,start):
 ix=(np.arange(len(v))+int(start*rate))%n; np.add.at(a,ix,v)
piano=np.zeros(n)
for start,m in motif:
 v=tone(m,8); add(piano,v,start); add(piano,v*.18,start+.39); add(piano,v*.09,start+.79)
bass=sum(np.sin(2*np.pi*round(note(m)*seconds)/seconds*t)/3 for m in [26,38,45])*(.6+.15*np.sin(2*np.pi*t/48))
strings=np.zeros(n)
for start,chord in [(0,[50,57,63]),(12,[49,56,62]),(24,[50,56,65]),(36,[49,55,62])]:
 x=np.arange(rate*14)/rate; env=np.sin(np.pi*np.minimum(x/14,1))**2
 v=sum(sum(np.sin(2*np.pi*note(m)*k*x+.025*k*np.sin(x*4.3))/k**1.3 for k in range(1,7)) for m in chord)*env/9
 add(strings,v,start)
reverse=np.zeros(n)
for start,m in [(10,69),(22,63),(34,68),(46,61)]: add(reverse,tone(m,2)[::-1]*.22,start)
pulse=np.zeros(n)
for start in np.arange(0,48,.75):
 x=np.arange(int(rate*.5))/rate
 v=np.sin(2*np.pi*48*x)*np.exp(-x*18)*(1-np.exp(-x*120))
 add(pulse,v,start); add(pulse,v*.5,start+.19)
metal=sum(np.sin(2*np.pi*round(f*48)/48*t) for f in [173,181,347])/6
stems={'theme':piano*.48+bass*.22+reverse,'tension':strings+metal*.12,'pulse':pulse*.5+strings*.25+reverse*.3}
stats={}
for name,a in stems.items():
 a=a/max(abs(a))*.65
 fade=int(rate*.02); a[:fade]*=np.linspace(0,1,fade); a[-fade:]*=np.linspace(1,0,fade)
 pcm=np.round(a*32767).astype('<i2')
 with wave.open(str(out/(name+'.wav')),'wb') as w: w.setparams((1,2,rate,0,'NONE','not compressed')); w.writeframes(pcm.tobytes())
 stats[name]={'seconds':seconds,'peak_dbfs':float(20*np.log10(max(abs(a)))),'rms_dbfs':float(20*np.log10(np.sqrt(np.mean(a*a)))),'wrap_step':int(abs(int(pcm[-1])-int(pcm[0])))}
(out/'measurements.json').write_text(json.dumps(stats,indent=2))
print(stats)
