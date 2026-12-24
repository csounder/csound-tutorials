<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-moog-two.csd: Two Pulses and a Moog Filter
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
krez      init      0.1   ; controller 1, .1 to 1
kfco      init      2050  ; controller 2, 100 to 4000

iamp      =         .519

kl1       init      2     ; controller 3, 0 to 4
kl2       init      3     ; controller 4, 0 to 6
kdetune   init      1     ; controller 5, .99 to 1.01

klfo      oscil     kl1, kl2, 1
klfo      =         klfo + kl1
apulse1   buzz      1, icps+klfo * .5, sr*.5/icps*.5, 1
apulse2   buzz      1, icps*kdetune, sr*.5/(icps*kdetune), 1

apulse1   =         (apulse1+apulse2)*.5
asaw      integ     apulse1
ax        =         asaw-.5
k1        expseg    icps * 16, 4, icps * 4

ayn       moogvcf   ax, k1, krez
kmgate    linsegr   0, .1, 1, 1, .5, .25, 0
          outs      ayn * iamp * kmgate, ayn* iamp * kmgate

          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1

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
