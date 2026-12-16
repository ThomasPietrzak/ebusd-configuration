/*
 * WCM-FS / central heating controller
 * Master: 0xF1
 * Slave: 0xF6
 */
import "@ebusd/ebus-typespec";
import "../_templates.tsp";
import "../opdata_inc.tsp";

using Ebus;

namespace Weishaupt;

// https://web.archive.org/web/20191122101418/http://ebus-wiki.org/lib/exe/fetch.php/ebus/spec_prot_7_v1_6_1_e.pdf

/** Burner operating phases. */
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

// /** Heater operating modes. */
// enum OperationMode {
//   BurnerOff: 0x00,
//   NoAction: 0x01,
//   DomesticHotWater: 0x55,
//   HeatingMode: 0xAA,
//   EmissionControl: 0xCC,
//   InspectionFunction: 0xDD,
//   ControllerStop: 0xEE,
//   DHWWithHeating: 0xBB,
//   ControllerStopStepMode: 0x44,
// }

// /** Auxiliary actions requested by the controller. */
// enum Action {
//   NoAction: 0x00,
//   SwitchOffBoilerPump: 0x01,
//   SwitchOnBoilerPump: 0x02,
//   SwitchOffVariableConsumer: 0x03,
//   SwitchOnVariableConsumer: 0x04,
// }

/**
 * Observed frames:
 *
 * QQZZPBSBNN
 * f1fe500a0d01067f422872667200078a0733
 * 70f1050709bb03e5020080ff50ff
 */
/** Process values and commands of the heater. */
namespace fs {
  /** Heater process data broadcast. */
  @qq(0xf1)
  @zz(BROADCAST)
  @id(MF, 0x0A)
  @passive
  model heating_status {
    /** Status byte 1 (bit field).
     * doc Joker:
     * Bit 0 : ?
     * Bit 1 : 0 = Summer, 1 = Winter
     * Bit 2 : ?
     * Bit 3 : ?
     * Bit 4 : ?
     * Bit 5 : ?
     * Bit 6 : ?
     * Bit 7 : ?
     */
    status1: Num.UCH;

    /** Burner operating phase. */
    @values(OperatingPhase)
    operating_phase: Num.UCH;

    /** Status byte 2 (bit field).
     * doc Joker:
     * Bit 0 : ?
     * Bit 1 : ?
     * Bit 2 : ?
     * Bit 3 : Flamme : 0 = éteinte, 1 = allumée
     * Bit 4 : Vanne gaz 1 : 0 = fermée, 1 = ouverte
     * Bit 5 : Vanne gaz 2 : 0 = fermée, 1 = ouverte
     * Bit 6 : Pompe : 0 = arrêtée, 1 = en marche
     * Bit 7 : Défaut : 0 = aucun défaut, 1 = défaut
     */
    status2_bit0: Num.BI0;

    status2_bit1: Num.BI1;
    status2_bit2: Num.BI2;
    flame: Num.BI3; // Flamme : 0 = éteinte, 1 = allumée
    gas_valve_1: Num.BI4; // Vanne gaz 1 : 0 = fermée, 1 = ouverte
    gas_valve_2: Num.BI5; // Vanne gaz 2 : 0 = fermée, 1 = ouverte
    boiler_pump: Num.BI6; // Pompe : 0 = arrêtée, 1 = en marche
    boiler_fault: Num.BI7;

    /** Status byte 3 (bit field).
     * doc Joker:
     * Bit 0 : ?
     * Bit 1 : Fonctionnement : 0 = été, 1 = hiver
     * Bit 2 : ?
     * Bit 3 : ?
     * Bit 4 : ?
     * Bit 5 : ?
     * Bit 6 : ?
     * Bit 7 : ?
     */
    status3_bit0: Num.BI0;

    status3_bit1: Num.BI1;
    status3_bit2: Num.BI2;
    status3_bit3: Num.BI3;
    status3_bit4: Num.BI4;
    status3_bit5: Num.BI5;
    boiler_operation: Num.BI6;
    status3_bit7: Num.BI7;

    /** Burner load position. */
    load_position: Num.UCH;

    /** Boiler flow temperature. */
    flow_temperature: temp1;

    /** Exhaust gas temperature. */
    exhaust_temperature: temp1;

    /** Domestic hot water temperature. */
    hot_water_temperature: temp1;

    /** Outside temperature. */
    outside_temperature: temp2;

    /** Temperature trend value. */
    temperature_trend: temp2;

    /** Desired flow temperature. */
    desired_flow_temperature: temp0;
  }

  /** Heater process data unicast response to controller 0x30. */
  @qq(0xf1)
  @zz(0x30)
  @id(MF, 0x0A)
  @passive
  model heating_status_to_30 {
    status1: Num.UCH;

    @values(OperatingPhase)
    operating_phase: Num.UCH;

    status2_bit0: Num.BI0;
    status2_bit1: Num.BI1;
    status2_bit2: Num.BI2;
    flame: Num.BI3;
    gas_valve_1: Num.BI4;
    gas_valve_2: Num.BI5;
    boiler_pump: Num.BI6;
    boiler_fault: Num.BI7;
    status3_bit0: Num.BI0;
    status3_bit1: Num.BI1;
    status3_bit2: Num.BI2;
    status3_bit3: Num.BI3;
    status3_bit4: Num.BI4;
    status3_bit5: Num.BI5;
    boiler_operation: Num.BI6;
    status3_bit7: Num.BI7;
    load_position: Num.UCH;
    flow_temperature: temp1;
    exhaust_temperature: temp1;
    hot_water_temperature: temp1;
    outside_temperature: temp2;
    temperature_trend: temp2;
    desired_flow_temperature: temp0;
  }

  /** Test request 0x5009 from heating controller 0x30 to boiler 0xF1. */
  @qq(0x30)
  @zz(0xf1)
  @id(MF, 0x09)
  @write(true)
  model heating_status_request {
    request: Num.UCH;
  }

  /**
   * Heating control command.
   */
  @qq(0x30)
  @zz(0xf1)
  @write(true)
  model heating_control is Opdata_inc.HcOperation;

  @zz(0x08)
  namespace hc {
    @write(true)
    model Operation is Opdata_inc.HcOperation;

    @write(true)
    model RcTarget is Opdata_inc.RcTarget;
  }
}
