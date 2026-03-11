// ═══════════════════════════════════════════════════════════════════
// Visual Intelligence Reference Architecture — Activity Diagram
// SysML v2 Textual Notation  |  Version: 0.1
// ═══════════════════════════════════════════════════════════════════
//
// Models the primary inspection pipeline as an action decomposition,
// plus the model-retraining feedback loop.

package VISolution {

    package Activities {

        // ═══ PRIMARY PIPELINE ════════════════════════════════════
        action def InspectionCycle {
            doc /* End-to-end inspection pipeline from trigger
                   through decision and reporting. */

            in item trigger : TriggerEvent;
            out item result : Decision;

            // ── L1: Sensing ──────────────────────────────────
            action acquireImage : AcquireImage {
                in item trigger = InspectionCycle::trigger;
                out item frame : ImageFrame;
            }

            // ── L2: Perception ───────────────────────────────
            action preprocess : PreprocessImage {
                in item frame = acquireImage.frame;
                out item correctedFrame : ImageFrame;
            }

            action extractFeatures : ExtractFeatures {
                in item frame = preprocess.correctedFrame;
                out item features : FeatureMap;
            }

            // ── L3: Representation ───────────────────────────
            action detect : DetectObjects {
                in item features = extractFeatures.features;
                out item detections : DetectionResult;
            }

            // ── L4: Meaning ──────────────────────────────────
            action interpret : InterpretScene {
                in item detections = detect.detections;
                out item classification : ClassificationResult;
            }

            // ── L5: Task ─────────────────────────────────────
            action decide : MakeDecision {
                in item classification = interpret.classification;
                out item decision : Decision;
            }

            // ── Fork: parallel reporting + control ───────────
            action report : ReportResult {
                in item decision = decide.decision;
            }

            action actuate : IssueControl {
                in item decision = decide.decision;
            }

            // ── Flow sequence ────────────────────────────────
            first acquireImage;
            then preprocess;
            then extractFeatures;
            then detect;
            then interpret;
            then decide;

            // parallel fork after decide
            then merge fork1;
            fork fork1;
            then report;
            then actuate;
        }

        // ═══ LEAF ACTIONS ════════════════════════════════════════

        action def AcquireImage {
            doc /* Trigger sensor, set exposure, capture raw frame,
                   apply computational photography if configured. */
            in item trigger : TriggerEvent;
            out item frame : ImageFrame;
        }

        action def PreprocessImage {
            doc /* Geometric correction, colour normalisation,
                   denoising, ROI extraction. */
            in item frame : ImageFrame;
            out item correctedFrame : ImageFrame;
        }

        action def ExtractFeatures {
            doc /* Classical or learned feature extraction. */
            in item frame : ImageFrame;
            out item features : FeatureMap;
        }

        action def DetectObjects {
            doc /* Localise and classify objects or anomalies. */
            in item features : FeatureMap;
            out item detections : DetectionResult;
        }

        action def InterpretScene {
            doc /* Semantic classification, anomaly scoring,
                   temporal reasoning. */
            in item detections : DetectionResult;
            out item classification : ClassificationResult;
        }

        action def MakeDecision {
            doc /* Multi-criteria decision with confidence gating.
                   Decision node: if confidence >= gate → auto-decide;
                   else → escalate to human. */
            in item classification : ClassificationResult;
            out item decision : Decision;
        }

        action def ReportResult {
            doc /* Log to database, update SPC, notify enterprise. */
            in item decision : Decision;
        }

        action def IssueControl {
            doc /* Send actuator command (reject, adjust, guide). */
            in item decision : Decision;
        }

        // ═══ MODEL RETRAINING LOOP ═══════════════════════════════

        action def RetrainingCycle {
            doc /* Triggered by drift detection. Collects new data,
                   retrains, validates, and deploys via CI/CD. */

            in item driftAlert : DriftSignal;

            action collectData : CollectTrainingData {
                doc /* Harvest recent production images flagged by
                       the monitoring subsystem. */
            }

            action label : LabelData {
                doc /* Human or semi-automated annotation. */
            }

            action train : TrainModel {
                doc /* Train candidate model on updated dataset. */
            }

            action validate : ValidateModel {
                doc /* Run acceptance criteria (accuracy, latency,
                       edge cases) against validation split. */
                out item passed : Boolean;
            }

            action deploy : DeployModel {
                doc /* Push validated model through CI/CD pipeline.
                       Canary deploy, then promote or rollback. */
            }

            first collectData;
            then label;
            then train;
            then validate;

            // Decision: if validation passes → deploy; else → retrain
            decide validateGate;
            if validate.passed then deploy;
            else train;  // loop back
        }
    }
}
