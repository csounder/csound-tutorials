/* chaos.c: the opcode "chaos" of chapter 31, as a plugin for Csound 7.

     aout chaos iseed, kgrowth [, kfreq]

   The logistic map, x = r*x*(1-x). iseed is the first x, between 0 and 1.
   kgrowth is r. Above 3.57 the result is chaos, and it must stay below 4.
   kfreq says how many new values there are in a second. 0, the default,
   means a new value for every sample. */

#include "csdl.h"

typedef struct {
  OPDS     h;                         /* needed by every opcode */
  MYFLT    *aout;                     /* the answer */
  MYFLT    *iseed, *kgrowth, *kfreq;  /* the arguments */
  double   x, phase;                  /* values kept from one call to the next */
} CHAOS;

/* called once, when a note begins */
static int32_t chaosset(CSOUND *csound, CHAOS *p)
{
  p->x = *p->iseed;
  p->phase = 0.0;
  return OK;
}

/* called in every control period: fills ksmps samples */
static int32_t chaos(CSOUND *csound, CHAOS *p)
{
  uint32_t n, nsmps = p->h.insdshead->ksmps;
  double   x = p->x, phase = p->phase, r = *p->kgrowth;
  double   step = *p->kfreq > 0 ? *p->kfreq / p->h.insdshead->esr : 1.0;

  for (n = 0; n < nsmps; n++) {
    phase += step;
    if (phase >= 1.0) {
      phase -= 1.0;
      x = r * x * (1.0 - x);
    }
    p->aout[n] = (2.0 * x - 1.0) * csound->Get0dBFS(csound);
  }
  p->x = x;
  p->phase = phase;
  return OK;
}

/* the name, the size, flags, the answer, the arguments, and the two functions */
static OENTRY localops[] = {
  { "chaos", sizeof(CHAOS), 0, "a", "ikO", (SUBR) chaosset, (SUBR) chaos }
};

LINKAGE
