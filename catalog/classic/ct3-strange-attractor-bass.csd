<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-strange-attractor-bass.csd: Bass from a Planet
; Hans Mikelson. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; <Header>
; Designer: Hans Mikelson
; Email:
; Name: dyntern
; Description: Synth Bass
; Channels: 2
; instrs: 1
; Type: Synthesis
; Instrument: Bass
; Method: Mathematical
; Opcodes: linseg, oscil, butterhp, planet
; Samples: no
; Files: no
; MIDI: no
; AudioIn: no
; GUI: no
; Rating: 7
; Other:
; </Header>

          instr     10

idur      =         p3                                          ; Duration
iamp      =         p4*.5                                       ; Amplitude
ifqc      =         cpspch(p5)                                  ; Frequency
ipanl     =         sqrt(p6)                                    ; Pan left
ipanr     =         sqrt(1-p6)                                  ; Pan right
imass1    =         p7                                          ; Mass 1
imass2    =         p8                                          ; Mass 2

kamp      linseg    0, .02, 1, idur-.04, 1, .02, 0

; Mass1   Mass2   Sep  X  Y   Z   VX  VY  VZ   h     Friction
axp, ayp, azp planet    imass1, imass2, 2.2, 2, .1, .1, .5, .6, -.1, .0002, .01

arosl     oscil     2+azp, 3.01*ifqc, 1                         ; Rose Curve
axl       oscil     arosl, ifqc, 1, .10                         ; Convert from polar to
ayl       oscil     arosl, ifqc, 1, .35                         ; rectangular coordinates
azl       =         (1+.01*(ayp+axp))*cos((1+axp*.1)*(axl+1)*(ayl+1)*.7)/(1+(axl-azp)*(axl-azp)*.1)-.5 ; Compute a bumpy 3D surfaceay

arosr     oscil     4+2*azp, 2.99*ifqc, 1, .2                   ; Rose Curve
axr       oscil     arosr, ifqc, 1, .10                         ; Convert from polar to
ayr       oscil     arosr, ifqc, 1, .35                         ; rectangular coordinates
azr       =         (1+.01*(ayp+axp))*cos((1+axp*.02)*(axr+1)*(ayr+1)*.5)/(1+(axr-azp)*(axr-azp)*.1)-.5 ; Compute a bumpy 3D surfaceay

aoutl     butterhp  azl, 10
aoutr     butterhp  azr, 10

          outs      aoutl*iamp*kamp*ipanl, aoutr*iamp*kamp*ipanr

          endin
</CsInstruments>
<CsScore>
f 1 0 65536 10 1

;    Sta Dur Amp Pitch Pan Mass1 Mass2
i 10 0   20  .61 5.00  .3  .5    .35
i 10 5   15  .61 6.00  .7  .6    .43
i 10 10  10  .61 6.07  .5  .35   .80
</CsScore>
</CsoundSynthesizer>
