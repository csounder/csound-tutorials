<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-fracaddress.csd: Synthesis by Fractional Addressing
; Damián Keller. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; orchestra
; FracAddress.orc
; Damian Keller. May 1997.
; Synthesis by fractional addressing.
; Reference: Hartmann, W.R. (1987) ÒDigital waveform generation by fractional
; addressingÓ. J. of Acoust. Soc. of America, 82(6), 1883-1891.

          instr     1

ipitch    =         cpspch(p5)        ; PITCH.
iamp      =         p4                ; AMPLITUDE.
idur      =         p3                ; DURATION.

; ADD IS AN OFFSET ON THE POINTER TO THE ADDRESSES IN ft1.
; SMALL AMOUNT OF NOISE WILL INTRODUCE CORRELATED NOISE.
; MOVING OFFSETS WILL GENERATE MOVING SPECTRA.

aline     line      .5, idur, .001    ; aline: FROM 0 TO .5 CONTROLS AMPLITUDE,
aindex    oscili    aline, ipitch, 1  ; aindex CONTROLS FREQUENCY.
add       line      .5, idur, .001
; ADD RAND  .01
asig      tablei    (add + aindex), 1, 1
          outall    asig * iamp
          endin
</CsInstruments>
<CsScore>
; score
; FracAddress.sco

f 1 0 512 10 1  ; SINE TABLE

;   time dur amp  pitch
i 1 0    5   .854 5.00
i 1 5    5   .684 6.05
i 1 10   10  .427 8.00
</CsScore>
</CsoundSynthesizer>
