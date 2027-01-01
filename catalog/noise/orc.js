/* Csound Noise: a piece made of nothing but filtered and colored noise. Dr.B & Dr.C, January 1, 2027 */
export const ORC=`; one instrument plays the whole piece. There is no oscillator in it, only noise and filters
; p4 loudness, p5 and p6 from where to where, p7 color, p8 width, p9 shape, p10 how many times per second it trembles
; p11 to p18: eight points of the line, in Hz
opcode Noise, a, ik                    ; six kinds of noise. kf: where the filter is, only the dust looks at it
icol, kf xin
if icol == 1 then                      ; pink: every octave is equally strong
 a1    pinker
 a1    = a1*.9
elseif icol == 2 then                  ; brown: each step begins where the last one has ended
 a1    rand .5, .001+rnd(.998), 1
 a1    tone a1, 30
 a1    = a1*16
elseif icol == 3 then                  ; blue: the difference between one step and the next
 a1    pinker
 a1    diff a1
 a1    = a1*1.6
elseif icol == 4 then                  ; dust: single clicks, at irregular times
 a1    dust2 .9, 9+kf*.006
elseif icol == 5 then                  ; gravel: noise that stands still for a moment, and then jumps
 a1    randh .6, 250+kf*2, .001+rnd(.998), 1
else                                   ; white: all frequencies, equally strong
 a1    rand .5, .001+rnd(.998), 1
endif
       xout a1
endop

instr 1
ilog[] fillarray octcps(p11), octcps(p12), octcps(p13), octcps(p14), octcps(p15), octcps(p16), octcps(p17), octcps(p18)
kx     = limit(timeinsts()/p3, 0, .9999)*7
kn     = int(kx)                       ; between which two points of the line are we?
ka     = ilog[kn]
kb     = ilog[min(kn+1, 7)]
kf     = cpsoct(ka+(kb-ka)*(kx-kn))
icol   = p7
iwid   = p8
kbw    = kf*(.006*(330^iwid))          ; width 0: a thin whistle. Width 1: two octaves
kbw    limit kbw, 6, 16000
aN     Noise icol, kf
aM     Noise icol, kf
if iwid < .985 then                    ; at the very right, there is no filter at all
 aN    butterbp aN, kf, kbw
 aN    butterbp aN, kf, kbw
 aM    butterbp aM, kf, kbw
 aM    butterbp aM, kf, kbw
 if icol == 4 then                     ; how much is left behind the filter? So it is made louder again
  kg   = 190*(300/(kbw+60))^.72
 elseif icol == 1 then
  kg   = sqrt(15000/kbw)*sqrt(kf/1800)*2.1
 elseif icol == 2 then
  kg   = sqrt(9000/kbw)*limit(kf/420, .3, 30)*1.15
 elseif icol == 3 then
  kg   = sqrt(12000/kbw)*limit(sqrt(3000/kf), .3, 9)*3.2
 elseif icol == 5 then
  kg   = sqrt((250+kf*2)*.42/kbw)
 else
  kg   = sqrt(18000/kbw)
 endif
 aN    = aN*kg
 aM    = aM*kg
endif
kloud  = limit((700/kf)^.28, .6, 1.7)  ; the ear hears low tones less
if p9 == 1 then                        ; a stroke
 aenv  expsegr 1, p3, .0015, .05, .001
 aatt  linseg 0, .002, 1, 1, 1
 aenv  = aenv*aatt
elseif p9 == 2 then                    ; it grows, and is cut off
 aenv  linseg 0, p3-.012, 1, .01, 0
 aenv  = aenv*aenv
elseif p9 == 3 then                    ; it stays
 iat   = min(.08, p3*.2)
 aenv  linsegr 0, iat, 1, max(.01, p3-iat*2), 1, iat, 0, .05, 0
else                                   ; it comes and goes
 aenv  linsegr 0, p3*.45, 1, p3*.55, 0, .05, 0
 aenv  = aenv*aenv*(3-2*aenv)
endif
if p10 > 0 then                        ; it trembles
 atr   lfo .5, p10
 atr   = (.5+atr)
 aenv  = aenv*(.08+.92*atr*atr)
endif
kpan   line p5, p3, p6
aN     = tanh(aN*.55)*aenv*p4*kloud*.62
aM     = tanh(aM*.55)*aenv*p4*kloud*.62
ispr   = .12+.3*iwid
aL, aR pan2 aN, limit(kpan-ispr, 0, 1)
gaL    = gaL+aL
gaR    = gaR+aR
aL, aR pan2 aM, limit(kpan+ispr, 0, 1)
gaL    = gaL+aL
gaR    = gaR+aR
endin

; ---- the Filtered Noise Étude (2021) by Richard Boulanger, after an instrument from Deepest Red by John ffitch. His instrument, and his reverb
gaRL   init 0
gaRR   init 0
instr 2
iDur   = p3
iAmp   = ampdbfs(p4)
iRvb   = p11
iAtk   = p12
iRel   = p13
kFrq   line p5, iDur, p6
kBand  line p7, iDur, p8
kPan   line p9, iDur, p10
kFade  line 1, iDur, ampdbfs(p14)
kEnv   adsr iAtk, .1, 1, iRel
aNoise rand iAmp, .001+rnd(.998), 1
aFilt  butbp aNoise, kFrq, kBand
aSig   = aFilt*kEnv*kFade*3
aL, aR pan2 aSig, kPan
gaL    = gaL+aL
gaR    = gaR+aR
gaRL   = gaRL+aL*iRvb
gaRR   = gaRR+aR*iRvb
endin

instr 89
       denorm gaRL, gaRR
awL, awR reverbsc gaRL, gaRR, .95, sr/2
aL, aR pan2 awL, 0
gaL    = gaL+aL
gaR    = gaR+aR
aL, aR pan2 awR, 1
gaL    = gaL+aL
gaR    = gaR+aR
       clear gaRL, gaRR
endin`;
/* only for the hand: noise that follows the finger */
export const LIVE=`instr 5
kf     chnget "hf"
kw     chnget "hw"
kon    chnget "hon"
kf     portk kf, .05
kw     portk kw, .05
kon    portk kon, .04
kbw    = limit(kf*.006*(330^kw), 6, 16000)
aN     Noise p4, kf
aM     Noise p4, kf
aN     butterbp aN, kf, kbw
aN     butterbp aN, kf, kbw
aM     butterbp aM, kf, kbw
aM     butterbp aM, kf, kbw
kg     = sqrt(18000/kbw)*(p4 == 4 ? 3 : (p4 == 1 ? sqrt(kf/1800)*1.3 : (p4 == 2 ? limit(kf/420, .12, 12)*.6 : 1)))
kg     = kg*kon*limit((700/kf)^.28, .6, 1.7)*.3*linsegr:k(1, .2, 0)
gaL    = gaL+tanh(aN*kg)
gaR    = gaR+tanh(aM*kg)
endin`;
