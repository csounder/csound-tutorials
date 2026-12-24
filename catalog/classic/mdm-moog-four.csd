<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-moog-four.csd: Pulse Width and a Moog Filter
; Jacob Joaquin. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

          instr     1

inum      =         p4
icps      =         cpsmidinn(p4)
iamp      =         .183

krez      init      0                     ; controller 1, 0 to 1
kl1       init      0.5                   ; controller 2, 0 to 1
kl2       init      6                     ; controller 3, 0 to 12

kpwm      init      1                     ; controller 4, 0 to 2
ifilt     =         icps+(icps * 16-(icps))*.5 ; controller 5, icps to icps * 16
ifatt     =         0.255                 ; controller 6, .01 to .5
ifdec     =         1.602                 ; controller 7, .01 to 2

kvib      init      0+(icps * .1-(0))*.5  ; controller 8, 0 to icps * .1
kvib2     init      6                     ; controller 9, 0 to 12

iatt      =         0.255                 ; controller 10, .01 to .5
idec      =         2.505                 ; controller 11, .01 to 5
iwave1    =         2                     ; controller 12, 1 to 3
iwave2    =         2                     ; controller 13, 1 to 3

klfo      oscil     kl1, kl2, 1
klfo2     oscil     kvib, kvib2, 1
klfo2     =         klfo2 + kvib

k1        linsegr   0, ifatt, ifilt, ifdec, 0

asig      vco       1, icps*.996+klfo2, int(iwave1), klfo + kpwm, 1, 1/icps*.996
asig2     vco       1, icps*.5+(klfo2*.5), int(iwave2), klfo + kpwm, 1, 1/icps*.5

asig      =         (asig + asig2) *.5
ayn       moogvcf   asig, k1, krez
kmgate    linsegr   0, iatt, 1, idec, 0
          outs      ayn * kmgate * iamp, ayn * kmgate * iamp

          endin
</CsInstruments>
<CsScore>
f 1 0 65536 10 1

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
e
</CsScore>
</CsoundSynthesizer>
