<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-pan-laws-modern.csd: Four Ways to Pan
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  kpan:k init 0.44            // Pan
  kgain:k init 0.46           // Gain
  kmode:k init 0              // Mode

  sig:a = pinkish(kgain)      // generate pink noise

  kSwitch:k = changed(kmode)  // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE
  if kSwitch=1 then           // if i-rate variable change trigger is '1'...
  reinit UPDATE               // begin a reinitialisation pass from label 'update'
  endif
UPDATE:
  a1:a, a2:a pan2 sig, kpan, i(kmode) // APPLY PANNING TO INPUT SIGNAL gasig USING THE MODE SELECTED BY i(gkmode)
  rireturn                    // return from reinitialisation pass to performance time passes
  outs a1 * 2.6, a2 * 2.6     // send audio signal to outputs
endin
</CsInstruments>
<CsScore>
i 1 0 12
</CsScore>
</CsoundSynthesizer>
