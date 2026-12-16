import "@ebusd/ebus-typespec";
import "../_templates.tsp";
import "./_templates.tsp";

using Ebus;

namespace Weishaupt;

namespace HwcTimercc_inc {
  // Circulation pump timer - Monday
  @ext(0x10, 0x1A, 0x06)
  model hwc_timercc_monday is RamRead<three_timeslots>;

  // Tuesday
  @ext(0x20, 0x1A, 0x06)
  model hwc_timercc_tuesday is RamRead<three_timeslots>;

  // Wednesday
  @ext(0x30, 0x1A, 0x06)
  model hwc_timercc_wednesday is RamRead<three_timeslots>;

  // Thursday
  @ext(0x40, 0x1A, 0x06)
  model hwc_timercc_thursday is RamRead<three_timeslots>;

  // Friday
  @ext(0x50, 0x1A, 0x06)
  model hwc_timercc_friday is RamRead<three_timeslots>;

  // Saturday
  @ext(0x60, 0x1A, 0x06)
  model hwc_timercc_saturday is RamRead<three_timeslots>;

  // Sunday
  @ext(0x70, 0x1A, 0x06)
  model hwc_timercc_sunday is RamRead<three_timeslots>;
}
