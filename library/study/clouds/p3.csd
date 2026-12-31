<CsoundSynthesizer>
; One cloud, and after some seconds: most of the tones go away, and one chord remains
; Study Room Ligeti, clouds, Dr.B's Csound Instrument Library
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

gaL    init 0
gaR    init 0
giSine ftgen 0, 0, 8192, 10, 1
; five colors of an orchestra, each one twice: with many harmonics for low tones, and with few for high ones
giC0   ftgen 200, 0, 4096, 10, 1, .62, .45, .36, .3, .22, .2, .15, .13, .1, .09, .07, .06, .05, .04, .04, .03, .03   ; strings
giC1   ftgen 201, 0, 4096, 10, 1, .22, .07, .02                                                                     ; flutes
giC2   ftgen 202, 0, 4096, 10, 1, .04, .55, .05, .36, .06, .2, .04, .1, .03, .06                                    ; clarinets
giC3   ftgen 203, 0, 4096, 10, .7, .9, 1, .85, .66, .48, .34, .22, .15, .1, .06                                     ; horns
giC4   ftgen 204, 0, 4096, 10, 1                                                                                    ; only the string itself: harmonics
giC5   ftgen 210, 0, 4096, 10, 1, .5, .3, .15
giC6   ftgen 211, 0, 4096, 10, 1, .15
giC7   ftgen 212, 0, 4096, 10, 1, .03, .35, .03, .12
giC8   ftgen 213, 0, 4096, 10, 1, .6, .4, .2
giC9   ftgen 214, 0, 4096, 10, 1
opcode Tint, a, akk                               ; reads a wave in a color between 0 and 4: 0 strings, 1 flutes, 2 clarinets, 3 horns, 4 harmonics
 aph, kco, kf xin
 kco   limit kco, 0, 3.999
 kn    = int(kco)
 kb    = (kf > 700 ? 210 : 200)+kn
 a1    tableikt aph, kb, 1, 0, 1
 a2    tableikt aph, kb+1, 1, 0, 1
 ax    interp kco-kn
       xout a1+(a2-a1)*ax
endop

instr 1                              ; one tone of the cloud. p9 color at the beginning, p10 at the end, p11 it needs so long to come, p12 and so long to go, p13 how restless
kt     line p4, p3, p4+p3
kx     = kt/p8
kvi    randi .0035*(1+p13), 4.3+rnd(1.4), 2
kf     = p7*(1+kvi)
aph    phasor kf, rnd(1)
ap2    phasor kf*1.0021, rnd(1)
kco    = p9+(p10-p9)*kx
a1     Tint aph, kco, kf
a2     Tint ap2, kco, kf
kbr    randi 1, .7+rnd(1), 2
kfl    randi 1, 3+p13*9, 2
ke     = min(1, kt/p11)*min(1, max(0, (p8-kt)/p12))
ke     = ke*ke*(3-2*ke)*(1+.3*kbr)*(1-p13*.5*(1+kfl))
anz    rand 1
anz    butterbp anz, kf*2, kf*.5+200
asig   = ((a1+a2)*.5+anz*(kco < 1 ? .1 : .16))*interp(ke)*.085*(300/max(110, p7))^.3
aL     = asig
aR     = asig
gaL    = gaL+aL*sqrt(limit(2*(1-p6), 0, 1))*p5
gaR    = gaR+aR*sqrt(limit(2*p6, 0, 1))*p5
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.9, 7000
       outs tanh((gaL+awL*0.35)*0.8), tanh((gaR+awR*0.35)*0.8)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0 8.875 0 0.409 0.558 138.591 8.875 0.2 0.2 2 1.556 0
i 1 0 9.615 0 0.409 0.221 146.832 9.615 0.2 0.2 2 2.816 0
i 1 0 8.074 0 0.409 0.665 164.814 8.074 0.2 0.2 2 1.26 0
i 1 0 10.023 0 0.409 0.341 174.614 10.023 0.2 0.2 2 1.847 0
i 1 0 8.778 0 0.409 0.524 195.998 8.778 0.2 0.2 2 1.276 0
i 1 0 9.279 0 0.409 0.87 207.652 9.279 0.2 0.2 2 2.52 0
i 1 0 8.538 0 0.409 0.616 233.082 8.538 0.2 0.2 2 1.233 0
i 1 0 8.81 0 0.409 0.122 246.942 8.81 0.2 0.2 2 2.569 0
i 1 0 8.525 0 0.409 0.85 277.183 8.525 0.2 0.2 2 1.904 0
i 1 0 8.357 0 0.409 0.605 293.665 8.357 0.2 0.2 2 1.239 0
i 1 0 9.697 0 0.409 0.498 329.628 9.697 0.2 0.2 2 3.012 0
i 1 0 9.995 0 0.409 0.562 349.228 9.995 0.2 0.2 2 2.826 0
i 1 0 8.172 0 0.409 0.635 391.995 8.172 0.2 0.2 2 2.773 0
i 1 0 9.317 0 0.409 0.133 415.305 9.317 0.2 0.2 2 2.728 0
i 1 0 9.167 0 0.409 0.141 466.164 9.167 0.2 0.2 2 1.371 0
i 1 0 8.056 0 0.409 0.517 493.883 8.056 0.2 0.2 2 2.214 0
i 1 0 10.248 0 0.409 0.695 554.365 10.248 0.2 0.2 2 2.362 0
i 1 0 8.939 0 0.409 0.817 587.33 8.939 0.2 0.2 2 2.309 0
i 1 0 8.439 0 0.409 0.446 659.255 8.439 0.2 0.2 2 2.23 0
i 1 0 16.863 0 0.519 0.229 130.813 16.863 0.2 0.2 2 2.214 0
i 1 0 17.44 0 0.519 0.202 155.563 17.44 0.2 0.2 2 2.852 0
i 1 0 17.44 0 0.519 0.315 184.997 17.44 0.2 0.2 2 2.153 0
i 1 0 16.697 0 0.519 0.705 220 16.697 0.2 0.2 2 2.056 0
i 1 0 17.063 0 0.519 0.458 261.626 17.063 0.2 0.2 2 1.696 0
i 1 0 17.44 0 0.519 0.14 311.127 17.44 0.2 0.2 2 2.445 0
i 1 0 16.254 0 0.519 0.778 369.994 16.254 0.2 0.2 2 2.174 0
i 1 0 16.369 0 0.519 0.246 440 16.369 0.2 0.2 2 1.883 0
i 1 0 17.244 0 0.519 0.529 523.251 17.244 0.2 0.2 2 2.015 0
i 1 0 17.44 0 0.519 0.878 622.254 17.44 0.2 0.2 2 1.598 0
i 90 0 20
e
</CsScore>
</CsoundSynthesizer>
