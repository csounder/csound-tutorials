<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-live-quantize-modern.csd: Notes Wait for the Beat
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(0, 0, 65537, 10, 1) // a sine wave

gSubDiv@global:i = 1000            // subdivision of the beat (essentially this will determine the precision of the quantizing effect
gTempoClock@global:k init 0        // initialise variable for main clock

// maxalloc 4,1    ;POLYPHONY CONTROL FOR THE SOUND PREODUCING INSTRUMENT
instr 1999                         // the end
  event_i "e", 0, 12
endin

instr 10                           // gui
  gLiveQuantize@global:k init 0    // On
  B_ON:k = trigger(gLiveQuantize, 0.5, 0)
  schedkwhen B_ON, 0, 0, 2, 0, -1  // Start instr

  gTempo@global:k init 70          // Beat subdivision, 1 to 999
  gNoteVal@global:k init 1         // Beat, 1 to 4
  gMetroGain@global:k init 1       // Metronome volume, 0 to 1
endin

instr 1                            // MIDI triggered instrument
  cps:i = cpsmidinn(p4)
  amp:i = 0 + p5 * (0.2 - (0)) / 127
  idelay:i = frac(i(gTempoClock))
  idelay = (1 - idelay) * (60 / (i(gTempo) * i(gNoteVal)))
  event_i "i", p1 + 3, idelay, 1, cps, amp
endin

instr 2                            // turns on the quantizer
  gTempoClock init 0               // initialise variable for main clock
  if gLiveQuantize != 0 goto CONTINUE
  turnoff

CONTINUE:
  kTrigger:k = metro((gTempo * gSubDiv * gNoteVal) / 60)
  schedkwhen kTrigger, 0, 0, p1 + 1, 0, 0.001

  Metronome:k = metro(gTempo / 240)
  beat:k = 240 / gTempo
  schedkwhen Metronome, 0, 0, 5, 0, 0.05, 600, 0
  schedkwhen Metronome, 0, 0, 5, beat * 0.25, 0.05, 300, 1
  schedkwhen Metronome, 0, 0, 5, beat * 0.50, 0.05, 300, 2
  schedkwhen Metronome, 0, 0, 5, beat * 0.75, 0.05, 300, 3
endin

instr 3                            // increment the clock by 1 subdivision
  TempoClock:k = gTempoClock + (1 / gSubDiv)
  gTempoClock = TempoClock
  turnoff
endin

instr 4                            // sound producing instrument
  env:a = expseg:a(0.0001, 0.01, 1, p3 - 0.01, 0.0001)
  a1:a = oscili:a(env * p5, p4, gsine)
  outs a1 * 4.9, a1 * 4.9
endin

instr 5                            // metronome sound generator
  if gLiveQuantize=0 then
  turnoff
  endif

  env:a = linseg:a(0, 0.001, 1, p3 - 0.001, 0)
  sig:a = oscili:a(0.2 * env * i(gMetroGain), p4, gsine)
  outs sig * 4.9, sig * 4.9

  schedkwhen 1, 0, 0, 6, 0, 0, p5  // start (only init) bar display instr
endin

instr 6                            // bar display
  // All leds OFF

  // One led ON
  if p4 == 0 igoto BAR1
  if p4 == 1 igoto BAR2
  if p4 == 2 igoto BAR3
  if p4 == 3 igoto BAR4

BAR1:

  igoto END
BAR2:

  igoto END
BAR3:

  igoto END
BAR4:

  igoto END
END:
endin
</CsInstruments>
<CsScore>
i 1999 0 12  // stops after 12 seconds
i 10   0 14  // GUI - REAL TIME PERFORMANCE FOR 1 HOUR
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
