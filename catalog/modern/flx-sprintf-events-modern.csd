<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-sprintf-events-modern.csd: Writing the Score in the Orchestra
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gPch@global:i = ftgen(0, 0, 4, -2, 7.09, 8.04, 8.03, 8.04)
seed 0                            // random seed different each time

instr 1                           // master instrument with event pool
  itimes:i = 7                    // number of events to produce
  cnt:i = 0                       // counter
  istart:i = 0
  Slines:S = ""
loop:                             // start of the i-time loop
  dur:i = random:i(1, 2.9999)     // duration of each note:
  dur = int(dur)                  // either 1 or 2
  tabndx:i = random:i(0, 3.9999)  // index for the giPch table:
  tabndx = int(tabndx)            // 0-3
  pch:i = table:i(tabndx, gPch)   // random pitch value from the table
  Sline:S = sprintf("i 2 %d %d %.2f\n", istart, dur, pch) // new scoreline
  Slines = strcat(Slines, Sline)  // append to previous scorelines
  istart = istart + dur           // recalculate start for next scoreline
  loop_lt cnt, 1, itimes, loop    // end of the i-time loop
  scoreline_i Slines              // execute them
  end:i = istart + dur            // calculate the total duration
  p3 = end                        // set p3 to the sum of all durations
endin

instr 2                           // plays the notes
  sig:a = pluck(0.2, cpspch(p4), cpspch(p4), 0, 1)
  env:a = transeg:a(1, p3, 0, 0)
  outs ((sig * env) * 4.3)*0.582, ((sig * env) * 4.3)*0.582
endin
</CsInstruments>
<CsScore>
i 1 0 1  // p3 is automatically set to the total duration
e
</CsScore>
</CsoundSynthesizer>
