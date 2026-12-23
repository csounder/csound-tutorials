<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1909.csd: Special Filters
; Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 19. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

; ASSORTMENT OF ANALOG-LIKE FILTERS

          instr     1                 ; NOISY WAVE TO TEST THE FILTERS
kamp      linen     1, .02, p3, .01
gkfreq    linseg    100, p3/2, 2000, p3/2, 100
anoise    rand      1
gasig     =         anoise*kamp
          endin

          instr     2                 ; RESONANT LOW-PASS FILTER
; 24 DB LPB -> RESON AT FCO
; WORKS GREAT WITH WHITE NOISE
kres      line      0, p3, 1
kres      =         gkfreq*(1-kres)
alpf      tone      gasig, gkfreq
alpf      tone      alpf, gkfreq
alpf      tone      alpf, gkfreq
alpf      tone      alpf, gkfreq
ares      reson     alpf, gkfreq, kres, 2
          outall    ares*.12
          endin

          instr     3                 ; COMB FILTER WITH A RESON IN THE FEEDBACK LOOP
iminfreq  =         20                ; LOWEST EXPECTED COMB FREQUENCY
kres      line      0, p3, .85        ; CAREFUL!
adel      delayr    1/iminfreq
acomb0    deltapi   1/(2*gkfreq)
arez      reson     acomb0, gkfreq, (1-kres)*gkfreq, 1
afeed     =         (gasig-arez)
          delayw    afeed
aout      balance   arez, gasig
          outall    aout*.2
          endin

          instr     4                 ; LOW-PASS COMB FILTER
iminfreq  =         20                ; LOWEST EXPECTED COMB FREQUENCY
kres      line      0, p3, .85
adel      delayr    1/iminfreq
acomb0    deltapi   1/(2*gkfreq)
alpf      tone      acomb0, gkfreq
afeed     =         gasig - alpf*kres
          delayw    afeed
          outall    afeed*.2
          endin
</CsInstruments>
<CsScore>
f1   0  8193  10 1

; ins  strt  dur
i 1    0     8

; FOUR LOW-PASS FILTERS AND A RESON
; ins  strt  dur
i 2    0     8
; ins  strt  dur
i 1    8.5   8

; COMB WITH RESON
; ins  strt  dur
i 3    8.5   8
; ins  strt  dur
i 1    17    8

; LOW-PASS COMB
; ins  strt  dur
i 4    17    8
</CsScore>
</CsoundSynthesizer>
