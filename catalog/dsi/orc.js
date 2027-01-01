/* The DSI Synthesizer: the instrument. Dr.B & Dr.C, January 2027 */
export const ORC=`instr 1                              ; one key. p4 how hard, p5 the table of the response, p6 speed of the source, p7 once (0), on and on (1), or one sentence under all keys (2)
ilen   = ftlen(1)/sr
       xtratim ftlen(p5)/sr                   ; the key is up, but the body still rings
if p7 > 0 then
 aph   phasor p6/ilen, (p7 == 2 ? frac(times:i()*p6/ilen) : 0)
else
 aph   linseg 0, ilen/p6, 1, 1, 1
endif
asrc   table3 aph*ftlen(1), 1
asrc   = asrc*linsegr:a(0, .006, 1, .05, 0)
kpr    port gkPress, .03, i(gkPress)          ; the Big Knob: how hard do the words press?
asrc   butterlp asrc, 260*70^kpr
asrc   = tanh(asrc*(1+5*kpr*kpr))*(1.25-.75*kpr)
asig   ftconv asrc, p5, 1024                  ; here the two spectra meet
asig   = asig*p4*(1+.5*(1-kpr))
aR     delay asig, .011
gaL    = gaL+asig
gaR    = gaR+aR
endin`;
export const TUNE=`instr 50                             ; the same body, tuned to another key. p4 key, p5 pad
ib     = 10+p5
ir     = 2^((p4-60)/12)
inum   = int((ftlen(ib)-1)/ir)
it     ftgen 1000+p5*100+p4, 0, -inum, -2, 0
ii     = 0
while ii < inum do
       tablew tablei:i(ii*ir, ib)*sqrt(ir), ii, it
 ii    += 1
od
endin`;
export const ROOM=`instr 90                             ; the room, and out
awL, awR reverbsc gaL, gaR, .82, 9000
aL     = (gaL+awL*gkRoom)*gkVol
aR     = (gaR+awR*gkRoom)*gkVol
aL     compress2 aL, aL+aR, -90, -12, -8, 4, .003, .15, .005
aR     compress2 aR, aL+aR, -90, -12, -8, 4, .003, .15, .005
       outs tanh(aL), tanh(aR)
gaL    = 0
gaR    = 0
endin`;
