<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-just-tuning-key.csd: Tune the Keyboard and Choose the Key
; Joachim Heintz. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; CHANGING THE FIXTONE AND ITS FREQUENCY

giScale   ftgen     1, 0, -12, -2, 0, -34, -7, 10, -14, 3, -21, -3, -27, -10, 7, -17

          instr     1
ikey      =         p4
ivel      =         (p5/127*0dbfs)
kreftone  init      0                        ; reftone
ishift    =         12 - (i(kreftone) % 12)  ; amount of shift the key values for
indx      =         (ikey+ishift) % 12       ; correct reading
icent     tab_i     indx, 1
ifreqeq   =         cpsmidinn(ikey)
ifreq     =         ifreqeq * cent(icent)

anote     oscils    ivel, ifreq, 0
kenv      linsegr   0, .1, 1, p3-0.1, 1, .1, 0
          outall    (anote * kenv)*.34
          endin
</CsInstruments>
<CsScore>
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
