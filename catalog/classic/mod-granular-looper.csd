<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-granular-looper.csd: A Looper Made of Grains
; Tobias Bercu. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkgate    init      1
gamix     init      0
gkmix     init      0
gkon      init      0
gkphsr    init      0
gksec     init      0
gktablen  init      0
giaudio   ftgen     10, 0, 2^18, -7, 0, 2^18, 0  ; AUDIO DATA STORAGE
giaudio2  ftgen     11, 0, 2^18, -7, 0, 2^18, 0  ; AUDIO DATA STORAGE
giaudio3  ftgen     12, 0, 2^18, -7, 0, 2^18, 0  ; AUDIO DATA STORAGE
giaudio4  ftgen     13, 0, 2^18, -7, 0, 2^18, 0  ; AUDIO DATA STORAGE
giaudio5  ftgen     14, 0, 2^18, -7, 0, 2^18, 0  ; AUDIO DATA STORAGE
giaudio6  ftgen     15, 0, 2^18, -7, 0, 2^18, 0  ; AUDIO DATA STORAGE
giaudio7  ftgen     16, 0, 2^18, -7, 0, 2^18, 0  ; AUDIO DATA STORAGE
giaudio8  ftgen     17, 0, 2^18, -7, 0, 2^18, 0  ; AUDIO DATA STORAGE
giaudio9  ftgen     18, 0, 2^18, -7, 0, 2^18, 0  ; AUDIO DATA STORAGE
giaudio10 ftgen     19, 0, 2^18, -7, 0, 2^18, 0  ; AUDIO DATA STORAGE

ga2       init      0
gibunk    ftgen     0, 0, 2^18, -7, 0, 2^18, 0   ; blank table used to zero tables
gkpoly    init      2
gkndx     init      0
          prealloc  20, 20
; gkonce init 0
          instr     1                            ; audio input / gui

ga1       diskin2   "fox.wav", 1, 0, 1           ; the live input
gkmode    init      1                            ; Mode, 0 to 1: syncgrain | soundwarp
gkon      init      0                            ; B on
gkthreshold init      0.0171698                  ; Threshold, 0 to 0.5
; printk 0.1, gkon
gkLoopEnd init      0.00000000                   ; Loop end, 0 to 1
gkphsr    init      0                            ; Pointer path, 0 to 2: forward | for-back | backward
gknotelen init      3.65854                      ; Note length, 0.1 to 10
gimodulo  =         10
itablen   tableng   giaudio                      ; samples
gktablen  =         itablen*(gkLoopEnd)
gksec     =         gktablen/sr                  ; length in seconds

; printk 0.1, gkon
ktrig2    trigger   gkon, 0.5, 1
; schedkwhen ktrig2,0,1,-18,0,0.1
; schedkwhen ktrig2,0,1,-19,0,0.1
          schedkwhen ktrig2, 0, 0, -20, 0, 0.1
          endin

          instr     3                            ; trigger ; triggers sampling/granular playback

kRms      rms       ga1
kThresh   =         gkthreshold
iWait     =         10000                        ; prevent repeats wait time (in samples)
kTimer    init      iWait+1                      ; initial timer value
iSampTim  =         0.1                          ; time across which change in RMS will be measured
kRmsPrev  delayk    kRms, iSampTim               ; delayed RMS (previous)
kChange   =         kRms - kRmsPrev              ; change
          if(kTimer>iWait) then                  ; if we are beyond the wait time...
gkTrig    =         kChange > kThresh ? 1 : 0    ; trigger if threshold exceeded
kTimer    =         gkTrig == 1 ? 0 : kTimer     ; reset timer when a trigger generated
          else                                   ; otherwise (we are within the wait time buffer)
kTimer    +=        ksmps                        ; increment timer
gkTrig    =         0                            ; Cancel trigger
          endif
          if gkTrig=1 then
gkpoly    +=        1
          endif
gkpoly    =         gkpoly%gimodulo
          if gkon = 1 then
          if gkmode=0 then
; schedkwhen gkTrig, 0, 1, -19,0,0;syncgrain
; schedkwhen gkTrig, 0, 1, 20,0,0;syncgrain
          schedkwhen gkTrig, 0, 0, 19, 0, -1, gkpoly ; syncgrain
          schedkwhen gkTrig, 0, 0, 20, 0, 0.01, gkpoly ; syncgrain
          elseif gkmode=1 then
; schedkwhen gkTrig, 0, 1, -18,0,0;sndwrp
          schedkwhen gkTrig, 0, 0, 17, 0, -1, gkpoly ; pointer writer (this will turn itself off)
          schedkwhen gkTrig, 0, 0, 18, 0.01, gknotelen, gkpoly
          endif
          endif
          endin

          instr     17                           ; write audio to table

          tablecopy ((p4+1)%gimodulo)+10, gibunk ; clear next table to be filled
ivoc      =         p4+10                        ; will choose next ftable to recieve audio
itablen   tableng   giaudio
isec      =         itablen/sr                   ; length in seconds
aphas     phasor    1/isec

aphas     =         aphas*itablen                ; rescale write pointer for table in samples
aenv      linsegr   0, .1, 0.3, 0.1, 1, .005, 0
          tablew    ga1*aenv, aphas, ivoc

kphas     downsamp  aphas
ktrig     trigger   kphas, i(gkLoopEnd)*itablen, 0
          if ktrig = 1 then
          turnoff
          endif
          endin

          instr     18                           ; sndwarp playback
ivoc      =         p4+10
itablen   tableng   giaudio
isec      =         ((itablen*i(gkLoopEnd)))/sr
aphas     phasor    1/isec
aphas     =         aphas*(isec)/2
kresample =         2                            ; *ioct2 ;pitch
ibeg      =         0
iwsize    =         12000
irandw    =         4000
ioverlap  =         32
itimemode =         1

aenv      linsegr   0, .1, 0.3, 0.1, 1, i(gknotelen), 0

aL        sndwarp   .3*aenv, aphas, kresample, ivoc, ibeg, iwsize, irandw, ioverlap, 2, itimemode
ga2       +=        aL
ga1       =         ga2
          endin

          instr     19                           ; syncgrain
          tablecopy ((p4+1)%gimodulo)+10, gibunk ; clear next table to be filled
ivoc      =         p4+10                        ; will choose ftable 10,11,or 12
itablen   tableng   giaudio
isec      =         itablen/sr                   ; length in seconds
aphas     phasor    1/isec

aphas     =         aphas*itablen                ; rescale write pointer for table in samples
aenv      linsegr   0, .03, 1, .005, 0
          tablew    ga1*aenv, aphas, ivoc

kphas     downsamp  aphas
ktrig     trigger   kphas, i(gkLoopEnd)*itablen, 0
          if ktrig = 1 then
          turnoff
          endif
          endin

          instr     20
ivoc      =         p4+10

iolaps    =         16
kgrsize   =         1
kdens     =         (iolaps/kgrsize)
kstr      =         0.01
kpitch    =         2                            ; pitchscale

aenv      linsegr   0, 0.1, 1, i(gknotelen), 0

asig      syncgrain 1, kdens, kpitch, kgrsize, kstr, ivoc, 2, iolaps
ga2       +=        asig*aenv
ga1       =         ga2
          endin

          instr     99                           ; out
kgate     =         1-gkTrig
agate     upsamp    kgate
agate     tone      agate, 1000
kg        downsamp  agate
; printk 0.1,kg
          outs      ga1*.85, ga1*.85             ; *agate, ga1*agate
ga1       =         0
ga2       =         0
          endin

          instr     100                          ; init
; outvalue "b_on", 0
; outvalue "speed", 1
          endin
</CsInstruments>
<CsScore>
f 2 0 8192 20 2 1
f 3 0 1024 16 0 512 0 1 512 0 0
i 1   0 36
i 3   0 36
i 99  0 36
i 100 0 0.1
</CsScore>
</CsoundSynthesizer>
