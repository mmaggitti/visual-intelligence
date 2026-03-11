// ═══════════════════════════════════════════════════════════════════
// Visual Intelligence Reference Architecture — Requirement Diagram
// SysML v2 Textual Notation
// Version: 0.1
// ═══════════════════════════════════════════════════════════════════

package VISolution {

    package Requirements {

        // ═══ FUNCTIONAL REQUIREMENTS ═════════════════════════════

        requirement def <FR-01> ImageAcquisition {
            doc /* The system shall acquire images from one or more
                   sensors with configurable exposure, gain, and
                   triggering parameters. */
            attribute priority = "Must";
            subject : Sensing::SensingSubsystem;
        }

        requirement def <FR-02> MultiModalSensing {
            doc /* The system shall support at least two sensor
                   modalities (e.g., 2D + 3D, visible + SWIR) in
                   a single inspection station. */
            attribute priority = "Should";
            subject : Sensing::SensingSubsystem;
        }

        requirement def <FR-03> FeatureExtraction {
            doc /* The system shall extract features using classical
                   or learned methods, selectable per application. */
            attribute priority = "Must";
            subject : Perception::PerceptionSubsystem;
        }

        requirement def <FR-04> ObjectDetection {
            doc /* The system shall detect and localise objects within
                   the field of view with configurable confidence
                   thresholds. */
            attribute priority = "Must";
            subject : Representation::RepresentationSubsystem;
        }

        requirement def <FR-05> DimensionalMeasurement {
            doc /* The system shall perform calibrated dimensional
                   measurements with stated repeatability and
                   uncertainty. */
            attribute priority = "Should";
            subject : Representation::RepresentationSubsystem;
        }

        requirement def <FR-06> AnomalyDetection {
            doc /* The system shall detect anomalies using unsupervised
                   or semi-supervised methods when labelled defect
                   samples are unavailable. */
            attribute priority = "Should";
            subject : Meaning::MeaningSubsystem;
        }

        requirement def <FR-07> DecisionGating {
            doc /* The system shall apply confidence-based decision
                   gating with configurable thresholds for auto-accept,
                   auto-reject, and human escalation zones. */
            attribute priority = "Must";
            subject : Task::TaskSubsystem;
        }

        requirement def <FR-08> ClosedLoopControl {
            doc /* The system shall issue actuator commands to
                   downstream equipment within the specified latency
                   budget when operating in Control mode. */
            attribute priority = "Should";
            subject : Task::TaskSubsystem;
        }

        requirement def <FR-09> EnterpriseIntegration {
            doc /* The system shall exchange data with MES, ERP, and
                   QMS systems via standard industrial protocols. */
            attribute priority = "Must";
            subject : Integration::IntegrationSubsystem;
        }

        requirement def <FR-10> ResultReporting {
            doc /* The system shall log all inspection results with
                   images, metadata, and timestamps to a searchable
                   archive. */
            attribute priority = "Must";
            subject : Task::TaskSubsystem;
        }

        // ═══ NON-FUNCTIONAL REQUIREMENTS ═════════════════════════

        requirement def <NFR-01> InferenceLatency {
            doc /* End-to-end inference latency (image acquisition
                   through decision output) shall not exceed the
                   configured latency budget (default: 100ms for
                   inline inspection). */
            attribute priority = "Must";
            attribute verificationMethod = "Measurement";
            subject : VISolutionSystem;
        }

        requirement def <NFR-02> Throughput {
            doc /* The system shall sustain the configured inspection
                   throughput (parts/min) without frame drops under
                   steady-state operation. */
            attribute priority = "Must";
            attribute verificationMethod = "Test";
            subject : VISolutionSystem;
        }

        requirement def <NFR-03> Accuracy {
            doc /* Classification/detection accuracy shall meet or
                   exceed the configured acceptance criteria (defined
                   per application in the Validation Methodology). */
            attribute priority = "Must";
            attribute verificationMethod = "Analysis";
            subject : VISolutionSystem;
        }

        requirement def <NFR-04> Availability {
            doc /* The system shall achieve 99.5% uptime during
                   scheduled production hours, excluding planned
                   maintenance windows. */
            attribute priority = "Should";
            attribute verificationMethod = "Demonstration";
            subject : VISolutionSystem;
        }

        requirement def <NFR-05> ModelDriftDetection {
            doc /* The monitoring subsystem shall detect statistical
                   drift in inference distributions within 1000
                   inference cycles of onset. */
            attribute priority = "Must";
            attribute verificationMethod = "Test";
            subject : Operations::OperationsSubsystem;
        }

        requirement def <NFR-06> AuditTraceability {
            doc /* Every inspection decision shall be traceable to
                   the model version, input image, and configuration
                   state that produced it, for the configured
                   retention period. */
            attribute priority = "Must";
            attribute verificationMethod = "Inspection";
            subject : Governance::GovernanceSubsystem;
        }

        requirement def <NFR-07> Portability {
            doc /* The system architecture shall avoid single-vendor
                   lock-in by using open standards (ONNX, OPC UA,
                   GenICam) for model formats, communication, and
                   hardware interfaces. */
            attribute priority = "Should";
            attribute verificationMethod = "Inspection";
            subject : VISolutionSystem;
        }

        requirement def <NFR-08> RegulatoryCompliance {
            doc /* The system shall support conformity assessment
                   obligations under applicable regulatory frameworks
                   (EU AI Act, FDA, industry-specific standards). */
            attribute priority = "Must";
            attribute verificationMethod = "Inspection";
            subject : Governance::GovernanceSubsystem;
        }

        requirement def <NFR-09> Scalability {
            doc /* The architecture shall support horizontal scaling
                   from single-camera stations to multi-station,
                   multi-line deployments without architectural
                   redesign. */
            attribute priority = "Should";
            attribute verificationMethod = "Analysis";
            subject : VISolutionSystem;
        }

        requirement def <NFR-10> Security {
            doc /* The system shall implement role-based access control,
                   encrypted data at rest and in transit, and secure
                   model artifact storage. */
            attribute priority = "Must";
            attribute verificationMethod = "Test";
            subject : Integration::IntegrationSubsystem;
        }

        // ═══ SATISFACTION RELATIONSHIPS ══════════════════════════

        // Functional
        satisfy FR-01 by Sensing::SensingSubsystem;
        satisfy FR-02 by Sensing::Camera;
        satisfy FR-03 by Perception::FeatureExtractor;
        satisfy FR-04 by Representation::ObjectDetector;
        satisfy FR-05 by Representation::DimensionalMeasurer;
        satisfy FR-06 by Meaning::AnomalyDetector;
        satisfy FR-07 by Task::DecisionEngine;
        satisfy FR-08 by Task::ActuatorInterface;
        satisfy FR-09 by Integration::EnterpriseConnector;
        satisfy FR-10 by Task::Reporter;

        // Non-functional
        satisfy NFR-01 by VISolutionSystem;
        satisfy NFR-05 by Operations::InferenceMonitor;
        satisfy NFR-06 by Governance::AuditLogger;
        satisfy NFR-07 by VISolutionSystem;
        satisfy NFR-08 by Governance::RegulatoryScreener;

        // ═══ VERIFICATION RELATIONSHIPS ═════════════════════════
        // (Placeholders — to be elaborated with test cases)

        verify NFR-01 by analysis LatencyBudgetAnalysis;
        verify NFR-02 by test ThroughputStressTest;
        verify NFR-03 by analysis ValidationStudy;
        verify NFR-05 by test DriftInjectionTest;
    }
}
