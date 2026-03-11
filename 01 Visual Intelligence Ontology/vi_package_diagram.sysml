// ═══════════════════════════════════════════════════════════════════
// Visual Intelligence Reference Architecture — Package Diagram
// SysML v2 Textual Notation
// Version: 0.1
// ═══════════════════════════════════════════════════════════════════
//
// This model establishes the top-level namespace hierarchy for a
// domain-agnostic Visual Intelligence (VI) solution architecture.
// Packages map to the VI Ontology levels (L1–L5) plus cross-cutting
// concerns for operations, governance, and integration.

// ─── Root Package ────────────────────────────────────────────────
package VISolution {
    doc /* Root namespace for the Visual Intelligence reference architecture.
           Decomposes into seven first-class packages that collectively
           describe the full solution lifecycle from photon capture
           through autonomous action and ongoing operations. */

    // ─── L1: Channel (Pixels) ────────────────────────────────────
    package Sensing {
        doc /* Ontology Level 1 — Channel.
               Encompasses all hardware and physics-of-imaging concerns:
               cameras, illumination, optics, frame acquisition, and
               computational photography. Transforms photons into
               digital pixel arrays. */

        package ImagingHardware {
            doc /* Physical sensor assemblies: area-scan, line-scan,
                   event-based, multispectral, 3D (structured light,
                   ToF, stereo), and SWIR/thermal sensors. */
        }

        package Illumination {
            doc /* Light sources, wavelength selection, strobing,
                   structured illumination patterns (fringe projection,
                   laser line), and ambient light management. */
        }

        package Optics {
            doc /* Lens selection, telecentric optics, filters (bandpass,
                   polarising), field-of-view geometry, and calibration
                   targets / intrinsic parameter models. */
        }

        package FrameAcquisition {
            doc /* Frame grabbers, sensor interfaces (GigE Vision,
                   CoaXPress, USB3 Vision, MIPI CSI), triggering,
                   synchronisation, and raw image buffering. */
        }

        package ComputationalPhotography {
            doc /* HDR fusion, photometric stereo, shape-from-shading,
                   super-resolution, AI denoising, multi-exposure
                   compositing, and focus stacking. */
        }
    }

    // ─── L2: Perception (Features) ───────────────────────────────
    package Perception {
        doc /* Ontology Level 2 — Perception.
               Converts raw pixel arrays into meaningful feature
               representations: edges, textures, keypoints, embeddings.
               Bridges the gap between imaging physics and semantic
               understanding. */

        package Preprocessing {
            doc /* Geometric correction (lens distortion removal),
                   colour space conversion, noise reduction, contrast
                   normalisation, and ROI extraction. */
        }

        package FeatureExtraction {
            doc /* Classical feature descriptors (SIFT, ORB, Hough),
                   learned feature embeddings (CNN backbones, ViT
                   patch tokens), edge detection, and texture analysis. */
        }

        package Segmentation {
            doc /* Pixel-level labelling: semantic segmentation, instance
                   segmentation, panoptic segmentation, and region-based
                   methods. */
        }
    }

    // ─── L3: Representation (Objects) ────────────────────────────
    package Representation {
        doc /* Ontology Level 3 — Representation.
               Constructs object-level entities from features: bounding
               boxes, masks, point clouds, 3D meshes, and scene graphs.
               Maps perceptual data onto discrete, addressable objects. */

        package ObjectDetection {
            doc /* Localisation and classification of discrete objects:
                   anchor-based detectors, anchor-free detectors,
                   transformer-based detectors, and anomaly detectors. */
        }

        package Measurement {
            doc /* Dimensional metrology: sub-pixel edge localisation,
                   gauge measurement, GD&T evaluation, surface profile
                   extraction, and calibrated coordinate transforms. */
        }

        package SceneReconstruction {
            doc /* 3D reconstruction pipelines: stereo correspondence,
                   multi-view geometry, point cloud registration (ICP),
                   mesh generation, and digital twin alignment. */
        }
    }

    // ─── L4: Meaning (Scenes) ────────────────────────────────────
    package Meaning {
        doc /* Ontology Level 4 — Meaning.
               Assigns semantic interpretation to objects and scenes:
               defect classification, activity recognition, anomaly
               scoring, and contextual reasoning. Bridges perception
               to actionable understanding. */

        package Classification {
            doc /* Categorical labelling of objects or regions:
                   multi-class classification, hierarchical taxonomies,
                   few-shot learning, and out-of-distribution detection. */
        }

        package AnomalyDetection {
            doc /* Unsupervised and semi-supervised methods for detecting
                   deviations from learned normality: autoencoders,
                   normalising flows, memory banks, and statistical
                   process control integration. */
        }

        package TemporalReasoning {
            doc /* Sequence-level understanding: action recognition,
                   trajectory prediction, event detection in video
                   streams, and temporal consistency enforcement. */
        }
    }

    // ─── L5: Task (Actions) ──────────────────────────────────────
    package Task {
        doc /* Ontology Level 5 — Task.
               Converts semantic understanding into operational decisions
               and physical actions: pass/fail gating, robotic guidance,
               process adjustment, and alert generation. Encompasses the
               five canonical VI problem types. */

        package DecisionEngine {
            doc /* Rule-based and learned decision logic: threshold
                   policies, multi-criteria scoring, ensemble voting,
                   confidence gating, and human-in-the-loop escalation. */
        }

        package ActuatorInterface {
            doc /* Outbound control signals: reject/divert mechanisms,
                   robotic arm commands, process parameter adjustments,
                   and closed-loop feedback to upstream equipment. */
        }

        package Reporting {
            doc /* Result logging, statistical dashboards, SPC charts,
                   audit trails, image archiving, and regulatory
                   compliance reporting. */
        }
    }

    // ─── Cross-cutting: Integration ──────────────────────────────
    package Integration {
        doc /* Cross-cutting concern spanning all ontology levels.
               Manages data flow between VI components and the broader
               enterprise: communication buses, protocol adapters,
               enterprise connectors, and human–machine interfaces. */

        package Communication {
            doc /* Industrial protocols (OPC UA, MQTT, PROFINET),
                   vision-specific protocols (GigE Vision, GenICam),
                   and enterprise APIs (REST, gRPC). */
        }

        package DataManagement {
            doc /* Image storage, metadata cataloguing, dataset
                   versioning (DVC), labelling pipelines, and
                   data lifecycle governance. */
        }

        package EnterpriseConnectors {
            doc /* Interfaces to MES, ERP, SCADA, PLM, and QMS systems.
                   Includes OPC UA information models, ISA-95 mappings,
                   and batch/lot traceability. */
        }

        package HumanMachineInterface {
            doc /* Operator displays, annotation tools, configuration
                   GUIs, mobile dashboards, and AR/VR overlays for
                   assisted inspection. */
        }
    }

    // ─── Cross-cutting: Operations ───────────────────────────────
    package Operations {
        doc /* Cross-cutting concern for ongoing system health,
               model lifecycle management, and continuous improvement.
               Encompasses MLOps, monitoring, and maintenance. */

        package ModelLifecycle {
            doc /* Training orchestration, experiment tracking,
                   model registry, version control, A/B testing,
                   and champion/challenger deployment patterns. */
        }

        package Monitoring {
            doc /* Inference latency, throughput, model drift detection,
                   data quality monitoring, hardware health, and
                   alerting / escalation. */
        }

        package CICDPipeline {
            doc /* Continuous integration and deployment for vision
                   models: automated testing, validation gates,
                   canary deployments, rollback mechanisms, and
                   OT change control integration. */
        }

        package Maintenance {
            doc /* Preventive and corrective maintenance: lens cleaning
                   schedules, recalibration triggers, firmware updates,
                   and spare parts management. */
        }
    }

    // ─── Cross-cutting: Governance ───────────────────────────────
    package Governance {
        doc /* Cross-cutting concern for regulatory compliance, risk
               management, and ethical oversight of VI systems.
               Addresses the non-deterministic nature of AI-based
               vision and evolving regulatory frameworks. */

        package RegulatoryCompliance {
            doc /* EU AI Act classification, FDA 21 CFR Part 11,
                   ISO 42001 AI management systems, industry-specific
                   standards (IATF 16949, ISO 13485, GAMP 5), and
                   conformity assessment procedures. */
        }

        package DataPrivacy {
            doc /* GDPR, CCPA, and sector-specific data protection:
                   image anonymisation, consent management, data
                   residency, retention policies, and DPIA. */
        }

        package RiskManagement {
            doc /* AI risk assessment frameworks, FMEA for vision
                   systems, non-deterministic failure modes,
                   confidence thresholds, and fallback strategies. */
        }

        package AuditAndTraceability {
            doc /* Model provenance, training data lineage, decision
                   audit logs, explainability artifacts (Grad-CAM,
                   SHAP), and regulatory submission packages. */
        }
    }
}
