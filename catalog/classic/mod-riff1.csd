<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-riff1.csd: Riff No. 1
; John ffitch. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

gilen     init      2
giseq     init      8              ; Length of riff sequnce
gir[]     genarray  0, giseq
gibeat    =         0.3            ; time for a whole note
; ; first array is length in whole notes of the notes in the initial sequence
gil[]     fillarray 0, 1, 1.5, 0.5, 0.5, 0.5, 0.5, 1.5, 1
; ; and this is the instrument to render each of these note
giinst[]  fillarray 0, 11, 12, 13, 14, 15, 16, 17, 18
; ; might use giinst[] genarray 10, 10+giseq

; to start the process
gic       =         0
          schedule  1, 1, 0
          instr     1999           ; the end
          event_i   "e", 0, 45
          endin

          instr     1
it        =         0
ic        init      1
top:
          if ic>giseq goto ending  ; if bar finished we are done
          schedule  giinst[gir[ic]], it, gibeat*gil[gir[ic]]
it        +=        gil[gir[ic]]*gibeat ; time of next event
ic        +=        1
          goto top
ending:

gic       +=        1              ; Count bars
; ;;Mutator
          if (gilen!=0 && gic%gilen=0) then
; ; chose two events and swap them
; every gilen_th bar we mutate
ir1       =         rnd(giseq-0.6)
ir1       =         round(ir1)+1
ir2       =         rnd(giseq-0.59)
ir2       =         round(ir2)+1
          if (ir1 != ir2) then     ; if different...
; ;         print gic
; ;         print ir1
; ;         print ir2
itmp      =         gir[ir1]       ; swap them
gir[ir1]  =         gir[ir2]
gir[ir2]  =         itmp
          else
          endif
          endif
          if (gic<=40) then        ; If not long enough
          schedule  1, it, 0       ; Schedule the next cycle
          else
          exitnow                  ; Or end it all now
          endif
          endin

          instr     11, 12, 13, 14, 15, 16, 17, 18
; ; print p1
; ; print p2
; ; print p3
kl        linseg    0, 0.01, p3-0.11, 0.1, 0
a1        oscil     0.95, cpspch(7+p1/100)
          outall    (a1*kl)*2.6
          endin
</CsInstruments>
<CsScore>
i 1999 0 45  ; stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
