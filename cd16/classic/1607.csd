<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1607.csd: The Morpher
; Pedro A. G. Batista. From The Csound Book, CD-ROM chapter 16. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giDrum    ftgen     11, 0, 0, -1, "drum.wav", 0, 0, 0
giHat     ftgen     12, 0, 0, -1, "hat.wav", 0, 0, 0
giNoise   ftgen     13, 0, 0, -1, "noise.wav", 0, 0, 0
giResp    ftgen     21, 0, 8192, 2, 0
          zakinit   1, 1000

          instr     1                 ; TRAINS A NEW NET IN EVERY CONTROL PERIOD
istep     =         p4                ; IT TAKES ONE SAMPLE OUT OF ISTEP
istps     =         p5                ; NUMBER OF STEPS FOR EACH VALUE
ihsz      =         p6                ; SIZE OF HIDDEN LAYER
iavrw     =         p7                ; MOVING AVERAGE WINDOW SIZE
ierng     =         .99/istps/2       ; MAXIMUM ALLOWED ERROR
inump     =         2                 ; NUMBER OF PATTERNS
iisz      =         1                 ; SIZE OF INPUT
iosz      =         1                 ; SIZE OF OUTPUT LAYER
iavrt     =         2                 ; MOVING AVERAGE TABLE
imaxit    =         100               ; MAXIMUM NUMBER OF EPOCHS
; RPROP PARAMETERS
idw0      =         .1                ; FIRST STEP
idwmin    =         .00001            ; SMALLEST STEP
idwmax    =         10                ; LARGEST STEP
ietam     =         .5                ; ETA MINUS
ietap     =         1.2               ; ETA PLUS
; ARRAYS IN THE ZAK SPACE
i_a       =         1                 ; ACTIVATIONS
i_w       =         i_a+ihsz+iosz     ; WEIGHTS
i_dw      =         i_w+iisz*ihsz+ihsz*iosz ; STEPS
i_dedo    =         i_dw+iisz*ihsz+ihsz*iosz ; DE/DO
i_dedw    =         i_dedo+ihsz+iosz  ; DE/DW
i_dedwd   =         i_dedw+iisz*ihsz+ihsz*iosz ; DE/DW OF THE LAST EPOCH
i_in      =         i_dedwd+iisz*ihsz+ihsz*iosz ; INPUT PATTERNS
i_out     =         i_in+iisz*(inump+1) ; TARGET PATTERNS
          igoto     perf
neural:
; INITIALIZATIONS
indx      =         0
loop1:
ival      =         (rnd(200)/100)-1
          ziw       ival, i_w+indx
          ziw       idw0, i_dw+indx
          ziw       0, i_dedwd+indx
indx      =         indx+1
          if        indx<iisz*ihsz+ihsz*iosz igoto loop1
; MAIN LOOP
iter      =         0
newitr:
; ZERO COMBINED ERROR ARRAY, DE/DW
indx      =         0
loop100:
          ziw       0, i_dedw+indx
indx      =         indx+1
          if        indx<iisz*ihsz+ihsz*iosz igoto loop100
ipat      =         0
imiss     =         0
newpat:
; UPDATE POINTERS TO IN/OUT PATTERNS
i_pat_i   =         i_in+ipat*iisz
i_pat_t   =         i_out+ipat*iosz
; FORWARD PASS
; ACTIVATION OF HIDDEN LAYER
ineu1     =         0
loop2:
inet      =         0
ineu0     =         0
loop3:
io        zir       i_pat_i+ineu0
iw        zir       (i_w)+ineu0*ihsz+ineu1
inet      =         inet+iw*io
ineu0     =         ineu0+1
          if        ineu0<iisz igoto loop3
ia        =         1/(1+exp(-inet))
          ziw       ia, (i_a)+ineu1
ineu1     =         ineu1+1
          if        ineu1<ihsz igoto loop2
; ACTIVATION OF OUTPUT LAYER
ineu1     =         0
loop4:
inet      =         0
ineu0     =         0
loop5:
io        zir       (i_a)+ineu0
iw        zir       (i_w+iisz*ihsz)+ineu0*iosz+ineu1
inet      =         inet+iw*io
ineu0     =         ineu0+1
          if        ineu0<ihsz igoto loop5
ia        =         1/(1+exp(-inet))
          ziw       ia, (i_a+ihsz)+ineu1
it        zir       i_pat_t+ineu1
          if        abs(ia-it)<ierng igoto yes
imiss     =         imiss+1
yes:
ineu1     =         ineu1+1
          if        ineu1<iosz igoto loop4
; BACKWARD PASS
; COMPUTE GRADIENT DE/DW, CALCULATING DE/DO ON THE WAY:
; FOR THE OUTPUT LAYER
ineuk     =         0
loopk0:
it        zir       i_pat_t+ineuk
ia        zir       (i_a+ihsz)+ineuk
idedo     =         -(it-ia)
          ziw       idedo, (i_dedo+ihsz)+ineuk
ineuj     =         0
loopj0:
io        zir       (i_a)+ineuj
idedw     zir       (i_dedw+iisz*ihsz)+ineuj*iosz+ineuk
idedw     =         idedw+idedo*(ia*(1-ia))*io
          ziw       idedw, (i_dedw+iisz*ihsz)+ineuj*iosz+ineuk
ineuj     =         ineuj+1
          if        ineuj<ihsz igoto loopj0
ineuk     =         ineuk+1
          if        ineuk<iosz igoto loopk0
; FOR THE HIDDEN LAYER
ineui     =         0
loopi:
io        zir       i_pat_i+ineui
ineuj     =         0
loopj:
isoma     =         0
ineuk     =         0
loopk:
idedo     zir       (i_dedo+ihsz)+ineuk
iw        zir       (i_w+iisz*ihsz)+ineuj*iosz+ineuk
ia        zir       (i_a+ihsz)+ineuk
isoma     =         isoma+idedo*(ia*(1-ia))*iw
ineuk     =         ineuk+1
          if        ineuk<iosz igoto loopk
idedo     =         isoma
          ziw       idedo, (i_dedo)+ineuj
ia        zir       (i_a)+ineuj
idedw     zir       (i_dedw)+ineui*ihsz+ineuj
idedw     =         idedw+idedo*(ia*(1-ia))*io
          ziw       idedw, (i_dedw)+ineui*ihsz+ineuj ; THE MISSING LINE
ineuj     =         ineuj+1
          if        ineuj<ihsz igoto loopj
ineui     =         ineui+1
          if        ineui<iisz igoto loopi
ipat      =         ipat+1
          if        ipat<inump igoto newpat
          if        imiss==0 igoto done
; WEIGHT CORRECTION WITH RPROP
ilay      =         0
nwlay:
il0sz     =         (ilay==0 ? iisz : ihsz) ; LAYER'S IN SIZE
il1sz     =         (ilay==0 ? ihsz : iosz) ; LAYER'S OUT SIZE
iwoff     =         (ilay==0 ? 0 : iisz*ihsz) ; OFFSET
ineu0     =         0
nwneu0:
ineu1     =         0
nwneu1:
iw        zir       i_w+iwoff+ineu0*il1sz+ineu1
idedw     zir       i_dedw+iwoff+ineu0*il1sz+ineu1
idedwd    zir       i_dedwd+iwoff+ineu0*il1sz+ineu1
idw       zir       i_dw+iwoff+ineu0*il1sz+ineu1
iprod     =         idedw*idedwd
          if        iprod<=0 igoto nx1
idw       =         idw*ietap
idw       =         (idw>idwmax ? idwmax : idw)
          ziw       idw, i_dw+iwoff+ineu0*il1sz+ineu1
iw        =         iw-(idedw==0 ? 0 : idedw/abs(idedw))*idw
          ziw       iw, i_w+iwoff+ineu0*il1sz+ineu1
idedwd    =         idedw
          ziw       idedwd, i_dedwd+iwoff+ineu0*il1sz+ineu1
          igoto     skp
nx1:
          if        iprod==0 igoto nx2
idw       =         idw*ietam
idw       =         (idw<idwmin ? idwmin : idw)
          ziw       idw, i_dw+iwoff+ineu0*il1sz+ineu1
idedwd    =         0
          ziw       idedwd, i_dedwd+iwoff+ineu0*il1sz+ineu1
          igoto     skp
nx2:
iw        =         iw-(idedw==0 ? 0 : idedw/abs(idedw))*idw
          ziw       iw, i_w+iwoff+ineu0*il1sz+ineu1
idedwd    =         idedw
          ziw       idedwd, i_dedwd+iwoff+ineu0*il1sz+ineu1
skp:
ineu1     =         ineu1+1
          if        ineu1<il1sz igoto nwneu1
ineu0     =         ineu0+1
          if        ineu0<il0sz igoto nwneu0
ilay      =         ilay+1
          if        ilay<2 igoto nwlay
; NEW EPOCH
iter      =         iter+1
          if        iter<imaxit igoto newitr
done:
; CALCULATE RESPONSE TO STIMULUS PATTERN
ineu1     =         0
loop6:
inet      =         0
ineu0     =         0
loop7:
io        zir       i_in+inump*iisz+ineu0
iw        zir       (i_w)+ineu0*ihsz+ineu1
inet      =         inet+iw*io
ineu0     =         ineu0+1
          if        ineu0<iisz igoto loop7
ia        =         1/(1+exp(-inet))
          ziw       ia, (i_a)+ineu1
ineu1     =         ineu1+1
          if        ineu1<ihsz igoto loop6
; ACTIVATION OF OUTPUT LAYER
ineu1     =         0
loop8:
inet      =         0
ineu0     =         0
loop9:
io        zir       (i_a)+ineu0
iw        zir       (i_w+iisz*ihsz)+ineu0*iosz+ineu1
inet      =         inet+iw*io
ineu0     =         ineu0+1
          if        ineu0<ihsz igoto loop9
ia        =         1/(1+exp(-inet))
          ziw       ia, i_out+inump*iosz+ineu1
ineu1     =         ineu1+1
          if        ineu1<iosz igoto loop8
          rireturn

perf:
kcnt      init      0
k1        table     kcnt*istep, giDrum
k2        table     kcnt*istep, giHat
ks        table     kcnt*istep, giNoise
; THE RANGE OF THE PATTERNS AND THE STIMULUS
kmax      max       k1, k2, ks
kmin      min       k1, k2, ks
          if        kmax!=kmin kgoto next3
kmin      =         -1
kmax      =         1
next3:
          zkw       (k1-kmin)/(kmax-kmin), i_in
          zkw       (k1-kmin)/(kmax-kmin), i_out
          zkw       (k2-kmin)/(kmax-kmin), i_in+1
          zkw       (k2-kmin)/(kmax-kmin), i_out+1
          zkw       (ks-kmin)/(kmax-kmin), i_in+2
          reinit    neural
kval      zkr       i_out+2
; MOVING AVERAGE
          tablew    kval, kcnt%iavrw, iavrt
kwin      =         (kcnt<iavrw ? kcnt+1 : iavrw)
kndx      =         0
ksum      =         0
loppa:
kval0     table     kndx, iavrt
ksum      =         ksum+kval0
kndx      =         kndx+1
          if        kndx<iavrw kgoto loppa
kresp     =         (ksum/kwin)*(kmax-kmin)+kmin
          tablew    kresp, kcnt, giResp
kcnt      =         kcnt+1
          endin

          instr     2                 ; PLAYS THE RESPONSE
andx      line      0, p3, p5
asig      tablei    andx, p4
          outall    asig*p6
          endin

          instr     3                 ; PLAYS A SOUND
asig      oscili    p5, sr/ftlen(p4), p4
          outall    asig
          endin
</CsInstruments>
<CsScore>
f2   0  128   2 0 ; moving average

; ins  strt  dur     step  steps  hidden  average
i 1    0     5.0794  10    4      4       128

; MEANWHILE, THE TWO SOUNDS THAT IT LEARNS, AND THE STIMULUS
; ins  strt  dur    table  amp
i 3    0     1.587  11     .6
i 3    1.7   1.587  12     .6
i 3    3.4   1.587  13     .25

; THE RESPONSE
; ins  strt  dur    table  num   amp
i 2    5.3   1.587  21     7000  .9
</CsScore>
</CsoundSynthesizer>
