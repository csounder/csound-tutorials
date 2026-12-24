<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-river-keys.csd: River
; Adam Boulanger, after Hans Mikelson. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Adam Boulanger
; MIDI added to Mikelson's river inst from The Csound Instrument Catalog

garvb     init      0

          instr     1
ablock2   init      0
ablock3   init      0
iamp      =         .305*p5/127
icps      =         cpsmidinn(p4)
kres      init      699.606                        ; controller 1, 50 to 800
kres2     init      1349.21                        ; controller 2, 50 to 800
kblk3mod  init      0.00771732                     ; controller 3, 0.0 to .99
kmod      init      1.6                            ; controller 4, 1.6 to 15.7
kmod      lfo       10, .02
irvbsend  =         0.503937                       ; controller 5, 0 to 1
ablk      pluck     iamp, icps+kmod, icps, 0, 1
ablock2   =         ablk-ablock3+kblk3mod*ablock2  ; THIS IS A DC BLOCKING FILTER
ablock3   =         ablk                           ; USED TO PREVENT DRIFT AWAY FROM
asig      =         ablock2                        ; ZERO.
af1       reson     asig, kres, 80
af2       reson     asig, kres2, 80
af3       reson     asig, 440, 80
abalnc    balance   0.8*af1+af2+0.4*af3+0.4*asig, asig
afinal    linenr    abalnc, .01, .4, .5
          outall    afinal
garvb     =         garvb+(afinal*(.2*irvbsend))
          endin

          instr     11
idur      =         p3
irevtm    =         p4
ihidif    =         p5
aout      reverb2   garvb, irevtm, ihidif          ; DELAY FOR TIME
          outall    aout                           ; OUTPUT THE CHANNEL
garvb     =         0
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1  ; sine wave

i 11 0 14 4.6 .18
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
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
</CsScore>
</CsoundSynthesizer>
