
import "@ebusd/ebus-typespec";
import "../_templates.tsp";
import "./_templates.tsp";

using Ebus;

namespace Weishaupt;

namespace HwcProcessValues_inc {
  /** Domestic hot water temperature setpoint */
  @ext(0x03, 0x00, 0x02)
  model hwc_dhw_set_value is RamRead<temp10>;

  /** Domestic hot water temperature */
  @ext(0x0E, 0x00, 0x02)
  model hwc_dhw_temperature is RamRead<temp10>;
}
