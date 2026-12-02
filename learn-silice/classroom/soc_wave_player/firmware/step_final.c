// @sylefeb 2022-01-10 (base samples), adapted into a music player
// MIT license, see LICENSE_MIT in Silice repo root
// https://github.com/sylefeb/Silice/
//
// Music player: track list, cover image per track, pause, previous/next.
//
//   audio file   raw audio, same format as the former lotr.raw
//   cover file   128x128, 1 byte/pixel, same format as img.raw
//                (optional: a gradient is shown if it is missing)
// Both file names are set per track in the tracks[] table below.
//
// Memory: no malloc, no global buffer. Audio is read straight into the
// hardware buffer, covers straight into the framebuffer. The only buffers
// are ~100 bytes of stack (see play() and menu()).
// No multiplication/division anywhere (RV32I without M extension).

#include "config.h"
#include "std.h"
#include "oled.h"
#include "display.h"
#include "printf.h"
#include "sdcard.h"

// include the fat32 library
#include "fat_io_lib/src/fat_filelib.h"

// ---------------------------------------------------------------------------
// Configuration
// ---------------------------------------------------------------------------

// Tracks, files at the root of the SD card. One line per track:
//   { audio file name, cover file name }
// The cover name is free. NULL means "<audio file name>.img" (saves a string).
// The title shown on screen is the audio file name without extension,
// with '_' turned into ' '.
#define N_TRACKS 5

typedef struct {
  const char *audio;
  const char *cover;
} track_t;

static const track_t tracks[N_TRACKS] = {
  { "lotr.raw", "lotr_image.raw" },
  { "music.raw", "toothless.raw" },
};

// Buttons (bit masks of *BUTTONS). NEXT/PREV are the original ones;
// OK and BACK are a guess: adapt them to your board.
#define BTN_NEXT (1<<3)   // menu: down      | playing: next track
#define BTN_PREV (1<<4)   // menu: up        | playing: previous track
#define BTN_OK   (1<<6)   // menu: play      | playing: pause / resume
#define BTN_BACK (1<<5)   //                 | playing: stop, back to menu
#define BTN_ALL  (BTN_NEXT | BTN_PREV | BTN_OK | BTN_BACK)

#define COLS       25     // characters per text line on the display
#define MENU_ROWS  12     // tracks visible at once in the menu
#define PATH_LEN   48     // "/" + file name + ".img" + 0 must fit
#define LEDS_PAUSE 0x18

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

void clear_audio()
{
  // wait for a buffer swap (sync)
  int *addr = (int*)(*AUDIO);
  while (addr == (int*)(*AUDIO)) { }
  // go ahead
  for (int b=0 ; b<2 ; ++b) {
    // read directly in hardware buffer
    addr = (int*)(*AUDIO);
    // clear buffer
    memset(addr,0,512);
    // wait for buffer swap
    while (addr == (int*)(*AUDIO)) { }
  }
}

// next/previous track, wrapping around
static int wrap(int i)
{
  if (i < 0)         { return N_TRACKS - 1; }
  if (i >= N_TRACKS) { return 0; }
  return i;
}

// appends s at d without ever writing past 'end'; returns the end of string
static char *cat(char *d, const char *end, const char *s)
{
  while (*s && d < end) { *d++ = *s++; }
  *d = 0;
  return d;
}

// path = "/" + name + suffix (truncated to PATH_LEN-1 chars)
static void make_path(char *path, const char *name, const char *suffix)
{
  const char *end = path + PATH_LEN - 1;
  cat(cat(cat(path,end,"/"),end,name),end,suffix);
}

// title from file name: no extension, '_' -> ' ', cut/padded to 'width'
// (padding overwrites stale characters and gives a full-width highlight).
// t must hold width+1 bytes.
static void make_title(char *t, const char *file, int width)
{
  int len = 0;
  while (file[len]) { ++len; }
  if (len > 4 && file[len - 4] == '.') { len -= 4; }
  if (len > width) { len = width; }
  int i = 0;
  for (; i < len;   ++i) { t[i] = (file[i] == '_') ? ' ' : file[i]; }
  for (; i < width; ++i) { t[i] = ' '; }
  t[width] = 0;
}

// blocks until a button is released, then pressed again
static void wait_buttons()
{
  while (*BUTTONS & BTN_ALL)    { }
  while (!(*BUTTONS & BTN_ALL)) { }
}

// draws the cover and the title bar in the framebuffer (no refresh)
static void show_cover(const char *img_path, const char *title)
{
  unsigned char *fb = (unsigned char*)display_framebuffer();
  int ok = 0;
  FL_FILE *f = fl_fopen(img_path,"rb");
  if (f != NULL) {
    ok = (fl_fread(fb,1,128*128,f) == 128*128);
    fl_fclose(f);
  }
  if (!ok) { // no (valid) cover: vertical gradient
    for (int i = 0; i < 128*128; ++i) { fb[i] = (unsigned char)((i >> 7) << 1); }
  }
  display_set_cursor(0,0);
  display_set_front_back_color(255,0);
  printf(" %s\n",title);
}

// ---------------------------------------------------------------------------
// Player: returns the track to play next, or -1 to go back to the menu
// ---------------------------------------------------------------------------

static int play(int idx)
{
  char path[PATH_LEN];
  char title[COLS + 1];
  int         next_track = wrap(idx + 1);
  int         prev_track = wrap(idx - 1);
  int         ret        = next_track;   // end of file => next track

  // silence while loading (also syncs with the audio buffers)
  clear_audio();
  *LEDS = 0;

  // cover: name from the table, or "<audio name>.img" if NULL
  if (tracks[idx].cover != NULL) {
    make_path(path,tracks[idx].cover,"");
  } else {
    make_path(path,tracks[idx].audio,".img");
  }
  make_title(title,tracks[idx].audio,COLS - 2);
  show_cover(path,title);

  // open the audio file (after the cover is closed: one file open at a time)
  make_path(path,tracks[idx].audio,"");
  FL_FILE *f = fl_fopen(path,"rb");
  if (f == NULL) {
    printf(" file not found\n");
  }
  // the only screen refresh: it is far too slow to be done while streaming,
  // it would starve the audio buffers
  display_refresh();
  if (f == NULL) {
    wait_buttons();
    return -1;
  }

  int paused = 0;
  int leds   = 1;
  int dir    = 0;
  int held   = *BUTTONS & BTN_ALL; // buttons already down do not count

  while (1) {
    // buttons, polled once per audio buffer (natural debounce)
    int now = *BUTTONS & BTN_ALL;
    int hit = now & ~held;
    held = now;
    if (hit & BTN_BACK) { ret = -1;         break; }
    if (hit & BTN_NEXT) { ret = next_track; break; }
    if (hit & BTN_PREV) { ret = prev_track; break; }
    if (hit & BTN_OK) {
      paused = !paused;
      if (paused) {
        clear_audio();
        *LEDS = LEDS_PAUSE;
      }
    }
    if (paused) {
      // no reading, but keep the pace of the audio buffers
      int *a = (int*)(*AUDIO);
      while (a == (int*)(*AUDIO)) { }
      continue;
    }
    // read directly in hardware buffer
    int *addr = (int*)(*AUDIO);
    // (use 512 bytes reads to avoid extra copies inside fat_io_lib)
    if (fl_fread(addr,1,512,f) < 512) { break; } // reached end of file
    // wait for buffer swap
    while (addr == (int*)(*AUDIO)) { }
    // light show!
    if (leds == 128 || leds == 1) { dir = 1-dir; }
    if (dir) {
      leds = leds << 1;
    } else {
      leds = leds >> 1;
    }
    *LEDS = leds;
  }

  fl_fclose(f);
  clear_audio();
  *LEDS = 0;
  return ret;
}

// ---------------------------------------------------------------------------
// Menu: returns the selected track
// ---------------------------------------------------------------------------

static int menu(int sel)
{
  int first = 0; // first visible track
  int pulse = 0;
  int held  = *BUTTONS & BTN_ALL;

  // wipe whatever was on screen (cover, messages)
  memset(display_framebuffer(),0x00,128*128);

  while (1) {
    // keep the selection inside the visible window
    if (sel < first)              { first = sel; }
    if (sel >= first + MENU_ROWS) { first = sel - MENU_ROWS + 1; }

    display_set_cursor(0,0);
    // pulsing header
    display_set_front_back_color((pulse+127)&255,pulse);
    pulse = (pulse + 7) & 255;
    printf("    ===== songs =====    \n\n");
    // list items
    for (int r = 0; r < MENU_ROWS; ++r) {
      int i = first + r;
      if (i >= N_TRACKS) { break; }
      char t[COLS + 1];
      // same row width for 1 and 2 digit indices
      make_title(t,tracks[i].audio,(i < 10) ? COLS - 4 : COLS - 5);
      if (i == sel) { // highlight selected
        display_set_front_back_color(0,255);
      } else {
        display_set_front_back_color(255,0);
      }
      printf("%d> %s\n",i,t);
    }
    display_refresh();

    // buttons: one move per press
    int now = *BUTTONS & BTN_ALL;
    int hit = now & ~held;
    held = now;
    if (hit & BTN_NEXT) { sel = wrap(sel + 1); }
    if (hit & BTN_PREV) { sel = wrap(sel - 1); }
    if (hit & BTN_OK)   { return sel; }
  }
}

// ---------------------------------------------------------------------------

void main()
{
  // turn LEDs off
  *LEDS = 0;
  // install putchar handler for printf
  f_putchar = display_putchar;
  // init screen
  oled_init();
  oled_fullscreen();
  oled_clear(0);
  memset(display_framebuffer(),0x00,128*128);
  display_set_cursor(0,0);
  display_set_front_back_color(255,0);
  printf("init ... ");
  display_refresh();

  // init sdcard (once)
  sdcard_init();
  // initialise File IO Library
  fl_init();
  // attach media access functions to library
  while (fl_attach_media(sdcard_readsector, sdcard_writesector) != FAT_INIT_OK) {
    // try again, we need this
  }
  printf("done.\n");
  display_refresh();

  int sel = 0;
  while (1) {
    sel = menu(sel);
    // play, then chain tracks until the user goes back to the menu
    int cur = sel;
    while (cur >= 0) {
      sel = cur;          // the menu reopens on the last played track
      cur = play(cur);
    }
  }
}