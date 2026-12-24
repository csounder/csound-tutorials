<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-hvs2-2-modern.csd: A Joystick over Sixteen Settings
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab10@global:i = ftgen(10, 0, 1024, 20, 5)  // use of windowing function
Tab1000@global:i = ftgen(1000, 0, 1024, 10, .33, .25, .5)
Tab1001@global:i = ftgen(1001, 0, 1024, 10, 1)
Tab1002@global:i = ftgen(1002, 0, 1024, 10, .5, .25, .05)
Tab1003@global:i = ftgen(1003, 0, 1024, 10, .05, .10, .3, .5, 1)
Tab1004@global:i = ftgen(1004, 0, 1024, 10, 1, .5, .25, .125, .625)
Tab1005@global:i = ftgen(1005, 0, 1024, 10, .33, .44, .55, .66)
Tab1006@global:i = ftgen(1006, 0, 1024, 10, 1, 1, 1, 1, 1)
Tab1007@global:i = ftgen(1007, 0, 1024, 10, .05, .25, .05, .25, .05, 1)

// Example by James Hearon 2008
// Edited by Andres Cabrera

gnumPointsX@global:i = 16
gnumPointsY@global:i = 16
gnumParms@global:i = 3

// Generate 9 tables with arbitrary points
gtmp@global:i = ftgen(100, 0, 16, -2, 70, 260, 390, 180, 200, 300, 980, 126, 330, 860, 580, 467, 220, 399, 1026, 1500)
gtmp = ftgen(200, 0, 16, -2, 100, 200, 300, 140, 600, 700, 880, 126, 330, 560, 780, 167, 220, 999, 1026, 1500)
gtmp = ftgen(300, 0, 16, -2, 400, 200, 300, 540, 600, 700, 880, 126, 330, 160, 780, 167, 820, 999, 1026, 1500)
gtmp = ftgen(400, 0, 16, -2, 100, 200, 800, 640, 600, 300, 880, 126, 330, 660, 780, 167, 220, 999, 1026, 1500)
gtmp = ftgen(500, 0, 16, -2, 200, 200, 360, 440, 600, 700, 880, 126, 330, 560, 380, 167, 220, 499, 1026, 1500)
gtmp = ftgen(600, 0, 16, -2, 100, 600, 300, 840, 600, 700, 880, 126, 330, 260, 980, 367, 120, 399, 1026, 1500)
gtmp = ftgen(700, 0, 16, -2, 100, 200, 300, 340, 200, 500, 380, 126, 330, 860, 780, 867, 120, 999, 1026, 1500)
gtmp = ftgen(800, 0, 16, -2, 100, 600, 300, 240, 200, 700, 880, 126, 130, 560, 980, 167, 220, 499, 1026, 1500)
gtmp = ftgen(900, 0, 16, -2, 100, 800, 200, 140, 600, 700, 680, 126, 330, 560, 780, 167, 120, 299, 1026, 1500)

gOutTab@global:i = ftgen(5, 0, 8, -2, 0)
gPosTab@global:i = ftgen(6, 0, 32, -2, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 15, 14, 13, 12)
gSnapTab@global:i = ftgen(8, 0, 64, -2, 1, 1, 1, 2, 0, 0, 3, 2, 0, 2, 2, 2, 5, 2, 1, 2, 3, 4, 6, 1, 7, 0, 0, 0, 1, 3, 5, 3, 4, 4, 1, 5, 8, 1, 1, 5, 4, 3, 2, 3, 4, 5, 7, 6, 5, 7, 8, 9)

tb0_init gOutTab

gk1@global:k init 0                                       // X, 0 to 1
gk2@global:k init 0                                       // Y, 0 to 1

// ihandle FLhvsBox inumlinesX, inumlinesY, iwidth, iheight, ix, iy [, image]

instr 1

  hvs2 gk1, gk2, gnumParms, gnumPointsX, gnumPointsY, gOutTab, gPosTab, gSnapTab // , iConfigTab

  k0:k init 0
  k1:k init 1
  k2:k init 2
  speed:k init 0

  speed = int((tb0(k2)) + 1) * 0.10

  env:k = oscil:k(25000, speed * 16, 10)

  k1 = phasor:k(speed)                                    // slow phasor: 200 sec.
  pch:k = tableikt:k(k1 * 16, int((tb0(k1)) + 1) * 100)   // scale phasor * length
  a1:a = oscilikt:a(env, pch, int(tb0(k0)) + 1000)        // scale pitch slightly
  ahp:a = butterlp(a1, 2500)
  outs ahp / 32768, ahp / 32768

endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
