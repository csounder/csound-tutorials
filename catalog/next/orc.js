/* What Comes Next?: the instruments. Dr.B & Dr.C, January 2027 */
export const ORC=`instr 1                              ; one word of the language. p4 which, p5 loud, p6 speed, p7 left to right, p8 near (0) or far (1), p9 backward, p10 how much longer
it     = 10+p4
ilen   = ftlen(it)/sr
if p10 > 1 then                      ; time nearly stands still, and the pitch stays
 apos  line .03, p3, ilen*.8
 asig  mincer apos, 1, p6, it, 1, 2048, 8
else
 apos  = line:a(p9 > 0 ? ilen : 0, p3, p9 > 0 ? ilen-p3*p6 : p3*p6)
 asig  table3 apos*sr, it
endif
aenv   linseg 0, .003, 1, p3-.03, 1, .025, 0
asig   = asig*aenv*p5
asig   tone asig, 16000*exp(-3.2*p8)+200   ; the air takes the high tones first
asig   = asig*(1-.72*p8)
aL, aR pan2 asig, p7
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*(.12+.75*p8)
endin

instr 2                              ; waiting, made audible. It grows as long as you wait, and it breaks off with the event
kx     line 0, p3, 1
anoi   butterbp rand:a(.5, 2), 180+900*kx*kx, 90+300*kx
alow   poscil .22, 46+5*kx
alo2   poscil .22, 46.7+7*kx*kx
aenv   linseg 0, p3-.02, 1, .02, 0
asig   = (anoi*(.12+.35*kx)+(alow+alo2)*(.35+.65*kx))*aenv*aenv*p4
aL, aR pan2 asig, .5+.3*sin(6.28*kx*kx*5)*kx
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*.25
endin

instr 3                              ; something heavy
asig   poscil expseg:a(.7, p3, .001), expseg:k(95, .08, 42, p3, 33)
asig   = asig*p4
aL, aR pan2 asig, .5
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*.3
endin`;
export const ROOM=`instr 90
aL, aR reverbsc gaW*gkRoom*1.6, gaW*gkRoom*1.6, .86, 7000
aL     = (gaL+aL)*gkVol
aR     = (gaR+aR)*gkVol
       outs tanh(aL*1.1), tanh(aR*1.1)
gaL    = 0
gaR    = 0
gaW    = 0
endin`;
