<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-ansible-cathedral.csd: Ansible Cathedral
; Dave Seidel. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giTblSz   init      1048577

; sine wave
giFn1     ftgen     1, 0, giTblSz, 10, 1

; initialize line object
gkdiff    init      1
ga_bluemix_2_0 init      0
ga_bluemix_2_1 init      0
ga_bluemix_3_0 init      0
ga_bluemix_3_1 init      0
ga_bluesub_Master_0 init      0
ga_bluesub_Master_1 init      0

gk_blue_auto0 init      8000
gk_blue_auto1 init      0.8126968145
gk_blue_auto2 init      0.8572772145
gk_blue_auto3 init      -1
gk_blue_auto4 init      8000
gk_blue_auto5 init      0.947629869
gk_blue_auto6 init      0.4868662655
gk_blue_auto7 init      -2
gk_blue_auto8 init      0

          opcode    pan_equal_power, aa, ak

ain, kpan xin
kangl     =         1.57079633 * (kpan + 0.5)
          xout      ain*sin(kangl), ain*cos(kangl)

          endop
          opcode    blueEffect0, aa, aa

ain1, ain2 xin
aout1, aout2 reverbsc  ain1, ain2, gk_blue_auto1, gk_blue_auto0, sr, 0.5

aout1     =         (ain1 * gk_blue_auto2) + (aout1 * (1 - gk_blue_auto2))
aout2     =         (ain2 * gk_blue_auto2) + (aout2 * (1 - gk_blue_auto2))

          xout      aout1, aout2

          endop
          opcode    blueEffect1, aa, aa

ain1, ain2 xin
aout1, aout2 reverbsc  ain1, ain2, gk_blue_auto5, gk_blue_auto4, sr, 0.5

aout1     =         (ain1 * gk_blue_auto6) + (aout1 * (1 - gk_blue_auto6))
aout2     =         (ain2 * gk_blue_auto6) + (aout2 * (1 - gk_blue_auto6))

          xout      aout1, aout2

          endop

          instr     1          ; untitled
kphase    line      p4, p3, p5
gkdiff    tablei    kphase, p6, 1
          endin

          instr     2          ; binaural beater - gkdiff
idur      =         p3         ; duration
iamp      =         ampdb(p4)/2 ; amplitude
icent     =         p5         ; center frequency (Hz)
idiff     =         p6         ; difference (Hz)
itab      =         p7         ; function table number (waveform)
irise     =         p8         ; envelope rise time
ifall     =         p9         ; envelope fall time

; amplitude envelope
ke        linen     iamp, irise, idur, ifall

; determine pitches
kdiff     =         idiff * gkdiff
kp1       =         icent + (kdiff/2)
kp2       =         icent - (kdiff/2)

; printks "center=%f beat=%f => freq1=%f freq2=%f\\n", 1000, icent, idiff, kp1, kp2

; generate tones
asig1     poscil3   ke, kp1, itab
asig2     poscil3   ke, kp2, itab

; output
ga_bluemix_2_0 =         ga_bluemix_2_0 +  asig1
ga_bluemix_2_1 =         ga_bluemix_2_1 +  asig2

          endin

          instr     3          ; chebyshev
idur      =         p3         ; duration
iamp      =         ampdb(p4)  ; amplitude
ipitch    =         p5         ; center frequency (Hz)
ipan      =         p6
itab      =         p7

; jittered harmonics
          seed      0
kmin      init      1
kmax      init      4
k1        jitter    0.5, kmin, kmax
k1ofs     init      0.5
k2        jitter    0.25, kmin, kmax
k2ofs     init      -0.25
k3        jitter    0.333, kmin, kmax
k3ofs     init      -0.333
k4        jitter    0.25, kmin, kmax
k4ofs     init      0.5
k5        jitter    0.35, kmin, kmax
k5ofs     init      0.35
k6        jitter    0.5, kmin, kmax
k6ofs     init      -0.5

; generate wave
ke        linen     1, 5, idur, 10
ax        poscil3   ke, ipitch, itab

; waveshape it
ay        chebyshevpoly ax, 0, k1+k1ofs, k2+k2ofs, k3+k3ofs, k4+k4ofs, k5+k5ofs, k6+k6ofs
aout      dcblock2  ay

al, ar    pan_equal_power aout, ipan
ga_bluemix_3_0 =         ga_bluemix_3_0 +  al*iamp
ga_bluemix_3_1 =         ga_bluemix_3_1 +  ar*iamp

          endin

          instr     4          ; Blue Mixer Instrument
ktempdb   =         ampdb(gk_blue_auto3)
ga_bluemix_2_0 =         ga_bluemix_2_0 * ktempdb
ga_bluemix_2_1 =         ga_bluemix_2_1 * ktempdb
ga_bluemix_2_0, ga_bluemix_2_1 blueEffect0 ga_bluemix_2_0, ga_bluemix_2_1
ga_bluesub_Master_0 sum       ga_bluesub_Master_0, ga_bluemix_2_0
ga_bluesub_Master_1 sum       ga_bluesub_Master_1, ga_bluemix_2_1
ktempdb   =         ampdb(gk_blue_auto7)
ga_bluemix_3_0 =         ga_bluemix_3_0 * ktempdb
ga_bluemix_3_1 =         ga_bluemix_3_1 * ktempdb
ga_bluemix_3_0, ga_bluemix_3_1 blueEffect1 ga_bluemix_3_0, ga_bluemix_3_1
ga_bluesub_Master_0 sum       ga_bluesub_Master_0, ga_bluemix_3_0
ga_bluesub_Master_1 sum       ga_bluesub_Master_1, ga_bluemix_3_1
ktempdb   =         ampdb(gk_blue_auto8)
ga_bluesub_Master_0 =         ga_bluesub_Master_0 * ktempdb
ga_bluesub_Master_1 =         ga_bluesub_Master_1 * ktempdb
          outc      ga_bluesub_Master_0, ga_bluesub_Master_1
ga_bluemix_2_0 =         0
ga_bluemix_2_1 =         0
ga_bluemix_3_0 =         0
ga_bluemix_3_1 =         0
ga_bluesub_Master_0 =         0
ga_bluesub_Master_1 =         0

          endin
</CsInstruments>
<CsScore>
f 2 0 16384 -7 3.0000002384 3260.416015625 3.0000002384 16.3840332031 5 1622.0158691406 5
    16.3842773438 2 2457.599609375 2 826.521484375 7 1614.6943359375 7 1654.7841796875 4
    1622.0166015625 4 13.455078125 1 3279.728515625 1

t 0 7.5

i 2 0.0 5 -9.000000 45.000000  1.000000 1 5 10
i 2 0.0 5 -9.000000 90.000000  1.000000 1 5 10
i 2 0.0 5 -9.000000 180.000000 1.000000 1 5 10
i 2 0.0 5 -9.000000 360.000000 1.000000 1 5 10
i 2 0.0 5 -9.000000 720.000000 1.000000 1 5 10
i 1 0.0 5 0.0       1          2
i 3 0.0 5 -26       180        -0.25    1
i 3 0.0 5 -26       180        0.25     1
i 3 0.0 5 -30       360        -0.50    1
i 3 0.0 5 -30       360        0.50     1
i 4 0   5
e
</CsScore>
</CsoundSynthesizer>
