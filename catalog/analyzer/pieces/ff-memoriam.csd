<CsoundSynthesizer>
<CsOptions>
</CsOptions>
<CsInstruments>
	sr	=	48000
	kr	=	4800
	ksmps	=	10
	nchnls	=	2
0dbfs = 32768

   gienv  ftgen 1, 0, 64, -7, 0, 20, 0.7, 3, 0.2, 18, 1.55, 20, 2

instr 1,2,3,4
   iI = p1*10
   schedule    iI, rnd(0.1), 1.1*p3, p4, cpspch(p5)
    ii = p2<40?11:0
    iN = p2>370?15:20
    if (p2>350) then
      if (p2<365) then
        iN=25
      endif
    endif
    while (ii<iN) do
        iwhen = p3*ii/18+birnd(p3/30)
        ilong  = 0.1*p3+birnd(p3/20)
        ;; iend = iwhen+ilong
        ;; print iwhen
        ;; print iend
        schedule  iI, iwhen, ilong, p4-4, cpspch(p5)+birnd(15)
        ii += 1
    od
    turnoff
endin

            instr       10
        ;; Description of Arguments:
  iamp      = ampdbfs(p4)
  iatt      =           0.1+birnd(0.005)
  idatt     =           0.1+birnd(0.05)
  ijet      =           0.3+birnd(0.02)
  a1        wgflute     iamp, p5, ijet, iatt, idatt, 0.2, 6, 0.04, -1  
  ;;a1        oscil3      iamp, p5
  a2        linseg      0, p3/10, 1, p3*.8, 1, 0.08*p3, 0, 0.02*p3, 0
  k3        ptablei      p2/10, 1
  all       dcblock2    a1*a2*k3/5
  ;;;al, ar    pan2        all,(p1/10-1)/3
  al, ar  hrtfstat all, 0+rnd(90), 0, "hrtf-44100-left.dat","hrtf-44100-right.dat", 9, 44100
  outs        al, 1.15*ar
            endin



            instr       20
	;; Description of Arguments:
  iamp      = ampdbfs(p4)
  iatt      =           0.1+birnd(0.005)
  idatt     =           0.1+birnd(0.05)
  ijet      =           0.31;+birnd(0.02)
  a1        wgflute     iamp, p5, ijet, iatt, idatt, 0.2, 6, 0.04, -1
  a2        linseg      0, p3/10, 1, p3*0.8, 1, 0.08*p3, 0, 0.02*p3, 0
  k3        ptablei      p2/10, 1
  all       dcblock2    a1*a2*k3/5
  ;;al, ar    pan2        all,(p1/10-1)/3
al, ar  hrtfstat all, 90+rnd(90), 0, "hrtf-44100-left.dat","hrtf-44100-right.dat", 9, 44100
            outs        al, 1.15*ar
            endin


            instr       30
	;; Description of Arguments:
  iamp      =           ampdbfs(p4)
  iatt      =           0.1+birnd(0.005)
  idatt     =           0.1+birnd(0.05)
  ijet      =           0.32;+birnd(0.02)
  a1        wgflute     iamp, (p5), 0.3, 0.1, 0.1, 0.2, 6, 0.04, -1
  a2        linseg      0, 0.1*p3, 1,0.8*p3, 1, 0.08*p3, 0, 0.02*p3, 0
  k3        ptablei      p2/10, 1
  all       dcblock2    a1*a2*k3/5
  ;;al, ar    pan2        all,(p1/10-1)/3
  al, ar  hrtfstat all, 180+rnd(90), 0, "hrtf-44100-left.dat","hrtf-44100-right.dat", 9, 44100
            outs        al, 1.15*ar
            endin


            instr       40
  iamp      =           ampdbfs(p4)
  iatt      =           0.1+birnd(0.005)
  idatt     =           0.1+birnd(0.05)
  ijet      =           0.33;+birnd(0.02)
  a1        wgflute     iamp, p5, 0.3, 0.1, 0.1, 0.2, 6, 0.04, -1
  a2        linseg      0, 0.1*p3, 1, 0.8*p3, 1, 0.08*p3, 0, 0.02*p3, 0
  a3        wgflute     iamp, p5/2, 0.3, 0.1, 0.1, 0.2, 6, 0.04, -1
  k4        ptablei      p2/10, 1
  all       dcblock2    (a1+0.2*a3)*a2*k4/5
  ;;al, ar    pan2        all,(p1/10-1)/3
al, ar  hrtfstat all, 270+rnd(90), 0, "hrtf-44100-left.dat","hrtf-44100-right.dat", 9, 44100
            outs        al, 1.15*ar
endin
</CsInstruments>
<CsScore>
;; Tempo changes
t 0.000000 10
;;f1 0 4096 10 1
a0 0 3

i1	3.000000	1.000000	-0.5	8.07	; G
i1	4.000000	1.000000	-0.4	8.07	; G
i1	5.000000	1.000000	-0.5	8.06	; F#
i1	6.000000	1.000000	-0.5	8.04	; E
;second time
;; End of Track. (  -0.4.00)                                      
;; Track Name: Staff 2                                                    
;; Set Time Signature. 4/4 (   0.00)                        
;; Set Key Signature. G Maj (   0.00)                      
i2	3.000000	1.000000	-0.5	8.02	; D
i2	4.000000	1.000000	-0.4	8.02	; D
i2	5.000000	1.000000	-0.5	8.02	; D
i2	6.000000	1.000000	-0.5	7.11	; B
; second time
;; End of Track. (  -0.4.00)                                      
;; Track Name: Staff 3                                                    
;; Set Time Signature. 4/4 (   0.00)                        
;; Set Key Signature. G Maj (   0.00)                      
i3	3.000000	1.000000	-0.5	7.11	; B
i3	4.000000	1.000000	-0.4	7.11	; B
i3	5.000000	1.000000	-0.5	7.09	; A
i3	6.000000	1.000000	-0.5	7.07	; G
;second time
;; End of Track. (  -0.4.00)                                      
;; Track Name: Staff 4                                                    
;; Set Time Signature. 4/4 (   0.00)                        
;; Set Key Signature. G Maj (   0.00)                      
i4	3.000000	1.000000	-0.5	7.07	; G
i4	4.000000	1.000000	-0.4	7.07	; G
i4	5.000000	1.000000	-0.5	7.02	; D
i4	6.000000	1.000000	-0.5	7.04	; E
;second time
;; End of Track. (  68.00)
e
</CsScore>
</CsoundSynthesizer>
