import "@ebusd/ebus-typespec";
import "../_templates.tsp";
using Ebus;
using Ebus.Num;
using Ebus.Dtm;
using Ebus.Str;
namespace Weishaupt;
alias MF = 0x50; // For some reason, Weishaupt uses Ebus.Id.Values_manufacturers.Kromschröder telegrams

@base(0x09, 0x00)
model r_ram {}

/** Generic WRSol RAM read response */
@inherit(r_ram)
model RamRead<T> {
  value: T;
}

@base(0x09, 0x02)
model r_eeprom {}

/** Generic WRSol RAM read response */
@inherit(r_eeprom)
model EepromRead<T> {
  value: T;
}

@base(0x50, 0x00)
model r_systemheatcontrol {}

/** Generic system heat control response */
@inherit(r_systemheatcontrol)
model SystemHeatControl<T> {
  value: T;
}

/** Big-endian temperature with 1/256 °C resolution */
@unit("°C")
@divisor(256)
scalar temp2be extends SIR;

/** temperature */
@unit("°C")
scalar temp1b extends D1B;

/** temperature /10 */
@unit("°C")
@divisor(10)
scalar temp10 extends SIN;

/** Energy in kWh */
@unit("kWh")
scalar energy_kwh extends UIN;

/** Energy in MWh, resolution 0.1 */
@unit("MWh")
@divisor(10)
scalar energy_mwh10 extends UIN;

@unit("bar")
scalar pressure_bar extends D2B;

/** Heating curve gradient, signed 16-bit, resolution 0.1 */
@divisor(10)
scalar gradient10 extends SIN;

/** Percentage */
enum percent_values {
  off: 0x8000, // hypothesis
}

@unit("%")
@values(percent_values)
scalar percent3 extends UIN;

@unit("%")
@divisor(10)
@maxValue(100.0)
scalar percent10 extends UIN;

/** Day 1 byte */
enum day_values {
  off: 0x0000,
}

@values(day_values)
scalar day extends UIN;

/** Month 2 bytes */
enum month_values {
  off: 0x0000,
  january: 0x0001,
  february: 0x0002,
  march: 0x0003,
  april: 0x0004,
  may: 0x0005,
  june: 0x0006,
  july: 0x0007,
  august: 0x0008,
  september: 0x0009,
  october: 0x000A,
  november: 0x000B,
  december: 0x000C,
}

@values(month_values)
scalar month extends UIN;

/** Year 2 bytes */
enum year_values {
  off: 0x0000,
}

@values(year_values)
scalar year extends UIN;

/** Date: 6 bytes */
model date {
  day: day;
  month: month;
  year: year;
}

/** Hours */
@unit("h")
scalar hours extends UIN;

/** Minutes */
@unit("min")
scalar minutes extends UIN;

/** Seconds */
@unit("s")
scalar seconds extends UIN;

/** Holiday temperature mode */
enum temp_reduced_values {
  frost_protection: 0x0000,
  reduced_temperature: 0x0001,
}

@values(temp_reduced_values)
scalar temp_reduced extends UIN;

enum hc_program_switch_values {
  standby: 0x0001,
  normal_temperature: 0x0003,
  reduced_temperature: 0x0004,
  summer: 0x0005,
  program_1: 0x000B,
  program_2: 0x000C,
  program_3: 0x000D,
}

@values(hc_program_switch_values)
scalar hc_program_switch extends UIN;

enum onoff_values {
  off: 0x0000,
  on: 0x0001,
}

@values(onoff_values)
scalar onoff extends UIN;

/** Pump speed variation values */
enum speed_variation_values {
  operating_level: 0x0000,
  characteristic_curve: 0x0001,
}

@values(speed_variation_values)
scalar speed_variation extends UIN;

/** Domestic hot water operation values */
enum dhw_operation_values {
  priority: 0x0000,
  sliding: 0x0001,
  parallel: 0x0002,
}

@values(dhw_operation_values)
scalar dhw_operation extends UIN;

/** Floor drying function values */
enum floor_drying_values {
  off: 0x0000,
  functional_heating: 0x0001,
  covering_heating: 0x0002,
  functional_and_covering_heating: 0x0003,
  unavailable: 0x8000,
}

@values(floor_drying_values)
scalar floor_drying extends UIN;

/** 3 time slots */
model three_timeslots {
  end_1: TTQ;
  start_1: TTQ;
  end_2: TTQ;
  start_2: TTQ;
  end_3: TTQ;
  start_3: TTQ;
}

/** Domestic hot water operating mode */
enum dhw_mode_values {
  dhw_program: 0x0000,
  twenty_four_day: 0x0001,
  dhw_before_heat: 0x0002,
  unavailable: 0x8000,
}

@values(dhw_mode_values)
scalar dhw_mode extends UIN;

/** Legionella prevention function */
enum legionella_day_values {
  off: 0x0000,
}

@values(legionella_day_values)
scalar legionella_day extends UIN;

/** Domestic hot water tank construction type */
enum construction_type_values {
  heavy: 0x0000,
  light: 0x0001,
}

@values(construction_type_values)
scalar construction_type extends UIN;

/** System heat control response: one skipped byte followed by a value */
model SystemValue {
  skip: IGN;
  value: temp0;
}

/** Heating circuit status response */
model SystemStatus {
  skip: IGN;
  time_since_last_command: BI0_6;
  release_dhw: BI6;
  release_hc: BI7;
}
