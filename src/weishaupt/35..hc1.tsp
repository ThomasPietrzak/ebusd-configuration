import "@ebusd/ebus-typespec";
import "../_templates.tsp";
using Ebus;
using Ebus.Num;
using Ebus.Str;

/**
 * https://web.archive.org/web/20240418114915/https://ebus-wiki.org/doku.php/ebus/service50kromschroeder
 * 
 * QQZZPBSBNND1D2D3D4D5D6D7
 * 30505014071300361a130064
 */

/** Process values of the heating controller unit. */
namespace weishaupt {
  /** Data … */
  @zz(0x50)
  @id(0x50, 0x14)
  model InfoHC1 {
    // Status
    status: HEX;
    ign: IGN;

    /** Mixer setpoint temperature */
    hctempdesired: temp2;

    /** Room temperature */
    roomtemp: temp2;

    /** Hot water setpoint temperature */
    hwctempdesired: temp1;
  }
}