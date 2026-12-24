<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-grantoot3.csd: Granule Toot 3: The Size of a Grain
; Pease. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; GRANTOOT3.ORC

          instr     3
idur      =         p3    ; KENV 1 CHANGES THE GRAIN SIZE FROM .0001 SEC
iam       =         .0916 ; xamp ;TO .05 SEC AND BACK TO .0001 SEC
ivo       =         30    ; ivoice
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
ip1       =         1     ; ipitch1
; ip2      =         1.42
; ip3      =         .29
; ip4      =         4
ife       =         0     ; ifenv

kenv1     expseg    .0003, idur/2, .05, idur/2, .0003
a1        granule   iam, ivo, ira, imo, ith, ifn, ips, igs, igOS, ile, kga, igOS, kenv1, igsOS, iat, ide, ise, 1, ip1, ife
a2        granule   iam, ivo, ira, imo, ith, ifn, ips, igs, igOS, ile, kga, igOS, kenv1, igsOS, iat, ide, ise+.17, 1, ip1, ife
aenv2     linseg    0, .01, 1, idur-.02, 1, .01, 0
          outs      a1*aenv2, a2*aenv2
          endin
</CsInstruments>
<CsScore>
f 2 0 524288 9 11888 1 0  ; A sine of 1000 Hz

i 3 0 20
</CsScore>
</CsoundSynthesizer>
