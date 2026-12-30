/*  bach.c : four letters become a piece for Csound, and a MIDI file.
    Dr.B & Dr.C, December 2026. In memory of John ffitch, who taught us to compose in C.

    Compile it:   cc bach.c -o bach -lm
    Run it:       ./bach            or with another name:   ./bach BOULANGER
    It writes:    bach.csd and bach.mid                                              */

/* ---- 1 ---- */
#include <stdio.h>      /* printf, fopen: writing                        */
#include <ctype.h>      /* toupper: small letters become large ones      */

#define TEMPO  92       /* quarter notes in a minute                     */
#define BARS   26       /* how many measures                             */
#define ROOT   7        /* the key: 0 is C, 2 is D, 7 is G               */
#define MINOR  1        /* 1 = minor, 0 = major                          */
#define ENDING 1        /* 1 = a last chord                              */
#define NAME   "BACH"

/* ---- 2 ---- */
struct voice {
    int on;             /* does it play?                                 */
    int what;           /* 0 again and again   1 four mirrors   2 all orders   3 Henon   4 it forgets */
    int higher;         /* half tones higher than the name               */
    int unit;           /* the shortest tone, in sixteenths              */
    int rhythm;         /* which line of the table of rhythms            */
    int enter;          /* when it begins, in sixteenths                 */
    int climb;          /* half tones higher at each return              */
    int rest;           /* a rest after each return, in sixteenths       */
    int fit;            /* 1 = only tones of the key                     */
    int loud;           /* 1 to 127                                      */
    int program;        /* the MIDI instrument: 1 to 128                 */
};
struct voice V[4] = {
    /* on what high unit rhy enter climb rest fit loud prog */
    {  1,  2,   0,  2,  0,   0,   0,   0,  0,  84,  12 },
    {  1,  2,   7,  2,  0,  32,   0,   0,  1,  72,  13 },
    {  1,  1, -12,  4,  0,  64,   0,   0,  1,  72,  47 },
    {  1,  0, -24,  8,  0,  16,   5,   0,  1,  80,  33 },
};
int rhythms[6][5] = {   /* the first number says how many follow         */
    {1, 1}, {2, 3,1}, {3, 2,1,1}, {3, 1,1,2}, {3, 1,2,1}, {4, 4,1,1,2}
};

/* ---- 3 ---- */
int motif[12], letters = 0;

int tone_of(char c)     /* which tone is this letter?                    */
{
    static const int rows[7] = {9, 11, 0, 2, 4, 5, 7};   /* A B C D E F G on the white keys */
    switch (c) {        /* the German names                              */
        case 'B': return 10;                             /* B is our B flat  */
        case 'H': return 11;                             /* H is our B       */
        case 'S': return 3;                              /* Es is our E flat */
        default:  return rows[(c - 'A') % 7];            /* I J K go on from there */
    }
}

void read_name(const char *s)
{
    int before = 70;    /* a B flat in the middle                        */
    for (; *s && letters < 12; s++) {
        char c = toupper((unsigned char)*s);
        if (c < 'A' || c > 'Z') continue;
        int k = 60 + tone_of(c);
        while (k - before > 6) k -= 12;                  /* always the shortest way */
        while (before - k > 6) k += 12;
        motif[letters++] = k;
        before = k;
    }
}

/* ---- 4 ---- */
struct note { int voice, start, length, key; };          /* time in sixteenths */
struct note N[20000];
int notes = 0;

void add(int voice, int start, int length, int key)
{
    if (notes < 20000) N[notes++] = (struct note){voice, start, length, key};
}

int in_key(int k)       /* move a tone to the nearest one of the key     */
{
    static const int major[12] = {1,0,1,0,1,1,0,1,0,1,0,1};
    static const int minor[12] = {1,0,1,1,0,1,0,1,1,0,1,0};
    const int *scale = MINOR ? minor : major;
    for (int d = 0; d < 3; d++) {
        if (scale[(k + d - ROOT + 120) % 12]) return k + d;
        if (scale[(k - d - ROOT + 120) % 12]) return k - d;
    }
    return k;
}

/* ---- 5 ---- */
void swap(int *a, int *b) { int c = *a; *a = *b; *b = c; }

void next_change(int *order, int *dir, int n)
{                       /* the largest letter that can still move changes places with its neighbor */
    int a = -1;
    for (int i = 0; i < n; i++) {
        int j = i + dir[i];
        if (j >= 0 && j < n && order[i] > order[j] && (a < 0 || order[i] > order[a])) a = i;
    }
    if (a < 0) {        /* all orders have been there: begin again       */
        for (int i = 0; i < n; i++) { order[i] = i; dir[i] = -1; }
        return;
    }
    int b = a + dir[a], big = order[a];
    swap(&order[a], &order[b]);
    swap(&dir[a], &dir[b]);
    for (int i = 0; i < n; i++) if (order[i] > big) dir[i] = -dir[i];
}

/* ---- 6 ---- */
long long dice;         /* the memory of our dice                        */
double roll(void) { dice = dice * 16807 % 2147483647; return dice / 2147483647.0; }
int limit(int x, int low, int high) { return x < low ? low : x > high ? high : x; }

void compose(int v)
{
    struct voice p = V[v];
    int order[12], dir[12], end = BARS * 16, t = p.enter, count = 0;
    double x = 0, y = 0;                                 /* the point of Henon */
    if (!p.on || !letters) return;
    for (int i = 0; i < letters; i++) { order[i] = i; dir[i] = -1; }
    dice = 7919 * (v + 1) + 17; roll();

    for (int round = 0; t < end && round < 4000; round++) {
        int form = 0, shift = p.climb * round % 12;
        if (shift >  6) shift -= 12;
        if (shift < -6) shift += 12;
        if (p.what == 1) form = round % 4;               /* 1 upside down, 2 backward, 3 both */
        if (p.what == 3) {                               /* the point decides  */
            static const int far[6] = {0, 5, -5, 7, 3, -4};
            form  = limit((int)((x + 1.3) / 2.6 * 4), 0, 3);
            shift = far[limit((int)((y + 0.39) / 0.78 * 6), 0, 5)];
            double z = y + 1 - 1.4 * x * x;              /* the equation       */
            y = 0.3 * x;
            x = z;
        }
        for (int i = 0; i < letters; i++) {              /* say the name once  */
            int k = motif[order[form >= 2 ? letters - 1 - i : i]];
            if (form % 2) k = 2 * motif[0] - k;          /* the mirror         */
            k += p.higher + shift;
            if (p.fit) k = in_key(k);
            while (k > 98) k -= 12;
            while (k < 28) k += 12;
            int *r = rhythms[p.rhythm];
            int d = p.unit * r[1 + count++ % r[0]];
            if (t < end) add(v, t, t + d > end ? end - t : d, k);
            t += d;
        }
        t += p.rest;
        if (p.what == 2) next_change(order, dir, letters);
        if (p.what == 4 && roll() < 0.4 && letters > 1) {   /* it forgets      */
            int a = (int)(roll() * letters);
            swap(&order[a], &order[(a + 1) % letters]);
        }
    }
    if (ENDING) {       /* the last chord: root, major third, fifth, root */
        static const int chord[4] = {0, 4, 7, 0};
        int k = 60 + ROOT + chord[v], near = motif[0] + p.higher;
        while (k - near > 6) k -= 12;
        while (near - k > 6) k += 12;
        while (k < 28) k += 12;
        while (k > 98) k -= 12;
        add(v, end, 16, k);
    }
}

/* ---- 7 ---- */
void write_csd(const char *name)
{
    FILE *f = fopen("bach.csd", "w");
    double s = 60.0 / TEMPO / 4;                         /* seconds in a sixteenth */
    int last = 0;
    fprintf(f, "<CsoundSynthesizer>\n; %s, written by bach.c\n<CsOptions>\n-odac\n</CsOptions>\n<CsInstruments>\n"
        "sr     = 44100\nksmps  = 32\nnchnls = 2\n0dbfs  = 1\n\n"
        "instr 1                  ; a struck string: p4 = key, p5 = loudness, p6 = left and right\n"
        "ihz   = cpsmidinn(p4)\n"
        "aenv  = expon:a(1, 4*2^((48-p4)/24), .001)*linseg:a(0, .002, 1, max(p3-.062, .01), 1, .06, 0)\n"
        "asig  = poscil:a(.6, ihz)+poscil:a(.3*p5, ihz*2.001)+poscil:a(.16*p5, ihz*3.003)+poscil:a(.08*p5, ihz*4.007)\n"
        "aL, aR pan2 asig*aenv*p5*.3, p6\n"
        "      outs aL, aR\nendin\n</CsInstruments>\n<CsScore>\n", name);
    for (int i = 0; i < notes; i++) {
        struct note n = N[i];
        fprintf(f, "i 1 %8.3f %6.3f %3d %.2f %.2f\n", n.start * s, n.length * s + .06, n.key,
                V[n.voice].loud / 127.0, .2 + .2 * n.voice);
        if (n.start + n.length > last) last = n.start + n.length;
    }
    fprintf(f, "e %.2f\n</CsScore>\n</CsoundSynthesizer>\n", last * s + 2);
    fclose(f);
}

/* ---- 8 ---- */
#define TICKS 480       /* a quarter note has 480 ticks, a sixteenth 120 */
unsigned char track[400000];
int bytes = 0;

void byte(int b) { if (bytes < 400000) track[bytes++] = (unsigned char)b; }

void wait_ticks(int t)  /* a number in pieces of seven bits              */
{
    if (t >= 1 << 14) byte(0x80 | (t >> 14 & 127));
    if (t >= 1 << 7)  byte(0x80 | (t >> 7 & 127));
    byte(t & 127);
}

void four(FILE *f, int x) { fputc(x >> 24 & 255, f); fputc(x >> 16 & 255, f); fputc(x >> 8 & 255, f); fputc(x & 255, f); }
void two(FILE *f, int x)  { fputc(x >> 8 & 255, f); fputc(x & 255, f); }

/* ---- 9 ---- */
void write_midi(void)
{
    FILE *f = fopen("bach.mid", "wb");                   /* b: bytes, not text */
    int q = 60000000 / TEMPO, now = 0, last = 0;         /* microseconds in a quarter note */
    wait_ticks(0); byte(0xFF); byte(0x51); byte(3); byte(q >> 16); byte(q >> 8 & 255); byte(q & 255);
    for (int v = 0; v < 4; v++) { wait_ticks(0); byte(0xC0 | v); byte(V[v].program - 1); }

    for (int i = 0; i < notes; i++) if (N[i].start + N[i].length > last) last = N[i].start + N[i].length;
    for (int t = 0; t <= last; t++)
        for (int on = 0; on < 2; on++)                   /* first let go, then press */
            for (int i = 0; i < notes; i++) {
                struct note n = N[i];
                if (t != (on ? n.start : n.start + n.length)) continue;
                wait_ticks((t - now) * TICKS / 4); now = t;
                byte((on ? 0x90 : 0x80) | n.voice); byte(n.key); byte(on ? V[n.voice].loud : 0);
            }
    wait_ticks(0); byte(0xFF); byte(0x2F); byte(0);      /* the end of the track */

    fputs("MThd", f); four(f, 6); two(f, 0); two(f, 1); two(f, TICKS);
    fputs("MTrk", f); four(f, bytes);
    fwrite(track, 1, bytes, f);
    fclose(f);
}

/* ---- 10 ---- */
int main(int argc, char **argv)
{
    const char *name = argc > 1 ? argv[1] : NAME;
    read_name(name);
    if (!letters) { printf("Give me a name with letters in it.\n"); return 1; }
    for (int v = 0; v < 4; v++) compose(v);
    write_csd(name);
    write_midi();
    printf("%s: %d letters, %d tones. Now open bach.csd in Csound, and bach.mid in your DAW.\n", name, letters, notes);
    return 0;
}
