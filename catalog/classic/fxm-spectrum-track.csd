<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-spectrum-track.csd: A Tracker from the Year 2000
; Guto Caminhoto. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Guto Caminhoto

; http://members.tripod.com/Guto001/index.html
; Guto 03/2000

          instr     1                 ; pitch tracker
          setksmps  1
ain       soundin   "fox.wav", 0      ; file input
ain       =         ain*32768
ain       dcblock   ain               ; adjust DC
iocts     =         8
iprd      =         .002
ifrqs     =         24
iq        =         32
ihann     =         0
idbout    =         3
idsprd    =         0
idsines   =         0
wsig      spectrum  ain, iprd, iocts, ifrqs, iq, ihann, idbout, idsprd, idsines
krms      rms       ain, 20           ; find a monaural rms value
kvar      =         0.6 + krms/8000   ; & use to gate the pitch variance
ilo       =         7.0
ihi       =         10.0
istrt     =         8.0
idbthres  =         10
inptls    =         4
irolof    =         0.75
iodd      =         1
iconf     =         12
intrp     =         1
ifprd     =         0
iwtflg    =         0
koct, kamp specptrk  wsig, kvar, ilo, ihi, istrt, idbthres, inptls, irolof, iodd, iconf, intrp, ifprd, iwtflg
; use extracted pitch and amplitude to control foscili
kcps      =         cpsoct(koct)*.75  ; transpose
kcar      =         1
kmod      =         1
kamp1     =         kamp*120          ; scale amplitude
kamp2     port      kamp1, .001       ; declick
kndx      =         kamp*.12          ; changes kndx with amplitude
ifn       =         1                 ;
iphs      =         0
afm1      foscili   kamp2, kcps, kcar, kmod, kndx, ifn, iphs ; fm
aind      delay     ain, .245         ; adjust to pitch tracker delay
aenv      linen     1, .01, p3, .246
aout1     =         afm1*aenv
aout2     =         aind*.1
          outs      aout1/8192, aout2/8192
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1 .002 .2 .06 .025 .002

; p1 p2 p3
; i# ini dur
i 1 0 30
</CsScore>
</CsoundSynthesizer>
