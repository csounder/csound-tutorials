<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; vsd-adsyn-violin.csd: Virtual Sound: Resynthesize a Pizzicato
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; adsyn5.orc
          instr     1
iduror    =         1.5
ifrqor    =         440                                    ; original frequency
ismod     =         iduror/p3
ksmod     linseg    1, .05, 1, .001, ismod, p3-.05, ismod  ; generate the ksmod signal
ikamp     =         ampdb(p4-78)*1/0dbfs                   ; 78 dB is the original amplitude, 1 the full scale of the analysis
ikfrq     =         cpspch(p5)/ifrqor
a1        adsyn     ikamp, ikfrq, ksmod, "vlapizz.het"
          outall    a1
          endin
</CsInstruments>
<CsScore>
; adsyn5.sco
; p1 p2 p3 p4 p5
;   act dur amp pitch
i 1 0   .5  80  8
i 1 +   8   70  8.07

i 1 + 2 78 7.09
i 1 + 3 80 7.02
i 1 + 1 74 8.09
</CsScore>
</CsoundSynthesizer>
