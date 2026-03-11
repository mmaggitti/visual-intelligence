import { useState, useRef } from "react";

const USE_CASES = [
  // ── Identify ──────────────────────────────────────────────────────────────
  { id:"UC-001", name:"Barcode / QR Code Reading",                      problem_type:"Identify",     subtype:"Barcode / QR reading",                              primary_layer:"L1", layer_range:"L0–L1", domain:"Manufacturing / Logistics",              foundations:["MV","CV"],          complexity:"Simple",   offering:"Prove" },
  { id:"UC-002", name:"OCR / Label Text Reading",                       problem_type:"Identify",     subtype:"OCR / character reading",                           primary_layer:"L2", layer_range:"L1–L2", domain:"Manufacturing",                           foundations:["MV","CV"],          complexity:"Simple",   offering:"Prove" },
  { id:"UC-003", name:"Part / Component Classification",                problem_type:"Identify",     subtype:"Object recognition",                                primary_layer:"L2", layer_range:"L1–L2", domain:"Manufacturing",                           foundations:["CV"],               complexity:"Moderate", offering:"Prove" },
  { id:"UC-004", name:"License Plate Recognition (LPR)",                problem_type:"Identify",     subtype:"OCR / character reading",                           primary_layer:"L2", layer_range:"L1–L2", domain:"Transportation / Logistics",              foundations:["CV"],               complexity:"Moderate", offering:"Prove" },
  { id:"UC-005", name:"Facial Recognition / Access Control",            problem_type:"Identify",     subtype:"Facial recognition",                                primary_layer:"L2", layer_range:"L1–L2", domain:"General / Security",                      foundations:["CV"],               complexity:"Moderate", offering:"Assess" },
  { id:"UC-006", name:"Direct Part Mark (DPM) Code Reading",            problem_type:"Identify",     subtype:"Barcode / QR reading",                              primary_layer:"L1", layer_range:"L0–L1", domain:"Manufacturing",                           foundations:["MV","CV"],          complexity:"Simple",   offering:"Prove" },
  { id:"UC-007", name:"Brand / Logo / Packaging Recognition",           problem_type:"Identify",     subtype:"Object recognition",                                primary_layer:"L2", layer_range:"L1–L2", domain:"Retail / Logistics",                      foundations:["CV"],               complexity:"Moderate", offering:"Prove" },
  { id:"UC-008", name:"Multi-SKU Scene Inventory Scan",                 problem_type:"Identify",     subtype:"Object recognition",                                primary_layer:"L3", layer_range:"L1–L3", domain:"Logistics & Warehouse",                   foundations:["CV"],               complexity:"Complex",  offering:"Assess" },
  { id:"UC-009", name:"Damaged / Occluded Object Identification",       problem_type:"Identify",     subtype:"Object recognition",                                primary_layer:"L3", layer_range:"L2–L3", domain:"Logistics / Retail",                      foundations:["CV"],               complexity:"Complex",  offering:"Assess" },
  { id:"UC-014", name:"Material / Surface Type Detection",              problem_type:"Identify",     subtype:"Material classification",                           primary_layer:"L2", layer_range:"L1–L2", domain:"Manufacturing",                           foundations:["CV"],               complexity:"Moderate", offering:"Prove" },
  { id:"UC-055", name:"Object Classification Advisor Demo Tool",        problem_type:"Identify",     subtype:"Object classification / advisory interface",         primary_layer:"L2", layer_range:"L1–L2", domain:"Professional Services / Cross-Sector",    foundations:["CV"],               complexity:"Moderate", offering:"Assess",  source:"Credential" },
  { id:"UC-057", name:"Assistive Vision AI for Visually Impaired Users",problem_type:"Identify",     subtype:"Scene understanding / assistive technology",         primary_layer:"L5", layer_range:"L1–L5", domain:"Healthcare / Accessibility",              foundations:["CV","AIV","AI"],    complexity:"Complex",  offering:"Build",   source:"Credential" },
  { id:"UC-061", name:"Aerial Imagery Land Parcel Classification",      problem_type:"Identify",     subtype:"Geospatial classification / semantic segmentation",  primary_layer:"L4", layer_range:"L1–L4", domain:"Government / Geospatial",                 foundations:["CV"],               complexity:"Complex",  offering:"Build",   source:"Credential" },
  { id:"UC-065", name:"Voice-Activated Facial Recognition Guest Check-In",problem_type:"Identify",  subtype:"Face recognition / identity verification",           primary_layer:"L2", layer_range:"L1–L2", domain:"Hospitality / Retail",                    foundations:["CV","AI"],          complexity:"Moderate", offering:"Build",   source:"Credential" },
  { id:"UC-066", name:"Sign Language to Speech Real-Time Translation",  problem_type:"Identify",     subtype:"Gesture recognition / sign language interpretation", primary_layer:"L5", layer_range:"L1–L5", domain:"Healthcare / Accessibility",              foundations:["CV","AIV"],         complexity:"Complex",  offering:"Build",   source:"Credential" },
  { id:"UC-070", name:"Liquid Colour Classification for Wastewater Compliance", problem_type:"Identify", subtype:"Colour classification / environmental monitoring", primary_layer:"L1", layer_range:"L0–L1", domain:"Environment / Utilities",             foundations:["MV","CV"],          complexity:"Simple",   offering:"Prove",   source:"Credential" },
  { id:"UC-076", name:"Smart Parking Space Occupancy Detection",        problem_type:"Identify",     subtype:"Occupancy detection / space availability",          primary_layer:"L2", layer_range:"L1–L2", domain:"Smart City / Transportation",             foundations:["CV"],               complexity:"Simple",   offering:"Build",   source:"Credential" },

  // ── Measure ───────────────────────────────────────────────────────────
  { id:"UC-010", name:"Dimensional Metrology (2D)",                     problem_type:"Measure",  subtype:"Dimensional measurement",                           primary_layer:"L1", layer_range:"L0–L1", domain:"Manufacturing",                           foundations:["MV","CV"],          complexity:"Simple",   offering:"Prove" },
  { id:"UC-011", name:"Colorimetry / Color Measurement",                problem_type:"Measure",  subtype:"Colorimetry",                                       primary_layer:"L1", layer_range:"L0–L1", domain:"Manufacturing",                           foundations:["MV","CV"],          complexity:"Simple",   offering:"Prove" },
  { id:"UC-012", name:"Gap & Flush Measurement",                        problem_type:"Measure",  subtype:"Dimensional measurement",                           primary_layer:"L1", layer_range:"L0–L1", domain:"Manufacturing / Automotive",               foundations:["MV","CV"],          complexity:"Moderate", offering:"Prove" },
  { id:"UC-013", name:"Fill Level / Volume Estimation",                 problem_type:"Measure",  subtype:"Volume / level measurement",                        primary_layer:"L2", layer_range:"L1–L2", domain:"Manufacturing / Food & Beverage",          foundations:["CV"],               complexity:"Moderate", offering:"Prove" },
  { id:"UC-015", name:"3D Scanning / Point Cloud Capture",              problem_type:"Measure",  subtype:"3D reconstruction",                                 primary_layer:"L1", layer_range:"L0–L1", domain:"Manufacturing / Construction",             foundations:["MV","CV"],          complexity:"Moderate", offering:"Prove" },
  { id:"UC-016", name:"Reality Capture for Digital Twin",               problem_type:"Measure",  subtype:"Reality capture / digital twin",                    primary_layer:"L4", layer_range:"L0–L4", domain:"Manufacturing / Construction",             foundations:["MV","CV"],          complexity:"Complex",  offering:"Assess" },
  { id:"UC-017", name:"Structural Deformation Monitoring",              problem_type:"Measure",  subtype:"3D reconstruction",                                 primary_layer:"L4", layer_range:"L1–L4", domain:"Infrastructure",                          foundations:["MV","CV"],          complexity:"Complex",  offering:"Assess" },
  { id:"UC-029", name:"Object / Part Tracking on Conveyor",             problem_type:"Measure",  subtype:"Position & trajectory tracking",                    primary_layer:"L3", layer_range:"L1–L3", domain:"Manufacturing / Logistics",               foundations:["CV"],               complexity:"Simple",   offering:"Prove" },
  { id:"UC-030", name:"Vehicle Counting / Traffic Analytics",           problem_type:"Measure",  subtype:"Traffic flow measurement",                          primary_layer:"L3", layer_range:"L1–L3", domain:"Transportation / Logistics",              foundations:["CV"],               complexity:"Moderate", offering:"Prove" },
  { id:"UC-033", name:"Pose Estimation / Ergonomics Monitoring",        problem_type:"Measure",  subtype:"Pose estimation",                                   primary_layer:"L3", layer_range:"L1–L3", domain:"Manufacturing",                           foundations:["CV"],               complexity:"Moderate", offering:"Assess" },
  { id:"UC-034", name:"Inventory Level Monitoring (Bin / Shelf)",       problem_type:"Measure",  subtype:"Volume / level measurement",                        primary_layer:"L3", layer_range:"L1–L3", domain:"Logistics & Warehouse",                   foundations:["CV"],               complexity:"Moderate", offering:"Prove" },
  { id:"UC-035", name:"Forklift & Vehicle Path Tracking",               problem_type:"Measure",  subtype:"Position & trajectory tracking",                    primary_layer:"L3", layer_range:"L1–L3", domain:"Logistics & Warehouse",                   foundations:["CV"],               complexity:"Moderate", offering:"Assess" },
  { id:"UC-064", name:"AR Fashion Digital Twin and Avatar Creation",     problem_type:"Measure",  subtype:"Body measurement / 3D reconstruction",              primary_layer:"L4", layer_range:"L1–L4", domain:"Retail / Fashion",                        foundations:["MV","CV"],          complexity:"Complex",  offering:"Build",   source:"Credential" },
  { id:"UC-069", name:"Beer Foam Height Measurement Application",        problem_type:"Measure",  subtype:"Volume / level measurement",                        primary_layer:"L2", layer_range:"L1–L2", domain:"Food & Beverage",                         foundations:["CV"],               complexity:"Simple",   offering:"Prove",   source:"Credential" },
  { id:"UC-075", name:"Smart Cart Retail Customer Flow Tracking",        problem_type:"Measure",  subtype:"Position & trajectory tracking",                    primary_layer:"L5", layer_range:"L1–L5", domain:"Retail",                                  foundations:["CV","AIV"],         complexity:"Moderate", offering:"Prove",   source:"Credential" },
  { id:"UC-081", name:"3D CT Volumetric Baggage Reconstruction",         problem_type:"Measure",  subtype:"3D volumetric reconstruction / X-ray CT",           primary_layer:"L4", layer_range:"L0–L4", domain:"Security / Transportation",               foundations:["MV","CV","AIV"],    complexity:"Complex",  offering:"Build",   source:"Advanced Imaging" },
  { id:"UC-083", name:"Astronomical Sky Survey & Astrometric Reconstruction", problem_type:"Measure", subtype:"Astronomical imaging / astrometric calibration", primary_layer:"L4", layer_range:"L0–L4", domain:"Science / Research",                     foundations:["MV","CV"],          complexity:"Complex",  offering:"Build",   source:"Advanced Imaging" },
  { id:"UC-084", name:"Particle Physics Event Signal Acquisition",       problem_type:"Measure",  subtype:"Particle track signal acquisition",                 primary_layer:"L0", layer_range:"L0",    domain:"Science / Research",                      foundations:["MV"],               complexity:"Complex",  offering:"Build",   source:"Advanced Imaging" },
  { id:"UC-085", name:"MRI Volumetric Anatomical Reconstruction",        problem_type:"Measure",  subtype:"Medical volumetric reconstruction / MRI",           primary_layer:"L4", layer_range:"L0–L4", domain:"Healthcare / Medical Imaging",            foundations:["MV","CV","AIV"],    complexity:"Complex",  offering:"Build",   source:"Advanced Imaging" },

  // ── Evaluate ──────────────────────────────────────────────────────────────
  { id:"UC-018", name:"Thermal / IR Anomaly Detection",                 problem_type:"Evaluate",     subtype:"Anomaly detection",                                 primary_layer:"L2", layer_range:"L1–L2", domain:"Manufacturing / Infrastructure",           foundations:["MV","CV"],          complexity:"Moderate", offering:"Prove" },
  { id:"UC-019", name:"Surface Defect Detection",                       problem_type:"Evaluate",     subtype:"Defect detection",                                  primary_layer:"L2", layer_range:"L1–L2", domain:"Manufacturing",                           foundations:["MV","CV"],          complexity:"Simple",   offering:"Prove" },
  { id:"UC-020", name:"Assembly Verification / Component Presence",     problem_type:"Evaluate",     subtype:"Assembly verification",                             primary_layer:"L2", layer_range:"L1–L2", domain:"Manufacturing",                           foundations:["CV"],               complexity:"Moderate", offering:"Prove" },
  { id:"UC-021", name:"Weld Quality Inspection",                        problem_type:"Evaluate",     subtype:"Quality inspection",                                primary_layer:"L2", layer_range:"L1–L2", domain:"Manufacturing",                           foundations:["MV","CV"],          complexity:"Simple",   offering:"Prove" },
  { id:"UC-022", name:"Packaging Integrity Inspection",                 problem_type:"Evaluate",     subtype:"Quality inspection",                                primary_layer:"L2", layer_range:"L1–L2", domain:"Manufacturing / Food & Beverage",          foundations:["CV"],               complexity:"Moderate", offering:"Prove" },
  { id:"UC-023", name:"PCB / Electronics Inspection (AOI)",             problem_type:"Evaluate",     subtype:"Defect detection",                                  primary_layer:"L2", layer_range:"L1–L2", domain:"Electronics",                             foundations:["MV","CV"],          complexity:"Simple",   offering:"Prove" },
  { id:"UC-024", name:"Label & Print Quality Verification",             problem_type:"Evaluate",     subtype:"Quality inspection",                                primary_layer:"L2", layer_range:"L1–L2", domain:"Manufacturing / Pharma",                  foundations:["MV","CV"],          complexity:"Simple",   offering:"Prove" },
  { id:"UC-025", name:"Pharmaceutical Vial Inspection",                 problem_type:"Evaluate",     subtype:"Defect detection",                                  primary_layer:"L2", layer_range:"L1–L2", domain:"Healthcare / Pharma",                     foundations:["MV","CV"],          complexity:"Simple",   offering:"Prove" },
  { id:"UC-026", name:"Multi-step Assembly Sequence Verification",      problem_type:"Evaluate",     subtype:"Assembly verification",                             primary_layer:"L3", layer_range:"L1–L3", domain:"Manufacturing",                           foundations:["CV"],               complexity:"Complex",  offering:"Assess" },
  { id:"UC-027", name:"Context-aware Quality Evaluation",               problem_type:"Evaluate",     subtype:"Quality inspection",                                primary_layer:"L3", layer_range:"L1–L3", domain:"Manufacturing",                           foundations:["CV"],               complexity:"Complex",  offering:"Assess" },
  { id:"UC-031", name:"PPE Detection & Compliance Monitoring",          problem_type:"Evaluate",     subtype:"Safety compliance monitoring",                      primary_layer:"L3", layer_range:"L1–L3", domain:"Manufacturing / Construction",             foundations:["CV"],               complexity:"Moderate", offering:"Prove" },
  { id:"UC-032", name:"Safety Zone / Restricted Area Monitoring",       problem_type:"Evaluate",     subtype:"Safety compliance monitoring",                      primary_layer:"L3", layer_range:"L1–L3", domain:"Manufacturing / Logistics",               foundations:["CV"],               complexity:"Moderate", offering:"Prove" },
  { id:"UC-036", name:"Activity Recognition & Work Instruction Compliance", problem_type:"Evaluate", subtype:"Activity recognition / compliance",                 primary_layer:"L5", layer_range:"L1–L5", domain:"Manufacturing",                           foundations:["CV","AIV"],         complexity:"Complex",  offering:"Assess" },
  { id:"UC-038", name:"Sports Performance Analytics",                   problem_type:"Evaluate",     subtype:"Performance analysis",                              primary_layer:"L5", layer_range:"L1–L5", domain:"Sports & Entertainment",                  foundations:["CV","AIV"],         complexity:"Complex",  offering:"Assess" },
  { id:"UC-039", name:"Process Flow Bottleneck Detection",              problem_type:"Evaluate",     subtype:"Process performance analysis",                      primary_layer:"L5", layer_range:"L1–L5", domain:"Manufacturing / Logistics",               foundations:["CV","AIV"],         complexity:"Complex",  offering:"Assess" },
  { id:"UC-040", name:"Video-based Change Detection (Process / Layout)",problem_type:"Evaluate",     subtype:"Anomaly detection",                                 primary_layer:"L5", layer_range:"L1–L5", domain:"Manufacturing / General",                 foundations:["CV","AIV"],         complexity:"Moderate", offering:"Prove" },
  { id:"UC-051", name:"Vehicle Damage Assessment for Insurance Claims", problem_type:"Evaluate",     subtype:"Damage assessment / cost evaluation",               primary_layer:"L3", layer_range:"L1–L3", domain:"Insurance / Finance",                     foundations:["CV"],               complexity:"Complex",  offering:"Prove",   source:"Credential" },
  { id:"UC-052", name:"Visual Analytics Data Hub for Renewable Energy", problem_type:"Evaluate",     subtype:"Asset condition monitoring",                        primary_layer:"L3", layer_range:"L1–L3", domain:"Energy / Utilities",                      foundations:["CV","AIV"],         complexity:"Moderate", offering:"Prove",   source:"Credential" },
  { id:"UC-053", name:"Electric Power Infrastructure: CV Cost Savings POC", problem_type:"Evaluate", subtype:"Operational efficiency assessment",                 primary_layer:"L3", layer_range:"L1–L3", domain:"Energy / Utilities",                      foundations:["CV"],               complexity:"Moderate", offering:"Assess",  source:"Credential" },
  { id:"UC-054", name:"Worker Safety Monitoring for Utility Field Ops", problem_type:"Evaluate",     subtype:"Safety compliance monitoring",                      primary_layer:"L3", layer_range:"L1–L3", domain:"Energy / Utilities",                      foundations:["CV","AIV"],         complexity:"Complex",  offering:"Build",   source:"Credential" },
  { id:"UC-056", name:"Steel Mfg: Automated Safety and Quality Monitoring", problem_type:"Evaluate", subtype:"Safety compliance / defect detection",              primary_layer:"L3", layer_range:"L1–L3", domain:"Manufacturing / Heavy Industry",           foundations:["CV","AIV"],         complexity:"Complex",  offering:"Build",   source:"Credential" },
  { id:"UC-058", name:"Government Services: Visual Fraud Detection POC",problem_type:"Evaluate",     subtype:"Fraud detection / document verification",           primary_layer:"L3", layer_range:"L1–L3", domain:"Government / Public Sector",              foundations:["CV","AI"],          complexity:"Complex",  offering:"Prove",   source:"Credential" },
  { id:"UC-059", name:"Automated Visual Pipeline Inspection (Oil & Gas)",problem_type:"Evaluate",    subtype:"Infrastructure inspection / defect detection",      primary_layer:"L4", layer_range:"L1–L4", domain:"Energy / Oil & Gas",                      foundations:["MV","CV"],          complexity:"Complex",  offering:"Prove",   source:"Credential" },
  { id:"UC-060", name:"Drone-Based Boiler Interior Inspection",         problem_type:"Evaluate",     subtype:"Industrial asset inspection",                       primary_layer:"L3", layer_range:"L1–L3", domain:"Manufacturing / Energy",                  foundations:["MV","CV"],          complexity:"Complex",  offering:"Build",   source:"Credential" },
  { id:"UC-062", name:"Smart City Multi-Camera Safety Monitoring",      problem_type:"Evaluate",     subtype:"Public safety monitoring / crowd analytics",        primary_layer:"L5", layer_range:"L1–L5", domain:"Government / Smart City",                 foundations:["CV","AIV"],         complexity:"Complex",  offering:"Prove",   source:"Credential" },
  { id:"UC-063", name:"Digital Boiler Inspection Analytics Platform",   problem_type:"Evaluate",     subtype:"Industrial asset inspection / maintenance analytics",primary_layer:"L3", layer_range:"L1–L3", domain:"Manufacturing / Energy",                  foundations:["CV"],               complexity:"Moderate", offering:"Build",   source:"Credential" },
  { id:"UC-071", name:"Visual Fashion Look Assessment and Styling Adviser", problem_type:"Evaluate",  subtype:"Style assessment / recommendation",                 primary_layer:"L3", layer_range:"L1–L3", domain:"Retail / Fashion",                        foundations:["CV","AI"],          complexity:"Moderate", offering:"Prove",   source:"Credential" },
  { id:"UC-073", name:"PPE Compliance Monitoring in Hazardous Environments", problem_type:"Evaluate", subtype:"Safety compliance monitoring",                     primary_layer:"L3", layer_range:"L1–L3", domain:"Manufacturing / Construction / Mining",    foundations:["CV"],               complexity:"Moderate", offering:"Build",   source:"Credential" },
  { id:"UC-074", name:"AI-Guided Virtual Physical Therapist",           problem_type:"Evaluate",     subtype:"Pose estimation / movement quality assessment",     primary_layer:"L5", layer_range:"L1–L5", domain:"Healthcare / Rehabilitation",             foundations:["CV","AIV","AI"],    complexity:"Complex",  offering:"Build",   source:"Credential" },
  { id:"UC-077", name:"AI-Assisted Remote Immigration Document Processing", problem_type:"Evaluate",  subtype:"Document verification / identity validation",       primary_layer:"L3", layer_range:"L1–L3", domain:"Government / Public Sector",              foundations:["CV","AI"],          complexity:"Complex",  offering:"Prove",   source:"Credential" },
  { id:"UC-078", name:"Medical Imaging AI for Degenerative Joint Disease", problem_type:"Evaluate",   subtype:"Medical image analysis / diagnostic support",       primary_layer:"L3", layer_range:"L1–L3", domain:"Healthcare / Pharma",                     foundations:["CV","AI"],          complexity:"Complex",  offering:"Prove",   source:"Credential" },
  { id:"UC-080", name:"Multi-Channel Visual Anomaly Detector",          problem_type:"Evaluate",     subtype:"Multi-modal anomaly detection",                     primary_layer:"L3", layer_range:"L1–L3", domain:"Manufacturing / General",                 foundations:["CV"],               complexity:"Complex",  offering:"Prove",   source:"Credential" },
  { id:"UC-082", name:"Checkpoint Baggage Threat Evaluation",          problem_type:"Evaluate",     subtype:"Threat assessment / security screening",             primary_layer:"L4", layer_range:"L0–L4", domain:"Security / Transportation",               foundations:["CV","AIV","AI"],    complexity:"Complex",  offering:"Build",   source:"Advanced Imaging" },
  { id:"UC-086", name:"Food Nutrition Estimation from Photograph",      problem_type:"Evaluate",     subtype:"Food recognition / nutritional estimation",          primary_layer:"L3", layer_range:"L1–L3", domain:"Consumer / Health & Wellness",             foundations:["CV","AIV"],         complexity:"Moderate", offering:"Build" },

  // ── Predict ───────────────────────────────────────────────────────────────
  { id:"UC-028", name:"Predictive Quality Monitoring",                  problem_type:"Predict",      subtype:"Predictive quality / defect forecasting",           primary_layer:"L5", layer_range:"L1–L5", domain:"Manufacturing",                           foundations:["CV","AIV"],         complexity:"Complex",  offering:"Assess" },
  { id:"UC-037", name:"Predictive Safety / Near-Miss Detection",        problem_type:"Predict",      subtype:"Predictive safety / near-miss",                     primary_layer:"L5", layer_range:"L1–L5", domain:"Manufacturing / Logistics",               foundations:["CV","AIV"],         complexity:"Complex",  offering:"Assess" },
  { id:"UC-072", name:"Aquatic Safety Monitor: Drowning Pose Estimation",problem_type:"Predict",     subtype:"Distress prediction / pose estimation",             primary_layer:"L5", layer_range:"L1–L5", domain:"Public Safety / Sports & Leisure",         foundations:["CV","AIV"],         complexity:"Complex",  offering:"Build",   source:"Credential" },

  // ── Control ───────────────────────────────────────────────────────────────
  { id:"UC-041", name:"Robot Pick & Place Guidance",                    problem_type:"Control",      subtype:"Robot guidance",                                    primary_layer:"L4", layer_range:"L1–L4", domain:"Manufacturing",                           foundations:["MV","CV"],          complexity:"Moderate", offering:"Prove" },
  { id:"UC-042", name:"Bin Picking (Random Pose)",                      problem_type:"Control",      subtype:"Robot guidance",                                    primary_layer:"L4", layer_range:"L1–L4", domain:"Manufacturing / Logistics",               foundations:["MV","CV"],          complexity:"Complex",  offering:"Assess" },
  { id:"UC-043", name:"AGV / Tugger Navigation",                        problem_type:"Control",      subtype:"Autonomous navigation",                             primary_layer:"L4", layer_range:"L1–L4", domain:"Logistics & Warehouse",                   foundations:["MV","CV","AIV"],    complexity:"Moderate", offering:"Prove" },
  { id:"UC-044", name:"Collaborative Robot (Cobot) Operation",          problem_type:"Control",      subtype:"Collaborative robotics",                            primary_layer:"L5", layer_range:"L1–L5", domain:"Manufacturing",                           foundations:["CV","AIV"],         complexity:"Complex",  offering:"Assess" },
  { id:"UC-045", name:"AMR Fleet Management",                           problem_type:"Control",      subtype:"Autonomous fleet coordination",                     primary_layer:"L5", layer_range:"L1–L5", domain:"Logistics & Warehouse",                   foundations:["CV","AIV","AI"],    complexity:"Complex",  offering:"Assess" },
  { id:"UC-046", name:"Drone Infrastructure Inspection",                problem_type:"Control",      subtype:"Autonomous drone navigation",                       primary_layer:"L4", layer_range:"L1–L4", domain:"Infrastructure",                          foundations:["MV","CV"],          complexity:"Complex",  offering:"Assess" },
  { id:"UC-047", name:"Retail Shelf Planogram Compliance",              problem_type:"Control",      subtype:"Autonomous compliance enforcement",                 primary_layer:"L3", layer_range:"L1–L3", domain:"Retail",                                  foundations:["CV"],               complexity:"Moderate", offering:"Assess" },
  { id:"UC-048", name:"Agricultural Precision Robotics",                problem_type:"Control",      subtype:"Robot guidance",                                    primary_layer:"L4", layer_range:"L1–L4", domain:"Agriculture",                             foundations:["MV","CV","AIV"],    complexity:"Complex",  offering:"Assess" },
  { id:"UC-049", name:"Closed-loop Vision-guided Process Control",      problem_type:"Control",      subtype:"Closed-loop vision control",                        primary_layer:"L5", layer_range:"L1–L5", domain:"Manufacturing",                           foundations:["MV","CV","AIV"],    complexity:"Complex",  offering:"Transform" },
  { id:"UC-050", name:"Autonomous Vehicle / Industrial Self-driving",   problem_type:"Control",      subtype:"Self-driving / autonomous navigation",              primary_layer:"L5", layer_range:"L1–L5", domain:"Transportation / Logistics",              foundations:["MV","CV","AIV","AI"],complexity:"Complex", offering:"Transform" },
  { id:"UC-067", name:"Speech to Sign Language Real-Time Interpreter",  problem_type:"Control",      subtype:"Speech recognition / sign language synthesis",      primary_layer:"L5", layer_range:"L1–L5", domain:"Healthcare / Accessibility",              foundations:["AIV","AI"],         complexity:"Complex",  offering:"Build",   source:"Credential" },
  { id:"UC-068", name:"Autonomous Fruit Harvesting Robot",              problem_type:"Control",      subtype:"Autonomous navigation / robotic manipulation",      primary_layer:"L5", layer_range:"L1–L5", domain:"Agriculture",                             foundations:["MV","CV","AIV","AI"],complexity:"Complex", offering:"Build",   source:"Credential" },
  { id:"UC-079", name:"Smart Traffic Flow Orchestration and Signal Optimisation", problem_type:"Control", subtype:"Traffic management / signal optimisation",     primary_layer:"L5", layer_range:"L1–L5", domain:"Smart City / Transportation",             foundations:["CV","AIV","AI"],    complexity:"Complex",  offering:"Build",   source:"Credential" },
];

const PROBLEM_TYPES = ["Identify", "Measure", "Evaluate", "Predict", "Control"];

// L6 shown as frontier row (empty), L0 not shown (bedrock substrate)
const LAYERS = ["L6", "L5", "L4", "L3", "L2", "L1"];

const PT_COLORS = {
  Identify:    { bg: "#3B82F6", light: "#EFF6FF", border: "#BFDBFE" },
  Measure: { bg: "#10B981", light: "#ECFDF5", border: "#A7F3D0" },
  Evaluate:    { bg: "#F59E0B", light: "#FFFBEB", border: "#FDE68A" },
  Predict:     { bg: "#8B5CF6", light: "#F5F3FF", border: "#DDD6FE" },
  Control:     { bg: "#EF4444", light: "#FEF2F2", border: "#FECACA" },
};

const PT_SUBTITLES = {
  Identify:    "Recognise & Classify",
  Measure: "Calculate & Quantify",
  Evaluate:    "Inspect & Judge",
  Predict:     "Forecast & Anticipate",
  Control:     "Plan & Act",
};

const LAYER_LABELS = {
  L1: "Feature", L2: "Object", L3: "Scene", L4: "World", L5: "Sequence", L6: "Causality",
};

const LAYER_DESC = {
  L1: "Edges · Texture · Pattern",
  L2: "Entities · Segments · Parts",
  L3: "Relations · Context · Layout",
  L4: "Coordinates · Maps · Twins",
  L5: "Trajectories · Goals · Time",
  L6: "Why · Counterfactual · Root Cause",
};

// Foundation taxonomy
const FDN_META = {
  MV:  { bg: "#0EA5E9", desc: "Machine Vision",  ring: "#BAE6FD" },
  CV:  { bg: "#059669", desc: "Computer Vision",  ring: "#A7F3D0" },
  AIV: { bg: "#7C3AED", desc: "AI Vision",        ring: "#DDD6FE" },
  AI:  { bg: "#DC2626", desc: "Agentic AI",       ring: "#FECACA" },
};

// Dot colour by source
const SOURCE_COLORS = {
  default:           "#334155",   // Library use cases — slate
  Credential:        "#0EA5E9",   // Credential use cases — sky blue
  "Advanced Imaging":"#8B5CF6",   // Advanced Imaging use cases — violet
};

const CMPLX = {
  Simple:   { r: 8,  label: "Simple" },
  Moderate: { r: 11, label: "Moderate" },
  Complex:  { r: 14, label: "Complex" },
};

const OFFERING_COLORS = {
  Assess:    "#3B82F6",
  Prove:     "#10B981",
  Build:     "#F59E0B",
  Transform: "#8B5CF6",
};

export default function UCMap() {
  const [tooltip, setTooltip]   = useState(null);
  const [filterFdn, setFilterFdn] = useState(null);
  const [filterPT,  setFilterPT]  = useState(null);
  const [filterLyr, setFilterLyr] = useState(null);
  const [filterSrc, setFilterSrc] = useState(null);
  const [hovered, setHovered]   = useState(null);
  const svgRef = useRef(null);

  // Build matrix: pt → layer → [use_cases]
  const matrix = {};
  PROBLEM_TYPES.forEach(pt => {
    matrix[pt] = {};
    LAYERS.forEach(l => { matrix[pt][l] = []; });
  });
  USE_CASES.forEach(uc => {
    if (matrix[uc.problem_type]?.[uc.primary_layer] !== undefined) {
      matrix[uc.problem_type][uc.primary_layer].push(uc);
    }
  });

  const ucVisible = (uc) =>
    (!filterFdn || uc.foundations.includes(filterFdn)) &&
    (!filterPT  || uc.problem_type === filterPT) &&
    (!filterLyr || uc.primary_layer === filterLyr) &&
    (!filterSrc || (filterSrc === "Credential" ? uc.source === "Credential" : !uc.source));

  const filtered = USE_CASES.filter(ucVisible);

  // SVG layout — extra row for L6
  const COL_W = 152, ROW_H = 100, PAD_L = 116, PAD_T = 82, PAD_B = 40, PAD_R = 20;
  const SVG_W = PAD_L + PROBLEM_TYPES.length * COL_W + PAD_R;
  const SVG_H = PAD_T + LAYERS.length * ROW_H + PAD_B;

  function getDotPositions(count) {
    const perRow = Math.ceil(Math.sqrt(count));
    return Array.from({ length: count }, (_, i) => {
      const row = Math.floor(i / perRow);
      const col = i % perRow;
      const totalRows = Math.ceil(count / perRow);
      const rowCount = row < totalRows - 1 ? perRow : count - row * perRow;
      return {
        dx: (col - (rowCount - 1) / 2) * 26,
        dy: (row - (totalRows - 1) / 2) * 26,
      };
    });
  }

  function cellX(pi) { return PAD_L + pi * COL_W + COL_W / 2; }
  function cellY(li) { return PAD_T + li * ROW_H + ROW_H / 2; }

  const fdn_counts = {};
  Object.keys(FDN_META).forEach(f => { fdn_counts[f] = 0; });
  USE_CASES.forEach(uc => uc.foundations.forEach(f => { if (fdn_counts[f] !== undefined) fdn_counts[f]++; }));

  const anyFilter = filterFdn || filterPT || filterLyr || filterSrc;

  return (
    <div style={{ fontFamily: "Inter, Arial, sans-serif", background: "#F8FAFC", minHeight: "100vh", padding: "24px" }}>

      {/* Header */}
      <div style={{ marginBottom: 20 }}>
        <div style={{ fontSize: 11, fontWeight: 700, color: "#0EA5E9", letterSpacing: 3, textTransform: "uppercase", marginBottom: 4 }}>
          Visual Intelligence Practice
        </div>
        <h1 style={{ margin: 0, fontSize: 26, fontWeight: 800, color: "#0F1B2D" }}>Use Case Map</h1>
        <p style={{ margin: "6px 0 0", fontSize: 13, color: "#64748B" }}>
          {USE_CASES.length} use cases · Problem Type (x) × Semantic Abstraction (y) · L0 Signal is the universal substrate · L6 Causality is the frontier
        </p>
      </div>

      {/* Controls */}
      <div style={{ display: "flex", gap: 12, flexWrap: "wrap", marginBottom: 20, alignItems: "center" }}>

        {/* Foundation filter */}
        <div style={{ display: "flex", gap: 6, alignItems: "center" }}>
          <span style={{ fontSize: 11, fontWeight: 600, color: "#64748B", textTransform: "uppercase", letterSpacing: 1 }}>Foundation</span>
          {Object.entries(FDN_META).map(([f, v]) => (
            <button key={f} onClick={() => setFilterFdn(filterFdn === f ? null : f)}
              style={{
                padding: "4px 10px", borderRadius: 20, border: "2px solid",
                borderColor: filterFdn === f ? v.bg : "#E2E8F0",
                background: filterFdn === f ? v.bg : "white",
                color: filterFdn === f ? "white" : "#475569",
                fontWeight: 600, fontSize: 12, cursor: "pointer", transition: "all 0.15s",
              }}>
              {f} <span style={{ opacity: 0.75, fontWeight: 400 }}>({fdn_counts[f]})</span>
            </button>
          ))}
        </div>

        <div style={{ width: 1, height: 28, background: "#E2E8F0" }} />

        {/* Problem Type filter */}
        <div style={{ display: "flex", gap: 6, alignItems: "center" }}>
          <span style={{ fontSize: 11, fontWeight: 600, color: "#64748B", textTransform: "uppercase", letterSpacing: 1 }}>Type</span>
          {PROBLEM_TYPES.map(pt => (
            <button key={pt} onClick={() => setFilterPT(filterPT === pt ? null : pt)}
              style={{
                padding: "4px 10px", borderRadius: 20, border: "2px solid",
                borderColor: filterPT === pt ? PT_COLORS[pt].bg : "#E2E8F0",
                background: filterPT === pt ? PT_COLORS[pt].bg : "white",
                color: filterPT === pt ? "white" : "#475569",
                fontWeight: 600, fontSize: 12, cursor: "pointer", transition: "all 0.15s",
              }}>
              {pt}
            </button>
          ))}
        </div>

        <div style={{ width: 1, height: 28, background: "#E2E8F0" }} />

        {/* Source filter */}
        <div style={{ display: "flex", gap: 6, alignItems: "center" }}>
          <span style={{ fontSize: 11, fontWeight: 600, color: "#64748B", textTransform: "uppercase", letterSpacing: 1 }}>Source</span>
          {[["Library", null], ["Credential", "Credential"]].map(([label, val]) => (
            <button key={label} onClick={() => setFilterSrc(filterSrc === val ? null : val)}
              style={{
                padding: "4px 10px", borderRadius: 20, border: "2px solid",
                borderColor: filterSrc === val ? "#0F172A" : "#E2E8F0",
                background: filterSrc === val ? "#0F172A" : "white",
                color: filterSrc === val ? "white" : "#475569",
                fontWeight: 600, fontSize: 12, cursor: "pointer", transition: "all 0.15s",
              }}>
              {label} <span style={{ opacity: 0.75, fontWeight: 400 }}>
                ({label === "Library" ? USE_CASES.filter(u => !u.source).length : USE_CASES.filter(u => u.source === "Credential").length})
              </span>
            </button>
          ))}
        </div>

        {anyFilter && (
          <button onClick={() => { setFilterFdn(null); setFilterPT(null); setFilterLyr(null); setFilterSrc(null); }}
            style={{ padding: "4px 10px", borderRadius: 20, border: "2px solid #EF4444",
              background: "white", color: "#EF4444", fontWeight: 600, fontSize: 12, cursor: "pointer" }}>
            ✕ Clear
          </button>
        )}

        <span style={{ marginLeft: "auto", fontSize: 12, color: "#94A3B8" }}>
          {anyFilter ? `Showing ${filtered.length} of ${USE_CASES.length} use cases` : `All ${USE_CASES.length} use cases`}
        </span>
      </div>

      {/* SVG Chart */}
      <div style={{ background: "white", borderRadius: 12, border: "1px solid #E2E8F0",
        boxShadow: "0 1px 4px rgba(0,0,0,0.06)", padding: "12px 12px 4px", overflowX: "auto", position: "relative" }}>
        <svg ref={svgRef} width={SVG_W} height={SVG_H} style={{ display: "block" }}>

          {/* Grid bands */}
          {LAYERS.map((layer, li) => {
            const isL6 = layer === "L6";
            return (
              <rect key={layer}
                x={PAD_L} y={PAD_T + li * ROW_H}
                width={PROBLEM_TYPES.length * COL_W} height={ROW_H}
                fill={isL6 ? "#F1F5F9" : li % 2 === 0 ? "#F8FAFC" : "#FFFFFF"}
              />
            );
          })}

          {/* L6 frontier stripe pattern */}
          <defs>
            <pattern id="frontier" patternUnits="userSpaceOnUse" width={10} height={10} patternTransform="rotate(45)">
              <line x1={0} y1={0} x2={0} y2={10} stroke="#E2E8F0" strokeWidth={3} />
            </pattern>
          </defs>
          <rect x={PAD_L} y={PAD_T}
            width={PROBLEM_TYPES.length * COL_W} height={ROW_H}
            fill="url(#frontier)" opacity={0.5}
          />

          {/* Column dividers */}
          {PROBLEM_TYPES.map((_, pi) => pi > 0 && (
            <line key={pi}
              x1={PAD_L + pi * COL_W} y1={PAD_T}
              x2={PAD_L + pi * COL_W} y2={PAD_T + LAYERS.length * ROW_H}
              stroke="#E2E8F0" strokeWidth={1}
            />
          ))}

          {/* Outer border */}
          <rect x={PAD_L} y={PAD_T}
            width={PROBLEM_TYPES.length * COL_W} height={LAYERS.length * ROW_H}
            fill="none" stroke="#CBD5E1" strokeWidth={1.5} rx={2}
          />

          {/* Column headers — Problem Types */}
          {PROBLEM_TYPES.map((pt, pi) => {
            const cx = PAD_L + pi * COL_W + COL_W / 2;
            const isActive = filterPT === pt;
            return (
              <g key={pt} onClick={() => setFilterPT(filterPT === pt ? null : pt)} style={{ cursor: "pointer" }}>
                <rect x={PAD_L + pi * COL_W + 2} y={6} width={COL_W - 4} height={66} rx={6}
                  fill={isActive ? PT_COLORS[pt].bg : PT_COLORS[pt].light}
                  stroke={PT_COLORS[pt].border} strokeWidth={isActive ? 2 : 1}
                />
                <text x={cx} y={32} textAnchor="middle" fontSize={13} fontWeight={700}
                  fill={isActive ? "white" : PT_COLORS[pt].bg}>{pt}</text>
                <text x={cx} y={50} textAnchor="middle" fontSize={10}
                  fill={isActive ? "rgba(255,255,255,0.8)" : "#94A3B8"}>{PT_SUBTITLES[pt]}</text>
                <text x={cx} y={66} textAnchor="middle" fontSize={10} fontWeight={600}
                  fill={isActive ? "rgba(255,255,255,0.9)" : PT_COLORS[pt].bg}>
                  {USE_CASES.filter(u => u.problem_type === pt).length} use cases
                </text>
              </g>
            );
          })}

          {/* Row headers — Layers */}
          {LAYERS.map((layer, li) => {
            const cy = PAD_T + li * ROW_H + ROW_H / 2;
            const isActive = filterLyr === layer;
            const isL6 = layer === "L6";
            const lColors = { L1:"#60A5FA", L2:"#34D399", L3:"#FBBF24", L4:"#F97316", L5:"#A78BFA", L6:"#94A3B8" };
            const lColor = lColors[layer];
            return (
              <g key={layer}
                onClick={() => !isL6 && setFilterLyr(filterLyr === layer ? null : layer)}
                style={{ cursor: isL6 ? "default" : "pointer" }}>
                <rect x={4} y={PAD_T + li * ROW_H + 4} width={PAD_L - 12} height={ROW_H - 8} rx={6}
                  fill={isActive ? lColor : isL6 ? "#F1F5F9" : "white"}
                  stroke={isActive ? lColor : "#E2E8F0"} strokeWidth={isActive ? 2 : 1}
                />
                <text x={PAD_L - 8} y={cy - 12} textAnchor="end" fontSize={13} fontWeight={700}
                  fill={isActive ? "white" : lColor}>{layer}</text>
                <text x={PAD_L - 8} y={cy + 4} textAnchor="end" fontSize={11} fontWeight={600}
                  fill={isActive ? "rgba(255,255,255,0.9)" : isL6 ? "#94A3B8" : "#1E293B"}>
                  {LAYER_LABELS[layer]}
                </text>
                <text x={PAD_L - 8} y={cy + 18} textAnchor="end" fontSize={9}
                  fill={isActive ? "rgba(255,255,255,0.7)" : "#94A3B8"}>
                  {isL6 ? "Frontier — emerging" : LAYER_DESC[layer]}
                </text>
              </g>
            );
          })}

          {/* Cell count badges */}
          {PROBLEM_TYPES.map((pt, pi) =>
            LAYERS.map((layer, li) => {
              const ucs = matrix[pt][layer];
              if (!ucs.length) return null;
              const cx = cellX(pi), cy = cellY(li);
              const visCount = ucs.filter(ucVisible).length;
              if (anyFilter && visCount === 0) return null;
              return (
                <text key={`${pt}-${layer}-badge`}
                  x={cx + COL_W / 2 - 14} y={cy - ROW_H / 2 + 14}
                  textAnchor="middle" fontSize={9} fontWeight={700} fill="#CBD5E1">
                  {anyFilter && visCount !== ucs.length ? `${visCount}/${ucs.length}` : ucs.length}
                </text>
              );
            })
          )}

          {/* Dots */}
          {PROBLEM_TYPES.map((pt, pi) =>
            LAYERS.map((layer, li) => {
              const ucs = matrix[pt][layer];
              if (!ucs.length) return null;
              const cx = cellX(pi), cy = cellY(li);
              const positions = getDotPositions(ucs.length);
              return ucs.map((uc, ui) => {
                const { dx, dy } = positions[ui];
                const isVisible = ucVisible(uc);
                const isHovered = hovered === uc.id;
                const r = CMPLX[uc.complexity].r;
                const color = SOURCE_COLORS[uc.source] || SOURCE_COLORS.default;
                return (
                  <g key={uc.id}
                    style={{ cursor: "pointer", transition: "opacity 0.2s" }}
                    opacity={isVisible ? 1 : 0.1}
                    onMouseEnter={(e) => {
                      setHovered(uc.id);
                      const svgRect = svgRef.current.getBoundingClientRect();
                      setTooltip({ uc, x: e.clientX - svgRect.left, y: e.clientY - svgRect.top });
                    }}
                    onMouseLeave={() => { setHovered(null); setTooltip(null); }}
                  >
                    {isHovered && (
                      <circle cx={cx + dx} cy={cy + dy} r={r + 5}
                        fill="none" stroke={color} strokeWidth={2} opacity={0.4} />
                    )}
                    <circle cx={cx + dx} cy={cy + dy} r={r}
                      fill={color}
                      stroke={isHovered ? "white" : "rgba(255,255,255,0.6)"}
                      strokeWidth={isHovered ? 2 : 1.5}
                    />
                    {r >= 11 && (
                      <text x={cx + dx} y={cy + dy + 4} textAnchor="middle"
                        fontSize={7} fontWeight={700} fill="rgba(255,255,255,0.9)">
                        {uc.problem_type.slice(0,3).toUpperCase()}
                      </text>
                    )}
                  </g>
                );
              });
            })
          )}
        </svg>

        {/* Tooltip */}
        {tooltip && (
          <div style={{
            position: "absolute",
            left: Math.min(tooltip.x + 16, SVG_W - 260),
            top: Math.max(tooltip.y - 20, 8),
            background: "#0F1B2D", color: "white",
            borderRadius: 10, padding: "12px 16px", width: 256,
            boxShadow: "0 8px 24px rgba(0,0,0,0.3)",
            pointerEvents: "none", zIndex: 100, fontSize: 12,
          }}>
            <div style={{ fontSize: 10, color: "#94A3B8", marginBottom: 2 }}>{tooltip.uc.id}</div>
            <div style={{ fontWeight: 700, fontSize: 13, marginBottom: 8, lineHeight: 1.3 }}>{tooltip.uc.name}</div>

            <div style={{ display: "grid", gridTemplateColumns: "1fr 1fr", gap: "6px 12px" }}>
              <div>
                <div style={{ fontSize: 9, color: "#64748B", textTransform: "uppercase", letterSpacing: 1 }}>Type</div>
                <div style={{ fontWeight: 600, color: PT_COLORS[tooltip.uc.problem_type].bg }}>{tooltip.uc.problem_type}</div>
              </div>
              <div>
                <div style={{ fontSize: 9, color: "#64748B", textTransform: "uppercase", letterSpacing: 1 }}>Semantic Abstraction</div>
                <div style={{ fontWeight: 600 }}>{tooltip.uc.primary_layer} · {LAYER_LABELS[tooltip.uc.primary_layer]}</div>
              </div>
              <div>
                <div style={{ fontSize: 9, color: "#64748B", textTransform: "uppercase", letterSpacing: 1 }}>Layer Range</div>
                <div style={{ fontWeight: 600 }}>{tooltip.uc.layer_range}</div>
              </div>
              <div>
                <div style={{ fontSize: 9, color: "#64748B", textTransform: "uppercase", letterSpacing: 1 }}>Complexity</div>
                <div style={{ fontWeight: 600 }}>{tooltip.uc.complexity}</div>
              </div>
              <div style={{ gridColumn: "1 / -1" }}>
                <div style={{ fontSize: 9, color: "#64748B", textTransform: "uppercase", letterSpacing: 1, marginBottom: 4 }}>Foundations</div>
                <div style={{ display: "flex", gap: 4, flexWrap: "wrap" }}>
                  {tooltip.uc.foundations.map(f => (
                    <span key={f} style={{ background: FDN_META[f].bg, color: "white",
                      padding: "2px 6px", borderRadius: 4, fontSize: 10, fontWeight: 700 }}>{f}</span>
                  ))}
                </div>
              </div>
              <div>
                <div style={{ fontSize: 9, color: "#64748B", textTransform: "uppercase", letterSpacing: 1 }}>Offering Entry</div>
                <div style={{ fontWeight: 600, color: OFFERING_COLORS[tooltip.uc.offering] }}>{tooltip.uc.offering}</div>
              </div>
            </div>

            <div style={{ marginTop: 8, paddingTop: 8, borderTop: "1px solid #1E3A5F",
              display: "flex", alignItems: "center", justifyContent: "space-between" }}>
              <span style={{ fontSize: 11, color: "#94A3B8" }}>{tooltip.uc.domain}</span>
              {tooltip.uc.source && (
                <span style={{ fontSize: 9, fontWeight: 700, background: SOURCE_COLORS[tooltip.uc.source] || SOURCE_COLORS.default,
                  color: "white", padding: "2px 6px", borderRadius: 4, letterSpacing: 0.5 }}>
                  {tooltip.uc.source}
                </span>
              )}
            </div>
          </div>
        )}
      </div>

      {/* Legend */}
      <div style={{ display: "flex", gap: 32, marginTop: 16, flexWrap: "wrap" }}>

        {/* Source / Dot colour */}
        <div>
          <div style={{ fontSize: 10, fontWeight: 700, color: "#64748B", textTransform: "uppercase", letterSpacing: 1, marginBottom: 8 }}>Dot Colour — Source</div>
          <div style={{ display: "flex", gap: 12 }}>
            {[["Library", SOURCE_COLORS.default], ["Credential", SOURCE_COLORS.Credential], ["Advanced Imaging", SOURCE_COLORS["Advanced Imaging"]]].map(([label, color]) => (
              <div key={label} style={{ display: "flex", alignItems: "center", gap: 6 }}>
                <svg width={18} height={18}><circle cx={9} cy={9} r={7} fill={color} /></svg>
                <span style={{ fontSize: 12, color: "#475569" }}>{label}</span>
              </div>
            ))}
          </div>
        </div>

        <div style={{ width: 1, background: "#E2E8F0" }} />

        {/* Foundation */}
        <div>
          <div style={{ fontSize: 10, fontWeight: 700, color: "#64748B", textTransform: "uppercase", letterSpacing: 1, marginBottom: 8 }}>Foundation (tooltip)</div>
          <div style={{ display: "flex", gap: 12, flexWrap: "wrap" }}>
            {Object.entries(FDN_META).map(([k, v]) => (
              <div key={k} style={{ display: "flex", alignItems: "center", gap: 6 }}>
                <div style={{ width: 14, height: 14, borderRadius: 3, background: v.bg }} />
                <span style={{ fontSize: 12, color: "#475569" }}><strong>{k}</strong> — {v.desc}</span>
              </div>
            ))}
          </div>
        </div>

        <div style={{ width: 1, background: "#E2E8F0" }} />

        {/* Complexity */}
        <div>
          <div style={{ fontSize: 10, fontWeight: 700, color: "#64748B", textTransform: "uppercase", letterSpacing: 1, marginBottom: 8 }}>Complexity (dot size)</div>
          <div style={{ display: "flex", gap: 14, alignItems: "center" }}>
            {Object.entries(CMPLX).map(([k, v]) => (
              <div key={k} style={{ display: "flex", alignItems: "center", gap: 6 }}>
                <svg width={v.r * 2 + 2} height={v.r * 2 + 2}>
                  <circle cx={v.r + 1} cy={v.r + 1} r={v.r} fill="#94A3B8" />
                </svg>
                <span style={{ fontSize: 12, color: "#475569" }}>{k}</span>
              </div>
            ))}
          </div>
        </div>

        <div style={{ width: 1, background: "#E2E8F0" }} />

        {/* Cognitive layers */}
        <div>
          <div style={{ fontSize: 10, fontWeight: 700, color: "#64748B", textTransform: "uppercase", letterSpacing: 1, marginBottom: 8 }}>Semantic Abstractions</div>
          <div style={{ display: "flex", gap: 8, alignItems: "center" }}>
            <span style={{ fontSize: 11, color: "#94A3B8", fontStyle: "italic" }}>L0 Signal (substrate)</span>
            <span style={{ color: "#CBD5E1" }}>→</span>
            {["L1","L2","L3","L4","L5"].map(l => (
              <span key={l} style={{ fontSize: 11, color: "#475569" }}>{l} {LAYER_LABELS[l]}</span>
            ))}
            <span style={{ color: "#CBD5E1" }}>→</span>
            <span style={{ fontSize: 11, color: "#94A3B8", fontStyle: "italic" }}>L6 Causality (frontier)</span>
          </div>
        </div>
      </div>

      {/* Summary stats */}
      <div style={{ display: "flex", gap: 12, marginTop: 20, flexWrap: "wrap" }}>
        {PROBLEM_TYPES.map(pt => {
          const ucs = USE_CASES.filter(u => u.problem_type === pt);
          const fdnCounts = {};
          ucs.forEach(u => u.foundations.forEach(f => { fdnCounts[f] = (fdnCounts[f] || 0) + 1; }));
          return (
            <div key={pt} style={{ background: "white", border: `2px solid ${PT_COLORS[pt].border}`,
              borderRadius: 10, padding: "12px 16px", flex: "1 1 140px" }}>
              <div style={{ fontSize: 13, fontWeight: 700, color: PT_COLORS[pt].bg }}>{pt}</div>
              <div style={{ fontSize: 11, color: "#94A3B8", marginBottom: 8 }}>{PT_SUBTITLES[pt]}</div>
              <div style={{ fontSize: 22, fontWeight: 800, color: "#0F1B2D" }}>{ucs.length}</div>
              <div style={{ fontSize: 10, color: "#64748B" }}>use cases</div>
              <div style={{ display: "flex", gap: 4, marginTop: 8, flexWrap: "wrap" }}>
                {Object.entries(fdnCounts).map(([f, n]) => (
                  <span key={f} style={{ background: FDN_META[f]?.bg + "20", color: FDN_META[f]?.bg,
                    padding: "2px 5px", borderRadius: 4, fontSize: 10, fontWeight: 600 }}>
                    {f}:{n}
                  </span>
                ))}
              </div>
            </div>
          );
        })}
      </div>
    </div>
  );
}
