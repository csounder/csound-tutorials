<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3201.csd: Two Cymbals, One Reverberated
; Robert L. Cooper. From The Csound Book, CD-ROM chapter 32. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
; TIME VARYING REVERB TIME
k1        linseg    1, p3*.5, 4.7, p3*.5, 2.6
; AUTOMATED PANNING
k2        linseg    0, p3*.5, 1, p3*.5, 0
k3        expseg    1, p3*.3, .5, p3*.3, .1, p3*.3, .7, p3*.1, .5
a1, a2    soundin   "cym.flac", p4
a3        reverb    a2, k1
; GIVE THE REVERBERATED CYMBAL THE LEVEL OF THE DRY ONE
a4        balance   a3, a1
; WAIT UNTIL THE REVERB HAS BUILT UP
kin       linseg    0, .08, 0, .1, 1, 1, 1
a4        =         a4*kin
          outch     1, p5*((a4*k2)+(a1*k3))
          outch     2, p5*((a4*(1-k2))+(a1*(1-k3)))
          endin
</CsInstruments>
<CsScore>
; ins  strt  dur   skip  amp
i 1    0     2.64  0     .5
i 1    1     2.64  0     .5
i 1    1.5   2.64  0     .5
</CsScore>
</CsoundSynthesizer>
