/* The Piece in the Sound: every voice is made of the one sound that you have brought. Dr.B & Dr.C, January 2027 */
export const KIND={self:['The sound itself','as it is, and more slowly','#14162a',1],long:['One moment, very long','the inside of it, as if time stood still','#1f5fd6',2],chord:['Its harmony','the tones that are inside it, one after another','#b8860b',3],grain:['A grain of it','one tiny place, again and again','#2b8a5f',4],pulse:['Its rhythm','when something happens in it, more slowly','#d2483c',5],breath:['Its breath','air that blows through its tones','#7a4fb5',6],tune:['Its melody','it sings its own tones, one by one','#c2571a',7]};
export const KEYS=Object.keys(KIND),NUMS=[1,2,3,4,24,6];
export const TABS=(f,a,ar)=>`giFrq   ftgen 302, 0, -8, -2, ${f.join(', ')}\ngiAmp   ftgen 303, 0, -8, -2, ${a.join(', ')}\ngiArc   ftgen 300, 0, -65, -2, ${ar.join(', ')}\n`;
export const ORC=`gkArc   init 1

; every long voice: p4 loudness, p5 from left to right, p6 and p7 its own, p8 what has already passed, p9 how long it is altogether, p10 1: it follows the big curve
opcode Out, 0, akki
asig, kenv, kpan, iarc xin
karc    = (iarc > 0 ? gkArc : 1)
asig    = asig*a(portk(kenv*karc, .02, 0))
aL, aR  pan2 asig, limit(kpan, 0, 1)
gaL     = gaL+aL
gaR     = gaR+aR
endop

opcode Sines, aa, kiio                 ; the tones of the sound. They come in one after another, and each of them beats a little
ku, ioct, iseed, inum xin
ifrq    tab_i inum, 302
iamp    tab_i inum, 303
kin     limit (ku*1.35-inum*.09)*7, 0, 1
kbr     = .62+.38*poscil:k(1, .05+.021*inum, -1, frac(iseed*.37+inum*.29))
ifr     = ifrq*ioct
a1      poscil iamp*a(kin*kbr), ifr
a2      poscil iamp*a(kin*kbr), ifr+.35+.13*inum
aL      = a1*.75+a2*.35
aR      = a2*.75+a1*.35
if inum < 7 then
  aL2, aR2 Sines ku, ioct, iseed, inum+1
  aL    = aL+aL2
  aR    = aR+aR2
endif
        xout aL, aR
endop

opcode Blow, a, akio                   ; noise through narrow doors: one for each tone
ain, kbw, ioct, inum xin
ifrq    tab_i inum, 302
iamp    tab_i inum, 303
aout    butterbp ain, ifrq*ioct, ifrq*ioct*kbw+4
aout    = aout*(.3+iamp)
if inum < 7 then
  a2    Blow ain, kbw, ioct, inum+1
  aout  = aout+a2
endif
        xout aout
endop

instr 1                                ; a piece of the sound. p6: speed, p7: where it begins in the sound, in seconds
aph     line p7, p3, p7+p3*p6
asig    table3 aph*sr, 401
iatt    = min(.004+.05*(p7 > 0 ? .1 : 0), p3*.2)
kenv    linseg 0, iatt, 1, max(.001, p3-iatt-min(.25, p3*.4)), 1, min(.25, p3*.4), 0
        Out asig*p4, kenv, k(p5), p10
endin

instr 2                                ; time stands still: a look at the inside. p6: from where, p7: to where (0 to 1)
ku      = limit((timeinsts:k()+p8)/p9, 0, 1)
atim    = a(limit(p6+(p7-p6)*ku+.006*jitter:k(1, 2, 7), 0, 1)*gilen*.985)
a1      mincer atim, p4, 1, 401, 1, 4096
a2      mincer atim, p4*.6, .5, 401, 1, 4096
asig    = a1+butterlp(a2, 900)
kenv    = limit(ku*5, 0, 1)*limit((1-ku)*4, 0, 1)
kpan    = p5+.22*poscil:k(1, .043)
        Out butterhp(asig, 45), kenv, kpan, p10
endin

instr 3                                ; the chord that is inside it. p6: octave (1, .5, 2), p7: a number for the beating
ku      = limit((timeinsts:k()+p8)/p9, 0, 1)
aL, aR  Sines ku, p6, p7
kenv    = limit((1-ku)*5, 0, 1)*limit(timeinsts:k()*4, 0, 1)*p4
        Out aL, kenv, k(.5-.5*(.3+p5*.4)), p10
        Out aR, kenv, k(.5+.5*(.3+p5*.4)), p10
endin

instr 4                                ; a grain of it. p6: which place (0 to 1), p7: how long a grain is
ku      = limit((timeinsts:k()+p8)/p9, 0, 1)
kenv    = limit(ku*4, 0, 1)*limit((1-ku)*4, 0, 1)
kdens   = 5+17*ku*(1-ku)*4*(.6+.4*jitter:k(1, .2, .6))
        schedkwhen metro(kdens), 0, 0, 24, 0, p7*random:k(.7, 1.6), p4*kenv*random:k(.4, 1)*2.2, p5+random:k(-.35, .35), limit(p6+random:k(-.02, .02), 0, .97), p10
endin

instr 24
ipit    = octave(int(random(-1, 1.4)))
aph     line p6*gilen, p3, p6*gilen+p3*ipit
asig    table3 aph*sr, 401
kw      poscil 1, .5/p3
        Out asig*p4, kw*kw, k(p5), p7
endin

instr 6                                ; air through its tones, as loud as the sound is, but slowly. p6: octave, p7: how narrow
ku      = limit((timeinsts:k()+p8)/p9, 0, 1)
an      pinker
asig    Blow an, k(p7), p6
kenv    = limit(ku*3, 0, 1)*limit((1-ku)*3, 0, 1)*(.45+.55*abs(poscil:k(1, .07)))
kpan    = p5+.3*poscil:k(1, .031)
        Out asig*p4*5.5, kenv, kpan, p10
endin
`;
/* the big curve. p4: where we begin, p5: how long the piece is */
export const ARC=`
instr 5
gkArc   = tablei:k(limit((p4+timeinsts:k())/p5, 0, 1)*63.99, 300)
endin
`;
