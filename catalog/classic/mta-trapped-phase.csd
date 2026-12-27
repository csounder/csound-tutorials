<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-trapped-phase.csd: Trapped, Now with Knobs: Phase Distortion
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkMasterLvl init      0.7    ; Level, 0 to 1
gkSynthLvl init      0.7     ; Synth level, 0 to 1
gkVerbLvl init      0.5      ; Reverb level, 0 to 1
gkDur     init      8        ; Length of the gesture in seconds, 0.001 to 23
gkRndFrq  init      32       ; Random frequency, 1 to 101
gkModFrqStrt init      0.12  ; Bend: Start, 0.01 to 0.99
gkModFrqPeak init      0.94  ; Bend: Peak, 0.1 to 0.99
gkCtrlAmp init      0.86     ; Bend: Amount, 0.3 to 1
gkCtrlFunc init      2       ; Bend: Wave, 2 to 4
gkOscFunc init      3        ; Wave, 2 to 4
gkRvbSend init      0.5      ; Reverb: Send, 0 to 1
gkRvbPan  init      0.01     ; Reverb: Speed of the panning, 0.001 to 1

garvb     init      0

giFun01   ftgen     01, 0, 8192, 10, 1
giFun02   ftgen     02, 0, 512, 10, 10, 8, 0, 6, 0, 4, 0, 1
giFun03   ftgen     03, 0, 512, 10, 10, 0, 5, 5, 0, 4, 3, 0, 1
giFun04   ftgen     04, 0, 512, 09, 1, 3, 0, 3, 1, 0, 9, .333, 180

          instr     1        ; p4 = MIDI key, p5 = velocity

ip3       =         i(gkDur)
ip4       =         i(gkSynthLvl)*p5/100
ifreq     =         cpsmidinn(p4)+rnd(i(gkRndFrq))

ip6       =         i(gkModFrqStrt)*rnd(.19)
ip7       =         i(gkModFrqPeak)*rnd(.99)

kp8       =         gkCtrlAmp*rnd(.6)
ip9       =         int(i(gkCtrlFunc))

ip10      =         int(i(gkOscFunc))

ifuncl    =         512
kenv      transeg   0, ip3 * .2, 0, ip4, ip3 * .4, 0, ip4, ip3 * .4, 0, 0

k1        linseg    ip6, ip3 * .5, ip7, ip3 * .5, ip6
a3        oscili    kp8, ifreq + k1, ip9
a4        phasor    ifreq
a5        table     (a4 + a3) * ifuncl, ip10
aL        =         kenv * a5
aR        oscil     kenv, ifreq + .9, ip10

aMix      =         aL + aR

          outs      (aL * gkSynthLvl * gkMasterLvl)*.61, (aR * gkSynthLvl * gkMasterLvl)*.61

garvb     =         garvb + (aMix * gkRvbSend)
          endin

          instr     90
          denorm    garvb
k1        oscil     .5, gkRvbPan, 1
k2        =         .5 + k1
k3        =         1 - k2
aSig      reverb    garvb, 2.3
          outs      ((aSig * k2) * gkVerbLvl * gkMasterLvl)*.61, (((aSig * k3) * (-1)) * gkVerbLvl * gkMasterLvl)*.61
garvb     =         0
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   8    45 100
i 1  5.6 8    52 100
i 90 0   17.6
e
</CsScore>
</CsoundSynthesizer>
