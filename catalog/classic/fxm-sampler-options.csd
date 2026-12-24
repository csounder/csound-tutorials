<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-sampler-options.csd: A Sampler with All the Options
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; SMPL-3.ORC
; SAMPLER STORING A SOUND FILE IN A TABLE [GEN01] / MONO
; READING SAMPLES FROM THE TABLE / NORMALIZED BETWEEN 0 AND 1
; AMPLITUDE ENVELOPE WITH POSCIL3 + COSINE IN-OUT
; THIS SAMPLER WILL START THE FILE AGAIN, IF IT REACHES THE END OF THE TABLE
; SO BEWARE OF LONG NOTES OR HIGH TRANSPOSITION FACTORS
; p1 = instrument number
; p2 = action time [sec]
; p3 = duration [sec]
; p4 = max amplitude [linear, >0.0-1000.0 or dB, <= 0.0]
; p5 = transposition factor [1=same frequency as the file]
; p6 = sound file [GEN01] (tbn_96.aif)
; p7 = starting point in file [sec, 0.0]
; p8 = amp envelope [GEN, straight line (8)]
; p9 = duration of the local attack/decay time [sec, 0.01]
; COMPULSORY GEN FUNCTIONS :
; f19 sigmoid rise/decay

          instr     1                     ; -------------------------------------------------------------

idur      =         p3
idurosc   =         1/idur
iamp      =         (ampdbfs (p4))
ifile     =         p6                    ; must be a GEN01
ixpf      =         p5*(sr/ftlen(ifile))  ; to match the SI of the table with transposition

iskip     =         p7                    ; in secs
ifilesize =         nsamp(ifile)          ; size of the sound file (samples)
ifiledur  =         ifilesize/sr          ; duration of the sound file
iphs      =         iskip/ifiledur        ; convert iskip to phase (0-1)

iaenv     =         p8                    ; global amplitude envelope
ixin      =         (p9 > idur/2 ? idur/2 : p9) ; local envelope
ixout     =         (p9 > idur/2 ? idur/2 : p9)

ixmode    =         1                     ; index between 0 and 1
ixoff     =         0                     ; index offset
iwrap     =         0                     ; do not wrap around if the end of the table is reached

isigfun   =         19                    ; sigmoid function

; local envelope (for the grain)
k1        linen     1, ixin, idur, ixout
k2        tablei    k1, isigfun, ixmode, ixoff, iwrap

; global envelope
k3        poscil    iamp, idurosc, iaenv

; file reading
a1        poscil3   1.0, ixpf, ifile, iphs
asound    =         a1*k2*k3

          outc      asound

          endin
</CsInstruments>
<CsScore>
; sound file
f 31 0 262144 1 "basmba.aif" 0 0 0

; envelope for the local rise/decay
f 19 0 65537 19 .5 .5 270 .5

; straight line
f 8 0 513 7 1 512 1

; triangle line
f 7 0 513 7 0 256 1 256 0

;             iamp   if0 ifile iskip iaenv iwin
i 1 0 1 0.0 1.0 31 0.0 8 0.01
s 2
i 1 0 1 0.0 0.5 31 0.0 8 0.01
s 2
i 1 0 1 0.0 0.1 31 0.0 8 0.01
s 2
i 1 0 1 0.0 2.0 31 0.0 8 0.01
s 2
i 1 0 1 0.0 3.0 31 0.0 7 0.01  ; triangle aenv
s 2
i 1 0 1 0.0 3.0 31 0.0 8 0.5
s 2
i 1 0 1 0.0 1.0 31 0.0 8 0.01
s 2
i 1 0 1 -1.0 1.0 31 0.1 8 0.01  ; start after 0.1 secs
s 2
i 1 0 1 -1.0 1.0 31 0.5 8 0.01  ; start after 0.5 secs
s 2
i 1 0 1 -1.0 -1.0 31 1.0 8 0.01  ; backwards
e
</CsScore>
</CsoundSynthesizer>
