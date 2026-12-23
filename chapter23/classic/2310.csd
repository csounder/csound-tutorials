<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2310.csd: Allpass Filters in Series
; Eric Lyon. From The Csound Book, chapter 23. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gadrysig  init      0  ; INITIALIZE GLOBAL VARIABLE

          instr     2307
idryamt   =         1-p4
iwetamt   =         p4
asndfile  soundin   "speech1.aiff", 0
gadrysig  =         gadrysig+asndfile*iwetamt
          outall    asndfile*idryamt
          endin

          instr     2310
istretch  =         p4/3
irvt1     =         .2*istretch
irvt2     =         .5*istretch
irvt3     =         2.1*istretch
irvt4     =         3.06*istretch
ar1       alpass    gadrysig, irvt1, .04
ar2       alpass    ar1, irvt2, .09653
ar3       alpass    ar2, irvt3, .065
ar4       alpass    ar3, irvt4, .043
arl1      tone      ar1, 5000
arl2      tone      ar2, 3000
arl3      tone      ar3, 1500
arl4      tone      ar4, 500
arev      =         arl1+arl2+arl3+arl4
          outall    arev*3
gadrysig  =         0
          endin
</CsInstruments>
<CsScore>
; ins   strt  dur  wet
i 2307  0     8    .5
; ins   strt  dur  stretch
i 2310  0     10   2
</CsScore>
</CsoundSynthesizer>
