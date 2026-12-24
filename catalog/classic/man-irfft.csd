<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-irfft.csd: Erase the Low Bins
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ksmps needs to be an integer div of hopsize

          instr     1

ihopsize  =         256                 ; hopsize
ifftsize  =         1024                ; FFT size
iolaps    =         ifftsize/ihopsize   ; overlaps
ibw       =         sr/ifftsize         ; bin bandwidth
kcnt      init      0                   ; counting vars
krow      init      0

kOla[]    init      ifftsize            ; overlap-add buffer
kIn[]     init      ifftsize            ; input buffer
kOut[][]  init      iolaps, ifftsize    ; output buffers

a1        diskin2   "fox.wav", 1, 0, 1  ; audio input

; every hopsize samples
          if kcnt == ihopsize then
; window and take FFT
kWin[]    window    kIn, krow*ihopsize
kSpec[]   rfft      kWin

; filter between high and low freqs
ilow      =         0
ihigh     =         1000
ki        =         int(ilow/ibw)
          until ki == int(ihigh/ibw) do
kSpec[ki] =         0
ki        +=        1
          od

; IFFT + window
kRow[]    rifft     kSpec
kWin      window    kRow, krow*ihopsize
; place it on out buffer
kOut      setrow    kWin, krow

; zero the ola buffer
kOla      =         0
; overlap-add
ki        =         0
          until ki == iolaps do
kRow      getrow    kOut, ki
kOla      =         kOla + kRow
ki        +=        1
          od

; update counters
krow      =         (krow+1)%iolaps
kcnt      =         0
          endif

; shift audio in/out of buffers
kIn       shiftin   a1
a2        shiftout  kOla
          outall    (a2/iolaps)*3.4

; increment counter
kcnt      +=        ksmps

          endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
