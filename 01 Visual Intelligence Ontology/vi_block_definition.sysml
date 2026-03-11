// ═══════════════════════════════════════════════════════════════════
// Visual Intelligence Reference Architecture — Block Definition
// SysML v2 Textual Notation
// Version: 0.1
// ═══════════════════════════════════════════════════════════════════
//
// Defines the structural elements (part definitions) of the VI
// solution architecture, their attributes, ports, and generalisation
// relationships. Organised by package from the Package Diagram.

package VISolution {

    // ═══════════════════════════════════════════════════════════════
    // ENUMERATIONS & VALUE TYPES
    // ═══════════════════════════════════════════════════════════════

    enum SensorModality {
        AreaScan;
        LineScan;
        EventBased;
        Multispectral;
        SWIR;
        Thermal;
        StructuredLight3D;
        TimeOfFlight3D;
        Stereo3D;
    }

    enum ProblemType {
        doc /* The five canonical VI problem types from the ontology. */
        Identify;
        Measure;
        Verify;
        Track;
        Control;
    }

    enum InferenceMode {
        Classical;           // deterministic rule-based
        SupervisedDL;        // trained deep learning
        UnsupervisedAnomaly; // anomaly detection
        FoundationModel;     // fine-tuned foundation model
        Hybrid;              // classical + DL ensemble
    }

    enum DeploymentTarget {
        EdgeDevice;
        OnPremServer;
        CloudService;
        HybridEdgeCloud;
    }

    enum DriftSeverity {
        None;
        Warning;
        Critical;
    }

    attribute def Wavelength :> ISQ::LengthValue;
    attribute def Resolution :> ISQ::LengthValue;
    attribute def FrameRate  { attribute value : Real; attribute unit : String = "fps"; }
    attribute def Latency    { attribute value : Real; attribute unit : String = "ms"; }
    attribute def Accuracy   { attribute value : Real; attribute unit : String = "%"; }
    attribute def Throughput { attribute value : Real; attribute unit : String = "parts/min"; }

    // ═══════════════════════════════════════════════════════════════
    // ABSTRACT BASE DEFINITIONS
    // ═══════════════════════════════════════════════════════════════

    abstract part def VIComponent {
        doc /* Base definition for all VI system components. Carries
               common attributes for identification and traceability. */

        attribute componentId : String;
        attribute name : String;
        attribute version : String;
        attribute vendor : String;

        port dataIn : DataPort;
        port dataOut : DataPort;
        port statusOut : StatusPort;
    }

    port def DataPort {
        doc /* General-purpose data exchange port. Typed by the
               specific flow item (ImageFrame, FeatureMap, etc.) */
    }

    port def StatusPort {
        doc /* Health and telemetry port emitting heartbeat, error
               codes, and performance counters. */
    }

    port def ControlPort {
        doc /* Receives configuration commands, parameter updates,
               and operational mode changes. */
    }

    port def TriggerPort {
        doc /* Hardware trigger signal for synchronisation. */
        attribute triggerType : String;  // "rising_edge" | "falling_edge" | "software"
    }

    // ═══════════════════════════════════════════════════════════════
    // ITEM DEFINITIONS (things that flow)
    // ═══════════════════════════════════════════════════════════════

    item def ImageFrame {
        doc /* A single acquired image with metadata. */
        attribute width : Integer;
        attribute height : Integer;
        attribute bitDepth : Integer;
        attribute channels : Integer;
        attribute timestamp : String;     // ISO 8601
        attribute exposureUs : Real;
        attribute sensorModality : SensorModality;
    }

    item def FeatureMap {
        doc /* Extracted feature representation — could be a classical
               descriptor set or a learned embedding tensor. */
        attribute tensorShape : Integer[0..*];
        attribute featureType : String;   // "SIFT" | "CNN_embedding" | "ViT_token" | ...
        attribute sourceFrameId : String;
    }

    item def DetectionResult {
        doc /* A set of detected objects with bounding geometry,
               class labels, and confidence scores. */
        attribute objectCount : Integer;
        attribute detections : Detection[0..*];
    }

    item def Detection {
        attribute classLabel : String;
        attribute confidence : Real;       // 0.0 – 1.0
        attribute boundingBox : Real[4];   // [x, y, w, h] normalised
        attribute mask : Integer[0..*];    // optional instance mask
    }

    item def MeasurementResult {
        doc /* Dimensional measurement with uncertainty. */
        attribute measurand : String;
        attribute nominalValue : Real;
        attribute measuredValue : Real;
        attribute uncertainty : Real;
        attribute unit : String;
        attribute inTolerance : Boolean;
    }

    item def Decision {
        doc /* An actionable decision emitted by the Task layer. */
        attribute problemType : ProblemType;
        attribute verdict : String;        // "PASS" | "FAIL" | "REVIEW" | "ADJUST"
        attribute confidence : Real;
        attribute reasoning : String;
        attribute escalate : Boolean;
    }

    item def ModelArtifact {
        doc /* A versioned model binary with metadata for the
               model registry. */
        attribute modelId : String;
        attribute modelVersion : String;
        attribute framework : String;      // "ONNX" | "TensorRT" | "OpenVINO" | ...
        attribute trainDatasetHash : String;
        attribute metrics : Real[0..*];    // ordered: [accuracy, precision, recall, F1, ...]
    }

    item def DriftSignal {
        doc /* Alert emitted by the monitoring subsystem when
               inference distribution shifts beyond thresholds. */
        attribute metricName : String;
        attribute baselineValue : Real;
        attribute currentValue : Real;
        attribute severity : DriftSeverity;
        attribute timestamp : String;
    }

    // ═══════════════════════════════════════════════════════════════
    // SENSING SUBSYSTEM (L1)
    // ═══════════════════════════════════════════════════════════════

    package Sensing {

        part def SensingSubsystem :> VIComponent {
            doc /* Top-level aggregate for all sensing hardware.
                   Orchestrates image acquisition from one or more
                   camera stations, each with its own illumination
                   and optics configuration. */

            part cameras : Camera[1..*];
            part illuminators : Illuminator[0..*];
            part optics : OpticalAssembly[1..*];
            part grabber : FrameGrabber[0..1];
            part compPhoto : ComputationalPhotographyEngine[0..1];

            port triggerIn : TriggerPort;
            port framesOut : DataPort;    // emits ImageFrame items
        }

        part def Camera :> VIComponent {
            doc /* An image sensor assembly with a specific modality. */
            attribute modality : SensorModality;
            attribute resolutionX : Integer;
            attribute resolutionY : Integer;
            attribute pixelSizeUm : Real;
            attribute maxFrameRate : FrameRate;
            attribute bitDepth : Integer;
            attribute interface : String;  // "GigE" | "CoaXPress" | "USB3" | "MIPI"
        }

        part def Illuminator :> VIComponent {
            attribute wavelength : Wavelength;
            attribute powerWatts : Real;
            attribute strobeCapable : Boolean;
            attribute geometry : String;   // "ring" | "bar" | "dome" | "backlight" | "coaxial"
        }

        part def OpticalAssembly :> VIComponent {
            attribute focalLengthMm : Real;
            attribute fNumber : Real;
            attribute isTelecentric : Boolean;
            attribute filterType : String; // "bandpass" | "polarising" | "none"
            attribute workingDistanceMm : Real;
            attribute fieldOfViewMm : Real[2]; // [width, height]
        }

        part def FrameGrabber :> VIComponent {
            attribute maxBandwidthGbps : Real;
            attribute channelCount : Integer;
            attribute interface : String;
        }

        part def ComputationalPhotographyEngine :> VIComponent {
            doc /* Software component that fuses multiple raw exposures
                   or lighting conditions into enhanced imagery. */
            attribute techniques : String[1..*]; // "HDR" | "photometric_stereo" | "super_resolution" | ...
        }
    }

    // ═══════════════════════════════════════════════════════════════
    // PERCEPTION SUBSYSTEM (L2)
    // ═══════════════════════════════════════════════════════════════

    package Perception {

        part def PerceptionSubsystem :> VIComponent {
            doc /* Transforms raw image frames into feature
                   representations suitable for downstream reasoning. */

            part preprocessor : ImagePreprocessor;
            part featureExtractor : FeatureExtractor;
            part segmenter : Segmenter[0..1];

            port framesIn : DataPort;      // receives ImageFrame
            port featuresOut : DataPort;   // emits FeatureMap
        }

        part def ImagePreprocessor :> VIComponent {
            doc /* Geometric correction, colour normalisation, denoising,
                   and region-of-interest extraction. */
            attribute operations : String[1..*]; // "undistort" | "denoise" | "normalise" | "roi_crop"
        }

        part def FeatureExtractor :> VIComponent {
            doc /* Produces feature representations — classical or learned. */
            attribute extractorType : InferenceMode;
            attribute backboneName : String;    // e.g. "ResNet50" | "ViT-B/16" | "SIFT"
            attribute embeddingDim : Integer;
        }

        part def Segmenter :> VIComponent {
            doc /* Pixel-level labelling engine. */
            attribute segmentationType : String; // "semantic" | "instance" | "panoptic"
            attribute numClasses : Integer;
        }
    }

    // ═══════════════════════════════════════════════════════════════
    // REPRESENTATION SUBSYSTEM (L3)
    // ═══════════════════════════════════════════════════════════════

    package Representation {

        part def RepresentationSubsystem :> VIComponent {
            doc /* Constructs object-level entities from features:
                   detections, measurements, and 3D reconstructions. */

            part detector : ObjectDetector[0..1];
            part measurer : DimensionalMeasurer[0..1];
            part reconstructor : SceneReconstructor[0..1];

            port featuresIn : DataPort;
            port detectionsOut : DataPort;     // emits DetectionResult
            port measurementsOut : DataPort;   // emits MeasurementResult
        }

        part def ObjectDetector :> VIComponent {
            attribute detectorArchitecture : String; // "YOLO" | "DETR" | "Faster-RCNN" | "anomaly_bank"
            attribute numClasses : Integer;
            attribute inferenceMode : InferenceMode;
            attribute confidenceThreshold : Real;
        }

        part def DimensionalMeasurer :> VIComponent {
            doc /* Calibrated metrology engine for sub-pixel measurements. */
            attribute calibrationModel : String; // "pinhole" | "telecentric" | "stereo"
            attribute repeatabilityUm : Real;
            attribute measurands : String[1..*];
        }

        part def SceneReconstructor :> VIComponent {
            doc /* Builds 3D representations from 2D imagery. */
            attribute method : String; // "stereo" | "structured_light" | "multi_view" | "monocular_depth"
            attribute outputFormat : String; // "point_cloud" | "mesh" | "depth_map"
        }
    }

    // ═══════════════════════════════════════════════════════════════
    // MEANING SUBSYSTEM (L4)
    // ═══════════════════════════════════════════════════════════════

    package Meaning {

        part def MeaningSubsystem :> VIComponent {
            doc /* Assigns semantic interpretation to detected objects
                   and scenes. Produces classified, scored, and
                   contextualised understanding. */

            part classifier : Classifier[0..1];
            part anomalyDetector : AnomalyDetector[0..1];
            part temporalReasoner : TemporalReasoner[0..1];

            port detectionsIn : DataPort;
            port classificationsOut : DataPort;
            port anomaliesOut : DataPort;
        }

        part def Classifier :> VIComponent {
            attribute taxonomy : String[1..*];  // class hierarchy
            attribute inferenceMode : InferenceMode;
            attribute topKAccuracy : Accuracy;
        }

        part def AnomalyDetector :> VIComponent {
            doc /* Detects out-of-distribution samples without
                   explicit defect class labels. */
            attribute method : String; // "autoencoder" | "normalising_flow" | "memory_bank" | "diffusion"
            attribute anomalyThreshold : Real;
        }

        part def TemporalReasoner :> VIComponent {
            doc /* Sequence-level reasoning over video streams. */
            attribute windowSize : Integer;       // frames
            attribute method : String;            // "LSTM" | "transformer" | "HMM"
        }
    }

    // ═══════════════════════════════════════════════════════════════
    // TASK SUBSYSTEM (L5)
    // ═══════════════════════════════════════════════════════════════

    package Task {

        part def TaskSubsystem :> VIComponent {
            doc /* Converts semantic understanding into operational
                   decisions and physical actions. Implements the five
                   canonical VI problem types. */

            attribute activeProblemTypes : ProblemType[1..*];

            part decisionEngine : DecisionEngine;
            part actuatorInterface : ActuatorInterface[0..1];
            part reporter : Reporter;

            port meaningIn : DataPort;
            port decisionsOut : DataPort;      // emits Decision
            port controlOut : ControlPort;     // to actuators
        }

        part def DecisionEngine :> VIComponent {
            doc /* Multi-criteria decision logic with confidence gating
                   and escalation pathways. */
            attribute rules : String[0..*];
            attribute confidenceGate : Real;       // minimum confidence to auto-decide
            attribute escalationPolicy : String;   // "none" | "human_review" | "stop_line"
        }

        part def ActuatorInterface :> VIComponent {
            doc /* Translates decisions into physical control signals. */
            attribute actuatorType : String; // "diverter" | "robot" | "plc_output" | "process_param"
            attribute protocol : String;     // "EtherNet/IP" | "PROFINET" | "OPC_UA" | "Modbus"
            attribute safetyRating : String; // "SIL_0" | "SIL_1" | "SIL_2" | "PLd" | "PLe"
        }

        part def Reporter :> VIComponent {
            doc /* Logging, SPC charting, audit trail generation. */
            attribute outputFormats : String[1..*]; // "database" | "csv" | "dashboard" | "pdf"
            attribute retentionDays : Integer;
            attribute spcEnabled : Boolean;
        }
    }

    // ═══════════════════════════════════════════════════════════════
    // INTEGRATION SUBSYSTEM
    // ═══════════════════════════════════════════════════════════════

    package Integration {

        part def IntegrationSubsystem :> VIComponent {
            doc /* Manages data flows between VI and the enterprise. */

            part commBus : CommunicationBus;
            part dataManager : DataManager;
            part enterpriseConnector : EnterpriseConnector[0..*];
            part hmi : HMI[0..1];
        }

        part def CommunicationBus :> VIComponent {
            attribute protocols : String[1..*];
            attribute maxBandwidthMbps : Real;
            attribute qosLevel : String;
        }

        part def DataManager :> VIComponent {
            doc /* Image and metadata storage with versioning. */
            attribute storageType : String; // "local_nas" | "object_store" | "database"
            attribute datasetVersioning : Boolean;
            attribute labellingPipeline : Boolean;
        }

        part def EnterpriseConnector :> VIComponent {
            attribute targetSystem : String; // "MES" | "ERP" | "SCADA" | "PLM" | "QMS"
            attribute protocol : String;
            attribute bidirectional : Boolean;
        }

        part def HMI :> VIComponent {
            attribute displayType : String; // "operator_panel" | "web_dashboard" | "mobile" | "AR_overlay"
            attribute annotationCapable : Boolean;
            attribute configurationAccess : Boolean;
        }
    }

    // ═══════════════════════════════════════════════════════════════
    // OPERATIONS SUBSYSTEM
    // ═══════════════════════════════════════════════════════════════

    package Operations {

        part def OperationsSubsystem :> VIComponent {
            doc /* Ongoing system health, model lifecycle, and
                   continuous improvement. */

            part modelRegistry : ModelRegistry;
            part monitor : InferenceMonitor;
            part cicd : CICDPipeline;
            part maintenanceMgr : MaintenanceManager;
        }

        part def ModelRegistry :> VIComponent {
            doc /* Versioned model store with experiment tracking. */
            attribute registryBackend : String; // "MLflow" | "Weights_and_Biases" | "custom"
            attribute modelCount : Integer;
            attribute deploymentPattern : String; // "champion_challenger" | "canary" | "blue_green"
        }

        part def InferenceMonitor :> VIComponent {
            doc /* Real-time monitoring of model and system health. */
            attribute driftDetectionMethod : String; // "PSI" | "KS_test" | "ADWIN" | "page_hinkley"
            attribute latencyBudgetMs : Latency;
            attribute alertChannels : String[1..*];

            port driftSignalOut : DataPort; // emits DriftSignal
        }

        part def CICDPipeline :> VIComponent {
            doc /* Automated build, test, validate, deploy pipeline
                   for vision models. */
            attribute pipelineEngine : String; // "Jenkins" | "GitLab_CI" | "GitHub_Actions" | "Azure_DevOps"
            attribute validationGates : String[1..*]; // "unit_test" | "integration_test" | "accuracy_gate" | "latency_gate"
            attribute rollbackEnabled : Boolean;
            attribute otChangeControlIntegration : Boolean;
        }

        part def MaintenanceManager :> VIComponent {
            attribute scheduleType : String; // "preventive" | "condition_based" | "predictive"
            attribute recalibrationIntervalDays : Integer;
        }
    }

    // ═══════════════════════════════════════════════════════════════
    // GOVERNANCE SUBSYSTEM
    // ═══════════════════════════════════════════════════════════════

    package Governance {

        part def GovernanceSubsystem :> VIComponent {
            doc /* Regulatory compliance, risk management, and
                   ethical oversight. */

            part regulatoryScreener : RegulatoryScreener;
            part privacyManager : PrivacyManager;
            part riskAssessor : RiskAssessor;
            part auditLogger : AuditLogger;
        }

        part def RegulatoryScreener :> VIComponent {
            attribute applicableFrameworks : String[0..*]; // "EU_AI_Act" | "FDA_21CFR11" | "ISO_42001"
            attribute riskClassification : String;         // "minimal" | "limited" | "high" | "unacceptable"
            attribute conformityAssessmentRequired : Boolean;
        }

        part def PrivacyManager :> VIComponent {
            attribute applicableRegulations : String[0..*]; // "GDPR" | "CCPA" | "HIPAA"
            attribute anonymisationEnabled : Boolean;
            attribute dpiaRequired : Boolean;
        }

        part def RiskAssessor :> VIComponent {
            attribute methodology : String; // "FMEA" | "HAZOP" | "bowtie"
            attribute nonDeterministicRiskScored : Boolean;
        }

        part def AuditLogger :> VIComponent {
            doc /* Immutable decision audit trail with model provenance. */
            attribute explainabilityMethod : String; // "GradCAM" | "SHAP" | "LIME" | "attention_maps"
            attribute retentionYears : Integer;
            attribute tamperProof : Boolean;
        }
    }

    // ═══════════════════════════════════════════════════════════════
    // TOP-LEVEL VI SOLUTION (Composite)
    // ═══════════════════════════════════════════════════════════════

    part def VISolutionSystem {
        doc /* The complete Visual Intelligence solution as a composite
               of all subsystems. This is the top-level "system of
               interest" in the reference architecture. */

        part sensing : Sensing::SensingSubsystem;
        part perception : Perception::PerceptionSubsystem;
        part representation : Representation::RepresentationSubsystem;
        part meaning : Meaning::MeaningSubsystem;
        part task : Task::TaskSubsystem;
        part integration : Integration::IntegrationSubsystem;
        part operations : Operations::OperationsSubsystem;
        part governance : Governance::GovernanceSubsystem;

        // ─── Primary data flow (pipeline) ────────────────────────
        connection sensingToPerception
            connect sensing.framesOut to perception.framesIn;

        connection perceptionToRepresentation
            connect perception.featuresOut to representation.featuresIn;

        connection representationToMeaning
            connect representation.detectionsOut to meaning.detectionsIn;

        connection meaningToTask
            connect meaning.classificationsOut to task.meaningIn;

        // ─── Cross-cutting connections ───────────────────────────
        connection monitoringFeedback
            connect operations.monitor.driftSignalOut to operations.cicd.dataIn;

        // ─── System-level attributes ─────────────────────────────
        attribute systemThroughput : Throughput;
        attribute endToEndLatency : Latency;
        attribute overallAccuracy : Accuracy;
        attribute deploymentTarget : DeploymentTarget;
    }
}
