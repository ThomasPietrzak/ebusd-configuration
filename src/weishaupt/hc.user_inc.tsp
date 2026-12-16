
import "@ebusd/ebus-typespec";
import "../_templates.tsp";
import "./_templates.tsp";

using Ebus;

namespace Weishaupt;

namespace HcUser_inc {
  /** Normal temperature setpoint (171) */
  @ext(0x05, 0x00, 0x02)
  model hc_normal_set_temp is RamRead<temp10>;

  /** Reduced temperature setpoint (172) */
  @ext(0x08, 0x00, 0x02)
  model hc_reduced_set_temp is RamRead<temp10>;

  /** Room frost protection temperature (173) */
  @ext(0x14, 0x0A, 0x02)
  model hc_frost_protection is RamRead<temp10>;

  /** Summer/winter changeover temperature (174) */
  @ext(0x16, 0x01, 0x02)
  model hc_summer_winter_changeover_temp is RamRead<temp10>;

  /** Heating curve gradient (175) */
  @ext(0x0E, 0x01, 0x02)
  model hc_gradient is RamRead<gradient10>;
}
