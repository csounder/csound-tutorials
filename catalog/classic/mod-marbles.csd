<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-marbles.csd: Marbles of Memory: Arpeggio
; Keyi Ding. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gidurs    ftgen     0, 0, -100, -17, 0, 4, 5, 10, 45, 1/2, 70, 1/4, 90, 1/3 ; table for indexing rate
gilens    ftgen     0, 0, -100, -17, 0, 0.4, 85, 4
gasendL   init      0
gasendR   init      0

          alwayson  "trigger_arpeggio"
          alwayson  "start_sequence"
          alwayson  "reverb"
          instr     1999                                        ; the end
          event_i   "e", 0, 45
          endin

          instr     start_sequence
          event_i   "i", "sequence", 0, 600

          turnoff
          endin

          instr     sequence
kndx      randomh   0, 1, 1
krate     table     kndx, gidurs, 1                             ; indexing table gidurs
knote     randomh   0, 20, 0.1                                  ; randomize note
kamp      rspline   0, 0.1, 1, 2                                ; randomize amplitude
kdur      randomh   0.5, 5, 1                                   ; randomize note duration
kpan      rspline   0.1, 0.9, 0.1, 1
ktrig     metro     0.12/krate                                  ; triggering events
          schedkwhen ktrig, 0, 0, "oscil", 0, kdur, int(knote)*3, kamp, kpan
          schedkwhen ktrig, 0, 0, "bell", 0, kdur, int(knote)*3, kamp
          endin

          instr     trigger_arpeggio
krate     randomh   0.2, 0.02, 0.04
ktrig     metro     krate
          schedkwhennamed ktrig, 0, 0, "arpeggio", 0, 25
          endin

          instr     arpeggio
krate     rspline   0.01, 0.5, 0.3, 0.7
ktrig     metro     krate/5
kharm1    rspline   1, 14, 0.4, 0.8
kharm2    random    -3, 3
kharm     mirror    kharm1+kharm2, 1, 23
ibas      random    0, 24
kamp      rspline   0, 0.05, 0.1, 0.2
          schedkwhen ktrig, 0, 0, "bell", 0, 4, cpsmidinn((int(ibas)*3)+24)*int(kharm), kamp * 0.5
          endin

          instr     bell
iratio    =         int(rnd(20))+2
kenv      linseg    0, 0.1, 0.3, p3-0.1, 0
a1        fmbell    p5 * kenv, p4, 1, 1, 1, 1
          outs      a1*13, a1*13

          endin

          instr     oscil
iratio    =         int(rnd(20))+1

aenv      linseg    0, 0.1, 0.3, p3-0.1, 0
aperc     expseg    5, 0.001, 1, 1, 1
iprob     random    0, 1
          if iprob<=0.1 then
irange    random    -8, 4
icurve    random    -4, 4
abend     transeg   1, p3, 0, semitone(irange)
aperc     =         aperc*abend
          endif
a1        oscil     aenv * p5, cpsmidinn (p4) * iratio * aperc
a1, a2    pan2      a1, p6
          outs      a1*13, a2*13
gasendL   =         gasendL+a1*0.3
gasendR   =         gasendR+a2*0.3

          endin

          instr     reverb
aL, aR    reverbsc  gasendL, gasendR, 0.8, 10000
          outs      aL*13, aR*13
          clear     gasendL, gasendR
          endin
</CsInstruments>
<CsScore>
i 1    0 36
i 1999 0 45  ; stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
