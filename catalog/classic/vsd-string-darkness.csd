<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; vsd-string-darkness.csd: Virtual Sound: The Simplest String
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; phmod1.orc

          instr     1
          setksmps  1

ifrq      =         cpspch(p5)
iamp      =         ampdbfs(p4)
afilt     init      0               ; initializes the afilt variable
ifeed     =         p6
iexcdur   =         p8

aexc      linseg    1, iexcdur, 0, p3-iexcdur, 0
; signal decays from 1 to 0 in iexcdur seconds
; then remains zero for the remainder time

asum      =         aexc+afilt*ifeed
; sum of aexc and afilt (filter output),
; feedback control is applied

; feedback delay line
adel      delay     asum, 1/ifrq    ; delay time is the inverse of the required
; fundamental freq: the higher is the
; frequency, and the shorter is the time it
; takes for the wave to travel across the
; string (delay time = period of
; fundamental frequency)

afilt     tone      adel, p7        ; afilt is the delayed signal, passed
; through a low-pass (the low-pass
; simulates energy dissipation)
aout      atone     afilt*iamp, 30  ; high-pass to attenuate DC offset
          outall    aout
          endin
</CsInstruments>
<CsScore>
; phmod1.sco
; ins act dur dB pitch feed cutoff fr. iexcdur
i 1 0 3 -1.1 7 .995 500  .01
i 1 + 3 -1.1 7 .995 1000 .
i 1 + 3 -1.1 7 .995 2000 .
i 1 + 3 -1.1 7 .995 4000 .
i 1 + 3 -1.1 7 .995 8000 .
</CsScore>
</CsoundSynthesizer>
