<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-shift-register-modern.csd: Shift Register
// Unknown author. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  freq:k init 6                       // Frequency, 1 to 10000
  prob:k init 0.1                     // Bit 7 inversion, 0 to 1
  kbutton:k init 0                    // Decimal

  // Initialize shift register
  // aval is 8bit integer(0-256)
  aval:a init p4

  // Trigger for bitshift
  pulse:k = metro(freq)

  // Display integer value and bit0 value of shift register
  // Update display only when shift register is updated
  kval:k = k(aval)

  // checkbox - 0:off, non0:on

  // Switch output (Decimal/Bit0)
  // Value of shift register is scaled for audio output
  // aval: 0 - 255
  // Decimal:   aout = -12800 - 12800
  // Bit0:      aout = -12800 or 12800

  aout:a = (kbutton == 0 ? (aval - 128) * 100 : (aval&1) * 25600 - 12800)

  outs aout / 13653, aout / 13653

  // Normalization for waveform display
  outdisp:a = aout / 0dbfs

  // Bitshift
  if (pulse == 1) then
  krand:k = unirand:k(1)
  invflag:k = (krand < prob ? 1 : 0)
  bit0:a = aval&1
  newbit7:a = bit0#invflag            // If kinvflag=1, new bit7 is inverted bit0 (XOR)
  aval = (aval >> 1) + newbit7 * 128  // bit shift
  endif

endin
</CsInstruments>
<CsScore>
i 1 0 30 185  // the first value: 185 is 10111001
e
</CsScore>
</CsoundSynthesizer>
