<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 608-modern.csd: CS13TEXT: a Sound Texture
// Archer Endrich. From The Csound Book, CD-ROM chapter 6. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Wave@global:i = ftgen(1, 0, 8192, 10, 1, .5, .3)  // three partials

instr 1
  env:k = linen:k(p4, p6, p3, p7)
  outall oscili:a(env, p5, 1)
endin

instr 100                                 // CS13TEXT: values that expand and compress
  startf:i, durf:i, ampf:i, freqf:i, type:i = p4, p5, p6, p7, p8
  num:i = 30                              // thirty events, all the same in the input score:
  st0:i, dur0:i, amp0:i, freq0:i = 0, 0.15, 0.06, 200
  st:i, dur:i, amp:i, freq:i = st0, dur0, amp0, freq0
  i:i = 0
  while i < num do
    if i <= num/2 then                    // the first half: up
      if type == 0 then                   // FIXED: count from the first value
        dur = dur0 + i*durf
        amp = amp0 + i*ampf
        freq = freq0 + i*freqf
      else                                // LINEAR SERIES: count from the previous value
        dur += i*durf
        amp += i*ampf
        freq += i*freqf
      endif
      holdDur:i, holdAmp:i, holdFreq:i = dur, amp, freq  // the highest values
    else                                  // the second half: down again
      j:i = i - int(num/2) - 1
      if type == 0 then
        dur = holdDur - j*durf
        amp = holdAmp - j*ampf
        freq = holdFreq - j*freqf
      else
        dur -= j*durf
        amp -= j*ampf
        freq -= j*freqf
      endif
    endif
    st = type == 0 ? st0 + i*startf : st + i*startf  // the start times always go on
    schedule(1, st, dur, amp, freq, 0.01, 0.05)
    i += 1
  od
endin
</CsInstruments>
<CsScore>
// the "command line" of the program
//ins  strt  dur  startf  durf   ampf   freqf  type
i 100  0     0    0.13    0.02   0.008  37     0
i 100  5     0    0.012   0.004  0.001  11     2

e 10.99  // time for the last notes
</CsScore>
</CsoundSynthesizer>
