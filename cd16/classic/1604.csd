<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1604.csd: A Tight Encoder with RProp
; Pedro A. G. Batista. From The Csound Book, CD-ROM chapter 16. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          zakinit   1, 1000

          instr     1                 ; TRAINS THE NET
inump     =         10                ; NUMBER OF PATTERNS
iisz      =         10                ; SIZE OF INPUT
ihsz      =         p4                ; SIZE OF HIDDEN LAYER
iosz      =         10                ; SIZE OF OUTPUT LAYER
ierng     =         p5                ; MAXIMUM ALLOWED ERROR
imaxit    =         300               ; MAXIMUM NUMBER OF EPOCHS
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
; TRAINING PATTERNS: A SINGLE 1 AMONG ZEROS
ipat      =         0
l1:
indx      =         0
l2:
ibit      =         (indx==ipat ? 1 : 0)
          ziw       ibit, i_in+ipat*iisz+indx
          ziw       ibit, i_out+ipat*iosz+indx
indx      =         indx+1
          if        indx<iisz igoto l2
ipat      =         ipat+1
          if        ipat<inump igoto l1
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
          print     iter
gihsz     =         ihsz
gi_w      =         i_w
gi_in     =         i_in
          endin

          instr     2                 ; ONE PATTERN GOES THROUGH THE NET
ipat      =         p4
iisz      =         10
ihsz      =         gihsz
iosz      =         10
i_a       =         1
i_w       =         gi_w
i_in      =         gi_in
; THE RESPONSE TO ONE PATTERN. EVERY HIDDEN CELL PLAYS A NOTE
ineu1     =         0
loop6:
inet      =         0
ineu0     =         0
loop7:
io        zir       i_in+ipat*iisz+ineu0
iw        zir       (i_w)+ineu0*ihsz+ineu1
inet      =         inet+iw*io
ineu0     =         ineu0+1
          if        ineu0<iisz igoto loop7
ia        =         1/(1+exp(-inet))
          ziw       ia, (i_a)+ineu1
          event_i   "i", 3, 0, p3*.45, .1*ia, 110*(ineu1+2), .2
ineu1     =         ineu1+1
          if        ineu1<ihsz igoto loop6
; AND THEN EVERY OUTPUT PLAYS A NOTE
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
ifrq      table     ineu1, 2
          event_i   "i", 3, p3*.45, p3*.5, .25*ia, cpspch(ifrq), .8
ineu1     =         ineu1+1
          if        ineu1<iosz igoto loop8
          endin

          instr     3                 ; ONE NOTE
asig      oscili    p4, p5, 1
kenv      linseg    0, .005, 1, p3-.055, .3, .05, 0
          outch     1, asig*kenv*(1-p6), 2, asig*kenv*p6
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                                                 ; sine wave
f2   0  -10   -2 8.00 8.02 8.04 8.05 8.07 8.09 8.11 9.00 9.02 9.04 ; a scale, one pitch for each output

; THE ERROR OF THE ORIGINAL: EVERY OUTPUT IS ONLY JUST ON THE RIGHT SIDE
; ins  strt  dur  hidden  error
i 1    0     .1   5       0.49
; ins  strt  dur  pattern
i 2    0.2   .45  0
i 2    0.65  .45  1
i 2    1.1   .45  2
i 2    1.55  .45  3
i 2    2     .45  4
i 2    2.45  .45  5
i 2    2.9   .45  6
i 2    3.35  .45  7
i 2    3.8   .45  8
i 2    4.25  .45  9

; WITH A SMALL ERROR
; ins  strt  dur  hidden  error
i 1    5.5   .1   5       0.05
; ins  strt  dur  pattern
i 2    5.7   .45  0
i 2    6.15  .45  1
i 2    6.6   .45  2
i 2    7.05  .45  3
i 2    7.5   .45  4
i 2    7.95  .45  5
i 2    8.4   .45  6
i 2    8.85  .45  7
i 2    9.3   .45  8
i 2    9.75  .45  9
</CsScore>
</CsoundSynthesizer>
