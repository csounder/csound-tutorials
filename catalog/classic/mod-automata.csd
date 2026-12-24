<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-automata.csd: Music from Cellular Automata
; Steven Yi. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    ca_print_rule, 0, i
irule     xin
          endop

          opcode    ca_eval, i, iiii
irule, ival0, ival1, ival2 xin
ival      =         (ival0 << 2) | (ival1 << 1) | ival2

iout      =         (irule >> ival) & 1

          xout      iout
          endop

          opcode    ca_eval, k, kkkk
krule, kval0, kval1, kval2 xin
kval      =         (kval0 << 2) | (kval1 << 1) | kval2

kout      =         (krule >> kval) & 1

          xout      kout
          endop

          opcode    ca_stream, k, i[]i
initial_states[], irule xin

ilen      =         lenarray(initial_states)

; ; create and populate delay-line for cells
kindx     init      0
indx      =         0
          kgoto skipPerf
; ; only run this once at init-time
kstates[] =         initial_states
skipPerf:

          ca_print_rule(irule)

; ; evaluate indx, indx + 1, and indx + 2 for the next value
k0        =         kstates[kindx]
k1        =         kstates[(kindx + 1) % ilen]
k2        =         kstates[(kindx + 2) % ilen]
kval      =         ca_eval(irule, k0, k1, k2)

; ; write new value into current kindx, which becomes the
; ; end of the ring buffer after update kindx
kstates[kindx] =         kval
kindx     =         (kindx + 1) % ilen

          xout      kval
          endop

; UTILITY CODE

; ; Stereo Audio Bus

gal       init      0
gar       init      0
          instr     1999     ; the end
          event_i   "e", 0, 45
          endin

          instr     Mixer

al, ar    reverbsc  gal, gar, 0.7, 4000

          outs      al, ar

gal       =         0
gar       =         0
          endin

          schedule("Mixer", 0, -1)

; SYNTHESIZER

          instr     Syn
asig      =         vco2(0.5, p4)
asig      +=        vco2(0.5, p4 * 2, 10)
asig      =         zdf_ladder(asig, expsegr(4000, 9, 100, 9, 100), 10)
asig      *=        expsegr(0.001, 0.01, 1, 1, 0.001) * p5

ispread   =         0.25 * limit(p4, 100, 2000) / 2000
al, ar    pan2      asig, random(0.5 - ispread, 0.5 + ispread)

          outs      al, ar
gal       +=        al * 0.1
gar       +=        ar * 0.1
          endin

; PERFORMANCE CODE

          opcode    ca_stream_play, 0, ii[]Sii
irule, init_states[], Sinstr, inotenum, iamp xin
instr_num =         nstrnum(Sinstr) + (inotenum / 1000)

kca       =         ca_stream(init_states, irule)
          if(changed(kca) == 1) then
          if(kca == 1) then
          event("i", instr_num, 0, -1, cpsmidinn(inotenum), iamp)
          else
          turnoff2(instr_num, 4, 1)
          endif
          endif

          endop

          opcode    rand_iarray, i[], i
ilen      xin
iout[]    init      ilen
indx      =         0
          while (indx < ilen) do
iout[indx] =         (random(0, 1) < 0.5) ? 1 : 0
indx      +=        1
          od
          xout      iout
          endop

          instr     Run
ktrig     =         metro(0.25)

iendtime  =         60 * 10  ; 10 minutes

          if(timeinsts() < iendtime) then

          if(ktrig == 1) then
          ca_stream_play(30, rand_iarray(43), "Syn", 60, ampdbfs(-12))
          ca_stream_play(30, rand_iarray(31), "Syn", 72, ampdbfs(-12))
          ca_stream_play(135, rand_iarray(29), "Syn", 36, ampdbfs(-12))
          ca_stream_play(135, rand_iarray(27), "Syn", 48, ampdbfs(-12))
          endif

ktrig     =         metro(4)

          if(ktrig == 1) then
          ca_stream_play(30, rand_iarray(43), "Syn", 80, ampdbfs(-18))
          ca_stream_play(30, rand_iarray(29), "Syn", 82, ampdbfs(-18))
          ca_stream_play(30, rand_iarray(31), "Syn", 84, ampdbfs(-18))
          endif

          else
          event("e", 0, 10)
          turnoff2(nstrnum("Syn"), 0, 1)
          turnoff
          endif

          endin

          seed      (0)
          schedule("Run", 0, -1)
</CsInstruments>
<CsScore>
i 1999 0 45  ; stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
