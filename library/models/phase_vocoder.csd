<CsoundSynthesizer>
<CsOptions>
</CsOptions>
<CsInstruments>
; By Jinku Kim. It needs two recordings of your own, darkness.aif and byrondream.aif, and CsoundQt with
; sliders on the channels time and pitch. Or write two lines there instead: ktime line 0, p3, iLength   and   kpitch = 1

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 32768

giWaveTable ftgen	 2, 0, 0, 1, "darkness.aif", 0, 0, 0
giSamples	ftgen	 1, 0, 0, 1, "byrondream.aif", 0, 0, 0

#define	TIME_FACTOR	#0.1#

gidur	init	(nsamp(giSamples)/ftsr(giSamples)) * (1/$TIME_FACTOR)

gaL		init	0
gaR		init	0

	opcode	yipan,aa,ia

iSpace,aout	xin

iSpace	=	iSpace * $M_PI * .5
icos	=	cos(iSpace)
isin	=	sin(iSpace)
krtl	= 	$M_SQRT2 / 2 * (icos + isin)
krtr	= 	$M_SQRT2 / 2 * (icos - isin)
aLeft	=	aout * krtl
aRight	=	aout * krtr

		xout	aLeft, aRight

	endop
;============================
; Phasor for playing MaxMSP
;============================

instr 1
kcps invalue "phasor"
kphasor phasor kcps
outvalue "phasor1" ,kphasor
endin

;===========================
;phase vocoder for Voice 1
;===========================

instr 2
ktime invalue "time"
kpitch invalue "pitch"
iLength = ftlen(giWaveTable) / sr
print iLength
;p3 = iLength
ifftsize	=		2048
ioverlap	=		ifftsize / 4
iwinsize	=		ifftsize
iwinshape	=		1
ain oscil 1, 1/iLength, giWaveTable
fftin		pvsanal	ain, ifftsize, ioverlap, iwinsize, iwinshape
ibuf, ktim	pvsbuffer	fftin, iLength+ (ifftsize / sr)
printk 1, ktim
;ktime	linseg		0,p3,iLength
fread 	pvsbufread  	ktime, ibuf
fftscale   pvscale fread,kpitch
aout		pvsynth	fftscale
a1 butterlp aout, 4000
aL, aR reverbsc a1, a1, 0.6,12000,sr,0.6,1
outs a1*1.3+aL, a1*1.3+aR
outvalue "tim", ktim
endin

;===========================
;phase vocoder for Voice 2
;===========================
instr 3

ktime invalue "time"
kpitch invalue "pitch1"
iLength = ftlen(giWaveTable) / sr

print iLength

;p3 = iLength

ifftsize	=		2048
ioverlap	=		ifftsize / 4
iwinsize	=		ifftsize
iwinshape	=		1

ain oscil 1, 1/iLength, giWaveTable
fftin		pvsanal	ain, ifftsize, ioverlap, iwinsize, iwinshape
ibuf, ktim	pvsbuffer	fftin, iLength+ (ifftsize / sr)

printk 1, ktim

;ktime	linseg		0,p3,iLength

fread 	pvsbufread  	ktime, ibuf
fftscale   pvscale fread,kpitch

aout		pvsynth	fftscale

a1 butterlp aout, 4000

aL, aR reverbsc a1, a1, 0.6,12000,sr,0.6,1

outs a1*1.3+aL, a1*1.3+aR
outvalue "tim1", ktim
endin


	instr	7

p3	=	p3 + gidur		; set the true duration
aL, aR	reverbsc	gaL, gaR, p4, p5, sr/1.5, p6, 0
		outs		gaL+aL, gaR+aR
gaL	=	0
gaR	=	0

	endin

;==========================================================================================
; Background Sound with syncgrain opcode (Borowed from 'A door into spring' by Dave Seidel
;==========================================================================================

	instr	8

; set the true duration
p3		=	gidur
idur	=	p3

; parameters
iamp	=	ampdb(p4)	; amplitude (dB)
isrc	=	p5			; source audio table
ienv	=	p6			; grain envelope table
ipitch	=	p7			; pitch adjustment
gipan	=	p8			; pan factor

; syncgrain params
iolaps	=	2
igrsize	=	0.04
ifreq	=	iolaps/igrsize
ips		=	1/iolaps

; amplitude envelope
kenv	linseg		0,  0.1, iamp, idur-4.1, iamp, 3, 0, 1,  0 

; the beast itself
a1		syncgrain	kenv, ifreq, ipitch, igrsize, ips*$TIME_FACTOR, isrc, ienv, iolaps

; DC blocking filter
afilt1	dcblock2	a1

; roll off some highs
afilt2	butterlp	afilt1, 3000

; Compress the audio signal.
icomp1	=	0.5
icomp2	=	0.763
irtime	=	0.1
iftime	=	0.1
adam	dam	afilt2, kenv, icomp1, icomp2, irtime, iftime

; make it stereo
aL, aR	yipan	gipan, adam

; route it to the output
gaL		=	gaL+aL
gaR		=	gaR+aR

	endin




</CsInstruments>
<CsScore>


f 10 0 65537 9 0.5 1 0

i7 0 230 .98 4000 .4
i1 0 200

i8   0 1 .4 1 10 0.5  0.5
i8  20 1 .  . .  0.4 -.5
i8  40 1 .  . .  0.6 -0.25
i8  60 1 .  . .  1.5 -0.5
i8  80 1 .  . .  1  0.25
i8  100 1 .  . .  0.5 0



f0 86400
e
</CsScore>
</CsoundSynthesizer>