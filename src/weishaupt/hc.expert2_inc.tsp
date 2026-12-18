
import "@ebusd/ebus-typespec";
import "../_templates.tsp";
import "./_templates.tsp";

using Ebus;

namespace Weishaupt;

namespace HcExpert2_inc {
  /** Boiler/mixer temperature increase (355) */
  @ext(0x11, 0x01, 0x02)
  model hc_boiler_mk_increase is RamRead<temp10>;

  /** Maximum mixer runtime (356) */
  @ext(0x2B, 0x00, 0x02)
  model hc_max_mixer_runtime is RamRead<seconds>;

  /** Pump speed variation (357) */
  @ext(0x31, 0x01, 0x02)
  model hc_speed_variation is RamRead<speed_variation>;

  /** Maximum pump speed (358) */
  @ext(0x2F, 0x01, 0x02)
  model hc_max_pump_speed is RamRead<percent3>;

  /** Minimum pump speed (359) */
  @ext(0x30, 0x01, 0x02)
  model hc_min_pump_speed is RamRead<percent3>;

  /** Domestic hot water operation (360) */
  @ext(0x37, 0x01, 0x02)
  model hc_dhw_operation is RamRead<dhw_operation>;

  /** Floor drying function (381) */
  @ext(0x1A, 0x01, 0x02)
  model hc_floor_drying_function is RamRead<floor_drying>;

  /** Floor drying day (382) */
  @ext(0x12, 0x0A, 0x02)
  model hc_floor_drying_day is RamRead<day>;

  /** Floor drying temperature (383) */
  @ext(0x13, 0x0A, 0x02)
  model hc_floor_drying_temperature is RamRead<temp1b>;
}
