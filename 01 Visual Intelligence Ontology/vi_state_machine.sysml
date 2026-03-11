// ═══════════════════════════════════════════════════════════════════
// Visual Intelligence Reference Architecture — State Machine Diagram
// SysML v2 Textual Notation  |  Version: 0.1
// ═══════════════════════════════════════════════════════════════════
//
// Models the operational lifecycle of a VI solution system through
// its key states and transitions.

package VISolution {

    package StateMachines {

        // ═══ SYSTEM LIFECYCLE STATE MACHINE ══════════════════════

        state def VISystemLifecycle {
            doc /* Top-level state machine for the VI solution system.
                   Governs transitions from initial setup through
                   normal operation, degraded modes, and maintenance. */

            // ── States ───────────────────────────────────────

            state initialising {
                doc /* System boot: load configuration, initialise
                       hardware drivers, establish connections. */
                entry action loadConfig;
                entry action initDrivers;
            }

            state calibrating {
                doc /* Camera calibration, illumination verification,
                       coordinate system alignment, reference image
                       acquisition. */
                entry action runCalibrationSequence;
                do action verifyCalibration;
            }

            state ready {
                doc /* System is calibrated, models loaded, and
                       awaiting production triggers. Idle state. */
                entry action loadModels;
                entry action armTrigger;
            }

            state running {
                doc /* Active inspection mode. Processing triggers,
                       executing the inspection pipeline, emitting
                       decisions. This is a composite state containing
                       the inspection cycle. */

                state acquiring {
                    doc /* Waiting for or processing a trigger event. */
                }

                state processing {
                    doc /* Executing the L1→L5 pipeline on an acquired
                           frame. */
                }

                state reporting {
                    doc /* Logging results, sending decisions, updating
                           telemetry. */
                }

                // Internal cycle
                entry state acquiring;
                transition acquiring_to_processing
                    from acquiring to processing
                    when triggerReceived;
                transition processing_to_reporting
                    from processing to reporting
                    when inferenceComplete;
                transition reporting_to_acquiring
                    from reporting to acquiring
                    when reportingComplete;
            }

            state degraded {
                doc /* System is operational but with reduced capability.
                       Examples: model drift detected (warning level),
                       one camera in a multi-camera station offline,
                       latency budget exceeded. Inspections continue
                       with increased human oversight. */
                entry action enableEnhancedMonitoring;
                entry action notifyOperator;

                state driftWarning {
                    doc /* Model drift above warning threshold but
                           below critical. Inference continues with
                           flagged confidence scores. */
                }

                state partialHardware {
                    doc /* One or more non-critical sensors offline.
                           System operates with reduced coverage. */
                }

                state performanceDegraded {
                    doc /* Latency or throughput outside nominal bounds
                           but within acceptable fallback limits. */
                }
            }

            state maintenance {
                doc /* System taken offline for planned or unplanned
                       maintenance. No inspections processed. */

                state recalibrating {
                    doc /* Re-running calibration after lens cleaning,
                           camera replacement, or environmental change. */
                }

                state retraining {
                    doc /* Model retraining cycle in progress. Current
                           model continues to serve inference until
                           replacement is validated and deployed. */
                }

                state hardwareMaintenance {
                    doc /* Physical maintenance: lens cleaning, sensor
                           replacement, illuminator swap. */
                }
            }

            state stopped {
                doc /* System halted. Critical failure, emergency stop,
                       or administrative shutdown. */
                entry action logShutdownReason;
                entry action notifyEnterprise;
            }

            // ── Transitions ──────────────────────────────────

            // Startup sequence
            entry state initialising;

            transition init_to_calibrate
                from initialising to calibrating
                when hardwareReady;

            transition calibrate_to_ready
                from calibrating to ready
                when calibrationPassed;

            transition calibrate_fail
                from calibrating to stopped
                when calibrationFailed
                do action logCalibrationFailure;

            // Normal operation
            transition ready_to_running
                from ready to running
                when productionStart;

            transition running_to_ready
                from running to ready
                when productionStop;

            // Degradation
            transition running_to_degraded
                from running to degraded
                when degradationDetected;

            transition degraded_to_running
                from degraded to running
                when degradationResolved;

            transition degraded_to_maintenance
                from degraded to maintenance
                when maintenanceRequired;

            transition degraded_to_stopped
                from degraded to stopped
                when criticalFailure;

            // Maintenance
            transition running_to_maintenance
                from running to maintenance
                when maintenanceScheduled;

            transition maintenance_to_calibrating
                from maintenance to calibrating
                when maintenanceComplete;

            // Emergency
            transition any_to_stopped
                from running to stopped
                when emergencyStop;

            // Recovery
            transition stopped_to_initialising
                from stopped to initialising
                when restartRequested;
        }

        // ═══ MODEL LIFECYCLE STATE MACHINE ═══════════════════════

        state def ModelLifecycle {
            doc /* Lifecycle of an individual ML model artifact
                   from training through retirement. */

            state training {
                doc /* Model being trained on a dataset. */
            }

            state validating {
                doc /* Running acceptance criteria and edge-case tests. */
            }

            state staged {
                doc /* Validation passed. Model registered in registry,
                       awaiting deployment approval. */
            }

            state canary {
                doc /* Deployed to a subset of traffic for live
                       evaluation. Shadow mode or A/B split. */
            }

            state champion {
                doc /* Promoted to primary production model. Serving
                       all inference traffic. */
            }

            state challenger {
                doc /* New candidate running alongside champion for
                       comparative evaluation. */
            }

            state retired {
                doc /* Removed from active service. Archived with
                       full provenance for audit. */
            }

            // Transitions
            entry state training;

            transition train_to_validate
                from training to validating
                when trainingComplete;

            transition validate_pass
                from validating to staged
                when validationPassed;

            transition validate_fail
                from validating to training
                when validationFailed;

            transition staged_to_canary
                from staged to canary
                when deploymentApproved;

            transition canary_to_champion
                from canary to champion
                when canaryMetricsMet;

            transition canary_to_retired
                from canary to retired
                when canaryMetricsFailed
                do action rollbackToPrevious;

            transition champion_to_challenger
                from champion to challenger
                when newCandidateDeployed;

            transition challenger_to_retired
                from challenger to retired
                when replacedByNewChampion;

            transition champion_to_retired
                from champion to retired
                when modelEndOfLife;
        }
    }
}
