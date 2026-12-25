<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-deep-gong.csd: Gong
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

gi_sine   ftgen     0, 0, 16384, 10, 1

; ; Sean Costello's Gong.
          opcode    gong, aa, ijjjj
iamp, ipit0, if10, if20, itimbfn xin
          setksmps  1
ipit      =         ipit0
if1       =         if10
if2       =         if20
ipit      =         (ipit == -1 ? 127 : ipit)
if1       =         (if1 == -1 ? 50 : if1)
if2       =         (if2 == -1 ? 277 : if2)

afilt1    init      0
afilt2    init      0
afilt3    init      0
afilt4    init      0
adel1     init      0
adel2     init      0
adel3     init      0
adel4     init      0
alimit1   init      0
alimit2   init      0
alimit3   init      0
alimit4   init      0
alimita   init      0
alimitb   init      0
alimitc   init      0
alimitd   init      0

anoise    =         0
ipi       =         3.141592654
idel1     =         1/ipit
ilooptime =         idel1 * 3
idel2     =         1/ipit * 2.25
idel3     =         1/ipit * 3.616
idel4     =         1/ipit * 5.06

ipitchmod =         0
idur      =         3

ilimit1   =         (1 - ipi * if1 / sr) / (1 + ipi * if1 / sr)
ilimit2   =         (1 - ipi * if2 / sr) / (1 + ipi * if2 / sr)
; "strike" the gong.
krandenv  linseg    1, ilooptime, 1, 0, 0, idur-ilooptime, 0

anoise    oscili    krandenv * 1.2, ipit, itimbfn  ; try gi_cosine for a harsh attack
igain     =         0.999 * 0.70710678117          ; gain of reverb

k1        randi     .001, 3.1, .06
k2        randi     .0011, 3.5, .9
k3        randi     .0017, 1.11, .7
k4        randi     .0006, 3.973, .3

adum1     delayr    1
adel1a    deltap3   idel1 + k1 * ipitchmod
          delayw    anoise + afilt2 + afilt3

kdel1     downsamp  adel1a
          if kdel1 < 0 goto or
klimit1   =         ilimit1
          goto next
or:
klimit1   =         ilimit2
next:
ax1       delay1    adel1a
adel1     =         klimit1 * (adel1a + adel1) - ax1

; Repeat the above for the next 3 delay lines.
adum2     delayr    1
adel2a    deltap3   idel2 + k2 * ipitchmod
          delayw    anoise - afilt1 - afilt4

kdel2     downsamp  adel2a
          if kdel2 < 0 goto or2
klimit2   =         ilimit1
          goto next2
or2:
klimit2   =         ilimit2
next2:
ax2       delay1    adel2a
adel2     =         klimit2 * (adel2a + adel2) - ax2

adum3     delayr    1
adel3a    deltap3   idel3 + k3 * ipitchmod
          delayw    anoise + afilt1 - afilt4

kdel3     downsamp  adel3a
          if kdel3 < 0 goto or3
klimit3   =         ilimit1
          goto next3
or3:
klimit3   =         ilimit2
next3:
ax3       delay1    adel3a
adel3     =         klimit3 * (adel3a + adel3) - ax3

adum4     delayr    1
adel4a    deltap3   idel4 + k4 * ipitchmod
          delayw    anoise + afilt2 - afilt3

kdel4     downsamp  adel4a
          if kdel4 < 0 goto or4
klimit4   =         ilimit1
          goto next4
or4:
klimit4   =         ilimit2
next4:
ax4       delay1    adel4a
adel4     =         klimit4 * (adel4a + adel4) - ax4

afilt1    tone      adel1 * igain, 20000
afilt2    tone      adel2 * igain, 20000
afilt3    tone      adel3 * igain, 20000
afilt4    tone      adel4 * igain, 20000

aoutl     =         (afilt1 + afilt3) * iamp
aoutr     =         (afilt2 + afilt4) * iamp

aoutl     dcblock   aoutl
aoutr     dcblock   aoutr

          xout      aoutl, aoutr
          endop

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4

ksend     init      0.15                           ; Reverb, 0 to 1
aL, aR    gong      iamp, icps, -1, -1, gi_sine
          outs      aL, aR
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99                             ; a hall for all the notes
aL, aR    reverbsc  garvL, garvR, 0.8, 9000
          outs      aL, aR
          clear     garvL, garvR
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   2    48 90
i 1  1   2    48 75
i 1  1.5 2    55 85
i 1  2   2    48 80
i 1  3   2    43 100
i 1  3.5 2    48 90
i 1  4   2    52 75
i 1  4.5 2    55 85
i 1  5   3    60 80
i 1  6   5    36 100
i 99 0   13.5
e
</CsScore>
</CsoundSynthesizer>
