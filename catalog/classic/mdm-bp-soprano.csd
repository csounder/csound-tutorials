<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-bp-soprano.csd: Bohlen-Pierce: Chowning's Soprano
; Richard Boulanger and John Chowning. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0
ga2       init      0

; Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gipierce  ftgen     22, 0, 32, -2, 13, 3, 261.625565, 60, 1/1, 4825/4434, 5794/4893, 8989/6976, 11146/7949, 3691/2419, \
                      16310/9823, 1646/911, 7257/3691, 8680/4057, 19573/8407, 21451/8467, 25504/9251, 3/1

; maxalloc 1, 12

          turnon    20
          instr     1999      ; the end
          event_i   "e", 0, 13
          endin

          instr     1

kvol      =         0.950394  ; controller 7, .1 to 1
kvol      port      kvol, .1

kpan      =         0.496063  ; controller 10, 1 to 0
kpan      port      kpan, .1

inote     cpstuni   p4, gipierce
iveloc    =         10000*p5/127

kgate     madsr     .02, .2, .9, .2

i7        =         inote
i2        =         7000
i2        =         (i2/i7)+.5
i2        =         int(i2)
i3        =         .04
i4        =         .25
i5        =         5*.4
i6        =         5
i8        =         i5/i4
i9        =         exp(1.5*log(7000/32767))
i10       =         .00311*log(i7)
i11       =         sqrt(7000/32767)
i12       =         (1-i3)*i11
i13       =         i4*i7
i14       =         i9*i3
a1        linenr    i12, .1, 1, .08
a2        oscil     i13, i7, 3
a8        =         i7+a2
a4        linenr    i10, .6, 2, .1
a4        oscil     a4, i6, 3
a5        randi     i10, 15
a6        linsegr   .03, .07, .03, .03, 0, 1-.1, 0
a6        =         a4+a5+a6+1.
a1        oscili    a1, (a8+a2)*a6, 3
a7        =         (a2*i8)+i2
a3        linsegr   0, .07, .1, .03, 1., 2-.18, 1, .02, .1, .06, 0
a3        =         a3*(i9*i3)
a3        oscili    a3, a7*a6, 3
asig      =         (a1+a3)*iveloc*kvol*kgate
asig      clip      asig, 1, 28000
aL        =         asig*kpan
aR        =         asig*(1-kpan)
          outs      aL/32768, aR/32768
          vincr     ga1, aL*.64
          vincr     ga2, aR*.64
          endin

          instr     20
          denorm    ga1, ga2
aLin      buthp     ga1, 111
aRin      buthp     ga2, 111
aL, aR    reverbsc  aLin, aRin, 0.850, 12000, sr, 0.5, 1
aL        clip      aL, 1, 30000
aR        clip      aR, 1, 30000
          outs      aL/32768, aR/32768
          clear     ga1, ga2
          endin
</CsInstruments>
<CsScore>
i 1999 0 13  ; stops after 13 seconds
f 3 0 512 9 1 1 0
f 4 0 512 -7 3000 71 3000 168 2300 100 2100 71 2000 102 2000
f 5 0 512 -7 .025 71 .02 102 .025 71 .05 268 .06
f 6 0 512 -7 .25 71 .25 102 .08 .05 339 .05
f 7 0 512 -7 5 71 2.3 102 1.5 237 2.5 102 2.3
f 8 0 512 -7 5 512 6.5

; end of score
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
</CsScore>
</CsoundSynthesizer>
