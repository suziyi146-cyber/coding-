Gain master => dac;
.85 => master.gain;

SinOsc bass => master;
Mandolin lead => master;
Mandolin leadHigh => JCRev rev => master;
TriOsc chord[4];

SawOsc sb => LPF sbFilter => master;

SndBuf hhShort => master;
SndBuf hhLong => master;
SndBuf kickFirst => master;
SndBuf kick => master;
SndBuf snare => master;

me.dir() + "MARS_80s_HH_DMX_ClassicColorKit_Open.wav" => hhLong.read;
me.dir() + "MARS_80s_HH_DMX_DoubleCleanKit_Closed.wav" => hhShort.read;
me.dir() + "MARS_80s_Kick_DMX_DirtyColorKit_Mid.wav" => kick.read;
me.dir() + "MARS_80s_Tom_DMX_ClassicColorKit_Hi.wav" => kickFirst.read;
me.dir() + "MARS_80s_Snare_DMX_CleanKit.wav" => snare.read;

hhShort.samples() => hhShort.pos;
hhLong.samples() => hhLong.pos;
kickFirst.samples() => kickFirst.pos;
kick.samples() => kick.pos;
snare.samples() => snare.pos;

.12 => leadHigh.gain;
.15 => rev.mix;

0 => sb.gain;
400 => sbFilter.freq;

.85 => float drumLevel;

for(0 => int i; i < 4; i++)
{
    chord[i] => master;
}

class BPM
{
    dur quarterNote, eighthNote;
    
    fun void tempo(float beat)
    {
        60.0 / beat => float SPB;
        SPB::second => quarterNote;
        quarterNote * .5 => eighthNote;
    }
}

BPM tempo;
tempo.tempo(120.0);

[60,63,67,70] @=> int cm[];
[60,63,65,68] @=> int fm[];
[56,60,63,67] @=> int ab[];
[55,59,62,65] @=> int g7[];

[72,75,79,82,79,75,79,75] @=> int tune1[];
[72,75,77,80,77,75,77,75] @=> int tune2[];
[68,72,75,79,75,72,75,72] @=> int tune3[];
[67,71,74,77,74,71,74,71] @=> int tune4[];
[72,72,72,72,72,72,72,72] @=> int ending[];

[87,0,0,0,86,0,84,0] @=> int counter1[];
[89,0,0,0,87,0,84,0] @=> int counter2[];
[87,0,0,0,84,0,80,0] @=> int counter3[];
[86,0,83,0,79,0,77,0] @=> int counter4[];
[84,0,0,0,0,0,0,0] @=> int counterEnd[];

[1.0,0.0,0.0,0.0, 0.0,0.0,0.0,0.0, 0.0,0.0,0.0,0.0, 0.0,0.0,0.0,0.0] @=> float kickFirstPat[];
[0.0,0.0,0.0,0.0, 0.0,0.0,0.0,0.0, 0.0,0.0,0.0,0.0, 0.0,0.0,0.0,0.0] @=> float silent[];

[0.0,0.0,0.0,0.0, 0.0,0.0,0.0,0.0, 0.9,0.0,0.0,0.6, 0.0,0.0,0.0,0.0] @=> float kickMain[];
[1.0,0.0,0.6,0.0, 0.9,0.0,0.6,0.0, 1.0,0.0,0.6,0.0, 0.9,0.35,0.0,0.0] @=> float hhShortMain[];
[0.0,0.0,0.0,0.0, 0.0,0.0,0.0,0.0, 0.0,0.0,0.0,0.0, 0.0,0.0,0.8,0.0] @=> float hhLongMain[];

[0.0,0.0,0.0,0.0, 0.0,0.0,0.0,0.0, 0.9,0.0,0.0,0.0, 0.5,0.6,0.75,0.9] @=> float kickFill[];
[1.0,0.0,0.6,0.0, 0.9,0.0,0.6,0.0, 0.4,0.45,0.5,0.55, 0.6,0.7,0.8,0.9] @=> float hhShortFill[];

[0.0,0.0,0.0,0.0, 0.0,0.0,0.0,0.0, 0.0,0.0,0.9,0.0, 0.0,0.0,0.0,0.0] @=> float kickDnb[];
[0.0,0.0,0.0,0.0, 1.0,0.0,0.0,0.25, 0.0,0.2,0.0,0.0, 1.0,0.0,0.0,0.3] @=> float snareDnb[];
[0.5,0.25,0.8,0.25, 0.5,0.25,0.8,0.25, 0.5,0.25,0.8,0.25, 0.5,0.25,0.0,0.3] @=> float hhShortDnb[];
[0.0,0.0,0.0,0.0, 0.0,0.0,0.0,0.0, 0.0,0.0,0.0,0.0, 0.0,0.0,0.7,0.0] @=> float hhLongDnb[];

[0.0,0.0,0.0,0.0, 1.0,0.0,0.0,0.25, 0.0,0.2,0.0,0.4, 0.5,0.6,0.8,1.0] @=> float snareDnbFill[];
[0.5,0.25,0.8,0.25, 0.5,0.25,0.8,0.25, 0.5,0.25,0.8,0.25, 0.0,0.0,0.0,0.0] @=> float hhShortDnbFill[];

0 => int high;
0 => int drums;
0 => int dnb;

fun void setState(int backing, int leadOn, int highOn, int drumsOn, int dnbOn)
{
    .15 * backing => bass.gain;
    for(0 => int i; i < 4; i++)
    {
        .018 * backing => chord[i].gain;
    }
    .1 * leadOn => lead.gain;
    highOn => high;
    drumsOn => drums;
    dnbOn => dnb;
    .12 * dnbOn => sb.gain;
}

fun void hit(SndBuf b, float g)
{
    g * drumLevel * Math.random2f(.88, 1.0) => b.gain;
    0 => b.pos;
}

fun void playDrums(int s, int fill)
{
    float k[];
    float h[];
    float o[];
    float sn[];
    
    if(dnb && fill)
    {
        kickDnb @=> k;
        hhShortDnbFill @=> h;
        silent @=> o;
        snareDnbFill @=> sn;
    }
    else if(dnb)
    {
        kickDnb @=> k;
        hhShortDnb @=> h;
        hhLongDnb @=> o;
        snareDnb @=> sn;
    }
    else if(fill)
    {
        kickFill @=> k;
        hhShortFill @=> h;
        silent @=> o;
        silent @=> sn;
    }
    else
    {
        kickMain @=> k;
        hhShortMain @=> h;
        hhLongMain @=> o;
        silent @=> sn;
    }
    
    if(kickFirstPat[s] > 0) hit(kickFirst, .5 * kickFirstPat[s]);
    if(k[s] > 0) hit(kick, .45 * k[s]);
    if(sn[s] > 0) hit(snare, .4 * sn[s]);
    
    if(o[s] > 0) hit(hhLong, .2 * o[s]);
    else if(h[s] > 0) hit(hhShort, .2 * h[s]);
}

fun void section(int harmony[], int melody[], int counter[], int low, int fill)
{
    for(0 => int i; i < harmony.cap(); i++)
    {
        Std.mtof(harmony[i]) => chord[i].freq;
    }
    
    Std.mtof(low) => bass.freq;
    Std.mtof(low) => sb.freq;
    
    Math.random2(4, 7) => int jump;
    
    if(dnb)
    {
        Math.random2f(300, 700) => sbFilter.freq;
        Math.random2f(.1, .14) => sb.gain;
    }
    
    for(0 => int i; i < melody.cap(); i++)
    {
        Std.mtof(melody[i]) => lead.freq;
        .8 => lead.noteOn;
        
        if(high && counter[i] != 0)
        {
            Std.mtof(counter[i]) => leadHigh.freq;
            Math.random2f(.55, .85) => leadHigh.noteOn;
        }
        
        if(i == jump) Std.mtof(low + 12) => sb.freq;
        
        if(drums) playDrums(i * 2, fill);
        tempo.eighthNote * .5 => now;
        
        if(drums) playDrums(i * 2 + 1, fill);
        tempo.eighthNote * .5 => now;
    }
}

0 => int pass;

repeat(11)
{
    if(pass == 0) setState(0, 1, 0, 0, 0);
    else if(pass == 1) setState(1, 1, 0, 0, 0);
    else if(pass == 2 || pass == 3) setState(1, 1, 1, 0, 0);
    else if(pass == 4) setState(0, 0, 1, 0, 0);
    else if(pass == 5 || pass == 6) setState(1, 1, 1, 1, 0);
    else setState(1, 1, 1, 1, 1);
    
    section(cm, tune1, counter1, 36, 0);
    section(fm, tune2, counter2, 36, 0);
    section(ab, tune3, counter3, 32, 0);
    section(g7, tune4, counter4, 31, 1);
    
    pass++;
}

setState(0, 1, 0, 0, 0);

section(cm, tune1, counterEnd, 36, 0);
section(fm, tune2, counterEnd, 36, 0);
section(g7, tune4, counterEnd, 31, 0);
section(cm, ending, counterEnd, 36, 0);

setState(0, 0, 0, 0, 0);