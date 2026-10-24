import "@ebusd/ebus-typespec";
import "../_templates.tsp";
using Ebus;
using Ebus.Num;
using Ebus.Str;

/**
 * Examples:
 * QQZZPBSBNN
 * 705150140703002bcd130050 / 0900013329009c049610
 * 705150140703002c4d130050 / 090001002a009c049610 
 * amb: 19,8° 13CC (x256) 130C (x16)
 * chaudiere 46°
 * départ 42,7° 2AB3 (x256) 43,2
 * tampon 50° 32 (x1) 64 (x2) 52
 * ext 7°
 * max ext 7°
 * min ext 7°
 * ec san 59,0°
 * 
 * AAAA : tampon x256
 *                                  AAAA 
 * 705150140703002c4d130050	/	090001332b009c049610
 * 
 *  * amb: 20,0
 * chaudiere 58°
 * départ 42,7°
 * départ2 42,7°
 * tampon 52
 * ext 7°
 * max ext 7°
 * min ext 7°
 * ec san 59,0°
 * AAAA : tampon x256
 *                                  AAAA 
 * 705150140703002c4d140050 / 090001e62a009c049610
 * 
 */
/** Process values of the heating controller unit. */
namespace weishaupt {
  /** Data … */
  @zz(0x51)
  @id(0x50, 0x14)
  model InfoHC2 {
    fields1: UCH;
    status: HEX;
    FlowTemperature: temp2;
    fields5: UCH;
    fields6: UCH;
    fields7: UCH;
    fields8: UCH;
    fields9: UCH;
  }
}