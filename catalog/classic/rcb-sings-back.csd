<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-sings-back.csd: The Computer Sings Back
; Guto Caminhoto. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Guto Caminhoto
; http://members.tripod.com/Guto001/index.html
; Guto 03/2000

          instr     1                                           ; pitch tracker
          setksmps  1
ainl, ainr soundin   "hamlet-stereo.aif", 0                     ; file input
ainl      =         ainl*32768
ainr      =         ainr*32768
; ainl, ainr ins
ain       dcblock   ainl                                        ; adjust DC

iocts     =         8
iprd      =         .002
ifrqs     =         24
iq        =         32
ihann     =         0
idbout    =         3
idsprd    =         0
idsines   =         0

wsig      spectrum  ain, iprd, iocts, ifrqs, iq, ihann, idbout, idsprd, idsines
krms      rms       ain, 20                                     ; find a monaural rms value
kvar      =         0.6 + krms/8000                             ; & use to gate the pitch variance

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
kcps      =         cpsoct(koct)*p4                             ; transpose
kcar      =         1
kmod      =         1
kamp1     =         kamp*p5                                     ; scale amplitude
kamp2     port      kamp1, .001                                 ; declick
kndx      =         kamp*p6                                     ; changes kndx with amplitude
ifn       =         1
iphs      =         0
afm1      foscili   kamp2*1.1, kcps, kcar*1.01, kmod, kndx*1.01, ifn, iphs ; fm
afm2      foscili   kamp2, kcps*1.1, kcar, kmod*1.1, kndx, ifn, iphs ; fm
aind      delay     ain, .245                                   ; adjust to pitch tracker delay
aenv      linen     1, .01, p3, .246
aoutl     =         afm1*aenv
aoutr     =         afm2*aenv
aoutdry   =         aind
          outs      (aoutl+(aind*.2))/11703, (aoutr+(aind*.2))/11703
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1 .002 .2 .06 .025 .002

;  p4-transp  p5-ampscale p6-indxmod

i 1 0 6 8 50 .01
s
i 1 0 6 16 50 .01
s
i 1 0 6 4 100 .5
s
i 1 0 6 .5 50 .3
s
i 1 0 6 2 50 .8
</CsScore>
</CsoundSynthesizer>
