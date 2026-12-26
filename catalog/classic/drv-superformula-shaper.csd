<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-superformula-shaper.csd: Shaped by a Superformula
; Øyvind Brandtsegg. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giview    ftgen     1, 0, 256, 10, 0

          instr     1
a1        diskin2   "celloop1.wav", 1, 0, 1  ; the live input
a2        diskin2   "celloop1.wav", 1, 0, 1  ; the live input
kinlevel  init      1                        ; inlevel, 0 to 2
a1        =         a1 * kinlevel
a2        =         a2 * kinlevel
ka        init      2                        ; a, 0.5 to 5
kb        init      2                        ; b, 0.5 to 5
km1       =         2                        ; m1, 1 to 20
km2       =         2                        ; m2, 1 to 20
kmlink    init      0                        ; mlink
          if kmlink > 0 then

          endif
kmint     init      0                        ; mint
          if kmint > 0 then
km1       =         int(km1)

km2       =         int(km2)
          endif
kn1       init      2                        ; n1, 1 to 20
kn2       init      2                        ; n2, 1 to 20
kn3       init      2                        ; n3, 1 to 20
knlink    init      0                        ; nlink
          if knlink > 0 then

          endif

; for normalization and wave display:
; make a parallel signal process, running a sine wave through the shaper
; measure the output amp if this, and use that to recalculate a normalization factor for the audio process
; the sine wave can also be used as a waveshaper shape plot
irefcps   =         100
aref      oscil     kinlevel*0.63, irefcps

kformula  init      5                        ; formula, 1 to 6: super | ginger | poly | cheb | ikeda | ikeda2
kformulaupdate changed   kformula
          if kformula == 1 then
; superformula
          if kformulaupdate > 0 then
; gui updates

          endif

ay1       =         (((abs(cos((a1*3.1415927*2*km1)/4)/ka)^kn2)+
          abs(sin((a1*3.1415927*2*km2)/4)/kb)^kn3)^(-1/kn1))/(3.1415927*2)
ay2       =         (((abs(cos((a2*3.1415927*2*km1)/4)/ka)^kn2)+
          abs(sin((a2*3.1415927*2*km2)/4)/kb)^kn3)^(-1/kn1))/(3.1415927*2)
ay_ref    =         (((abs(cos((aref*3.1415927*2*km1)/4)/ka)^kn2)+
          abs(sin((aref*3.1415927*2*km2)/4)/kb)^kn3)^(-1/kn1))/(3.1415927*2)

          elseif kformula == 2 then
; gingerbreadman map hack
; adapted by Oeyvind from the map at https://demonstrations.wolfram.com/VariationsOfTheGingerbreadmanMap/
; sin(x) in the formula is replaced with sin(a1*3.1415927*2), adding the phase scaling parameter am1
; sin(y) in the formula is replaced with cos(a1*3.1415927*2), adding the phase scaling parameter am2
; the (1+lambda/1000) in the formula is replaced with (an1*5), by emprirical experimentation
          if kformulaupdate > 0 then
; gui updates

          endif

an1       interp    tonek(kn1, 1)
am1       interp    tonek(km1, 1)
am2       interp    tonek(km2, 1)
ay1       =         sin(a1*3.1415927*2*am1)+(an1*5)*cos(a1*3.1415927*2*am2)
ay2       =         sin(a2*3.1415927*2*am1)+(an1*5)*cos(a2*3.1415927*2*am2)
ay_ref    =         sin(aref*3.1415927*2*am1)+(an1*5)*cos(aref*3.1415927*2*am2)
ay1       =         ay1*ampdbfs(-((am2)+(an1*am2*0.05)))
ay2       =         ay2*ampdbfs(-((am2)+(an1*am2*0.05)))
ay_ref    =         ay_ref*ampdbfs(-((am2)+(an1*am2*0.05)))
          endif

          if kformula == 3 then
; polynomial Csound opcode
          if kformulaupdate > 0 then
; gui updates

          endif

ay1       polynomial a1, 0, ka, kb, km1, km2, kn1, kn2, kn3
ay2       polynomial a2, 0, ka, kb, km1, km2, kn1, kn2, kn3
ay_ref    polynomial aref, ka, kb, km1, km2, kn1, kn2, kn3
          endif

          if kformula == 4 then
; chebyshevpoly Csound opcode
          if kformulaupdate > 0 then
; gui updates

          endif

ay1       chebyshevpoly a1, 0, ka, kb, km1, km2, kn1, kn2, kn3
ay2       chebyshevpoly a2, 0, ka, kb, km1, km2, kn1, kn2, kn3
ay_ref    chebyshevpoly aref, ka, kb, km1, km2, kn1, kn2, kn3
          endif

          if kformula == 5 then
; Ikeda map: https://en.wikipedia.org/wiki/Ikeda_map
; original: A, B, C are parameters,
; zn is the electrical field and we replace that with our phase value (audio in)
; zn = a + b*zn*e^i(abs(zn^2)+c)
; since A is just an offset and C is just an inconvenient amp scaling they are omitted
          if kformulaupdate > 0 then
; gui updates

          endif

am1       interp    tonek(km1, 1)
am2       interp    tonek(km2, 1)
ay1       =         kb*sin(a1*3.1415927*2*am1)*exp(cos(a1*3.1415927*2*am2)^2)
ay2       =         kb*sin(a2*3.1415927*2*am1)*exp(cos(a2*3.1415927*2*am2)^2)
ay_ref    =         kb*sin(aref*3.1415927*2*am1)*exp(cos(aref*3.1415927*2*am2)^2)
          endif

          if kformula == 6 then
; Ikeda map: https://en.wikipedia.org/wiki/Ikeda_map
; 2d version of the above
; U is the only parameter,
; u(xn*cos(tn)-yn*sin(tn)
; u = ka, t = 0.4-(6/1+xn^2+yn^2)
; xn in the formula is replaced with sin(a1*3.1415927*2), adding the phase scaling parameter am1
; yn in the formula is replaced with cos(a1*3.1415927*2), adding the phase scaling parameter am2
          if kformulaupdate > 0 then
; gui updates

          endif

am1       interp    tonek(km1, 1)
am2       interp    tonek(km2, 1)
an1       interp    tonek(kn1, 1)
an2       interp    tonek(kn2, 1)
at1       =         0.4-(6/(1+sin(a1*3.1415927*2*an1)^2+cos(a1*3.1415927*2*an2)^2))
ay1       =         kb*(sin(a1*3.1415927*2*am1)*cos(at1)-cos(a1*3.1415927*2*am2)*sin(at1))
at2       =         0.4-(6/(1+sin(a2*3.1415927*2*an1)^2+cos(a2*3.1415927*2*an2)^2))
ay2       =         kb*(sin(a2*3.1415927*2*am1)*cos(at2)-cos(a2*3.1415927*2*am2)*sin(at2))
atref     =         0.4-(6/(1+sin(aref*3.1415927*2*an1)^2+cos(aref*3.1415927*2*an2)^2))
ay_ref    =         kb*(sin(aref*3.1415927*2*am1)*cos(atref)-cos(aref*3.1415927*2*am2)*sin(atref))

          endif

kpol      init      0                        ; polar
          if kpol > 0 then
ay1       =         ay1*sin(a1*3.1415927*2)
ay2       =         ay2*sin(a2*3.1415927*2)
ay_ref    =         ay_ref*sin(aref*3.1415927*2)
          else
ay1       dcblock   ay1
ay2       dcblock   ay2
ay_ref    dcblock   ay_ref
          endif

koutlevel init      1                        ; outlevel, 0 to 2
knorm_amp init      1
; printk 1, knorm_amp
knorm     init      0                        ; norm
knorm_amp =         knorm > 0 ? knorm_amp : 1
ay1       *=        koutlevel * knorm_amp
ay2       *=        koutlevel * knorm_amp
ay_ref    *=        koutlevel * knorm_amp

klim      init      0                        ; lim
          if klim > 0 then
ay1       clip      ay1, 0, 0.95
ay2       clip      ay2, 0, 0.95
kref_lim  init      0                        ; ref_lim
          if kref_lim > 0 then
ay_ref    clip      ay_ref, 0, 0.95
          endif
          endif

; oscilloscope and ref amp
aptr      phasor    irefcps
          tablew    ay_ref, aptr, giview, 1, 0, 1
kamp_ref  rms       aref
kamp_yref rms       ay_ref
          if metro(irefcps/10)==1 then
; printk2 kamp_ref

          endif
knorm2    init      0                        ; norm2
knorm_exp =         knorm2 > 0 ? tonek((knorm*2)+1, 1) : 1

          outs      ay1*.22, ay2*.22
          endin
</CsInstruments>
<CsScore>
i 1 0 14
e
</CsScore>
</CsoundSynthesizer>
