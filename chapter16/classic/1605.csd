<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1605.csd: A Cubic Oscillator
; John ffitch. From The Csound Book, chapter 16. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gistep    init      10                 ; SAMPLES IN ONE STEP. THE CD-ROM USED ksmps = 10

          instr     1605               ; CUBIC OSCILLATOR USING THE DUFFING EQUATION
          setksmps  1
ke        init      p6                 ; AX = Y
ka        init      p7                 ; AY = EX^3-AX
kh        init      p5
kampenv   linseg    0, .01, p4, p3-.02, p4, .01, 0
; THE VALUES OF THE LAST STEP
axold     delayr    gistep/sr
ayold     delayr    gistep/sr
; THE FIRST STEP STARTS FROM X = 1 AND Y = 0
          if timeinstk() > gistep kgoto next
axold     =         1
ayold     =         0
next:
ax        =         ayold
ay        =         ayold+kh*(ke*axold*axold*axold-ka*axold)
          delayw    ax
          delayw    ay
          outch     1, kampenv*ax, 2, kampenv*ay
          endin
</CsInstruments>
<CsScore>
t 0 400
; ins   strt  dur  amp  h    e   a
i 1605  0     10   .9   .01  .1  100
i 1605  +     10   .9   .01  .3  100
i 1605  +     10   .9   .01  .6  100
</CsScore>
</CsoundSynthesizer>
