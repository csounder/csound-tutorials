<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-jimi.csd: Jimi
; A graduate student at the MIT Media Lab. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; JIMI            WAVESHAPING ELECTRIC GUITAR INSTRUMENT
; CODED BY AN ANONYMOUS MIT GRADUATE STUDENT
; MUSIC AND COGNITION GROUP, MIT MEDIA LAB

          instr     1

knote     =         cpsmidinn(p4)
inote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc, 0, .2, .01
k1        envlpx    .45, .01, 5, .03, 1, -.2, .01
a1        oscil     k1, knote, 2
a2        tablei    a1, 3, 1, .5
          outall    a2*kgate

          endin
</CsInstruments>
<CsScore>
;  jimi            score for waveshaping electric guitar instrument
f 1 0 17 7 0 17 1
f 2 0 1024 9 1 1 0 2 .4 0 .1 0 4 .1 0
f 3 0 1024 -9 1 5000 0 3 0 5 1000 0 7 500 0

s
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 .00305
i 1 0.6 0.66 55 .00244
i 1 1.2 0.66 60 .00275
i 1 1.8 0.66 63 .00259
i 1 2.4 0.66 67 .0029
i 1 3   0.66 72 .00336
i 1 3.6 0.66 70 .00275
i 1 4.2 1.32 67 .00244
i 1 5.4 3    48 .00259
i 1 5.4 3    60 .00259
i 1 5.4 3    63 .00259
i 1 5.4 3    67 .00259
e
</CsScore>
</CsoundSynthesizer>
