import re,sys,difflib
root=''
md=open(root+'audit/inputs/manuscript-draft-2026-12-16.md').read()
tex=open(root+'paper/main.tex').read()
# restrict body: md from '## 2.' ; tex from \section{Three tools
md=md[md.index('## 2.'):]
md=md[:md.index('## References')] if '## References' in md else md
tex=tex[tex.index('\\section{Three tools'):tex.index('\\begin{thebibliography}')]
def mathsegs(s,kind):
    segs=re.findall(r'\$\$(.*?)\$\$',s,flags=re.S)
    s2=re.sub(r'\$\$(.*?)\$\$',' ',s,flags=re.S)
    segs+=re.findall(r'\$(.*?)\$',s2,flags=re.S)
    return segs
def norm(s,kind):
    s=re.sub(r'\$\$.*?\$\$',' MATH ',s,flags=re.S)
    s=re.sub(r'\\\[.*?\\\]',' MATH ',s,flags=re.S)
    s=re.sub(r'\\begin\{equation\}.*?\\end\{equation\}',' MATH ',s,flags=re.S)
    s=re.sub(r'\$[^$]*\$',' M ',s)
    s=re.sub(r'\\(eqref|ref)\{[^}]*\}',' REF ',s)
    s=re.sub(r'\\cite(\[[^]]*\])?\{[^}]*\}',' CITE ',s)
    s=re.sub(r'\[[A-Z][A-Za-z0-9]*(, [^]]*)?\]',' CITE ',s)
    s=re.sub(r'\(\d+\)',' REF ',s)
    s=re.sub(r'\\[a-zA-Z]+',' ',s)
    s=re.sub(r'[*#{}~]',' ',s)
    return re.findall(r"[A-Za-z][A-Za-z'\-]*|\d+",s)
a=norm(md,'md'); b=norm(tex,'tex')
sm=difflib.SequenceMatcher(None,a,b,autojunk=False)
for op,i1,i2,j1,j2 in sm.get_opcodes():
    if op!='equal':
        print(op,'| MD:',' '.join(a[max(0,i1-6):i2+3]),'\n   | TEX:',' '.join(b[max(0,j1-6):j2+3]))
