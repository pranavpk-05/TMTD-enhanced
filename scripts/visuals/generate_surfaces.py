"""Original seamless material maps. Offline only; Python standard library."""
import math, struct, zlib, random
from pathlib import Path

OUT = Path(__file__).resolve().parents[2] / 'assets/materials'
OUT.mkdir(parents=True, exist_ok=True)
SIZE = 256

def png(path, pixels, channels=4):
    def chunk(name, data):
        return struct.pack('>I', len(data)) + name + data + struct.pack('>I', zlib.crc32(name + data))
    rows = b''.join(b'\0' + bytes(pixels[y*SIZE*channels:(y+1)*SIZE*channels]) for y in range(SIZE))
    path.write_bytes(b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', SIZE, SIZE, 8, 6, 0, 0, 0))
                     + chunk(b'IDAT', zlib.compress(rows, 9)) + chunk(b'IEND', b''))

def noise_field(seed, cells):
    rng = random.Random(seed)
    grid = [[rng.random() for _ in range(cells)] for _ in range(cells)]
    values = []
    for y in range(SIZE):
        gy = y / SIZE * cells
        iy = int(gy)
        fy = (gy-iy)**2*(3-2*(gy-iy))
        for x in range(SIZE):
            gx = x / SIZE * cells
            ix = int(gx)
            fx = (gx-ix)**2*(3-2*(gx-ix))
            a = grid[iy%cells][ix%cells]*(1-fx) + grid[iy%cells][(ix+1)%cells]*fx
            b = grid[(iy+1)%cells][ix%cells]*(1-fx) + grid[(iy+1)%cells][(ix+1)%cells]*fx
            values.append(a*(1-fy)+b*fy)
    return values

for kind in ['plaster','terrazzo','timber','metal','cloth']:
    layers = [noise_field(kind+str(n), n) for n in [4,16,64]]
    rng = random.Random(kind)
    pixels, heights = [], []
    for y in range(SIZE):
        for x in range(SIZE):
            i = y*SIZE+x
            n, fine, grain = (v[i] for v in layers)
            grit = rng.random()
            if kind == 'plaster':
                peeled = min(.14,max(0, .36-n)*.45)
                stain = max(0, fine-.53)*.12
                v = .78 + (n-.5)*.09 + (grit-.5)*.035 - peeled - stain
                color, h, rough = (v, v*.96, v*.85), fine*.22+grain*.06-peeled*.3, .88
            elif kind == 'terrazzo':
                chip = .16 if grit > .94 else (-.15 if grit < .08 else 0)
                seam = min(x%128, y%128) < 2
                v = .49 + n*.12 + chip - (.17 if seam else 0)
                color, h, rough = (v*.91,v*.96,v*.94), .2 if seam else .48+grain*.04, .69+fine*.16
            elif kind == 'timber':
                rings = math.sin(x*math.tau/64 + math.sin(y*math.tau/256)*.4 + n)
                v = .42 + rings*.014 + (fine-.5)*.04
                color, h, rough = (v,v*.72,v*.49), .5+rings*.06+grain*.025, .8
            elif kind == 'metal':
                rust = max(0, fine-.55)*.45
                scratch = .035 if x%61 < 1 else 0
                color = (.39+rust*.22+scratch,.43-rust*.18+scratch,.42-rust*.28+scratch)
                h, rough = .45+rust*.13+grain*.025, .57+rust*.3
            else:
                weave = ((x%4<2) != (y%4<2))*.045
                v = .46 + weave + (n-.5)*.12
                color, h, rough = (v,v*.96,v*.83), .45+weave, .96
            heights.append(h)
            pixels.extend([max(0,min(255,int(c*255))) for c in color]+[int(rough*255)])
    normals=[]
    for y in range(SIZE):
        for x in range(SIZE):
            dx=(heights[y*SIZE+(x+1)%SIZE]-heights[y*SIZE+(x-1)%SIZE])*1.6
            dy=(heights[((y+1)%SIZE)*SIZE+x]-heights[((y-1)%SIZE)*SIZE+x])*1.6
            norm=math.sqrt(dx*dx+dy*dy+1)
            normals.extend([int((-.5*dx/norm+.5)*255),int((-.5*dy/norm+.5)*255),int((.5/norm+.5)*255),255])
    png(OUT/(kind+'.png'),pixels)
    png(OUT/(kind+'_normal.png'),normals)
print('Generated 10 original 256-square maps:',sum(p.stat().st_size for p in OUT.glob('*.png')),'bytes')
