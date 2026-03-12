// ═══════════════════════════════════════════════════════════════════
// Visual Intelligence Reference Architecture — Internal Block Diagram
// SysML v2 Textual Notation  |  Version: 0.1
// ═══════════════════════════════════════════════════════════════════
//
// Shows the internal structure of VISolutionSystem: part usages,
// port bindings, connections, and item flows between subsystems.

package VISolution {

    package InternalStructure {

        // ═══ TOP-LEVEL SYSTEM INTERNAL STRUCTURE ═════════════════

        part viSystem : VISolutionSystem {
            doc /* Internal wiring of the VI solution showing all
                   port-to-port connections and typed item flows. */

            // ── Part Usages (instances) ──────────────────────
            part sensing : Sensing::SensingSubsystem;
            part perception : Perception::PerceptionSubsystem;
            part representation : Representation::RepresentationSubsystem;
            part meaning : Meaning::MeaningSubsystem;
            part task : Task::TaskSubsystem;
            part integration : Integration::IntegrationSubsystem;
            part operations : Operations::OperationsSubsystem;
            part governance : Governance::GovernanceSubsystem;

            // ── External Interface Ports ─────────────────────
            port extTriggerIn : TriggerPort {
                doc /* External trigger from production line. */
            }

            port extDecisionOut : DataPort {
                doc /* Pass/Fail decision to production line. */
            }

            port extEnterpriseOut : DataPort {
                doc /* Results and telemetry to MES/ERP/QMS. */
            }

            port extControlOut : ControlPort {
                doc /* Actuator commands to downstream equipment. */
            }

            // ── PRIMARY PIPELINE CONNECTIONS ─────────────────

            // External trigger → Sensing
            connection extTriggerToSensing
                connect extTriggerIn to sensing.triggerIn;

            // L1 → L2: ImageFrame flow
            interface sensingToPerception
                connect sensing.framesOut to perception.framesIn {
                    item : ImageFrame;
                    doc /* Raw or computationally enhanced image frames
                           flowing at the configured frame rate. */
                }

            // L2 → L3: FeatureMap flow
            interface perceptionToRepresentation
                connect perception.featuresOut to representation.featuresIn {
                    item : FeatureMap;
                    doc /* Learned embeddings or classical descriptors.
                           Tensor shape depends on backbone architecture. */
                }

            // L3 → L4: DetectionResult flow
            interface representationToMeaning
                connect representation.detectionsOut to meaning.detectionsIn {
                    item : DetectionResult;
                    doc /* Bounding boxes, masks, and confidence scores
                           for all detected objects in the frame. */
                }

            // L4 → L5: Classification flow
            interface meaningToTask
                connect meaning.classificationsOut to task.meaningIn {
                    item : ClassificationResult;
                    doc /* Semantic labels, anomaly scores, and
                           temporal context for decision-making. */
                }

            // L5 → External: Decision output
            connection taskToLine
                connect task.decisionsOut to extDecisionOut;

            // L5 → External: Control output
            connection taskToActuator
                connect task.controlOut to extControlOut;

            // ── INTEGRATION CONNECTIONS ──────────────────────

            // Task → Integration (result logging)
            interface taskToIntegration
                connect task.decisionsOut to integration.dataIn {
                    item : Decision;
                    doc /* Every decision logged to data management
                           and forwarded to enterprise connectors. */
                }

            // Integration → External enterprise
            connection integrationToEnterprise
                connect integration.dataOut to extEnterpriseOut;

            // ── OPERATIONS CONNECTIONS ───────────────────────

            // Task → Operations (telemetry)
            interface taskToOperations
                connect task.statusOut to operations.dataIn {
                    doc /* Inference latency, confidence distributions,
                           and throughput counters for drift detection. */
                }

            // Operations → Perception (model update)
            interface operationsToPerception
                connect operations.dataOut to perception.dataIn {
                    item : ModelArtifact;
                    doc /* Hot-swap model deployment via CI/CD pipeline.
                           New model weights pushed to feature extractor
                           or detector without system restart. */
                }

            // Operations → Meaning (model update)
            interface operationsToMeaning
                connect operations.dataOut to meaning.dataIn {
                    item : ModelArtifact;
                    doc /* Updated classification or anomaly detection
                           model deployed via the same CI/CD path. */
                }

            // Operations drift alert → Governance
            interface operationsToGovernance
                connect operations.statusOut to governance.dataIn {
                    item : DriftSignal;
                    doc /* Drift alerts routed to governance for
                           regulatory impact assessment. */
                }

            // ── GOVERNANCE CONNECTIONS ───────────────────────

            // Governance → Task (compliance constraints)
            interface governanceToTask
                connect governance.dataOut to task.dataIn {
                    doc /* Regulatory constraints, confidence floor
                           overrides, and mandatory escalation rules. */
                }

            // Governance audit trail ← all subsystems
            // (Modelled as a broadcast monitor connection)
            interface auditCollection
                connect task.statusOut to governance.dataIn {
                    doc /* Decision audit trail: every verdict with
                           model version, input hash, and config state. */
                }
        }
    }
}
