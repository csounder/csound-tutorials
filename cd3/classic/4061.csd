<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 4061.csd: XTRATIM and RELEASE
; Gabriel Maldonado. From The Csound Book, CD-ROM chapter 3. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     4061              ; COMPLEX MIDI ENVELOPE
inum      init      p4                ; THE KEY FROM THE SCORE, OR...
ivel      init      p5
          midinoteonkey inum, ivel    ; ...FROM A MIDI KEYBOARD
ifreq     =         cpsmidinn(inum)
iamp      =         ivel/128*.4
          xtratim   1                 ; EXTRA TIME, THAT IS, THE DURATION OF THE RELEASE
krel      release                     ; 1 IN THE RELEASE, 0 BEFORE IT
          if        krel > .5 kgoto rel
; ATTACK-SUSTAIN SECTION
kmp1      linseg    0, .03, 1, .05, 1, .07, 0, .08, .5, 4, 1, 50, 1
kmp       =         kmp1*iamp
          kgoto     done
; RELEASE SECTION
rel:
kmp2      linseg    1, .3, .2, .7, 0
kmp       =         kmp1*kmp2*iamp    ; IT BEGINS AT THE LAST VALUE OF THE FIRST ENVELOPE
done:
a1        oscili    kmp, ifreq, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  512   10 1 1 1 ; three equal partials

; THE RELEASE BEGINS AFTER .2, 1 AND 4 SECONDS
; ins   strt  dur  key  vel
i 4061  0     .2   48   100
i 4061  1.5   1    55   100
i 4061  4     4    60   100
</CsScore>
</CsoundSynthesizer>
