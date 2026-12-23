<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2704.csd: A Simple Compressor
; Erez Webman. From The Csound Book, CD-ROM chapter 27. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

          instr     1
ithresh   =         p4                ; THRESHOLD, IN DB (-96 TO 0)
iratio    =         1/p5              ; RATIO, 1 OR MORE
iattack   =         p6                ; ATTACK TIME, IN SECONDS
irelease  =         p7                ; RELEASE TIME, IN SECONDS
ireamp    =         ampdb(p8)         ; COMPENSATION, IN DB
ain       diskin2   "guitar.wav", 1
; 3. ENVELOPE FOLLOWER
ita       =         1/(iattack*sr)
itr       =         1/(irelease*sr)
kenv      init      0
kin       downsamp  ain
kin       =         abs(kin)
kenv      =         (kin > kenv ? kenv*(1-ita)+kin*ita : kenv*(1-itr))
; 4. GAIN REDUCTION UNIT
kenvd     =         dbamp(kenv+.000001)
kreduce   =         (kenvd >= ithresh ? (kenvd-ithresh)*(iratio-1) : 0)
areduce   interp    kreduce
aout      =         ain*ampdb(areduce)*ireamp
          outall    aout
          endin
</CsInstruments>
<CsScore>
; NO COMPRESSION
; ins  strt  dur  thresh  ratio  attack  release  comp
i 1    0     5    0       1      .001    .1       0

; THE SETTINGS OF THE CHAPTER
; ins  strt  dur  thresh  ratio  attack  release  comp
i 1    5.2   5    -20     4      .001    .1       0

; MORE, WITH COMPENSATION
; ins  strt  dur  thresh  ratio  attack  release  comp
i 1    10.4  5    -30     6      .001    .1       12
</CsScore>
</CsoundSynthesizer>
