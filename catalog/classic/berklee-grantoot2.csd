<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-grantoot2.csd: Granule Toot 2: Closing the Gaps
; Pease. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; GRANTOOT2.ORC

          instr     2
idur      =         p3
iam       =         .458                            ; xamp
ivo       =         1                               ; ivoice
ira       =         1                               ; iratio
imo       =         1                               ; imode
ith       =         0                               ; ithd
ifn       =         2                               ; ifn
ips       =         0                               ; ipshift
igs       =         0                               ; igskip
igOS      =         0                               ; igskip_os
ile       =         10                              ; ilenght
; kga           =                   ;kgap
igOS      =         0                               ; igap_os
kgs       =         .005                            ; kgsize
igsOS     =         0                               ; igsize_os
iat       =         20                              ; iatt
ide       =         20                              ; idec
ise       =         .39                             ; iseed
ip1       =         1                               ; ipitch1
ife       =         0                               ; ifenv

kenv1     linseg    .1, 1, .1, idur-3, .00001, 2, .00001 ; ENVELOPE FOR DIMINISHING GAP SIZE

a1        granule   iam, ivo, ira, imo, ith, ifn, ips, igs, igOS, ile, kenv1, igOS, kgs, igsOS, iat, ide, ise, ip1, ife
a2        granule   iam, ivo, ira, imo, ith, ifn, ips, igs, igOS, ile, kenv1, igOS, kgs, igsOS, iat, ide, ise+.17, ip1, ife

aenv2     linseg    0, .01, 1, idur-.02, 1, .01, 0  ; AMPLITUDE ENVELOPE

          outs      a1*aenv2, a2*aenv2
          endin
</CsInstruments>
<CsScore>
f 2 0 524288 9 11888 1 0  ; A sine of 1000 Hz

i 2 0 12
</CsScore>
</CsoundSynthesizer>
