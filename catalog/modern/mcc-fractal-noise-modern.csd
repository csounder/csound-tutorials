<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-fractal-noise-modern.csd: Fractal Noise
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gnoise@global:i = ftgen(10, 0, 128, 10, 1)
gFFT@global:i = ftgen(11, 0, 256, 10, 1)

gFracScal@global:i = ftgen(1, 0, -700, -27, 0, 1.1, 100, 1.1, 200, 1.1, 300, 0.42, 400, 0.08, 500, 0.008, 600, 0.001, 700, 0.0002)
// white    white     pink     brown     black
giR@global:i = ftgen(2, 0, -700, -27, 0, 255, 200, 255, 300, 255, 400, 80, 700, 1)
giG@global:i = ftgen(3, 0, -700, -27, 0, 255, 200, 255, 300, 130, 400, 40, 700, 1)
giB@global:i = ftgen(4, 0, -700, -27, 0, 255, 200, 255, 300, 130, 400, 0, 700, 1)

instr 1
  onoff:k init 1  // On
  amp:k = 0.2     // Amplitude, 0 to 2
  amp = port(amp, 0.01)
  beta:k = 0      // Beta, -2 to 5
  beta = port(beta, 0.1)
  beta init 0
  width:k = 0     // Width, 0 to 0.05
  width = portk(width, 0.05)
  scal:k = table:k((beta + 2) / 7, gFracScal, 1)
  aL:a = fractalnoise(scal * 0.5 * onoff, beta)
  if width > 0.0001 then
  aR:a = vdelay(aL, width * 1000, 100)
  else
  aR = aL
  endif
  outs ((aL * amp) * 7.7)*0.16, ((aR * amp) * 7.7)*0.16

  ptr:k init 0
  tabw k(aL), ptr, 10
  ptr = (ptr + 1) % 128

  if metro(16) == 1 then
  if changed(beta) == 1 then
  kR:k = tab:k((beta + 2) / 7, giR, 1)
  kG:k = tab:k((beta + 2) / 7, giG, 1)
  kB:k = tab:k((beta + 2) / 7, giB, 1)
  kR init 255
  kG init 255
  kB init 255
  Smsg:S = sprintfk("colour(%d, %d, %d)", kR, kG, kB)
  chnset Smsg, "BackgroundColour"
  endif

  chnset "tablenumbers(10)", "table"

  endif

  FlickOn:k = trigger(beta, 2, 0)
  FlickOff:k = trigger(beta, 2, 1)
  if FlickOn == 1 then
  chnset "fontcolour(255, 255, 255)", "label1"
  chnset "fontcolour(255, 255, 255)", "label2"
  chnset "fontcolour(255, 255, 255)", "label3"
  chnset "fontcolour(255, 255, 255)", "label4"
  elseif FlickOff == 1 then
  chnset "fontcolour(0, 0, 0)", "label1"
  chnset "fontcolour(0, 0, 0)", "label2"
  chnset "fontcolour(0, 0, 0)", "label3"
  chnset "fontcolour(0, 0, 0)", "label4"
  endif

  fsig:f = pvsanal(aL * 3, 256, 64, 256, 1)
  flag:k = pvsftw(fsig, 11)
  if flag == 1 then
  chnset "tablenumber(11)", "FFT"
  endif

endin
</CsInstruments>
<CsScore>
i 1 0 36  // instrument that reads in widget data
</CsScore>
</CsoundSynthesizer>
