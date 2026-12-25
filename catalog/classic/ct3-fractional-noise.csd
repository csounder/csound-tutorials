<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-fractional-noise.csd: Fractional Noise by Midpoints
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    FracNoise_rec, k, ikikkkkk
; helper function for FracNoise
it0, kx0, it1, kx1, kh, kdisp, kt, krand xin

kout      init      3.14
idt       =         it1 - it0
kxnew     =         (kx0 + kx1)/2 + kdisp*krand

          cggoto    (idt > 1/kr), recurse
kout      =         kxnew
          goto end

recurse:
itmid     =         idt/2 + it0

          ckgoto    (kt > itmid), secondhalf
kout      FracNoise_rec it0, kx0, itmid, kxnew, kh, kdisp*kh, kt, krand
          kgoto end

secondhalf:
kout      FracNoise_rec itmid, kxnew, it1, kx1, kh, kdisp*kh, kt, krand

end:
          xout      kout
          endop

          opcode    FracNoise, k, iiikj
; fractional noise at krate
; uses mid-point displacement
; ix0: initial value
; it1: duration
; ix1: final value
; kh: 0 for a straight line, 1 for pink noise
; idisp: maximum size of the displacement
ix0, it1, ix1, kh, idisp xin

kt        line      0, it1, it1
krand02   linrand   2
krand     =         krand02 - 1
kdisp     init      idisp
          cggoto    (idisp!=-1), skipdefault
kdisp     =         kh*(ix1-ix0)
skipdefault:

kout      FracNoise_rec 0, ix0, it1, ix1, kh, kdisp, kt, krand
          xout      kout

          endop

          instr     1
; Define kcps as a frequency value that linearly declines
; from 880 to 220. It declines over the period set by p3.
kcps      FracNoise 880, p3, 220, 0.2, 300

a1        oscil     .61, kcps, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
; Table #1, a sine wave.
f 1 0 16384 10 1

; Play Instrument #1 for two seconds.
i 1 0 2
e
</CsScore>
</CsoundSynthesizer>
