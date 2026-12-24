<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; glasgow-adoor.csd: A Door
; Susanne Hein. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; CENTRE FOR MUSIC TECHNOLOGY - GLASGOW UNIVERSITY
; SOFTWARE SYNTHESIS AND COMPOSITION SYSTEMS
; TUTOR: DR MIRANDA
; STUDENT NAME: SUSANNE HEIN
; INSTRUMENT: ADOOR.ORC
; HUMAN VOICE SOUND WITH GBUZZED PITCH

garvbsig  init      0

          instr     1
; JITTER
k1        linseg    0, p3*0.1, 0, p3*0.4, 0.4, p3*0.5, 0
a1        gbuzz     200, p4, 15, 1, k1, 3
krnd1     randi     0.02, 0.05
krnd2     randi     0.02, 0.111
krnd3     randi     0.02, 1.219
ksum      =         krnd1+krnd2+krnd3
kfnd      =         p4*k1+(p4*ksum)
; VIBRATO
kaw       rand      0.03
kawt      =         abs(kaw)+.03
kvib      oscil     (kfnd*kawt), 5.2, 1
kfund     =         kvib+kfnd
; VOICING SOURCE
knh       =         int(11025/p4)
apulsev   buzz      ampdb(p7), kfund, knh, 1
apulseqv  buzz      ampdb(p8), kfund, knh, 1
alpfgv    reson     apulsev, 0, p5*1.414, 1
alpfgqv   reson     apulseqv, 0, p5*1.414, 1
alpfqs    reson     alpfgqv, 0, p6*1.414, 1
anv       balance   alpfgv, apulsev
aqsv      balance   alpfqs, apulseqv
avoicing  =         anv+aqsv
; NOISE SOURCE
arnd      rand      1
amodf     oscil     0.5, kfund, 2
afric     =         (0.5*arnd)+amodf
kah       =         ampdb(40)/2
amodh     oscil     kah, kfund, 2
aspir     =         (kah*arnd)+amodh
; SERIAL FILTERS
abrfzc    =         avoicing+aspir
abpf1c    reson     abrfzc, 622.5, 80, 1
abpf2c    reson     abpf1c, 1028, 90, 1
abpf3c    reson     abpf2c, 2900, 120, 1
abpf4c    reson     abpf3c, 3900, 130, 1
abpf5c    =         abpf4c

acascout  balance   abpf5c, avoicing+aspir
; PARALLEL FILTERS
abpf2p    reson     afric*ampdb(-6), 1028, 90, 1
abpf3p    reson     afric*ampdb(-32), 2900, 120, 1
abpf4p    reson     afric*ampdb(-20), 3900, 130, 1
abpf5p    reson     afric*ampdb(-50), 4950, 140, 1
abypass   =         afric*ampdb(0)
aparout   =         abpf2p+abpf3p+abpf4p+abpf5p+abypass

; ENVELOPE

kenv      linseg    0, 0.05*p3, 1, 0.01*p3, 0.9, 0.79*p3, 0.85, 0.15*p3, 0
atot      =         (acascout+aparout)*kenv
aout      =         (atot*a1)/200
          outall    aout/32768
garvbsig  =         garvbsig+aout*p9
          endin

          instr     2
asig      reverb    garvbsig, 5
          outall    asig/32768
garvbsig  =         0
          endin
</CsInstruments>
<CsScore>
; Centre for music technology - glasgow university
; Software synthesis and composition systems
; TUTOR: DR MIRANDA
; STUDENT NAME: SUSANNE HEIN
; SCORE FOR: ADOOR.ORC

f 1 0 4096 10 1
f 2 0 1024 19 0.5 0.5 270 0.5
f 3 0 8192 9 1 1 90

t 0 90

; p2 = Start time of the sound event in seconds
; p3 = Duration of the sound event in seconds
; p4 = Fundamental pitch of the sound
; p5 = LPF's cutoff frequency in Hz
; p6 = LPF's cutoff frequency in Hz
; p7 = Amplitude of normal voicing in dB
; p8 = Amplitude of quasi-sinusoidal voicing in dB

i 1 0 3  1311.12 1300 2093 86 80 0.03
i 2 0 10
e
</CsScore>
</CsoundSynthesizer>
