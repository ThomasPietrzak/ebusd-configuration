import "@ebusd/ebus-typespec";
import "../_templates.tsp";
import "../opdata_inc.tsp";
using Ebus;

// https://web.archive.org/web/20191122101418/http://ebus-wiki.org/lib/exe/fetch.php/ebus/spec_prot_7_v1_6_1_e.pdf

enum OperatingPhase {
  BurnerOff: 0x00,
  StandbyFanCheck: 0x01,
  PreIgnitionSpeedReached: 0x02,
  PreIgnitionCountdown: 0x03,
  IgnitionSpeedReached: 0x04,
  FlameFormationTime: 0x05,
  BurnerInOperation: 0x06,
  GasValveCheckV1: 0x07,
  GasValveCheckV2: 0x08,
  PostIgnitionPurge: 0x09,
}

enum OperationMode {
  BurnerOff: 0x00,
  NoAction: 0x01,
  DomesticHotWater: 0x55,
  HeatingMode: 0xAA,
  EmissionControl: 0xCC,
  InspectionFunction: 0xDD,
  ControllerStop: 0xEE,
  DHWWithHeating: 0xBB,
  ControllerStopStepMode: 0x44,
}

enum Action {
  NoAction: 0x00,
  SwitchOffBoilerPump: 0x01,
  SwitchOnBoilerPump: 0x02,
  SwitchOffVariableConsumer: 0x03,
  SwitchOnVariableConsumer: 0x04,
}

/**
 * QQZZPBSBNN
 *           13 1 2 3 4 5 6 7 8 910111213 
 * f1fe500a0d01067f422872667200078a0733
 * 70f1050709bb03e5020080ff50ff
 */


/** Process values of the heating controller unit. */
namespace weishaupt {
  /** Data from the heater. */
  @qq(0xf1)
  @zz(BROADCAST)
  @id(0x50, 0x0A)
  @passive
  model heater_data {
    /** Status1 byte (bitfield) */
    status1: Num.UCH; // M6

    /** Operating phase */
    @values(OperatingPhase)
    operating_phase: Num.UCH; // M7

    /** Status2 byte (bitfield) */
    status2: Num.UCH; // M8

    /** Status3 byte (bitfield) */
    status3: Num.UCH; // M9

    /** Load position */
    load_position: Num.UCH; // M10

    /** Flow temperature (°C, 0.5 steps) */
    flow_temperature: temp1; // D1C, M11

    /** Exhaust temperature (°C, 0.5 steps) */
    exhaust_temp: temp1; // D1C, M12

    /** Hot water temperature (°C, 0.5 steps) */
    hot_water_temperature: temp1; // D1C, M13

    /** Outside temperature (°C, signed, 1 step) */
    outdoors_temperature: temp2; // D2B, M14+M15

    /** Temperature trend (2 bytes, signed) */
    temp_trend: temp2; // D2B, M16+M17

    /** Flow setpoint temperature (°C) */
    desired_flow_temperature: Num.UCH; // M18
  }

  /** Command to the heater. */
  @qq(0x30)
  @zz(0xf1)
  @write(true)
  /* @ext(0x5, 0x7) */
  model heater_control1 is Opdata_inc.HcOperation;

  /** Command to the heater. */
  @qq(0x70)
  @zz(0xf1)
  @write(true)
  /* @ext(0x5, 0x7) */
  model heater_control2 is Opdata_inc.HcOperation;
}