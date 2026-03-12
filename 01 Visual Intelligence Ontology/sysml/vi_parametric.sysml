// ═══════════════════════════════════════════════════════════════════
// Visual Intelligence Reference Architecture — Parametric Diagram
// SysML v2 Textual Notation  |  Version: 0.1
// ═══════════════════════════════════════════════════════════════════
//
// Defines performance constraint equations and budget allocations
// for the VI solution system. Enables trade-off analysis between
// latency, throughput, accuracy, and cost.

package VISolution {

    package Constraints {

        // ═══ VALUE TYPES ═════════════════════════════════════════

        attribute def TimeMs { attribute value : Real; }
        attribute def PartsPerMin { attribute value : Real; }
        attribute def Percentage { attribute value : Real; }
        attribute def Pixels { attribute value : Integer; }
        attribute def BytesPerSec { attribute value : Real; }
        attribute def Dollars { attribute value : Real; }

        // ═══ LATENCY BUDGET CONSTRAINT ═══════════════════════════

        constraint def LatencyBudget {
            doc /* The sum of all pipeline stage latencies must not
                   exceed the end-to-end latency requirement.

                   t_total = t_acquire + t_preprocess + t_extract
                           + t_detect + t_interpret + t_decide
                           + t_overhead

                   CONSTRAINT: t_total <= t_budget */

            attribute t_acquire : TimeMs;
            attribute t_preprocess : TimeMs;
            attribute t_extract : TimeMs;
            attribute t_detect : TimeMs;
            attribute t_interpret : TimeMs;
            attribute t_decide : TimeMs;
            attribute t_overhead : TimeMs;    // comms, serialisation
            attribute t_budget : TimeMs;      // requirement

            assert constraint {
                t_acquire.value + t_preprocess.value + t_extract.value
                + t_detect.value + t_interpret.value + t_decide.value
                + t_overhead.value <= t_budget.value
            }
        }

        // ═══ THROUGHPUT CONSTRAINT ═══════════════════════════════

        constraint def ThroughputConstraint {
            doc /* Sustained throughput must meet or exceed the
                   production line rate.

                   throughput_actual = 60000 / t_cycle_ms

                   CONSTRAINT: throughput_actual >= throughput_required */

            attribute t_cycle : TimeMs;                // per-part cycle time
            attribute throughput_required : PartsPerMin;

            assert constraint {
                (60000.0 / t_cycle.value) >= throughput_required.value
            }
        }

        // ═══ ACCURACY CONSTRAINT ═════════════════════════════════

        constraint def AccuracyConstraint {
            doc /* Detection/classification accuracy must meet the
                   acceptance criteria defined in the validation
                   methodology.

                   Combined system accuracy:
                   accuracy_system = accuracy_detection * accuracy_classification

                   CONSTRAINT: accuracy_system >= accuracy_required */

            attribute accuracy_detection : Percentage;
            attribute accuracy_classification : Percentage;
            attribute accuracy_required : Percentage;

            assert constraint {
                (accuracy_detection.value / 100.0)
                * (accuracy_classification.value / 100.0)
                * 100.0 >= accuracy_required.value
            }
        }

        // ═══ BANDWIDTH CONSTRAINT ════════════════════════════════

        constraint def BandwidthConstraint {
            doc /* Image data rate must not exceed the available
                   interface bandwidth.

                   data_rate = width * height * bitDepth * channels
                             * frameRate / 8

                   CONSTRAINT: data_rate <= bandwidth_available */

            attribute width : Pixels;
            attribute height : Pixels;
            attribute bitDepth : Integer;
            attribute channels : Integer;
            attribute frameRate : Real;         // fps
            attribute bandwidth_available : BytesPerSec;

            assert constraint {
                (width.value * height.value * bitDepth * channels
                 * frameRate / 8.0) <= bandwidth_available.value
            }
        }

        // ═══ CONFIDENCE GATING CONSTRAINT ════════════════════════

        constraint def ConfidenceGating {
            doc /* Defines the three decision zones based on
                   confidence thresholds.

                   auto_accept:  confidence >= threshold_high
                   human_review: threshold_low <= confidence < threshold_high
                   auto_reject:  confidence < threshold_low

                   CONSTRAINT: threshold_low < threshold_high
                   CONSTRAINT: 0 <= threshold_low
                   CONSTRAINT: threshold_high <= 1 */

            attribute threshold_low : Real;
            attribute threshold_high : Real;

            assert constraint { threshold_low < threshold_high }
            assert constraint { 0.0 <= threshold_low }
            assert constraint { threshold_high <= 1.0 }
        }

        // ═══ DRIFT DETECTION SENSITIVITY ═════════════════════════

        constraint def DriftSensitivity {
            doc /* Trade-off between drift detection speed and
                   false alarm rate.

                   detection_delay ∝ 1 / sensitivity
                   false_alarm_rate ∝ sensitivity

                   CONSTRAINT: detection_delay <= max_detection_cycles
                   CONSTRAINT: false_alarm_rate <= max_false_alarm_rate */

            attribute sensitivity : Real;              // 0–1
            attribute max_detection_cycles : Integer;
            attribute max_false_alarm_rate : Percentage;
        }

        // ═══ ROI CONSTRAINT ══════════════════════════════════════

        constraint def ROIConstraint {
            doc /* Return on investment must be positive within
                   the payback period.

                   net_benefit = (defect_cost_avoided + labour_saved
                                + throughput_gain_value)
                               - (hardware_cost + software_cost
                                + integration_cost + ongoing_ops_cost)

                   CONSTRAINT: net_benefit > 0 within payback_months */

            attribute defect_cost_avoided : Dollars;
            attribute labour_saved : Dollars;
            attribute throughput_gain_value : Dollars;
            attribute hardware_cost : Dollars;
            attribute software_cost : Dollars;
            attribute integration_cost : Dollars;
            attribute ongoing_ops_cost : Dollars;
            attribute payback_months : Integer;

            assert constraint {
                (defect_cost_avoided.value + labour_saved.value
                 + throughput_gain_value.value)
                - (hardware_cost.value + software_cost.value
                   + integration_cost.value + ongoing_ops_cost.value)
                > 0.0
            }
        }

        // ═══ CONSTRAINT BINDINGS TO SYSTEM ═══════════════════════

        part viSystemConstrained : VISolutionSystem {
            doc /* Constraint bindings: each parametric constraint
                   is bound to the relevant system attributes. */

            // Latency budget bound to pipeline stages
            assert latencyBudget : LatencyBudget {
                bind t_acquire = sensing.acquisitionLatency;
                bind t_preprocess = perception.preprocessLatency;
                bind t_extract = perception.extractionLatency;
                bind t_detect = representation.detectionLatency;
                bind t_interpret = meaning.classificationLatency;
                bind t_decide = task.decisionLatency;
                bind t_budget = endToEndLatency;
            }

            // Throughput bound to cycle time
            assert throughput : ThroughputConstraint {
                bind t_cycle = endToEndLatency;
                bind throughput_required = systemThroughput;
            }

            // Accuracy bound to pipeline stages
            assert accuracy : AccuracyConstraint {
                bind accuracy_detection = representation.detectionAccuracy;
                bind accuracy_classification = meaning.classificationAccuracy;
                bind accuracy_required = overallAccuracy;
            }

            // Bandwidth bound to sensor parameters
            assert bandwidth : BandwidthConstraint {
                bind width = sensing.cameras.resolutionX;
                bind height = sensing.cameras.resolutionY;
                bind bitDepth = sensing.cameras.bitDepth;
                bind frameRate = sensing.cameras.maxFrameRate;
            }

            // Confidence gating bound to decision engine
            assert gating : ConfidenceGating {
                bind threshold_low = task.decisionEngine.confidenceGate;
            }
        }
    }
}
