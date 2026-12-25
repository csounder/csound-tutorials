<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// knk-fraying-delay-modern.csd: Delay That Frays
// Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ; delayfray
// ; adapted from Philipp Nuemann's recursive delayArray UDO (June 10, 2023).
opcode delayfray, a, akkOpp
  setksmps 1
  DelIn:a, DelTime:k, Fdbk:k, filt:k, Instances:i, DelBuf:i xin
  NextDel:k = DelTime + (DelTime / Instances / 1.5)
  DelDump:a delayr DelBuf
  aDelTap:a = deltap(DelTime)
  delayw DelIn + (aDelTap * Fdbk)

  DelOut:a = limit:a(aDelTap, -1, 1)

  if Instances > 1 then
  Delfilt:a = clfilt(DelOut, 263, 1, 6, 1, 4)
  Delcopy:a = ntrpol:a(DelOut, Delfilt, filt)
  DelOut += delayfray(Delcopy, NextDel, Fdbk, filt, Instances - 1, DelBuf)
  endif
  DelOut = limit:a(DelOut, -1, 1)
  xout DelOut
endop

instr 1
  time:k init 0.37  // Delay (s), 0.05 to 1
  fdbk:k init 0.4   // Feedback, 0 to 0.8
  filt:k init 0.5   // Filter, 0 to 1
  ain:a = diskin2:a("fox.wav", 1, 0, 1)
  wet:a = delayfray(ain, time, fdbk, filt, 4, 4)
  sig:a = ain * 0.6 + wet * 0.6
  outs sig, sig
endin
</CsInstruments>
<CsScore>
i 1 0 24
e
</CsScore>
</CsoundSynthesizer>
