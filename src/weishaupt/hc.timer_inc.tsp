import "@ebusd/ebus-typespec";
import "../_templates.tsp";
import "./_templates.tsp";

using Ebus;

namespace Weishaupt;
namespace HcTimer_inc {

  // Heating program 1
  @ext(0x10, 0x14, 0x06)
  model hc_timer_hp1_monday is RamRead<three_timeslots>;
  @ext(0x20, 0x14, 0x06)
  model hc_timer_hp1_tuesday is RamRead<three_timeslots>;
  @ext(0x30, 0x14, 0x06)
  model hc_timer_hp1_wednesday is RamRead<three_timeslots>;
  @ext(0x40, 0x14, 0x06)
  model hc_timer_hp1_thursday is RamRead<three_timeslots>;
  @ext(0x50, 0x14, 0x06)
  model hc_timer_hp1_friday is RamRead<three_timeslots>;
  @ext(0x60, 0x14, 0x06)
  model hc_timer_hp1_saturday is RamRead<three_timeslots>;
  @ext(0x70, 0x14, 0x06)
  model hc_timer_hp1_sunday is RamRead<three_timeslots>;

  // Heating program 2
  @ext(0x10, 0x15, 0x06)
  model hc_timer_hp2_monday is RamRead<three_timeslots>;
  @ext(0x20, 0x15, 0x06)
  model hc_timer_hp2_tuesday is RamRead<three_timeslots>;
  @ext(0x30, 0x15, 0x06)
  model hc_timer_hp2_wednesday is RamRead<three_timeslots>;
  @ext(0x40, 0x15, 0x06)
  model hc_timer_hp2_thursday is RamRead<three_timeslots>;
  @ext(0x50, 0x15, 0x06)
  model hc_timer_hp2_friday is RamRead<three_timeslots>;
  @ext(0x60, 0x15, 0x06)
  model hc_timer_hp2_saturday is RamRead<three_timeslots>;
  @ext(0x70, 0x15, 0x06)
  model hc_timer_hp2_sunday is RamRead<three_timeslots>;

  // Heating program 3
  @ext(0x10, 0x16, 0x06)
  model hc_timer_hp3_monday is RamRead<three_timeslots>;
  @ext(0x20, 0x16, 0x06)
  model hc_timer_hp3_tuesday is RamRead<three_timeslots>;
  @ext(0x30, 0x16, 0x06)
  model hc_timer_hp3_wednesday is RamRead<three_timeslots>;
  @ext(0x40, 0x16, 0x06)
  model hc_timer_hp3_thursday is RamRead<three_timeslots>;
  @ext(0x50, 0x16, 0x06)
  model hc_timer_hp3_friday is RamRead<three_timeslots>;
  @ext(0x60, 0x16, 0x06)
  model hc_timer_hp3_saturday is RamRead<three_timeslots>;
  @ext(0x70, 0x16, 0x06)
  model hc_timer_hp3_sunday is RamRead<three_timeslots>;

}
