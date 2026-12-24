<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-celtic-harp.csd: Celtic Harp
; Shengzheng Zhang. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Shengzheng Nice Celtic Harp

itmp      ftgen     1, 0, 0, 1, "mic_banjo.wav", 0, 0, 0        ; Body IR from a banjo body sample
gisquare  ftgen     2, 0, 16384, 10, 1, 0, .33, 0, .2, 0, .14, 0, .11, 0, .09 ; odd harmonics
gareverb  init      0

          instr     1

kenv      madsr     0.01, 2, 0.2, 2                             ; create plucked like adsr
ipitch    =         cpsmidinn(p4)                               ; generating the pitch
ivel      =         1*p5/127
a3        pluck     kenv*ivel*.122, ipitch, ipitch*2, 0, 1      ; setup plucked
asig      ftconv    a3, 1, 256, 256                             ; convolution from body with 256 FFT size

asum      =         asig/4+a3*0.2*ivel                          ; larger velocity, higher blend from dry sound, provide more harmonic from dry sound
asumr     vdelay    asum, 60*ivel, 4000                         ; make dummy stereo sound effects with haas, more velocity means more stereo expansion
          outs      asum, asumr
          vincr     gareverb, asum                              ; reverb send

          endin

          instr     99
          denorm    gareverb
areverbl, areverbr reverbsc  gareverb, gareverb, 0.8, 20000     ; Dr.B said it's the best reverb in the Csound
          outs      areverbl, areverbr
          clear     gareverb
          endin
</CsInstruments>
<CsScore>
f 3 0 4096 10 1
f 4 0 4096 10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062

i 99 0 14  ; not so fair to the reverb, it can only play 9999 secs
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
