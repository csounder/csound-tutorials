<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1605.csd: A Reality Check on Neural Nets
; Pedro A. G. Batista. From The Csound Book, CD-ROM chapter 16. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          zakinit   1, 2000

          instr     1                 ; TRAINS THE SAME KIND OF NET AGAIN AND AGAIN
inump     =         5                 ; NUMBER OF PATTERNS
istps     =         4                 ; NUMBER OF STEPS FOR EACH VALUE
iisz      =         1                 ; SIZE OF INPUT
ihsz      =         p4                ; SIZE OF HIDDEN LAYER
iosz      =         iisz              ; SIZE OF OUTPUT LAYER
imaxtry   =         p5                ; NUMBER OF ATTEMPTS
itab      =         p6                ; TABLE FOR THE NUMBERS OF EPOCHS
imaxit    =         300               ; MAXIMUM NUMBER OF EPOCHS
ierng     =         .99/istps/2       ; SLIGHTLY SMALLER THAN HALF THE STEP SIZE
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
itotal    =         0
itrials   =         0
rstrt:
; TRAINING PATTERNS: RANDOM VALUES
ipat      =         0
l1:
indx      =         0
l2:
ival      =         int(rnd(istps))
ibit      =         ival*(1/istps)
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
          tableiw   iter, itrials, itab
itrials   =         itrials+1
itotal    =         itotal+iter
          if        itrials<imaxtry igoto rstrt
iavrg     =         itotal/itrials
          print     ihsz, iavrg
          endin

          instr     2                 ; ONE NOTE FOR EACH ATTEMPT
indx      =         0
loop:
iter      table     indx, p4
          event_i   "i", 3, indx*p5, p5*1.5, 2200/(1+iter*.04), .1+.8*indx/16
indx      =         indx+1
          if        indx<16 igoto loop
          endin

          instr     3                 ; THE MORE EPOCHS, THE LOWER THE NOTE
kenv      expseg    .25, p3, .001
asig      oscili    kenv, p4, 1
          outch     1, asig*(1-p5), 2, asig*p5
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine wave
f11  0  16    2 0  ; epochs with 2 hidden cells
f12  0  16    2 0  ; epochs with 4 hidden cells
f13  0  16    2 0  ; epochs with 8 hidden cells
f14  0  16    2 0  ; epochs with 16 hidden cells

; ins  strt  dur  hidden  tries  table
i 1    0     .1   2       16     11
i 1    .1    .1   4       16     12
i 1    .2    .1   8       16     13
i 1    .3    .1   16      16     14
; ins  strt  dur  table  time
i 2    .5    .1   11     .15
i 2    3.5   .1   12     .15
i 2    6.5   .1   13     .15
i 2    9.5   .1   14     .15
e 12.2
</CsScore>
</CsoundSynthesizer>
