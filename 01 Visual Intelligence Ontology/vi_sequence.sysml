// ═══════════════════════════════════════════════════════════════════
// Visual Intelligence Reference Architecture — Sequence Diagram
// SysML v2 Textual Notation  |  Version: 0.1
// ═══════════════════════════════════════════════════════════════════
//
// Two key interaction scenarios:
//   1. Normal Inspection Cycle (happy path)
//   2. Drift-Triggered Retraining

package VISolution {

    package Interactions {

        // ═══ SCENARIO 1: Normal Inspection Cycle ═════════════════

        interaction def NormalInspectionCycle {
            doc /* Happy-path sequence for a single part inspection.
                   Triggered by the production line, flows through
                   all five ontology levels, returns a decision. */

            part line : ProductionLine;
            part sensing : Sensing::SensingSubsystem;
            part perception : Perception::PerceptionSubsystem;
            part representation : Representation::RepresentationSubsystem;
            part meaning : Meaning::MeaningSubsystem;
            part task : Task::TaskSubsystem;
            part integration : Integration::IntegrationSubsystem;
            part operations : Operations::OperationsSubsystem;

            // 1. Trigger
            message triggerInspection from line to sensing {
                doc /* Production line sends hardware trigger
                       (rising edge or encoder pulse). */
            }

            // 2. Image acquisition
            message acquireFrame from sensing to sensing {
                doc /* Internal: set exposure, capture, buffer. */
            }

            message sendFrame from sensing to perception {
                doc /* ImageFrame emitted to perception pipeline. */
                item : ImageFrame;
            }

            // 3. Feature extraction
            message extractFeatures from perception to perception {
                doc /* Preprocess + feature extraction. */
            }

            message sendFeatures from perception to representation {
                item : FeatureMap;
            }

            // 4. Object detection / measurement
            message detectObjects from representation to representation {
                doc /* Run detector or measurer. */
            }

            message sendDetections from representation to meaning {
                item : DetectionResult;
            }

            // 5. Semantic interpretation
            message classify from meaning to meaning {
                doc /* Classification or anomaly scoring. */
            }

            message sendClassification from meaning to task {
                item : ClassificationResult;
            }

            // 6. Decision
            message evaluateDecision from task to task {
                doc /* Apply confidence gating and decision rules. */
            }

            // 7. Results fan-out (parallel)
            message sendDecisionToLine from task to line {
                doc /* Pass/Fail signal to production line. */
                item : Decision;
            }

            message sendDecisionToEnterprise from task to integration {
                doc /* Log result to MES/ERP/QMS. */
                item : Decision;
            }

            message sendTelemetry from task to operations {
                doc /* Inference metadata for drift monitoring. */
            }
        }

        // ═══ SCENARIO 2: Drift-Triggered Retraining ═════════════

        interaction def DriftRetrainingCycle {
            doc /* Sequence triggered when the inference monitor
                   detects statistical drift beyond threshold. */

            part monitor : Operations::InferenceMonitor;
            part cicd : Operations::CICDPipeline;
            part registry : Operations::ModelRegistry;
            part dataSci : DataScientist;
            part engineer : VisionEngineer;
            part perception : Perception::PerceptionSubsystem;

            // 1. Drift detected
            message driftAlert from monitor to dataSci {
                doc /* DriftSignal with metric, severity, sample. */
                item : DriftSignal;
            }

            message notifyEngineer from monitor to engineer {
                doc /* Parallel notification to vision engineer. */
            }

            // 2. Data collection & labelling
            message collectSamples from dataSci to monitor {
                doc /* Request flagged production images. */
            }

            message returnSamples from monitor to dataSci {
                doc /* Batch of recent images with inference metadata. */
            }

            // 3. Training
            message trainCandidate from dataSci to registry {
                doc /* Submit training job, register candidate model. */
                item : ModelArtifact;
            }

            // 4. Validation
            message runValidation from dataSci to cicd {
                doc /* Trigger automated validation pipeline. */
            }

            message validationResult from cicd to dataSci {
                doc /* Pass/fail with metrics summary. */
            }

            // 5. Deployment (if passed)
            message deployCandidate from dataSci to cicd {
                doc /* Promote candidate to canary deployment. */
            }

            message updateModel from cicd to perception {
                doc /* Hot-swap model in perception pipeline. */
                item : ModelArtifact;
            }

            message confirmDeployment from cicd to engineer {
                doc /* Deployment confirmation with rollback window. */
            }
        }
    }
}
