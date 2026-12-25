<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-waveshaper-keys-modern.csd: Waveshaping on the Keyboard
// Unknown author. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 1025, 13, 1, 1, 6, 4, 2, 3)
Tab3@global:i = ftgen(3, 0, 8193, 13, 1, 1, 0, 5, -2, -3, 0, 8, -9, 0, 2, 0, -3, 0, 2)
Tab4@global:i = ftgen(4, 0, 513, 3, -1, 1, 0, 0, 3, 0, -10.5, 0, 6)
Tab100@global:i = ftgen(100, 0, 128, 7, 0, 128, 1)

instr 1
  cps:i = cpsmidinn(p4)
  iamp:i = 512 * p5 / 127
  iscale:i = iamp * 30
  kamp:k = linseg:k(0, 0.25, iamp, 0.25, iamp - 100, 5, 0)
  wtosc:a = oscil:a(kamp, cps, 1)
  aout:a = table:a(wtosc + 512, 2)
  aeg:a = linenr:a(iscale, 0.01, 0.5, 0.01)
  outall (aout * aeg) / 32768
endin

instr 2
  cps:i = cpsmidinn(p4)
  amp:i = 8192 * p5 / 127
  iscale:i = amp * 0.5
  k1:k = expseg:k(0.01, 0.1, amp, 0.03, amp - 1000, 5, 0.01)
  a1:a = oscili:a(k1, cps, 1)
  a1 = tablei:a(a1, 3)
  aeg:a = linenr:a(iscale, 0.01, 0.5, 0.01)
  outall (a1 * aeg) / 32768
endin

instr 3
  cps:i = cpsmidinn(p4)
  iamp:i = 256 * p5 / 127
  iscale:i = iamp * 20
  kamp:k = linseg:k(0, 0.01, iamp, 0.35, iamp - 30, 5, 0)
  tabmov:k = linseg:k(0, 0.01, 512, 0.35, 1024, 2, 1536, 5, 0)
  wtosc:a = oscil:a(kamp, cps, 1)
  aout:a = table:a(wtosc + 256 + tabmov, 4, 0, 0, 1)
  aeg:a = linenr:a(iscale, 0.01, 0.5, 0.01)
  outall (aout * aeg) / 32768
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 17.6 0.66 48 100
i 3 18.2 0.66 55 80
i 3 18.8 0.66 60 90
i 3 19.4 0.66 63 85
i 3 20   0.66 67 95
i 3 20.6 0.66 72 110
i 3 21.2 0.66 70 90
i 3 21.8 1.32 67 80
i 3 23   3    48 85
i 3 23   3    60 85
i 3 23   3    63 85
i 3 23   3    67 85
</CsScore>
</CsoundSynthesizer>
