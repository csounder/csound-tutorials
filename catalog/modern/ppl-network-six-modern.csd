<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ppl-network-six-modern.csd: A Musical Network
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

opcode start(S_instr:S):void
  // note that this is k-rate!
  event "i", S_instr, 0, 1
endop

opcode start(S_instr:S, k_p4:k):void
  // note that this is k-rate!
  event "i", S_instr, 0, 1, k_p4
endop

opcode sendSigAtEnd, 0, Spo
  S_chn:S, iSendVal:i, iNormVal:i xin
  if release() == 1 then
  chnset(k(iSendVal), S_chn)
  else
  chnset(k(iNormVal), S_chn)
  endif
endop

opcode recvSigOnce, k, Spo
  // only outputs iSendVal if S_chn has changed from 0 to 1
  S_chn:S, iSendVal:i, iNormVal:i xin
  if changed2:k(chnget:k(S_chn)) == 1 && chnget:k(S_chn) == 1 then
  Val:k = iSendVal
  else
  Val = iNormVal
  endif
  xout Val
endop
instr 1999        // the end
  event_i "e", 0, 36
endin

instr A

  // set initial status
  State:k init 1  // 1=play, 0=pause, -1=do nothing

  // set kState whenever A_play_done or A_pause_done send a signal
  if (recvSigOnce("A_play_done") == 1) then
  State = 0
  elseif (recvSigOnce("A_pause_done") == 1) then
  State = 1
  endif

  // get information whether B_play is active or not
  B_active:k = active:k("B_play")

  // start play/pause depending on kState and pass the situation
  if (State == 1) then
  start("A_play", B_active)
  elseif (State == 0) then
  start("A_pause")
  endif

  // reset state
  State = -1

endin

schedule("A", 0, -1)

instr A_play

  MidiNote:i = random:i(70, 80)
  iDb:i = random:i(-30, -20)
  p3 = random:i(3, 5)

  // if not alone play softer and one octave lower
  if p4 > 0 then
  MidiNote -= 12
  iDb -= 10
  endif

  Sound:a = poscil:a(ampdb(iDb), mtof(MidiNote))
  aOut:a = linen:a(Sound, p3 / 2, p3, p3 / 2)

  outs aOut, aOut

  sendSigAtEnd("A_play_done")

endin

instr A_pause

  p3 = random:i(5, 8)
  sendSigAtEnd("A_pause_done")

endin

instr B

  // set initial status
  State:k init 1  // 1=play, 0=pause, -1=do nothing

  // set kState whenever A_play_done or A_pause_done send a signal
  if (recvSigOnce("B_play_done") == 1) then
  State = 0
  elseif (recvSigOnce("B_pause_done") == 1) then
  State = 1
  endif

  // get information whether A_play is active or not
  A_active:k = active:k("A_play")

  // start play/pause depending on kState
  if (State == 1) then
  start("B_play", A_active)
  elseif (State == 0) then
  start("B_pause")
  endif

  // reset state
  State = -1

endin

schedule("B", 5, -1)

instr B_play

  p3 = random:i(1, 2)
  MediumFreq:i = random:i(3, 6)
  DbAdd:i = 0

  // if not alone play longer and louder
  if p4 > 0 then
  p3 *= 2
  DbAdd = 6
  endif

  Trig:k = metro(MediumFreq)
  if Trig == 1 then
  ImpulsePitch:k = random:k(60, 70)
  kDb:k = random:k(-12, 0)
  Offset:k = random:k(0, 1 / MediumFreq)
  event("i", "ImpFiltered", Offset, 1, ImpulsePitch, kDb + DbAdd)
  endif

  sendSigAtEnd("B_play_done")

endin

instr B_pause

  p3 = random:i(5, 10)
  sendSigAtEnd("B_pause_done")

endin

instr ImpFiltered

  MidiNote:i = p4
  iDb:i = p5
  iQ:i = random:i(1 / 3, 2)

  Imp:a = mpulse:a(ampdb(iDb), p3)
  Filt:a = mode:a(Imp, mtof(MidiNote), iQ)

  outs Filt, Filt

endin
</CsInstruments>
<CsScore>
i 1999 0 36  // stops after 36 seconds
</CsScore>
</CsoundSynthesizer>
