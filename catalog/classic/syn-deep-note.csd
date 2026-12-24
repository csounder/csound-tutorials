<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-deep-note.csd: A Cloud Becomes a Chord
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1  ; THX

ipch1     =         p4
ipch2     =         p5

iamp      =         ampdb(68)
kpch      linseg    ipch1, 13, ipch1, 3, ipch2, p3 - 16, ipch2
kjit      jitter    30, 1, 3
kjitAdjust linseg    1, 11, 0, 1, 0
kjit      =         kjit * kjitAdjust
kpch      =         kpch + kjit
kamp      linseg    0, 13, .5, 3, 1, p3 - 20, 1, 4, 0
aout      vco2      1, kpch, 4, 0.95
aout      moogvcf   aout, 10000, 0.1
aout      =         aout * iamp * kamp
          outs      aout/32768, aout/32768

          endin
</CsInstruments>
<CsScore>
i 1 0.0 24 242.123632 154.717337
i 1 0.0 24 388.549784 151.822915
i 1 0.0 24 216.403754 302.895552
i 1 0.0 24 295.778015 604.147337
i 1 0.0 24 335.026763 304.845763
i 1 0.0 24 281.487874 154.978345
i 1 0.0 24 335.942032 153.791617
i 1 0.0 24 226.934174 301.752344
i 1 0.0 24 378.336862 152.036373
i 1 0.0 24 291.885806 603.636450
i 1 0.0 24 363.968490 300.789268
i 1 0.0 24 232.261404 152.623117
i 1 0.0 24 248.091672 301.957560
i 1 0.0 24 222.733215 150.588412
i 1 0.0 24 392.451897 303.456524
i 1 0.0 24 351.061276 302.576620
i 1 0.0 24 256.316071 602.694086
i 1 0.0 24 251.832031 154.105900
i 1 0.0 24 266.233030 301.967995
i 1 0.0 24 334.284821 151.193947
i 1 0.0 24 335.962437 603.125565
i 1 0.0 24 256.082340 151.669756
i 1 0.0 24 381.245917 153.183438
i 1 0.0 24 352.979642 304.568759
i 1 0.0 24 343.574373 152.269498
i 1 0.0 24 367.537508 304.809161
i 1 0.0 24 240.386441 151.680442
i 1 0.0 24 203.584975 601.311741
i 1 0.0 24 396.644814 600.977800
i 1 0.0 24 256.140783 151.566829
e
</CsScore>
</CsoundSynthesizer>
