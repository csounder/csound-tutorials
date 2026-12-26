<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-lposcilsa-stereo-modern.csd: A Stereo Loop from a Table
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 10                      // gui
  trig:k = metro(10)
  if (trig == 1) then
  gamp@global:k init 0.5      // Amplitude
  gfreqratio@global:k init 1  // Frequency ratio
  gloop@global:k init 0       // Loop begin
  gend@global:k init 1        // Loop end
  gphs@global:k init 0        // Initial phase
  endif
endin

instr 1
  Sfile_new:S = strcpy("")    // init to empty string
  Sfile:S = "Songpan.wav"     // _Browse
  Sfile_old:S = strcpyk(Sfile_new)
  Sfile_new = strcpyk(Sfile)
  file:k = strcmpk(Sfile_new, Sfile_old)

  kSwitch:k = changed(gphs, file) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then           // if i-rate variable change trigger is '1'...
  reinit UPDATE               // begin a reinitialisation pass from label 'update'
  endif
UPDATE:

  ifn:i = ftgentmp(0, 0, 0, 1, Sfile, 0, 0, 1) // read mono or stereo audio file channel 1
  ifilelen:i = nsamp(ifn)     // derive soundfile length (in samples)

  amp:a = interp(gamp)        // CREATE A-RATE VERSION OF AMPLITUDE SLIDER VALUE (THIS IS DEMANDED BY lposcilsa)
  ar1:a, ar2:a lposcilsa amp, gfreqratio, gloop * ifilelen, gend * ifilelen, ifn, i(gphs) * ifilelen
  rireturn                    // return from reinitialisation pass to performance time passes
  outs ar1, ar2               // send audio to outputs
endin

instr 11                      // init

endin
</CsInstruments>
<CsScore>
i 10 0 36  // GUI
i 11 0 0.01  // INIT
i 1  0 12
</CsScore>
</CsoundSynthesizer>
