
import "@ebusd/ebus-typespec";
import "../_templates.tsp";
import "./_templates.tsp";

using Ebus;

namespace Weishaupt;

namespace HwcTimer_inc {
  /** Monday hot water time program (151) */
  @ext(0x10, 0x17, 0x06)
  model hwc_dhw_timer_monday is RamRead<three_timeslots>;

  /** Tuesday hot water time program (152) */
  @ext(0x20, 0x17, 0x06)
  model hwc_dhw_timer_tuesday is RamRead<three_timeslots>;

  /** Wednesday hot water time program (153) */
  @ext(0x30, 0x17, 0x06)
  model hwc_dhw_timer_wednesday is RamRead<three_timeslots>;

  /** Thursday hot water time program (154) */
  @ext(0x40, 0x17, 0x06)
  model hwc_dhw_timer_thursday is RamRead<three_timeslots>;

  /** Friday hot water time program (155) */
  @ext(0x50, 0x17, 0x06)
  model hwc_dhw_timer_friday is RamRead<three_timeslots>;

  /** Saturday hot water time program (156) */
  @ext(0x60, 0x17, 0x06)
  model hwc_dhw_timer_saturday is RamRead<three_timeslots>;

  /** Sunday hot water time program (157) */
  @ext(0x70, 0x17, 0x06)
  model hwc_dhw_timer_sunday is RamRead<three_timeslots>;
}
