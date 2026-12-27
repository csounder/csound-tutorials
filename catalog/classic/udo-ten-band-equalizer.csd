<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; udo-ten-band-equalizer.csd: Ten Bands, after Audacious
; Steven Yi. From The Csound Catalog: User-Defined Opcodes. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    audacious_bp2, k, kik
kin, ifC, kgain xin
; ; Calc Coefficients
ith       =         2 * 3.14159265 * (ifC / sr)
iC        =         (1 - tan(ith * 1.2247449 / 2)) / (1 + tan(ith * 1.2247449 / 2))
ia0       =         (1 + iC) * cos(ith)
ia1       =         -iC
ib0       =         (1 - iC) / 2
ib1       =         -1.005
kout      init      0
kwq0      init      0
kwq1      init      0
kG        =         pow(10, kgain / 20)  - 1
; ; Filter Code
kyt       =         kin
kw        =         kyt * ib0 + kwq0 * ia0 + kwq1 * ia1
kyt       +=        (kw + kwq1 * ib1) * kG
; ; Memory
kwq1      =         kwq0
kwq0      =         kw
          xout      kyt
          endop
          opcode    audaciouseq, a, akkkkkkkkkk
ain, kgain1, kgain2, kgain3, kgain4, kgain5, kgain6, kgain7, kgain8, kgain9, kgain10 xin
aout      =         0
kndx      =         0
          while (kndx < ksmps) do
ksamp     audacious_bp2 ain[kndx], 31.25, kgain1
ksamp     audacious_bp2 ksamp, 62.5, kgain2
ksamp     audacious_bp2 ksamp, 125, kgain3
ksamp     audacious_bp2 ksamp, 250, kgain4
ksamp     audacious_bp2 ksamp, 500, kgain5
ksamp     audacious_bp2 ksamp, 1000, kgain6
ksamp     audacious_bp2 ksamp, 2000, kgain7
ksamp     audacious_bp2 ksamp, 4000, kgain8
ksamp     audacious_bp2 ksamp, 8000, kgain9
aout[kndx] audacious_bp2 ksamp, 16000, kgain10
kndx      +=        1
          od
          xout      aout
          endop

          instr     1
k31_25    init      0   ; 31.25 Hz, -12 to 12
k62_5     init      4   ; 62.5 Hz, -12 to 12
k125      init      6   ; 125 Hz, -12 to 12
k250      init      0   ; 250 Hz, -12 to 12
k500      init      -6  ; 500 Hz, -12 to 12
k1000     init      -3  ; 1000 Hz, -12 to 12
k2000     init      2   ; 2000 Hz, -12 to 12
k4000     init      6   ; 4000 Hz, -12 to 12
k8000     init      8   ; 8000 Hz, -12 to 12
k16000    init      4   ; 16000 Hz, -12 to 12
ain       diskin2   "drb-chords.wav", 1, 0, 1 ; the live input
aout      audaciouseq ain*.4, k31_25, k62_5, k125, k250, k500, k1000, k2000, k4000, k8000, k16000
          outs      aout*.7, aout*.7
          endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
