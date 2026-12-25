<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-noise-glissando.csd: Glissando of a Noise Band
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; INSTRUMENT 2 --- a noise band glissando

          instr     1
icps      =         cpsmidinn(p4)
kfreq     =         icps
ip4       =         3149.82                 ; controller 7, 1 to 4000

kramp     linseg    0, 2, ip4, 2, 0         ; this controls the amp of randi
kenv1     linen     ip4, 0, 4, 10           ; this controls the frq of randi
anoise    randi     kramp, kenv1
aosc      oscil     anoise, kfreq, 11       ; anoise is fed to the A input of aosc
kpan      oscil     1, .09, 1
aosc2     reson     aosc, kpan+100, 100, 2  ; kpan+100 is offset for filter sweep input
kmgate    linsegr   0, .01, 1, 1, 0
          outs      (aosc2*kpan*kmgate)/40454, (aosc2*(1-kpan)*kmgate)/40454
          endin
</CsInstruments>
<CsScore>
f 1 0 512 9 1 1 0  ; sine lo-res
f 2 0 512 5 4096 512 1  ; exp env
f 3 0 512 9 10 1 0 16 1.5 0 22 2 0 23 1.5 0  ; inharm wave
f 4 0 512 9 1 1 0  ; sine
f 8 0 512 5 256 512 1  ; exp env
f 9 0 512 5 1 512 1  ; constant value of 1
f 10 0 512 7 0 50 1 50 .5 300 .5 112 0  ; ADSR
f 11 0 2048 10 1  ; SINE WAVE hi-res
f 13 0 1024 7 0 256 1 256 0 256 -1 256 0  ; triangle
f 14 0 512 7 1 17 1 0 0 495  ; pulse for S&H clk osc
f 15 0 512 7 0 512 1 0  ; ramp up;;;left=>right
f 16 0 512 7 1 512 0 0  ; ramp down;;;right=>left
f 17 0 1024 7 .5 256 1 256 .5 256 0 256 .5  ; triangle with offset
f 18 0 512 5 1 512 256  ; reverse exp env
f 20 0 1024 10 1 0 0 0 .7 .7 .7 .7 .7 .7  ; approaching square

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
