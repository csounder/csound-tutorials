<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-chime.csd: Door Chime
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
iamp      =         ampdb(p4)
ifreq     =         p5
kc1       =         5
kc2       =         5
kvdepth   =         0.005
kvrate    =         6
ifn1      =         1
ifn2      =         1
ifn3      =         1
ifn4      =         1
ivfn      =         1
asig      fmbell    iamp, ifreq, kc1, kc2, kvdepth, kvrate, ifn1, ifn2, ifn3, ifn4, ivfn
          outall    asig/52852
          endin
</CsInstruments>
<CsScore>
; Function 1 generates a sine wave.
f 1 0 1024 10 1

; INST. START     DUR. AMP. FREQ.
i 1     0         7    70   698.460022
i 1     0.000000  7    70   698.460022
i 1     0.000000  7    70   587.330017
i 1     0.000000  7    70   1174.699951
i 1     3.000000  7    70   1174.699951
i 1     3.500000  7    70   1046.500000
i 1     3.800000  7    70   587.330017
i 1     7.000000  7    70   587.330017
i 1     8.500000  7    70   1174.699951
i 1     9.400000  7    70   1046.500000
i 1     7.000000  7    70   698.460022
i 1     7.500000  7    70   587.330017
i 1     7.800000  7    70   1046.500000
i 1     8.000000  7    70   698.460022
i 1     8.000000  7    70   880.000000
i 1     8.000000  7    70   880.000000
i 1     12.500000 7    70   587.330017
i 1     13.750000 7    70   698.460022
i 1     2.900000  7    70   587.330017
i 1     4.200000  7    70   880.000000
i 1     9.000000  7    70   698.460022
i 1     3.120000  7    70   880.000000
i 1     5.100000  7    70   1174.699951
i 1     11.100000 7    70   1174.699951
i 1     3.880000  7    70   1174.699951
i 1     5.100000  7    70   1174.699951
i 1     10.500000 7    70   1046.500000
i 1     3.560000  7    70   880.000000
i 1     6.000000  7    70   880.000000
i 1     12.600000 7    70   698.460022
i 1     4.320000  7    70   880.000000
i 1     6.450000  7    70   587.330017
i 1     13.350000 7    70   1046.500000
i 1     4.540000  7    70   1174.699951
e
</CsScore>
</CsoundSynthesizer>
