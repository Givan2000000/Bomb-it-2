#!/usr/bin/env python3
"""Alarga os layouts de mapa (17 -> 17+EXTRA colunas) mantendo a simetria em torno do centro.

Colunas antigas 0..6 ficam; 7..9 (bloco central, onde fica a caixa/esteiras centrais) viram 7+EXTRA/2..9+EXTRA/2;
10..16 vão para o fim. As colunas novas à esquerda replicam a coluna 6 e as da direita replicam a coluna 10.
Entidades (esteira, trilho, etc.) em colunas 6/10 que fazem parte de uma sequência horizontal também são replicadas.

Uso: widen-maps.py <dir com *MapData.as decompilados> <dir de saída> [EXTRA=6]
"""
import re, sys, os

EXTRA = int(sys.argv[3]) if len(sys.argv) > 3 else 6
K = EXTRA // 2            # colunas inseridas de cada lado
L, R = 6, 10              # colunas que são replicadas
def T(x):
    if x <= L: return x
    if x < R: return x + K
    return x + EXTRA

TILE = re.compile(r'^(\s*_mapMaster\.(?:setFixedProb|setUnfixedProb|setNull|setMidBox|setOtherProb)\()(\d+),(\d+)(.*)$')
ENT  = re.compile(r'^(\s*(?:_loc\d+_ = )?new (\w+)\(_game,)(\d+),(\d+)(.*)$')

def convert(src):
    lines = src.replace('\r', '').split('\n')
    # 1) separa em funções (setXxx) para decidir replicação de entidades por função
    out = []; i = 0
    # estrutura: lista de "blocos" = linha ou (linha + linhas _locN_.xxx que a seguem)
    # primeiro, agrupar linhas de entidade com suas continuações (_locN_.addTurn etc.)
    blocks = []
    for ln in lines:
        m = ENT.match(ln)
        if m: blocks.append({'kind':'ent','line':ln,'type':m.group(2),'x':int(m.group(3)),'y':int(m.group(4)),'tail':[]}); continue
        if blocks and blocks[-1]['kind']=='ent' and re.match(r'^\s*_loc\d+_\.', ln): blocks[-1]['tail'].append(ln); continue
        m = TILE.match(ln)
        if m: blocks.append({'kind':'tile','line':ln,'pre':m.group(1),'x':int(m.group(2)),'y':int(m.group(3)),'rest':m.group(4)}); continue
        blocks.append({'kind':'raw','line':ln})
    # 2) processa por função
    res = []; cur = []
    def flush():
        res.extend(process(cur)); cur.clear()
    for b in blocks:
        if b['kind']=='raw' and re.match(r'^\s*(private|public|internal) function ', b['line']): flush()
        cur.append(b)
    flush()
    return '\n'.join(res)

def process(fn):
    ents = [b for b in fn if b['kind']=='ent']
    present = {(b['type'], b['x'], b['y']) for b in ents}
    out = []
    for b in fn:
        if b['kind']=='raw': out.append(b['line']); continue
        if b['kind']=='tile':
            for nx in new_cols_tile(b['x']):
                out.append('%s%d,%d%s' % (b['pre'], nx, b['y'], b['rest']))
            continue
        # entidade
        t, x, y = b['type'], b['x'], b['y']
        m = ENT.match(b['line'])
        def emit(nx):
            out.append('%s%d,%d%s' % (m.group(1), nx, y, m.group(5))); out.extend(b['tail'])
        # replicação de sequências horizontais (esteira/trilho/gelo)
        reps = []
        if t in ('Transmittal','Rail','IceFace') and horizontal_run(b, present):
            if x == L:   reps = list(range(L+1, L+1+K))
            elif x == R: reps = list(range(R+K, R+EXTRA))
        if t == 'Rail' and reps:
            # O vagão (Tramcar) percorre Rail.railArr NA ORDEM DE CRIAÇÃO, então os trilhos têm que
            # sair em ordem de percurso: indo p/ a direita (railNum 1) as colunas crescem; p/ a esquerda (7) decrescem.
            left = re.match(r'.*new Rail\(_game,\d+,\d+,7\)', b['line']) is not None
            if x == L:
                if left: [emit(nx) for nx in reversed(reps)]; emit(T(x))   # 9,8,7 depois 6
                else:    emit(T(x)); [emit(nx) for nx in reps]             # 6 depois 7,8,9
            else:  # x == R
                if left: emit(T(x)); [emit(nx) for nx in reversed(reps)]   # 16 depois 15,14,13
                else:    [emit(nx) for nx in reps]; emit(T(x))             # 13,14,15 depois 16
        else:
            emit(T(x))
            [emit(nx) for nx in reps]
    return out

def new_cols_tile(x):
    if x == L: return [L] + list(range(L+1, L+1+K))
    if x == R: return list(range(R+K, R+K+K)) + [R+EXTRA]
    return [T(x)]

def horizontal_run(b, present):
    t, x, y = b['type'], b['x'], b['y']
    d = re.match(r'.*new \w+\(_game,\d+,\d+,(\d+)\)', b['line'])
    d = int(d.group(1)) if d else None
    if t == 'Transmittal': return d in (1,2)          # só esteiras horizontais
    if t == 'Rail':        return d in (1,7)          # trilhos horizontais
    if t == 'IceFace':
        nb = x+1 if x == L else x-1                   # vizinho em direção ao centro
        return ('IceFace', nb, y) in present
    return False

if __name__ == '__main__':
    src_dir, dst_dir = sys.argv[1], sys.argv[2]
    os.makedirs(dst_dir, exist_ok=True)
    for f in sorted(os.listdir(src_dir)):
        if f.endswith('MapData.as') and f != 'AbstractMapData.as':
            s = open(os.path.join(src_dir, f), encoding='utf8').read()
            open(os.path.join(dst_dir, f), 'w', encoding='utf8', newline='\r\n').write(convert(s))
            print('ok', f)
