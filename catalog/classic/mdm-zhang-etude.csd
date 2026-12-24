<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-zhang-etude.csd: Noise and Strings
; Shengzheng Zhang. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     128                             ; from instrument 128 and 134, for a mixture of a sine and filtered pluck

anoise    rand      .153

kenvs     madsr     0.1, 0.2, 0.8, 0.5
iamp      =         10000*p5/127
kcf       =         cpsmidinn(p4)                   ; from midi to cps with 12 pb range

kbw       =         kcf/100
afilt     reson     anoise, kcf, kbw, 2
afiltladd reson     afilt*2, kcf*2, kbw, 2
          outs      afiltladd*kenvs/1.5, afiltladd*kenvs/1.5
iresgn    =         0.2                             ; resonance

kenvp     madsr     0.01, 0.6, 0.8, 3
icf       =         cpsmidinn(p4)
aplk      pluck     kenvp*.305, icf*2, icf*2, 0, 1  ; one oct higher than sine
kcut      =         icf*6                           ; cutoff from 6th harmonics
abpf      butterbp  aplk, kcut, kcut*.2
alpf      butterlp  aplk, kcut
amix      =         alpf+(abpf*iresgn)
          outs      amix, amix

          endin

          instr     129                             ; noise scape
kenv      adsr      3, p3-3, 0.3, 1
iamp      =         p4
ifrq      =         .153
kcut      lfo       1, 0.3
anoise    rand      ifrq
afilt     tone      anoise, 1000 + kcut*500
          outs      afilt*kenv, afilt*kenv

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
i 129 0 14 4000
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 128 0   0.66 48 100
i 128 0.6 0.66 55 80
i 128 1.2 0.66 60 90
i 128 1.8 0.66 63 85
i 128 2.4 0.66 67 95
i 128 3   0.66 72 110
i 128 3.6 0.66 70 90
i 128 4.2 1.32 67 80
i 128 5.4 3    48 85
i 128 5.4 3    60 85
i 128 5.4 3    63 85
i 128 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
