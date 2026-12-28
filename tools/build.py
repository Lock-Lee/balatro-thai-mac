import re
TONE='่้๊๋์';UP='ัิีึื็ํ';ALL=TONE+UP;TALL='ปฝฟฬ'
def shape(s):
    o=[];i=0
    for i,c in enumerate(s):
        if c not in ALL:o.append(c);continue
        j=i-1;up=False
        while j>=0 and s[j] in ALL+'ุู':
            up|=s[j] in UP;j-=1
        up|=c in TONE and s[i+1:i+2]=='ำ'
        tall=j>=0 and s[j] in TALL;k=ALL.index(c)
        o.append(chr((0xE140 if up and tall else 0xE120 if up else 0xE100)+k) if c in TONE and up or tall else c)
    return ''.join(o)


if __name__ == '__main__':
    # src/th_TH.lua is the file to edit; the game reads the shaped copy in app/
    import pathlib
    root = pathlib.Path(__file__).resolve().parent.parent
    text = (root / 'src/th_TH.lua').read_text(encoding='utf8')
    (root / 'app/files/localization/th_TH.lua').write_text(shape(text), encoding='utf8')
    print('built app/files/localization/th_TH.lua')
