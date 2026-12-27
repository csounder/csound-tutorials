<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; udo-catch-a-loop.csd: Catch It and Turn It Around
; Victor Lazzarini. From The Csound Catalog: User-Defined Opcodes. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giTape    ftgen     0, 0, 65536, 2, 0
          opcode    SigRec, a, akkiii
          setksmps  1
ap        init      0
kp        init      0
ain, kpit, ktr, ifn, ilen, ic xin
icft      =         ic*sr
iend      =         ilen*sr
icft1     =         icft+iend
kt        trigger   ktr, 1, 0
          if kt > 0 then
ktrig     =         1
kp        =         0
          endif
          if ktrig > 0 then
ap        =         kp
          if kp < iend then
          tablew    ain, ap, ifn
          endif
          if kp >= iend then
          if kp < icft1 then
kfd       =         (kp-iend)/icft
aout      table     ap-iend, ifn
aout      =         aout*kfd
          tablew    ain*(1-kfd)+aout, ap-iend, ifn
          else
ktrig     =         0
          endif
          endif
kp        =         kp + 1
          endif
          if ktrig == 0 then
aout      table     kp, ifn
kp        =         kp + kpit
          if kp > iend then
kp        =         kp - iend
          elseif kp < 0 then
kp        =         iend - 1
          endif
          endif
          xout      aout
          endop

          instr     1
kEvery    init      0.5                         ; New recordings in a second, 0.1 to 4
kPitch    init      -1                          ; Speed of the loop, -2 to 2
kMix      init      0.8                         ; Mix, 0 to 1
ain       diskin2   "808loopMono.wav", 1, 0, 1  ; the live input
ktrig     metro     kEvery
aloop     SigRec    ain, kPitch, ktrig, giTape, .4, .02
aout      =         ain*(1-kMix)+aloop*kMix
          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
