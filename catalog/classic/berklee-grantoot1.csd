<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-grantoot1.csd: Granule Toot 1: One, Five, Forty Voices
; Pease. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; GRANTOOT1.ORC

          instr     1
idur      =         p3
iam       =         p4    ; xamp
ivo       =         p5    ; ivoice ;SUCCESIVE EVENTS HAVE MORE STREAMS: 1, 5, 40
ira       =         1     ; iratio
imo       =         1     ; imode
ith       =         0     ; ithd
ifn       =         2     ; ifn
ips       =         1     ; ipshift
igs       =         0     ; igskip
igOS      =         0     ; igskip_os
ile       =         2     ; ilenght
kga       =         .05   ; kgap
igOS      =         30    ; igap_os
kgs       =         .005  ; kgsize
igsOS     =         30    ; igsize_os
iat       =         20    ; iatt
ide       =         20    ; idec
ise       =         .39   ; iseed
; ip1      =         1                   ;ipitch1
; ip2      =         1.42
; ip3      =         .29
; ip4      =         4
ife       =         0     ; ifenv

a1        granule   iam, ivo, ira, imo, ith, ifn, ips, igs, igOS, ile, kga, igOS, kgs, igsOS, iat, ide, ise, 1, ife
a2        granule   iam, ivo, ira, imo, ith, ifn, ips, igs, igOS, ile, kga, igOS, kgs, igsOS, iat, ide, ise+.17, 1, ife
aenv2     linseg    0, .01, 1, idur-.02, 1, .01, 0 ; AMPLITUDE ENVELOPE
          outs      a1*aenv2, a2*aenv2
          endin
</CsInstruments>
<CsScore>
f 2 0 524288 9 11888 1 0  ; A sine of 1000 Hz

i 1 0  5 .61   1
i 1 6  5 .244  5
i 1 12 5 .0763 40
</CsScore>
</CsoundSynthesizer>
