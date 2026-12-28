<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-imitative-additive.csd: Imitative Additive Synthesis
; Joachim Heintz. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Imitative Additive Synthesis
; by Joachim Heintz, March 2011, an example for CsoundQt.
; Described in "Mimesis and Shaping - Imitative Additive Synthesis in Csound",
; Linux Audio Conference 2011.
; Here without the panel of CsoundQt and without the live input, and each key
; makes its own analysis.

          seed      0

gifftsiz  =         1024                      ; fft size
giovlap   =         gifftsiz / 4              ; overlap

giamps    ftgen     0, 0, gifftsiz/2+1, 2, 0  ; table for bin amps
giampcpy  ftgen     0, 0, gifftsiz/2+1, 2, 0  ; needed for the TabIndxNMax_k opcode
gifreqs   ftgen     0, 0, gifftsiz/2+1, 2, 0  ; table for bin freqs
gimaxindc ftgen     0, 0, gifftsiz/2+1, 2, 0  ; indices for temporal maxima of giamps
gisine    ftgen     0, 0, 2^10, 10, 1

gisnd1    ftgen     1, 0, 0, 1, "fox.wav", 0, 0, 1
gisnd2    ftgen     2, 0, 0, 1, "BratscheMono.wav", 0, 0, 1
gisnd3    ftgen     3, 0, 0, 1, "Gong.aif", 0, 0, 1
gisnd4    ftgen     4, 0, 0, 1, "glass.aif", 0, 0, 1

          opcode    TabMinVal_k, k, ii
ift, iftlen xin
kminval   tab       0, ift
kndx      =         1
loop:
kval      tab       kndx, ift
kminval   =         (kval < kminval ? kval : kminval)
          loop_lt   kndx, 1, iftlen, loop
          xout      kminval
          endop

          opcode    TabMaxValIndx_k, kk, iikk
; returns the maximum value of a function table and its index
ift, iftlen, kstrt, kshft xin
kndx      =         kstrt
kresultindx =         kstrt
kresultval tab       kstrt, ift               ; first value in the table as comparison
loop:
kval      tab       kndx, ift
          if kval > kresultval then
kresultindx =         kndx
kresultval =         kval
          endif
          loop_lt   kndx, kshft, iftlen, loop
          xout      kresultval, kresultindx
          endop

          opcode    TabIndxNMax_k, 0, iiiik
; writes the indices of the khowmany largest values of iftsrc into iftdest
; bin 0 is omitted
iftsrc, isrclen, iftcpy, iftdest, khowmany xin
          tablecopy iftcpy, iftsrc            ; leave iftsrc (the amp table) untouched
kmin      TabMinVal_k iftcpy, isrclen
kwritindx =         0
loop:
kval, kndx TabMaxValIndx_k iftcpy, isrclen, 1, 1
          tabw      kmin-1, kndx, iftcpy      ; replace this maximum by kmin-1
          tabw      kndx, kwritindx, iftdest
          loop_lt   kwritindx, 1, khowmany, loop
          endop

gkhop     init      0

          instr     10                        ; one key: look, choose, and send the partials out
icps      =         p4                        ; Pitch: 261.63 is the pitch of the recording
iamp      =         p5                        ; Loudness
ksound    init      1                         ; Sound, 1 to 4: voice | viola | gong | glass
kpos      init      .2                        ; Position in the recording, 0 to 1
kmode     init      0                         ; Next key, 0 to 2: same place | anywhere | a step further
kparts    init      30                        ; How many partials, 1 to 80
kskip     init      0                         ; Skip the strongest, 0 to 20
kstretch  init      1                         ; Keyboard stretch, 0 to 2
kfdev     init      0                         ; Random frequency in cents, 0 to 200
kadev     init      0                         ; Random level in dB, 0 to 24
kddev     init      0                         ; Random duration in percent, 0 to 200
isnd      =         limit:i(round:i(i(ksound)), 1, 4)
imode     =         round:i(i(kmode))
gkhop     init      (imode == 2 ? frac(i(gkhop) + .061) : i(gkhop))
ipos      =         (imode == 0 ? i(kpos) : (imode == 1 ? rnd(1) : frac(i(kpos) + i(gkhop))))
ilen      =         ftlen(isnd) / ftsr(isnd)
imult     =         2^(logbtwo(icps / 261.6256) * i(kstretch))
idur      =         p3
kdone     init      0
fsnd      pvstanal  0, 1, 1, isnd, 0, 0, limit:i(ipos * ilen, 0, ilen - .1), gifftsiz, giovlap, 0
          if kdone == 0 then
kwritten  pvsftw    fsnd, giamps, gifreqs
          if kwritten == 1 then
kall      =         limit:k(int(kparts) + int(kskip), 1, 100)
          TabIndxNMax_k giamps, gifftsiz/2+1, giampcpy, gimaxindc, kall
ksum      =         0
kndx      =         int(kskip)
          while kndx < kall do                ; the sum of the levels, for scaling
kbin      tab       kndx, gimaxindc
ka        tab       kbin, giamps
ksum      +=        ka
kndx      +=        1
          od
kndx      =         int(kskip)
          while kndx < kall do                ; one event for each partial
kbin      tab       kndx, gimaxindc
ka        tab       kbin, giamps
kf        tab       kbin, gifreqs
ka        =         ka * ampdb(rnd31:k(kadev, 0)) / (ksum + .0001)
kf        =         abs(kf) * imult * cent(rnd31:k(kfdev, 0))
kd        =         idur * 2^(rnd31:k(kddev, 0) / 100)
          event     "i", 100 + int(12 * logbtwo(icps / 440) + 69.5) / 1000, 0, kd, ka * iamp, kf, rnd31:k(.5, 0) + .5
kndx      +=        1
          od
kdone     =         1
          endif
          endif
krel      release
          if krel == 1 then
          turnoff2  100 + int(12 * logbtwo(icps / 440) + 69.5) / 1000, 4, 1
          endif
          endin

          instr     100                       ; one partial
apart     poscil    p4, p5, gisine
aenv      madsr     .01, .1, .8, .6
aL, aR    pan2      apart * aenv, p6
          outs      aL, aR
          endin
</CsInstruments>
<CsScore>
i 10 .1 3 261.63 .8
i 10 4  1 261.63 .6
i 10 5  1 329.63 .7
i 10 6  1 392    .8
i 10 7  4 523.25 .8
i 10 12 5 130.81 .8
i 10 12 5 196    .8
i 10 12 5 293.66 .8
e
</CsScore>
</CsoundSynthesizer>
