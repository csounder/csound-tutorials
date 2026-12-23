<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 609-modern.csd: CS14PTLS: Changing Partials in One Tone
// Archer Endrich. From The Csound Book, CD-ROM chapter 6. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Partials1@global:i  = ftgen(1, 0, 8192, 10, 1)  // 1 partial
Partials2@global:i  = ftgen(2, 0, 8192, 10, 1, 0.55)  // 2 partials
Partials3@global:i  = ftgen(3, 0, 8192, 10, 1, 0.55, 0.6)  // 3 partials
Partials4@global:i  = ftgen(4, 0, 8192, 10, 1, 0.55, 0.6, 0.65)  // 4 partials
Partials5@global:i  = ftgen(5, 0, 8192, 10, 1, 0.55, 0.6, 0.65, 0.7)  // 5 partials
Partials6@global:i  = ftgen(6, 0, 8192, 10, 1, 0.55, 0.6, 0.65, 0.7, 0.75)  // 6 partials
Partials7@global:i  = ftgen(7, 0, 8192, 10, 1, 0.55, 0.6, 0.65, 0.7, 0.75, 0.8)  // 7 partials
Partials8@global:i  = ftgen(8, 0, 8192, 10, 1, 0.55, 0.6, 0.65, 0.7, 0.75, 0.8, 0.85)  // 8 partials
Partials9@global:i  = ftgen(9, 0, 8192, 10, 1, 0.55, 0.6, 0.65, 0.7, 0.75, 0.8, 0.85, 0.9)  // 9 partials
Partials10@global:i = ftgen(10, 0, 8192, 10, 1, 0.55, 0.6, 0.65, 0.7, 0.75, 0.8, 0.85, 0.9, 0.95)  // 10 partials

instr 1
  env:k = linen:k(p4, p6, p3, p7)
  outall oscili:a(env, p5, p8)
endin

instr 100                                 // CS14PTLS: another waveform for every note
  startf:i, durf:i, ampf0:i, ampf:i, freq:i, rise:i, decay:i = p4, p5, p6, p7, p8, p9, p10
  num:i = 10
  st:i, dur:i, amp:i = 0, 1, ampf0
  j:i = 0
  k:i = 0
  while j < num do
    schedule(1, st, dur, amp, freq, rise, decay, j + 1)  // note 1 plays table 1, note 2 table 2...
    st = (j + 1)*startf
    if j < (num - 1)/2 then               // the first half: longer and louder
      dur = 1 + (j + 1)*durf
      amp = ampf0 + (j + 1)*ampf
      holdDur:i, holdAmp:i = dur, amp
    else                                  // the second half: back again
      dur = holdDur - k*durf
      amp = holdAmp - k*ampf
      k += 1
    endif
    j += 1
  od
endin
</CsInstruments>
<CsScore>
// the "command line" of the program
//ins  strt  dur  startf  durf  amp   ampf   freq    rise  decay
i 100  0     0    1       1     0.13  0      261.63  0.5   0.5
i 100  15    0    0.5     0.4   0.12  0.015  110     0.75  0.75

e 21.8  // time for the last notes
</CsScore>
</CsoundSynthesizer>
