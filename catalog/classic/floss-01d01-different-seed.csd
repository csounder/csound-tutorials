<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-01d01-different-seed.csd: The Same Dice, the Same Tune
; Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     generate
; get seed: 0 = seeding from system clock
; otherwise = fixed seed
          seed      p4
; generate four notes to be played from subinstrument
iNoteCount =         0
          until iNoteCount == 4 do
iFreq     random    400, 800
          event_i   "i", "play", iNoteCount, 2, iFreq
iNoteCount +=        1  ; increase note count
          enduntil
          endin

          instr     play
iFreq     =         p4
aImp      mpulse    .5, p3
aMode     mode      aImp, iFreq, 1000
aEnv      linen     aMode, 0.01, p3, p3-0.01
          outs      aEnv*3.1, aEnv*3.1
          endin
</CsInstruments>
<CsScore>
; repeat three times with fixed seed
r 3
i "generate" 0 2 1
; repeat three times with seed from the system clock
r 3
i "generate" 0 1 0
</CsScore>
</CsoundSynthesizer>
