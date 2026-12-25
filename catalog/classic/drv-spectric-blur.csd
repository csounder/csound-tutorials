<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-spectric-blur.csd: SPECTRic
; Matthew Hines and Colman O'Reilly. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          turnon    1
          instr     1999                ; the end
          event_i   "e", 0, 45
          endin

          instr     1
ktrig     metro     100
          if (ktrig == 1) then
gkamp     chnget    "amp"
gkcps     chnget    "cps"
gkdepthL  chnget    "depthL"
gkdepthR  chnget    "depthR"
gkmix     chnget    "mix"
          endif

kevent    init      1
          if (kevent == 1) then
kevent    =         7
          event     "i", 2, 0, 60000
          endif
          endin

          instr     2
ainL      diskin2   "fox.wav", 1, 0, 1  ; the live input
ainR      =         ainL
iamp      =         1

kdepthL   tonek     gkdepthL, 10
kdepthR   tonek     gkdepthR, 10

ifftsize  =         512
ioverlap  =         ifftsize*.25
iwinsize  =         ifftsize
iwinshape =         0
fftinL    pvsanal   ainL, ifftsize, ioverlap, iwinsize, iwinshape
fftinR    pvsanal   ainR, ifftsize, ioverlap, iwinsize, iwinshape

kbin      oscili    gkamp-.2, gkcps, 1

fftblurL  pvsarp    fftinL, kbin + 0.1, kdepthL, 1
fftblurR  pvsarp    fftinR, kbin + 0.1, kdepthR, 1

aoutL     pvsynth   fftblurL
aoutR     pvsynth   fftblurR

aoutL     balance   aoutL, ainL
aoutR     balance   aoutR, ainR

kmix      tonek     gkmix, 10
aoutL     ntrpol    ainL, aoutL, kmix
aoutR     ntrpol    ainR, aoutR, kmix

aoutL     clip      aoutL, 0, 1
aoutR     clip      aoutR, 0, 1

aoutL     =         aoutL * iamp
aoutR     =         aoutR * iamp

          outs      aoutL, aoutR
          endin
</CsInstruments>
<CsScore>
i 1999 0 45  ; stops after 45 seconds
f 1 0 16384 10 1
</CsScore>
</CsoundSynthesizer>
