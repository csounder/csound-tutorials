<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-transients-into-ice.csd: Attacks into Ice
; Øyvind Brandtsegg. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Transient detection udo

          opcode    TransientDetect, kk, kikkkk
kin, iresponse, ktthresh, klowThresh, kdecThresh, kdoubleLimit xin

kinDel    delayk    kin, iresponse/1000                  ; delay with response time for comparision of levels
ktrig     =         ((kin > kinDel + ktthresh) ? 1 : 0)  ; if current rms plus threshold is larger than previous rms, set trig signal to current rms
klowGate  =         (kin < klowThresh? 0 : 1)            ; gate to remove transient of low level signals
ktrig     =         ktrig * klowGate                     ; activate gate on trig signal
ktransLev init      0
ktransLev samphold  kin, 1-ktrig                         ; read amplitude at transient

kreGate   init      1                                    ; retrigger gate, to limit transient double trig before signal has decayed (decThresh) from its local max
ktrig     =         ktrig*kreGate                        ; activate gate
kmaxAmp   init      -99999
kmaxAmp   max       kmaxAmp, kin                         ; find local max amp
kdiff     =         kmaxAmp-kin                          ; how much the signal has decayed since its local max value
kreGate   limit     kreGate-ktrig, 0, 1                  ; mute when trig detected
kreGate   =         (kdiff > kdecThresh ? 1 : kreGate)   ; re-enable gate when signal has decayed sufficiently
kmaxAmp   =         (kreGate == 1 ? -99999 : kmaxAmp)    ; reset max amp gauge

; avoid closely spaced transient triggers (first trig priority)
kdouble   init      1
ktrig     =         ktrig*kdouble
          if ktrig > 0 then
          reinit    double
          endif
double:
idoubleLimit =         i(kdoubleLimit)
idoubleLimit limit     idoubleLimit, 1/kr, 5
kdouble   linseg    0, idoubleLimit, 0, 0, 1, 1, 1
          rireturn

          xout      ktrig, kdiff
          endop

          instr     1
a1        diskin2   "drumsMlp.wav", 1, 0, 1              ; the live input

knoiseFloor_dB init      -40                             ; noisefloor, -90 to 0
katck     init      0.01                                 ; attack, 0.01 to 1
kdec      init      0.5                                  ; decay, 0.01 to 2
kdec_ice  init      0.5                                  ; ice_decay, 0.01 to 2

kpre      init      12                                   ; predelay, 0 to 20

iresponse =         10                                   ; transient detect response time in milliseconds (set and forget)
ktthresh  init      2.5                                  ; trans_thresh, 0 to 30
klowThresh init      -30                                 ; low_trans, -50 to -5
kdoubleLimit init      0.05                              ; double_limit, 0.01 to 0.5
kdecThresh init      2                                   ; retrig_thresh, 0 to 30
kshape    init      1                                    ; shape, 0.3 to 3
kcompress_transients init      0                         ; compress_trans, 0 to 12
kcompress_sustain init      0                            ; compress_sustain, 0 to 12
kcompress_makeup init      0.5                           ; compress_makeup, 0 to 1

; empirical/adhoc adjustment
ktrans_makeup =         (kcompress_makeup*(kcompress_transients+2)*0.5)+(1-kcompress_makeup)
ksustain_makeup =         (kcompress_makeup*(kcompress_sustain+2)*0.5)+(1-kcompress_makeup)

krms      rms       a1
krms_dB   =         dbfsamp(krms)
kgate     =         (krms_dB < knoiseFloor_dB ? 0 : 1)
aenv      follow2   a1, 0.01, 0.3

; spectral analysis L2, low fft size, smoothing, custom window
ifftsize  =         512
ioverlap  =         16
iwtype    =         1
iwin      ftgen     0, 0, ifftsize, 20, 7, 1, 1.5        ; KAISER
fsin      pvsanal   a1, ifftsize, ifftsize/ioverlap, ifftsize, -iwin
ismoothing =         0.002
fsmooth   pvsmooth  fsin, ismoothing, ismoothing

iarrsize  =         ifftsize/2 + 1
; attempt to differentiate polyphonic overlapping transients
kttrans   init      0
kTransAmps[] init      iarrsize
kTransFreqs[] init      iarrsize
kTransPrevAmps[] init      iarrsize
kTransAmpsDiff[] init      iarrsize

kAmps[]   init      iarrsize
kFreqs[]  init      iarrsize
kAmpsmooth[] init      iarrsize
kFreqsmooth[] init      iarrsize
kflag     pvs2array kAmps, kFreqs, fsin
kflag     pvs2array kAmpsmooth, kFreqsmooth, fsmooth
          if changed(kflag) > 0 then
kmaxAmp   maxarray  kAmps
kFluxL2[] =         limit(kAmps^2-kAmpsmooth^2, 0, 9999) ; L2 distance (limit, includes only positive changes)
kfluxL2   =         sumarray(kFluxL2)                    ; sum of all distances
; transient spectral differentiation
          if kttrans > 0 then
kTransAmps =         kAmps
kTransFreqs =         kFreqs
kTransAmpsDiff =         limit(kTransAmps-kTransPrevAmps, 0, 9999) ; SPECULATIVE, CORNY, ICY
kTransPrevAmps =         kTransAmps
          endif
          endif
kfluxL2_norm divz      kfluxL2, kmaxAmp^2, 0             ; normalized flux, independent of amplitude
kfluxL2_norm *=        0.15
aflux_env follow2   a(kfluxL2_norm), 0.01, 0.3
aflux_env2 follow2   butterlp(limit(butterhp(a(kfluxL2_norm), 2), 0, 1), 25), 0.01, 0.3

; attempt to differentiate polyphonic overlapping transients
ktransspec_max =         maxarray(kTransAmpsDiff)
ktransspec_norm divz      1, ktransspec_max, 1
fspec_trans pvsfromarray kTransAmpsDiff*limit(ktransspec_norm, 0, 1), kTransFreqs, ifftsize/ioverlap, ifftsize, -iwin
aspectrans pvsynth   fspec_trans                         ; ice

ktrans_in =         (k(aflux_env2)^kshape)
kamp_trans init      1                                   ; amp_trans, 0 to 1
ktrans_in =         ktrans_in*kamp_trans*k(aenv) + ktrans_in*(1-kamp_trans) ; mix in amp anvelope
kttrans, ktdiff TransientDetect dbfsamp(ktrans_in), iresponse, ktthresh, klowThresh, kdecThresh, kdoubleLimit
kttrans   *=        kgate
attrans_env follow2   a(kttrans), katck, kdec            ; make amp envelop out of transient trigger clicks
attrans_env *=        1.83                               ; normalize the transient envelope
attrans_env_ice follow2   a(kttrans), katck, kdec_ice    ; make amp envelop out of transient trigger clicks
attrans_env_ice *=        1.83                           ; normalize the transient envelope

; delay audio in to sync with the analysis envelopes
adly      vdelay    a1, kpre, 50

; apply amp envelopes
atransients =         adly*attrans_env*(1-tanh(aenv*kcompress_transients))*ktrans_makeup
atransients_ice =         aspectrans*attrans_env_ice*(1-tanh(aenv*kcompress_transients))*ktrans_makeup
asustain  =         adly*((1-attrans_env)^2)*(1-tanh(aenv*kcompress_sustain))*ksustain_makeup

ktransientlevel =         ampdbfs(1)
ksustainlevel =         ampdbfs(-96)
kspectranslevel =         ampdbfs(-96)
; aout = atransients*ktransientlevel+atransients_ice*kspectranslevel+asustain*ksustainlevel
atrans    =         atransients*ktransientlevel+atransients_ice*kspectranslevel
asus      =         asustain*ksustainlevel
kwidth    init      0.5                                  ; panwidth, 0 to 1
aleft     =         atrans*(0.5+(kwidth*0.5))+asus*(0.5-(kwidth*0.5))
aright    =         asus*(0.5+(kwidth*0.5))+atrans*(0.5-(kwidth*0.5))
          outs      aleft*2.5, aright*2.5

          endin
</CsInstruments>
<CsScore>
i 1 0 20
e
</CsScore>
</CsoundSynthesizer>
