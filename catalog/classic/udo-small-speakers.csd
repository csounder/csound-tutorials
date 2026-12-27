<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; udo-small-speakers.csd: Through a Small Loudspeaker
; Jeanette C. From The Csound Catalog: User-Defined Opcodes. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    m_scene_speakers, aa, aaiiii
ainl, ainr, isize, ilow, ihigh, irolloff xin
; Set up basic variables
alpfl     init      0
ahpfl     init      0
alpfr     init      0
ahpfr     init      0
; Apply low and high cut
          if irolloff < 1 then
alpfl     zdf_1pole ainl, ihigh, 0, 0
ahpfl     zdf_1pole alpfl, ilow, 1, 0
alpfr     zdf_1pole ainr, ihigh, 0, 0
ahpfr     zdf_1pole alpfr, ilow, 1, 0
ivol      init      .9
          else
          if irolloff <= 2 then
iq        =         .5 + (1.5 * irolloff)
          else
iq        =         2
          endif
alpfl     zdf_2pole ainl, ihigh, iq, 0
ahpfl     zdf_2pole alpfl, ilow, iq, 1
alpfr     zdf_2pole ainr, ihigh, iq, 0
ahpfr     zdf_2pole alpfr, ilow, iq, 1
ivol      init      .7
          endif
; apply speaker's resonance
aoutl     wguide1   ahpfl, (340 / isize), ihigh/2, .1
aoutr     wguide1   ahpfr, (340 / isize), ihigh/2, .1
          xout      (aoutl * ivol), (aoutr * ivol)
          endop

          instr     1

ain       diskin2   "drb-chords.wav", 1, 0, 1  ; the live input
iSize     =         .12                        ; Size of the speaker in metres, .04 to .6
iLow      =         220                        ; Low cut, 40 to 800
iHigh     =         4200                       ; High cut, 1000 to 14000
isteep    =         1
aL, aR    m_scene_speakers ain, ain, iSize, iLow, iHigh, isteep
          outs      aL, aR
          endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
