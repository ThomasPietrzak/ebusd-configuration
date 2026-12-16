
import "@ebusd/ebus-typespec";
import "../_templates.tsp";
import "./_templates.tsp";

using Ebus;

namespace Weishaupt;

namespace HwcUser_inc {
  /** Domestic hot water setpoint (176) */
  @ext(0x13, 0x00, 0x02)
  model hwc_dhw_setpoint is RamRead<temp10>;

  /** Minimum domestic hot water temperature (177) */
  @ext(0x33, 0x01, 0x02)
  model hwc_dhw_min is RamRead<temp10>;
}
