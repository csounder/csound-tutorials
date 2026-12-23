<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2309-modern.csd: A Softer Reverb
// Eric Lyon. From The Csound Book, chapter 23. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine

send@global:a = init(0)                      // the effects send

// twelve echoes, six for each side
opcode scatter(in:a):(a, a)
  line:a delayr 0.2
  left:a = deltap(0.0430) + deltap(0.0320) + deltap(0.1458) + deltap(0.1423) + deltap(0.0103) + deltap(0.0239)
  right:a = deltap(0.0446) + deltap(0.1035) + deltap(0.1067) + deltap(0.0087) + deltap(0.0837) + deltap(0.1676)
  delayw(in)
  xout(left, right)
endop

// a delay line that slowly gets longer and shorter
opcode doppler(in:a, speed:i, phase:i):(a)
  time:a = oscili:a(0.02, speed, Sine, phase) + 0.025
  line:a delayr 0.05
  moved:a = deltapi(time)
  delayw(in)
  xout(moved)
endop

instr 2307                                   // speech, p4: how much of it is wet
  voice:a = soundin("speech1.aiff")
  send += voice * p4
  outall(voice * (1 - p4))
endin

instr 2309                                   // reverb with fewer high frequencies
  left:a, right:a scatter send
  left = tone(doppler(reverb(left, p4), 0.342, 0), p5)
  right = tone(doppler(reverb(right, p4), 0.337, 0.33), p5)
  outch(1, left / 6, 2, right / 6)
  send = 0
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  wet
i 2307  0     8    .3
//ins   strt  dur  rt60  rolloff
i 2309  0     11   3     8000
</CsScore>
</CsoundSynthesizer>
