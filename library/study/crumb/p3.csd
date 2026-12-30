<CsoundSynthesizer>
; Three low strings of a piano, two chords
; Study Room George Crumb, Dr.B's Csound Instrument Library
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

gaL    init 0
gaR    init 0
giSine ftgen 0, 0, 16384, 10, 1
instr 1                              ; low strings: p4 pitch, p5 way: 0 hammer, 1 finger, 2 touched in the middle, 3 a chain lies on it
iway  = p5
asum  = 0
kn    = 0
icut  = (iway == 0 ? 9 : (iway == 1 ? 22 : 12))
ipos  = (iway == 1 ? .07 : .125)
ia1  = abs(sin(1*3.14159*ipos))*exp(-1/icut)/1.000*(iway == 2 && 1 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a1   poscil ia1*expon(1, p3, .0006/1.000), p4*1*sqrt(1+.00022*1), giSine
asum  += a1
ia2  = abs(sin(2*3.14159*ipos))*exp(-2/icut)/1.366*(iway == 2 && 0 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a2   poscil ia2*expon(1, p3, .0006/1.516), p4*2*sqrt(1+.00022*4), giSine
asum  += a2
ia3  = abs(sin(3*3.14159*ipos))*exp(-3/icut)/1.639*(iway == 2 && 1 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a3   poscil ia3*expon(1, p3, .0006/1.933), p4*3*sqrt(1+.00022*9), giSine
asum  += a3
ia4  = abs(sin(4*3.14159*ipos))*exp(-4/icut)/1.866*(iway == 2 && 0 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a4   poscil ia4*expon(1, p3, .0006/2.297), p4*4*sqrt(1+.00022*16), giSine
asum  += a4
ia5  = abs(sin(5*3.14159*ipos))*exp(-5/icut)/2.063*(iway == 2 && 1 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a5   poscil ia5*expon(1, p3, .0006/2.627), p4*5*sqrt(1+.00022*25), giSine
asum  += a5
ia6  = abs(sin(6*3.14159*ipos))*exp(-6/icut)/2.240*(iway == 2 && 0 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a6   poscil ia6*expon(1, p3, .0006/2.930), p4*6*sqrt(1+.00022*36), giSine
asum  += a6
ia7  = abs(sin(7*3.14159*ipos))*exp(-7/icut)/2.400*(iway == 2 && 1 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a7   poscil ia7*expon(1, p3, .0006/3.214), p4*7*sqrt(1+.00022*49), giSine
asum  += a7
ia8  = abs(sin(8*3.14159*ipos))*exp(-8/icut)/2.549*(iway == 2 && 0 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a8   poscil ia8*expon(1, p3, .0006/3.482), p4*8*sqrt(1+.00022*64), giSine
asum  += a8
ia9  = abs(sin(9*3.14159*ipos))*exp(-9/icut)/2.688*(iway == 2 && 1 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a9   poscil ia9*expon(1, p3, .0006/3.737), p4*9*sqrt(1+.00022*81), giSine
asum  += a9
ia10  = abs(sin(10*3.14159*ipos))*exp(-10/icut)/2.818*(iway == 2 && 0 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a10   poscil ia10*expon(1, p3, .0006/3.981), p4*10*sqrt(1+.00022*100), giSine
asum  += a10
ia11  = abs(sin(11*3.14159*ipos))*exp(-11/icut)/2.942*(iway == 2 && 1 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a11   poscil ia11*expon(1, p3, .0006/4.215), p4*11*sqrt(1+.00022*121), giSine
asum  += a11
ia12  = abs(sin(12*3.14159*ipos))*exp(-12/icut)/3.059*(iway == 2 && 0 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a12   poscil ia12*expon(1, p3, .0006/4.441), p4*12*sqrt(1+.00022*144), giSine
asum  += a12
ia13  = abs(sin(13*3.14159*ipos))*exp(-13/icut)/3.172*(iway == 2 && 1 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a13   poscil ia13*expon(1, p3, .0006/4.660), p4*13*sqrt(1+.00022*169), giSine
asum  += a13
ia14  = abs(sin(14*3.14159*ipos))*exp(-14/icut)/3.279*(iway == 2 && 0 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a14   poscil ia14*expon(1, p3, .0006/4.872), p4*14*sqrt(1+.00022*196), giSine
asum  += a14
ia15  = abs(sin(15*3.14159*ipos))*exp(-15/icut)/3.383*(iway == 2 && 1 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a15   poscil ia15*expon(1, p3, .0006/5.078), p4*15*sqrt(1+.00022*225), giSine
asum  += a15
ia16  = abs(sin(16*3.14159*ipos))*exp(-16/icut)/3.482*(iway == 2 && 0 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a16   poscil ia16*expon(1, p3, .0006/5.278), p4*16*sqrt(1+.00022*256), giSine
asum  += a16
ia17  = abs(sin(17*3.14159*ipos))*exp(-17/icut)/3.579*(iway == 2 && 1 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a17   poscil ia17*expon(1, p3, .0006/5.474), p4*17*sqrt(1+.00022*289), giSine
asum  += a17
ia18  = abs(sin(18*3.14159*ipos))*exp(-18/icut)/3.672*(iway == 2 && 0 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a18   poscil ia18*expon(1, p3, .0006/5.665), p4*18*sqrt(1+.00022*324), giSine
asum  += a18
ia19  = abs(sin(19*3.14159*ipos))*exp(-19/icut)/3.762*(iway == 2 && 1 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a19   poscil ia19*expon(1, p3, .0006/5.851), p4*19*sqrt(1+.00022*361), giSine
asum  += a19
ia20  = abs(sin(20*3.14159*ipos))*exp(-20/icut)/3.850*(iway == 2 && 0 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a20   poscil ia20*expon(1, p3, .0006/6.034), p4*20*sqrt(1+.00022*400), giSine
asum  += a20
ia21  = abs(sin(21*3.14159*ipos))*exp(-21/icut)/3.935*(iway == 2 && 1 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a21   poscil ia21*expon(1, p3, .0006/6.213), p4*21*sqrt(1+.00022*441), giSine
asum  += a21
ia22  = abs(sin(22*3.14159*ipos))*exp(-22/icut)/4.019*(iway == 2 && 0 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a22   poscil ia22*expon(1, p3, .0006/6.389), p4*22*sqrt(1+.00022*484), giSine
asum  += a22
ia23  = abs(sin(23*3.14159*ipos))*exp(-23/icut)/4.100*(iway == 2 && 1 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a23   poscil ia23*expon(1, p3, .0006/6.562), p4*23*sqrt(1+.00022*529), giSine
asum  += a23
ia24  = abs(sin(24*3.14159*ipos))*exp(-24/icut)/4.179*(iway == 2 && 0 == 1 ? .012 : 1)*(iway == 2 ? 1.7 : 1)
a24   poscil ia24*expon(1, p3, .0006/6.732), p4*24*sqrt(1+.00022*576), giSine
asum  += a24
if iway == 0 then
 asum += tone(noise(.5, 0), 420)*expseg:a(1, .05, .01, p3, .001)
elseif iway == 1 then
 asum += butterhp(noise(.16, 0), 2500)*expseg:a(1, .018, .001, p3, .001)
elseif iway == 3 then
 krms = rms(asum)
 arat = butterhp(noise(1, 0), 3000)*a(limit(abs(k(asum))*3.2-krms*.9, 0, 1))
 arat += butterbp:a(dust2:a(.9*krms*3, 60), 5200, 2600)*3
 asum = asum*.8+arat*.9
endif
asum  = asum*linsegr(0, .002, 1, .2, 0)*.32
gaL   = gaL+asum*.55
gaR   = gaR+asum*.5
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.9, 7000
       outs tanh((gaL+awL*0.35)*0.85), tanh((gaR+awR*0.35)*0.85)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0.1 5.5 46.25 2
i 1 0.16 5.5 69.3 2
i 1 0.22 5.5 98.0 2
i 1 4.0 5.5 43.65 2
i 1 4.06 5.5 65.4 2
i 1 4.12 5.5 92.5 2
i 90 0 10.5
e
</CsScore>
</CsoundSynthesizer>
