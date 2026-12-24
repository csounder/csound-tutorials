<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-port-two-times-modern.csd: Fast Up, Slow Down
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// value display boxes  label | width | height | x  | y

// sliders                    min   |  max | exp | type |   disp   | width | height | x  | y
goct@global:k init 8        // Octave (input / kin), 6 to 12
gUpPort@global:k init 0.01  // Portamento Time (Up / kUpPort), 0.0001 to 5
gDnPort@global:k init 5     // Portamento Time (Down / kDnPort), 0.0001 to 5
ggain@global:k init 0.5     // Gain, 0 to 1
// text boxes            type | font | size | width | height | x |  y

// set initial values for valuators  value | handle

// Performance
// kin     -- Input signal.
// kUpPort -- Portamento time when the input signal is rising.
// kDnPort -- Portamento time when the input signal is falling.
opcode SwitchPort(kin:k, UpPort:k, DnPort:k):k
  old:k init 0
  porttime:k = (kin < old ? DnPort : UpPort)
  kout:k = portk(kin, porttime)
  old = kout
  xout kout
endop
instr 1
  oct:k = SwitchPort(goct, gUpPort, gDnPort)
  sig:a = vco2(0.2 * ggain, cpsoct(oct), 4, 0.5)
  outall sig * 8.5
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
