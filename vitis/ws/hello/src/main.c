#include "xil_printf.h"
#include "xil_io.h"
#include "xparameters.h"
#include "sleep.h"
#include <math.h>
#include "xtime_l.h"
#include <stdint.h>

#define BASE    XPAR_AXIL_REGS_0_BASEADDR
#define CTRL    (BASE + 0x00)
#define STATUS  (BASE + 0x00)
#define TRIALS  (BASE + 0x08)
#define OVER    (BASE + 0x0C)
#define ID      (BASE +0x1C)
#define RUN 0x1u
#define REQ 0x2u

static uint32_t ctrl = 0;


#define LED_REG_ADDR  (XPAR_AXIL_REGS_0_BASEADDR + 0x04)
static void snapshot(u32 *trials, u32 *over){
    ctrl ^= REQ;
    Xil_Out32(CTRL, ctrl);
    while (((Xil_In32(STATUS) & 1u) << 1) != (ctrl & REQ)){
    }
    *trials = Xil_In32(TRIALS);
    *over = Xil_In32(OVER);
}

static void scalar_print( double x){
    const char *sign = (x < 0) ? "-" : "";
    if (x<0) x = -x;
    u64 f = (u64) (x * 1000000.0 + 0.5);
    xil_printf("%s%u.%06u", sign, (u32) (f / 1000000u), (u32)(f % 1000000u));
}
int main(void)
{
    u32 t0, o0, t1, o1;
    u32 s = 0;
    double n = 0, sum = 0, sumsq = 0;
    
    XTime next, now;
    ctrl = 0;


    Xil_Out32(CTRL,ctrl); //hold in reset
    usleep(3000); //hold reset for 3ms
    ctrl = RUN;
    Xil_Out32(CTRL, ctrl); //set run = 1

    snapshot(&t0,&o0);
        
    XTime_GetTime(&next);

    while (1){
        next += COUNTS_PER_SECOND;
        do XTime_GetTime(&now);
        while (now < next);
        snapshot(&t1, &o1);

        //this second calculations
        u32 dt = t1-t0;
        u32 dov = o1-o0;
        t0 = t1;
        o0 = o1;
        double pk = (dt > 0) ? 4.0 * (double)(dt - dov)/dt : 0;
        double p = (t1 > 0) ? (double)(t1-o1)/(double)t1 : 0.0;
        double pi = 4.0 * p;
        double sigma = (t1 > 0) ? 4.0 * sqrt(p * (1.0 - p)/(double)t1) : 0.0;

        //all trials so far    
        n += 1;
        sum += pk;
        sum += pk * pk;
        double mean = sum/n;
        double sd = (n>1) ? sqrt((sumsq - n * mean * mean) / (n-1)) : 0;

        xil_printf("%u s trials %u over %u pi ", s, t1, o1);
        scalar_print(pi);
        xil_printf("+-");
        scalar_print(sigma);
        xil_printf(" 1s ");
        scalar_print(pk);
        xil_printf(" mean ");
        scalar_print(mean);
        xil_printf(" sd ");
        xil_printf("\r\n");
    }   


    //xil_printf("Blinking LED\r\n");

    //while (1) {
        //Xil_Out32(LED_REG_ADDR, 0x1);
        //usleep(500000);
        //Xil_Out32(LED_REG_ADDR, 0x0);
        //usleep(500000);
    //}

    return 0;
}
