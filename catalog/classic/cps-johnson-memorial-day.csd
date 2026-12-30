<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-johnson-memorial-day.csd: Memorial Day
; Aaron Krister Johnson. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ; global channel signals
gaL       init      0
gaR       init      0
; ; base pitch info
gibase    init      256 * (8/9)
giedo     init      31
; ; sine wave table
gisine    ftgen     1, 0, 16384, 10, 1
; ; basic envelope for background "horns"
gihenv    ftgen     10, 0, 8192, 25, 0, 0.01, 2731, 1, 5461, 1, 8192, 0.01
; ; index envelope for bells
gibienv   ftgen     20, 0, 8192, 25, 0, 0.01, 11, 3.2, 19, 0.1, 8192, 0.01
; ; vol envelope for bells
gibvenv   ftgen     21, 0, 8192, 25, 0, 0.01, 11, 1, 8192, 0.01
; ; horn event lengths 1
gihev1    ftgen     11, 0, 5, -2, 11, 7, 5, 7, 7
; ; horn event lengths 2
gihev2    ftgen     12, 0, 5, -2, 7, 7, 11, 5, 11
; ; background pitches
gihp      ftgen     13, 0, 32, -2, 1/4, 1/2, 3/4, 1/1, 5/4, 4/3, 9/8, 5/4, 1/1, 1/2, 3/4, 1/1, 5/4, 4/3, 9/8, 3/2, 3/4
; ; translate rational pitches to EDO pitches
gihpedo   ftgen     14, 0, 32, -2, 0
giloop    init      0
          while giloop < 32 do
icur      table     giloop, gihp
ideg      =         round(logbtwo(icur) * giedo)
ipch      =         gibase * pow(2, ideg/giedo)
          tablew    ipch, giloop, gihpedo
giloop    +=        1
          od
; ; bell melody pitches
gib_all   ftgen     15, 0, 256, -2, 15/8, 1, 1, 9/4, 1, 1, 2/1, 2, 1, 3/2, 3, 1, 4/3, 1, 1, 3/2, 1, 1, 5/3, 3, 1, 7/4, \
                      7, 1, 7/4, 28, 0, 4/3, 1, 1, 5/3, 1, 1, 3/2, 2, 1, 9/8, 3, 1, 1/1, 1, 1, 9/8, 1, 1, 5/4, 3, 1, \
                      1/1, 7, 1, 1/1, 31, 0, 15/8, 1, 1, 9/4, 1, 1, 2/1, 2, 1, 3/2, 3, 1, 4/3, 1, 1, 3/2, 1, 1, 5/3, \
                      3, 1, 7/4, 7, 1, 7/4, 28, 0, 4/3, 1, 1, 5/3, 1, 1, 3/2, 2, 1, 9/8, 3, 1, 1/1, 1, 1, 9/8, 1, 1, \
                      5/4, 3, 1, 1/1, 7, 1, 1/1, 31, 0, 1/1, 1, 1, 9/8, 1, 1, 4/3, 2, 1, 5/4, 3, 1, 3/2, 7, 1, 3/2, 9, \
                      0, 9/8, 1, 1, 5/4, 1, 1, 3/2, 2, 1, 4/3, 3, 1, 5/3, 7, 1, 5/3, 9, 0, 7/4, 1, 1, 7/4, 2, 1, 15/8, \
                      1, 1, 15/8, 1, 1, 9/4, 2, 1, 2/1, 1, 1, 5/3, 2, 1, 4/3, 1, 1, 3/2, 3, 1, 5/4, 2, 1, 4/3, 1, 1, \
                      9/8, 13, 1, 9/8, 23, 0, 15/8, 1, 1, 9/4, 1, 1, 2/1, 2, 1, 3/2, 3, 1, 4/3, 1, 1, 3/2, 1, 1, 5/3, \
                      3, 1, 7/4, 7, 1, 7/4, 28, 0, 4/3, 1, 1, 5/3, 1, 1, 3/2, 2, 1, 9/8, 3, 1, 1/1, 1, 1, 9/8, 1, 1, \
                      5/4, 3, 1, 1/1, 7, 1, 1/1, 31, 0
; ; unwrap the above "all" table into 3 different tables:
gib_pch   ftgen     16, 0, 128, -2, 0
gib_len   ftgen     17, 0, 128, -2, 0
gib_gate  ftgen     18, 0, 128, -2, 0
giloop    =         0
          while giloop < 128 do
icur_pch  table     giloop * 3, gib_all
ideg      =         round(logbtwo(icur_pch) * giedo)
ipch      =         gibase * 2 * pow(2, ideg/giedo)
          tablew    ipch, giloop, gib_pch
icur_len  table     giloop * 3 + 1, gib_all
          tablew    icur_len, giloop, gib_len
icur_gate table     giloop * 3 + 2, gib_all
          tablew    icur_gate, giloop, gib_gate
giloop    +=        1
          od
          instr     1999  ; the end
          event_i   "e", 0, 276
          endin

          instr     fm_horn_1_trig
itime_unit =         0.53
istart    =         0
iloop     =         5
iinitndx  =         0
ifn_times =         gihev1
ip_start  =         0
ip_loop   =         17
ip_initndx =         0
ifn_pchs  =         gihpedo
iamp      =         0.6
ipan      =         0.1
kdur      init      0
kpch      init      0
ktrig     seqtime   itime_unit, istart, iloop, iinitndx, ifn_times
          trigseq   ktrig, istart, iloop, iinitndx, ifn_times, kdur
          trigseq   ktrig, ip_start, ip_loop, ip_initndx, ifn_pchs, kpch
          schedkwhennamed ktrig, 0, 0, "fm_horn", 0, kdur, iamp, kpch, ipan
          endin

          instr     fm_horn_2_trig
itime_unit =         0.53
istart    =         0
iloop     =         5
iinitndx  =         0
ifn_times =         gihev2
ip_start  =         0
ip_loop   =         17
ip_initndx =         1
ifn_pchs  =         gihpedo
iamp      =         0.6
ipan      =         0.9
kdur      init      0
kpch      init      0
ktrig     seqtime   itime_unit, istart, iloop, iinitndx, ifn_times
          trigseq   ktrig, istart, iloop, iinitndx, ifn_times, kdur
          trigseq   ktrig, ip_start, ip_loop, ip_initndx, ifn_pchs, kpch
          schedkwhennamed ktrig, 0, 0, "fm_horn", 0, kdur, iamp, kpch, ipan
          endin

          instr     fm_bell_trig
; timing sequence
itime_unit =         0.53
istart    =         0
iloop     =         128
iinitndx  =         0
ifn_times =         gib_len
; pitch sequence
ip_start  =         0
ip_loop   =         128
ip_initndx =         0
ifn_pchs  =         gib_pch
; gate sequence
io_start  =         0
io_loop   =         128
io_initndx =         0
ifn_gate  =         gib_gate
; the rest of the things
kdur      init      0
kpch      init      0
kgate     init      0
ktrig     seqtime   itime_unit, istart, iloop, iinitndx, ifn_times
          trigseq   ktrig, istart, iloop, iinitndx, ifn_times, kdur
          trigseq   ktrig, ip_start, ip_loop, ip_initndx, ifn_pchs, kpch
          trigseq   ktrig, io_start, io_loop, io_initndx, ifn_gate, kgate
          schedkwhennamed ktrig, 0, 0, "fm_bell", 0, kdur, kgate, kpch
          endin

          instr     fm_drone
idur      =         3600
iamp      =         0.65
ipch      =         gibase * 0.25
icar      =         1
iratio    =         1
iidx      =         3.1415
isine     =         1
kenv      expsegr   0.001, 2, iamp, 0, iamp, 10, 0.001
kenv      =         kenv - 0.01
kjit1     jitter    1, 0.4, 3.7
kjit2     jitter    1, 0.4, 3.7
kpch1     =         ipch + kjit1
kpch2     =         ipch + kjit2
afm0      foscil    kenv, kpch1, icar, iratio, iidx, isine
afm1      foscil    kenv, kpch2, icar, iratio, iidx, isine
gaL       +=        afm0
gaR       +=        afm1
          endin

          instr     fm_horn
idur      =         p3    ; * (47/53)
iamp      =         p4
ipch      =         p5
ipchdet   =         ipch * 1.002997
ipan      =         p6
ipandet   =         0.5 + ((ipan - 0.5) / 2)
isine     =         1
idel      =         0
ienvfn    =         10
icar      =         1
iratio    =         1
iratdet   =         1.001
kenv      oscil1    idel, iamp, idur, ienvfn
afm1      foscil    kenv, ipch, icar, iratdet, kenv * 2.5, isine
afm2      foscil    kenv, ipchdet, icar, iratio, kenv * 2.5, isine
afm1L, afm1R pan2      afm1, ipandet
afm2L, afm2R pan2      afm2, ipan
gaL       +=        afm1L + afm2L
gaR       +=        afm1R + afm2R
          endin

          instr     fm_bell
idur1     =         2.5
idur2     =         5
idel      =         0
iamp      =         p4 * 0.13
ipch      =         p5
ipan1     =         0.3
ipan2     =         0.6
ipan3     =         0.4
ipan4     =         0.7
isine     =         1
iienv     =         gibienv
ivenv     =         gibvenv
icar      =         1
iratio1   =         2.667
iratio2   =         1
kienv1    oscil1    idel, iamp, idur1, iienv
kvenv1    oscil1    idel, iamp, idur1, ivenv
kienv2    oscil1    idel, iamp, idur2, iienv
kvenv2    oscil1    idel, iamp, idur2, ivenv
kvib      oscil     4, 6, isine
afm1      foscil    kvenv1, ipch, icar, iratio1, kienv1, isine
afm2      foscil    kvenv1, ipch, icar * 2.01, iratio1, kienv1, isine
afm3      foscil    kvenv2, k(ipch) + kvib, icar, iratio2, kienv2, isine
afm4      foscil    kvenv2, k(ipch) + kvib, icar * 2.01, iratio2, kienv2, isine
afm1L, afm1R pan2      afm1, ipan1
afm2L, afm2R pan2      afm2, ipan2
afm3L, afm3R pan2      afm3, ipan3
afm4L, afm4R pan2      afm4, ipan4
gaL       +=        afm1L + afm2L + afm3L + afm4L
gaR       +=        afm1R + afm2R + afm3R + afm4R
          endin

          instr     reverb
ifb       =         0.97
ifco      =         8000
iwet      =         0.45
idry      =         (1 - iwet)
iscale    =         0.17
adryL     =         gaL
adryR     =         gaR
awetL, awetR reverbsc  adryL, adryR, ifb, ifco
asigL     =         ((adryL * idry) + (awetL * iwet)) * iscale
asigR     =         ((adryR * idry) + (awetR * iwet)) * iscale
asigL     dcblock   asigL
asigR     dcblock   asigR
; ; 10-BAND EQ
iqvar     =         1.414
ivol1     =         ampdb(1.08)
ivol2     =         ampdb(0.1)
ivol3     =         ampdb(5.024)
ivol4     =         ampdb(-11.132)
ivol5     =         ampdb(-11.132)
ivol6     =         ampdb(-3.4480)
ivol7     =         ampdb(0.888)
ivol8     =         ampdb(1.476)
ivol9     =         ampdb(1.476)
ivol10    =         ampdb(0)
; ; left channel EQ
ale1      butterbp  asigL, 31, 31/iqvar
alo1      =         ale1 * ivol1
ale2      butterbp  asigL, 63, 63/iqvar
alo2      =         ale2 * ivol2
ale3      butterbp  asigL, 125, 125/iqvar
alo3      =         ale3 * ivol3
ale4      butterbp  asigL, 250, 250/iqvar
alo4      =         ale4 * ivol4
ale5      butterbp  asigL, 500, 500/iqvar
alo5      =         ale5 * ivol5
ale6      butterbp  asigL, 1000, 1000/iqvar
alo6      =         ale6 * ivol6
ale7      butterbp  asigL, 2000, 2000/iqvar
alo7      =         ale7 * ivol7
ale8      butterbp  asigL, 4000, 4000/iqvar
alo8      =         ale8 * ivol8
ale9      butterbp  asigL, 8000, 8000/iqvar
alo9      =         ale9 * ivol9
ale10     butterbp  asigL, 16000, 16000/iqvar
alo10     =         ale10 * ivol10
; ; right channel EQ
are1      butterbp  asigR, 31, 31/iqvar
aro1      =         are1 * ivol1
are2      butterbp  asigR, 63, 63/iqvar
aro2      =         are2 * ivol2
are3      butterbp  asigR, 125, 125/iqvar
aro3      =         are3 * ivol3
are4      butterbp  asigR, 250, 250/iqvar
aro4      =         are4 * ivol4
are5      butterbp  asigR, 500, 500/iqvar
aro5      =         are5 * ivol5
are6      butterbp  asigR, 1000, 1000/iqvar
aro6      =         are6 * ivol6
are7      butterbp  asigR, 2000, 2000/iqvar
aro7      =         are7 * ivol7
are8      butterbp  asigR, 4000, 4000/iqvar
aro8      =         are8 * ivol8
are9      butterbp  asigR, 8000, 8000/iqvar
aro9      =         are9 * ivol9
are10     butterbp  asigR, 16000, 16000/iqvar
aro10     =         are10 * ivol10
; ; send to output
kfade     expseg    (0.01), 4, (1.0), 251, (1.0), 15, (0.01)
kfade     =         (kfade - 0.01)
aoutL     =         (alo1 + alo2 + alo3 + alo4 + alo5 + alo6 + alo7 + alo8 + alo9 + alo10)
aoutR     =         (aro1 + aro2 + aro3 + aro4 + aro5 + aro6 + aro7 + aro8 + aro9 + aro10)
          outs      aoutL * kfade, aoutR * kfade
          clear     gaL, gaR
          endin
</CsInstruments>
<CsScore>
i 1999             0     276  ; stops after 276 seconds
i "fm_drone"       0     271
i "fm_horn_1_trig" 0     271
i "fm_horn_2_trig" 0     271
i "fm_bell_trig"   46.11 224.89
i "reverb"         0     271
</CsScore>
</CsoundSynthesizer>
