<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-stepflanger.csd: Sample-and-Hold Flanger
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1        ; Mono flanger With 'Sample1 & Hold' LFO

ilevl     =         p4*.2    ; Output level
idelay    =         p5/1000  ; Delay in ms
idepth    =         p6/2000  ; LFO depth in ms
irate     =         p7       ; LFO rate in Hz
ifeed     =         p8       ; Feedback (+/-)
idry      =         p9       ; Dry signal level
imax      =         idelay + idepth + .1

ain       soundin   "dl_break5.aif"

iseed     =         rnd(1)
alfo      randh     idepth, irate, iseed
alfo      =         alfo + idepth
aflange   flanger   ain, alfo + idelay, ifeed, imax
          outall    (ain*idry + aflange)*ilevl

          endin
</CsInstruments>
<CsScore>
; Delay in ms

;   Strt Leng Levl Delay Depth Rate Fdbk Dry
i 1 0.00 11   0.46 0.25  3.75  11.0 0.95 3.80
e
</CsScore>
</CsoundSynthesizer>
