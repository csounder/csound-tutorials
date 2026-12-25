<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-thousandoscils.csd: Thousand Oscils
; Unknown author. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisin     ftgen     1, 0, 1024, 10, 1
gitri     ftgen     2, 0, 1024, 7, 0, 1024/4, 1, 1024/2, -1, 1024/4, 0
gisaw     ftgen     3, 0, 1024, 7, 1, 1024, -1

; prealloc 2, 200

          maxalloc  2, 1000
          instr     1
; number of voices
iraw      =         60  ; Raw, 1 to 1000
inum      =         limit:i(int(iraw), 1, 1000)
ktrig     init      1
kcnt      init      1
knoteoff  init      0   ; knoteoff
inote     =         p4
ifrq      =         cpsmidinn(inote)
kramp     metro     88.2
          if ktrig == 1 && kramp==1 then
          event     "i", 2, 0, 1000, ifrq, inum, kcnt
kcnt      =         kcnt + 1
          if kcnt > inum then
ktrig     =         0
          endif
          endif
kRelease  release
          xtratim   .01
          if kRelease==1 then
          turnoff2  2, 0, 0
          turnoff
          endif
          endin

          instr     2
iamp      =         1 / (p5^.7) * .8
ifrq      =         p4
idet      =         ifrq * (p6 - 1)/300
ifrq      =         ifrq + idet
asig      oscil     iamp, ifrq, 3
          outs      asig*.53, asig*.53
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
