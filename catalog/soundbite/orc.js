/* Csound SoundBite: a whole band out of one spoken word. Every instrument reads the same recording, giW. Dr.B & Dr.C, December 31, 2026 */
export const GL=(bpm,echo)=>`gkBpm  init ${bpm}\ngkEcho init ${echo}\ngkDuck init 1                          ; the kick drum pushes the others aside\ngaE    init 0\n`;
export const ORC=`opcode Vowel, a, kiii                  ; a few periods of a vowel, as a loop: now it is an oscillator
kcps, ipos, iper, iN xin               ; the pitch, where in the word, how long one period is, and how many
ilen   = iper*iN*ftsr(giW)
a1     phasor kcps/iN
a2     phasor kcps/iN, .5              ; the second reader is half a loop ahead
aw     = .5-.5*cos(a1*6.283185)        ; while the one jumps back, one hears the other
ax1     tablei ipos*ftsr(giW)+a1*ilen, giW
ax2     tablei ipos*ftsr(giW)+a2*ilen, giW
       xout ax1*aw+ax2*(1-aw)
endop

opcode Bit, a, ki                      ; a piece of the word, as it is. kspd: 1 as spoken, 2 twice as fast
kspd, ipos xin
ap     integ a(kspd*ftsr(giW)/sr)
ax     tablei ipos*ftsr(giW)+ap, giW
       xout ax
endop

opcode Send, 0, aiii                   ; to the loudspeakers: left and right, how much echo, and does the kick push it aside?
asig, ipan, iecho, iduck xin
asig   = asig*(iduck == 1 ? gkDuck : 1)
aL, aR pan2 asig, ipan
gaL    = gaL+aL
gaR    = gaR+aR
gaE    = gaE+asig*iecho
endop

; p4 loudness, p5 left and right, p6 where in the word, p7 the length of one period, p8 how many periods

instr 1                                ; kick: a vowel that falls down like a stone. p9: where the click is
gkDuck linseg .25, .2, 1, 1, 1
a1     Vowel expseg(230, .03, 80, .22, 46, 1, 46), p6, p7, p8
a1     butterlp a1, expseg(3000, .03, 420, .25, 130, 1, 130)
a1     = tanh(a1*p4*5)*.62*expseg:a(1, .12, .7, .24, .001, 1, .001)
a2     Bit 1.4, p9
a2     butterhp a2*expon:a(1, .03, .01), 1200
       Send (a1+a2*.5)*linsegr:a(1, .01, 0), p5, 0, 0
endin

instr 2                                ; snare: the noisiest place of the word, and a little vowel under it. p9, p10, p11: the vowel, p12: how loud it is
a1     Vowel 29, p6, .0345, 1
a1     butterhp a1, 700
a2     Vowel expseg(260, .04, 185, 1, 180), p9, p10, p11
a2     butterlp a2, 900
asig   = tanh(a1*p4*3)*.55*expseg:a(1, .17, .001, 1, .001)+tanh(a2*p12*2)*.3*expseg:a(1, .11, .001, 1, .001)
       Send asig*linsegr:a(1, .01, 0), p5, .06, 0
endin

instr 3                                ; hi-hat: the brightest place. p9: 0 closed, 1 open
a1     Vowel 80, p6, .0212, 1
a1     butterhp a1, 6000
a1     butterhp a1, 6000
iL     = (p9 == 0 ? .05 : .26)
       Send a1*p4*.62*expseg:a(1, iL, .001, 1, .001)*linsegr:a(1, .01, 0), p5, 0, 0
endin

instr 4                                ; clap: one syllable, four times within a blink
a1     Bit 1.25, p6
a1     butterbp a1, 1500, 1700
aenv   linseg 1, .009, .1, .001, 1, .009, .1, .001, 1, .009, .1, .001, 1, .14, 0, 1, 0
       Send tanh(a1*p4*5)*.42*aenv*linsegr:a(1, .01, 0), p5, .12, 0
endin

instr 5                                ; bass. p9: the key
icps   = cpsmidinn(p9)
a1     Vowel k(icps), p6, p7, p8
a1     moogladder tanh(a1*p4*2), expsegr:k(1900, .18, 420, 1, 260, .1, 200), .2
       Send a1*.72*linsegr:a(0, .004, 1, .05, 0), p5, 0, 1
endin

instr 6                                ; keys
icps   = cpsmidinn(p9)
a1     Vowel k(icps*1.003), p6, p7, p8
a2     Vowel k(icps*.997), p6+p7*.5, p7, p8
a1     butterlp a1+a2, expsegr:k(5200, .25, 1500, 1, 700, .2, 500)
       Send a1*p4*.34*expsegr:a(1, .35, .35, 1.5, .08, .12, .01), p5, .1, 1
endin

instr 7                                ; pad: three of them, a little out of tune, and very patient
icps   = cpsmidinn(p9)
kv     lfo .004, .23+p9*.003
a1     Vowel icps*(1+kv), p6, p7, p8
a2     Vowel icps*(1.006-kv), p6, p7, p8
a3     Vowel icps*(.994+kv), p6, p7, p8
kc     = 1500+900*lfo:k(1, .11)
aenv   linsegr 0, .35, 1, .5, 0
a2     butterlp a2+a1*.5, kc
a3     butterlp a3+a1*.5, kc*1.1
       Send a2*aenv*p4*.18, .15, .05, 1
       Send a3*aenv*p4*.18, .85, .05, 1
endin

instr 8                                ; lead
icps   = cpsmidinn(p9)
kv     = linseg:k(0, .25, 0, .3, .012, 1, .012)*lfo:k(1, 5.6)
a1     Vowel icps*(1+kv), p6, p7, p8
a2     Vowel icps*.5*(1+kv), p6, p7, p8
a1     butterlp a1+a2*.5, 4800
       Send a1*p4*.55*linsegr:a(0, .008, 1, .2, .75, .08, 0), p5, .3, 0
endin

instr 9                                ; the word itself sings. p6, p7: from where to where. p8: the key
; p9: the key that the voice has there, p10: how it glides, in half-tones per second
icon   = min(.07, p3*.3)               ; the consonant keeps its speed, and the vowel waits
apos   linseg p6, icon, p6+icon, max(.01, p3-icon), max(p6+icon, p7-.01)
kfix   = p8-p9-p10*(k(apos)-p6)       ; what is missing, at every moment
a1     mincer apos, 1, semitone(kfix), giW, 1, 2048, 8
       Send a1*p4*.62*linsegr:a(0, .006, 1, .06, 0), p5, .2, 0
endin

instr 10                               ; before the chorus: the word, backwards and slowly, and higher and higher
apos   line p7, p3, p6
a1     mincer apos, 1, expseg:k(.5, p3, 2), giW, 1, 2048, 8
a1     butterhp a1, 300
       Send a1*p4*expseg:a(.02, p3-.03, .6, .03, .01), .5, .3, 0
endin`;
export const ROOMC=`instr 90                               ; the echo, the room, and out
adel   = gkEcho*gaE
aT     interp limit(60/gkBpm*.75, .05, 1.9)
aFB    init 0
aE     vdelayx adel+aFB*.42, aT, 2, 16
aFB    butterlp aE, 3200
awL, awR reverbsc gaL+aE*.7, gaR+aE*.5, .78, 8500
aoL    = (gaL+aE*.75+awL*gkRoom)*gkVol
aoR    = (gaR+aE*.55+awR*gkRoom)*gkVol
       outs tanh(aoL*.48)*.85, tanh(aoR*.48)*.85
gaL    = 0
gaR    = 0
gaE    = 0
endin`;
