<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-scanned-hammer-places.csd: Where the Hammer Hits
; Richard Boulanger. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

iamp      =         .13
ipch      =         cpsmidinn(p4)
itablesize =         128

; ?is this position - moving or is it the initial displacement - shape/topology?
; ?is scantable static or evolvoing based on ftables?

imass     ftgen     2, 0, itablesize, -7, 1, itablesize*.4, .93, itablesize*.1, 1, itablesize*.4, .82 ; masses
istiff    ftgen     3, 0, itablesize, -7, 1, itablesize*.3, .01, itablesize*.2, 1, itablesize*.5, .04 ; stiff
idamp     ftgen     4, 0, itablesize, -7, 1, itablesize*.2, .11, itablesize*.3, 1, itablesize*.5, .62 ; damping
ivelo     ftgen     5, 0, itablesize, -7, 1, itablesize*.1, .21, itablesize*.4, 1, itablesize*.5, .04 ; velocity

initial11 ftgen     11, 0, itablesize, -7, 0, itablesize*.1, 1, itablesize*.3, 0, itablesize*.4, 1, itablesize*.2, 0 ; position
initial12 ftgen     12, 0, itablesize, -7, 0, itablesize*.7, 1, itablesize*.2, 0, itablesize*.1, 1
initial13 ftgen     13, 0, itablesize, -7, 0, itablesize*.5, 1, itablesize*.5, 0
initial14 ftgen     14, 0, itablesize, -7, 0, itablesize*.3, 0, itablesize*.2, 1, itablesize*.2, 0, itablesize*.3, 0
initial15 ftgen     15, 0, itablesize, -7, 0, itablesize*.2, 1, itablesize*.7, 0, itablesize*.1, 1
initial16 ftgen     16, 0, itablesize, -7, 0, itablesize*.6, 0, itablesize*.2, 1, itablesize*.1, 0, itablesize*.1, 1
initial17 ftgen     17, 0, itablesize, -7, 1, itablesize*.1, 0, itablesize*.5, 1, itablesize*.4, 0
initial18 ftgen     18, 0, itablesize, -7, 1, itablesize*.7, 0, itablesize*.3, 1

          scanhammer p5, 11, itablesize*.56, 1                  ; copy into scantable
          scanhammer p5, 11, itablesize*.36, 1                  ; ... check out the timbre changes with different positions
          scanhammer p5, 11, itablesize*.16, 1                  ;

asig      scantable iamp, ipch, 11, 2, 3, 4, 5
asig      dcblock2  asig
kenv      adsr      .13, .1, .8, .33
          outall    (asig*kenv)*3.1

          endin
</CsInstruments>
<CsScore>
;         note  position
i 1 0 .9 48 11
i 1 + .  47 12
i 1 + .  48 13
i 1 + .  45 14
i 1 + .  48 15
i 1 + .  47 16
i 1 + .  48 17
i 1 + .  36 18
s

s
i 1 0 3 36 11
i 1 + . 38 12
i 1 + . 36 13
i 1 + . 40 14
i 1 + . 36 15
i 1 + . 41 16
i 1 + . 38 17
i 1 + . 43 18
s

s
i 1 0 12 36 15
i 1 2 10 52 16
i 1 5 8  57 17
i 1 8 6  59 18
</CsScore>
</CsoundSynthesizer>
