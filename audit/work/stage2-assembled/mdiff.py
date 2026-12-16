import re
root=''
md=open(root+'audit/inputs/manuscript-draft-2026-12-16.md').read()
tex=open(root+'paper/main.tex').read()
tex=tex[tex.index('\\begin{document}'):tex.index('\\begin{thebibliography}')]
md=md[:md.index('## References')] if '## References' in md else md
rep=[(r'\mathbb E',r'\E'),(r'\mathbb P',r'\PP'),(r'\mathcal L',r'\Law'),(r'\mathcal N',r'\Nor'),(r'\mathrm i',r'\ii'),(r'\varepsilon',r'\eps'),(r'\mathbb R',r'\R'),(r'\mathbb F',r'\F'),(r'\mathbb Z',r'\Z'),(r'\mathbf 1',r'\ones'),(r'^{\mathsf T}',r'\Tr'),(r'\mathbf1',r'\ones')]
def N(s):
    for a,b in rep: s=s.replace(a,b)
    s=re.sub(r'\\tag\{[^}]*\}','',s); s=re.sub(r'\\label\{[^}]*\}','',s)
    s=re.sub(r'\\eqref\{[^}]*\}','',s); s=re.sub(r'\\ref\{[^}]*\}','',s)
    s=s.replace('\\,','').replace('\\ ','').replace('\\quad','').replace('\\qquad','')
    return re.sub(r'\s+','',s)
def segs(s):
    out=[]
    for pat in [r'\$\$(.*?)\$\$',r'\\\[(.*?)\\\]',r'\\begin\{equation\}(.*?)\\end\{equation\}']:
        out+=re.findall(pat,s,flags=re.S); s=re.sub(pat,' ',s,flags=re.S)
    out+=re.findall(r'\$(.*?)\$',s,flags=re.S)
    return out
mdn=N(md); 
miss=[x for x in segs(tex) if N(x) and N(x) not in mdn]
print(len(segs(tex)),'tex segs;',len(miss),'not found in draft')
for x in miss: print('---',x.strip()[:200])
