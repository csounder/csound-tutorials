<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-peduto-scan.csd: Scanned Keys in a Hall
; Alfonso Peduto. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gasendL   init      0
gasendR   init      0

          alwayson  "reverber"

; Initial Condition
gi1       ftgen     1, 0, 128, 7, 0, 64, 1, 64, 0
; Mass
gi2       ftgen     2, 0, 128, -7, 1, 128, 1
; Spring matrix
gi3       ftgen     3, 0, 16384, -23, "Spring2Matrix128"
; Center force
gi4       ftgen     4, 0, 128, -7, 0, 128, 2
; Damping
gi5       ftgen     5, 0, 128, -7, 1, 128, 1
; Initial Velocity
gi6       ftgen     6, 0, 128, -7, 0, 128, 0
; Trejectories
gi7       ftgen     7, 0, 128, -5, .001, 128, 128
          instr     1999  ; the end
          event_i   "e", 0, 11
          endin

          instr     1
; SCAN
a0        =         0
; scanu init, irate, ifnvel, ifnmass, ifnstif, ifncentr, ifndamp, kmass, kstif, kcentr, kdamp, ileft, iright, kpos, kstrngth, ain, idisp, id

          scanu     1, .1, 6, 2, 3, 4, 5, 2, .01, .01, -.1, .2, .6, 0, 0, a0, 1, 2

; ar scans kamp,      kfreq,      ifntraj, id
icps      =         cpsmidinn(p4)
ivel      =         p5
ivel      =         60 + ivel/3
a1        scans     ampdb(ivel), icps, 7, 2

; FILTER
afilt     butterlp  a1, 2000

; Panning
kpan      rspline   0, 1, 0.01, 2
a1, a2    pan2      afilt, kpan
          outs      a1/109227, a2/109227

gasendL   =         gasendL+a1
gasendR   =         gasendR+a2
          endin

          instr     reverber
aL, aR    reverbsc  gasendL, gasendR, 0.80, 10000
          outs      aL/109227, aR/109227
          clear     gasendL, gasendR
          endin
</CsInstruments>
<CsScore>
i 1999 0 11  ; stops after 11 seconds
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
