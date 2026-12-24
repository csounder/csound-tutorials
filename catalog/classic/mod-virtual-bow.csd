<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-virtual-bow.csd: A String with a Bow in the Air
; Shengzheng Zhang. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

itmp      ftgen     2, 0, 0, 1, "LANGHOF.WAV", 0, 0, 0  ; Body IR from a banjo body sample
gimidiin1 init      0
gareverb  init      0

          instr     1

gkbowscale =         63.5                               ; controller 18, 0 to 127
gkbow1    =         63.5                                ; controller 16, 0 to 127
gkbows1   =         63.5                                ; controller 16, 0 to 127
gkbows1   port      gkbows1, 0.05
gkbow1    =         gkbow1 - gkbows1
gkbow1    =         abs(gkbow1)*30
gkbow1    port      gkbow1, 0.01
gkbow1    limit     gkbow1, 0, 127
givel1    veloc
imidinn   =         p4
gkbowscale scale     gkbowscale, 0, 1
          if givel1 >40 kgoto NOPORT

          kgoto PORT

NOPORT:

PORT:

kmidinn   expon     imidinn, 127/givel1/100, imidinn
; pitch mod

gkbend1   pchbend   0, 12
gkfrq1    =         cpsmidinn(kmidinn+gkbend1)
gkbend1bow =         gkbend1/12
gkbend1bow =         gkbend1bow - 0.5

giampmidi1 ampmidi   1
gkporttime1 =         0                                 ; Glide Time
gkenv1    madsr     .001, 1, 1, 0.2
          schedkwhen 1, 0, 1, 2, 0, 3600
          endin

          instr     2
kenvvib   adsr      3, 0, 1, 0
kreltrig  release
gkinstrcount1 active    1
          if gkinstrcount1!=0||kreltrig=1 kgoto PLAY
          turnoff
PLAY:
iamp      =         10000*p5/127
kpit      =         cpsmidinn(p4)
kbowfact  =         0.005

asig      wgbow     gkenv1*10000*gkbow1/200, gkfrq1, gkbow1/128*3*+gkbend1bow*gkbend1, 0.12, 4, 0.00001*kenvvib, 1, 35

          denorm    asig
ac        ftconv    asig, 2, 64                         ; convolution from body with 256 FFT size
          outs      (ac/2)/2731, (ac/2)/2731
          vincr     gareverb, ac/4

gkbow1    =         0
krls      release

          if krls = 1 then
gkbowscalea =         0
          endif

          endin

          instr     10
          denorm    gareverb
a1, a2    reverbsc  gareverb, gareverb, 0.85, 10000
          outs      a1/2731, a2/2731
          clear     gareverb
          endin

          instr     999
          endin
</CsInstruments>
<CsScore>
i 999 0 14
i 10  0 14

f 1 0 2048 10 1  ; sine wave
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 5.4 0.57 48 100
i 2 6   0.57 55 80
i 2 6.6 0.57 60 90
i 2 7.2 0.57 63 85
i 2 7.8 0.57 67 95
i 2 8.4 0.57 72 110
i 2 9   0.57 70 90
i 2 9.6 1.14 67 80
</CsScore>
</CsoundSynthesizer>
