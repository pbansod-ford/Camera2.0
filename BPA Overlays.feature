# SPSS Section 3.4	Base Park Aid Signal Interface
# SPSS Section 3.4.1	Park Distance Control (PDC) Signal list – Received by Infotainment ECU (from PAM)

Feature: IVISystem Processing of Park Distance Control (PDC) Sensor Signals
  As the IVISystem,
  I need to accurately receive and interpret Park Distance Control (PDC) sensor signals from various locations (front, rear, side)
  And update the corresponding display elements to provide visual feedback to the user regarding detected obstacles.

  Background:
   Scenario Outline: Infotainment processes <RearSensorLocation> PDC signal <SignalName> with <SignalStateMeaning> state and updates <AffectedDisplayPositions>
    # This scenario covers PDC signals from Rear Left/Right Corner/Center sensors
    # which use a state encoding where $1-$F map to Zone_1 through Zone_15 and update the display positions
    #SPSS Requirement Covers:CAMERA-FUR-REQ-130453/C, CAMERA-FUR-REQ-131031/B, CAMERA-FUR-REQ-131032/B, CAMERA-FUR-REQ-131033/C
    Given the IVISystem is operational 
    And the IVISystem is configured with PDC HMI ("Config Bit = DE07, Byte = 1, Bit = 7") 
    And the Park Distance Control (PDC) functionality is active
    When the IVISystem receives the  PDC Signal "<SignalName>" for "<RearSensorLocation>"  with a value of "<SignalStateHex>" (representing "<SignalStateMeaning>")
    Then the IVISystem shall update the PDC Rear graphic display at "<AffectedDisplayPositions>" accordingly
  
    Examples:
      | SignalName               | RearSensorLocation   | SignalStateHex | SignalStateMeaning | AffectedDisplayPositions                                    |
      | PrkAidSnsRlCrnr_D_Stat   | Rear Left Corner     | $0             | Off                | RPA_OL_1, RPA_OL_2, RPA_OL_3, OUTLINE                       |
      | PrkAidSnsRlCrnr_D_Stat   | Rear Left Corner     | $1             | Zone_1             | RPA_OL_1, RPA_OL_2, RPA_OL_3, OUTLINE                       |
      | PrkAidSnsRlCrnr_D_Stat   | Rear Left Corner     | $2             | Zone_2             | RPA_OL_1, RPA_OL_2, RPA_OL_3, OUTLINE                       |
      | PrkAidSnsRlCrnr_D_Stat   | Rear Left Corner     | $3             | Zone_3             | RPA_OL_1, RPA_OL_2, RPA_OL_3, OUTLINE                       |
      | PrkAidSnsRlCrnr_D_Stat   | Rear Left Corner     | $4             | Zone_4             | RPA_OL_1, RPA_OL_2, RPA_OL_3, OUTLINE                       |
      | PrkAidSnsRlCrnr_D_Stat   | Rear Left Corner     | $5             | Zone_5             | RPA_OL_1, RPA_OL_2, RPA_OL_3, OUTLINE                       |
      | PrkAidSnsRlCrnr_D_Stat   | Rear Left Corner     | $6             | Zone_6             | RPA_OL_1, RPA_OL_2, RPA_OL_3, OUTLINE                       |
      | PrkAidSnsRlCrnr_D_Stat   | Rear Left Corner     | $7             | Zone_7             | RPA_OL_1, RPA_OL_2, RPA_OL_3, OUTLINE                       |
      | PrkAidSnsRlCrnr_D_Stat   | Rear Left Corner     | $8             | Zone_8             | RPA_OL_1, RPA_OL_2, RPA_OL_3, OUTLINE                       |
      | PrkAidSnsRlCrnr_D_Stat   | Rear Left Corner     | $9             | Zone_9             | RPA_OL_1, RPA_OL_2, RPA_OL_3, OUTLINE                       |
      | PrkAidSnsRlCrnr_D_Stat   | Rear Left Corner     | $A             | Zone_10            | RPA_OL_1, RPA_OL_2, RPA_OL_3, OUTLINE                       |
      | PrkAidSnsRlCrnr_D_Stat   | Rear Left Corner     | $B             | Zone_11            | RPA_OL_1, RPA_OL_2, RPA_OL_3, OUTLINE                       |
      | PrkAidSnsRlCrnr_D_Stat   | Rear Left Corner     | $C             | Zone_12            | RPA_OL_1, RPA_OL_2, RPA_OL_3, OUTLINE                       |
      | PrkAidSnsRlCrnr_D_Stat   | Rear Left Corner     | $D             | Zone_13            | RPA_OL_1, RPA_OL_2, RPA_OL_3, OUTLINE                       |
      | PrkAidSnsRlCrnr_D_Stat   | Rear Left Corner     | $E             | Zone_14            | RPA_OL_1, RPA_OL_2, RPA_OL_3, OUTLINE                       |
      | PrkAidSnsRlCrnr_D_Stat   | Rear Left Corner     | $F             | Zone_15            | RPA_OL_1, RPA_OL_2, RPA_OL_3, OUTLINE                       |
      | PrkAidSnsRrCrnr_D_Stat   | Rear Right Corner    | $0             | Off                | RPA_OR_1, RPA_OR_2, RPA_OR_3, OUTLINE                       |
      | PrkAidSnsRrCrnr_D_Stat   | Rear Right Corner    | $1             | Zone_1             | RPA_OR_1, RPA_OR_2, RPA_OR_3, OUTLINE                       |
      | PrkAidSnsRrCrnr_D_Stat   | Rear Right Corner    | $2             | Zone_2             | RPA_OR_1, RPA_OR_2, RPA_OR_3, OUTLINE                       |
      | PrkAidSnsRrCrnr_D_Stat   | Rear Right Corner    | $3             | Zone_3             | RPA_OR_1, RPA_OR_2, RPA_OR_3, OUTLINE                       |
      | PrkAidSnsRrCrnr_D_Stat   | Rear Right Corner    | $4             | Zone_4             | RPA_OR_1, RPA_OR_2, RPA_OR_3, OUTLINE                       |
      | PrkAidSnsRrCrnr_D_Stat   | Rear Right Corner    | $5             | Zone_5             | RPA_OR_1, RPA_OR_2, RPA_OR_3, OUTLINE                       |
      | PrkAidSnsRrCrnr_D_Stat   | Rear Right Corner    | $6             | Zone_6             | RPA_OR_1, RPA_OR_2, RPA_OR_3, OUTLINE                       |
      | PrkAidSnsRrCrnr_D_Stat   | Rear Right Corner    | $7             | Zone_7             | RPA_OR_1, RPA_OR_2, RPA_OR_3, OUTLINE                       |
      | PrkAidSnsRrCrnr_D_Stat   | Rear Right Corner    | $8             | Zone_8             | RPA_OR_1, RPA_OR_2, RPA_OR_3, OUTLINE                       |
      | PrkAidSnsRrCrnr_D_Stat   | Rear Right Corner    | $9             | Zone_9             | RPA_OR_1, RPA_OR_2, RPA_OR_3, OUTLINE                       |
      | PrkAidSnsRrCrnr_D_Stat   | Rear Right Corner    | $A             | Zone_10            | RPA_OR_1, RPA_OR_2, RPA_OR_3, OUTLINE                       |
      | PrkAidSnsRrCrnr_D_Stat   | Rear Right Corner    | $B             | Zone_11            | RPA_OR_1, RPA_OR_2, RPA_OR_3, OUTLINE                       |
      | PrkAidSnsRrCrnr_D_Stat   | Rear Right Corner    | $C             | Zone_12            | RPA_OR_1, RPA_OR_2, RPA_OR_3, OUTLINE                       |
      | PrkAidSnsRrCrnr_D_Stat   | Rear Right Corner    | $D             | Zone_13            | RPA_OR_1, RPA_OR_2, RPA_OR_3, OUTLINE                       |
      | PrkAidSnsRrCrnr_D_Stat   | Rear Right Corner    | $E             | Zone_14            | RPA_OR_1, RPA_OR_2, RPA_OR_3, OUTLINE                       |
      | PrkAidSnsRrCrnr_D_Stat   | Rear Right Corner    | $F             | Zone_15            | RPA_OR_1, RPA_OR_2, RPA_OR_3, OUTLINE                       |
      | PrkAidSnsRlCntr_D_Stat   | Rear Left Center     | $0             | Off                | RPA_IL_1, RPA_IL_2, RPA_IL_3, RPA_IL_4, RPA_IL_5, RPA_IL_6, OUTLINE |
      | PrkAidSnsRlCntr_D_Stat   | Rear Left Center     | $1             | Zone_1             | RPA_IL_1, RPA_IL_2, RPA_IL_3, RPA_IL_4, RPA_IL_5, RPA_IL_6, OUTLINE |
      | PrkAidSnsRlCntr_D_Stat   | Rear Left Center     | $2             | Zone_2             | RPA_IL_1, RPA_IL_2, RPA_IL_3, RPA_IL_4, RPA_IL_5, RPA_IL_6, OUTLINE |
      | PrkAidSnsRlCntr_D_Stat   | Rear Left Center     | $3             | Zone_3             | RPA_IL_1, RPA_IL_2, RPA_IL_3, RPA_IL_4, RPA_IL_5, RPA_IL_6, OUTLINE |
      | PrkAidSnsRlCntr_D_Stat   | Rear Left Center     | $4             | Zone_4             | RPA_IL_1, RPA_IL_2, RPA_IL_3, RPA_IL_4, RPA_IL_5, RPA_IL_6, OUTLINE |
      | PrkAidSnsRlCntr_D_Stat   | Rear Left Center     | $5             | Zone_5             | RPA_IL_1, RPA_IL_2, RPA_IL_3, RPA_IL_4, RPA_IL_5, RPA_IL_6, OUTLINE |
      | PrkAidSnsRlCntr_D_Stat   | Rear Left Center     | $6             | Zone_6             | RPA_IL_1, RPA_IL_2, RPA_IL_3, RPA_IL_4, RPA_IL_5, RPA_IL_6, OUTLINE |
      | PrkAidSnsRlCntr_D_Stat   | Rear Left Center     | $7             | Zone_7             | RPA_IL_1, RPA_IL_2, RPA_IL_3, RPA_IL_4, RPA_IL_5, RPA_IL_6, OUTLINE |
      | PrkAidSnsRlCntr_D_Stat   | Rear Left Center     | $8             | Zone_8             | RPA_IL_1, RPA_IL_2, RPA_IL_3, RPA_IL_4, RPA_IL_5, RPA_IL_6, OUTLINE |
      | PrkAidSnsRlCntr_D_Stat   | Rear Left Center     | $9             | Zone_9             | RPA_IL_1, RPA_IL_2, RPA_IL_3, RPA_IL_4, RPA_IL_5, RPA_IL_6, OUTLINE |
      | PrkAidSnsRlCntr_D_Stat   | Rear Left Center     | $A             | Zone_10            | RPA_IL_1, RPA_IL_2, RPA_IL_3, RPA_IL_4, RPA_IL_5, RPA_IL_6, OUTLINE |
      | PrkAidSnsRlCntr_D_Stat   | Rear Left Center     | $B             | Zone_11            | RPA_IL_1, RPA_IL_2, RPA_IL_3, RPA_IL_4, RPA_IL_5, RPA_IL_6, OUTLINE |
      | PrkAidSnsRlCntr_D_Stat   | Rear Left Center     | $C             | Zone_12            | RPA_IL_1, RPA_IL_2, RPA_IL_3, RPA_IL_4, RPA_IL_5, RPA_IL_6, OUTLINE |
      | PrkAidSnsRlCntr_D_Stat   | Rear Left Center     | $D             | Zone_13            | RPA_IL_1, RPA_IL_2, RPA_IL_3, RPA_IL_4, RPA_IL_5, RPA_IL_6, OUTLINE |
      | PrkAidSnsRlCntr_D_Stat   | Rear Left Center     | $E             | Zone_14            | RPA_IL_1, RPA_IL_2, RPA_IL_3, RPA_IL_4, RPA_IL_5, RPA_IL_6, OUTLINE |
      | PrkAidSnsRlCntr_D_Stat   | Rear Left Center     | $F             | Zone_15            | RPA_IL_1, RPA_IL_2, RPA_IL_3, RPA_IL_4, RPA_IL_5, RPA_IL_6, OUTLINE |
      | PrkAidSnsRrCntr_D_Stat   | Rear Right Center    | $0             | Off                | RPA_IR_1, RPA_IR_2, RPA_IR_3, RPA_IR_4, RPA_IR_5, RPA_IR_6, OUTLINE |
      | PrkAidSnsRrCntr_D_Stat   | Rear Right Center    | $1             | Zone_1             | RPA_IR_1, RPA_IR_2, RPA_IR_3, RPA_IR_4, RPA_IR_5, RPA_IR_6, OUTLINE |
      | PrkAidSnsRrCntr_D_Stat   | Rear Right Center    | $2             | Zone_2             | RPA_IR_1, RPA_IR_2, RPA_IR_3, RPA_IR_4, RPA_IR_5, RPA_IR_6, OUTLINE |
      | PrkAidSnsRrCntr_D_Stat   | Rear Right Center    | $3             | Zone_3             | RPA_IR_1, RPA_IR_2, RPA_IR_3, RPA_IR_4, RPA_IR_5, RPA_IR_6, OUTLINE |
      | PrkAidSnsRrCntr_D_Stat   | Rear Right Center    | $4             | Zone_4             | RPA_IR_1, RPA_IR_2, RPA_IR_3, RPA_IR_4, RPA_IR_5, RPA_IR_6, OUTLINE |
      | PrkAidSnsRrCntr_D_Stat   | Rear Right Center    | $5             | Zone_5             | RPA_IR_1, RPA_IR_2, RPA_IR_3, RPA_IR_4, RPA_IR_5, RPA_IR_6, OUTLINE |
      | PrkAidSnsRrCntr_D_Stat   | Rear Right Center    | $6             | Zone_6             | RPA_IR_1, RPA_IR_2, RPA_IR_3, RPA_IR_4, RPA_IR_5, RPA_IR_6, OUTLINE |
      | PrkAidSnsRrCntr_D_Stat   | Rear Right Center    | $7             | Zone_7             | RPA_IR_1, RPA_IR_2, RPA_IR_3, RPA_IR_4, RPA_IR_5, RPA_IR_6, OUTLINE |
      | PrkAidSnsRrCntr_D_Stat   | Rear Right Center    | $8             | Zone_8             | RPA_IR_1, RPA_IR_2, RPA_IR_3, RPA_IR_4, RPA_IR_5, RPA_IR_6, OUTLINE |
      | PrkAidSnsRrCntr_D_Stat   | Rear Right Center    | $9             | Zone_9             | RPA_IR_1, RPA_IR_2, RPA_IR_3, RPA_IR_4, RPA_IR_5, RPA_IR_6, OUTLINE |
      | PrkAidSnsRrCntr_D_Stat   | Rear Right Center    | $A             | Zone_10            | RPA_IR_1, RPA_IR_2, RPA_IR_3, RPA_IR_4, RPA_IR_5, RPA_IR_6, OUTLINE |
      | PrkAidSnsRrCntr_D_Stat   | Rear Right Center    | $B             | Zone_11            | RPA_IR_1, RPA_IR_2, RPA_IR_3, RPA_IR_4, RPA_IR_5, RPA_IR_6, OUTLINE |
      | PrkAidSnsRrCntr_D_Stat   | Rear Right Center    | $C             | Zone_12            | RPA_IR_1, RPA_IR_2, RPA_IR_3, RPA_IR_4, RPA_IR_5, RPA_IR_6, OUTLINE |
      | PrkAidSnsRrCntr_D_Stat   | Rear Right Center    | $D             | Zone_13            | RPA_IR_1, RPA_IR_2, RPA_IR_3, RPA_IR_4, RPA_IR_5, RPA_IR_6, OUTLINE |
      | PrkAidSnsRrCntr_D_Stat   | Rear Right Center    | $E             | Zone_14            | RPA_IR_1, RPA_IR_2, RPA_IR_3, RPA_IR_4, RPA_IR_5, RPA_IR_6, OUTLINE |
      | PrkAidSnsRrCntr_D_Stat   | Rear Right Center    | $F             | Zone_15            | RPA_IR_1, RPA_IR_2, RPA_IR_3, RPA_IR_4, RPA_IR_5, RPA_IR_6, OUTLINE |
#------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  Background:
  Scenario Outline: Infotainment processes <FrontSensorLocation> PDC signal <SignalName> with <SignalStateMeaning> state and updates <AffectedDisplayPositions>
    # This scenario covers PDC signals from Front Left/Right Corner/Center sensors
    # which use a state encoding where $1-$F map to Zone_1 through Zone_15 and update the display positions
    #SPSS Requirement Covers:CAMERA-FUR-REQ-130454, CAMERA-FUR-REQ-131036/B, CAMERA-FUR-REQ-131034/B, CAMERA-FUR-REQ-131035/C
    Given the IVISystem is operational 
    And the IVISystem is configured with PDC HMI ("Config Bit = DE07, Byte = 1, Bit = 7") 
    And the Park Distance Control (PDC) functionality is active
    When the IVISystem receives the  PDC Signal "<SignalName>" for "<FrontSensorLocation>"  with a value of "<SignalStateHex>" (representing "<SignalStateMeaning>")
    Then the IVISystem shall update the PDC Front graphic display at "<AffectedDisplayPositions>" accordingly

 Examples:
      | SignalName               | FrontSensorLocation  | SignalStateHex | SignalStateMeaning | AffectedDisplayPositions |
      | PrkAidSnsFlCrnr_D_Stat   | Front Left Corner    | $0             | Off                | FPA_OL_1, FPA_OL_2, OUTLINE |
      | PrkAidSnsFlCrnr_D_Stat   | Front Left Corner    | $1             | Zone_1             | FPA_OL_1, FPA_OL_2, OUTLINE |
      | PrkAidSnsFlCrnr_D_Stat   | Front Left Corner    | $2             | Zone_2             | FPA_OL_1, FPA_OL_2, OUTLINE |
      | PrkAidSnsFlCrnr_D_Stat   | Front Left Corner    | $3             | Zone_3             | FPA_OL_1, FPA_OL_2, OUTLINE |
      | PrkAidSnsFlCrnr_D_Stat   | Front Left Corner    | $4             | Zone_4             | FPA_OL_1, FPA_OL_2, OUTLINE |
      | PrkAidSnsFlCrnr_D_Stat   | Front Left Corner    | $5             | Zone_5             | FPA_OL_1, FPA_OL_2, OUTLINE |
      | PrkAidSnsFlCrnr_D_Stat   | Front Left Corner    | $6             | Zone_6             | FPA_OL_1, FPA_OL_2, OUTLINE                                 |
      | PrkAidSnsFlCrnr_D_Stat   | Front Left Corner    | $7             | Zone_7             | FPA_OL_1, FPA_OL_2, OUTLINE                                 |
      | PrkAidSnsFlCrnr_D_Stat   | Front Left Corner    | $8             | Zone_8             | FPA_OL_1, FPA_OL_2, OUTLINE                                 |
      | PrkAidSnsFlCrnr_D_Stat   | Front Left Corner    | $9             | Zone_9             | FPA_OL_1, FPA_OL_2, OUTLINE                                 |
      | PrkAidSnsFlCrnr_D_Stat   | Front Left Corner    | $A             | Zone_10            | FPA_OL_1, FPA_OL_2, OUTLINE                                 |
      | PrkAidSnsFlCrnr_D_Stat   | Front Left Corner    | $B             | Zone_11            | FPA_OL_1, FPA_OL_2, OUTLINE                                 |
      | PrkAidSnsFlCrnr_D_Stat   | Front Left Corner    | $C             | Zone_12            | FPA_OL_1, FPA_OL_2, OUTLINE                                 |
      | PrkAidSnsFlCrnr_D_Stat   | Front Left Corner    | $D             | Zone_13            | FPA_OL_1, FPA_OL_2, OUTLINE                                 |
      | PrkAidSnsFlCrnr_D_Stat   | Front Left Corner    | $E             | Zone_14            | FPA_OL_1, FPA_OL_2, OUTLINE                                 |
      | PrkAidSnsFlCrnr_D_Stat   | Front Left Corner    | $F             | Zone_15            | FPA_OL_1, FPA_OL_2, OUTLINE                                 |
      | PrkAidSnsFrCrnr_D_Stat   | Front Right Corner   | $0             | Off                | FPA_OR_1, FPA_OR_2, OUTLINE                                 |
      | PrkAidSnsFrCrnr_D_Stat   | Front Right Corner   | $1             | Zone_1             | FPA_OR_1, FPA_OR_2, OUTLINE                                 |
      | PrkAidSnsFrCrnr_D_Stat   | Front Right Corner   | $2             | Zone_2             | FPA_OR_1, FPA_OR_2, OUTLINE                                 |
      | PrkAidSnsFrCrnr_D_Stat   | Front Right Corner   | $3             | Zone_3             | FPA_OR_1, FPA_OR_2, OUTLINE                                 |
      | PrkAidSnsFrCrnr_D_Stat   | Front Right Corner   | $4             | Zone_4             | FPA_OR_1, FPA_OR_2, OUTLINE                                 |
      | PrkAidSnsFrCrnr_D_Stat   | Front Right Corner   | $5             | Zone_5             | FPA_OR_1, FPA_OR_2, OUTLINE                                 |
      | PrkAidSnsFrCrnr_D_Stat   | Front Right Corner   | $6             | Zone_6             | FPA_OR_1, FPA_OR_2, OUTLINE                                 |
      | PrkAidSnsFrCrnr_D_Stat   | Front Right Corner   | $7             | Zone_7             | FPA_OR_1, FPA_OR_2, OUTLINE                                 |
      | PrkAidSnsFrCrnr_D_Stat   | Front Right Corner   | $8             | Zone_8             | FPA_OR_1, FPA_OR_2, OUTLINE                                 |
      | PrkAidSnsFrCrnr_D_Stat   | Front Right Corner   | $9             | Zone_9             | FPA_OR_1, FPA_OR_2, OUTLINE                                 |
      | PrkAidSnsFrCrnr_D_Stat   | Front Right Corner   | $A             | Zone_10            | FPA_OR_1, FPA_OR_2, OUTLINE                                 |
      | PrkAidSnsFrCrnr_D_Stat   | Front Right Corner   | $B             | Zone_11            | FPA_OR_1, FPA_OR_2, OUTLINE                                 |
      | PrkAidSnsFrCrnr_D_Stat   | Front Right Corner   | $C             | Zone_12            | FPA_OR_1, FPA_OR_2, OUTLINE                                 |
      | PrkAidSnsFrCrnr_D_Stat   | Front Right Corner   | $D             | Zone_13            | FPA_OR_1, FPA_OR_2, OUTLINE                                 |
      | PrkAidSnsFrCrnr_D_Stat   | Front Right Corner   | $E             | Zone_14            | FPA_OR_1, FPA_OR_2, OUTLINE                                 |
      | PrkAidSnsFrCrnr_D_Stat   | Front Right Corner   | $F             | Zone_15            | FPA_OR_1, FPA_OR_2, OUTLINE                                 |
      | PrkAidSnsFlCntr_D_Stat   | Front Left Center    | $0             | Off                | FPA_IL_1, FPA_IL_2, FPA_IL_3, OUTLINE                       |
      | PrkAidSnsFlCntr_D_Stat   | Front Left Center    | $1             | Zone_1             | FPA_IL_1, FPA_IL_2, FPA_IL_3, OUTLINE                       |
      | PrkAidSnsFlCntr_D_Stat   | Front Left Center    | $2             | Zone_2             | FPA_IL_1, FPA_IL_2, FPA_IL_3, OUTLINE                       |
      | PrkAidSnsFlCntr_D_Stat   | Front Left Center    | $3             | Zone_3             | FPA_IL_1, FPA_IL_2, FPA_IL_3, OUTLINE                       |
      | PrkAidSnsFlCntr_D_Stat   | Front Left Center    | $4             | Zone_4             | FPA_IL_1, FPA_IL_2, FPA_IL_3, OUTLINE                       |
      | PrkAidSnsFlCntr_D_Stat   | Front Left Center    | $5             | Zone_5             | FPA_IL_1, FPA_IL_2, FPA_IL_3, OUTLINE                       |
      | PrkAidSnsFlCntr_D_Stat   | Front Left Center    | $6             | Zone_6             | FPA_IL_1, FPA_IL_2, FPA_IL_3, OUTLINE                       |
      | PrkAidSnsFlCntr_D_Stat   | Front Left Center    | $7             | Zone_7             | FPA_IL_1, FPA_IL_2, FPA_IL_3, OUTLINE                       |
      | PrkAidSnsFlCntr_D_Stat   | Front Left Center    | $8             | Zone_8             | FPA_IL_1, FPA_IL_2, FPA_IL_3, OUTLINE                       |
      | PrkAidSnsFlCntr_D_Stat   | Front Left Center    | $9             | Zone_9             | FPA_IL_1, FPA_IL_2, FPA_IL_3, OUTLINE                       |
      | PrkAidSnsFlCntr_D_Stat   | Front Left Center    | $A             | Zone_10            | FPA_IL_1, FPA_IL_2, FPA_IL_3, OUTLINE                       |
      | PrkAidSnsFlCntr_D_Stat   | Front Left Center    | $B             | Zone_11            | FPA_IL_1, FPA_IL_2, FPA_IL_3, OUTLINE                       |
      | PrkAidSnsFlCntr_D_Stat   | Front Left Center    | $C             | Zone_12            | FPA_IL_1, FPA_IL_2, FPA_IL_3, OUTLINE                       |
      | PrkAidSnsFlCntr_D_Stat   | Front Left Center    | $D             | Zone_13            | FPA_IL_1, FPA_IL_2, FPA_IL_3, OUTLINE                       |
      | PrkAidSnsFlCntr_D_Stat   | Front Left Center    | $E             | Zone_14            | FPA_IL_1, FPA_IL_2, FPA_IL_3, OUTLINE                       |
      | PrkAidSnsFlCntr_D_Stat   | Front Left Center    | $F             | Zone_15            | FPA_IL_1, FPA_IL_2, FPA_IL_3, OUTLINE                       |
      | PrkAidSnsFrCntr_D_Stat   | Front Right Center   | $0             | Off                | FPA_IR_1, FPA_IR_2, FPA_IR_3, OUTLINE                       |
      | PrkAidSnsFrCntr_D_Stat   | Front Right Center   | $1             | Zone_1             | FPA_IR_1, FPA_IR_2, FPA_IR_3, OUTLINE                       |
      | PrkAidSnsFrCntr_D_Stat   | Front Right Center   | $2             | Zone_2             | FPA_IR_1, FPA_IR_2, FPA_IR_3, OUTLINE                       |
      | PrkAidSnsFrCntr_D_Stat   | Front Right Center   | $3             | Zone_3             | FPA_IR_1, FPA_IR_2, FPA_IR_3, OUTLINE                       |
      | PrkAidSnsFrCntr_D_Stat   | Front Right Center   | $4             | Zone_4             | FPA_IR_1, FPA_IR_2, FPA_IR_3, OUTLINE                       |
      | PrkAidSnsFrCntr_D_Stat   | Front Right Center   | $5             | Zone_5             | FPA_IR_1, FPA_IR_2, FPA_IR_3, OUTLINE                       |
      | PrkAidSnsFrCntr_D_Stat   | Front Right Center   | $6             | Zone_6             | FPA_IR_1, FPA_IR_2, FPA_IR_3, OUTLINE                       |
      | PrkAidSnsFrCntr_D_Stat   | Front Right Center   | $7             | Zone_7             | FPA_IR_1, FPA_IR_2, FPA_IR_3, OUTLINE                       |
      | PrkAidSnsFrCntr_D_Stat   | Front Right Center   | $8             | Zone_8             | FPA_IR_1, FPA_IR_2, FPA_IR_3, OUTLINE                       |
      | PrkAidSnsFrCntr_D_Stat   | Front Right Center   | $9             | Zone_9             | FPA_IR_1, FPA_IR_2, FPA_IR_3, OUTLINE                       |
      | PrkAidSnsFrCntr_D_Stat   | Front Right Center   | $A             | Zone_10            | FPA_IR_1, FPA_IR_2, FPA_IR_3, OUTLINE                       |
      | PrkAidSnsFrCntr_D_Stat   | Front Right Center   | $B             | Zone_11            | FPA_IR_1, FPA_IR_2, FPA_IR_3, OUTLINE                       |
      | PrkAidSnsFrCntr_D_Stat   | Front Right Center   | $C             | Zone_12            | FPA_IR_1, FPA_IR_2, FPA_IR_3, OUTLINE                       |
      | PrkAidSnsFrCntr_D_Stat   | Front Right Center   | $D             | Zone_13            | FPA_IR_1, FPA_IR_2, FPA_IR_3, OUTLINE                       |
      | PrkAidSnsFrCntr_D_Stat   | Front Right Center   | $E             | Zone_14            | FPA_IR_1, FPA_IR_2, FPA_IR_3, OUTLINE                       |
      | PrkAidSnsFrCntr_D_Stat   | Front Right Center   | $F             | Zone_15            | FPA_IR_1, FPA_IR_2, FPA_IR_3, OUTLINE                       |
#------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  Background:
  Scenario Outline: Infotainment processes Side Left Sensor 1-4 <SensorLocation> PDC signal <SignalName> with <SignalStateMeaning> state and updates <AffectedDisplayPositions>
    # This scenario covers PDC signals from Side Left sensors1 to sensors 4,
    # which use a state encoding where $1-$F map to Zone_1 through Zone_15 and update the display positions
    #SPSS Requirement Covers:CAMERA-FUR-REQ-130456, CAMERA-FUR-REQ-131041/B, CAMERA-FUR-REQ-130458/B, CAMERA-FUR-REQ-131043/C
    Given the IVISystem is operational 
    And the IVISystem is configured with PDC HMI ("Config Bit = DE07, Byte = 1, Bit = 7") 
    And the Park Distance Control (PDC) functionality is active
    When the IVISystem receives the  PDC Signal "<SignalName>" for SideLeft "<SensorLocation>" with a value of "<SignalStateHex>" (representing "<SignalStateMeaning>")
    Then the IVISystem shall update the PDC Side Left graphic display at "<AffectedDisplayPositions>" accordingly

    Examples:
      | SignalName             | SensorLocation | SignalStateHex | SignalStateMeaning | AffectedDisplayPositions    |
      | SidePrkSnsL1_D_Stat    | Side Left 1    | $0             | Off                | SPA_L1_1, SPA_L1_2, OUTLINE |
      | SidePrkSnsL1_D_Stat    | Side Left 1    | $1             | Zone1              | SPA_L1_1, SPA_L1_2, OUTLINE |
      | SidePrkSnsL1_D_Stat    | Side Left 1    | $2             | Zone2              | SPA_L1_1, SPA_L1_2, OUTLINE |
      | SidePrkSnsL1_D_Stat    | Side Left 1    | $3             | Zone3              | SPA_L1_1, SPA_L1_2, OUTLINE |
      | SidePrkSnsL1_D_Stat    | Side Left 1    | $4             | Zone4              | SPA_L1_1, SPA_L1_2, OUTLINE |
      | SidePrkSnsL1_D_Stat    | Side Left 1    | $5             | Zone5              | SPA_L1_1, SPA_L1_2, OUTLINE |
      | SidePrkSnsL1_D_Stat    | Side Left 1    | $6             | Zone6              | SPA_L1_1, SPA_L1_2, OUTLINE |
      | SidePrkSnsL1_D_Stat    | Side Left 1    | $7             | Zone7              | SPA_L1_1, SPA_L1_2, OUTLINE |
      | SidePrkSnsL1_D_Stat    | Side Left 1    | $8             | Zone8              | SPA_L1_1, SPA_L1_2, OUTLINE |
      | SidePrkSnsL1_D_Stat    | Side Left 1    | $9             | Zone9              | SPA_L1_1, SPA_L1_2, OUTLINE |
      | SidePrkSnsL1_D_Stat    | Side Left 1    | $A             | Zone10             | SPA_L1_1, SPA_L1_2, OUTLINE |
      | SidePrkSnsL1_D_Stat    | Side Left 1    | $B             | Zone11             | SPA_L1_1, SPA_L1_2, OUTLINE |
      | SidePrkSnsL1_D_Stat    | Side Left 1    | $C             | Zone12             | SPA_L1_1, SPA_L1_2, OUTLINE |
      | SidePrkSnsL1_D_Stat    | Side Left 1    | $D             | NoObjectInSector   | SPA_L1_1, SPA_L1_2, OUTLINE |
      | SidePrkSnsL1_D_Stat    | Side Left 1    | $E             | NotFullyScannedYet | SPA_L1_1, SPA_L1_2, OUTLINE |
      | SidePrkSnsL1_D_Stat    | Side Left 1    | $F             | NotUsed            | SPA_L1_1, SPA_L1_2, OUTLINE |
      | SidePrkSnsL2_D_Stat    | Side Left 2    | $0             | Off                | SPA_L2_1, SPA_L2_2, OUTLINE |
      | SidePrkSnsL2_D_Stat    | Side Left 2    | $1             | Zone1              | SPA_L2_1, SPA_L2_2, OUTLINE |
      | SidePrkSnsL2_D_Stat    | Side Left 2    | $2             | Zone2              | SPA_L2_1, SPA_L2_2, OUTLINE |
      | SidePrkSnsL2_D_Stat    | Side Left 2    | $3             | Zone3              | SPA_L2_1, SPA_L2_2, OUTLINE |
      | SidePrkSnsL2_D_Stat    | Side Left 2    | $4             | Zone4              | SPA_L2_1, SPA_L2_2, OUTLINE |
      | SidePrkSnsL2_D_Stat    | Side Left 2    | $5             | Zone5              | SPA_L2_1, SPA_L2_2, OUTLINE |
      | SidePrkSnsL2_D_Stat    | Side Left 2    | $6             | Zone6              | SPA_L2_1, SPA_L2_2, OUTLINE |
      | SidePrkSnsL2_D_Stat    | Side Left 2    | $7             | Zone7              | SPA_L2_1, SPA_L2_2, OUTLINE |
      | SidePrkSnsL2_D_Stat    | Side Left 2    | $8             | Zone8              | SPA_L2_1, SPA_L2_2, OUTLINE |
      | SidePrkSnsL2_D_Stat    | Side Left 2    | $9             | Zone9              | SPA_L2_1, SPA_L2_2, OUTLINE |
      | SidePrkSnsL2_D_Stat    | Side Left 2    | $A             | Zone10             | SPA_L2_1, SPA_L2_2, OUTLINE |
      | SidePrkSnsL2_D_Stat    | Side Left 2    | $B             | Zone11             | SPA_L2_1, SPA_L2_2, OUTLINE |
      | SidePrkSnsL2_D_Stat    | Side Left 2    | $C             | Zone12             | SPA_L2_1, SPA_L2_2, OUTLINE |
      | SidePrkSnsL2_D_Stat    | Side Left 2    | $D             | NoObjectInSector   | SPA_L2_1, SPA_L2_2, OUTLINE |
      | SidePrkSnsL2_D_Stat    | Side Left 2    | $E             | NotFullyScannedYet | SPA_L2_1, SPA_L2_2, OUTLINE |
      | SidePrkSnsL2_D_Stat    | Side Left 2    | $F             | NotUsed            | SPA_L2_1, SPA_L2_2, OUTLINE |
      | SidePrkSnsL3_D_Stat    | Side Left 3    | $0             | Off                | SPA_L3_1, SPA_L3_2, OUTLINE |
      | SidePrkSnsL3_D_Stat    | Side Left 3    | $1             | Zone1              | SPA_L3_1, SPA_L3_2, OUTLINE |
      | SidePrkSnsL3_D_Stat    | Side Left 3    | $2             | Zone2              | SPA_L3_1, SPA_L3_2, OUTLINE |
      | SidePrkSnsL3_D_Stat    | Side Left 3    | $3             | Zone3              | SPA_L3_1, SPA_L3_2, OUTLINE |
      | SidePrkSnsL3_D_Stat    | Side Left 3    | $4             | Zone4              | SPA_L3_1, SPA_L3_2, OUTLINE |
      | SidePrkSnsL3_D_Stat    | Side Left 3    | $5             | Zone5              | SPA_L3_1, SPA_L3_2, OUTLINE |
      | SidePrkSnsL3_D_Stat    | Side Left 3    | $6             | Zone6              | SPA_L3_1, SPA_L3_2, OUTLINE |
      | SidePrkSnsL3_D_Stat    | Side Left 3    | $7             | Zone7              | SPA_L3_1, SPA_L3_2, OUTLINE |
      | SidePrkSnsL3_D_Stat    | Side Left 3    | $8             | Zone8              | SPA_L3_1, SPA_L3_2, OUTLINE |
      | SidePrkSnsL3_D_Stat    | Side Left 3    | $9             | Zone9              | SPA_L3_1, SPA_L3_2, OUTLINE |
      | SidePrkSnsL3_D_Stat    | Side Left 3    | $A             | Zone10             | SPA_L3_1, SPA_L3_2, OUTLINE |
      | SidePrkSnsL3_D_Stat    | Side Left 3    | $B             | Zone11             | SPA_L3_1, SPA_L3_2, OUTLINE |
      | SidePrkSnsL3_D_Stat    | Side Left 3    | $C             | Zone12             | SPA_L3_1, SPA_L3_2, OUTLINE |
      | SidePrkSnsL3_D_Stat    | Side Left 3    | $D             | NoObjectInSector   | SPA_L3_1, SPA_L3_2, OUTLINE |
      | SidePrkSnsL3_D_Stat    | Side Left 3    | $E             | NotFullyScannedYet | SPA_L3_1, SPA_L3_2, OUTLINE |
      | SidePrkSnsL3_D_Stat    | Side Left 3    | $F             | NotUsed            | SPA_L3_1, SPA_L3_2, OUTLINE |
      | SidePrkSnsL4_D_Stat    | Side Left 4    | $0             | Off                | SPA_L4_1, SPA_L4_2, OUTLINE |
      | SidePrkSnsL4_D_Stat    | Side Left 4    | $1             | Zone1              | SPA_L4_1, SPA_L4_2, OUTLINE |
      | SidePrkSnsL4_D_Stat    | Side Left 4    | $2             | Zone2              | SPA_L4_1, SPA_L4_2, OUTLINE |
      | SidePrkSnsL4_D_Stat    | Side Left 4    | $3             | Zone3              | SPA_L4_1, SPA_L4_2, OUTLINE |
      | SidePrkSnsL4_D_Stat    | Side Left 4    | $4             | Zone4              | SPA_L4_1, SPA_L4_2, OUTLINE |
      | SidePrkSnsL4_D_Stat    | Side Left 4    | $5             | Zone5              | SPA_L4_1, SPA_L4_2, OUTLINE |
      | SidePrkSnsL4_D_Stat    | Side Left 4    | $6             | Zone6              | SPA_L4_1, SPA_L4_2, OUTLINE |
      | SidePrkSnsL4_D_Stat    | Side Left 4    | $7             | Zone7              | SPA_L4_1, SPA_L4_2, OUTLINE |
      | SidePrkSnsL4_D_Stat    | Side Left 4    | $8             | Zone8              | SPA_L4_1, SPA_L4_2, OUTLINE |
      | SidePrkSnsL4_D_Stat    | Side Left 4    | $9             | Zone9              | SPA_L4_1, SPA_L4_2, OUTLINE |
      | SidePrkSnsL4_D_Stat    | Side Left 4    | $A             | Zone10             | SPA_L4_1, SPA_L4_2, OUTLINE |
      | SidePrkSnsL4_D_Stat    | Side Left 4    | $B             | Zone11             | SPA_L4_1, SPA_L4_2, OUTLINE |
      | SidePrkSnsL4_D_Stat    | Side Left 4    | $C             | Zone12             | SPA_L4_1, SPA_L4_2, OUTLINE |
      | SidePrkSnsL4_D_Stat    | Side Left 4    | $D             | NoObjectInSector   | SPA_L4_1, SPA_L4_2, OUTLINE |
      | SidePrkSnsL4_D_Stat    | Side Left 4    | $E             | NotFullyScannedYet | SPA_L4_1, SPA_L4_2, OUTLINE |
      | SidePrkSnsL4_D_Stat    | Side Left 4    | $F             | NotUsed            | SPA_L4_1, SPA_L4_2, OUTLINE |
 
#------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  Background:
  Scenario Outline: Infotainment processes Side Right  Sensor 1-4 <SensorLocation> PDC signal <SignalName> with <SignalStateMeaning> state and updates <AffectedDisplayPositions>
    # This scenario covers PDC signals from Side Left sensors,
    # which use a state encoding where $1-$F map to Zone_1 through Zone_15 and update the display positions
    #SPSS Requirement Covers:CAMERA-FUR-REQ-130457, CAMERA-FUR-REQ-130440/B, CAMERA-FUR-REQ-131042/B, CAMERA-FUR-REQ-131044/C
    Given the IVISystem is operational 
    And the IVISystem is configured with PDC HMI ("Config Bit = DE07, Byte = 1, Bit = 7") 
    And the Park Distance Control (PDC) functionality is active
    When the IVISystem receives the  PDC Signal "<SignalName>" for Side Right "<SensorLocation>"  with a value of "<SignalStateHex>" (representing "<SignalStateMeaning>")
    Then the IVISystem shall update the PDC Side Right graphic display at "<AffectedDisplayPositions>" accordingly

    Examples:
      | SignalName             |SensorLocation  | SignalStateHex | SignalStateMeaning | AffectedDisplayPositions    |
      | SidePrkSnsR1_D_Stat    | Side Right 1   | $0             | Off                | SPA_R1_1, SPA_R1_2, OUTLINE |
      | SidePrkSnsR1_D_Stat    | Side Right 1   | $1             | Zone1              | SPA_R1_1, SPA_R1_2, OUTLINE |
      | SidePrkSnsR1_D_Stat    | Side Right 1   | $2             | Zone2              | SPA_R1_1, SPA_R1_2, OUTLINE |
      | SidePrkSnsR1_D_Stat    | Side Right 1   | $3             | Zone3              | SPA_R1_1, SPA_R1_2, OUTLINE |
      | SidePrkSnsR1_D_Stat    | Side Right 1   | $4             | Zone4              | SPA_R1_1, SPA_R1_2, OUTLINE |
      | SidePrkSnsR1_D_Stat    | Side Right 1   | $5             | Zone5              | SPA_R1_1, SPA_R1_2, OUTLINE |
      | SidePrkSnsR1_D_Stat    | Side Right 1   | $6             | Zone6              | SPA_R1_1, SPA_R1_2, OUTLINE |
      | SidePrkSnsR1_D_Stat    | Side Right 1   | $7             | Zone7              | SPA_R1_1, SPA_R1_2, OUTLINE |
      | SidePrkSnsR1_D_Stat    | Side Right 1   | $8             | Zone8              | SPA_R1_1, SPA_R1_2, OUTLINE |
      | SidePrkSnsR1_D_Stat    | Side Right 1   | $9             | Zone9              | SPA_R1_1, SPA_R1_2, OUTLINE |
      | SidePrkSnsR1_D_Stat    | Side Right 1   | $A             | Zone10             | SPA_R1_1, SPA_R1_2, OUTLINE |
      | SidePrkSnsR1_D_Stat    | Side Right 1   | $B             | Zone11             | SPA_R1_1, SPA_R1_2, OUTLINE |
      | SidePrkSnsR1_D_Stat    | Side Right 1   | $C             | Zone12             | SPA_R1_1, SPA_R1_2, OUTLINE |
      | SidePrkSnsR1_D_Stat    | Side Right 1   | $D             | NoObjectInSector   | SPA_R1_1, SPA_R1_2, OUTLINE |
      | SidePrkSnsR1_D_Stat    | Side Right 1   | $E             | NotFullyScannedYet | SPA_R1_1, SPA_R1_2, OUTLINE |
      | SidePrkSnsR1_D_Stat    | Side Right 1   | $F             | NotUsed            | SPA_R1_1, SPA_R1_2, OUTLINE |
      | SidePrkSnsR2_D_Stat    | Side Right 2   | $0             | Off                | SPA_R2_1, SPA_R2_2, OUTLINE |
      | SidePrkSnsR2_D_Stat    | Side Right 2   | $1             | Zone1              | SPA_R2_1, SPA_R2_2, OUTLINE |
      | SidePrkSnsR2_D_Stat    | Side Right 2   | $2             | Zone2              | SPA_R2_1, SPA_R2_2, OUTLINE |
      | SidePrkSnsR2_D_Stat    | Side Right 2   | $3             | Zone3              | SPA_R2_1, SPA_R2_2, OUTLINE |
      | SidePrkSnsR2_D_Stat    | Side Right 2   | $4             | Zone4              | SPA_R2_1, SPA_R2_2, OUTLINE |
      | SidePrkSnsR2_D_Stat    | Side Right 2   | $5             | Zone5              | SPA_R2_1, SPA_R2_2, OUTLINE |
      | SidePrkSnsR2_D_Stat    | Side Right 2   | $6             | Zone6              | SPA_R2_1, SPA_R2_2, OUTLINE |
      | SidePrkSnsR2_D_Stat    | Side Right 2   | $7             | Zone7              | SPA_R2_1, SPA_R2_2, OUTLINE |
      | SidePrkSnsR2_D_Stat    | Side Right 2   | $8             | Zone8              | SPA_R2_1, SPA_R2_2, OUTLINE |
      | SidePrkSnsR2_D_Stat    | Side Right 2   | $9             | Zone9              | SPA_R2_1, SPA_R2_2, OUTLINE |
      | SidePrkSnsR2_D_Stat    | Side Right 2   | $A             | Zone10             | SPA_R2_1, SPA_R2_2, OUTLINE |
      | SidePrkSnsR2_D_Stat    | Side Right 2   | $B             | Zone11             | SPA_R2_1, SPA_R2_2, OUTLINE |
      | SidePrkSnsR2_D_Stat    | Side Right 2   | $C             | Zone12             | SPA_R2_1, SPA_R2_2, OUTLINE |
      | SidePrkSnsR2_D_Stat    | Side Right 2   | $D             | NoObjectInSector   | SPA_R2_1, SPA_R2_2, OUTLINE |
      | SidePrkSnsR2_D_Stat    | Side Right 2   | $E             | NotFullyScannedYet | SPA_R2_1, SPA_R2_2, OUTLINE |
      | SidePrkSnsR2_D_Stat    | Side Right 2   | $F             | NotUsed            | SPA_R2_1, SPA_R2_2, OUTLINE |
      | SidePrkSnsR3_D_Stat    | Side Right 3   | $0             | Off                | SPA_R3_1, SPA_R3_2, OUTLINE |
      | SidePrkSnsR3_D_Stat    | Side Right 3   | $1             | Zone1              | SPA_R3_1, SPA_R3_2, OUTLINE |
      | SidePrkSnsR3_D_Stat    | Side Right 3   | $2             | Zone2              | SPA_R3_1, SPA_R3_2, OUTLINE |
      | SidePrkSnsR3_D_Stat    | Side Right 3   | $3             | Zone3              | SPA_R3_1, SPA_R3_2, OUTLINE |
      | SidePrkSnsR3_D_Stat    | Side Right 3   | $4             | Zone4              | SPA_R3_1, SPA_R3_2, OUTLINE |
      | SidePrkSnsR3_D_Stat    | Side Right 3   | $5             | Zone5              | SPA_R3_1, SPA_R3_2, OUTLINE |
      | SidePrkSnsR3_D_Stat    | Side Right 3   | $6             | Zone6              | SPA_R3_1, SPA_R3_2, OUTLINE |
      | SidePrkSnsR3_D_Stat    | Side Right 3   | $7             | Zone7              | SPA_R3_1, SPA_R3_2, OUTLINE |
      | SidePrkSnsR3_D_Stat    | Side Right 3   | $8             | Zone8              | SPA_R3_1, SPA_R3_2, OUTLINE |
      | SidePrkSnsR3_D_Stat    | Side Right 3   | $9             | Zone9              | SPA_R3_1, SPA_R3_2, OUTLINE |
      | SidePrkSnsR3_D_Stat    | Side Right 3   | $A             | Zone10             | SPA_R3_1, SPA_R3_2, OUTLINE |
      | SidePrkSnsR3_D_Stat    | Side Right 3   | $B             | Zone11             | SPA_R3_1, SPA_R3_2, OUTLINE |
      | SidePrkSnsR3_D_Stat    | Side Right 3   | $C             | Zone12             | SPA_R3_1, SPA_R3_2, OUTLINE |
      | SidePrkSnsR3_D_Stat    | Side Right 3   | $D             | NoObjectInSector   | SPA_R3_1, SPA_R3_2, OUTLINE |
      | SidePrkSnsR3_D_Stat    | Side Right 3   | $E             | NotFullyScannedYet | SPA_R3_1, SPA_R3_2, OUTLINE |
      | SidePrkSnsR3_D_Stat    | Side Right 3   | $F             | NotUsed            | SPA_R3_1, SPA_R3_2, OUTLINE |
      | SidePrkSnsR4_D_Stat    | Side Right 4   | $0             | Off                | SPA_R4_1, SPA_R4_2, OUTLINE |
      | SidePrkSnsR4_D_Stat    | Side Right 4   | $1             | Zone1              | SPA_R4_1, SPA_R4_2, OUTLINE |
      | SidePrkSnsR4_D_Stat    | Side Right 4   | $2             | Zone2              | SPA_R4_1, SPA_R4_2, OUTLINE |
      | SidePrkSnsR4_D_Stat    | Side Right 4   | $3             | Zone3              | SPA_R4_1, SPA_R4_2, OUTLINE |
      | SidePrkSnsR4_D_Stat    | Side Right 4   | $4             | Zone4              | SPA_R4_1, SPA_R4_2, OUTLINE |
      | SidePrkSnsR4_D_Stat    | Side Right 4   | $5             | Zone5              | SPA_R4_1, SPA_R4_2, OUTLINE |
      | SidePrkSnsR4_D_Stat    | Side Right 4   | $6             | Zone6              | SPA_R4_1, SPA_R4_2, OUTLINE |
      | SidePrkSnsR4_D_Stat    | Side Right 4   | $7             | Zone7              | SPA_R4_1, SPA_R4_2, OUTLINE |
      | SidePrkSnsR4_D_Stat    | Side Right 4   | $8             | Zone8              | SPA_R4_1, SPA_R4_2, OUTLINE |
      | SidePrkSnsR4_D_Stat    | Side Right 4   | $9             | Zone9              | SPA_R4_1, SPA_R4_2, OUTLINE |
      | SidePrkSnsR4_D_Stat    | Side Right 4   | $A             | Zone10             | SPA_R4_1, SPA_R4_2, OUTLINE |
      | SidePrkSnsR4_D_Stat    | Side Right 4   | $B             | Zone11             | SPA_R4_1, SPA_R4_2, OUTLINE |
      | SidePrkSnsR4_D_Stat    | Side Right 4   | $C             | Zone12             | SPA_R4_1, SPA_R4_2, OUTLINE |
      | SidePrkSnsR4_D_Stat    | Side Right 4   | $D             | NoObjectInSector   | SPA_R4_1, SPA_R4_2, OUTLINE |
      | SidePrkSnsR4_D_Stat    | Side Right 4   | $E             | NotFullyScannedYet | SPA_R4_1, SPA_R4_2, OUTLINE |
      | SidePrkSnsR4_D_Stat    | Side Right 4   | $F             | NotUsed            | SPA_R4_1, SPA_R4_2, OUTLINE |
#------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
# This scenario covers PDC signals from Rear Left Corner sensors Signal Processing - Positionals RPA_OL_1, RPA_OL_2, RPA_OL_3
# which use a state encoding where $1-$F map to Zone_1 through Zone_15 and other cases to update the display positions
#SPSS Requirement Covers:CAMERA-FUR-REQ-130461,
Scenario Outline: Rear Left Corner Parking Aid Zone Display
   Given the IVISystem is configured with PDC HMI ("Config Bit = DE07, Byte = 1, Bit = 7") 
    When the Parking Aid message request <PrkAidMsgTxt_D_Rq> is received from ADASSystem
    And the Rear Left Corner Parking Aid sensor status <PrkAidSnsRrCrnr_D_Stat> is received from ADASSystem
    Then the IVISystem shall update the Rear Left Corner Parking Aid display position 1 to <RPA_OL_1>
    And the IVISystem shall update the Rear Left Corner Parking Aid display position 2 to <RPA_OL_2>
    And the IVISystem shall update the Rear Left Corner Parking Aid display position 3 to <RPA_OL_3>

    Examples:
      |PrkAidMsgTxt_D_Rq         | PrkAidSnsRrCrnr_D_Stat | RPA_OL_1  | RPA_OL_2  | RPA_OL_3  |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x0 (Off)              | Inactive  | Inactive  | Inactive  |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x1 (Zone_1)           | On-Warn   | On-Nostat | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x2 (Zone_2)           | On-Idle   | On-Warn   | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x3 (Zone_3)           | On-Idle   | On-Warn   | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x4 (Zone_4)           | On-Idle   | On-Idle   | On-Warn   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x5 (Zone_5)           | On-Idle   | On-Idle   | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x6 (Zone_6)           | On-Idle   | On-Idle   | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x7 (Zone_7)           | On-Idle   | On-Idle   | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x8 (Zone_8)           | On-Idle   | On-Idle   | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x9 (Zone_9)           | On-Idle   | On-Idle   | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xA (Zone_10)          | On-Idle   | On-Idle   | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xB (Zone_11)          | On-Idle   | On-Idle   | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xC (Zone_12)          | On-Idle   | On-Idle   | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xD (Zone_13)          | On-Idle   | On-Idle   | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xE (Zone_14)          | On-Idle   | On-Idle   | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xF (Zone_15)          | On-Idle   | On-Idle   | On-Idle   |
      |0x0C, 0x08,               | X                      | On-Trailer| On-Trailer| On-Trailer|
      |0x0D, 0x0F                | 0x1 (Zone_1)           | On-Nostat | On-Nostat |On-Nostat  |
      |0x0D, 0x0F                | 0x0 (Off)              | On-Nostat | On-Nostat |On-Nostat  |
      |All Other Cases           |All Other Cases         | Inactive  | Inactive  | Inactive  |

#------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
# This scenario covers PDC signals from Rear Right Corner sensors Signal Processing - Positionals RPA_OR_1, RPA_OR_2, RPA_OR_3
# which use a state encoding where $1-$F map to Zone_1 through Zone_15 and other cases to update the display positions
#SPSS Requirement Covers:CAMERA-FUR-REQ-130467

Scenario Outline: Rear Right Corner Parking Aid Zone Display
    Given the IVISystem is configured with PDC HMI ("Config Bit = DE07, Byte = 1, Bit = 7") 
    When the Parking Aid message request <PrkAidMsgTxt_D_Rq> is received from ADASSystem
    And the Rear Right Corner Parking Aid sensor status <PrkAidSnsRrCrnr_D_Stat> is received from ADASSystem
    Then the IVISystem shall update the Rear Right Corner Parking Aid display position 1 to <RPA_OR_1>
    And the IVISystem shall update the Rear Right Corner Parking Aid display position 2 to <RPA_OR_2>
    And the IVISystem shall update the Rear Right Corner Parking Aid display position 3 to <RPA_OR_3>

    Examples:
      |PrkAidMsgTxt_D_Rq         | PrkAidSnsRrCrnr_D_Stat | RPA_OR_1  | RPA_OR_2  | RPA_OR_3  |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x0 (Off)              | Inactive  | Inactive  | Inactive  |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x1 (Zone_1)           | On-Warn   | On-Nostat | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x2 (Zone_2)           | On-Idle   | On-Warn   | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x3 (Zone_3)           | On-Idle   | On-Warn   | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x4 (Zone_4)           | On-Idle   | On-Idle   | On-Warn   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x5 (Zone_5)           | On-Idle   | On-Idle   | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x6 (Zone_6)           | On-Idle   | On-Idle   | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x7 (Zone_7)           | On-Idle   | On-Idle   | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x8 (Zone_8)           | On-Idle   | On-Idle   | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x9 (Zone_9)           | On-Idle   | On-Idle   | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xA (Zone_10)          | On-Idle   | On-Idle   | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xB (Zone_11)          | On-Idle   | On-Idle   | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xC (Zone_12)          | On-Idle   | On-Idle   | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xD (Zone_13)          | On-Idle   | On-Idle   | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xE (Zone_14)          | On-Idle   | On-Idle   | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xF (Zone_15)          | On-Idle   | On-Idle   | On-Idle   |
      |0x0C, 0x08,               | X                      | On-Trailer| On-Trailer| On-Trailer|
      |0x0D, 0x0F                | 0x1 (Zone_1)           | On-Nostat | On-Nostat |On-Nostat  |
      |0x0D, 0x0F                | 0x0 (Off)              | On-Nostat | On-Nostat |On-Nostat  |
      |All Other Cases           |All Other Cases         | Inactive  | Inactive  | Inactive  |

#------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
# This scenario covers PDC signals from Rear Left Center sensors Signal Processing - Positionals RPA_IL_1, RPA_IL_2, RPA_IL_3, RPA_IL_4, RPA_IL_5, RPA_IL_6
# which use a state encoding where $1-$F map to Zone_1 through Zone_15 and other cases to update the display positions
#SPSS Requirement Covers:CAMERA-FUR-REQ-130463
Scenario Outline: Rear Left Center Parking Aid Zone Display:
    Given the IVISystem is configured with PDC HMI ("Config Bit = DE07, Byte = 1, Bit = 7") 
    When the Parking Aid message request <PrkAidMsgTxt_D_Rq> is received from ADASSystem
    And the Rear Left Center Parking Aid sensor status <PrkAidSnsRlCntr_D_Stat> is received from ADASSystem
    Then the IVISystem shall update the Rear Left Center Parking Aid display position 1 to <RPA_IL_1>
    And the IVISystem shall update the Rear Left Center Parking Aid display position 2 to <RPA_IL_2>
    And the IVISystem shall update the Rear Left Center Parking Aid display position 3 to <RPA_IL_3>
    And the IVISystem shall update the Rear Left Center Parking Aid display position 4 to <RPA_IL_4>
    And the IVISystem shall update the Rear Left Center Parking Aid display position 5 to <RPA_IL_5>
    And the IVISystem shall update the Rear Left Center Parking Aid display position 6 to <RPA_IL_6>

    Examples:
      |PrkAidMsgTxt_D_Rq         | PrkAidSnsRlCntr_D_Stat | RPA_IL_1  | RPA_IL_2  | RPA_IL_3  | RPA_IL_4    | RPA_IL_5    | RPA_IL_6  |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x0 (Off)              | Inactive  | Inactive  | Inactive  |Inactive     | Inactive    | Inactive  |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x1 (Zone_1)           | On-Warn   | On-Nostat | On-Nostat |On-Nostat    | On-Nostat   | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x2 (Zone_2)           | On-Idle   | On-Warn   | On-Nostat |On-Nostat    | On-Nostat   | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x3 (Zone_3)           | On-Idle   | On-Warn   | On-Nostat | On-Nostat   | On-Nostat   | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x4 (Zone_4)           | On-Idle   | On-Idle   | On-Warn   |On-Nostat    | On-Nostat   | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x5 (Zone_5)           | On-Idle   | On-Idle   | On-Warn   |On-Nostat    | On-Nostat   | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x6 (Zone_6)           | On-Idle   | On-Idle   | On-Idle   |On-Warn      | On-Nostat   | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x7 (Zone_7)           | On-Idle   | On-Idle   | On-Idle   |On-Warn      | On-Nostat   | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x8 (Zone_8)           | On-Idle   | On-Idle   | On-Idle   |On-Idle      | On-Warn     | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x9 (Zone_9)           | On-Idle   | On-Idle   | On-Idle   |On-Idle      | On-Warn     | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xA (Zone_10)          | On-Idle   | On-Idle   | On-Idle   |On-Idle      | On-Idle     | On-Warn   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xB (Zone_11)          | On-Idle   | On-Idle   | On-Idle   |On-Idle      | On-Idle     | On-Warn   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xC (Zone_12)          | On-Idle   | On-Idle   | On-Idle   |On-Idle      | On-Idle     | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xD (Zone_13)          | On-Idle   | On-Idle   | On-Idle   |On-Idle      | On-Idle     | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xE (Zone_14)          | On-Idle   | On-Idle   | On-Idle   |On-Idle      | On-Idle     | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xF (Zone_15)          | On-Idle   | On-Idle   | On-Idle   |On-Idle      | On-Idle     | On-Idle   |
      |0x0C, 0x08,               | X                      | On-Trailer| On-Trailer| On-Trailer|On-Trailer   | On-Trailer  | On-Trailer|
      |0x0D, 0x0F                | 0x1 (Zone_1)           | On-Blkd   | On-Nostat |On-Nostat  |On-Nostat    | On-Nostat   | On-Nostat |
      |0x0D, 0x0F                | 0x0 (Off)              | On-Nostat | On-Nostat |On-Nostat  |On-Nostat    | On-Nostat   | On-Nostat |
      |All Other Cases           |All Other Cases         | Inactive  | Inactive  | Inactive  |Inactive     | Inactive    | Inactive  |

#------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
# This scenario covers PDC signals from Rear Right Center sensors Signal Processing - Positionals RPA_IR_1, RPA_IR_2, RPA_IR_3, RPA_IR_4, RPA_IR_5, RPA_IR_6
# which use a state encoding where $1-$F map to Zone_1 through Zone_15 and other cases to update the display positions
#SPSS Requirement Covers:CAMERA-FUR-REQ-130464

Scenario Outline: Rear Right Center Parking Aid Zone Display
    Given the IVISystem is configured with PDC HMI ("Config Bit = DE07, Byte = 1, Bit = 7") 
    When the Parking Aid message request <PrkAidMsgTxt_D_Rq> is received from ADASSystem
    And the Rear Right Center Parking Aid sensor status <PrkAidSnsRlCntr_D_Stat> is received from ADASSystem
    Then the IVISystem shall update the Rear Right Center Parking Aid display position 1 to <RPA_IR_1>
    And the IVISystem shall update the Rear Right Center Parking Aid display position 2 to <RPA_IR_2>
    And the IVISystem shall update the Rear Right Center Parking Aid display position 3 to <RPA_IR_3>
    And the IVISystem shall update the Rear Right Center Parking Aid display position 4 to <RPA_IR_4>
    And the IVISystem shall update the Rear Right Center Parking Aid display position 5 to <RPA_IR_5>
    And the IVISystem shall update the Rear Right Center Parking Aid display position 6 to <RPA_IR_6>

    Examples:
      |PrkAidMsgTxt_D_Rq         | PrkAidSnsRlCntr_D_Stat | RPA_IR_1  | RPA_IR_2  | RPA_IR_3  | RPA_IR_4    | RPA_IR_5    | RPA_IR_6  |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x0 (Off)              | Inactive  | Inactive  | Inactive  |Inactive     | Inactive    | Inactive  |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x1 (Zone_1)           | On-Warn   | On-Nostat | On-Nostat |On-Nostat    | On-Nostat   | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x2 (Zone_2)           | On-Idle   | On-Warn   | On-Nostat |On-Nostat    | On-Nostat   | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x3 (Zone_3)           | On-Idle   | On-Warn   | On-Nostat | On-Nostat   | On-Nostat   | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x4 (Zone_4)           | On-Idle   | On-Idle   | On-Warn   |On-Nostat    | On-Nostat   | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x5 (Zone_5)           | On-Idle   | On-Idle   | On-Warn   |On-Nostat    | On-Nostat   | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x6 (Zone_6)           | On-Idle   | On-Idle   | On-Idle   |On-Warn      | On-Nostat   | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x7 (Zone_7)           | On-Idle   | On-Idle   | On-Idle   |On-Warn      | On-Nostat   | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x8 (Zone_8)           | On-Idle   | On-Idle   | On-Idle   |On-Idle      | On-Warn     | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0x9 (Zone_9)           | On-Idle   | On-Idle   | On-Idle   |On-Idle      | On-Warn     | On-Nostat |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xA (Zone_10)          | On-Idle   | On-Idle   | On-Idle   |On-Idle      | On-Idle     | On-Warn   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xB (Zone_11)          | On-Idle   | On-Idle   | On-Idle   |On-Idle      | On-Idle     | On-Warn   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xC (Zone_12)          | On-Idle   | On-Idle   | On-Idle   |On-Idle      | On-Idle     | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xD (Zone_13)          | On-Idle   | On-Idle   | On-Idle   |On-Idle      | On-Idle     | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xE (Zone_14)          | On-Idle   | On-Idle   | On-Idle   |On-Idle      | On-Idle     | On-Idle   |
      |!0x0C, 0x08, 0x0D, 0x0F   | 0xF (Zone_15)          | On-Idle   | On-Idle   | On-Idle   |On-Idle      | On-Idle     | On-Idle   |
      |0x0C, 0x08,               | X                      | On-Trailer| On-Trailer| On-Trailer|On-Trailer   | On-Trailer  | On-Trailer|
      |0x0D, 0x0F                | 0x1 (Zone_1)           | On-Blkd   | On-Nostat |On-Nostat  |On-Nostat    | On-Nostat   | On-Nostat |
      |0x0D, 0x0F                | 0x0 (Off)              | On-Nostat | On-Nostat |On-Nostat  |On-Nostat    | On-Nostat   | On-Nostat |
      |All Other Cases           |All Other Cases         | Inactive  | Inactive  | Inactive  |Inactive     | Inactive    | Inactive  |

#------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
# This scenario covers PDC signals from Front Right Corner sensors Signal Processing - Positionals FPA_OL_1, FPA_OL_2
# which use a state encoding where $1-$F map to Zone_1 through Zone_15 and other cases to update the display positions
#SPSS Requirement Covers:CAMERA-FUR-REQ-130468

Scenario Outline: Front Left Corner Parking Aid Zone Display
   Given the IVISystem is configured with PDC HMI ("Config Bit = DE07, Byte = 1, Bit = 7") 
    When the Parking Aid message request <PrkAidMsgTxt_D_Rq> is received from ADASSystem
    And the Front Left Corner Parking Aid sensor status <PrkAidSnsFlCrnr_D_Stat> is received from ADASSystem
    Then the IVISystem shall update the Front Left Corner Parking Aid display position 1 to <FPA_OL_1>
    And the IVISystem shall update the Front Left Corner Parking Aid display position 2 to <FPA_OL_2>


    Examples:
      |PrkAidMsgTxt_D_Rq   | PrkAidSnsFlCrnr_D_Stat | FPA_OL_1  | FPA_OL_2  |
      |!0x0E, 0x08, 0x0F   | 0x0 (Off)              | Inactive  | Inactive  | 
      |!0x0E, 0x08, 0x0F   | 0x1 (Zone_1)           | On-Warn   | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x2 (Zone_2)           | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x3 (Zone_3)           | On-Idle   | On-Warn   |
      |!0x0E, 0x08, 0x0F   | 0x4 (Zone_4)           | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0x5 (Zone_5)           | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0x6 (Zone_6)           | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0x7 (Zone_7)           | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0x8 (Zone_8)           | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0x9 (Zone_9)           | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xA (Zone_10)          | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xB (Zone_11)          | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xC (Zone_12)          | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xD (Zone_13)          | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xE (Zone_14)          | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xF (Zone_15)          | On-Idle   | On-Idle   | 
      |0x0E, 0x08, 0x0F    | 0x1 (Zone_1)           | On-Blkd   | On-Nostat |
      |0x0E, 0x08, 0x0F    | 0x0 (Off)              | On-Nostat | On-Nostat |
      |All Other Cases     |All Other Cases         | Inactive  | Inactive  | 

#------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
# This scenario covers PDC signals from Left Corner sensors Signal Processing - Positionals FPA_OR_1, FPA_OR_2
# which use a state encoding where $1-$F map to Zone_1 through Zone_15 and other cases to update the display positions
#SPSS Requirement Covers:CAMERA-FUR-REQ-130472

Scenario Outline: Front Right Corner Parking Aid Zone Display
   Given the IVISystem is configured with PDC HMI ("Config Bit = DE07, Byte = 1, Bit = 7") 
    When the Parking Aid message request <PrkAidMsgTxt_D_Rq> is received from ADASSystem
    And the Front Right Corner Parking Aid sensor status <PrkAidSnsFrCrnr_D_Stat> is received from ADASSystem
    Then the IVISystem shall update the Front Right Corner Parking Aid display position 1 to <FPA_OR_1>
    And the IVISystem shall update the Front Right Corner Parking Aid display position 2 to <FPA_OR_2>


    Examples:
      |PrkAidMsgTxt_D_Rq   | PrkAidSnsFrCrnr_D_Stat | FPA_OR_1  | FPA_OR_2  |
      |!0x0E, 0x08, 0x0F   | 0x0 (Off)              | Inactive  | Inactive  | 
      |!0x0E, 0x08, 0x0F   | 0x1 (Zone_1)           | On-Warn   | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x2 (Zone_2)           | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x3 (Zone_3)           | On-Idle   | On-Warn   |
      |!0x0E, 0x08, 0x0F   | 0x4 (Zone_4)           | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0x5 (Zone_5)           | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0x6 (Zone_6)           | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0x7 (Zone_7)           | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0x8 (Zone_8)           | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0x9 (Zone_9)           | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xA (Zone_10)          | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xB (Zone_11)          | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xC (Zone_12)          | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xD (Zone_13)          | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xE (Zone_14)          | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xF (Zone_15)          | On-Idle   | On-Idle   | 
      |0x0E, 0x08, 0x0F    | 0x1 (Zone_1)           | On-Blkd   | On-Nostat |
      |0x0E, 0x08, 0x0F    | 0x0 (Off)              | On-Nostat | On-Nostat |
      |All Other Cases      |All Other Cases        | Inactive  | Inactive  | 

#------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
# This scenario covers PDC signals from Front Left Center sensors Signal Processing - Positionals FPA_IL_1, FPA_IL_2, FPA_IL_3
# which use a state encoding where $1-$F map to Zone_1 through Zone_15 and other cases to update the display positions
#SPSS Requirement Covers:CAMERA-FUR-REQ-130469

Scenario Outline: Front Left Center Parking Aid Zone Display
    Given the IVISystem is configured with PDC HMI ("Config Bit = DE07, Byte = 1, Bit = 7") 
    When the Parking Aid message request <PrkAidMsgTxt_D_Rq> is received from ADASSystem
    And the Front Left Center Parking Aid sensor status <PrkAidSnsFlCntr_D_Stat> is received from ADASSystem
    Then the IVISystem shall update the Front Left Center Parking Aid display position 1 to <FPA_IL_1>
    And the IVISystem shall update the Front Left Center Parking Aid display position 2 to <FPA_IL_2>
    And the IVISystem shall update the Front Left Center Parking Aid display position 3 to <FPA_IL_3>

    Examples:
      |PrkAidMsgTxt_D_Rq   | PrkAidSnsFlCntr_D_Stat | FPA_IL_1  | FPA_IL_2  | FPA_IL_3  |
      |!0x0E, 0x08, 0x0F   | 0x0 (Off)              | Inactive  | Inactive  |  Inactive |
      |!0x0E, 0x08, 0x0F   | 0x1 (Zone_1)           | On-Warn   | On-Nostat | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x2 (Zone_2)           | On-Idle   | On-Warn   | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x3 (Zone_3)           | On-Idle   | On-Warn   | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x4 (Zone_4)           | On-Idle   | On-Idle   | On-Warn   |
      |!0x0E, 0x08, 0x0F   | 0x5 (Zone_5)           | On-Idle   | On-Idle   | On-Warn   |
      |!0x0E, 0x08, 0x0F   | 0x6 (Zone_6)           | On-Idle   | On-Idle   | On-Idle   |
      |!0x0E, 0x08, 0x0F   | 0x7 (Zone_7)           | On-Idle   | On-Idle   | On-Idle   |
      |!0x0E, 0x08, 0x0F   | 0x8 (Zone_8)           | On-Idle   | On-Idle   | On-Idle   |
      |!0x0E, 0x08, 0x0F   | 0x9 (Zone_9)           | On-Idle   | On-Idle   | On-Idle   |
      |!0x0E, 0x08, 0x0F   | 0xA (Zone_10)          | On-Idle   | On-Idle   | On-Idle   |
      |!0x0E, 0x08, 0x0F   | 0xB (Zone_11)          | On-Idle   | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xC (Zone_12)          | On-Idle   | On-Idle   | On-Idle   |
      |!0x0E, 0x08, 0x0F   | 0xD (Zone_13)          | On-Idle   | On-Idle   | On-Idle   |
      |!0x0E, 0x08, 0x0F   | 0xE (Zone_14)          | On-Idle   | On-Idle   | On-Idle   |
      |!0x0E, 0x08, 0x0F   | 0xF (Zone_15)          | On-Idle   | On-Idle   | On-Idle   |
      |0x0E, 0x08, 0x0F    | 0x1 (Zone_1)           | On-Blkd   | On-Nostat | On-Nostat |
      |0x0E, 0x08, 0x0F    | 0x0 (Off)              | On-Nostat | On-Nostat | On-Nostat |
      |All Other Cases      |All Other Cases        | Inactive  | Inactive  | Inactive  | 

#------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
# This scenario covers PDC signals from Front right Center Corner sensors Signal Processing - Positionals FPA_IR_1, FPA_IR_2, FPA_IR_3
# which use a state encoding where $1-$F map to Zone_1 through Zone_15 and other cases to update the display positions
#SPSS Requirement Covers:CAMERA-FUR-REQ-130470

Scenario Outline: Front Right Center Parking Aid Zone Display
    Given the IVISystem is configured with PDC HMI ("Config Bit = DE07, Byte = 1, Bit = 7") 
    When the Parking Aid message request <PrkAidMsgTxt_D_Rq> is received from ADASSystem
    And the Front Right Center Parking Aid sensor status <PrkAidSnsFrCntr_D_Stat> is received from ADASSystem
    Then the IVISystem shall update the Front Right Center Parking Aid display position 1 to <FPA_IR_1>
    And the IVISystem shall update the Front Right Center Parking Aid display position 2 to <FPA_IR_2>
    And the IVISystem shall update the Front Right Center Parking Aid display position 3 to <FPA_IR_3>

    Examples:
      |PrkAidMsgTxt_D_Rq   | PrkAidSnsFlCntr_D_Stat | FPA_IR_1  | FPA_IR_2  | FPA_ILR3  |
      |!0x0E, 0x08, 0x0F   | 0x0 (Off)              | Inactive  | Inactive  |  Inactive |
      |!0x0E, 0x08, 0x0F   | 0x1 (Zone_1)           | On-Warn   | On-Nostat | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x2 (Zone_2)           | On-Idle   | On-Warn   | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x3 (Zone_3)           | On-Idle   | On-Warn   | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x4 (Zone_4)           | On-Idle   | On-Idle   | On-Warn   |
      |!0x0E, 0x08, 0x0F   | 0x5 (Zone_5)           | On-Idle   | On-Idle   | On-Warn   |
      |!0x0E, 0x08, 0x0F   | 0x6 (Zone_6)           | On-Idle   | On-Idle   | On-Idle   |
      |!0x0E, 0x08, 0x0F   | 0x7 (Zone_7)           | On-Idle   | On-Idle   | On-Idle   |
      |!0x0E, 0x08, 0x0F   | 0x8 (Zone_8)           | On-Idle   | On-Idle   | On-Idle   |
      |!0x0E, 0x08, 0x0F   | 0x9 (Zone_9)           | On-Idle   | On-Idle   | On-Idle   |
      |!0x0E, 0x08, 0x0F   | 0xA (Zone_10)          | On-Idle   | On-Idle   | On-Idle   |
      |!0x0E, 0x08, 0x0F   | 0xB (Zone_11)          | On-Idle   | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xC (Zone_12)          | On-Idle   | On-Idle   | On-Idle   |
      |!0x0E, 0x08, 0x0F   | 0xD (Zone_13)          | On-Idle   | On-Idle   | On-Idle   |
      |!0x0E, 0x08, 0x0F   | 0xE (Zone_14)          | On-Idle   | On-Idle   | On-Idle   |
      |!0x0E, 0x08, 0x0F   | 0xF (Zone_15)          | On-Idle   | On-Idle   | On-Idle   |
      |0x0E, 0x08, 0x0F    | 0x1 (Zone_1)           | On-Blkd   | On-Nostat | On-Nostat |
      |0x0E, 0x08, 0x0F    | 0x0 (Off)              | On-Nostat | On-Nostat | On-Nostat |
      |All Other Cases      |All Other Cases        | Inactive  | Inactive  | Inactive  | 

#------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
# This scenario covers PDC signals Side Left sensors1 Signal Processing - Positionals SPA_L1_1, SPA_L1_2
# which use a state encoding where $1-$F map to Zone_1 through Zone_15 and other cases to update the display positions
#SPSS Requirement Covers:CAMERA-FUR-REQ-130474
    
  Scenario Outline: Side Left 1 Parking Aid Zone Display
    Given the IVISystem is configured with PDC HMI ("Config Bit = DE07, Byte = 1, Bit = 7") 
    When the Parking Aid message request <PrkAidMsgTxt_D_Rq> is received from ADASSystem
    And the Side Left 1 Parking Aid sensor status <SidePrkSnsL1_D_Stat> is received from ADASSystem
    Then the IVISystem shall update the Side Left 1 Parking Aid display position 1 to <SPA_L1_1>
    And the IVISystem shall update the Side Left 1 Parking Aid display position 2 to <SPA_L1_2>


    Examples:
      |PrkAidMsgTxt_D_Rq   | SidePrkSnsL1_D_Stat      | SPA_L1_1  | SPA_L1_2  |
      |!0x0E, 0x08, 0x0F   | 0x0 (Off)                | Inactive  | Inactive  | 
      |!0x0E, 0x08, 0x0F   | 0x1 (Zone_1)             | On-Warn   | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x2 (Zone_2)             | On-Warn   | On-Nostat | 
      |!0x0E, 0x08, 0x0F   | 0x3 (Zone_3)             | On-Warn   | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x4 (Zone_4)             | On-Warn   | On-Nostat | 
      |!0x0E, 0x08, 0x0F   | 0x5 (Zone_5)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x6 (Zone_6)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x7 (Zone_7)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x8 (Zone_8)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x9 (Zone_9)             | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xA (Zone_10)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xB (Zone_11)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xC (Zone_12)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xD (NoObjectInSector)   | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xE (NotFullyScannedYet) | Inactive  | Inactive  | 
      |!0x0E, 0x08, 0x0F   | 0xF (NotUsed)            | Inactive  | Inactive  | 
      |0x0E, 0x08, 0x0F    | 0x1 (Zone_1)             | On-Blkd   | On-Nostat |
      |0x0E, 0x08, 0x0F    | 0x0 (Off)                | On-Nostat | On-Nostat |
      |All Other Cases      |All Other Cases          | Inactive  | Inactive  |   

#------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
# This scenario covers PDC signals Side Left sensors2 Signal Processing - Positionals SPA_L2_1, SPA_L2_2
# which use a state encoding where $1-$F map to Zone_1 through Zone_15 and other cases to update the display positions
#SPSS Requirement Covers:CAMERA-FUR-REQ-130475
    
  Scenario Outline: Side Left 2 Parking Aid Zone Display
    Given the IVISystem is configured with PDC HMI ("Config Bit = DE07, Byte = 1, Bit = 7") 
    When the Parking Aid message request <PrkAidMsgTxt_D_Rq> is received from ADASSystem
    And the Side Left 2 Parking Aid sensor status <SidePrkSnsL2_D_Stat> is received from ADASSystem
    Then the IVISystem shall update the Side Left 2 Parking Aid display position 1 to <SPA_L2_1>
    And the IVISystem shall update the Side Left 2 Parking Aid display position 2 to <SPA_L2_2>


    Examples:
      |PrkAidMsgTxt_D_Rq   | SidePrkSnsL2_D_Stat      | SPA_L2_1  | SPA_L2_2  |
      |!0x0E, 0x08, 0x0F   | 0x0 (Off)                | Inactive  | Inactive  | 
      |!0x0E, 0x08, 0x0F   | 0x1 (Zone_1)             | On-Warn   | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x2 (Zone_2)             | On-Warn   | On-Nostat | 
      |!0x0E, 0x08, 0x0F   | 0x3 (Zone_3)             | On-Warn   | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x4 (Zone_4)             | On-Warn   | On-Nostat | 
      |!0x0E, 0x08, 0x0F   | 0x5 (Zone_5)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x6 (Zone_6)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x7 (Zone_7)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x8 (Zone_8)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x9 (Zone_9)             | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xA (Zone_10)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xB (Zone_11)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xC (Zone_12)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xD (NoObjectInSector)   | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xE (NotFullyScannedYet) | Inactive  | Inactive  | 
      |!0x0E, 0x08, 0x0F   | 0xF (NotUsed)            | Inactive  | Inactive  | 
      |0x0E, 0x08, 0x0F    | 0x1 (Zone_1)             | On-Blkd   | On-Nostat |
      |0x0E, 0x08, 0x0F    | 0x0 (Off)                | On-Nostat | On-Nostat |
      |All Other Cases      |All Other Cases          | Inactive  | Inactive  | 

#------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
# This scenario covers PDC signals Side Left sensors3 Signal Processing - Positionals SPA_L3_1, SPA_L3_2
# which use a state encoding where $1-$F map to Zone_1 through Zone_15 and other cases to update the display positions
#SPSS Requirement Covers:CAMERA-FUR-REQ-130478

  Scenario Outline: Side Left 3 Parking Aid Zone Display
    Given the IVISystem is configured with PDC HMI ("Config Bit = DE07, Byte = 1, Bit = 7") 
    When the Parking Aid message request <PrkAidMsgTxt_D_Rq> is received from ADASSystem
    And the Side Left 3 Parking Aid sensor status <SidePrkSnsL3_D_Stat> is received from ADASSystem
    Then the IVISystem shall update the Side Left 3 Parking Aid display position 1 to <SPA_L3_1>
    And the IVISystem shall update the Side Left 3 Parking Aid display position 2 to <SPA_L3_2>


    Examples:
      |PrkAidMsgTxt_D_Rq   | SidePrkSnsL3_D_Stat      | SPA_L3_1  | SPA_L3_2  |
      |!0x0E, 0x08, 0x0F   | 0x0 (Off)                | Inactive  | Inactive  | 
      |!0x0E, 0x08, 0x0F   | 0x1 (Zone_1)             | On-Warn   | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x2 (Zone_2)             | On-Warn   | On-Nostat | 
      |!0x0E, 0x08, 0x0F   | 0x3 (Zone_3)             | On-Warn   | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x4 (Zone_4)             | On-Warn   | On-Nostat | 
      |!0x0E, 0x08, 0x0F   | 0x5 (Zone_5)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x6 (Zone_6)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x7 (Zone_7)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x8 (Zone_8)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x9 (Zone_9)             | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xA (Zone_10)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xB (Zone_11)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xC (Zone_12)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xD (NoObjectInSector)   | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xE (NotFullyScannedYet) | Inactive  | Inactive  | 
      |!0x0E, 0x08, 0x0F   | 0xF (NotUsed)            | Inactive  | Inactive  | 
      |0x0E, 0x08, 0x0F    | 0x1 (Zone_1)             | On-Blkd   | On-Nostat |
      |0x0E, 0x08, 0x0F    | 0x0 (Off)                | On-Nostat | On-Nostat |
      |All Other Cases      |All Other Cases          | Inactive  | Inactive  | 

#------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
# This scenario covers PDC signals Side Left sensors4 Signal Processing - Positionals SPA_L4_1, SPA_L4_2
# which use a state encoding where $1-$F map to Zone_1 through Zone_15 and other cases to update the display positions
#SPSS Requirement Covers:CAMERA-FUR-REQ-130480

  Scenario Outline: Side Left 4 Parking Aid Zone Display
    Given the IVISystem is configured with PDC HMI ("Config Bit = DE07, Byte = 1, Bit = 7") 
    When the Parking Aid message request <PrkAidMsgTxt_D_Rq> is received from ADASSystem
    And the Side Left 4 Parking Aid sensor status <SidePrkSnsL4_D_Stat> is received from ADASSystem
    Then the IVISystem shall update the Side Left 4 Parking Aid display position 1 to <SPA_L4_1>
    And the IVISystem shall update the Side Left 4 Parking Aid display position 2 to <SPA_L4_2>


    Examples:
      |PrkAidMsgTxt_D_Rq   | SidePrkSnsL4_D_Stat      | SPA_L4_1  | SPA_L4_2  |
      |!0x0E, 0x08, 0x0F   | 0x0 (Off)                | Inactive  | Inactive  | 
      |!0x0E, 0x08, 0x0F   | 0x1 (Zone_1)             | On-Warn   | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x2 (Zone_2)             | On-Warn   | On-Nostat | 
      |!0x0E, 0x08, 0x0F   | 0x3 (Zone_3)             | On-Warn   | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x4 (Zone_4)             | On-Warn   | On-Nostat | 
      |!0x0E, 0x08, 0x0F   | 0x5 (Zone_5)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x6 (Zone_6)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x7 (Zone_7)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x8 (Zone_8)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x9 (Zone_9)             | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xA (Zone_10)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xB (Zone_11)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xC (Zone_12)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xD (NoObjectInSector)   | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xE (NotFullyScannedYet) | Inactive  | Inactive  | 
      |!0x0E, 0x08, 0x0F   | 0xF (NotUsed)            | Inactive  | Inactive  | 
      |0x0E, 0x08, 0x0F    | 0x1 (Zone_1)             | On-Blkd   | On-Nostat |
      |0x0E, 0x08, 0x0F    | 0x0 (Off)                | On-Nostat | On-Nostat |
      |All Other Cases      |All Other Cases          | Inactive  | Inactive  | 

#------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
# This scenario covers PDC signals Side Right sensors1 Signal Processing - Positionals SPA_R1_1, SPA_R1_2
# which use a state encoding where $1-$F map to Zone_1 through Zone_15 and other cases to update the display positions
#SPSS Requirement Covers:CAMERA-FUR-REQ-130475
    
  Scenario Outline: Side Right 1 Parking Aid Zone Display
    Given the IVISystem is configured with PDC HMI ("Config Bit = DE07, Byte = 1, Bit = 7") 
    When the Parking Aid message request <PrkAidMsgTxt_D_Rq> is received from ADASSystem
    And the Side Right 1 Parking Aid sensor status <SidePrkSnsR1_D_Stat> is received from ADASSystem
    Then the IVISystem shall update the Side Right 1 Parking Aid display position 1 to <SPA_R1_1>
    And the IVISystem shall update the Side Right 1 Parking Aid display position 2 to <SPA_R1_2>


    Examples:
      |PrkAidMsgTxt_D_Rq   | SidePrkSnsR1_D_Stat      | SPA_R1_1  | SPA_R1_2  |
      |!0x0E, 0x08, 0x0F   | 0x0 (Off)                | Inactive  | Inactive  | 
      |!0x0E, 0x08, 0x0F   | 0x1 (Zone_1)             | On-Warn   | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x2 (Zone_2)             | On-Warn   | On-Nostat | 
      |!0x0E, 0x08, 0x0F   | 0x3 (Zone_3)             | On-Warn   | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x4 (Zone_4)             | On-Warn   | On-Nostat | 
      |!0x0E, 0x08, 0x0F   | 0x5 (Zone_5)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x6 (Zone_6)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x7 (Zone_7)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x8 (Zone_8)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x9 (Zone_9)             | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xA (Zone_10)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xB (Zone_11)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xC (Zone_12)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xD (NoObjectInSector)   | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xE (NotFullyScannedYet) | Inactive  | Inactive  | 
      |!0x0E, 0x08, 0x0F   | 0xF (NotUsed)            | Inactive  | Inactive  | 
      |0x0E, 0x08, 0x0F    | 0x1 (Zone_1)             | On-Blkd   | On-Nostat |
      |0x0E, 0x08, 0x0F    | 0x0 (Off)                | On-Nostat | On-Nostat |
      |All Other Cases      |All Other Cases          | Inactive  | Inactive  |   

#------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
# This scenario covers PDC signals Side Right sensors2 Signal Processing - Positionals SPA_R2_1, SPA_R2_2
# which use a state encoding where $1-$F map to Zone_1 through Zone_15 and other cases to update the display positions
#SPSS Requirement Covers:CAMERA-FUR-REQ-130476
    
  Scenario Outline: Side Right 2 Parking Aid Zone Display
    Given the IVISystem is configured with PDC HMI ("Config Bit = DE07, Byte = 1, Bit = 7") 
    When the Parking Aid message request <PrkAidMsgTxt_D_Rq> is received from ADASSystem
    And the Side Right 2 Parking Aid sensor status <SidePrkSnsR2_D_Stat> is received from ADASSystem
    Then the IVISystem shall update the Side Right 2 Parking Aid display position 1 to <SPA_R2_1>
    And the IVISystem shall update the Side Right 2 Parking Aid display position 2 to <SPA_R2_2>


    Examples:
      |PrkAidMsgTxt_D_Rq   | SidePrkSnsR2_D_Stat      | SPA_R2_1  | SPA_R2_2  |
      |!0x0E, 0x08, 0x0F   | 0x0 (Off)                | Inactive  | Inactive  | 
      |!0x0E, 0x08, 0x0F   | 0x1 (Zone_1)             | On-Warn   | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x2 (Zone_2)             | On-Warn   | On-Nostat | 
      |!0x0E, 0x08, 0x0F   | 0x3 (Zone_3)             | On-Warn   | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x4 (Zone_4)             | On-Warn   | On-Nostat | 
      |!0x0E, 0x08, 0x0F   | 0x5 (Zone_5)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x6 (Zone_6)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x7 (Zone_7)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x8 (Zone_8)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x9 (Zone_9)             | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xA (Zone_10)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xB (Zone_11)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xC (Zone_12)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xD (NoObjectInSector)   | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xE (NotFullyScannedYet) | Inactive  | Inactive  | 
      |!0x0E, 0x08, 0x0F   | 0xF (NotUsed)            | Inactive  | Inactive  | 
      |0x0E, 0x08, 0x0F    | 0x1 (Zone_1)             | On-Blkd   | On-Nostat |
      |0x0E, 0x08, 0x0F    | 0x0 (Off)                | On-Nostat | On-Nostat |
      |All Other Cases      |All Other Cases          | Inactive  | Inactive  | 

#------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
# This scenario covers PDC signals Side Right sensors3 Signal Processing - Positionals SPA_R3_1, SPA_R3_2
# which use a state encoding where $1-$F map to Zone_1 through Zone_15 and other cases to update the display positions
#SPSS Requirement Covers:CAMERA-FUR-REQ-130479

 Scenario Outline: Side Right 3 Parking Aid Zone Display
    Given the IVISystem is configured with PDC HMI ("Config Bit = DE07, Byte = 1, Bit = 7") 
    When the Parking Aid message request <PrkAidMsgTxt_D_Rq> is received from ADASSystem
    And the Side Right 3 Parking Aid sensor status <SidePrkSnsR3_D_Stat> is received from ADASSystem
    Then the IVISystem shall update the Side Right 3 Parking Aid display position 1 to <SPA_R3_1>
    And the IVISystem shall update the Side Right 3 Parking Aid display position 2 to <SPA_R3_2>


    Examples:
      |PrkAidMsgTxt_D_Rq   | SidePrkSnsR3_D_Stat      | SPA_R3_1  | SPA_R3_2  |
      |!0x0E, 0x08, 0x0F   | 0x0 (Off)                | Inactive  | Inactive  | 
      |!0x0E, 0x08, 0x0F   | 0x1 (Zone_1)             | On-Warn   | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x2 (Zone_2)             | On-Warn   | On-Nostat | 
      |!0x0E, 0x08, 0x0F   | 0x3 (Zone_3)             | On-Warn   | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x4 (Zone_4)             | On-Warn   | On-Nostat | 
      |!0x0E, 0x08, 0x0F   | 0x5 (Zone_5)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x6 (Zone_6)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x7 (Zone_7)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x8 (Zone_8)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x9 (Zone_9)             | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xA (Zone_10)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xB (Zone_11)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xC (Zone_12)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xD (NoObjectInSector)   | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xE (NotFullyScannedYet) | Inactive  | Inactive  | 
      |!0x0E, 0x08, 0x0F   | 0xF (NotUsed)            | Inactive  | Inactive  | 
      |0x0E, 0x08, 0x0F    | 0x1 (Zone_1)             | On-Blkd   | On-Nostat |
      |0x0E, 0x08, 0x0F    | 0x0 (Off)                | On-Nostat | On-Nostat |
      |All Other Cases      |All Other Cases          | Inactive  | Inactive  | 

#------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
# This scenario covers PDC signals Side Right sensors4 Signal Processing - Positionals SPA_R4_1, SPA_R4_2
# which use a state encoding where $1-$F map to Zone_1 through Zone_15 and other cases to update the display positions
#SPSS Requirement Covers:CAMERA-FUR-REQ-130481

 Scenario Outline: Side Right 4 Parking Aid Zone Display
    Given the IVISystem is configured with PDC HMI ("Config Bit = DE07, Byte = 1, Bit = 7") 
    When the Parking Aid message request <PrkAidMsgTxt_D_Rq> is received from ADASSystem
    And the Side Right 4 Parking Aid sensor status <SidePrkSnsR4_D_Stat> is received from ADASSystem
    Then the IVISystem shall update the Side Right 4 Parking Aid display position 1 to <SPA_R4_1>
    And the IVISystem shall update the Side Right 4 Parking Aid display position 2 to <SPA_R4_2>


    Examples:
      |PrkAidMsgTxt_D_Rq   | SidePrkSnsR4_D_Stat      | SPA_R4_1  | SPA_R4_2  |
      |!0x0E, 0x08, 0x0F   | 0x0 (Off)                | Inactive  | Inactive  | 
      |!0x0E, 0x08, 0x0F   | 0x1 (Zone_1)             | On-Warn   | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x2 (Zone_2)             | On-Warn   | On-Nostat | 
      |!0x0E, 0x08, 0x0F   | 0x3 (Zone_3)             | On-Warn   | On-Nostat |
      |!0x0E, 0x08, 0x0F   | 0x4 (Zone_4)             | On-Warn   | On-Nostat | 
      |!0x0E, 0x08, 0x0F   | 0x5 (Zone_5)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x6 (Zone_6)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x7 (Zone_7)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x8 (Zone_8)             | On-Idle   | On-Warn   | 
      |!0x0E, 0x08, 0x0F   | 0x9 (Zone_9)             | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xA (Zone_10)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xB (Zone_11)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xC (Zone_12)            | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xD (NoObjectInSector)   | On-Idle   | On-Idle   | 
      |!0x0E, 0x08, 0x0F   | 0xE (NotFullyScannedYet) | Inactive  | Inactive  | 
      |!0x0E, 0x08, 0x0F   | 0xF (NotUsed)            | Inactive  | Inactive  | 
      |0x0E, 0x08, 0x0F    | 0x1 (Zone_1)             | On-Blkd   | On-Nostat |
      |0x0E, 0x08, 0x0F    | 0x0 (Off)                | On-Nostat | On-Nostat |
      |All Other Cases      |All Other Cases          | Inactive  | Inactive  | 

#------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
# This scenario covers PDC signals OUTLINE Signal Processing - Positionals OUTLINE
# which use a state encoding where $1-$F map to Zone_1 through Zone_15 and other cases to update the display positions
#SPSS Requirement Covers:CAMERA-FUR-REQ-130483

 Scenario Outline: SPositionals OUTLINE Parking Aid Zone Display*

    Given the IVISystem is configured with PDC HMI ("Config Bit = DE07, Byte = 1, Bit = 7") 
    And the Parking Aid message request (PrkAidMsgTxt_D_Rq) is irrelevant (X)
    When the IVISystem received <Sensor_Name> status value <Sensor_Value> from ADASSystem
    Then the IVISystem shall update Overall Parking Aid System OUTLINE <Outline_status> 

    Examples:
      | Sensor_Name                                        | Sensor_Value     | Outline_status | 
      | Rear Left Corner Sensor (PrkAidSnsRlCrnr_D_Stat)   | 0x1              | On-Warn        |
      | Rear Left Center Sensor (PrkAidSnsRlCntr_D_Stat)   | 0x1              | On-Warn        |
      | Rear Right Center Sensor (PrkAidSnsRrCntr_D_Stat)  | 0x1              | On-Warn        |
      | Rear Right Corner Sensor (PrkAidSnsRrCrnr_D_Stat)  | 0x1              | On-Warn        |
      | Front Left Corner Sensor (PrkAidSnsFlCrnr_D_Stat)  | 0x1              | On-Warn        |
      | Front Left Center Sensor (PrkAidSnsFlCntr_D_Stat)  | 0x1              | On-Warn        |
      | Front Right Center Sensor (PrkAidSnsFrCntr_D_Stat) | 0x1              | On-Warn        |
      | Front Right Corner Sensor (PrkAidSnsFrCrnr_D_Stat) | 0x1              | On-Warn        |
      | Side Parking Sensor Left 1 (SidePrkSnsL1_D_Stat)   | 0x1-4            | On-Warn        |
      | Side Parking Sensor Right 1 (SidePrkSnsR1_D_Stat)  | 0x1-4            | On-Warn        |
      | Side Parking Sensor Left 2 (SidePrkSnsL2_D_Stat)   | 0x1-4            | On-Warn        |
      | Side Parking Sensor Right 2 (SidePrkSnsR2_D_Stat)  | 0x1-4            | On-Warn        |
      | Side Parking Sensor Left 3 (SidePrkSnsL3_D_Stat)   | 0x1-4            | On-Warn        |
      | Side Parking Sensor Right 3 (SidePrkSnsR3_D_Stat)  | 0x1-4            | On-Warn        |
      | Side Parking Sensor Left 4 (SidePrkSnsL4_D_Stat)   | 0x1-4            | On-Warn        |
      | Side Parking Sensor Right 4 (SidePrkSnsR4_D_Stat)  | 0x1-4            | On-Warn        |
      | Rear Left Corner Sensor (PrkAidSnsRlCrnr_D_Stat)   | All Other Cases  | Inactive       |
      | Rear Left Center Sensor (PrkAidSnsRlCntr_D_Stat)   | All Other Cases  | Inactive       |
      | Rear Right Center Sensor (PrkAidSnsRrCntr_D_Stat)  | All Other Cases  | Inactive       |
      | Rear Right Corner Sensor (PrkAidSnsRrCrnr_D_Stat)  | All Other Cases  | Inactive       |
      | Front Left Corner Sensor (PrkAidSnsFlCrnr_D_Stat)  | All Other Cases  | Inactive       |
      | Front Left Center Sensor (PrkAidSnsFlCntr_D_Stat)  | All Other Cases  | Inactive       |
      | Front Right Center Sensor (PrkAidSnsFrCntr_D_Stat) | All Other Cases  | Inactive       |
      | Front Right Corner Sensor (PrkAidSnsFrCrnr_D_Stat) | All Other Cases  | Inactive       |
      | Side Parking Sensor Left 1 (SidePrkSnsL1_D_Stat)   | All Other Cases  | Inactive       |
      | Side Parking Sensor Right 1 (SidePrkSnsR1_D_Stat)  | All Other Cases  | Inactive       |
      | Side Parking Sensor Left 2 (SidePrkSnsL2_D_Stat)   | All Other Cases  | Inactive       |
      | Side Parking Sensor Right 2 (SidePrkSnsR2_D_Stat)  | All Other Cases  | Inactive       |
      | Side Parking Sensor Left 3 (SidePrkSnsL3_D_Stat)   | All Other Cases  | Inactive       |
      | Side Parking Sensor Right 3 (SidePrkSnsR3_D_Stat)  | All Other Cases  | Inactive       |
      | Side Parking Sensor Left 4 (SidePrkSnsL4_D_Stat)   | All Other Cases  | Inactive       |
      | Side Parking Sensor Right 4 (SidePrkSnsR4_D_Stat)  | All Other Cases  | Inactive       |

