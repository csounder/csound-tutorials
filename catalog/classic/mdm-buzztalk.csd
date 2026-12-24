<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-buzztalk.csd: Buzztalk
; Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; BUZZTALK - TEST OF TERM ANALGOUE MODEL OF SPEECH
; USES SLAWSON'S FORMANTS

          instr     1

knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc, 0, 2, .01

a1        buzz      .543, knote, 20, 1  ; p4=amp,p5=cps,p6=knh
a2        reson     a1, 800, 150, 1, 0
a3        reson     a1, 1300, 150, 1, 0
a4        reson     a1, 2500, 200, 1, 0
a5        reson     a1, 2500, 300, 1, 0

a6        balance   (a2+a3+a4+a5), a1
          outs      a6*kgate, a6*kgate
ga1       =         a6*kgate
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1  ; GEN10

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
