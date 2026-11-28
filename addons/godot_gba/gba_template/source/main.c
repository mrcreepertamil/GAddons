#include <gba.h>

int main(void)
{
    volatile u16 *vram = (volatile u16 *)VRAM;

    REG_DISPCNT = MODE_3 | BG2_ENABLE;

    /* Draw a simple colour gradient so a successful ROM is easy to spot. */
    for (int y = 0; y < SCREEN_HEIGHT; y++)
    {
        for (int x = 0; x < SCREEN_WIDTH; x++)
        {
            const u16 red = (u16)(x * 31 / SCREEN_WIDTH);
            const u16 green = (u16)(y * 31 / SCREEN_HEIGHT);
            vram[y * SCREEN_WIDTH + x] = RGB5(red, green, 20);
        }
    }

    while (1)
    {
        /* Keep the demo running on the GBA. */
    }

    return 0;
}
