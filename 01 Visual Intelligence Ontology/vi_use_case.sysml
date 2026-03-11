// ═══════════════════════════════════════════════════════════════════
// Visual Intelligence Reference Architecture — Use Case Diagram
// SysML v2 Textual Notation
// Version: 0.1
// ═══════════════════════════════════════════════════════════════════
//
// Defines actors (stakeholders and external systems) and use cases
// organised around the five canonical VI problem types.

package VISolution {

    package UseCases {

        // ═══ ACTORS ═══════════════════════════════════════════════
        // Human actors
        actor def Operator {
            doc /* Production-floor personnel who interact with the VI
                   system during normal operations: monitoring results,
                   acknowledging alarms, and performing manual overrides. */
        }

        actor def VisionEngineer {
            doc /* Technical specialist responsible for system configuration,
                   model training, calibration, and performance tuning. */
        }

        actor def QualityManager {
            doc /* Responsible for process capability, SPC analysis,
                   audit trail review, and regulatory reporting. */
        }

        actor def DataScientist {
            doc /* Develops and refines ML models, manages training data,
                   and monitors model drift metrics. */
        }

        actor def ComplianceOfficer {
            doc /* Ensures regulatory conformity (EU AI Act, FDA, etc.),
                   reviews risk assessments, and approves deployment. */
        }

        // System actors (external systems)
        actor def ProductionLine {
            doc /* The physical manufacturing or processing line that
                   triggers inspections and receives pass/fail decisions. */
        }

        actor def EnterpriseSystem {
            doc /* MES, ERP, SCADA, or QMS systems that consume VI
                   results and provide context (lot/batch IDs, recipes). */
        }

        actor def ModelRepository {
            doc /* External model registry or artifact store (MLflow,
                   W&B, etc.) that provides trained model artifacts. */
        }

        // ═══ USE CASES — Five Problem Types ══════════════════════

        // ─── Identify ────────────────────────────────────────────
        use case def IdentifyObject {
            doc /* Detect and classify objects or features within the
                   field of view. Core use case for sorting, counting,
                   and presence verification. */

            subject : VISolutionSystem;
            actor operator : Operator;
            actor line : ProductionLine;

            include use case AcquireImage;
            include use case ExtractFeatures;
            include use case ClassifyObject;
            include use case ReportResult;
        }

        // ─── Measure ─────────────────────────────────────────────
        use case def MeasureDimension {
            doc /* Perform calibrated dimensional measurements on
                   detected objects. Produces metrology data with
                   uncertainty quantification. */

            subject : VISolutionSystem;
            actor operator : Operator;
            actor line : ProductionLine;

            include use case AcquireImage;
            include use case CalibrateCoordinates;
            include use case ExtractDimension;
            include use case EvaluateTolerance;
            include use case ReportResult;
        }

        // ─── Verify ──────────────────────────────────────────────
        use case def VerifyConformance {
            doc /* Confirm that an object or process state conforms
                   to specification. Includes both explicit defect
                   detection and anomaly-based verification. */

            subject : VISolutionSystem;
            actor operator : Operator;
            actor line : ProductionLine;
            actor qualityMgr : QualityManager;

            include use case AcquireImage;
            include use case DetectAnomalies;
            include use case ApplyDecisionLogic;
            include use case ReportResult;
            extend use case EscalateToHuman;
        }

        // ─── Track ───────────────────────────────────────────────
        use case def TrackObject {
            doc /* Maintain identity and trajectory of objects across
                   multiple frames or stations. Supports traceability
                   and motion analysis. */

            subject : VISolutionSystem;
            actor operator : Operator;
            actor line : ProductionLine;

            include use case AcquireImage;
            include use case MatchIdentity;
            include use case UpdateTrajectory;
            include use case ReportResult;
        }

        // ─── Control ─────────────────────────────────────────────
        use case def ControlProcess {
            doc /* Close the loop: translate VI decisions into physical
                   actuator commands (reject, adjust, guide). Requires
                   real-time latency guarantees. */

            subject : VISolutionSystem;
            actor operator : Operator;
            actor line : ProductionLine;

            include use case AcquireImage;
            include use case ComputeControlAction;
            include use case IssueActuatorCommand;
            include use case ReportResult;
        }

        // ═══ USE CASES — Cross-Cutting ═══════════════════════════

        use case def ConfigureSystem {
            doc /* Set up cameras, lighting, optics, ROIs, and
                   algorithm parameters for a new product or recipe. */
            subject : VISolutionSystem;
            actor engineer : VisionEngineer;
        }

        use case def TrainModel {
            doc /* Collect training data, label, train, validate, and
                   register a new model version. */
            subject : VISolutionSystem;
            actor dataSci : DataScientist;
            actor repo : ModelRepository;
        }

        use case def MonitorHealth {
            doc /* Continuously monitor inference latency, throughput,
                   drift, and hardware health. Trigger alerts on
                   threshold breaches. */
            subject : VISolutionSystem;
            actor engineer : VisionEngineer;
            actor enterprise : EnterpriseSystem;
        }

        use case def PerformAudit {
            doc /* Review decision audit trails, model provenance,
                   and regulatory compliance artifacts. */
            subject : VISolutionSystem;
            actor compliance : ComplianceOfficer;
            actor qualityMgr : QualityManager;
        }

        use case def DeployModel {
            doc /* Push a validated model through the CI/CD pipeline
                   to production with rollback capability. */
            subject : VISolutionSystem;
            actor dataSci : DataScientist;
            actor engineer : VisionEngineer;
            actor repo : ModelRepository;
        }

        // ═══ SHARED (included) USE CASES ═════════════════════════

        use case def AcquireImage {
            doc /* Trigger sensor, acquire frame, apply computational
                   photography if configured. */
        }

        use case def ExtractFeatures {
            doc /* Run preprocessing and feature extraction pipeline. */
        }

        use case def ClassifyObject {
            doc /* Apply classification model to extracted features. */
        }

        use case def CalibrateCoordinates {
            doc /* Apply calibration model to convert pixel coordinates
                   to real-world units. */
        }

        use case def ExtractDimension {
            doc /* Locate measurement edges and compute dimension with
                   uncertainty. */
        }

        use case def EvaluateTolerance {
            doc /* Compare measured value against nominal and tolerance. */
        }

        use case def DetectAnomalies {
            doc /* Apply anomaly detection model to identify deviations
                   from learned normality. */
        }

        use case def ApplyDecisionLogic {
            doc /* Evaluate multi-criteria decision rules with
                   confidence gating. */
        }

        use case def EscalateToHuman {
            doc /* Route low-confidence decisions to human review. */
        }

        use case def MatchIdentity {
            doc /* Re-identify objects across frames using appearance
                   and motion models. */
        }

        use case def UpdateTrajectory {
            doc /* Maintain object state vector (position, velocity). */
        }

        use case def ComputeControlAction {
            doc /* Calculate actuator command from VI decision. */
        }

        use case def IssueActuatorCommand {
            doc /* Send control signal to PLC/robot/diverter. */
        }

        use case def ReportResult {
            doc /* Log result, update SPC charts, notify enterprise. */
        }
    }
}
