<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3004.csd: Clicky Filter Sweep
; Kim Cascone. From The Csound Book, CD-ROM chapter 30. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvbsig  init      0                 ; TO THE REVERB
gasig     init      0                 ; TO THE DELAY

          instr     6                 ; CLICKY FILTER SWEEP
aclk      =         p3*4.3            ; THIS IS THE FRQ FOR THE FILTER AND ADSR
apls      oscil     7000/4096,aclk,2 ; THIS GENERATES A SMALL SPIKE SHAPED LIKE A EXP ENV F2
abp       butterbp  apls,2500,200     ; THIS FILTERS THE SPIKE SO ITS MORE CLICKY SOUNDING
abp       =         abp*3             ; THIS BOOSTS THE LEVEL OF THE FILTER OUT
anoise    oscil     abp,aclk,8        ; THIS GIVES THE FILTERED SIGNAL THE SAME ENV AS THE WAVEFORM
kswp      line      1800,p3,180       ; THIS CONTROLS THE RESON FILTER::STRT FRQ=1800, END FRQ=180
afilt     reson     anoise,kswp,20    ; RESON CREATES A FILTER SWEEP
afilt2    oscil     afilt,1/p3,10     ; THIS ENVELOPES THE FILTER OUTPUT
kpan      line      0,p3*.8,1         ; THIS IS USED FOR THE PANNING OF THE OUTPUT
afilt2    =         afilt2*.05        ; THIS SCALES THE OUTPUT OF THE FILTER
          outch     1, afilt2*kpan, 2, afilt2*(1-kpan)
garvbsig  =         garvbsig+(afilt2*.02)
gasig     =         gasig+(afilt2*.6)
          endin

          instr     98                ; GLOBAL DELAY
a1        delay     gasig,p4          ; DELAY=1.25
a2        delay     gasig,p4*2        ; DELAY=2.50
          outch     1, a1, 2, a2
gasig     =         0
          endin

          instr     99                ; GLOBAL REVERB
a1        reverb2   garvbsig, p4, p5
          outch     1, a1, 2, a1
garvbsig  =         0
          endin
</CsInstruments>
<CsScore>
f2   0  512   5 4096 512 1                ; EXPONENTIAL DECAY
f8   0  512   5 256 512 1                 ; EXPONENTIAL DECAY
f10  0  512   7 0 50 1 50 .5 300 .5 112 0 ; ADSR

; ins  strt  dur
i 6    0     3.5
i 6    8     5
; ins  strt  dur  time
i 98   0     15   .66
; ins  strt  dur  time  hfdiff
i 99   0     17   6     .2
</CsScore>
</CsoundSynthesizer>
