/* The Impulse Room: the instruments. Dr.B & Dr.C, January 2027 */
export const INIT=`gasrc  init 0
gawL   init 0
gawR   init 0`;
const SRC=`instr 1                              ; the sound that goes in. p4 where it begins, in seconds
asr    phasor sr/ftlen(1), frac(p4*sr/ftlen(1))
gasrc  table asr, 1, 1
aenv   linseg 0, .02, 1, p3-.07, 1, .05, 0
gasrc  = gasrc*aenv
endin`,
LEVEL=`afol   follow2 aL, .002, .6          ; nobody knows before how loud this will be, so an ear sits at the knob
kg     = limit(min(.07/(rms:k(aL+aR, .8)*.6+.004), .5/(k(afol)+.01)), 0, 7)
kg     port kg, .1, .3
gawL   = gawL+aL*kg
gawR   = gawR+aR*kg
endin`;
export const I={
2:`instr 2                              ; convolution with something that does not change. p4 how loud, p5 how many samples
aL     ftconv gasrc, 2, 1024, 0, p5
aR     ftconv gasrc, 3, 1024, 0, p5
gawL   = gawL+aL*p4
gawR   = gawR+aR*p4
endin`,
3:`instr 3                              ; moving convolution, the first way: two rooms, and we walk from one into the other
kwalk  = (gkAuto > .5 ? .5-.5*cos(6.2832*gkRate*times:k()) : gkPos)
aA     ftconv gasrc, 2, 1024
aB     ftconv gasrc, 3, 1024
aC     ftconv gasrc, 4, 1024
aD     ftconv gasrc, 5, 1024
k1     = cos(1.5708*kwalk)           ; the same power at every place
k2     = sin(1.5708*kwalk)
aL     = aA*k1+aC*k2
aR     = aB*k1+aD*k2
       chnset kwalk, "where"
${LEVEL}`,
4:`instr 4                              ; the second way: a window travels through a long sound, and what it sees is the impulse response
ilong  = ftlen(7)
iwin   = ftlen(6)
kwalk  = (gkAuto > .5 ? frac(gkRate*times:k()) : gkPos)
kupd   metro 8                       ; eight times in a second, a new piece
if kupd == 1 then
 kst   = int(kwalk*(ilong-iwin-1))
 ki    = 0
 while ki < iwin do
       tablew table:k(kst+ki, 7)*table:k(ki/iwin, 90, 1), ki, 6
  ki   += 1
 od
endif
aL     liveconv gasrc, 6, 1024, kupd, 0      ; the new piece comes in, part by part, while the old one still rings
aR     delay aL, .011
       chnset kwalk, "where"
${LEVEL}`,
5:`instr 5                              ; the third way: both sounds are alive, and each one is the room of the other
aph    phasor sr/ftlen(7)
aoth   table aph, 7, 1
aL     tvconv gasrc, aoth, 1-gkHoldA, 1-gkHoldB, 256, 16384   ; hold one of them, and it freezes into a filter
aR     delay aL, .009
       chnset phasor:k(sr/ftlen(7)), "where"
${LEVEL}`,
6:`instr 6                              ; the same pair in five convolvers. p4 which one
if p4 == 0 then
 aL    ftconv gasrc, 2, 1024
elseif p4 == 1 then
 aL    pconvolve gasrc, "ir.wav", 1024
elseif p4 == 2 then
 aL    liveconv gasrc, 2, 1024, (timeinstk() == 1 ? 1 : 0), 0
elseif p4 == 3 then
 aph   phasor sr/ftlen(2)
 atab  table aph, 2, 1
 aL    tvconv gasrc, atab, 1, 1, 1024, 32768
else
 aL    dconv gasrc, 2048, 2
endif
aR     = aL
${LEVEL}`,
7:`instr 7                              ; one click. p4 how loud, p5 how it sounds
aclk   mpulse p4, 0
asig   = (p5 == 0 ? aclk : reson(aclk, p5, p5*.2, 1)*22)
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin`,
8:`instr 8                              ; listen to the impulse response itself
asig   loscil3 p4, 1, 2, 1
asig2  loscil3 p4, 1, 3, 1
gaL    = gaL+asig
gaR    = gaR+asig2
endin`,
80:`instr 80                             ; what goes in, and what comes out
kd     port gkDry, .05
kw     port gkWet, .05
gaL    = gaL+tanh(gasrc*kd*.8+gawL*kw)
gaR    = gaR+tanh(gasrc*kd*.8+gawR*kw)
gasrc  = 0
gawL   = 0
gawR   = 0
endin`};
export const ORC=(l=[1,2,3,4,5,6,7,8,80])=>l.map(k=>k===1?SRC:I[k]).join('\n\n');
/* the studio as a CSD: each impulse is one line of the score, and writes itself into the two tables */
export const BUILD=`instr 50                             ; one impulse. p4 when, p5 how loud, p6 left and right, p7 how dark it has become
ip     = int(p4*sr)
ii     = 0
while ii < 64 do                     ; a dark impulse is a little wider than a bright one
 iv    = p5*(1-p7)*p7^ii
       tablew tab_i(ip+ii, 2)+iv*cos(p6*1.5708), ip+ii, 2
       tablew tab_i(ip+ii, 3)+iv*sin(p6*1.5708), ip+ii, 3
 ii    += 1
od
endin

instr 51                             ; the dust between the impulses: noise that dies, and gets darker while it dies. p4 how long, p5 how loud, p6 how dark
ii     = 0
iL     = 0
iR     = 0
while ii < p4*sr do
 ix    = ii/(p4*sr)
 ic    = min(.97, p6*(.25+ix))
 ie    = p5*exp(-6.9*ix)
 iL    = iL*ic+rnd31:i(1, 0)*(1-ic)
 iR    = iR*ic+rnd31:i(1, 0)*(1-ic)
       tablew tab_i(ii, 2)+iL*ie, ii, 2
       tablew tab_i(ii, 3)+iR*ie, ii, 3
 ii    += 1
od
endin`;
