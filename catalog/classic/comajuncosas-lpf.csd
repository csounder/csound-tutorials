<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; comajuncosas-lpf.csd: String with a Low-Pass Loop
; Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

          zakinit   2, 2

          instr     1
idur      =         1       /150
          timout    0, idur, noise
          turnoff
noise:
kamp      linen     1, idur/5, idur, idur/5
anoise    rand      kamp
; anoise   oscili    kamp,150,1; see how a PNF corrupts
; AN INNOCENT SINE WAVE ;-)

          zaw       anoise, 0
          endin

          instr     2      ; LOWPASS LOOP FILTER
; CODED BY JOSEP M COMAJUNCOSAS /FEB´98
iatt1     =         .998   ; attenuation
ifco1     =         -.058  ; freq dependent decay

aback     init      0

anoise    zar       0
ainput1   =         anoise + aback
aout1     delay     ainput1, 1/150
alpf      filter2   aout1*iatt1, 1, 1, 1+ifco1, ifco1

ainput2   =         alpf
aback     delay     ainput2, 1/150

          outall    aout1*.854
          zacl      0, 2
          endin
</CsInstruments>
<CsScore>
f 1 0 8193 10 1

i 1 0 1
i 2 0 5.5
s
i 1 0 1
i 2 0 5.5
s
i 1 0 1
i 2 0 5.5
s
i 1 0 1
i 2 0 5.5
s
i 1 0 1
i 2 0 5.5
s
i 1 0 1
i 2 0 5.5
s
e
</CsScore>
</CsoundSynthesizer>
