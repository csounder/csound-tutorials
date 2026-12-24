<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-sungmin-seq.csd: Kick and Sequence at 113
; Sungmin Park. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

gkTempo   init      (113 / 60) * 4

giSin     ftgen     1, 0, 1024, 10, 1
giSample  ftgen     2, 0, 0, 1, "kick1.aif", 0, 4, 1

          schedule  "clock", 0, -1
          schedule  "reverb", 0, -1
          instr     1999  ; the end
          event_i   "e", 0, 45
          endin

          instr     clock
ktrig     metro     gkTempo
kcount    init      0
          if ktrig == 1 then
          schedulek "schedule", .0, .1, kcount
kcount    +=        1
          endif
          endin

          instr     schedule
icount    =         p4
          if icount % 1 == 0 then
          schedule  "_init_sound", .0, .3
          schedule  "_bass", .0, .3
          endif
          if icount % 1 == 0 then
          schedule  "_hihat", .0, random(.03, .13)
          endif
          if icount % 4 == 0 then
          schedule  "_init_sound", .0, (1/i(gkTempo)) * 6.
          schedule  "_kick", .0, 1.0
          endif
          endin

          instr     _init_sound
ifreq     =         110 * int(random(1, 3))
iratio    =         .5 * int(random(1, 14))
indx      =         2.
iattk     =         random(.0, 1.0) > .5 ? .001 : .9
aenv      linseg    .0, p3*iattk, .2, p3*(1-iattk), .0
amod      oscil     ifreq * iratio * indx, ifreq * iratio
asig      oscil     aenv, ifreq + amod
al, ar    pan2      asig, .5 + random(-.4, .4)
          outs      al*.51, ar*.51
          chnmix    al*.3, "reverbL"
          chnmix    ar*.3, "reverbR"
          endin

          instr     _kick
aindx     line      .0, p3, ftsr(giSample)*p3
asig      table     aindx, giSample
asig      =         asig*.7
          outs      asig*.51, asig*.51
          endin

          instr     _hihat
asig      noise     line:a(.24, p3, .0), .0
          outs      asig*.51, asig*.51
          endin

          instr     _bass
asig      vco       line:a(.2, p3, .0), 110, 1, 0, giSin
asig      =         lowpass2(asig, 400 + 400*int(random(1, 10)), 4)
          outs      asig*.51, asig*.51
          chnmix    asig*.2, "reverbL"
          chnmix    asig*.2, "reverbR"
          endin

          instr     reverb
al, ar    reverbsc  chnget:a("reverbL"), chnget:a("reverbR"), .9, 12000
          outs      al*.51, ar*.51
          chnclear  "reverbL", "reverbR"
          endin
</CsInstruments>
<CsScore>
i 1999 0 45  ; stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
