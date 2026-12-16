
import "@ebusd/ebus-typespec";
import "../_templates.tsp";
import "./_templates.tsp";

using Ebus;

namespace Weishaupt;

namespace HcUserHoliday_inc {
  /** Holiday start date (181), day and month */
  @ext(0x1B, 0x01, 0x06)
  model hc_holiday_start is RamRead<date>;

  /** Holiday end date (182), day and month */
  @ext(0x1E, 0x01, 0x06)
  model hc_holiday_end is RamRead<date>;

  /** Holiday temperature (183) */
  @ext(0x2D, 0x01, 0x02)
  model hc_holiday_temp is RamRead<temp_reduced>;
}
