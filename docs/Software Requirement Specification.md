<div style="text-align: justify;">

# Software Requirements Specification

## For JeevanConnect

Version 0.1  
Prepared by Gowthamaan  
Aerobiosys Innovations Private Limited

26-11-2024

# Table of Contents

- [Revision History](#revision-history)
- 1 [Introduction](#1-introduction)
  - 1.1 [Document Purpose](#11-document-purpose)
  - 1.2 [Product Scope](#12-product-scope)
  - 1.3 [Definitions, Acronyms and Abbreviations](#13-definitions-acronyms-and-abbreviations)
  - 1.4 [References](#14-references)
  - 1.5 [Document Overview](#15-document-overview)
- 2 [Product Overview](#2-product-overview)
  - 2.1 [Product Perspective](#21-product-perspective)
  - 2.2 [Product Functions](#22-product-functions)
  - 2.3 [Product Constraints](#23-product-constraints)
  - 2.4 [User Characteristics](#24-user-characteristics)
  - 2.5 [Assumptions and Dependencies](#25-assumptions-and-dependencies)
  - 2.6 [Apportioning of Requirements](#26-apportioning-of-requirements)
- 3 [Requirements](#3-requirements)
  - 3.1 [External Interfaces](#31-external-interfaces)
    - 3.1.1 [User Interfaces](#311-user-interfaces)
    - 3.1.2 [Hardware Interfaces](#312-hardware-interfaces)
    - 3.1.3 [Software Interfaces](#313-software-interfaces)
  - 3.2 [Functional](#32-functional)
  - 3.3 [Quality of Service](#33-quality-of-service)
    - 3.3.1 [Performance](#331-performance)
    - 3.3.2 [Security](#332-security)
    - 3.3.3 [Reliability](#333-reliability)
    - 3.3.4 [Availability](#334-availability)
  - 3.4 [Compliance](#34-compliance)
  - 3.5 [Design and Implementation](#35-design-and-implementation)
    - 3.5.1 [Installation](#351-installation)
    - 3.5.2 [Distribution](#352-distribution)
    - 3.5.3 [Maintainability](#353-maintainability)
    - 3.5.4 [Reusability](#354-reusability)
    - 3.5.5 [Portability](#355-portability)
    - 3.5.6 [Cost](#356-cost)
    - 3.5.7 [Deadline](#357-deadline)
    - 3.5.8 [Proof of Concept](#358-proof-of-concept)
- 4 [Verification](#4-verification)
- 5 [Appendixes](#5-appendixes)

## Revision History

| Name              | Date       | Reason For Changes | Version |
| ----------------- | ---------- | ------------------ | ------- |
| JeevanConnect-SRS | 26-11-2024 | Initial version    | 0.1     |
|                   |            |                    |         |

## 1. Introduction

### 1.1 Document Purpose

This Software Requirements Specification (SRS) document provides a comprehensive overview of the requirements for the development of JeevanConnect, a cloud monitoring system for Jeevan series medical ventilators. The document is intended for stakeholders, including project managers, developers, testers, and end-users, to understand the functional and non-functional requirements of the system. The SRS serves as a reference for the design, development, testing, and deployment of the software system, ensuring that all stakeholders have a clear understanding of the system's objectives and constraints.

### 1.2 Product Scope

This SRS document covers the requirements for JeevanConnect, a cloud monitoring system for Jeevan series medical ventilators. The system is designed to provide real-time monitoring, data analysis, and remote management of ventilators, ensuring optimal patient care and operational efficiency. The product will integrate with existing Jeevan series medical ventilators (provided the firmware supports IoT capabilities) and interface with larger healthcare systems such as Hospital Management Systems (HMS) and Electronic Health Records (EHR).

The cloud monitoring system will:

- Collect and transmit real-time data from ventilators to a cloud platform.
- Provide a dashboard for healthcare providers to monitor ventilator status and patient data.
- Generate alerts and notifications for critical events.
- Support data analytics for trend analysis and predictive maintenance.

The system aims to replace traditional manual monitoring methods with a cloud-based solution that offers enhanced features such as real-time alerts, service handling, and data analytics. The product is aligned with corporate goals to modernize healthcare infrastructure through IoT and cloud technologies, improving patient outcomes and operational efficiency.

### 1.3 Definitions, Acronyms, and Abbreviations

#### 1.3.1 Definitions

- **Cloud Monitoring System**: A software system that collects, processes, and displays real-time data from medical ventilators with IoT support, providing remote monitoring and management capabilities.
- **IoT (Internet of Things)**: The network of physical objects embedded with sensors, software, and other technologies to connect and exchange data with other devices and systems over the internet.
- **Ventilator**: A medical device used to provide mechanical ventilation by moving breathable air into and out of the lungs, to deliver breaths to a patient who is physically unable to breathe or breathing insufficiently.
- **Real-Time Monitoring**: The continuous collection and display of data from devices or systems, allowing for immediate observation and response to changes.

#### 1.3.2 Acronyms and Abbreviations

- **SRS**: Software Requirements Specification
- **IoT**: Internet of Things
- **HMS**: Hospital Management System
- **EHR**: Electronic Health Records
- **MQTT**: Message Queuing Telemetry Transport
- **CoAP**: Constrained Application Protocol
- **TLS**: Transport Layer Security
- **MFA**: Multi-Factor Authentication
- **RBAC**: Role-Based Access Control
- **PDF**: Portable Document Format
- **CSV**: Comma-Separated Values
- **JSON**: JavaScript Object Notation
- **HTTPS**: Hypertext Transfer Protocol Secure
- **API**: Application Programming Interface
- **UI**: User Interface
- **UX**: User Experience
- **HIPAA**: Health Insurance Portability and Accountability Act
- **GDPR**: General Data Protection Regulation

### 1.4 References

- IEEE Standard for Software Requirements Specifications (IEEE 830-1998)
- ISO/IEC/IEEE 29148:2018 - Systems and software engineering — Life cycle processes — Requirements engineering

### 1.5 Document Overview

The rest of this document is organized into several sections that provide detailed information about JeevanConnect. Each section is designed to address specific aspects of the system, ensuring a comprehensive and structured approach to defining the software requirements. The following is an overview of the document's organization:

#### 2. Product Overview

This section provides a general description of JeevanConnect, including its context, origin, and relationship with larger systems. It also outlines the product's constraints, user characteristics, assumptions, dependencies, and apportioning of requirements.

- **2.1 Product Perspective**: Describes the context and origin of the product, its relationship with larger systems, and the major components and their interconnections.
- **2.2 Product Functions**: Provides a summary of the key functions the product will perform.
- **2.3 Product Constraints**: Lists constraints that will limit the developer's options, including interfaces to users, other applications, or hardware, quality of service constraints, standards compliance, and design or implementation constraints.
- **2.4 User Characteristics**: Identifies the various user classes that will use the product, describing their characteristics and importance to the system.
- **2.5 Assumptions and Dependencies**: Lists assumed factors and dependencies that could affect the project, including third-party components, development and operating environment, user expertise, regulatory compliance, and network availability.
- **2.6 Apportioning of Requirements**: Apportions the software requirements to software elements and identifies requirements that may be delayed until future versions of the system.

#### 3. Specific Requirements

This section specifies the software product's requirements in detail. It includes functional and non-functional requirements, external interfaces, system features, and other non-functional requirements.

- **3.1 External Interfaces**: Describes the logical and physical characteristics of each interface between the software product and the hardware components, software components, and user interfaces.
- **3.2 Functional**: Specifies the functional effects that the software-to-be will have on its environment, including user management, workspace management, ventilator management, patient management, alerts and notifications, and data analytics.
- **3.3 Quality of Service**: States additional, quality-related property requirements, including performance, security, reliability, and availability.
- **3.4 Compliance**: Specifies requirements derived from existing standards or regulations, including report format, data naming, accounting procedures, and audit tracing.
- **3.5 Design and Implementation**: Outlines constraints and attributes related to the installation, distribution, maintainability, reusability, and portability of the software.

#### 4. Verification

This section provides the verification approaches and methods planned to qualify the software. It includes verification activities for functional requirements, quality of service requirements, and compliance requirements.

- **4.1 Verification Approaches and Methods**: Describes the verification activities planned for each requirement, including unit testing, integration testing, system testing, performance testing, security testing, reliability testing, availability testing, compliance testing, and user acceptance testing (UAT).

## 2. Product Overview

### 2.1 Product Perspective

JeevanConnect is designed to provide real-time monitoring, data analysis, and remote management of ventilators, ensuring optimal patient care and operational efficiency. This product is a new, self-contained system that integrates with existing Jeevan series medical ventilators equipped with IoT capabilities. The system aims to replace traditional manual monitoring methods with a cloud-based solution that offers enhanced features such as real-time alerts, data management, and data analytics.

#### 2.1.1 Context and Origin

The product is a follow-on member of the Jeevan series ventilators to modernize healthcare infrastructure through IoT and cloud technologies. It is designed to address the limitations of existing monitoring systems, which often rely on manual data collection and analysis, leading to delays and potential errors. The cloud monitoring system leverages advanced IoT capabilities to provide continuous, real-time monitoring and remote management, improving patient outcomes and operational efficiency.

#### 2.1.2 Relationship with Larger Systems

JeevanConnect should have capability to interact with a larger healthcare ecosystem like a hospital management systems (HMS) or electronic health records (EHR). The system interfaces with these larger systems to provide a comprehensive view of patient care and operational status. Key interfaces include:

- **Hospital Management System (HMS)**: The system integrates with the HMS to retrieve patient data and synchronize with hospital workflows.
- **Electronic Health Records (EHR)**: The system interfaces with EHR systems to update patient records with real-time ventilator data.
- **Other Medical Devices**: The system communicates with other medical devices to provide a holistic view of patient care.

#### 2.1.3 Subsystem Interconnections

JeevanConnect consists of several major components, including the mobile application, web interface, backend server, and database. These components interact to provide the full functionality of the system. A simple diagram illustrating the major components and their interconnections is shown below:

```mermaid
graph TD
    A[Mobile Application] --> B[Backend Server]
    B --> C[Database]
    B --> A
    B --> D[Ventilator Devices]
    B --> E[HMS/EHR Systems]
    D --> B
    E --> B
    F[Web Interface] --> B
    F --> A
    B --> F
```

<svg aria-roledescription="flowchart-v2" role="graphics-document document" viewBox="4 4 468.6374816894531 377.5" style="max-width: 468.6374816894531px;" class="flowchart" xmlns="http://www.w3.org/2000/svg" width="100%" id="export-svg"><style xmlns="http://www.w3.org/1999/xhtml">@import url("https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.0/css/all.min.css"); p {margin: 0;}</style><style>#export-svg{font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:14px;fill:#333;}#export-svg .error-icon{fill:#ffffff;}#export-svg .error-text{fill:#000000;stroke:#000000;}#export-svg .edge-thickness-normal{stroke-width:1px;}#export-svg .edge-thickness-thick{stroke-width:3.5px;}#export-svg .edge-pattern-solid{stroke-dasharray:0;}#export-svg .edge-thickness-invisible{stroke-width:0;fill:none;}#export-svg .edge-pattern-dashed{stroke-dasharray:3;}#export-svg .edge-pattern-dotted{stroke-dasharray:2;}#export-svg .marker{fill:#000000;stroke:#000000;}#export-svg .marker.cross{stroke:#000000;}#export-svg svg{font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:14px;}#export-svg p{margin:0;}#export-svg .label{font-family:"trebuchet ms",verdana,arial,sans-serif;color:#333;}#export-svg .cluster-label text{fill:#000000;}#export-svg .cluster-label span{color:#000000;}#export-svg .cluster-label span p{background-color:transparent;}#export-svg .label text,#export-svg span{fill:#333;color:#333;}#export-svg .node rect,#export-svg .node circle,#export-svg .node ellipse,#export-svg .node polygon,#export-svg .node path{fill:#ffffff;stroke:#000000;stroke-width:1px;}#export-svg .rough-node .label text,#export-svg .node .label text,#export-svg .image-shape .label,#export-svg .icon-shape .label{text-anchor:middle;}#export-svg .node .katex path{fill:#000;stroke:#000;stroke-width:1px;}#export-svg .rough-node .label,#export-svg .node .label,#export-svg .image-shape .label,#export-svg .icon-shape .label{text-align:center;}#export-svg .node.clickable{cursor:pointer;}#export-svg .root .anchor path{fill:#000000!important;stroke-width:0;stroke:#000000;}#export-svg .arrowheadPath{fill:#000000;}#export-svg .edgePath .path{stroke:#000000;stroke-width:2.0px;}#export-svg .flowchart-link{stroke:#000000;fill:none;}#export-svg .edgeLabel{background-color:hsl(-120, 0%, 80%);text-align:center;}#export-svg .edgeLabel p{background-color:hsl(-120, 0%, 80%);}#export-svg .edgeLabel rect{opacity:0.5;background-color:hsl(-120, 0%, 80%);fill:hsl(-120, 0%, 80%);}#export-svg .labelBkg{background-color:rgba(204, 204, 204, 0.5);}#export-svg .cluster rect{fill:#ffffff;stroke:hsl(0, 0%, 90%);stroke-width:1px;}#export-svg .cluster text{fill:#000000;}#export-svg .cluster span{color:#000000;}#export-svg div.mermaidTooltip{position:absolute;text-align:center;max-width:200px;padding:2px;font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:12px;background:#ffffff;border:1px solid hsl(0, 0%, 90%);border-radius:2px;pointer-events:none;z-index:100;}#export-svg .flowchartTitleText{text-anchor:middle;font-size:18px;fill:#333;}#export-svg rect.text{fill:none;stroke-width:0;}#export-svg .icon-shape,#export-svg .image-shape{background-color:hsl(-120, 0%, 80%);text-align:center;}#export-svg .icon-shape p,#export-svg .image-shape p{background-color:hsl(-120, 0%, 80%);padding:2px;}#export-svg .icon-shape rect,#export-svg .image-shape rect{opacity:0.5;background-color:hsl(-120, 0%, 80%);fill:hsl(-120, 0%, 80%);}#export-svg .node .neo-node{stroke:#000000;}#export-svg [data-look="neo"].node rect,#export-svg [data-look="neo"].cluster rect,#export-svg [data-look="neo"].node polygon{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node rect,#export-svg [data-look="neo"].node polygon,#export-svg [data-look="neo"].node path{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node .neo-line path{stroke:hsl(0, 0%, 70%);filter:none;}#export-svg [data-look="neo"].node circle{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node circle .state-start{fill:#000000;}#export-svg [data-look="neo"].statediagram-cluster rect{fill:#ffffff;stroke:url(#export-svg-gradient);stroke-width:1px;}#export-svg [data-look="neo"].icon-shape .icon{fill:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].icon-shape .icon-neo path{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg :root{--mermaid-font-family:"trebuchet ms",verdana,arial,sans-serif;}</style><g><marker orient="auto" markerHeight="8" markerWidth="8" markerUnits="userSpaceOnUse" refY="5" refX="5" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-pointEnd"><path style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 0 0 L 10 5 L 0 10 z"/></marker><marker orient="auto" markerHeight="8" markerWidth="8" markerUnits="userSpaceOnUse" refY="5" refX="4.5" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-pointStart"><path style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 0 5 L 10 10 L 10 0 z"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5" refX="11" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-circleEnd"><circle style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" r="5" cy="5" cx="5"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5" refX="-1" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-circleStart"><circle style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" r="5" cy="5" cx="5"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5.2" refX="12" viewBox="0 0 11 11" class="marker cross flowchart-v2" id="export-svg_flowchart-v2-crossEnd"><path style="stroke-width: 2; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 1,1 l 9,9 M 10,1 l -9,9"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5.2" refX="-1" viewBox="0 0 11 11" class="marker cross flowchart-v2" id="export-svg_flowchart-v2-crossStart"><path style="stroke-width: 2; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 1,1 l 9,9 M 10,1 l -9,9"/></marker></g><linearGradient y2="0%" x2="100%" y1="0%" x1="0%" gradientUnits="objectBoundingBox" id="export-svg-gradient"><stop stop-opacity="1" stop-color="#0042eb" offset="0%"/><stop stop-opacity="1" stop-color="#eb0042" offset="100%"/></linearGradient><g class="subgraphs"/><g class="nodes"><g transform="translate(116.92500305175781, 141)" data-look="classic" data-et="node" data-node="true" data-id="A" id="flowchart-A-2988" class="node default"><rect stroke="url(#gradient)" height="51" width="172.8499984741211" y="-25.5" x="-86.42499923706055" data-id="A" style="" class="basic label-container"/><g transform="translate(-56.42499923706055, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="112.8499984741211"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Mobile Application</p></span></div></foreignObject></g></g><g transform="translate(284.30327969505674, 262)" data-look="classic" data-et="node" data-node="true" data-id="B" id="flowchart-B-2989" class="node default"><rect stroke="url(#gradient)" height="51" width="159.6125030517578" y="-25.5" x="-79.8062515258789" data-id="B" style="" class="basic label-container"/><g transform="translate(-49.806251525878906, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="99.61250305175781"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Backend Server</p></span></div></foreignObject></g></g><g transform="translate(128.62619636172337, 348)" data-look="classic" data-et="node" data-node="true" data-id="C" id="flowchart-C-2991" class="node default"><rect stroke="url(#gradient)" height="51" width="119.9375" y="-25.5" x="-59.96875" data-id="C" style="" class="basic label-container"/><g transform="translate(-29.96875, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="59.9375"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Database</p></span></div></foreignObject></g></g><g transform="translate(324.3812561035156, 141)" data-look="classic" data-et="node" data-node="true" data-id="D" id="flowchart-D-2995" class="node default"><rect stroke="url(#gradient)" height="51" width="172.0625" y="-25.5" x="-86.03125" data-id="D" style="" class="basic label-container"/><g transform="translate(-56.03125, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="112.0625"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Ventilator Devices</p></span></div></foreignObject></g></g><g transform="translate(314.6574463617234, 348)" data-look="classic" data-et="node" data-node="true" data-id="E" id="flowchart-E-2997" class="node default"><rect stroke="url(#gradient)" height="51" width="182.125" y="-25.5" x="-91.0625" data-id="E" style="" class="basic label-container"/><g transform="translate(-61.0625, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="122.125"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>HMS/EHR Systems</p></span></div></foreignObject></g></g><g transform="translate(391.18750762939453, 37.5)" data-look="classic" data-et="node" data-node="true" data-id="F" id="flowchart-F-3002" class="node default"><rect stroke="url(#gradient)" height="51" width="146.9000015258789" y="-25.5" x="-73.45000076293945" data-id="F" style="" class="basic label-container"/><g transform="translate(-43.45000076293945, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="86.9000015258789"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Web Interface</p></span></div></foreignObject></g></g></g><g class="edges edgePaths"><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6ODguMTE2NjY4NzAxMTcxODgsInkiOjE2Ni41fSx7IngiOjg4LjExNjY2ODcwMTE3MTg4LCJ5IjoyMDEuNX0seyJ4IjoyNTAuMTAwNjAwNDY5NjgwMDUsInkiOjIwMS41fSx7IngiOjI1MC4xMDA2MDA0Njk2ODAwNSwieSI6MjM2LjV9XQ==" data-id="L_A_B_0" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_B_0" d="M88.11666870117188,166.5L88.11666870117188,194.42893218813452Q88.11666870117188,201.5 95.18773651303735,201.5L243.02953265781457,201.5Q250.10060046968005,201.5 250.10060046968005,208.57106781186548L250.10060046968005,219L250.10060046968005,232.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MjQ0LjQwMDE1MzkzMjExNzI2LCJ5IjoyODcuNX0seyJ4IjoyNDQuNDAwMTUzOTMyMTE3MjYsInkiOjMwNX0seyJ4IjoxMjguNjI2MTk2MzYxNzIzMzcsInkiOjMwNX0seyJ4IjoxMjguNjI2MTk2MzYxNzIzMzcsInkiOjMyMi41fV0=" data-id="L_B_C_1" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_B_C_1" d="M244.40015393211726,287.5L244.40015393211726,297.9289321881345Q244.40015393211726,305 237.3290861202518,305L133.00119636172337,305Q128.62619636172337,305 128.62619636172337,309.375L128.62619636172337,313.75L128.62619636172337,318.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MjcyLjkwMjM4NjYxOTkzMTIsInkiOjIzNi41fSx7IngiOjI3Mi45MDIzODY2MTk5MzEyLCJ5IjoxODR9LHsieCI6MTQ1LjczMzMzNzQwMjM0Mzc1LCJ5IjoxODR9LHsieCI6MTQ1LjczMzMzNzQwMjM0Mzc1LCJ5IjoxNjYuNX1d" data-id="L_B_A_2" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_B_A_2" d="M272.9023866199312,236.5L272.9023866199312,191.07106781186548Q272.9023866199312,184 265.8313188080657,184L150.10833740234375,184Q145.73333740234375,184 145.73333740234375,179.625L145.73333740234375,175.25L145.73333740234375,170.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6Mjk1LjcwNDE3Mjc3MDE4MjI1LCJ5IjoyMzYuNX0seyJ4IjoyOTUuNzA0MTcyNzcwMTgyMywieSI6MTY2LjV9XQ==" data-id="L_B_D_3" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_B_D_3" d="M295.70417277018225,236.5L295.70417277018225,201.5L295.7041727701823,170.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MzI0LjIwNjQwNTQ1Nzk5NjIsInkiOjI4Ny41fSx7IngiOjMyNC4yMDY0MDU0NTc5OTYyLCJ5IjozMDV9LHsieCI6MzQ1LjAxMTYxMzAyODM5MDA2LCJ5IjozMDV9LHsieCI6MzQ1LjAxMTYxMzAyODM5MDA2LCJ5IjozMjIuNX1d" data-id="L_B_E_4" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_B_E_4" d="M324.2064054579962,287.5L324.2064054579962,297.9289321881345Q324.2064054579962,305 331.2774732698617,305L340.63661302839006,305Q345.01161302839006,305 345.01161302839006,309.375L345.01161302839006,313.75L345.01161302839006,318.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MzUzLjA1ODMzOTQzNjg0ODk0LCJ5IjoxNjYuNX0seyJ4IjozNTMuMDU4MzM5NDM2ODQ4OTQsInkiOjE4NH0seyJ4IjozMTguNTA1OTU4OTIwNDMzNCwieSI6MTg0fSx7IngiOjMxOC41MDU5NTg5MjA0MzM0LCJ5IjoyMzYuNX1d" data-id="L_D_B_5" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_D_B_5" d="M353.05833943684894,166.5L353.05833943684894,176.92893218813452Q353.05833943684894,184 345.98727162498346,184L325.57702673229886,184Q318.5059589204334,184 318.5059589204334,191.07106781186548L318.5059589204334,210.25L318.5059589204334,232.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6Mjg0LjMwMzI3OTY5NTA1NjcsInkiOjMyMi41fSx7IngiOjI4NC4zMDMyNzk2OTUwNTY3NCwieSI6Mjg3LjV9XQ==" data-id="L_E_B_6" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_E_B_6" d="M284.3032796950567,322.5L284.30327969505674,305L284.30327969505674,291.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NDI3LjkxMjUwNjEwMzUxNTYsInkiOjYzfSx7IngiOjQyNy45MTI1MDYxMDM1MTU2LCJ5IjoxNDF9LHsieCI6NDI3LjkxMjUwNjEwMzUxNTYsInkiOjIwMS41fSx7IngiOjM0MS4zMDc3NDUwNzA2ODQ1LCJ5IjoyMDEuNX0seyJ4IjozNDEuMzA3NzQ1MDcwNjg0NSwieSI6MjM2LjV9XQ==" data-id="L_F_B_7" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_F_B_7" d="M427.9125061035156,63L427.9125061035156,141L427.9125061035156,194.42893218813452Q427.9125061035156,201.5 420.84143829165015,201.5L348.37881288255,201.5Q341.3077450706845,201.5 341.3077450706845,208.57106781186548L341.3077450706845,219L341.3077450706845,232.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MzkxLjE4NzUwNzYyOTM5NDUzLCJ5Ijo2M30seyJ4IjozOTEuMTg3NTA3NjI5Mzk0NTMsInkiOjk4fSx7IngiOjExNi45MjUwMDMwNTE3NTc4MSwieSI6OTh9LHsieCI6MTE2LjkyNTAwMzA1MTc1NzgxLCJ5IjoxMTUuNX1d" data-id="L_F_A_8" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_F_A_8" d="M391.18750762939453,63L391.18750762939453,90.92893218813452Q391.18750762939453,98 384.11643981752906,98L121.30000305175781,98Q116.92500305175781,98 116.92500305175781,102.375L116.92500305175781,106.75L116.92500305175781,111.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MjI3LjI5ODgxNDMxOTQyODksInkiOjIzNi41fSx7IngiOjIyNy4yOTg4MTQzMTk0Mjg5LCJ5IjoyMTl9LHsieCI6MTIsInkiOjIxOX0seyJ4IjoxMiwieSI6MTQxfSx7IngiOjEyLCJ5Ijo4MC41fSx7IngiOjM1NC40NjI1MDkxNTUyNzM0NCwieSI6ODAuNX0seyJ4IjozNTQuNDYyNTA5MTU1MjczNDQsInkiOjYzfV0=" data-id="L_B_F_9" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_B_F_9" d="M227.2988143194289,236.5L227.2988143194289,226.07106781186548Q227.2988143194289,219 220.22774650756344,219L19.071067811865476,219Q12,219 12,211.92893218813452L12,141L12,87.57106781186548Q12,80.5 19.071067811865476,80.5L350.08750915527344,80.5Q354.46250915527344,80.5 354.46250915527344,76.125L354.46250915527344,71.75L354.46250915527344,67"/></g><g class="edgeLabels"><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_A_B_0" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_B_C_1" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_B_A_2" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_B_D_3" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_B_E_4" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_D_B_5" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_E_B_6" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_F_B_7" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_F_A_8" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_B_F_9" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g></g></svg>

#### 2.1.4 External Interfaces

JeevanConnect interacts with external interfaces to enhance its functionality and integrate with existing healthcare infrastructure. Key external interfaces include:

- **Ventilator Devices**: The system communicates with Jeevan ventilators via secure IoT protocols (e.g., MQTT, CoAP) to collect real-time data and send configuration updates.
- **Hospital Management System (HMS)**: The system interfaces with the HMS to retrieve patient data and synchronize with hospital workflows.
- **Electronic Health Records (EHR)**: The system interfaces with EHR systems to update patient records with real-time ventilator data.
- **Other Medical Devices**: The system communicates with other medical devices to provide a holistic view of patient care.

### 2.2 Product Functions

This section provides a high-level summary of the major functions JeevanConnect must perform. These functions are organized to make them understandable to any reader of the SRS. Detailed descriptions of these functions will be provided in Section 3.

#### 2.2.1 User Management

- **User Account Creation**: Allow users to create accounts and verify their identity via OTP.
- **Workspace Invitation and Approval**: Enable workspace admins to invite and approve users to join the workspace.
- **Role-Based Access Control**: Implement role-based access control to restrict access to certain features and data.

#### 2.2.2 Workspace Management

- **Workspace Creation**: Any user can request a new workspace which will be approved by the JeevanConnect Administrator after verification.
- **Department Management**: Enable workspace admins to create and manage departments within the workspace.
- **User Assignment to Departments**: Allow department admins to manage users and devices in their department.

#### 2.2.3 Ventilator Management

- **Ventilator Registration**: Enable workspace admins to register new ventilators in the workspace.
- **Ventilator Monitoring**: Provide real-time monitoring of ventilator status and performance.

#### 2.2.4 Patient Management

- **Patient Registration**: Enable workspace admins to register new patients in the workspace.
- **Patient Monitoring**: Provide real-time monitoring of patient health metrics.
- **Patient Treatment Plan**: Allow workspace admins to create and update the treatment plan for patients.

#### 2.2.5 Alerts and Notifications

- **Alert Generation**: Generate alerts for critical events detected by the system.
- **Notification Delivery**: Send notifications to authorized users via SMS, email, or push notifications.
- **Notification Preferences**: Allow users to set their notification preferences.

#### 2.2.6 Data Analytics

- **Data Collection**: Collect real-time data from ventilators and patients.
- **Data Analysis**: Analyze collected data to identify trends and patterns.
- **Reporting**: Generate reports based on analyzed data for healthcare providers and administrators.

### 2.2.7 Top-Level Data Flow Diagram

Below is a top-level data flow diagram that illustrates the major groups of related requirements and how they relate within the cloud monitoring system:

```mermaid
graph TD
    A[User] -->|Sign Up/Log In| B[Mobile Application]
    A -->|Sign Up/Log In| C[Web Interface]
    B -->|Submit Form| D[Backend Server]
    C -->|Submit Form| D
    D -->|Generate OTP| E[Email Service]
    E -->|Send OTP| A
    A -->|Verify OTP| D
    D -->|Create Account| F[Database]
    A -->|Manage Workspace| C
    C -->|Submit Form| D
    D -->|Store Details| F
    G[Ventilator] -->|Send Data| D
    D -->|Process Data| F
    D -->|Update Dashboard| B
    D -->|Update Dashboard| C
    A -->|View Dashboard| B
    A -->|View Dashboard| C
    D -->|Generate Alerts| H[Notification Service]
    H -->|Send Alerts| A
    A -->|Update Preferences| B
    A -->|Update Preferences| C
    B -->|Submit Form| D
    C -->|Submit Form| D
    D -->|Update Preferences| F
    A -->|Request Report| B
    A -->|Request Report| C
    B -->|Submit Request| D
    C -->|Submit Request| D
    D -->|Retrieve Data| F
    D -->|Analyze Data| I[Data Analytics]
    I -->|Generate Report| J[Report Service]
    J -->|Provide Report| A
```

<svg aria-roledescription="flowchart-v2" role="graphics-document document" viewBox="4 4 1764.771484375 1072.5" style="max-width: 1764.771484375px;" class="flowchart" xmlns="http://www.w3.org/2000/svg" width="100%" id="export-svg"><style xmlns="http://www.w3.org/1999/xhtml">@import url("https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.0/css/all.min.css"); p {margin: 0;}</style><style>#export-svg{font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:14px;fill:#333;}#export-svg .error-icon{fill:#ffffff;}#export-svg .error-text{fill:#000000;stroke:#000000;}#export-svg .edge-thickness-normal{stroke-width:1px;}#export-svg .edge-thickness-thick{stroke-width:3.5px;}#export-svg .edge-pattern-solid{stroke-dasharray:0;}#export-svg .edge-thickness-invisible{stroke-width:0;fill:none;}#export-svg .edge-pattern-dashed{stroke-dasharray:3;}#export-svg .edge-pattern-dotted{stroke-dasharray:2;}#export-svg .marker{fill:#000000;stroke:#000000;}#export-svg .marker.cross{stroke:#000000;}#export-svg svg{font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:14px;}#export-svg p{margin:0;}#export-svg .label{font-family:"trebuchet ms",verdana,arial,sans-serif;color:#333;}#export-svg .cluster-label text{fill:#000000;}#export-svg .cluster-label span{color:#000000;}#export-svg .cluster-label span p{background-color:transparent;}#export-svg .label text,#export-svg span{fill:#333;color:#333;}#export-svg .node rect,#export-svg .node circle,#export-svg .node ellipse,#export-svg .node polygon,#export-svg .node path{fill:#ffffff;stroke:#000000;stroke-width:1px;}#export-svg .rough-node .label text,#export-svg .node .label text,#export-svg .image-shape .label,#export-svg .icon-shape .label{text-anchor:middle;}#export-svg .node .katex path{fill:#000;stroke:#000;stroke-width:1px;}#export-svg .rough-node .label,#export-svg .node .label,#export-svg .image-shape .label,#export-svg .icon-shape .label{text-align:center;}#export-svg .node.clickable{cursor:pointer;}#export-svg .root .anchor path{fill:#000000!important;stroke-width:0;stroke:#000000;}#export-svg .arrowheadPath{fill:#000000;}#export-svg .edgePath .path{stroke:#000000;stroke-width:2.0px;}#export-svg .flowchart-link{stroke:#000000;fill:none;}#export-svg .edgeLabel{background-color:hsl(-120, 0%, 80%);text-align:center;}#export-svg .edgeLabel p{background-color:hsl(-120, 0%, 80%);}#export-svg .edgeLabel rect{opacity:0.5;background-color:hsl(-120, 0%, 80%);fill:hsl(-120, 0%, 80%);}#export-svg .labelBkg{background-color:rgba(204, 204, 204, 0.5);}#export-svg .cluster rect{fill:#ffffff;stroke:hsl(0, 0%, 90%);stroke-width:1px;}#export-svg .cluster text{fill:#000000;}#export-svg .cluster span{color:#000000;}#export-svg div.mermaidTooltip{position:absolute;text-align:center;max-width:200px;padding:2px;font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:12px;background:#ffffff;border:1px solid hsl(0, 0%, 90%);border-radius:2px;pointer-events:none;z-index:100;}#export-svg .flowchartTitleText{text-anchor:middle;font-size:18px;fill:#333;}#export-svg rect.text{fill:none;stroke-width:0;}#export-svg .icon-shape,#export-svg .image-shape{background-color:hsl(-120, 0%, 80%);text-align:center;}#export-svg .icon-shape p,#export-svg .image-shape p{background-color:hsl(-120, 0%, 80%);padding:2px;}#export-svg .icon-shape rect,#export-svg .image-shape rect{opacity:0.5;background-color:hsl(-120, 0%, 80%);fill:hsl(-120, 0%, 80%);}#export-svg .node .neo-node{stroke:#000000;}#export-svg [data-look="neo"].node rect,#export-svg [data-look="neo"].cluster rect,#export-svg [data-look="neo"].node polygon{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node rect,#export-svg [data-look="neo"].node polygon,#export-svg [data-look="neo"].node path{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node .neo-line path{stroke:hsl(0, 0%, 70%);filter:none;}#export-svg [data-look="neo"].node circle{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node circle .state-start{fill:#000000;}#export-svg [data-look="neo"].statediagram-cluster rect{fill:#ffffff;stroke:url(#export-svg-gradient);stroke-width:1px;}#export-svg [data-look="neo"].icon-shape .icon{fill:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].icon-shape .icon-neo path{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg :root{--mermaid-font-family:"trebuchet ms",verdana,arial,sans-serif;}</style><g><marker orient="auto" markerHeight="8" markerWidth="8" markerUnits="userSpaceOnUse" refY="5" refX="5" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-pointEnd"><path style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 0 0 L 10 5 L 0 10 z"/></marker><marker orient="auto" markerHeight="8" markerWidth="8" markerUnits="userSpaceOnUse" refY="5" refX="4.5" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-pointStart"><path style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 0 5 L 10 10 L 10 0 z"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5" refX="11" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-circleEnd"><circle style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" r="5" cy="5" cx="5"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5" refX="-1" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-circleStart"><circle style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" r="5" cy="5" cx="5"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5.2" refX="12" viewBox="0 0 11 11" class="marker cross flowchart-v2" id="export-svg_flowchart-v2-crossEnd"><path style="stroke-width: 2; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 1,1 l 9,9 M 10,1 l -9,9"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5.2" refX="-1" viewBox="0 0 11 11" class="marker cross flowchart-v2" id="export-svg_flowchart-v2-crossStart"><path style="stroke-width: 2; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 1,1 l 9,9 M 10,1 l -9,9"/></marker></g><linearGradient y2="0%" x2="100%" y1="0%" x1="0%" gradientUnits="objectBoundingBox" id="export-svg-gradient"><stop stop-opacity="1" stop-color="#0042eb" offset="0%"/><stop stop-opacity="1" stop-color="#eb0042" offset="100%"/></linearGradient><g class="subgraphs"/><g class="nodes"><g transform="translate(1671.520928640214, 37.5)" data-look="classic" data-et="node" data-node="true" data-id="A" id="flowchart-A-3240" class="node default"><rect stroke="url(#gradient)" height="51" width="89.5625" y="-25.5" x="-44.78125" data-id="A" style="" class="basic label-container"/><g transform="translate(-14.78125, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="29.5625"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>User</p></span></div></foreignObject></g></g><g transform="translate(574.7831902398002, 389.5)" data-look="classic" data-et="node" data-node="true" data-id="B" id="flowchart-B-3241" class="node default"><rect stroke="url(#gradient)" height="51" width="172.8499984741211" y="-25.5" x="-86.42499923706055" data-id="B" style="" class="basic label-container"/><g transform="translate(-56.42499923706055, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="112.8499984741211"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Mobile Application</p></span></div></foreignObject></g></g><g transform="translate(1122.68403201633, 389.5)" data-look="classic" data-et="node" data-node="true" data-id="C" id="flowchart-C-3243" class="node default"><rect stroke="url(#gradient)" height="51" width="146.9000015258789" y="-25.5" x="-73.45000076293945" data-id="C" style="" class="basic label-container"/><g transform="translate(-43.45000076293945, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="86.9000015258789"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Web Interface</p></span></div></foreignObject></g></g><g transform="translate(734.2506951226127, 654)" data-look="classic" data-et="node" data-node="true" data-id="D" id="flowchart-D-3245" class="node default"><rect stroke="url(#gradient)" height="51" width="159.6125030517578" y="-25.5" x="-79.8062515258789" data-id="D" style="" class="basic label-container"/><g transform="translate(-49.806251525878906, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="99.61250305175781"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Backend Server</p></span></div></foreignObject></g></g><g transform="translate(85.2354176839192, 901)" data-look="classic" data-et="node" data-node="true" data-id="E" id="flowchart-E-3249" class="node default"><rect stroke="url(#gradient)" height="51" width="145.5875015258789" y="-25.5" x="-72.79375076293945" data-id="E" style="" class="basic label-container"/><g transform="translate(-42.79375076293945, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="85.5875015258789"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Email Service</p></span></div></foreignObject></g></g><g transform="translate(425.4250030517578, 901)" data-look="classic" data-et="node" data-node="true" data-id="F" id="flowchart-F-3255" class="node default"><rect stroke="url(#gradient)" height="51" width="119.9375" y="-25.5" x="-59.96875" data-id="F" style="" class="basic label-container"/><g transform="translate(-29.96875, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="59.9375"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Database</p></span></div></foreignObject></g></g><g transform="translate(1290.3215289645723, 389.5)" data-look="classic" data-et="node" data-node="true" data-id="G" id="flowchart-G-3262" class="node default"><rect stroke="url(#gradient)" height="51" width="118.375" y="-25.5" x="-59.1875" data-id="G" style="" class="basic label-container"/><g transform="translate(-29.1875, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="58.375"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Ventilator</p></span></div></foreignObject></g></g><g transform="translate(1418.773616366916, 901)" data-look="classic" data-et="node" data-node="true" data-id="H" id="flowchart-H-3275" class="node default"><rect stroke="url(#gradient)" height="51" width="179.8375015258789" y="-25.5" x="-89.91875076293945" data-id="H" style="" class="basic label-container"/><g transform="translate(-59.91875076293945, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="119.8375015258789"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Notification Service</p></span></div></foreignObject></g></g><g transform="translate(1618.0486102634004, 901)" data-look="classic" data-et="node" data-node="true" data-id="I" id="flowchart-I-3299" class="node default"><rect stroke="url(#gradient)" height="51" width="148.7125015258789" y="-25.5" x="-74.35625076293945" data-id="I" style="" class="basic label-container"/><g transform="translate(-44.35625076293945, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="88.7125015258789"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Data Analytics</p></span></div></foreignObject></g></g><g transform="translate(1684.4715228610567, 1043)" data-look="classic" data-et="node" data-node="true" data-id="J" id="flowchart-J-3301" class="node default"><rect stroke="url(#gradient)" height="51" width="152.5999984741211" y="-25.5" x="-76.29999923706055" data-id="J" style="" class="basic label-container"/><g transform="translate(-46.29999923706055, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="92.5999984741211"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Report Service</p></span></div></foreignObject></g></g></g><g class="edges edgePaths"><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTY0NS45MzE2NDI5MjU5Mjg0LCJ5Ijo2M30seyJ4IjoxNjQ1LjkzMTY0MjkyNTkyODQsInkiOjExNS41fSx7IngiOjM0NS45NjgxOTIzNzYwMzA2MywieSI6MTE1LjV9LHsieCI6MzQ1Ljk2ODE5MjM3NjAzMDYzLCJ5IjozNDYuNX0seyJ4Ijo1MjIuOTI4MTg4NDA4NzQ1NCwieSI6MzQ2LjV9LHsieCI6NTIyLjkyODE4ODQwODc0NTQsInkiOjM2NH1d" data-id="L_A_B_0" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_B_0" d="M1645.9316429259284,63L1645.9316429259284,108.42893218813452Q1645.9316429259284,115.5 1638.8605751140628,115.5L353.0392601878961,115.5Q345.96819237603063,115.5 345.96819237603063,122.57106781186548L345.96819237603063,339.4289321881345Q345.96819237603063,346.5 353.0392601878961,346.5L518.5531884087454,346.5Q522.9281884087454,346.5 522.9281884087454,350.875L522.9281884087454,355.25L522.9281884087454,360"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTY3MS41MjA5Mjg2NDAyMTQsInkiOjYzfSx7IngiOjE2NzEuNTIwOTI4NjQwMjE0LCJ5IjoxODUuNX0seyJ4Ijo4NjUuODA5MDMyMDE2MzMwMSwieSI6MTg1LjV9LHsieCI6ODY1LjgwOTAzMjAxNjMzMDEsInkiOjM0Ni41fSx7IngiOjEwNzMuNzE3MzY3Mzg0MTY4NSwieSI6MzQ2LjV9LHsieCI6MTA3My43MTczNjczODQxNjg1LCJ5IjozNjR9XQ==" data-id="L_A_C_1" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_C_1" d="M1671.520928640214,63L1671.520928640214,178.42893218813452Q1671.520928640214,185.5 1664.4498608283484,185.5L872.8800998281956,185.5Q865.8090320163301,185.5 865.8090320163301,192.57106781186548L865.8090320163301,339.4289321881345Q865.8090320163301,346.5 872.8800998281956,346.5L1069.3423673841685,346.5Q1073.7173673841685,346.5 1073.7173673841685,350.875L1073.7173673841685,355.25L1073.7173673841685,360"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NTIyLjkyODE4ODQwODc0NTQsInkiOjQxNX0seyJ4Ijo1MjIuOTI4MTg4NDA4NzQ1NCwieSI6NDMyLjV9LHsieCI6Mjg2Ljg2MzE5MDU0NDk3NjEsInkiOjQzMi41fSx7IngiOjI4Ni44NjMxOTA1NDQ5NzYxLCJ5Ijo1OTMuNX0seyJ4Ijo2ODEuMDQ2NTI3NDM4NjkzNCwieSI6NTkzLjV9LHsieCI6NjgxLjA0NjUyNzQzODY5MzQsInkiOjYyOC41fV0=" data-id="L_B_D_2" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_B_D_2" d="M522.9281884087454,415L522.9281884087454,425.4289321881345Q522.9281884087454,432.5 515.8571205968799,432.5L293.93425835684155,432.5Q286.8631905449761,432.5 286.8631905449761,439.5710678118655L286.8631905449761,586.4289321881345Q286.8631905449761,593.5 293.93425835684155,593.5L673.9754596268278,593.5Q681.0465274386934,593.5 681.0465274386934,600.5710678118655L681.0465274386934,611L681.0465274386934,624.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTA3My43MTczNjczODQxNjg1LCJ5Ijo0MTV9LHsieCI6MTA3My43MTczNjczODQxNjg1LCJ5Ijo0MzIuNX0seyJ4Ijo3MzQuMjUwNjk1MTIyNjEyNywieSI6NDMyLjV9LHsieCI6NzM0LjI1MDY5NTEyMjYxMjcsInkiOjYyOC41fV0=" data-id="L_C_D_3" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_C_D_3" d="M1073.7173673841685,415L1073.7173673841685,425.4289321881345Q1073.7173673841685,432.5 1066.646299572303,432.5L741.3217629344781,432.5Q734.2506951226127,432.5 734.2506951226127,439.5710678118655L734.2506951226127,530.5L734.2506951226127,624.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NjcyLjE3OTE2NjE1ODA0MDIsInkiOjY3OS41fSx7IngiOjY3Mi4xNzkxNjYxNTgwNDAyLCJ5Ijo2OTd9LHsieCI6MTA5LjUsInkiOjY5N30seyJ4IjoxMDkuNSwieSI6ODc1LjV9XQ==" data-id="L_D_E_4" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_D_E_4" d="M672.1791661580402,679.5L672.1791661580402,689.9289321881345Q672.1791661580402,697 665.1080983461748,697L116.57106781186548,697Q109.5,697 109.5,704.0710678118655L109.5,786.25L109.5,871.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NjAuOTcwODM1MzY3ODM4MzksInkiOjg3NS41fSx7IngiOjYwLjk3MDgzNTM2NzgzODM5LCJ5Ijo4NDAuNX0seyJ4Ijo0NSwieSI6ODQwLjV9LHsieCI6NDUsInkiOjgxMi41fSx7IngiOjQ1LCJ5Ijo2NTR9LHsieCI6NDUsInkiOjM4OS41fSx7IngiOjQ1LCJ5IjozMDF9LHsieCI6NDUsInkiOjgwLjV9LHsieCI6MTYzMy4xMzcwMDAwNjg3ODU1LCJ5Ijo4MC41fSx7IngiOjE2MzMuMTM3MDAwMDY4Nzg1NSwieSI6NjN9XQ==" data-id="L_E_A_5" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_E_A_5" d="M60.97083536783839,875.5L60.97083536783839,847.5710678118655Q60.97083536783839,840.5 53.899767555972915,840.5L52.071067811865476,840.5Q45,840.5 45,833.4289321881345L45,812.5L45,654L45,389.5L45,301L45,87.57106781186548Q45,80.5 52.071067811865476,80.5L1628.7620000687855,80.5Q1633.1370000687855,80.5 1633.1370000687855,76.125L1633.1370000687855,71.75L1633.1370000687855,67"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTYzOS41MzQzMjE0OTczNTY4LCJ5Ijo2M30seyJ4IjoxNjM5LjUzNDMyMTQ5NzM1NjgsInkiOjk4fSx7IngiOjIyNy44NjMxOTA1NDQ5NzYwOCwieSI6OTh9LHsieCI6MjI3Ljg2MzE5MDU0NDk3NjA4LCJ5IjozMDF9LHsieCI6MjI3Ljg2MzE5MDU0NDk3NjA4LCJ5Ijo1MTN9LHsieCI6MjI3Ljg2MzE5MDU0NDk3NjA4LCJ5Ijo2MTF9LHsieCI6NjY3Ljc0NTQ4NTUxNzcxMzYsInkiOjYxMX0seyJ4Ijo2NjcuNzQ1NDg1NTE3NzEzNiwieSI6NjI4LjV9XQ==" data-id="L_A_D_6" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_D_6" d="M1639.5343214973568,63L1639.5343214973568,90.92893218813452Q1639.5343214973568,98 1632.4632536854913,98L234.93425835684155,98Q227.86319054497608,98 227.86319054497608,105.07106781186548L227.86319054497608,301L227.86319054497608,513L227.86319054497608,603.9289321881345Q227.86319054497608,611 234.93425835684155,611L663.3704855177136,611Q667.7454855177136,611 667.7454855177136,615.375L667.7454855177136,619.75L667.7454855177136,624.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6Njg5LjkxMzg4ODcxOTM0NjYsInkiOjY3OS41fSx7IngiOjY4OS45MTM4ODg3MTkzNDY2LCJ5Ijo3MTQuNX0seyJ4IjoyMjAuMDUwMDAzMDUxNzU3OCwieSI6NzE0LjV9LHsieCI6MjIwLjA1MDAwMzA1MTc1NzgsInkiOjg1OH0seyJ4IjozODUuNDQ1ODM2Mzg1MDkxMDcsInkiOjg1OH0seyJ4IjozODUuNDQ1ODM2Mzg1MDkxMDcsInkiOjg3NS41fV0=" data-id="L_D_F_7" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_D_F_7" d="M689.9138887193466,679.5L689.9138887193466,707.4289321881345Q689.9138887193466,714.5 682.8428209074812,714.5L227.1210708636233,714.5Q220.0500030517578,714.5 220.0500030517578,721.5710678118655L220.0500030517578,850.9289321881345Q220.0500030517578,858 227.1210708636233,858L381.07083638509107,858Q385.44583638509107,858 385.44583638509107,862.375L385.44583638509107,866.75L385.44583638509107,871.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTY3Ny45MTgyNTAwNjg3ODU1LCJ5Ijo2M30seyJ4IjoxNjc3LjkxODI1MDA2ODc4NTUsInkiOjIwM30seyJ4Ijo5OTEuOTM0MDMyMDE2MzMwMSwieSI6MjAzfSx7IngiOjk5MS45MzQwMzIwMTYzMzAxLCJ5IjozMjl9LHsieCI6MTA5OC4yMDA2OTk3MDAyNDkzLCJ5IjozMjl9LHsieCI6MTA5OC4yMDA2OTk3MDAyNDkzLCJ5IjozNjR9XQ==" data-id="L_A_C_8" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_C_8" d="M1677.9182500687855,63L1677.9182500687855,195.92893218813452Q1677.9182500687855,203 1670.84718225692,203L999.0050998281956,203Q991.9340320163301,203 991.9340320163301,210.07106781186548L991.9340320163301,321.9289321881345Q991.9340320163301,329 999.0050998281956,329L1091.1296318883838,329Q1098.2006997002493,329 1098.2006997002493,336.0710678118655L1098.2006997002493,346.5L1098.2006997002493,360"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTA5OC4yMDA2OTk3MDAyNDkzLCJ5Ijo0MTV9LHsieCI6MTA5OC4yMDA2OTk3MDAyNDkzLCJ5Ijo0NTB9LHsieCI6ODMxLjg3NTY5NTEyMjYxMjcsInkiOjQ1MH0seyJ4Ijo4MzEuODc1Njk1MTIyNjEyNywieSI6NTQxfSx7IngiOjc0Ny41NTE3MzcwNDM1OTI1LCJ5Ijo1NDF9LHsieCI6NzQ3LjU1MTczNzA0MzU5MjUsInkiOjYyOC41fV0=" data-id="L_C_D_9" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_C_D_9" d="M1098.2006997002493,415L1098.2006997002493,442.9289321881345Q1098.2006997002493,450 1091.1296318883838,450L838.9467629344781,450Q831.8756951226127,450 831.8756951226127,457.0710678118655L831.8756951226127,533.9289321881345Q831.8756951226127,541 824.8046273107473,541L754.6228048554581,541Q747.5517370435925,541 747.5517370435925,548.0710678118655L747.5517370435925,584.75L747.5517370435925,624.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NzA3LjY0ODYxMTI4MDY1MzEsInkiOjY3OS41fSx7IngiOjcwNy42NDg2MTEyODA2NTMxLCJ5Ijo3MzJ9LHsieCI6MzI1Ljc3NTAwMTUyNTg3ODksInkiOjczMn0seyJ4IjozMjUuNzc1MDAxNTI1ODc4OSwieSI6ODQwLjV9LHsieCI6NDA1LjQzNTQxOTcxODQyNDU1LCJ5Ijo4NDAuNX0seyJ4Ijo0MDUuNDM1NDE5NzE4NDI0NTUsInkiOjg3NS41fV0=" data-id="L_D_F_10" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_D_F_10" d="M707.6486112806531,679.5L707.6486112806531,724.9289321881345Q707.6486112806531,732 700.5775434687876,732L332.8460693377444,732Q325.7750015258789,732 325.7750015258789,739.0710678118655L325.7750015258789,833.4289321881345Q325.7750015258789,840.5 332.8460693377444,840.5L398.3643519065591,840.5Q405.43541971842455,840.5 405.43541971842455,847.5710678118655L405.43541971842455,858L405.43541971842455,871.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTI5MC4zMjE1Mjg5NjQ1NzIzLCJ5Ijo0MTV9LHsieCI6MTI5MC4zMjE1Mjg5NjQ1NzIzLCJ5Ijo2MTF9LHsieCI6ODAwLjc1NTkwNDcyNzUxMTcsInkiOjYxMX0seyJ4Ijo4MDAuNzU1OTA0NzI3NTExNywieSI6NjI4LjV9XQ==" data-id="L_G_D_11" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_G_D_11" d="M1290.3215289645723,415L1290.3215289645723,603.9289321881345Q1290.3215289645723,611 1283.2504611527067,611L805.1309047275117,611Q800.7559047275117,611 800.7559047275117,615.375L800.7559047275117,619.75L800.7559047275117,624.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NzI1LjM4MzMzMzg0MTk1OTUsInkiOjY3OS41fSx7IngiOjcyNS4zODMzMzM4NDE5NTk1LCJ5Ijo3NDkuNX0seyJ4Ijo0MjUuNDI1MDAzMDUxNzU3OCwieSI6NzQ5LjV9LHsieCI6NDI1LjQyNTAwMzA1MTc1NzgsInkiOjg3NS41fV0=" data-id="L_D_F_12" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_D_F_12" d="M725.3833338419595,679.5L725.3833338419595,742.4289321881345Q725.3833338419595,749.5 718.312266030094,749.5L432.4960708636233,749.5Q425.4250030517578,749.5 425.4250030517578,756.5710678118655L425.4250030517578,812.5L425.4250030517578,871.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6Njk0LjM0NzU2OTM1OTY3MzIsInkiOjYyOC41fSx7IngiOjY5NC4zNDc1NjkzNTk2NzMyLCJ5Ijo1NzZ9LHsieCI6NDAyLjk4ODE5MDU0NDk3NjEsInkiOjU3Nn0seyJ4Ijo0MDIuOTg4MTkwNTQ0OTc2MSwieSI6NDUwfSx7IngiOjU1Ny40OTgxODk2Mjk0NDg3LCJ5Ijo0NTB9LHsieCI6NTU3LjQ5ODE4OTYyOTQ0ODcsInkiOjQxNX1d" data-id="L_D_B_13" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_D_B_13" d="M694.3475693596732,628.5L694.3475693596732,583.0710678118655Q694.3475693596732,576 687.2765015478078,576L410.05925835684155,576Q402.9881905449761,576 402.9881905449761,568.9289321881345L402.9881905449761,457.0710678118655Q402.9881905449761,450 410.05925835684155,450L550.4271218175832,450Q557.4981896294487,450 557.4981896294487,442.9289321881345L557.4981896294487,432.5L557.4981896294487,419"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NzYwLjg1Mjc3ODk2NDU3MjMsInkiOjYyOC41fSx7IngiOjc2MC44NTI3Nzg5NjQ1NzIzLCJ5Ijo1NTguNX0seyJ4Ijo5NDguMDAwNjk1MTIyNjEyNywieSI6NTU4LjV9LHsieCI6OTQ4LjAwMDY5NTEyMjYxMjcsInkiOjQ2Ny41fSx7IngiOjExMjIuNjg0MDMyMDE2MzMsInkiOjQ2Ny41fSx7IngiOjExMjIuNjg0MDMyMDE2MzMsInkiOjQxNX1d" data-id="L_D_C_14" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_D_C_14" d="M760.8527789645723,628.5L760.8527789645723,565.5710678118655Q760.8527789645723,558.5 767.9238467764378,558.5L940.9296273107473,558.5Q948.0006951226127,558.5 948.0006951226127,551.4289321881345L948.0006951226127,474.5710678118655Q948.0006951226127,467.5 955.0717629344781,467.5L1115.6129642044646,467.5Q1122.68403201633,467.5 1122.68403201633,460.4289321881345L1122.68403201633,441.25L1122.68403201633,419"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTY1Mi4zMjg5NjQzNTQ0OTk3LCJ5Ijo2M30seyJ4IjoxNjUyLjMyODk2NDM1NDQ5OTcsInkiOjEzM30seyJ4Ijo0NjEuMDkzMTkyMzc2MDMwNjMsInkiOjEzM30seyJ4Ijo0NjEuMDkzMTkyMzc2MDMwNjMsInkiOjMyOX0seyJ4Ijo1NTcuNDk4MTg5NjI5NDQ4NywieSI6MzI5fSx7IngiOjU1Ny40OTgxODk2Mjk0NDg3LCJ5IjozNjR9XQ==" data-id="L_A_B_15" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_B_15" d="M1652.3289643544997,63L1652.3289643544997,125.92893218813452Q1652.3289643544997,133 1645.2578965426342,133L468.1642601878961,133Q461.09319237603063,133 461.09319237603063,140.07106781186548L461.09319237603063,321.9289321881345Q461.09319237603063,329 468.1642601878961,329L550.4271218175832,329Q557.4981896294487,329 557.4981896294487,336.0710678118655L557.4981896294487,346.5L557.4981896294487,360"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTY4NC4zMTU1NzE0OTczNTY4LCJ5Ijo2M30seyJ4IjoxNjg0LjMxNTU3MTQ5NzM1NjgsInkiOjIyMC41fSx7IngiOjExMjIuNjg0MDMyMDE2MzMsInkiOjIyMC41fSx7IngiOjExMjIuNjg0MDMyMDE2MzMsInkiOjM2NH1d" data-id="L_A_C_16" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_C_16" d="M1684.3155714973568,63L1684.3155714973568,213.42893218813452Q1684.3155714973568,220.5 1677.2445036854913,220.5L1129.7550998281956,220.5Q1122.68403201633,220.5 1122.68403201633,227.57106781186548L1122.68403201633,292.25L1122.68403201633,360"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6Nzc4LjU4NzUwMTUyNTg3ODgsInkiOjY3OS41fSx7IngiOjc3OC41ODc1MDE1MjU4Nzg4LCJ5Ijo4NDAuNX0seyJ4IjoxMzg4LjgwMDcwMDcxNzUwMiwieSI6ODQwLjV9LHsieCI6MTM4OC44MDA3MDA3MTc1MDIsInkiOjg3NS41fV0=" data-id="L_D_H_17" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_D_H_17" d="M778.5875015258788,679.5L778.5875015258788,833.4289321881345Q778.5875015258788,840.5 785.6585693377442,840.5L1381.7296329056364,840.5Q1388.800700717502,840.5 1388.800700717502,847.5710678118655L1388.800700717502,858L1388.800700717502,871.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTQ0OC43NDY1MzIwMTYzMywieSI6ODc1LjV9LHsieCI6MTQ0OC43NDY1MzIwMTYzMywieSI6ODEyLjV9LHsieCI6MTQ0OC43NDY1MzIwMTYzMywieSI6NjU0fSx7IngiOjE0NDguNzQ2NTMyMDE2MzMsInkiOjM4OS41fSx7IngiOjE0NDguNzQ2NTMyMDE2MzMsInkiOjMwMX0seyJ4IjoxNDQ4Ljc0NjUzMjAxNjMzLCJ5IjoyNzN9LHsieCI6MTcwMy41MDc1MzU3ODMwNzEzLCJ5IjoyNzN9LHsieCI6MTcwMy41MDc1MzU3ODMwNzEzLCJ5Ijo2M31d" data-id="L_H_A_18" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_H_A_18" d="M1448.74653201633,875.5L1448.74653201633,812.5L1448.74653201633,654L1448.74653201633,389.5L1448.74653201633,301L1448.74653201633,280.0710678118655Q1448.74653201633,273 1455.8175998281956,273L1696.4364679712057,273Q1703.5075357830713,273 1703.5075357830713,265.9289321881345L1703.5075357830713,168L1703.5075357830713,67"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTY1OC43MjYyODU3ODMwNzEzLCJ5Ijo2M30seyJ4IjoxNjU4LjcyNjI4NTc4MzA3MTMsInkiOjE1MC41fSx7IngiOjU5Mi4wNjgxOTA4NTAxNTE3LCJ5IjoxNTAuNX0seyJ4Ijo1OTIuMDY4MTkwODUwMTUxNywieSI6MzY0fV0=" data-id="L_A_B_19" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_B_19" d="M1658.7262857830713,63L1658.7262857830713,143.42893218813452Q1658.7262857830713,150.5 1651.6552179712057,150.5L599.1392586620173,150.5Q592.0681908501517,150.5 592.0681908501517,157.57106781186548L592.0681908501517,257.25L592.0681908501517,360"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTY5MC43MTI4OTI5MjU5Mjg0LCJ5Ijo2M30seyJ4IjoxNjkwLjcxMjg5MjkyNTkyODQsInkiOjIzOH0seyJ4IjoxMjUzLjY1OTAzMDQ5MDQ1MTIsInkiOjIzOH0seyJ4IjoxMjUzLjY1OTAzMDQ5MDQ1MTIsInkiOjMyOX0seyJ4IjoxMTQ3LjE2NzM2NDMzMjQxMSwieSI6MzI5fSx7IngiOjExNDcuMTY3MzY0MzMyNDExLCJ5IjozNjR9XQ==" data-id="L_A_C_20" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_C_20" d="M1690.7128929259284,63L1690.7128929259284,230.92893218813452Q1690.7128929259284,238 1683.6418251140628,238L1260.7300983023167,238Q1253.6590304904512,238 1253.6590304904512,245.07106781186548L1253.6590304904512,321.9289321881345Q1253.6590304904512,329 1246.5879626785857,329L1154.2384321442764,329Q1147.167364332411,329 1147.167364332411,336.0710678118655L1147.167364332411,346.5L1147.167364332411,360"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NTkyLjA2ODE5MDg1MDE1MTcsInkiOjQxNX0seyJ4Ijo1OTIuMDY4MTkwODUwMTUxNywieSI6NDY3LjV9LHsieCI6NTE5LjUxMzE5MjA3MDg1NSwieSI6NDY3LjV9LHsieCI6NTE5LjUxMzE5MjA3MDg1NSwieSI6NTU4LjV9LHsieCI6NzA3LjY0ODYxMTI4MDY1MzEsInkiOjU1OC41fSx7IngiOjcwNy42NDg2MTEyODA2NTMxLCJ5Ijo2MjguNX1d" data-id="L_B_D_21" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_B_D_21" d="M592.0681908501517,415L592.0681908501517,460.4289321881345Q592.0681908501517,467.5 584.9971230382862,467.5L526.5842598827205,467.5Q519.513192070855,467.5 519.513192070855,474.5710678118655L519.513192070855,551.4289321881345Q519.513192070855,558.5 526.5842598827205,558.5L700.5775434687876,558.5Q707.6486112806531,558.5 707.6486112806531,565.5710678118655L707.6486112806531,593.5L707.6486112806531,624.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTE0Ny4xNjczNjQzMzI0MTEsInkiOjQxNX0seyJ4IjoxMTQ3LjE2NzM2NDMzMjQxMSwieSI6NDg1fSx7IngiOjEwNjQuNTI1Njk2NjQ4NDkxNywieSI6NDg1fSx7IngiOjEwNjQuNTI1Njk2NjQ4NDkxNywieSI6NTc2fSx7IngiOjc3NC4xNTM4MjA4ODU1NTIxLCJ5Ijo1NzZ9LHsieCI6Nzc0LjE1MzgyMDg4NTU1MjEsInkiOjYyOC41fV0=" data-id="L_C_D_22" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_C_D_22" d="M1147.167364332411,415L1147.167364332411,477.9289321881345Q1147.167364332411,485 1140.0962965205454,485L1071.5967644603572,485Q1064.5256966484917,485 1064.5256966484917,492.0710678118655L1064.5256966484917,568.9289321881345Q1064.5256966484917,576 1057.4546288366262,576L781.2248886974176,576Q774.1538208855521,576 774.1538208855521,583.0710678118655L774.1538208855521,602.25L774.1538208855521,624.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NzQzLjExODA1NjQwMzI2NTksInkiOjY3OS41fSx7IngiOjc0My4xMTgwNTY0MDMyNjU5LCJ5Ijo3Njd9LHsieCI6NTQ2Ljk2MjUwMTUyNTg3ODksInkiOjc2N30seyJ4Ijo1NDYuOTYyNTAxNTI1ODc4OSwieSI6ODQwLjV9LHsieCI6NDQ1LjQxNDU4NjM4NTA5MTA3LCJ5Ijo4NDAuNX0seyJ4Ijo0NDUuNDE0NTg2Mzg1MDkxMDcsInkiOjg3NS41fV0=" data-id="L_D_F_23" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_D_F_23" d="M743.1180564032659,679.5L743.1180564032659,759.9289321881345Q743.1180564032659,767 736.0469885914003,767L554.0335693377444,767Q546.9625015258789,767 546.9625015258789,774.0710678118655L546.9625015258789,833.4289321881345Q546.9625015258789,840.5 539.8914337140134,840.5L452.48565419695655,840.5Q445.41458638509107,840.5 445.41458638509107,847.5710678118655L445.41458638509107,858L445.41458638509107,871.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTY2NS4xMjM2MDcyMTE2NDI2LCJ5Ijo2M30seyJ4IjoxNjY1LjEyMzYwNzIxMTY0MjYsInkiOjE2OH0seyJ4Ijo3NTMuMjQ2NTMyMDE2MzMwMSwieSI6MTY4fSx7IngiOjc1My4yNDY1MzIwMTYzMzAxLCJ5IjozMjl9LHsieCI6NjI2LjYzODE5MjA3MDg1NDksInkiOjMyOX0seyJ4Ijo2MjYuNjM4MTkyMDcwODU0OSwieSI6MzY0fV0=" data-id="L_A_B_24" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_B_24" d="M1665.1236072116426,63L1665.1236072116426,160.92893218813452Q1665.1236072116426,168 1658.052539399777,168L760.3175998281956,168Q753.2465320163301,168 753.2465320163301,175.07106781186548L753.2465320163301,321.9289321881345Q753.2465320163301,329 746.1754642044646,329L633.7092598827203,329Q626.6381920708549,329 626.6381920708549,336.0710678118655L626.6381920708549,346.5L626.6381920708549,360"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTY5Ny4xMTAyMTQzNTQ0OTk3LCJ5Ijo2M30seyJ4IjoxNjk3LjExMDIxNDM1NDQ5OTcsInkiOjI1NS41fSx7IngiOjEzODIuNjg0MDMyMDE2MzMsInkiOjI1NS41fSx7IngiOjEzODIuNjg0MDMyMDE2MzMsInkiOjM0Ni41fSx7IngiOjExNzEuNjUwNjk2NjQ4NDkxNywieSI6MzQ2LjV9LHsieCI6MTE3MS42NTA2OTY2NDg0OTE3LCJ5IjozNjR9XQ==" data-id="L_A_C_25" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_C_25" d="M1697.1102143544997,63L1697.1102143544997,248.42893218813452Q1697.1102143544997,255.5 1690.0391465426342,255.5L1389.7550998281956,255.5Q1382.68403201633,255.5 1382.68403201633,262.5710678118655L1382.68403201633,339.4289321881345Q1382.68403201633,346.5 1375.6129642044646,346.5L1176.0256966484917,346.5Q1171.6506966484917,346.5 1171.6506966484917,350.875L1171.6506966484917,355.25L1171.6506966484917,360"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NjI2LjYzODE5MjA3MDg1NDksInkiOjQxNX0seyJ4Ijo2MjYuNjM4MTkyMDcwODU1LCJ5Ijo1NDF9LHsieCI6NzIwLjk0OTY1MzIwMTYzMjgsInkiOjU0MX0seyJ4Ijo3MjAuOTQ5NjUzMjAxNjMyOCwieSI6NjI4LjV9XQ==" data-id="L_B_D_26" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_B_D_26" d="M626.6381920708549,415L626.638192070855,533.9289321881345Q626.638192070855,541 633.7092598827205,541L713.8785853897673,541Q720.9496532016328,541 720.9496532016328,548.0710678118655L720.9496532016328,584.75L720.9496532016328,624.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTE3MS42NTA2OTY2NDg0OTE3LCJ5Ijo0MTV9LHsieCI6MTE3MS42NTA2OTY2NDg0OTE3LCJ5Ijo1OTMuNX0seyJ4Ijo3ODcuNDU0ODYyODA2NTMyLCJ5Ijo1OTMuNX0seyJ4Ijo3ODcuNDU0ODYyODA2NTMyLCJ5Ijo2MjguNX1d" data-id="L_C_D_27" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_C_D_27" d="M1171.6506966484917,415L1171.6506966484917,586.4289321881345Q1171.6506966484917,593.5 1164.5796288366262,593.5L794.5259306183975,593.5Q787.454862806532,593.5 787.454862806532,600.5710678118655L787.454862806532,611L787.454862806532,624.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NzYwLjg1Mjc3ODk2NDU3MjMsInkiOjY3OS41fSx7IngiOjc2MC44NTI3Nzg5NjQ1NzIzLCJ5Ijo3ODQuNX0seyJ4Ijo2NjkuNDg3NTAzMDUxNzU3NywieSI6Nzg0LjV9LHsieCI6NjY5LjQ4NzUwMzA1MTc1NzcsInkiOjg1OH0seyJ4Ijo0NjUuNDA0MTY5NzE4NDI0NTUsInkiOjg1OH0seyJ4Ijo0NjUuNDA0MTY5NzE4NDI0NTUsInkiOjg3NS41fV0=" data-id="L_D_F_28" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_D_F_28" d="M760.8527789645723,679.5L760.8527789645723,777.4289321881345Q760.8527789645723,784.5 753.7817111527067,784.5L676.5585708636231,784.5Q669.4875030517577,784.5 669.4875030517577,791.5710678118655L669.4875030517577,850.9289321881345Q669.4875030517577,858 662.4164352398923,858L469.77916971842455,858Q465.40416971842455,858 465.40416971842455,862.375L465.40416971842455,866.75L465.40416971842455,871.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6Nzk2LjMyMjIyNDA4NzE4NTIsInkiOjY3OS41fSx7IngiOjc5Ni4zMjIyMjQwODcxODUyLCJ5Ijo2OTd9LHsieCI6MTYxOC4wNDg2MTAyNjM0MDA0LCJ5Ijo2OTd9LHsieCI6MTYxOC4wNDg2MTAyNjM0MDA0LCJ5Ijo4NzUuNX1d" data-id="L_D_I_29" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_D_I_29" d="M796.3222240871852,679.5L796.3222240871852,689.9289321881345Q796.3222240871852,697 803.3932918990506,697L1610.9775424515349,697Q1618.0486102634004,697 1618.0486102634004,704.0710678118655L1618.0486102634004,786.25L1618.0486102634004,871.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTYxOC4wNDg2MTAyNjM0MDA0LCJ5Ijo5MjYuNX0seyJ4IjoxNjE4LjA0ODYxMDI2MzQwMDQsInkiOjEwMDB9LHsieCI6MTY1OS4wMzgxODg1MTA0NzA3LCJ5IjoxMDAwfSx7IngiOjE2NTkuMDM4MTg4NTEwNDcwNywieSI6MTAxNy41fV0=" data-id="L_I_J_30" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_I_J_30" d="M1618.0486102634004,926.5L1618.0486102634004,992.9289321881345Q1618.0486102634004,1000 1625.119678075266,1000L1654.6631885104707,1000Q1659.0381885104707,1000 1659.0381885104707,1004.375L1659.0381885104707,1008.75L1659.0381885104707,1013.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTcwOS45MDQ4NTcyMTE2NDI2LCJ5IjoxMDE3LjV9LHsieCI6MTcwOS45MDQ4NTcyMTE2NDI2LCJ5Ijo5NzJ9LHsieCI6MTcwOS45MDQ4NTcyMTE2NDI2LCJ5Ijo5MDF9LHsieCI6MTcwOS45MDQ4NTcyMTE2NDI2LCJ5Ijo4MTIuNX0seyJ4IjoxNzA5LjkwNDg1NzIxMTY0MjYsInkiOjUxM30seyJ4IjoxNzA5LjkwNDg1NzIxMTY0MjYsInkiOjM4OS41fSx7IngiOjE3MDkuOTA0ODU3MjExNjQyNiwieSI6MzAxfSx7IngiOjE3MDkuOTA0ODU3MjExNjQyNiwieSI6NjN9XQ==" data-id="L_J_A_31" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_J_A_31" d="M1709.9048572116426,1017.5L1709.9048572116426,972L1709.9048572116426,901L1709.9048572116426,812.5L1709.9048572116426,513L1709.9048572116426,389.5L1709.9048572116426,301L1709.9048572116426,182L1709.9048572116426,67"/></g><g class="edgeLabels"><g transform="translate(345.78069237603063, 301)" class="edgeLabel"><g transform="translate(-46.3125, -10.5)" data-id="L_A_B_0" class="label"><foreignObject height="21" width="92.625"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Sign Up/Log In</p></span></div></foreignObject></g></g><g transform="translate(865.6215320163301, 301)" class="edgeLabel"><g transform="translate(-46.3125, -10.5)" data-id="L_A_C_1" class="label"><foreignObject height="21" width="92.625"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Sign Up/Log In</p></span></div></foreignObject></g></g><g transform="translate(286.4256905449761, 513)" class="edgeLabel"><g transform="translate(-40.0625, -10.5)" data-id="L_B_D_2" class="label"><foreignObject height="21" width="80.125"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Submit Form</p></span></div></foreignObject></g></g><g transform="translate(733.8131951226127, 513)" class="edgeLabel"><g transform="translate(-40.0625, -10.5)" data-id="L_C_D_3" class="label"><foreignObject height="21" width="80.125"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Submit Form</p></span></div></foreignObject></g></g><g transform="translate(109.0250015258789, 812.5)" class="edgeLabel"><g transform="translate(-45.525001525878906, -10.5)" data-id="L_D_E_4" class="label"><foreignObject height="21" width="91.05000305175781"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Generate OTP</p></span></div></foreignObject></g></g><g transform="translate(44.6875, 513)" class="edgeLabel"><g transform="translate(-32.6875, -10.5)" data-id="L_E_A_5" class="label"><foreignObject height="21" width="65.375"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Send OTP</p></span></div></foreignObject></g></g><g transform="translate(227.70694054497608, 389.5)" class="edgeLabel"><g transform="translate(-33.84375, -10.5)" data-id="L_A_D_6" class="label"><foreignObject height="21" width="67.6875"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Verify OTP</p></span></div></foreignObject></g></g><g transform="translate(219.91250228881836, 812.5)" class="edgeLabel"><g transform="translate(-47.86249923706055, -10.5)" data-id="L_D_F_7" class="label"><foreignObject height="21" width="95.7249984741211"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Create Account</p></span></div></foreignObject></g></g><g transform="translate(991.5590320163301, 301)" class="edgeLabel"><g transform="translate(-62.125, -10.5)" data-id="L_A_C_8" class="label"><foreignObject height="21" width="124.25"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Manage Workspace</p></span></div></foreignObject></g></g><g transform="translate(831.4381951226127, 513)" class="edgeLabel"><g transform="translate(-40.0625, -10.5)" data-id="L_C_D_9" class="label"><foreignObject height="21" width="80.125"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Submit Form</p></span></div></foreignObject></g></g><g transform="translate(325.35000228881836, 812.5)" class="edgeLabel"><g transform="translate(-40.07500076293945, -10.5)" data-id="L_D_F_10" class="label"><foreignObject height="21" width="80.1500015258789"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Store Details</p></span></div></foreignObject></g></g><g transform="translate(1289.9027782016328, 513)" class="edgeLabel"><g transform="translate(-33.08124923706055, -10.5)" data-id="L_G_D_11" class="label"><foreignObject height="21" width="66.1624984741211"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Send Data</p></span></div></foreignObject></g></g><g transform="translate(424.94375228881836, 812.5)" class="edgeLabel"><g transform="translate(-42.01874923706055, -10.5)" data-id="L_D_F_12" class="label"><foreignObject height="21" width="84.0374984741211"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Process Data</p></span></div></foreignObject></g></g><g transform="translate(402.75069130791553, 513)" class="edgeLabel"><g transform="translate(-58.76250076293945, -10.5)" data-id="L_D_B_13" class="label"><foreignObject height="21" width="117.5250015258789"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Update Dashboard</p></span></div></foreignObject></g></g><g transform="translate(947.7631958855521, 513)" class="edgeLabel"><g transform="translate(-58.76250076293945, -10.5)" data-id="L_D_C_14" class="label"><foreignObject height="21" width="117.5250015258789"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Update Dashboard</p></span></div></foreignObject></g></g><g transform="translate(460.8306916130912, 301)" class="edgeLabel"><g transform="translate(-51.23749923706055, -10.5)" data-id="L_A_B_15" class="label"><foreignObject height="21" width="102.4749984741211"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>View Dashboard</p></span></div></foreignObject></g></g><g transform="translate(1122.4215312533906, 301)" class="edgeLabel"><g transform="translate(-51.23749923706055, -10.5)" data-id="L_A_C_16" class="label"><foreignObject height="21" width="102.4749984741211"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>View Dashboard</p></span></div></foreignObject></g></g><g transform="translate(778.2312507629393, 812.5)" class="edgeLabel"><g transform="translate(-48.64374923706055, -10.5)" data-id="L_D_H_17" class="label"><foreignObject height="21" width="97.2874984741211"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Generate Alerts</p></span></div></foreignObject></g></g><g transform="translate(1448.5465312533906, 513)" class="edgeLabel"><g transform="translate(-35.79999923706055, -10.5)" data-id="L_H_A_18" class="label"><foreignObject height="21" width="71.5999984741211"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Send Alerts</p></span></div></foreignObject></g></g><g transform="translate(591.8306916130912, 301)" class="edgeLabel"><g transform="translate(-62.26250076293945, -10.5)" data-id="L_A_B_19" class="label"><foreignObject height="21" width="124.5250015258789"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Update Preferences</p></span></div></foreignObject></g></g><g transform="translate(1253.4215312533906, 301)" class="edgeLabel"><g transform="translate(-62.26250076293945, -10.5)" data-id="L_A_C_20" class="label"><foreignObject height="21" width="124.5250015258789"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Update Preferences</p></span></div></foreignObject></g></g><g transform="translate(519.075692070855, 513)" class="edgeLabel"><g transform="translate(-40.0625, -10.5)" data-id="L_B_D_21" class="label"><foreignObject height="21" width="80.125"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Submit Form</p></span></div></foreignObject></g></g><g transform="translate(1064.0881966484917, 513)" class="edgeLabel"><g transform="translate(-40.0625, -10.5)" data-id="L_C_D_22" class="label"><foreignObject height="21" width="80.125"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Submit Form</p></span></div></foreignObject></g></g><g transform="translate(546.7250022888184, 812.5)" class="edgeLabel"><g transform="translate(-62.26250076293945, -10.5)" data-id="L_D_F_23" class="label"><foreignObject height="21" width="124.5250015258789"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Update Preferences</p></span></div></foreignObject></g></g><g transform="translate(752.7777820163301, 301)" class="edgeLabel"><g transform="translate(-49.03125, -10.5)" data-id="L_A_B_24" class="label"><foreignObject height="21" width="98.0625"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Request Report</p></span></div></foreignObject></g></g><g transform="translate(1382.21528201633, 301)" class="edgeLabel"><g transform="translate(-49.03125, -10.5)" data-id="L_A_C_25" class="label"><foreignObject height="21" width="98.0625"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Request Report</p></span></div></foreignObject></g></g><g transform="translate(626.4444435967339, 513)" class="edgeLabel"><g transform="translate(-49.806251525878906, -10.5)" data-id="L_B_D_26" class="label"><foreignObject height="21" width="99.61250305175781"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Submit Request</p></span></div></foreignObject></g></g><g transform="translate(1171.4569481743706, 513)" class="edgeLabel"><g transform="translate(-49.806251525878906, -10.5)" data-id="L_C_D_27" class="label"><foreignObject height="21" width="99.61250305175781"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Submit Request</p></span></div></foreignObject></g></g><g transform="translate(669.2875022888182, 812.5)" class="edgeLabel"><g transform="translate(-42.79999923706055, -10.5)" data-id="L_D_F_28" class="label"><foreignObject height="21" width="85.5999984741211"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Retrieve Data</p></span></div></foreignObject></g></g><g transform="translate(1617.6861110263399, 812.5)" class="edgeLabel"><g transform="translate(-41.63750076293945, -10.5)" data-id="L_D_I_29" class="label"><foreignObject height="21" width="83.2750015258789"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Analyze Data</p></span></div></foreignObject></g></g><g transform="translate(1617.692359500461, 972)" class="edgeLabel"><g transform="translate(-52.14374923706055, -10.5)" data-id="L_I_J_30" class="label"><foreignObject height="21" width="104.2874984741211"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Generate Report</p></span></div></foreignObject></g></g><g transform="translate(1709.598609500461, 654)" class="edgeLabel"><g transform="translate(-46.69375228881836, -10.5)" data-id="L_J_A_31" class="label"><foreignObject height="21" width="93.38750457763672"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Provide Report</p></span></div></foreignObject></g></g></g></svg>

### 2.3 Product Constraints

This subsection provides a general description of various constraints that will limit the developer's options during the design and implementation of JeevanConnect. These constraints include interfaces to users, other applications or hardware, quality of service constraints, standards compliance, and constraints around design or implementation.

#### 2.3.1 Interfaces to Users, Other Applications, or Hardware

### 2.3.1.1 User Interfaces

- **Constraint**: The system must provide intuitive and user-friendly interfaces for both mobile and web applications.
- **Rationale**: Ensuring a seamless user experience is crucial for adoption and usability, especially in critical healthcare environments.

#### 2.3.1.2 Accessibility

- **Constraint**: The system must comply with accessibility standards such as WCAG 2.1 (Web Content Accessibility Guidelines).
- **Rationale**: Accessibility is essential to ensure that the system can be used by individuals with disabilities, including those with visual, auditory, motor, and cognitive impairments.

#### 2.3.1.3 Responsive Design

- **Constraint**: The user interfaces must be responsive and adapt to different screen sizes and devices.
- **Rationale**: A responsive design ensures that the system is usable on various devices, including desktops, tablets, and smartphones.

#### 2.3.1.4 Internationalization and Localization

- **Constraint**: The system must support multiple languages and regional settings.
- **Rationale**: Internationalization and localization are necessary to cater to a global user base and ensure that the system can be used in different regions and languages.

#### 2.3.1.5 Consistency

- **Constraint**: The user interfaces must maintain consistency in design, layout, and functionality across all screens and devices.
- **Rationale**: Consistency enhances usability and reduces the learning curve for users, making the system more intuitive and easier to navigate.

#### 2.3.1.6 Performance

- **Constraint**: The user interfaces must load and respond quickly, with a maximum load time of 2 seconds.
- **Rationale**: Fast performance is critical for user satisfaction and ensuring that the system can handle real-time data and user interactions without delays.

#### 2.3.1.7 Security

- **Constraint**: The user interfaces must implement secure authentication and authorization mechanisms, including multi-factor authentication (MFA).
- **Rationale**: Security is paramount in healthcare environments to protect sensitive patient data and ensure that only authorized users can access the system.

#### 2.3.1.8 Usability Testing

- **Constraint**: The system must undergo usability testing with representative users to ensure that the interfaces are intuitive and easy to use.
- **Rationale**: Usability testing helps identify and address any issues with the user interfaces, ensuring that the system meets the needs and expectations of its users.

#### 2.3.1.9 Error Handling

- **Constraint**: The user interfaces must provide clear and informative error messages to guide users in resolving issues.
- **Rationale**: Effective error handling improves user experience and reduces frustration, making the system more reliable and user-friendly.

#### 2.3.1.10 User Feedback

- **Constraint**: The system must include mechanisms for users to provide feedback on the user interfaces and overall system experience.
- **Rationale**: User feedback is essential for continuous improvement and ensuring that the system meets the evolving needs of its users.

#### 2.3.1.11 Interfaces to Other Applications

- **Constraint**: The system must integrate with existing Hospital Management Systems (HMS) and Electronic Health Records (EHR) systems.
- **Rationale**: Integration with existing healthcare infrastructure is necessary to provide a comprehensive view of patient care and operational status.

#### 2.3.1.12 Interfaces to Hardware

- **Constraint**: The system must communicate with medical ventilators via secure IoT protocols (e.g., MQTT, CoAP).
- **Rationale**: Secure communication with ventilators is essential to ensure data integrity and patient safety.

### 2.3.2 Design UI/UX

#### 2.3.2.1 Design Consistency

- **Constraint**: The design must maintain consistency in color schemes, typography, and layout across all user interfaces.
- **Rationale**: Consistency in design enhances user experience and makes the system more intuitive and easier to navigate.

#### 2.3.2.2 Visual Hierarchy

- **Constraint**: The design must use visual hierarchy to guide users' attention to the most important elements on the screen.
- **Rationale**: Visual hierarchy helps users quickly find the information they need and complete tasks efficiently.

#### 2.3.2.3 Minimalist Design

- **Constraint**: The design must follow a minimalist approach, avoiding clutter and unnecessary elements.
- **Rationale**: A minimalist design reduces cognitive load and makes the system easier to use, especially in high-stress healthcare environments.

#### 2.3.2.4 Accessibility Features

- **Constraint**: The design must include accessibility features such as high contrast modes, screen reader support, and keyboard navigation.
- **Rationale**: Accessibility features ensure that the system can be used by individuals with disabilities, enhancing inclusivity and usability.

#### 2.3.2.5 User-Centered Design

- **Constraint**: The design must be user-centered, incorporating feedback from healthcare providers and other users throughout the design process.
- **Rationale**: User-centered design ensures that the system meets the needs and expectations of its users, improving adoption and usability.

### 2.3.3 Database Management System (DBMS)

#### 2.3.3.1 Data Integrity

- **Constraint**: The DBMS must ensure data integrity through the use of constraints, triggers, and validation checks.
- **Rationale**: Data integrity is critical to ensure the accuracy and reliability of patient and ventilator data.

#### 2.3.3.2 Data Security

- **Constraint**: The DBMS must implement robust security measures, including encryption, access control, and audit logging.
- **Rationale**: Data security is essential to protect sensitive patient data and ensure compliance with healthcare regulations.

#### 2.3.3.3 Scalability

- **Constraint**: The DBMS must be scalable to handle increasing volumes of data and concurrent user requests.
- **Rationale**: Scalability ensures that the system can grow with the needs of the healthcare organization without performance degradation.

#### 2.3.3.4 Backup and Recovery

- **Constraint**: The DBMS must support regular data backups and provide mechanisms for data recovery in case of failure.
- **Rationale**: Backup and recovery are essential to ensure data availability and integrity in the event of a system failure.

#### 2.3.3.5 Performance Optimization

- **Constraint**: The DBMS must be optimized for performance, including indexing, query optimization, and caching.
- **Rationale**: Performance optimization ensures that the system can handle real-time data and user interactions without delays.

### 2.3.4 Data Storage

#### 2.3.4.1 Data Encryption

- **Constraint**: All data stored in the database must be encrypted using industry-standard encryption algorithms.
- **Rationale**: Data encryption protects sensitive patient data from unauthorized access and ensures compliance with healthcare regulations.

#### 2.3.4.2 Data Redundancy

- **Constraint**: The system must implement data redundancy through replication and backup mechanisms.
- **Rationale**: Data redundancy ensures data availability and integrity in the event of a system failure.

#### 2.3.4.3 Data Partitioning

- **Constraint**: The system must use data partitioning techniques to improve query performance and manage large datasets.
- **Rationale**: Data partitioning enhances performance and scalability by distributing data across multiple storage devices.

#### 2.3.4.4 Data Archiving

- **Constraint**: The system must support data archiving for long-term storage of historical data.
- **Rationale**: Data archiving ensures that historical data is preserved for future analysis and compliance purposes.

### 2.3.5 Live Monitoring

#### 2.3.5.1 Real-Time Data Processing

- **Constraint**: The system must process real-time data from ventilators within 500 milliseconds.
- **Rationale**: Real-time data processing is critical for monitoring patient health and ventilator performance, ensuring timely alerts and responses.

#### 2.3.5.2 Data Synchronization

- **Constraint**: The system must ensure data synchronization between the backend server and user interfaces.
- **Rationale**: Data synchronization ensures that users have access to the most up-to-date information, enhancing the accuracy and reliability of live monitoring.

#### 2.3.5.3 Fault Tolerance

- **Constraint**: The live monitoring system must be fault-tolerant, ensuring continuous operation in the event of component failures.
- **Rationale**: Fault tolerance is essential to maintain continuous monitoring and ensure patient safety in critical healthcare environments.

#### 2.3.5.4 Load Balancing

- **Constraint**: The live monitoring system must implement load balancing to distribute incoming requests across multiple servers.
- **Rationale**: Load balancing ensures that the system can handle high volumes of real-time data and user requests without performance degradation.

#### 2.3.5.5 Redundancy

- **Constraint**: The live monitoring system must implement redundancy through backup servers and failover mechanisms.
- **Rationale**: Redundancy ensures continuous operation and data availability in the event of a system failure.

### 2.3.6 Standards Compliance

#### 2.3.6.1 Regulatory Compliance

- **Constraint**: The system must comply with healthcare regulations such as HIPAA (Health Insurance Portability and Accountability Act) and GDPR (General Data Protection Regulation).
- **Rationale**: Compliance with regulatory standards is necessary to ensure legal and ethical handling of patient data.

#### 2.3.6.2 Data Standards

- **Constraint**: The system must adhere to standard data formats and naming conventions.
- **Rationale**: Standard data formats and naming conventions ensure consistency and interoperability with other systems.

#### 2.3.7 Constraints Around Implementation

**2.3.7.1 Modularity**

- **Constraint**: The system must be designed with modularity to facilitate ease of maintenance and updates.
- **Rationale**: Modular design allows for easier updates, bug fixes, and enhancements, reducing the overall cost of maintenance.

**2.3.7.2 Reusability**

- **Constraint**: The system must use reusable components and code to reduce development time and cost.
- **Rationale**: Reusable components and code reduce redundancy and facilitate faster development and deployment of new features.

**2.3.7.3 Portability**

- **Constraint**: The system must be portable across different operating systems and platforms.
- **Rationale**: Portability ensures that the software can be deployed on various platforms without significant modifications.

**2.3.7.4 Scalability**

- **Constraint**: The system must be scalable to support a growing number of ventilators and users.
- **Rationale**: Scalability ensures that the system can handle increasing loads without performance degradation.

### 2.4 User Characteristics

This section identifies the various user classes that are anticipated to use JeevanConnect. User classes are differentiated based on frequency of use, subset of product functions used, technical expertise, security or privilege levels. The pertinent characteristics of each user class are described, and the most important user classes for the product are distinguished from those who are less important to satisfy.

#### 2.4.1 Healthcare Providers

**Characteristics**:

- **Frequency of Use**: High
- **Functions Used**: Real-time monitoring, alerts, patient management, ventilation sessions, live monitoring
- **Technical Expertise**: Moderate to high (familiar with medical devices and basic IT skills)
- **Security/Privilege Levels**: Medium (access to patient data and ventilator settings)

**Importance**: High

- **Rationale**: Healthcare providers are the primary users of the system, responsible for monitoring patients and ventilators. Their satisfaction and ease of use are critical to the system's success.

#### 2.4.2 Workspace Administrators

**Characteristics**:

- **Frequency of Use**: Moderate to high
- **Functions Used**: User management, workspace management, ventilator management, patient management, alerts, notifications, data analytics
- **Technical Expertise**: High (familiar with IT systems and management)
- **Security/Privilege Levels**: High (full access to all system functionalities)

**Importance**: High

- **Rationale**: Workspace administrators are responsible for managing the system, ensuring data integrity, and configuring settings. Their role is crucial for the system's proper functioning and compliance with regulations.

#### 2.4.3 Maintenance Personnel

**Characteristics**:

- **Frequency of Use**: Moderate
- **Functions Used**: Ventilator management, service requests, maintenance schedules, performance monitoring
- **Technical Expertise**: High (familiar with medical devices and maintenance procedures)
- **Security/Privilege Levels**: Medium (access to ventilator settings and maintenance data)

**Importance**: Medium

- **Rationale**: Maintenance personnel are responsible for ensuring the proper functioning of ventilators. Their role is important but less frequent compared to healthcare providers and administrators.

#### 2.4.4 Department Administrators

**Characteristics**:

- **Frequency of Use**: Moderate
- **Functions Used**: Department management, user assignment, resource management
- **Technical Expertise**: Moderate (familiar with basic IT skills and departmental operations)
- **Security/Privilege Levels**: Medium (access to department-specific data and functionalities)

**Importance**: Medium

- **Rationale**: Department administrators manage specific departments within the workspace. Their role is important for departmental operations but less critical compared to healthcare providers and workspace administrators.

#### 2.4.5 Temporary Visitors

**Characteristics**:

- **Frequency of Use**: Low
- **Functions Used**: Limited access to basic information and resources
- **Technical Expertise**: Low (basic IT skills)
- **Security/Privilege Levels**: Low (limited access to system functionalities)

**Importance**: Low

- **Rationale**: Temporary visitors have limited access and use of the system. Their role is less critical compared to other user classes.

### 2.5 Assumptions and Dependencies

This section lists the assumed factors and dependencies that could affect the requirements stated in the Software Requirements Specification (SRS). These assumptions and dependencies are critical to the project's success and must be carefully considered during the development and implementation phases.

#### 2.5.1 Assumptions

**2.5.1.1 Third-Party Components**

- **Assumption**: The project will use third-party components such as MQTT brokers, CoAP libraries, and secure storage solutions.
- **Impact**: If these components are not available or do not meet the required standards, the project may face delays or need to develop alternative solutions.

**2.5.1.2 Development and Operating Environment**

- **Assumption**: The development and operating environment will support the required technologies (e.g., Flutter, Python Django, PostgreSQL).
- **Impact**: If the environment does not support these technologies, the project may face compatibility issues or require additional setup and configuration.

**2.5.1.3 User Expertise**

- **Assumption**: Users will have the necessary technical expertise to use the system effectively.
- **Impact**: If users lack the required technical expertise, the system may not be adopted as expected, leading to reduced effectiveness and user satisfaction.

**2.5.1.4 Regulatory Compliance**

- **Assumption**: The system will comply with healthcare regulations such as HIPAA and GDPR.
- **Impact**: If the system does not comply with these regulations, it may face legal and operational challenges, leading to potential penalties and loss of trust.

**2.5.1.5 Network Availability**

- **Assumption**: Users will have access to a stable internet connection for real-time monitoring and remote configuration.
- **Impact**: If the internet connection is unstable or unavailable, the system's real-time capabilities may be compromised, affecting patient monitoring and management.

#### 2.5.2 Dependencies

**2.5.2.1 Reuse of Software Components**

- **Dependency**: The project will reuse software components from other projects, such as authentication modules and data encryption libraries.
- **Impact**: If these components are not available or require significant modifications, the project may face delays or need to develop alternative solutions.

**2.5.2.2 Integration with External Systems**

- **Dependency**: The system will integrate with external systems such as Hospital Management Systems (HMS) and Electronic Health Records (EHR).
- **Impact**: If these external systems are not available or do not provide the required interfaces, the project may face integration challenges, affecting data synchronization and overall functionality.

**2.5.2.3 Regulatory Approval**

- **Dependency**: The system will require regulatory approval before deployment.
- **Impact**: If regulatory approval is delayed or denied, the project may face significant delays or need to make substantial changes to meet regulatory requirements.

**2.5.2.4 User Training**

- **Dependency**: Users will receive adequate training to use the system effectively.
- **Impact**: If users do not receive proper training, they may struggle to use the system, leading to reduced adoption and effectiveness.

### 2.6 Apportioning of Requirements

This section apportions the software requirements to software elements. For requirements that will require implementation over multiple software elements or when allocation to a software element is initially undefined, this is stated. A cross-reference table by function and software element is provided to summarize the apportioning. Additionally, requirements that may be delayed until future versions of the system are identified.

#### 2.6.1 Apportioning of Requirements to Software Elements

| Requirement ID | Function                          | Software Element                                  |
| -------------- | --------------------------------- | ------------------------------------------------- |
| FR-001         | User Account Creation             | Mobile Application, Backend Server                |
| FR-002         | Workspace Invitation and Approval | Web Interface, Backend Server                     |
| FR-003         | Role-Based Access Control         | Backend Server, Database                          |
| FR-004         | Workspace Creation                | Web Interface, Backend Server                     |
| FR-005         | Department Management             | Web Interface, Backend Server                     |
| FR-006         | User Assignment to Departments    | Web Interface, Backend Server                     |
| FR-007         | Ventilator Registration           | Web Interface, Backend Server                     |
| FR-008         | Ventilator Monitoring             | Mobile Application, Web Interface, Backend Server |
| FR-009         | Ventilator Configuration          | Web Interface, Backend Server                     |
| FR-010         | Patient Registration              | Web Interface, Backend Server                     |
| FR-011         | Patient Monitoring                | Mobile Application, Web Interface, Backend Server |
| FR-012         | Patient Treatment Plan            | Web Interface, Backend Server                     |
| FR-013         | Alert Generation                  | Backend Server                                    |
| FR-014         | Notification Delivery             | Backend Server                                    |
| FR-015         | Data Collection                   | Backend Server, Database                          |
| FR-016         | Data Analysis                     | Backend Server                                    |
| FR-017         | Reporting                         | Backend Server                                    |
| FR-018         | Ventilation Session Recording     | Backend Server, Database                          |
| FR-019         | Ventilation Session Analysis      | Backend Server                                    |
| FR-020         | Service Request Creation          | Web Interface, Backend Server                     |
| FR-021         | Service Request Tracking          | Web Interface, Backend Server                     |
| FR-022         | Resource Upload                   | Web Interface, Backend Server                     |
| FR-023         | Resource Access Control           | Backend Server                                    |
| FR-024         | In-App Messaging                  | Mobile Application, Backend Server                |
| FR-025         | Notification Preferences          | Mobile Application, Backend Server                |
| FR-026         | Data Backup                       | Backend Server                                    |
| FR-027         | Data Recovery                     | Backend Server                                    |
| FR-028         | Multi-Factor Authentication       | Backend Server                                    |
| FR-029         | Audit Logging                     | Backend Server, Database                          |
| FR-030         | Performance Metrics Collection    | Backend Server, Database                          |
| FR-031         | Performance Analysis              | Backend Server                                    |
| FR-032         | Health Metrics Collection         | Backend Server, Database                          |
| FR-033         | Health Analysis                   | Backend Server                                    |
| FR-034         | Maintenance Schedule Creation     | Web Interface, Backend Server                     |
| FR-035         | Maintenance Reminders             | Backend Server                                    |
| FR-036         | Feedback Submission               | Web Interface, Backend Server                     |
| FR-037         | Feedback Analysis                 | Backend Server                                    |
| FR-038         | Inventory Tracking                | Backend Server, Database                          |
| FR-039         | Inventory Alerts                  | Backend Server                                    |
| FR-040         | Usage Data Collection             | Backend Server, Database                          |
| FR-041         | Usage Analysis                    | Backend Server                                    |
| FR-042         | Configuration Backup              | Web Interface, Backend Server                     |
| FR-043         | Configuration Restoration         | Web Interface, Backend Server                     |
| FR-044         | Security Audits                   | Backend Server                                    |
| FR-045         | Security Alerts                   | Backend Server                                    |
| FR-046         | Firmware Updates                  | Web Interface, Backend Server                     |
| FR-047         | Firmware Rollback                 | Web Interface, Backend Server                     |
| FR-048         | Data Encryption                   | Backend Server, Database                          |
| FR-049         | Data Access Control               | Backend Server                                    |
| FR-050         | Compliance Reporting              | Backend Server                                    |

#### 2.6.2 Requirements for Future Versions

| Requirement ID | Function                          | Reason for Delay                                       |
| -------------- | --------------------------------- | ------------------------------------------------------ |
| FR-051         | Advanced Data Analytics           | Requires additional research and development           |
| FR-052         | Predictive Maintenance            | Requires integration with machine learning models      |
| FR-053         | Customizable Dashboards           | Requires user interface enhancements                   |
| FR-054         | Multi-Language Support            | Requires internationalization and localization efforts |
| FR-055         | Integration with Wearable Devices | Requires development of new interfaces and protocols   |

## 3. Requirements

### 3.1 External Interfaces

#### 3.1.1 Software Interfaces

**3.1.1.1 Mobile App Interface**

**Name of Item**: Mobile App Interface

**Source/Destination**: Users (Doctors, Nurses, Medical Practitioners)

**Logical Characteristics**:

- **Screen Formats/Organization**: The mobile app will follow a responsive design with a navigation bar at the bottom for easy access to different sections (Dashboard, Alerts, Settings, Profile).
- **GUI Standards**: The app will adhere to Material Design guidelines for Android and Human Interface Guidelines for iOS.
- **Screen Layout Constraints**: Each screen will have a maximum of 10 primary actions to avoid clutter.
- **Standard Buttons and Functions**: Every screen will include a "Help" button, a "Back" button, and a "Home" button whenever applicable.
- **Keyboard Shortcuts**: The app will support swipe gestures for navigation (e.g., swipe left/right to navigate between screens).
- **Error Message Display Standards**: Error messages will be displayed in a modal dialog with a clear "OK" button for acknowledgment.

**3.1.1.2 Web Interface for Users**

**Name of Item**: Web Interface for Users

**Source/Destination**: Users (Doctors, Nurses, Medical Practitioners)

**Logical Characteristics**:

- **Screen Formats/Organization**: The web interface will be a responsive design with a sidebar navigation for easy access to different sections (Dashboard, Alerts, Settings, Profile).
- **GUI Standards**: The web interface will follow Bootstrap 5 guidelines for a consistent look and feel across different browsers.
- **Screen Layout Constraints**: Each screen will have a maximum of 10 primary actions to avoid clutter.
- **Standard Buttons and Functions**: Every screen will include a "Help" button, a "Back" button, and a "Home" button whenever applicable.
- **Keyboard Shortcuts**: The web interface will support keyboard shortcuts (e.g., Ctrl+H for Home, Ctrl+B for Back).
- **Error Message Display Standards**: Error messages will be displayed in a modal dialog with a clear "OK" button for acknowledgment.

**3.1.1.3 Web Interface for Admins**

**Name of Item**: Web Interface for Admins

**Source/Destination**: Administrators (IT Staff, Maintenance Personnel)

**Logical Characteristics**:

- **Screen Formats/Organization**: The web interface will be a responsive design with a sidebar navigation for easy access to different sections (Dashboard, Ventilator Management, User Management, Settings, Profile).
- **GUI Standards**: The web interface will follow Bootstrap 5 guidelines for a consistent look and feel across different browsers.
- **Screen Layout Constraints**: Each screen will have a maximum of 15 primary actions to accommodate additional administrative functions.
- **Standard Buttons and Functions**: Every screen will include a "Help" button, a "Back" button, and a "Home" button whenever applicable.
- **Keyboard Shortcuts**: The web interface will support keyboard shortcuts (e.g., Ctrl+H for Home, Ctrl+B for Back).
- **Error Message Display Standards**: Error messages will be displayed in a modal dialog with a clear "OK" button for acknowledgment.

**3.1.1.4 API Interface for HMS Integration**

**Name of Item**: API Interface for HMS Integration

**Source/Destination**: Hospital Management System (HMS)

**Logical Characteristics**:

- **Data Formats**: The API will use JSON for data exchange.
- **Command Formats**: RESTful API endpoints will be used for CRUD operations.
- **End Messages**: The API will return standard HTTP status codes (e.g., 200 for success, 400 for bad request, 500 for server error) along with a JSON response body containing details of the operation.

#### 3.1.2 User Interface Details

**3.1.2.1 Splash Screen**

**Name of Item**: Splash Screen

**Logical Characteristics**:

- **Content**: Displays the app logo and name.
- **Duration**: The splash screen will be displayed for 3 seconds before transitioning to the opening screen.

**3.1.2.2 Opening Screen**

**Name of Item**: Opening Screen

**Logical Characteristics**:

- **Content**: Two buttons - "Sign Up" and "Log In".
- **Navigation**: Clicking "Sign Up" navigates to the Sign Up screen. Clicking "Log In" navigates to the Log In screen.

**3.1.2.3 Log In Screen**

**Name of Item**: Log In Screen

**Logical Characteristics**:

- **Content**: Input fields for "Email" and "Password".
- **Validation**: Email must be in a valid format. Password must be at least 8 characters long.
- **Navigation**: Successful login navigates to the Main Screen. Unsuccessful login displays an error message.

**3.1.2.4 Sign Up Screen**

**Name of Item**: Sign Up Screen

**Logical Characteristics**:

- **Content**: Input fields for "First Name", "Last Name", "Email", "Password", and "Doctor Register ID".
- **Validation**: All fields are required. Email must be in a valid format. Password must be at least 8 characters long. Doctor Register ID must be unique.
- **OTP Verification**: After filling out the form, an OTP will be sent to the provided email for account activation.
- **Navigation**: Successful sign-up and OTP verification navigates to the Main Screen. Unsuccessful sign-up displays an error message.

**3.1.2.5 Main Screen**

**Name of Item**: Main Screen

**Logical Characteristics**:

- **Navigation Bar**: Contains "Workspaces", "Resources", "Messages", and "Settings".
- **Content**: Displays the main dashboard with quick access to different sections.

**3.1.2.6 Resources Screen**

**Name of Item**: Resources Screen

**Logical Characteristics**:

- **Content**: Sections for "Blogs", "Tutorials", "Videos", and "Details about Ventilation and Ventilators".
- **Navigation**: Clicking on any section navigates to the respective content.

**3.1.2.7 Messages Screen**

**Name of Item**: Messages Screen

**Logical Characteristics**:

- **Content**: In-app messaging interface for communication between registered users.
- **Navigation**: Clicking on a user opens a chat window.

**3.1.2.8 Settings Screen**

**Name of Item**: Settings Screen

**Logical Characteristics**:

- **Content**: App settings such as profile management, notification preferences, and account settings.
- **Navigation**: Clicking on any setting navigates to the respective configuration screen.

**3.1.2.9 Workspaces Screen**

**Name of Item**: Workspaces Screen

**Logical Characteristics**:

- **Content**: List of workspaces (hospitals) in which the user is a member or admin.
- **Navigation**: Clicking on a workspace navigates to the Workspace Screen.

**3.1.2.10 Workspace Screen**

**Name of Item**: Workspace Screen

**Logical Characteristics**:

- **Navigation Bar**: Contains "Back", "Workspace Dashboard", "Devices", "Patients", "Members", and "Workspace Settings".
- **Content**: Displays details specific to the selected workspace.
- **Navigation**: Clicking on any section navigates to the respective content.

**3.1.2.11 Workspace Dashboard Screen**

**Name of Item**: Workspace Dashboard Screen

**Logical Characteristics**:

- **Content**:
  - **Analytics**: Graphical representation of key metrics.
  - **Number of Ventilators**: Breakdown by status (active, idle, under service).
  - **Patients Count**: Total number of patients in the workspace.
  - **Number of Patients Ventilated**: Count of patients currently on ventilators.
  - **Weaning Ratio**: Ratio of patients being weaned off ventilators.
  - **Ventilator Performance Measurement**: Metrics to assess ventilator performance.
- **Navigation**: Clicking on any metric or section navigates to the respective detailed view.

**3.1.2.12 Devices Screen**

**Name of Item**: Devices Screen

**Logical Characteristics**:

- **Content**: List of ventilators in the workspace.
- **Navigation**: Clicking on a ventilator navigates to the Device Screen.

**3.1.2.13 Device Screen**

**Name of Item**: Device Screen

**Logical Characteristics**:

- **Navigation Bar**: Contains "Back", "Device Info", "Ventilation Sessions", "Service History".
- **Content**:
  - **Device Info**: Detailed information about the ventilator.
  - **Ventilation Sessions**: History of ventilation sessions.
  - **Service History**: Maintenance and service records.
- **Navigation**: Clicking on any section navigates to the respective detailed view.

**3.1.2.14 Patients Screen**

**Name of Item**: Patients Screen

**Logical Characteristics**:

- **Content**: List of patients in the workspace.
- **Navigation**: Clicking on a patient navigates to the Patient Screen.

**3.1.2.15 Patient Screen**

**Name of Item**: Patient Screen

**Logical Characteristics**:

- **Content**: Detailed information about the patient, including ventilation status, medical history, and treatment plan.
- **Navigation**: Clicking on any section navigates to the respective detailed view.

**3.1.2.16 Members Screen**

**Name of Item**: Members Screen

**Logical Characteristics**:

- **Content**: List of users in the workspace.
- **Navigation**: Clicking on a user navigates to the User Profile Screen.

**3.1.2.17 Workspace Settings Screen**

**Name of Item**: Workspace Settings Screen

**Logical Characteristics**:

- **Content**:
  - **Workspace Name**: Display and edit workspace name.
  - **Email and Verification Details**: Manage workspace email and verification status.
  - **User Permissions and Roles Management**: Assign and manage user roles (e.g., Admin, Member).
  - **Number of Departments**: Display and manage departments within the workspace.
  - **Delete Workspace**: Option to delete the workspace.
  - **Other Options**: Additional settings and configurations relevant to the workspace.
- **Navigation**: Clicking on any setting or option navigates to the respective configuration screen.

**3.1.2.18 Workspace Dashboard Screen**

**Name of Item**: Workspace Dashboard Screen

**Logical Characteristics**:

- **Content**:
  - **Analytics**: Graphical representation of key metrics.
  - **Number of Ventilators**: Breakdown by status (active, idle, under service).
  - **Patients Count**: Total number of patients in the workspace.
  - **Number of Patients Ventilated**: Count of patients currently on ventilators.
  - **Weaning Ratio**: Ratio of patients being weaned off ventilators.
  - **Ventilator Performance Measurement**: Metrics to assess ventilator performance.
- **Navigation**: Clicking on any metric or section navigates to the respective detailed view.

**3.1.2.19 Devices Screen**

**Name of Item**: Devices Screen

**Logical Characteristics**:

- **Content**: List of ventilators in the workspace.
- **Navigation**: Clicking on a ventilator navigates to the Device Screen.

**3.1.2.20 Device Screen**

**Name of Item**: Device Screen

**Logical Characteristics**:

- **Navigation Bar**: Contains "Back", "Device Info", "Ventilation Sessions", "Service History".
- **Content**:
  - **Device Info**: Detailed information about the ventilator.
  - **Ventilation Sessions**: History of ventilation sessions.
  - **Service History**: Maintenance and service records.
- **Navigation**: Clicking on any section navigates to the respective detailed view.

**3.1.2.21 Patients Screen**

**Name of Item**: Patients Screen

**Logical Characteristics**:

- **Content**: List of patients in the workspace.
- **Navigation**: Clicking on a patient navigates to the Patient Screen.

**3.1.2.22 Patient Screen**

**Name of Item**: Patient Screen

**Logical Characteristics**:

- **Content**: Detailed information about the patient, including ventilation status, medical history, and treatment plan.
- **Navigation**: Clicking on any section navigates to the respective detailed view.

**3.1.2.23 Members Screen**

**Name of Item**: Members Screen

**Logical Characteristics**:

- **Content**: List of users in the workspace.
- **Navigation**: Clicking on a user navigates to the User Profile Screen.

**3.1.2.24 Workspace Settings Screen**

**Name of Item**: Workspace Settings Screen

**Logical Characteristics**:

- **Content**:
  - **Workspace Name**: Display and edit workspace name.
  - **Email and Verification Details**: Manage workspace email and verification status.
  - **User Permissions and Roles Management**: Assign and manage user roles (e.g., Admin, Member).
  - **Number of Departments**: Display and manage departments within the workspace.
  - **Delete Workspace**: Option to delete the workspace.
  - **Other Options**: Additional settings and configurations relevant to the workspace.
- **Navigation**: Clicking on any setting or option navigates to the respective configuration screen.

**3.1.2.25 Device Screen**

**Name of Item**: Device Screen

**Logical Characteristics**:

- **Navigation Bar**: Contains "Back", "Device Info", "Ventilation Sessions", "Service History".
- **Content**:
  - **Device Info**: Detailed information about the ventilator.
  - **Ventilation Sessions**: History of ventilation sessions.
  - **Service History**: Maintenance and service records.
- **Navigation**: Clicking on any section navigates to the respective detailed view.

**3.1.2.26 Device Info Screen**

**Name of Item**: Device Info Screen

**Logical Characteristics**:

- **Content**:
  - **Device Details**:
    - **Serial Number**: Unique identifier for the device.
    - **Date**: Date of manufacture.
    - **Lot Number**: Batch number of the device.
    - **Model Number**: Model identifier.
    - **Manufacturer**: Name of the manufacturer.
    - **Current Location**: Physical location of the device within the workspace.
    - **Status**: Current operational status (active, idle, under service).
    - **Battery Information**:
      - **Status**: Current battery status (charging, discharging, full).
      - **Health**: Battery health percentage.
      - **Usage Graph**: Graphical representation of battery usage over time.
    - **Additional Device Information**:
      - **Software Version**: Current firmware version.
      - **Last Service Date**: Date of the last maintenance service.
      - **Next Service Due**: Date for the next scheduled service.
      - **Usage Hours**: Total operational hours.
      - **Error Logs**: List of recent error logs.
- **Navigation**: Clicking on any detail or section navigates to the respective detailed view.

**3.1.2.27 Ventilation Sessions Screen**

**Name of Item**: Ventilation Sessions Screen

**Logical Characteristics**:

- **Content**: List of ventilation sessions, including session start and end times, patient ID, and session status.
- **Navigation**: Clicking on a session navigates to the Session Page.

##### 3.1.2.16 Service Request Screen

**Name of Item**: Service Request Screen

**Logical Characteristics**:

- **Content**: List of service requests raised for the device, including request date, status, and assigned technician.
- **Navigation**: Clicking on a service request navigates to the Service Request Details Page.

**3.1.2.28 Service Request Details Page**

**Name of Item**: Service Request Details Page

**Logical Characteristics**:

- **Content**:
  - **Status**: Current status of the service request.
  - **Responses**: List of all updates and responses related to the service request.
  - **Text Message Feature**: Option to add queries or additional information to the service request.
- **Navigation**: Clicking on any response or update navigates to the respective detailed view.

**3.1.2.29 Session Page**

**Name of Item**: Session Page

**Logical Characteristics**:

- **Content**:
  - **Detailed Overview**: Comprehensive details of the ventilation session.
  - **Mode Parameters**: Settings and parameters used during the session.
  - **Trend Graphs**: Graphical representation of key metrics over the session duration.
  - **Active Session**: Indicator if the session is currently active.
  - **View Live Monitoring**: Option to view live monitoring data if the session is active.
- **Navigation**: Clicking on "View Live Monitoring" navigates to the Live Monitoring Screen.

**3.1.2.30 Live Monitoring Screen**

**Name of Item**: Live Monitoring Screen

**Logical Characteristics**:

- **Content**:
  - **Live Monitoring Graph**: Real-time graphical representation of ventilator parameters.
  - **Parameters**: Display of current ventilator settings and status.
  - **View-Only**: The cloud platform provides read-only access; no control over the ventilator is allowed.
- **Navigation**: Clicking on any parameter or graph detail navigates to the respective detailed view.

```mermaid
graph TD
    A[Splash Screen] --> B[Opening Screen]
    B --> C[Sign Up Screen]
    B --> D[Log In Screen]
    C --> E[OTP Verification Screen]
    E --> F[Main Screen]
    D --> F[Main Screen]
    F --> G[Workspaces Screen]
    F --> H[Resources Screen]
    F --> I[Messages Screen]
    F --> J[Settings Screen]
    G --> K[Workspace Screen]
    K --> L[Workspace Dashboard Screen]
    K --> M[Devices Screen]
    K --> N[Patients Screen]
    K --> O[Members Screen]
    K --> P[Workspace Settings Screen]
    M --> Q[Device Screen]
    Q --> R[Device Info Screen]
    Q --> S[Ventilation Sessions Screen]
    Q --> T[Service Request Screen]
    S --> U[Session Page]
    U --> V[Live Monitoring Screen]
    T --> W[Service Request Details Page]
    N --> X[Patient Screen]
    O --> Y[User Profile Screen]
    P --> Z[Workspace Settings Screen]
```

<svg aria-roledescription="flowchart-v2" role="graphics-document document" viewBox="4 4 1209.1937255859375 1118" style="max-width: 1209.1937255859375px;" class="flowchart" xmlns="http://www.w3.org/2000/svg" width="100%" id="export-svg"><style xmlns="http://www.w3.org/1999/xhtml">@import url("https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.0/css/all.min.css"); p {margin: 0;}</style><style>#export-svg{font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:14px;fill:#333;}#export-svg .error-icon{fill:#ffffff;}#export-svg .error-text{fill:#000000;stroke:#000000;}#export-svg .edge-thickness-normal{stroke-width:1px;}#export-svg .edge-thickness-thick{stroke-width:3.5px;}#export-svg .edge-pattern-solid{stroke-dasharray:0;}#export-svg .edge-thickness-invisible{stroke-width:0;fill:none;}#export-svg .edge-pattern-dashed{stroke-dasharray:3;}#export-svg .edge-pattern-dotted{stroke-dasharray:2;}#export-svg .marker{fill:#000000;stroke:#000000;}#export-svg .marker.cross{stroke:#000000;}#export-svg svg{font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:14px;}#export-svg p{margin:0;}#export-svg .label{font-family:"trebuchet ms",verdana,arial,sans-serif;color:#333;}#export-svg .cluster-label text{fill:#000000;}#export-svg .cluster-label span{color:#000000;}#export-svg .cluster-label span p{background-color:transparent;}#export-svg .label text,#export-svg span{fill:#333;color:#333;}#export-svg .node rect,#export-svg .node circle,#export-svg .node ellipse,#export-svg .node polygon,#export-svg .node path{fill:#ffffff;stroke:#000000;stroke-width:1px;}#export-svg .rough-node .label text,#export-svg .node .label text,#export-svg .image-shape .label,#export-svg .icon-shape .label{text-anchor:middle;}#export-svg .node .katex path{fill:#000;stroke:#000;stroke-width:1px;}#export-svg .rough-node .label,#export-svg .node .label,#export-svg .image-shape .label,#export-svg .icon-shape .label{text-align:center;}#export-svg .node.clickable{cursor:pointer;}#export-svg .root .anchor path{fill:#000000!important;stroke-width:0;stroke:#000000;}#export-svg .arrowheadPath{fill:#000000;}#export-svg .edgePath .path{stroke:#000000;stroke-width:2.0px;}#export-svg .flowchart-link{stroke:#000000;fill:none;}#export-svg .edgeLabel{background-color:hsl(-120, 0%, 80%);text-align:center;}#export-svg .edgeLabel p{background-color:hsl(-120, 0%, 80%);}#export-svg .edgeLabel rect{opacity:0.5;background-color:hsl(-120, 0%, 80%);fill:hsl(-120, 0%, 80%);}#export-svg .labelBkg{background-color:rgba(204, 204, 204, 0.5);}#export-svg .cluster rect{fill:#ffffff;stroke:hsl(0, 0%, 90%);stroke-width:1px;}#export-svg .cluster text{fill:#000000;}#export-svg .cluster span{color:#000000;}#export-svg div.mermaidTooltip{position:absolute;text-align:center;max-width:200px;padding:2px;font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:12px;background:#ffffff;border:1px solid hsl(0, 0%, 90%);border-radius:2px;pointer-events:none;z-index:100;}#export-svg .flowchartTitleText{text-anchor:middle;font-size:18px;fill:#333;}#export-svg rect.text{fill:none;stroke-width:0;}#export-svg .icon-shape,#export-svg .image-shape{background-color:hsl(-120, 0%, 80%);text-align:center;}#export-svg .icon-shape p,#export-svg .image-shape p{background-color:hsl(-120, 0%, 80%);padding:2px;}#export-svg .icon-shape rect,#export-svg .image-shape rect{opacity:0.5;background-color:hsl(-120, 0%, 80%);fill:hsl(-120, 0%, 80%);}#export-svg .node .neo-node{stroke:#000000;}#export-svg [data-look="neo"].node rect,#export-svg [data-look="neo"].cluster rect,#export-svg [data-look="neo"].node polygon{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node rect,#export-svg [data-look="neo"].node polygon,#export-svg [data-look="neo"].node path{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node .neo-line path{stroke:hsl(0, 0%, 70%);filter:none;}#export-svg [data-look="neo"].node circle{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node circle .state-start{fill:#000000;}#export-svg [data-look="neo"].statediagram-cluster rect{fill:#ffffff;stroke:url(#export-svg-gradient);stroke-width:1px;}#export-svg [data-look="neo"].icon-shape .icon{fill:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].icon-shape .icon-neo path{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg :root{--mermaid-font-family:"trebuchet ms",verdana,arial,sans-serif;}</style><g><marker orient="auto" markerHeight="8" markerWidth="8" markerUnits="userSpaceOnUse" refY="5" refX="5" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-pointEnd"><path style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 0 0 L 10 5 L 0 10 z"/></marker><marker orient="auto" markerHeight="8" markerWidth="8" markerUnits="userSpaceOnUse" refY="5" refX="4.5" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-pointStart"><path style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 0 5 L 10 10 L 10 0 z"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5" refX="11" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-circleEnd"><circle style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" r="5" cy="5" cx="5"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5" refX="-1" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-circleStart"><circle style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" r="5" cy="5" cx="5"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5.2" refX="12" viewBox="0 0 11 11" class="marker cross flowchart-v2" id="export-svg_flowchart-v2-crossEnd"><path style="stroke-width: 2; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 1,1 l 9,9 M 10,1 l -9,9"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5.2" refX="-1" viewBox="0 0 11 11" class="marker cross flowchart-v2" id="export-svg_flowchart-v2-crossStart"><path style="stroke-width: 2; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 1,1 l 9,9 M 10,1 l -9,9"/></marker></g><linearGradient y2="0%" x2="100%" y1="0%" x1="0%" gradientUnits="objectBoundingBox" id="export-svg-gradient"><stop stop-opacity="1" stop-color="#0042eb" offset="0%"/><stop stop-opacity="1" stop-color="#eb0042" offset="100%"/></linearGradient><g class="subgraphs"/><g class="nodes"><g transform="translate(945.963737487793, 37.5)" data-look="classic" data-et="node" data-node="true" data-id="A" id="flowchart-A-1068" class="node default"><rect stroke="url(#gradient)" height="51" width="151.0625" y="-25.5" x="-75.53125" data-id="A" style="" class="basic label-container"/><g transform="translate(-45.53125, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="91.0625"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Splash Screen</p></span></div></foreignObject></g></g><g transform="translate(945.963737487793, 123.5)" data-look="classic" data-et="node" data-node="true" data-id="B" id="flowchart-B-1069" class="node default"><rect stroke="url(#gradient)" height="51" width="161.1875" y="-25.5" x="-80.59375" data-id="B" style="" class="basic label-container"/><g transform="translate(-50.59375, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="101.1875"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Opening Screen</p></span></div></foreignObject></g></g><g transform="translate(972.8283208211263, 209.5)" data-look="classic" data-et="node" data-node="true" data-id="C" id="flowchart-C-1071" class="node default"><rect stroke="url(#gradient)" height="51" width="158.0625" y="-25.5" x="-79.03125" data-id="C" style="" class="basic label-container"/><g transform="translate(-49.03125, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="98.0625"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Sign Up Screen</p></span></div></foreignObject></g></g><g transform="translate(759.6658223470051, 295.5)" data-look="classic" data-et="node" data-node="true" data-id="D" id="flowchart-D-1073" class="node default"><rect stroke="url(#gradient)" height="51" width="147.1750030517578" y="-25.5" x="-73.5875015258789" data-id="D" style="" class="basic label-container"/><g transform="translate(-43.587501525878906, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="87.17500305175781"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Log In Screen</p></span></div></foreignObject></g></g><g transform="translate(972.8283208211263, 295.5)" data-look="classic" data-et="node" data-node="true" data-id="E" id="flowchart-E-1075" class="node default"><rect stroke="url(#gradient)" height="51" width="209.15000915527344" y="-25.5" x="-104.57500457763672" data-id="E" style="" class="basic label-container"/><g transform="translate(-74.57500457763672, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="149.15000915527344"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>OTP Verification Screen</p></span></div></foreignObject></g></g><g transform="translate(949.7283198038737, 381.5)" data-look="classic" data-et="node" data-node="true" data-id="F" id="flowchart-F-1077" class="node default"><rect stroke="url(#gradient)" height="51" width="138.5999984741211" y="-25.5" x="-69.29999923706055" data-id="F" style="" class="basic label-container"/><g transform="translate(-39.29999923706055, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="78.5999984741211"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Main Screen</p></span></div></foreignObject></g></g><g transform="translate(991.3083216349283, 502.5)" data-look="classic" data-et="node" data-node="true" data-id="G" id="flowchart-G-1081" class="node default"><rect stroke="url(#gradient)" height="51" width="185.0250015258789" y="-25.5" x="-92.51250076293945" data-id="G" style="" class="basic label-container"/><g transform="translate(-62.51250076293945, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="125.0250015258789"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Workspaces Screen</p></span></div></foreignObject></g></g><g transform="translate(776.2083231608074, 502.5)" data-look="classic" data-et="node" data-node="true" data-id="H" id="flowchart-H-1083" class="node default"><rect stroke="url(#gradient)" height="51" width="175.1750030517578" y="-25.5" x="-87.5875015258789" data-id="H" style="" class="basic label-container"/><g transform="translate(-57.587501525878906, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="115.17500305175781"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Resources Screen</p></span></div></foreignObject></g></g><g transform="translate(373.7520777384441, 502.5)" data-look="classic" data-et="node" data-node="true" data-id="I" id="flowchart-I-1085" class="node default"><rect stroke="url(#gradient)" height="51" width="172.0625" y="-25.5" x="-86.03125" data-id="I" style="" class="basic label-container"/><g transform="translate(-56.03125, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="112.0625"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Messages Screen</p></span></div></foreignObject></g></g><g transform="translate(574.2020746866863, 502.5)" data-look="classic" data-et="node" data-node="true" data-id="J" id="flowchart-J-1087" class="node default"><rect stroke="url(#gradient)" height="51" width="158.8375015258789" y="-25.5" x="-79.41875076293945" data-id="J" style="" class="basic label-container"/><g transform="translate(-49.41875076293945, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="98.8375015258789"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Settings Screen</p></span></div></foreignObject></g></g><g transform="translate(991.3083216349283, 588.5)" data-look="classic" data-et="node" data-node="true" data-id="K" id="flowchart-K-1089" class="node default"><rect stroke="url(#gradient)" height="51" width="178.0250015258789" y="-25.5" x="-89.01250076293945" data-id="K" style="" class="basic label-container"/><g transform="translate(-59.01250076293945, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="118.0250015258789"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Workspace Screen</p></span></div></foreignObject></g></g><g transform="translate(543.9249877929688, 727)" data-look="classic" data-et="node" data-node="true" data-id="L" id="flowchart-L-1091" class="node default"><rect stroke="url(#gradient)" height="51" width="250.40000915527344" y="-25.5" x="-125.20000457763672" data-id="L" style="" class="basic label-container"/><g transform="translate(-95.20000457763672, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="190.40000915527344"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Workspace Dashboard Screen</p></span></div></foreignObject></g></g><g transform="translate(1050.6499862670898, 727)" data-look="classic" data-et="node" data-node="true" data-id="M" id="flowchart-M-1093" class="node default"><rect stroke="url(#gradient)" height="51" width="158.0500030517578" y="-25.5" x="-79.0250015258789" data-id="M" style="" class="basic label-container"/><g transform="translate(-49.025001525878906, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="98.05000305175781"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Devices Screen</p></span></div></foreignObject></g></g><g transform="translate(304.3062438964844, 727)" data-look="classic" data-et="node" data-node="true" data-id="N" id="flowchart-N-1095" class="node default"><rect stroke="url(#gradient)" height="51" width="158.8375015258789" y="-25.5" x="-79.41875076293945" data-id="N" style="" class="basic label-container"/><g transform="translate(-49.41875076293945, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="98.8375015258789"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Patients Screen</p></span></div></foreignObject></g></g><g transform="translate(102.6937484741211, 727)" data-look="classic" data-et="node" data-node="true" data-id="O" id="flowchart-O-1097" class="node default"><rect stroke="url(#gradient)" height="51" width="166.5999984741211" y="-25.5" x="-83.29999923706055" data-id="O" style="" class="basic label-container"/><g transform="translate(-53.29999923706055, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="106.5999984741211"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Members Screen</p></span></div></foreignObject></g></g><g transform="translate(820.3749847412109, 727)" data-look="classic" data-et="node" data-node="true" data-id="P" id="flowchart-P-1099" class="node default"><rect stroke="url(#gradient)" height="51" width="232.5" y="-25.5" x="-116.25" data-id="P" style="" class="basic label-container"/><g transform="translate(-86.25, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="172.5"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Workspace Settings Screen</p></span></div></foreignObject></g></g><g transform="translate(1050.6499862670898, 813)" data-look="classic" data-et="node" data-node="true" data-id="Q" id="flowchart-Q-1101" class="node default"><rect stroke="url(#gradient)" height="51" width="151.0500030517578" y="-25.5" x="-75.5250015258789" data-id="Q" style="" class="basic label-container"/><g transform="translate(-45.525001525878906, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="91.05000305175781"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Device Screen</p></span></div></foreignObject></g></g><g transform="translate(601.5124778747559, 916.5)" data-look="classic" data-et="node" data-node="true" data-id="R" id="flowchart-R-1103" class="node default"><rect stroke="url(#gradient)" height="51" width="178.2874984741211" y="-25.5" x="-89.14374923706055" data-id="R" style="" class="basic label-container"/><g transform="translate(-59.14374923706055, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="118.2874984741211"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Device Info Screen</p></span></div></foreignObject></g></g><g transform="translate(1088.4124870300293, 916.5)" data-look="classic" data-et="node" data-node="true" data-id="S" id="flowchart-S-1105" class="node default"><rect stroke="url(#gradient)" height="51" width="233.5625" y="-25.5" x="-116.78125" data-id="S" style="" class="basic label-container"/><g transform="translate(-86.78125, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="173.5625"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Ventilation Sessions Screen</p></span></div></foreignObject></g></g><g transform="translate(831.1437339782715, 916.5)" data-look="classic" data-et="node" data-node="true" data-id="T" id="flowchart-T-1107" class="node default"><rect stroke="url(#gradient)" height="51" width="210.97500610351562" y="-25.5" x="-105.48750305175781" data-id="T" style="" class="basic label-container"/><g transform="translate(-75.48750305175781, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="150.97500610351562"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Service Request Screen</p></span></div></foreignObject></g></g><g transform="translate(1088.4124870300293, 1002.5)" data-look="classic" data-et="node" data-node="true" data-id="U" id="flowchart-U-1109" class="node default"><rect stroke="url(#gradient)" height="51" width="146.4000015258789" y="-25.5" x="-73.20000076293945" data-id="U" style="" class="basic label-container"/><g transform="translate(-43.20000076293945, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="86.4000015258789"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Session Page</p></span></div></foreignObject></g></g><g transform="translate(1088.4124870300293, 1088.5)" data-look="classic" data-et="node" data-node="true" data-id="V" id="flowchart-V-1111" class="node default"><rect stroke="url(#gradient)" height="51" width="203.1875" y="-25.5" x="-101.59375" data-id="V" style="" class="basic label-container"/><g transform="translate(-71.59375, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="143.1875"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Live Monitoring Screen</p></span></div></foreignObject></g></g><g transform="translate(831.1437339782715, 1002.5)" data-look="classic" data-et="node" data-node="true" data-id="W" id="flowchart-W-1113" class="node default"><rect stroke="url(#gradient)" height="51" width="245.9875030517578" y="-25.5" x="-122.9937515258789" data-id="W" style="" class="basic label-container"/><g transform="translate(-92.9937515258789, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="185.9875030517578"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Service Request Details Page</p></span></div></foreignObject></g></g><g transform="translate(304.3062438964844, 813)" data-look="classic" data-et="node" data-node="true" data-id="X" id="flowchart-X-1115" class="node default"><rect stroke="url(#gradient)" height="51" width="151.8375015258789" y="-25.5" x="-75.91875076293945" data-id="X" style="" class="basic label-container"/><g transform="translate(-45.91875076293945, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="91.8375015258789"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Patient Screen</p></span></div></foreignObject></g></g><g transform="translate(102.6937484741211, 813)" data-look="classic" data-et="node" data-node="true" data-id="Y" id="flowchart-Y-1117" class="node default"><rect stroke="url(#gradient)" height="51" width="181.38750457763672" y="-25.5" x="-90.69375228881836" data-id="Y" style="" class="basic label-container"/><g transform="translate(-60.69375228881836, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="121.38750457763672"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>User Profile Screen</p></span></div></foreignObject></g></g><g transform="translate(820.3749847412109, 813)" data-look="classic" data-et="node" data-node="true" data-id="Z" id="flowchart-Z-1119" class="node default"><rect stroke="url(#gradient)" height="51" width="232.5" y="-25.5" x="-116.25" data-id="Z" style="" class="basic label-container"/><g transform="translate(-86.25, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="172.5"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Workspace Settings Screen</p></span></div></foreignObject></g></g></g><g class="edges edgePaths"><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6OTQ1Ljk2MzczNzQ4Nzc5MywieSI6NjN9LHsieCI6OTQ1Ljk2MzczNzQ4Nzc5MywieSI6OTh9XQ==" data-id="L_A_B_0" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_B_0" d="M945.963737487793,63L945.963737487793,80.5L945.963737487793,94"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6OTcyLjgyODMyMDgyMTEyNjMsInkiOjE0OX0seyJ4Ijo5NzIuODI4MzIwODIxMTI2MywieSI6MTg0fV0=" data-id="L_B_C_1" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_B_C_1" d="M972.8283208211263,149L972.8283208211263,166.5L972.8283208211263,180"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6OTE5LjA5OTE1NDE1NDQ1OTYsInkiOjE0OX0seyJ4Ijo5MTkuMDk5MTU0MTU0NDU5NiwieSI6MTY2LjV9LHsieCI6NzU5LjY2NTgyMjM0NzAwNTEsInkiOjE2Ni41fSx7IngiOjc1OS42NjU4MjIzNDcwMDUxLCJ5IjoyMDkuNX0seyJ4Ijo3NTkuNjY1ODIyMzQ3MDA1MSwieSI6MjcwfV0=" data-id="L_B_D_2" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_B_D_2" d="M919.0991541544596,149L919.0991541544596,159.42893218813452Q919.0991541544596,166.5 912.0280863425942,166.5L766.7368901588707,166.5Q759.6658223470051,166.5 759.6658223470051,173.57106781186548L759.6658223470051,209.5L759.6658223470051,239.75L759.6658223470051,266"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6OTcyLjgyODMyMDgyMTEyNjMsInkiOjIzNX0seyJ4Ijo5NzIuODI4MzIwODIxMTI2MywieSI6MjcwfV0=" data-id="L_C_E_3" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_C_E_3" d="M972.8283208211263,235L972.8283208211263,252.5L972.8283208211263,266"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6OTcyLjgyODMyMDgyMTEyNjMsInkiOjMyMX0seyJ4Ijo5NzIuODI4MzIwODIxMTI2MywieSI6MzU2fV0=" data-id="L_E_F_4" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_E_F_4" d="M972.8283208211263,321L972.8283208211263,338.5L972.8283208211263,352"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NzU5LjY2NTgyMjM0NzAwNTEsInkiOjMyMX0seyJ4Ijo3NTkuNjY1ODIyMzQ3MDA1MSwieSI6MzM4LjV9LHsieCI6OTI2LjYyODMxODc4NjYyMTEsInkiOjMzOC41fSx7IngiOjkyNi42MjgzMTg3ODY2MjExLCJ5IjozNTZ9XQ==" data-id="L_D_F_5" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_D_F_5" d="M759.6658223470051,321L759.6658223470051,331.4289321881345Q759.6658223470051,338.5 766.7368901588707,338.5L922.2533187866211,338.5Q926.6283187866211,338.5 926.6283187866211,342.875L926.6283187866211,347.25L926.6283187866211,352"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6OTkxLjMwODMyMTYzNDkyODMsInkiOjQwN30seyJ4Ijo5OTEuMzA4MzIxNjM0OTI4MywieSI6NDc3fV0=" data-id="L_F_G_6" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_F_G_6" d="M991.3083216349283,407L991.3083216349283,442L991.3083216349283,473"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6OTYzLjU4ODMyMDQxNDIyNTIsInkiOjQwN30seyJ4Ijo5NjMuNTg4MzIwNDE0MjI1MiwieSI6NDU5LjV9LHsieCI6Nzc2LjIwODMyMzE2MDgwNzQsInkiOjQ1OS41fSx7IngiOjc3Ni4yMDgzMjMxNjA4MDc0LCJ5Ijo0Nzd9XQ==" data-id="L_F_H_7" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_F_H_7" d="M963.5883204142252,407L963.5883204142252,452.4289321881345Q963.5883204142252,459.5 956.5172526023598,459.5L780.5833231608074,459.5Q776.2083231608074,459.5 776.2083231608074,463.875L776.2083231608074,468.25L776.2083231608074,473"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6OTA4LjE0ODMxNzk3MjgxOSwieSI6NDA3fSx7IngiOjkwOC4xNDgzMTc5NzI4MTksInkiOjQyNC41fSx7IngiOjM3My43NTIwNzc3Mzg0NDQxLCJ5Ijo0MjQuNX0seyJ4IjozNzMuNzUyMDc3NzM4NDQ0MSwieSI6NDc3fV0=" data-id="L_F_I_8" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_F_I_8" d="M908.148317972819,407L908.148317972819,417.4289321881345Q908.148317972819,424.5 901.0772501609536,424.5L380.82314555030956,424.5Q373.7520777384441,424.5 373.7520777384441,431.5710678118655L373.7520777384441,450.75L373.7520777384441,473"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6OTM1Ljg2ODMxOTE5MzUyMjEsInkiOjQwN30seyJ4Ijo5MzUuODY4MzE5MTkzNTIyMSwieSI6NDQyfSx7IngiOjU3NC4yMDIwNzQ2ODY2ODYzLCJ5Ijo0NDJ9LHsieCI6NTc0LjIwMjA3NDY4NjY4NjMsInkiOjQ3N31d" data-id="L_F_J_9" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_F_J_9" d="M935.8683191935221,407L935.8683191935221,434.9289321881345Q935.8683191935221,442 928.7972513816567,442L581.2731424985518,442Q574.2020746866863,442 574.2020746866863,449.0710678118655L574.2020746866863,459.5L574.2020746866863,473"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6OTkxLjMwODMyMTYzNDkyODMsInkiOjUyOH0seyJ4Ijo5OTEuMzA4MzIxNjM0OTI4MywieSI6NTYzfV0=" data-id="L_G_K_10" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_G_K_10" d="M991.3083216349283,528L991.3083216349283,545.5L991.3083216349283,559"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6OTkxLjMwODMyMTYzNDkyODMsInkiOjYxNH0seyJ4Ijo5OTEuMzA4MzIxNjM0OTI4MywieSI6NjY2LjV9LHsieCI6NTQzLjkyNDk4Nzc5Mjk2ODgsInkiOjY2Ni41fSx7IngiOjU0My45MjQ5ODc3OTI5Njg4LCJ5Ijo3MDEuNX1d" data-id="L_K_L_11" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_K_L_11" d="M991.3083216349283,614L991.3083216349283,659.4289321881345Q991.3083216349283,666.5 984.2372538230629,666.5L550.9960556048343,666.5Q543.9249877929688,666.5 543.9249877929688,673.5710678118655L543.9249877929688,684L543.9249877929688,697.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTA1MC42NDk5ODYyNjcwODk4LCJ5Ijo2MTR9LHsieCI6MTA1MC42NDk5ODYyNjcwODk4LCJ5Ijo3MDEuNX1d" data-id="L_K_M_12" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_K_M_12" d="M1050.6499862670898,614L1050.6499862670898,657.75L1050.6499862670898,697.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6OTYxLjYzNzQ4OTMxODg0NzcsInkiOjYxNH0seyJ4Ijo5NjEuNjM3NDg5MzE4ODQ3NywieSI6NjQ5fSx7IngiOjMwNC4zMDYyNDM4OTY0ODQ0LCJ5Ijo2NDl9LHsieCI6MzA0LjMwNjI0Mzg5NjQ4NDQsInkiOjcwMS41fV0=" data-id="L_K_N_13" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_K_N_13" d="M961.6374893188477,614L961.6374893188477,641.9289321881345Q961.6374893188477,649 954.5664215069821,649L311.37731170834985,649Q304.3062438964844,649 304.3062438964844,656.0710678118655L304.3062438964844,675.25L304.3062438964844,697.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6OTMxLjk2NjY1NzAwMjc2NywieSI6NjE0fSx7IngiOjkzMS45NjY2NTcwMDI3NjcsInkiOjYzMS41fSx7IngiOjEwMi42OTM3NDg0NzQxMjExLCJ5Ijo2MzEuNX0seyJ4IjoxMDIuNjkzNzQ4NDc0MTIxMSwieSI6NzAxLjV9XQ==" data-id="L_K_O_14" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_K_O_14" d="M931.966657002767,614L931.966657002767,624.4289321881345Q931.966657002767,631.5 924.8955891909015,631.5L109.76481628598657,631.5Q102.6937484741211,631.5 102.6937484741211,638.5710678118655L102.6937484741211,666.5L102.6937484741211,697.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTAyMC45NzkxNTM5NTEwMDksInkiOjYxNH0seyJ4IjoxMDIwLjk3OTE1Mzk1MTAwOSwieSI6Njg0fSx7IngiOjgyMC4zNzQ5ODQ3NDEyMTA5LCJ5Ijo2ODR9LHsieCI6ODIwLjM3NDk4NDc0MTIxMDksInkiOjcwMS41fV0=" data-id="L_K_P_15" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_K_P_15" d="M1020.979153951009,614L1020.979153951009,676.9289321881345Q1020.979153951009,684 1013.9080861391435,684L824.7499847412109,684Q820.3749847412109,684 820.3749847412109,688.375L820.3749847412109,692.75L820.3749847412109,697.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTA1MC42NDk5ODYyNjcwODk4LCJ5Ijo3NTIuNX0seyJ4IjoxMDUwLjY0OTk4NjI2NzA4OTgsInkiOjc4Ny41fV0=" data-id="L_M_Q_16" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_M_Q_16" d="M1050.6499862670898,752.5L1050.6499862670898,770L1050.6499862670898,783.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTAxMi44ODc0ODU1MDQxNTA0LCJ5Ijo4MzguNX0seyJ4IjoxMDEyLjg4NzQ4NTUwNDE1MDQsInkiOjg1Nn0seyJ4Ijo2MDEuNTEyNDc3ODc0NzU1OSwieSI6ODU2fSx7IngiOjYwMS41MTI0Nzc4NzQ3NTU5LCJ5Ijo4OTF9XQ==" data-id="L_Q_R_17" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_Q_R_17" d="M1012.8874855041504,838.5L1012.8874855041504,848.9289321881345Q1012.8874855041504,856 1005.8164176922849,856L608.5835456866214,856Q601.5124778747559,856 601.5124778747559,863.0710678118655L601.5124778747559,873.5L601.5124778747559,887"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTA4OC40MTI0ODcwMzAwMjkzLCJ5Ijo4MzguNX0seyJ4IjoxMDg4LjQxMjQ4NzAzMDAyOTMsInkiOjg5MX1d" data-id="L_Q_S_18" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_Q_S_18" d="M1088.4124870300293,838.5L1088.4124870300293,864.75L1088.4124870300293,887"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTA1MC42NDk5ODYyNjcwODk4LCJ5Ijo4MzguNX0seyJ4IjoxMDUwLjY0OTk4NjI2NzA4OTgsInkiOjg3My41fSx7IngiOjgzMS4xNDM3MzM5NzgyNzE1LCJ5Ijo4NzMuNX0seyJ4Ijo4MzEuMTQzNzMzOTc4MjcxNSwieSI6ODkxfV0=" data-id="L_Q_T_19" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_Q_T_19" d="M1050.6499862670898,838.5L1050.6499862670898,866.4289321881345Q1050.6499862670898,873.5 1043.5789184552243,873.5L835.5187339782715,873.5Q831.1437339782715,873.5 831.1437339782715,877.875L831.1437339782715,882.25L831.1437339782715,887"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTA4OC40MTI0ODcwMzAwMjkzLCJ5Ijo5NDJ9LHsieCI6MTA4OC40MTI0ODcwMzAwMjkzLCJ5Ijo5Nzd9XQ==" data-id="L_S_U_20" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_S_U_20" d="M1088.4124870300293,942L1088.4124870300293,959.5L1088.4124870300293,973"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTA4OC40MTI0ODcwMzAwMjkzLCJ5IjoxMDI4fSx7IngiOjEwODguNDEyNDg3MDMwMDI5MywieSI6MTA2M31d" data-id="L_U_V_21" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_U_V_21" d="M1088.4124870300293,1028L1088.4124870300293,1045.5L1088.4124870300293,1059"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6ODMxLjE0MzczMzk3ODI3MTUsInkiOjk0Mn0seyJ4Ijo4MzEuMTQzNzMzOTc4MjcxNSwieSI6OTc3fV0=" data-id="L_T_W_22" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_T_W_22" d="M831.1437339782715,942L831.1437339782715,959.5L831.1437339782715,973"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MzA0LjMwNjI0Mzg5NjQ4NDQsInkiOjc1Mi41fSx7IngiOjMwNC4zMDYyNDM4OTY0ODQ0LCJ5Ijo3ODcuNX1d" data-id="L_N_X_23" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_N_X_23" d="M304.3062438964844,752.5L304.3062438964844,770L304.3062438964844,783.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTAyLjY5Mzc0ODQ3NDEyMTEsInkiOjc1Mi41fSx7IngiOjEwMi42OTM3NDg0NzQxMjExLCJ5Ijo3ODcuNX1d" data-id="L_O_Y_24" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_O_Y_24" d="M102.6937484741211,752.5L102.6937484741211,770L102.6937484741211,783.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6ODIwLjM3NDk4NDc0MTIxMDksInkiOjc1Mi41fSx7IngiOjgyMC4zNzQ5ODQ3NDEyMTA5LCJ5Ijo3ODcuNX1d" data-id="L_P_Z_25" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_P_Z_25" d="M820.3749847412109,752.5L820.3749847412109,770L820.3749847412109,783.5"/></g><g class="edgeLabels"><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_A_B_0" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_B_C_1" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_B_D_2" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_C_E_3" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_E_F_4" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_D_F_5" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_F_G_6" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_F_H_7" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_F_I_8" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_F_J_9" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_G_K_10" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_K_L_11" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_K_M_12" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_K_N_13" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_K_O_14" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_K_P_15" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_M_Q_16" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_Q_R_17" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_Q_S_18" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_Q_T_19" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_S_U_20" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_U_V_21" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_T_W_22" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_N_X_23" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_O_Y_24" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g><g class="edgeLabel"><g transform="translate(0, 0)" data-id="L_P_Z_25" class="label"><foreignObject height="0" width="0"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"></span></div></foreignObject></g></g></g></svg>

### 3.1.2 Hardware Interfaces

#### 3.1.2.1 Ventilator Hardware Interface

**Name of Item**: Ventilator Hardware Interface

**Logical Characteristics**:

- **Supported Device Types**: Jeevan ventilators running on the Android platform.
- **Data and Control Interactions**:
  - **Data Transmission**: Ventilators will transmit real-time data (e.g., respiratory rate, oxygen levels, pressure settings) to the cloud server.
  - **Data Reception**: Ventilators will receive configuration updates and data requests from the cloud server.
- **Communication Protocols**:
  - **Data Transmission**: The ventilators will use secure IoT protocols such as MQTT (Message Queuing Telemetry Transport) or CoAP (Constrained Application Protocol) for data transmission.
  - **Data Reception**: The ventilators will use HTTPS for receiving configuration updates and control commands.
- **Security**:
  - **Encryption**: All data transmitted between the ventilators and the cloud server will be encrypted using TLS (Transport Layer Security).
  - **Authentication**: The ventilators will authenticate with the cloud server using secure tokens or certificates.

**Physical Characteristics**:

- **Connectivity**: Ventilators will connect to the cloud server via Wi-Fi, Ethernet, or cellular networks.
- **Power Supply**: Ventilators will be powered by AC mains or battery backup systems.
- **Environmental Conditions**: Ventilators are designed to operate in clinical environments with controlled temperature and humidity levels.

#### 3.1.2.2 Server Hardware Interface

**Name of Item**: Server Hardware Interface

**Logical Characteristics**:

- **Supported Device Types**: Cloud servers with sufficient processing power, storage, and network bandwidth to handle real-time data from multiple ventilators.
- **Data and Control Interactions**:
  - **Data Storage**: The server will store real-time and historical data from ventilators in a secure database.
  - **Data Processing**: The server will process incoming data to generate alerts, notifications, and analytics.
  - **Data Commands**: The server will send configuration updates and data commands to ventilators.
- **Communication Protocols**:
  - **Data Storage**: The server will use a relational database (e.g., PostgreSQL, MySQL) for storing ventilator data.
  - **Data Processing**: The server will use RESTful APIs for data processing and communication with the front-end applications.
  - **Data Commands**: The server will use HTTPS for sending configuration updates and data commands to ventilators.
- **Security**:
  - **Encryption**: All data stored on the server will be encrypted using industry-standard encryption algorithms.
  - **Authentication**: The server will enforce role-based access control (RBAC) and multi-factor authentication (MFA) for user access.

**Physical Characteristics**:

- **Connectivity**: The server will be hosted on a cloud platform (e.g., AWS, Azure) with high availability and scalability.
- **Power Supply**: The server will be powered by redundant power supplies and backup generators.
- **Environmental Conditions**: The server will be hosted in data centers with controlled temperature, humidity, and physical security.

#### 3.1.2.3 Network Interface

**Name of Item**: Network Interface

**Logical Characteristics**:

- **Supported Device Types**: Network routers, switches, and gateways that support secure communication protocols.
- **Data and Control Interactions**:
  - **Data Transmission**: The network will facilitate the transmission of real-time data from ventilators to the cloud server.
  - **Data Reception**: The network will facilitate the reception of configuration updates and control commands from the cloud server to ventilators.
- **Communication Protocols**:
  - **Data Transmission**: The network will support secure protocols such as TLS, HTTPS, and MQTT.
  - **Data Reception**: The network will support secure protocols such as TLS, HTTPS, and CoAP.
- **Security**:
  - **Encryption**: All data transmitted over the network will be encrypted using TLS.
  - **Authentication**: The network will enforce secure authentication mechanisms for devices and users.

**Physical Characteristics**:

- **Connectivity**: The network will support Wi-Fi, Ethernet, and cellular connections.
- **Power Supply**: The network devices will be powered by AC mains or battery backup systems.
- **Environmental Conditions**: The network devices will be designed to operate in clinical environments with controlled temperature and humidity levels.

### 3.1.3 Software Interfaces

#### 3.1.3.1 Mobile Application (Flutter)

**Name of Item**: Mobile Application (Flutter)

**Logical Characteristics**:

- **Operating System**: Android and iOS.
- **Tools and Libraries**:
  - **Flutter SDK**: Version 3.0.0 or higher.
  - **Dart**: Version 2.17.0 or higher.
  - **Flutter Packages**:
    - **http**: For making HTTP requests to the backend.
    - **flutter_secure_storage**: For secure storage of user credentials.
    - **flutter_local_notifications**: For local notifications.
    - **flutter_bloc**: For state management.
- **Data Items or Messages**:
  - **Incoming**: Real-time data from ventilators, configuration updates, alerts, and notifications.
  - **Outgoing**: User inputs, configuration changes, and service requests.
- **Purpose**: The mobile application provides a user-friendly interface for healthcare providers to monitor ventilators, manage configurations, and receive alerts.
- **Services Needed**:
  - **HTTP/HTTPS**: For communication with the backend server.
  - **Local Storage**: For storing user preferences and temporary data.
  - **Notifications**: For alerting users of critical events.
- **Nature of Communications**: The mobile application communicates with the backend server using RESTful APIs over HTTPS.
- **Data Sharing**: The mobile application shares user inputs and configuration changes with the backend server.

#### 3.1.3.2 Backend Server (Python Django)

**Name of Item**: Backend Server (Python Django)

**Logical Characteristics**:

- **Operating System**: Linux (Ubuntu 20.04 or higher).
- **Tools and Libraries**:
  - **Python**: Version 3.8 or higher.
  - **Django**: Version 3.2.0 or higher.
  - **Django REST Framework**: For building RESTful APIs.
  - **PostgreSQL**: Version 13.0 or higher.
  - **Celery**: For asynchronous task processing.
  - **Redis**: For caching and task queuing.
- **Data Items or Messages**:
  - **Incoming**: Real-time data from ventilators, user inputs, configuration changes, and service requests.
  - **Outgoing**: Configuration updates, alerts, notifications, and analytics data.
- **Purpose**: The backend server processes incoming data, manages configurations, generates alerts, and provides analytics.
- **Services Needed**:
  - **Database**: For storing real-time and historical data.
  - **Task Queue**: For handling asynchronous tasks such as sending notifications.
  - **Caching**: For improving performance by caching frequently accessed data.
- **Nature of Communications**: The backend server communicates with the mobile application and ventilators using RESTful APIs over HTTPS.
- **Data Sharing**: The backend server shares processed data, configuration updates, and alerts with the mobile application and ventilators.

#### 3.1.3.3 Database (PostgreSQL)

**Name of Item**: Database (PostgreSQL)

**Logical Characteristics**:

- **Operating System**: Linux (Ubuntu 20.04 or higher).
- **Tools and Libraries**:
  - **PostgreSQL**: Version 13.0 or higher.
  - **pgAdmin**: For database management.
- **Data Items or Messages**:
  - **Incoming**: Real-time data from ventilators, user inputs, configuration changes, and service requests.
  - **Outgoing**: Processed data, configuration updates, alerts, and analytics data.
- **Purpose**: The database stores real-time and historical data from ventilators, user inputs, and configuration changes.
- **Services Needed**:
  - **Data Storage**: For storing structured data.
  - **Data Retrieval**: For querying and retrieving data.
  - **Data Backup**: For ensuring data integrity and availability.
- **Nature of Communications**: The database communicates with the backend server using SQL queries over a secure connection.
- **Data Sharing**: The database shares stored data with the backend server for processing and retrieval.

#### 3.1.3.4 Ventilator Application (Flutter)

**Name of Item**: Ventilator Application (Flutter)

**Logical Characteristics**:

- **Operating System**: Android 8.0 (Oreo) or higher.
- **Tools and Libraries**:
  - **Android SDK**: Version 30 or higher.
  - **MQTT/CoAP**: For IoT communication.
- **Data Items or Messages**:
  - **Incoming**: Configuration updates and control commands from the backend server.
  - **Outgoing**: Real-time data from the ventilator.
- **Purpose**: The ventilator application enables the transmission of real-time data to the cloud server and receives configuration updates.
- **Services Needed**:
  - **IoT Communication**: For transmitting and receiving data using MQTT or CoAP.
  - **Secure Storage**: For storing authentication tokens and configuration data.
- **Nature of Communications**: The ventilator application communicates with the backend server using MQTT or CoAP over a secure connection.
- **Data Sharing**: The ventilator application shares real-time data with the backend server and receives configuration updates.

### 3.2 Functional

#### 3.2.1 User Management

**3.2.1.1 User Account Creation**

- **Requirement ID**: FR-001
- **Description**: A user can create an account anytime.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - User fills out the sign-up form with required details.
  - System sends an OTP to the user's email for verification.
  - User verifies the OTP.
  - System creates the user account.
- **Functional Requirements**:
  - The system shall allow users to create an account by providing their name, email, and password.
  - The system shall send an OTP to the user's email for verification.
  - The system shall verify the OTP and create the user account upon successful verification.

**3.2.1.2 Workspace Invitation and Approval**

- **Requirement ID**: FR-002
- **Description**: A user needs to be invited or send a request and approved by the workspace admin to be in the workspace.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - Workspace admin invites a user to join the workspace.
  - System sends an invitation email to the user.
  - User accepts the invitation.
  - User sends an request to join the workspace
  - Workspace admin approves the user.
  - System adds the user to the workspace.
- **Functional Requirements**:
  - The system shall allow workspace admins to invite users to join the workspace.
  - The system shall send an invitation email to the invited user.
  - The system shall allow the invited user to accept the invitation.
  - The system shall allow user to send a request to join a workspace.
  - The system shall allow the workspace admin to approve the invited user.
  - The system shall add the approved user to the workspace.

**3.2.1.3 Role-Based Access Control**

- **Requirement ID**: FR-003
- **Description**: The system shall implement role-based access control (RBAC) with the following hierarchy: workspace owner > workspace admin > department admin > workspace user > temporary visitor.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - User logs in with their credentials.
  - System determines the user's role.
  - System grants access based on the user's role.
- **Functional Requirements**:
  - The system shall assign roles to users based on their position in the workspace hierarchy.
  - The system shall enforce role-based access control to restrict access to certain features and data.
  - The system shall allow workspace owners to manage roles and permissions.

#### 3.2.2 Workspace Management

**3.2.2.1 Workspace Creation**

- **Requirement ID**: FR-004
- **Description**: A workspace owner can create a new workspace upon verification.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - Workspace owner fills out the workspace creation form.
  - System starts a workspace creation request and sends the data for verification.
  - Upon successful verification, the system creates the workspace.
  - Upon unsuccessful verification, the request is denied.
  - System assigns the workspace owner as the admin of the workspace.
- **Functional Requirements**:
  - The system shall allow workspace owners to create a new workspace by providing a name and description.
  - The system shall initiate a verification process for the workspace creation request.
  - Upon successful verification, the system shall create the workspace and store the details in the database.
  - Upon unsuccessful verification, the system shall deny the workspace creation request and notify the workspace owner.
  - The system shall assign the workspace owner as the admin of the newly created workspace.

**3.2.2.2 Department Management**

- **Requirement ID**: FR-005
- **Description**: A workspace admin can create and manage departments within the workspace.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - Workspace admin creates a new department.
  - System creates the department.
  - Workspace admin assigns a department admin.
- **Functional Requirements**:
  - The system shall allow workspace admins to create new departments by providing a name and description.
  - The system shall create the department and allow the workspace admin to assign a department admin.

**3.2.2.3 User Assignment to Departments**

- **Requirement ID**: FR-006
- **Description**: A department admin can assign users to their department.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - Department admin selects a user.
  - System assigns the user to the department.
- **Functional Requirements**:
  - The system shall allow department admins to assign users to their department.
  - The system shall update the user's role to reflect their department assignment.

#### 3.2.3 Ventilator Management

**3.2.3.1 Ventilator Registration**

- **Requirement ID**: FR-007
- **Description**: A workspace admin can register new ventilators in the workspace.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - Workspace admin fills out the ventilator registration form.
  - System registers the ventilator if it is already in the database.
- **Functional Requirements**:
  - The system shall allow workspace admins to register new ventilators by providing details such as serial number, model number, and location.
  - The system shall register the ventilator and add it to the workspace.

**3.2.3.2 Ventilator Monitoring**

- **Requirement ID**: FR-008
- **Description**: The system shall monitor the status and performance of registered ventilators.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - Ventilator sends real-time data to the system.
  - System processes and displays the data.
- **Functional Requirements**:
  - The system shall collect real-time data from registered ventilators.
  - The system shall process and display the data on the dashboard.

**3.2.3.3 Ventilator Configuration**

- **Requirement ID**: FR-009
- **Description**: A workspace admin can configure ventilator settings.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - Workspace admin selects a ventilator.
  - System displays the current settings.
  - Workspace admin updates the settings.
  - System sends the updated settings to the ventilator.
- **Functional Requirements**:
  - The system shall allow workspace admins to view and update ventilator settings.
  - The system shall send updated settings to the ventilator.

#### 3.2.4 Patient Management

**3.2.4.1 Patient Registration**

- **Requirement ID**: FR-010
- **Description**: A workspace admin can register new patients in the workspace.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - Workspace admin fills out the patient registration form.
  - System registers the patient.
- **Functional Requirements**:
  - The system shall allow workspace admins to register new patients by providing details such as name, medical history, and assigned ventilator.
  - The system shall register the patient and add them to the workspace.

**3.2.4.2 Patient Monitoring**

- **Requirement ID**: FR-011
- **Description**: The system shall monitor the status and treatment of registered patients.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - System collects data from the assigned ventilator.
  - System processes and displays the data.
- **Functional Requirements**:
  - The system shall collect data from the assigned ventilator for each patient.
  - The system shall process and display the data on the dashboard.

**3.2.4.3 Patient Treatment Plan**

- **Requirement ID**: FR-012
- **Description**: A workspace admin can create and update the treatment plan for a patient.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - Workspace admin selects a patient.
  - System displays the current treatment plan.
  - Workspace admin updates the treatment plan.
  - System saves the updated treatment plan.
- **Functional Requirements**:
  - The system shall allow workspace admins to view and update the treatment plan for a patient.
  - The system shall save the updated treatment plan.

#### 3.2.5 Alerts and Notifications

**3.2.5.1 Alert Generation**

- **Requirement ID**: FR-013
- **Description**: The system shall generate alerts for critical events.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - System detects a critical event.
  - System generates an alert.
- **Functional Requirements**:
  - The system shall detect critical events based on predefined thresholds.
  - The system shall generate alerts for detected critical events.

**3.2.5.2 Notification Delivery**

- **Requirement ID**: FR-014
- **Description**: The system shall deliver notifications to authorized users.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - System generates a notification.
  - System sends the notification to authorized users.
- **Functional Requirements**:
  - The system shall send notifications to authorized users via SMS, email, or push notifications.
  - The system shall ensure timely delivery of notifications.

#### 3.2.6 Data Analytics

**3.2.6.1 Data Collection**

- **Requirement ID**: FR-015
- **Description**: The system shall collect data from ventilators and patients.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - Ventilator sends data to the system.
  - System collects and stores the data.
- **Functional Requirements**:
  - The system shall collect real-time data from ventilators.
  - The system shall collect data from patients.
  - The system shall store collected data in the database.

**3.2.6.2 Data Analysis**

- **Requirement ID**: FR-016
- **Description**: The system shall analyze collected data to generate insights.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - System retrieves historical data.
  - System analyzes the data.
  - System generates insights.
- **Functional Requirements**:
  - The system shall retrieve historical data from the database.
  - The system shall analyze the data to identify trends and patterns.
  - The system shall generate insights and display them on the dashboard.

**3.2.6.3 Reporting**

- **Requirement ID**: FR-017
- **Description**: The system shall generate reports based on analyzed data.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - User requests a report.
  - System generates the report.
  - System provides the report to the user.
- **Functional Requirements**:
  - The system shall allow users to request reports.
  - The system shall generate reports based on analyzed data.
  - The system shall provide reports to users in various formats (e.g., PDF, CSV).

#### 3.2.7 Ventilation Session Management

**3.2.7.1 Ventilation Session Recording**

- **Requirement ID**: FR-018
- **Description**: The system shall record ventilation sessions for each patient.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - Ventilator starts a new ventilation session.
  - System records the session details.
- **Functional Requirements**:
  - The system shall record the start and end times of each ventilation session.
  - The system shall store session details in the database.

**3.2.7.2 Ventilation Session Analysis**

- **Requirement ID**: FR-019
- **Description**: The system shall analyze ventilation sessions to identify patterns and anomalies.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - System retrieves ventilation session data.
  - System analyzes the data.
  - System identifies patterns and anomalies.
- **Functional Requirements**:
  - The system shall retrieve ventilation session data from the database.
  - The system shall analyze the data to identify patterns and anomalies.
  - The system shall generate reports and alerts based on the analysis.

#### 3.2.8 Service Request Management

**3.2.8.1 Service Request Creation**

- **Requirement ID**: FR-020
- **Description**: A workspace user can create a service request for a ventilator.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - Workspace user selects a ventilator.
  - System displays the service request form.
  - Workspace user fills out the form.
  - System creates the service request.
- **Functional Requirements**:
  - The system shall allow workspace users to create service requests for ventilators.
  - The system shall store the service request details in the database.

**3.2.8.2 Service Request Tracking**

- **Requirement ID**: FR-021
- **Description**: The system shall allow users to track the status of service requests.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - User selects a service request.
  - System displays the current status and updates.
- **Functional Requirements**:
  - The system shall allow users to view the status of service requests.
  - The system shall display updates and comments related to the service request.

#### 3.2.9 Resource Management

**3.2.9.1 Resource Upload**

- **Requirement ID**: FR-022
- **Description**: A workspace admin can upload resources such as blogs, tutorials, and videos.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - Workspace admin selects the resource type.
  - System displays the upload form.
  - Workspace admin uploads the resource.
  - System stores the resource.
- **Functional Requirements**:
  - The system shall allow workspace admins to upload resources.
  - The system shall store uploaded resources in the database.

**3.2.9.2 Resource Access Control**

- **Requirement ID**: FR-023
- **Description**: The system shall control access to resources based on user roles.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - User requests access to a resource.
  - System checks the user's role.
  - System grants or denies access.
- **Functional Requirements**:
  - The system shall check the user's role before granting access to resources.
  - The system shall enforce role-based access control for resource access.

#### 3.2.10 Communication Management

**3.2.10.1 In-App Messaging**

- **Requirement ID**: FR-024
- **Description**: The system shall support in-app messaging between users.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - User selects a recipient.
  - System opens the messaging interface.
  - User sends a message.
  - System delivers the message.
- **Functional Requirements**:
  - The system shall allow users to send and receive messages within the app.
  - The system shall store messages in the database.

**3.2.10.2 Notification Preferences**

- **Requirement ID**: FR-025
- **Description**: The system shall allow users to set notification preferences.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - User accesses the notification settings.
  - System displays the notification preferences.
  - User updates the preferences.
  - System saves the updated preferences.
- **Functional Requirements**:
  - The system shall allow users to set notification preferences.
  - The system shall save and apply the updated preferences.

#### 3.2.11 Backup and Recovery

**3.2.11.1 Data Backup**

- **Requirement ID**: FR-026
- **Description**: The system shall perform regular data backups.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - System initiates a backup process.
  - System backs up data to a secure location.
- **Functional Requirements**:
  - The system shall perform regular backups of all data.
  - The system shall store backups in a secure location.

**3.2.11.2 Data Recovery**

- **Requirement ID**: FR-027
- **Description**: The system shall support data recovery from backups.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - System detects data loss.
  - System initiates the recovery process.
  - System restores data from the backup.
- **Functional Requirements**:
  - The system shall detect data loss and initiate the recovery process.
  - The system shall restore data from the latest backup.

#### 3.2.12 Security Management

**3.2.12.1 Multi-Factor Authentication (MFA)**

- **Requirement ID**: FR-028
- **Description**: The system shall enforce multi-factor authentication for user logins.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - User attempts to log in.
  - System prompts for MFA.
  - User provides MFA credentials.
  - System grants access.
- **Functional Requirements**:
  - The system shall prompt users for MFA during login.
  - The system shall verify MFA credentials before granting access.

**3.2.12.2 Audit Logging**

- **Requirement ID**: FR-029
- **Description**: The system shall log all user activities for audit purposes.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - User performs an action.
  - System logs the action.
- **Functional Requirements**:
  - The system shall log all user activities.
  - The system shall store logs in a secure location.

#### 3.2.13 Ventilator Performance Monitoring

**3.2.13.1 Performance Metrics Collection**

- **Requirement ID**: FR-030
- **Description**: The system shall collect performance metrics from ventilators.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - Ventilator sends performance data.
  - System collects and stores the data.
- **Functional Requirements**:
  - The system shall collect performance metrics such as usage hours, error rates, and efficiency.
  - The system shall store collected performance data in the database.

**3.2.13.2 Performance Analysis**

- **Requirement ID**: FR-031
- **Description**: The system shall analyze ventilator performance data.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - System retrieves performance data.
  - System analyzes the data.
  - System generates performance reports.
- **Functional Requirements**:
  - The system shall retrieve performance data from the database.
  - The system shall analyze the data to identify performance trends and issues.
  - The system shall generate performance reports.

#### 3.2.14 Patient Health Monitoring

**3.2.14.1 Health Metrics Collection**

- **Requirement ID**: FR-032
- **Description**: The system shall collect health metrics from patients.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - Ventilator sends patient health data.
  - System collects and stores the data.
- **Functional Requirements**:
  - The system shall collect health metrics such as heart rate, blood pressure, and oxygen saturation.
  - The system shall store collected health data in the database.

**3.2.14.2 Health Analysis**

- **Requirement ID**: FR-033
- **Description**: The system shall analyze patient health data.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - System retrieves health data.
  - System analyzes the data.
  - System generates health reports.
- **Functional Requirements**:
  - The system shall retrieve health data from the database.
  - The system shall analyze the data to identify health trends and issues.
  - The system shall generate health reports.

#### 3.2.15 Ventilator Maintenance Management

**3.2.15.1 Maintenance Schedule Creation**

- **Requirement ID**: FR-034
- **Description**: The system shall allow workspace admins to create maintenance schedules for ventilators.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - Workspace admin selects a ventilator.
  - System displays the maintenance schedule form.
  - Workspace admin fills out the form.
  - System creates the maintenance schedule.
- **Functional Requirements**:
  - The system shall allow workspace admins to create maintenance schedules for ventilators.
  - The system shall store the maintenance schedule in the database.

**3.2.15.2 Maintenance Reminders**

- **Requirement ID**: FR-035
- **Description**: The system shall send reminders for upcoming maintenance tasks.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - System detects an upcoming maintenance task.
  - System sends a reminder to the assigned technician.
- **Functional Requirements**:
  - The system shall detect upcoming maintenance tasks based on the maintenance schedule.
  - The system shall send reminders to the assigned technician via SMS, email, or push notifications.

#### 3.2.16 User Feedback Management

**3.2.16.1 Feedback Submission**

- **Requirement ID**: FR-036
- **Description**: The system shall allow users to submit feedback.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - User accesses the feedback form.
  - User fills out the form.
  - System stores the feedback.
- **Functional Requirements**:
  - The system shall provide a feedback form for users.
  - The system shall store submitted feedback in the database.

**3.2.16.2 Feedback Analysis**

- **Requirement ID**: FR-037
- **Description**: The system shall analyze user feedback.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - System retrieves feedback data.
  - System analyzes the data.
  - System generates feedback reports.
- **Functional Requirements**:
  - The system shall retrieve feedback data from the database.
  - The system shall analyze the data to identify common issues and suggestions.
  - The system shall generate feedback reports.

#### 3.2.17 Ventilator Inventory Management

**3.2.17.1 Inventory Tracking**

- **Requirement ID**: FR-038
- **Description**: The system shall track the inventory of ventilators.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - System updates the inventory based on ventilator status.
- **Functional Requirements**:
  - The system shall track the inventory of ventilators based on their status (active, idle, under service).
  - The system shall update the inventory in real-time.

**3.2.17.2 Inventory Alerts**

- **Requirement ID**: FR-039
- **Description**: The system shall generate alerts for low inventory levels.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - System detects low inventory levels.
  - System generates an alert.
- **Functional Requirements**:
  - The system shall detect low inventory levels based on predefined thresholds.
  - The system shall generate alerts for low inventory levels.

#### 3.2.18 Ventilator Usage Analytics

**3.2.18.1 Usage Data Collection**

- **Requirement ID**: FR-040
- **Description**: The system shall collect usage data from ventilators.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - Ventilator sends usage data.
  - System collects and stores the data.
- **Functional Requirements**:
  - The system shall collect usage data such as usage hours, frequency of use, and user interactions.
  - The system shall store collected usage data in the database.

**3.2.18.2 Usage Analysis**

- **Requirement ID**: FR-041
- **Description**: The system shall analyze ventilator usage data.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - System retrieves usage data.
  - System analyzes the data.
  - System generates usage reports.
- **Functional Requirements**:
  - The system shall retrieve usage data from the database.
  - The system shall analyze the data to identify usage patterns and trends.
  - The system shall generate usage reports.

#### 3.2.19 Ventilator Configuration Management

**3.2.19.1 Configuration Backup**

- **Requirement ID**: FR-042
- **Description**: The system shall allow workspace admins to back up ventilator configurations.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - Workspace admin selects a ventilator.
  - System backs up the configuration.
- **Functional Requirements**:
  - The system shall allow workspace admins to back up ventilator configurations.
  - The system shall store backed-up configurations in the database.

**3.2.19.2 Configuration Restoration**

- **Requirement ID**: FR-043
- **Description**: The system shall allow workspace admins to restore ventilator configurations from backups.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - Workspace admin selects a ventilator.
  - System restores the configuration from the backup.
- **Functional Requirements**:
  - The system shall allow workspace admins to restore ventilator configurations from backups.
  - The system shall apply the restored configuration to the ventilator.

#### 3.2.20 Ventilator Security Management

**3.2.20.1 Security Audits**

- **Requirement ID**: FR-044
- **Description**: The system shall perform regular security audits on ventilators.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - System initiates a security audit.
  - System checks the security status of ventilators.
  - System generates a security audit report.
- **Functional Requirements**:
  - The system shall perform regular security audits on ventilators.
  - The system shall check the security status of ventilators, including firmware updates and security patches.
  - The system shall generate security audit reports.

**3.2.20.2 Security Alerts**

- **Requirement ID**: FR-045
- **Description**: The system shall generate alerts for security issues detected during audits.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - System detects a security issue during an audit.
  - System generates a security alert.
- **Functional Requirements**:
  - The system shall detect security issues during security audits.
  - The system shall generate security alerts for detected issues.

#### 3.2.21 Ventilator Firmware Management

**3.2.21.1 Firmware Updates**

- **Requirement ID**: FR-046
- **Description**: The system shall allow workspace admins to update ventilator firmware.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - Workspace admin selects a ventilator.
  - System initiates the firmware update process.
  - System updates the firmware.
- **Functional Requirements**:
  - The system shall allow workspace admins to update ventilator firmware.
  - The system shall initiate and complete the firmware update process.

**3.2.21.2 Firmware Rollback**

- **Requirement ID**: FR-047
- **Description**: The system shall allow workspace admins to rollback ventilator firmware to a previous version.
- **Priority**: Medium
- **Stimulus/Response Sequences**:
  - Workspace admin selects a ventilator.
  - System initiates the firmware rollback process.
  - System rolls back the firmware.
- **Functional Requirements**:
  - The system shall allow workspace admins to rollback ventilator firmware to a previous version.
  - The system shall initiate and complete the firmware rollback process.

#### 3.2.22 Ventilator Data Privacy Management

**3.2.22.1 Data Encryption**

- **Requirement ID**: FR-048
- **Description**: The system shall encrypt all ventilator data.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - System collects ventilator data.
  - System encrypts the data.
  - System stores the encrypted data.
- **Functional Requirements**:
  - The system shall encrypt all ventilator data using industry-standard encryption algorithms.
  - The system shall store encrypted data in the database.

**3.2.22.2 Data Access Control**

- **Requirement ID**: FR-049
- **Description**: The system shall control access to ventilator data based on user roles.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - User requests access to ventilator data.
  - System checks the user's role.
  - System grants or denies access.
- **Functional Requirements**:
  - The system shall check the user's role before granting access to ventilator data.
  - The system shall enforce role-based access control for ventilator data.

#### 3.2.23 Ventilator Compliance Management

**3.2.23.1 Compliance Reporting**

- **Requirement ID**: FR-050
- **Description**: The system shall generate compliance reports for regulatory bodies.
- **Priority**: High
- **Stimulus/Response Sequences**:
  - System retrieves compliance data.
  - System generates a compliance report.
  - System provides the report to the user.
- **Functional Requirements**:
  - The system shall retrieve compliance data from the database.
  - The system shall generate compliance reports.
  - The system shall provide compliance reports to users in various formats (e.g., PDF, CSV).

### 3.3 Quality of Service

#### 3.3.1 Performance

**3.3.1.1 Response Time**

- **Requirement ID**: QoS-001
- **Description**: The system shall respond to user requests within 2 seconds.
- **Rationale**: Ensuring a fast response time is crucial for a seamless user experience, especially in critical healthcare environments where timely access to data is essential.
- **Functional Requirements**:
  - The system shall process user requests and return responses within 2 seconds.
  - The system shall handle concurrent user requests without significant performance degradation.

**3.3.1.2 Throughput**

- **Requirement ID**: QoS-002
- **Description**: The system shall support up to 100,000 transactions per minute.
- **Rationale**: High throughput is necessary to handle a large number of concurrent users and ventilators, ensuring the system can scale to meet demand.
- **Functional Requirements**:
  - The system shall process up to 100,000 transactions per minute.
  - The system shall maintain performance metrics within acceptable limits during peak load.

**3.3.1.3 Real-Time Data Processing**

- **Requirement ID**: QoS-003
- **Description**: The system shall process real-time data from ventilators within 500 milliseconds.
- **Rationale**: Real-time data processing is critical for monitoring patient health and ventilator performance, ensuring timely alerts and responses.
- **Functional Requirements**:
  - The system shall process real-time data from ventilators within 500 milliseconds.
  - The system shall update the dashboard with real-time data within 1 second.

#### 3.3.2 Security

**3.3.2.1 Data Encryption**

- **Requirement ID**: QoS-004
- **Description**: The system shall encrypt all data in transit and at rest.
- **Rationale**: Data encryption is essential to protect sensitive patient and ventilator data from unauthorized access and breaches.
- **Functional Requirements**:
  - The system shall encrypt all data transmitted between the client and server using TLS 1.2 or higher.
  - The system shall encrypt all data stored in the database using AES-256 encryption.

**3.3.2.2 User Authentication**

- **Requirement ID**: QoS-005
- **Description**: The system shall enforce multi-factor authentication (MFA) for all user logins.
- **Rationale**: MFA enhances security by requiring additional verification beyond just a password, reducing the risk of unauthorized access.
- **Functional Requirements**:
  - The system shall prompt users for MFA during login.
  - The system shall verify MFA credentials before granting access.

**3.3.2.3 Role-Based Access Control (RBAC)**

- **Requirement ID**: QoS-006
- **Description**: The system shall implement role-based access control (RBAC) to restrict access to sensitive data and functionalities.
- **Rationale**: RBAC ensures that users have access only to the data and functionalities they need, minimizing the risk of unauthorized actions.
- **Functional Requirements**:
  - The system shall assign roles to users based on their position in the workspace hierarchy.
  - The system shall enforce role-based access control to restrict access to certain features and data.

#### 3.3.3 Reliability

**3.3.3.1 Fault Tolerance**

- **Requirement ID**: QoS-007
- **Description**: The system shall be fault-tolerant, ensuring continuous operation in the event of component failures.
- **Rationale**: Fault tolerance is crucial for maintaining system availability and reliability, especially in critical healthcare environments.
- **Functional Requirements**:
  - The system shall implement redundancy for critical components (e.g., database, server).
  - The system shall automatically failover to backup components in the event of a failure.

**3.3.3.2 Error Handling**

- **Requirement ID**: QoS-008
- **Description**: The system shall handle errors gracefully, providing meaningful error messages and logging detailed error information.
- **Rationale**: Proper error handling improves user experience and aids in troubleshooting and debugging.
- **Functional Requirements**:
  - The system shall display meaningful error messages to users.
  - The system shall log detailed error information for troubleshooting.

#### 3.3.4 Availability

**3.3.4.1 System Uptime**

- **Requirement ID**: QoS-009
- **Description**: The system shall maintain an uptime of 99.9% (three nines).
- **Rationale**: High availability is essential to ensure continuous access to critical data and functionalities, minimizing downtime.
- **Functional Requirements**:
  - The system shall maintain an uptime of 99.9%.
  - The system shall implement monitoring and alerting for system health and performance.

**3.3.4.2 Disaster Recovery**

- **Requirement ID**: QoS-010
- **Description**: The system shall support disaster recovery, ensuring data integrity and system availability in the event of a catastrophic failure.
- **Rationale**: Disaster recovery is essential to ensure business continuity and data integrity in the event of a catastrophic failure.
- **Functional Requirements**:
  - The system shall implement regular data backups.
  - The system shall support data restoration from backups.
  - The system shall implement a disaster recovery plan.

### 3.4 Compliance

#### 3.4.1 Report Format

**3.4.1.1 Standard Report Format**

- **Requirement ID**: COM-001
- **Description**: The system shall generate reports in a standard format compliant with healthcare regulations.
- **Rationale**: Compliance with healthcare regulations ensures that the system meets legal and industry standards for report generation.
- **Functional Requirements**:
  - The system shall generate reports in PDF and CSV formats.
  - The system shall include mandatory fields such as patient name, ventilator ID, and date of report generation.
  - The system shall ensure that report formats are consistent across all generated reports.

#### 3.4.2 Data Naming

**3.4.2.1 Standard Data Naming Conventions**

- **Requirement ID**: COM-002
- **Description**: The system shall adhere to standard data naming conventions for all data fields.
- **Rationale**: Standard data naming conventions ensure consistency and clarity in data management, facilitating compliance with regulatory requirements.
- **Functional Requirements**:
  - The system shall use camelCase for variable names (e.g., patientName, ventilatorId).
  - The system shall use snake_case for database column names (e.g., patient_name, ventilator_id).
  - The system shall ensure that all data fields are named according to predefined conventions.

#### 3.4.3 Accounting Procedures

**3.4.3.1 Audit Trail for Financial Transactions**

- **Requirement ID**: COM-003
- **Description**: The system shall maintain an audit trail for all financial transactions.
- **Rationale**: An audit trail for financial transactions is required to comply with accounting regulations and ensure transparency and accountability.
- **Functional Requirements**:
  - The system shall record all financial transactions in an audit trail.
  - The system shall include details such as transaction type, amount, date, and user responsible.
  - The system shall ensure that the audit trail is immutable and cannot be altered.

#### 3.4.4 Audit Tracing

**3.4.4.1 Audit Tracing for Data Changes**

- **Requirement ID**: COM-004
- **Description**: The system shall maintain an audit trail for all changes to critical data fields.
- **Rationale**: Audit tracing for data changes is necessary to comply with regulatory requirements and ensure data integrity.
- **Functional Requirements**:
  - The system shall record all changes to critical data fields (e.g., patient records, ventilator settings) in an audit trail.
  - The system shall include before and after values for each change.
  - The system shall ensure that the audit trail is accessible for review and compliance checks.

**3.4.4.2 Audit Tracing for User Activities**

- **Requirement ID**: COM-005
- **Description**: The system shall maintain an audit trail for all user activities.
- **Rationale**: Audit tracing for user activities is necessary to comply with regulatory requirements and ensure accountability.
- **Functional Requirements**:
  - The system shall record all user activities (e.g., logins, data modifications, configuration changes) in an audit trail.
  - The system shall include details such as user ID, activity type, date, and time.
  - The system shall ensure that the audit trail is accessible for review and compliance checks.

### 3.5 Design and Implementation

#### 3.5.1 Installation

**3.5.1.1 Platform Compatibility**

- **Requirement ID**: DI-001
- **Description**: The software shall be compatible with the target implementation platform.
- **Rationale**: Ensuring compatibility with the target platform ensures smooth installation and operation of the software.
- **Functional Requirements**:
  - The software shall run on the specified operating system (e.g., Linux, Windows).
  - The software shall support the specified database system (e.g., PostgreSQL, MySQL).
  - The software shall be tested on the target platform before deployment.

**3.5.1.2 Installation Process**

- **Requirement ID**: DI-002
- **Description**: The installation process shall be straightforward and well-documented.
- **Rationale**: A straightforward installation process reduces the likelihood of errors and ensures that the software can be installed quickly and efficiently.
- **Functional Requirements**:
  - The installation process shall include a step-by-step guide.
  - The installation process shall be automated where possible.
  - The installation process shall include error handling and recovery mechanisms.

#### 3.5.2 Distribution

**3.5.2.1 Geographically Distributed Structure**

- **Requirement ID**: DI-003
- **Description**: The software shall be distributed to fit the geographically distributed structure of the host organization.
- **Rationale**: A distributed structure ensures that the software can be deployed across multiple locations, facilitating efficient data processing and device control.
- **Functional Requirements**:
  - The software shall support distributed deployment across multiple servers.
  - The software shall ensure data synchronization across distributed locations.
  - The software shall support load balancing across distributed servers.

**3.5.2.2 Data Distribution**

- **Requirement ID**: DI-004
- **Description**: The software shall distribute data processing tasks to fit the distribution of data.
- **Rationale**: Distributing data processing tasks ensures efficient handling of large datasets and reduces latency.
- **Functional Requirements**:
  - The software shall distribute data processing tasks based on data location.
  - The software shall ensure data consistency across distributed processing tasks.
  - The software shall support parallel processing for distributed data.

#### 3.5.3 Maintainability

**3.5.3.1 Modularity**

- **Requirement ID**: DI-005
- **Description**: The software shall be designed with modularity to facilitate ease of maintenance.
- **Rationale**: Modular design allows for easier updates, bug fixes, and enhancements, reducing the overall cost of maintenance.
- **Functional Requirements**:
  - The software shall be divided into independent modules.
  - Each module shall have well-defined interfaces.
  - Changes to one module shall not affect other modules.

**3.5.3.2 Complexity Limitation**

- **Requirement ID**: DI-006
- **Description**: The software shall limit complexity to ensure ease of maintenance.
- **Rationale**: Limiting complexity reduces the likelihood of errors and makes the software easier to understand and maintain.
- **Functional Requirements**:
  - The software shall adhere to the principle of simplicity.
  - The software shall avoid unnecessary complexity in design and implementation.
  - The software shall be documented to explain complex parts.

#### 3.5.4 Reusability

**3.5.4.1 Component Reusability**

- **Requirement ID**: DI-007
- **Description**: The software shall be designed with reusable components to reduce development time and cost.
- **Rationale**: Reusable components reduce redundancy and facilitate faster development and deployment of new features.
- **Functional Requirements**:
  - The software shall use reusable components where possible.
  - Each component shall be designed to be independent and configurable.
  - The software shall provide a library of reusable components.

**3.5.4.2 Code Reusability**

- **Requirement ID**: DI-008
- **Description**: The software shall be designed with reusable code to reduce development time and cost.
- **Rationale**: Reusable code reduces redundancy and facilitates faster development and deployment of new features.
- **Functional Requirements**:
  - The software shall use reusable code patterns where possible.
  - The software shall follow coding standards to ensure code reusability.
  - The software shall provide a repository of reusable code snippets.

#### 3.5.5 Portability

**3.5.5.1 Cross-Platform Compatibility**

- **Requirement ID**: DI-009
- **Description**: The software shall be designed to be portable across different host machines and operating systems.
- **Rationale**: Portability ensures that the software can be deployed on various platforms without significant modifications.
- **Functional Requirements**:
  - The software shall be compatible with multiple operating systems (e.g., Linux, Windows, macOS).
  - The software shall use platform-independent libraries and frameworks.
  - The software shall be tested on multiple platforms before deployment.

**3.5.5.2 Language Independence**

- **Requirement ID**: DI-010
- **Description**: The software shall be designed to be language-independent, allowing for future translations and localization.
- **Rationale**: Language independence ensures that the software can be easily translated and localized for different regions and languages.
- **Functional Requirements**:
  - The software shall use language-independent data formats (e.g., JSON, XML).
  - The software shall support internationalization (i18n) and localization (l10n).
  - The software shall be tested for language compatibility before deployment.

#### 3.5.6 Cost

TBD

#### 3.5.7 Deadline

TBD

### 3.6 Flow of Events

### Detailed Flow of Events Between System Components

This section provides a detailed flow of events between the major components of JeevanConnect. The flow of events is described for key functionalities, including user management, workspace management, ventilator management, patient management, alerts and notifications, and data analytics.

#### 1. User Management

**1.1 User Account Creation**

1. **User Accesses Sign-Up Form**: The user accesses the sign-up form via the mobile application or web interface.
2. **User Fills Out Form**: The user fills out the sign-up form with required details (name, email, password).
3. **Form Submission**: The user submits the form.
4. **Backend Server Receives Request**: The backend server receives the sign-up request.
5. **OTP Generation and Email**: The backend server generates an OTP and sends it to the user's email.
6. **User Verifies OTP**: The user verifies the OTP.
7. **Account Creation**: The backend server creates the user account and stores the user details in the database.
8. **User Login**: The user logs in to the system.

**1.2 Workspace Invitation and Approval**

**1.2.1 Admin Invites User**

1. **Admin Invites User**: The workspace admin invites a user to join the workspace via the web interface.
2. **Invitation Email**: The backend server sends an invitation email to the invited user.
3. **User Accepts Invitation**: The user accepts the invitation.
4. **Admin Approves User**: The workspace admin approves the invited user via the web interface.
5. **User Added to Workspace**: The backend server adds the user to the workspace and updates the database.

**1.2.2 User Requests to Join Workspace**

1. **User Requests to Join Workspace**: The user requests to join the workspace via the web interface.
2. **Request Notification**: The backend server sends a notification to the workspace admin.
3. **Admin Approves Request**: The workspace admin approves the user's request via the web interface.
4. **User Added to Workspace**: The backend server adds the user to the workspace and updates the database.

#### 2. Workspace Management

**2.1 Workspace Creation**

1. **Admin Accesses Workspace Creation Form**: The workspace admin accesses the workspace creation form via the web interface.
2. **Admin Fills Out Form**: The admin fills out the form with workspace details (name, description).
3. **Form Submission**: The admin submits the form.
4. **Backend Server Receives Request**: The backend server receives the workspace creation request.
5. **Verification Process Initiated**: The backend server initiates a verification process for the workspace creation request.
6. **Successful Verification**: Upon successful verification, the backend server creates the workspace and stores the details in the database.
7. **Unsuccessful Verification**: Upon unsuccessful verification, the backend server denies the workspace creation request and notifies the workspace admin.
8. **Admin Assigned as Admin**: The backend server assigns the workspace admin as the admin of the newly created workspace.

**2.2 Department Management**

1. **Admin Accesses Department Management Interface**: The workspace admin accesses the department management interface via the web interface.
2. **Admin Creates Department**: The admin creates a new department by filling out the department creation form.
3. **Form Submission**: The admin submits the form.
4. **Backend Server Receives Request**: The backend server receives the department creation request.
5. **Department Creation**: The backend server creates the department and stores the details in the database.
6. **Admin Assigns Department Admin**: The admin assigns a department admin.

#### 3. Ventilator Management

**3.1 Ventilator Registration**

1. **Admin Accesses Ventilator Registration Form**: The workspace admin accesses the ventilator registration form via the web interface.
2. **Admin Fills Out Form**: The admin fills out the form with ventilator details (serial number, model number, location).
3. **Form Submission**: The admin submits the form.
4. **Backend Server Receives Request**: The backend server receives the ventilator registration request.
5. **Ventilator Registration**: The backend server registers the ventilator and stores the details in the database.

**3.2 Ventilator Monitoring**

1. **Ventilator Sends Data**: The ventilator sends real-time data to the backend server via secure IoT protocols (e.g., MQTT, CoAP).
2. **Backend Server Receives Data**: The backend server receives the real-time data.
3. **Data Processing**: The backend server processes the data and stores it in the database.
4. **Dashboard Update**: The backend server updates the dashboard with real-time data.
5. **User Views Dashboard**: The user views the real-time data on the dashboard via the mobile application or web interface.

#### 4. Patient Management

**4.1 Patient Registration**

1. **Admin Accesses Patient Registration Form**: The workspace admin accesses the patient registration form via the web interface.
2. **Admin Fills Out Form**: The admin fills out the form with patient details (name, medical history, assigned ventilator).
3. **Form Submission**: The admin submits the form.
4. **Backend Server Receives Request**: The backend server receives the patient registration request.
5. **Patient Registration**: The backend server registers the patient and stores the details in the database.

**4.2 Patient Monitoring**

1. **Ventilator Sends Data**: The ventilator sends real-time data to the backend server via secure IoT protocols (e.g., MQTT, CoAP).
2. **Backend Server Receives Data**: The backend server receives the real-time data.
3. **Data Processing**: The backend server processes the data and stores it in the database.
4. **Dashboard Update**: The backend server updates the dashboard with real-time data.
5. **User Views Dashboard**: The user views the real-time data on the dashboard via the mobile application or web interface.

#### 5. Alerts and Notifications

**5.1 Alert Generation**

1. **Critical Event Detection**: The backend server detects a critical event based on predefined thresholds.
2. **Alert Generation**: The backend server generates an alert.
3. **Notification Delivery**: The backend server sends notifications to authorized users via SMS, email, or push notifications.

**5.2 Notification Preferences**

1. **User Accesses Notification Settings**: The user accesses the notification settings via the mobile application or web interface.
2. **User Updates Preferences**: The user updates the notification preferences.
3. **Form Submission**: The user submits the form.
4. **Backend Server Receives Request**: The backend server receives the notification preferences update request.
5. **Preferences Update**: The backend server updates the notification preferences in the database.

#### 6. Data Analytics

**6.1 Data Collection**

1. **Ventilator Sends Data**: The ventilator sends real-time data to the backend server via secure IoT protocols (e.g., MQTT, CoAP).
2. **Backend Server Receives Data**: The backend server receives the real-time data.
3. **Data Processing**: The backend server processes the data and stores it in the database.

**6.2 Data Analysis**

1. **User Requests Report**: The user requests a report via the mobile application or web interface.
2. **Backend Server Receives Request**: The backend server receives the report request.
3. **Data Retrieval**: The backend server retrieves historical data from the database.
4. **Data Analysis**: The backend server analyzes the data to identify trends and patterns.
5. **Report Generation**: The backend server generates the report.
6. **Report Delivery**: The backend server provides the report to the user in the requested format (e.g., PDF, CSV).

```mermaid
sequenceDiagram
    participant User
    participant MobileApp
    participant WebInterface
    participant BackendServer
    participant Database
    participant Ventilator
    participant HMS/EHR

    Note over User,BackendServer: User Management
    User->>MobileApp: Accesses Sign-Up Form
    User->>WebInterface: Accesses Sign-Up Form
    MobileApp->>BackendServer: Submits Sign-Up Form
    WebInterface->>BackendServer: Submits Sign-Up Form
    BackendServer->>BackendServer: Generates OTP
    BackendServer->>User: Sends OTP via Email
    User->>BackendServer: Verifies OTP
    BackendServer->>Database: Stores User Details
    User->>MobileApp: Logs In
    User->>WebInterface: Logs In

    Note over User,BackendServer: Workspace Invitation and Approval
    User->>WebInterface: Accepts Invitation
    WebInterface->>BackendServer: Submits Invitation Acceptance
    BackendServer->>BackendServer: Approves User
    BackendServer->>Database: Updates Workspace Membership

    Note over User,BackendServer: Join Workspace Request
    User->>WebInterface: Send request to join workspace
    WebInterface->>BackendServer: Submits request to Admin
    BackendServer->>BackendServer: Approves User
    BackendServer->>Database: Updates Workspace Membership

    Note over User,BackendServer: Workspace Creation
    User->>WebInterface: Accesses Workspace Creation Form
    WebInterface->>BackendServer: Submits Workspace Creation Form
    BackendServer->>BackendServer: Initiates Verification Process
    BackendServer->>BackendServer: Successful Verification
    BackendServer->>Database: Stores Workspace Details
    BackendServer->>BackendServer: Assigns Admin
    BackendServer->>BackendServer: Unsuccessful Verification
    BackendServer->>User: Notify Admin

    Note over User,BackendServer: Department Management
    User->>WebInterface: Accesses Department Management Interface
    WebInterface->>BackendServer: Submits Department Creation Form
    BackendServer->>Database: Stores Department Details
    BackendServer->>BackendServer: Assigns Department Admin

    Note over Ventilator,BackendServer: Ventilator Registration
    User->>WebInterface: Accesses Ventilator Registration Form
    WebInterface->>BackendServer: Submits Ventilator Registration Form
    BackendServer->>Database: Stores Ventilator Details

    Note over Ventilator,BackendServer: Ventilator Monitoring
    Ventilator->>BackendServer: Sends Real-Time Data
    BackendServer->>Database: Stores Real-Time Data
    BackendServer->>MobileApp: Updates Dashboard
    BackendServer->>WebInterface: Updates Dashboard
    User->>MobileApp: Views Dashboard
    User->>WebInterface: Views Dashboard

    Note over User,BackendServer: Patient Registration
    User->>WebInterface: Accesses Patient Registration Form
    WebInterface->>BackendServer: Submits Patient Registration Form
    BackendServer->>Database: Stores Patient Details

    Note over Ventilator,BackendServer: Patient Monitoring
    Ventilator->>BackendServer: Sends Real-Time Data
    BackendServer->>Database: Stores Real-Time Data
    BackendServer->>MobileApp: Updates Dashboard
    BackendServer->>WebInterface: Updates Dashboard
    User->>MobileApp: Views Dashboard
    User->>WebInterface: Views Dashboard

    Note over BackendServer: Alert Generation
    BackendServer->>BackendServer: Detects Critical Event
    BackendServer->>User: Sends Alert via SMS/Email/Push

    Note over User,BackendServer: Notification Preferences
    User->>MobileApp: Accesses Notification Settings
    User->>WebInterface: Accesses Notification Settings
    MobileApp->>BackendServer: Submits Notification Preferences
    WebInterface->>BackendServer: Submits Notification Preferences
    BackendServer->>Database: Updates Notification Preferences

    Note over Ventilator,BackendServer: Data Collection
    Ventilator->>BackendServer: Sends Real-Time Data
    BackendServer->>Database: Stores Real-Time Data

    Note over User,BackendServer: Data Analysis
    User->>MobileApp: Requests Report
    User->>WebInterface: Requests Report
    MobileApp->>BackendServer: Submits Report Request
    WebInterface->>BackendServer: Submits Report Request
    BackendServer->>Database: Retrieves Historical Data
    BackendServer->>BackendServer: Analyzes Data
    BackendServer->>User: Provides Report (PDF/CSV)
```

<svg aria-roledescription="sequence" role="graphics-document document" viewBox="-50 -10 1772 4039" style="max-width: 1772px;" xmlns="http://www.w3.org/2000/svg" width="100%" id="export-svg"><style xmlns="http://www.w3.org/1999/xhtml">@import url("https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.0/css/all.min.css"); p {margin: 0;}</style><g><rect class="actor actor-bottom" ry="3" rx="3" name="HMS/EHR" height="65" width="150" stroke="#666" fill="#eaeaea" y="3953" x="1522"/><text class="actor actor-box" alignment-baseline="central" dominant-baseline="central" style="text-anchor: middle; font-size: 16px; font-weight: 400;" y="3985.5" x="1597"><tspan dy="0" x="1597">HMS/EHR</tspan></text></g><g><rect class="actor actor-bottom" ry="3" rx="3" name="Ventilator" height="65" width="150" stroke="#666" fill="#eaeaea" y="3953" x="1322"/><text class="actor actor-box" alignment-baseline="central" dominant-baseline="central" style="text-anchor: middle; font-size: 16px; font-weight: 400;" y="3985.5" x="1397"><tspan dy="0" x="1397">Ventilator</tspan></text></g><g><rect class="actor actor-bottom" ry="3" rx="3" name="Database" height="65" width="150" stroke="#666" fill="#eaeaea" y="3953" x="1122"/><text class="actor actor-box" alignment-baseline="central" dominant-baseline="central" style="text-anchor: middle; font-size: 16px; font-weight: 400;" y="3985.5" x="1197"><tspan dy="0" x="1197">Database</tspan></text></g><g><rect class="actor actor-bottom" ry="3" rx="3" name="BackendServer" height="65" width="150" stroke="#666" fill="#eaeaea" y="3953" x="816"/><text class="actor actor-box" alignment-baseline="central" dominant-baseline="central" style="text-anchor: middle; font-size: 16px; font-weight: 400;" y="3985.5" x="891"><tspan dy="0" x="891">BackendServer</tspan></text></g><g><rect class="actor actor-bottom" ry="3" rx="3" name="WebInterface" height="65" width="150" stroke="#666" fill="#eaeaea" y="3953" x="485"/><text class="actor actor-box" alignment-baseline="central" dominant-baseline="central" style="text-anchor: middle; font-size: 16px; font-weight: 400;" y="3985.5" x="560"><tspan dy="0" x="560">WebInterface</tspan></text></g><g><rect class="actor actor-bottom" ry="3" rx="3" name="MobileApp" height="65" width="150" stroke="#666" fill="#eaeaea" y="3953" x="285"/><text class="actor actor-box" alignment-baseline="central" dominant-baseline="central" style="text-anchor: middle; font-size: 16px; font-weight: 400;" y="3985.5" x="360"><tspan dy="0" x="360">MobileApp</tspan></text></g><g><rect class="actor actor-bottom" ry="3" rx="3" name="User" height="65" width="150" stroke="#666" fill="#eaeaea" y="3953" x="0"/><text class="actor actor-box" alignment-baseline="central" dominant-baseline="central" style="text-anchor: middle; font-size: 16px; font-weight: 400;" y="3985.5" x="75"><tspan dy="0" x="75">User</tspan></text></g><g><line data-id="HMS/EHR" data-et="life-line" name="HMS/EHR" stroke="#999" stroke-width="0.5px" class="actor-line 200" y2="3953" x2="1597" y1="65" x1="1597" id="actor97"/><g data-id="HMS/EHR" data-et="participant" id="root-97"><rect class="actor actor-top" ry="3" rx="3" name="HMS/EHR" height="65" width="150" stroke="#666" fill="#eaeaea" y="0" x="1522"/><text class="actor actor-box" alignment-baseline="central" dominant-baseline="central" style="text-anchor: middle; font-size: 16px; font-weight: 400;" y="32.5" x="1597"><tspan dy="0" x="1597">HMS/EHR</tspan></text></g></g><g><line data-id="Ventilator" data-et="life-line" name="Ventilator" stroke="#999" stroke-width="0.5px" class="actor-line 200" y2="3953" x2="1397" y1="65" x1="1397" id="actor96"/><g data-id="Ventilator" data-et="participant" id="root-96"><rect class="actor actor-top" ry="3" rx="3" name="Ventilator" height="65" width="150" stroke="#666" fill="#eaeaea" y="0" x="1322"/><text class="actor actor-box" alignment-baseline="central" dominant-baseline="central" style="text-anchor: middle; font-size: 16px; font-weight: 400;" y="32.5" x="1397"><tspan dy="0" x="1397">Ventilator</tspan></text></g></g><g><line data-id="Database" data-et="life-line" name="Database" stroke="#999" stroke-width="0.5px" class="actor-line 200" y2="3953" x2="1197" y1="65" x1="1197" id="actor95"/><g data-id="Database" data-et="participant" id="root-95"><rect class="actor actor-top" ry="3" rx="3" name="Database" height="65" width="150" stroke="#666" fill="#eaeaea" y="0" x="1122"/><text class="actor actor-box" alignment-baseline="central" dominant-baseline="central" style="text-anchor: middle; font-size: 16px; font-weight: 400;" y="32.5" x="1197"><tspan dy="0" x="1197">Database</tspan></text></g></g><g><line data-id="BackendServer" data-et="life-line" name="BackendServer" stroke="#999" stroke-width="0.5px" class="actor-line 200" y2="3953" x2="891" y1="65" x1="891" id="actor94"/><g data-id="BackendServer" data-et="participant" id="root-94"><rect class="actor actor-top" ry="3" rx="3" name="BackendServer" height="65" width="150" stroke="#666" fill="#eaeaea" y="0" x="816"/><text class="actor actor-box" alignment-baseline="central" dominant-baseline="central" style="text-anchor: middle; font-size: 16px; font-weight: 400;" y="32.5" x="891"><tspan dy="0" x="891">BackendServer</tspan></text></g></g><g><line data-id="WebInterface" data-et="life-line" name="WebInterface" stroke="#999" stroke-width="0.5px" class="actor-line 200" y2="3953" x2="560" y1="65" x1="560" id="actor93"/><g data-id="WebInterface" data-et="participant" id="root-93"><rect class="actor actor-top" ry="3" rx="3" name="WebInterface" height="65" width="150" stroke="#666" fill="#eaeaea" y="0" x="485"/><text class="actor actor-box" alignment-baseline="central" dominant-baseline="central" style="text-anchor: middle; font-size: 16px; font-weight: 400;" y="32.5" x="560"><tspan dy="0" x="560">WebInterface</tspan></text></g></g><g><line data-id="MobileApp" data-et="life-line" name="MobileApp" stroke="#999" stroke-width="0.5px" class="actor-line 200" y2="3953" x2="360" y1="65" x1="360" id="actor92"/><g data-id="MobileApp" data-et="participant" id="root-92"><rect class="actor actor-top" ry="3" rx="3" name="MobileApp" height="65" width="150" stroke="#666" fill="#eaeaea" y="0" x="285"/><text class="actor actor-box" alignment-baseline="central" dominant-baseline="central" style="text-anchor: middle; font-size: 16px; font-weight: 400;" y="32.5" x="360"><tspan dy="0" x="360">MobileApp</tspan></text></g></g><g><line data-id="User" data-et="life-line" name="User" stroke="#999" stroke-width="0.5px" class="actor-line 200" y2="3953" x2="75" y1="65" x1="75" id="actor91"/><g data-id="User" data-et="participant" id="root-91"><rect class="actor actor-top" ry="3" rx="3" name="User" height="65" width="150" stroke="#666" fill="#eaeaea" y="0" x="0"/><text class="actor actor-box" alignment-baseline="central" dominant-baseline="central" style="text-anchor: middle; font-size: 16px; font-weight: 400;" y="32.5" x="75"><tspan dy="0" x="75">User</tspan></text></g></g><style>#export-svg{font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:14px;fill:#333;}#export-svg .error-icon{fill:#ffffff;}#export-svg .error-text{fill:#000000;stroke:#000000;}#export-svg .edge-thickness-normal{stroke-width:1px;}#export-svg .edge-thickness-thick{stroke-width:3.5px;}#export-svg .edge-pattern-solid{stroke-dasharray:0;}#export-svg .edge-thickness-invisible{stroke-width:0;fill:none;}#export-svg .edge-pattern-dashed{stroke-dasharray:3;}#export-svg .edge-pattern-dotted{stroke-dasharray:2;}#export-svg .marker{fill:#000000;stroke:#000000;}#export-svg .marker.cross{stroke:#000000;}#export-svg svg{font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:14px;}#export-svg p{margin:0;}#export-svg .actor{stroke:hsl(0, 0%, 70%);fill:#ffffff;}#export-svg text.actor&gt;tspan{fill:#333;stroke:none;}#export-svg .actor-line{stroke:hsl(0, 0%, 70%);}#export-svg .messageLine0{stroke-width:1.5;stroke-dasharray:none;stroke:#333;}#export-svg .messageLine1{stroke-width:1.5;stroke-dasharray:2,2;stroke:#333;}#export-svg #arrowhead path{fill:#333;stroke:#333;}#export-svg .sequenceNumber{fill:#ffffff;}#export-svg #sequencenumber{fill:#333;}#export-svg #crosshead path{fill:#333;stroke:#333;}#export-svg .messageText{fill:#333;stroke:none;}#export-svg .labelBox{stroke:hsl(0, 0%, 70%);fill:#ffffff;}#export-svg .labelText,#export-svg .labelText&gt;tspan{fill:#333;stroke:none;}#export-svg .loopText,#export-svg .loopText&gt;tspan{fill:#333;stroke:none;}#export-svg .loopLine{stroke-width:2px;stroke-dasharray:2,2;stroke:hsl(0, 0%, 70%);fill:hsl(0, 0%, 70%);}#export-svg .note{stroke:hsl(52.6829268293, 60%, 73.9215686275%);fill:#fff5ad;}#export-svg .noteText,#export-svg .noteText&gt;tspan{fill:#333;stroke:none;}#export-svg .activation0{fill:hsl(-120, 0%, 80%);stroke:hsl(-120, 0%, 70%);}#export-svg .activation1{fill:hsl(-120, 0%, 80%);stroke:hsl(-120, 0%, 70%);}#export-svg .activation2{fill:hsl(-120, 0%, 80%);stroke:hsl(-120, 0%, 70%);}#export-svg .actorPopupMenu{position:absolute;}#export-svg .actorPopupMenuPanel{position:absolute;fill:#ffffff;box-shadow:0px 8px 16px 0px rgba(0,0,0,0.2);filter:drop-shadow(3px 5px 2px rgb(0 0 0 / 0.4));}#export-svg .actor-man line{stroke:hsl(0, 0%, 70%);fill:#ffffff;}#export-svg .actor-man circle,#export-svg line{stroke:hsl(0, 0%, 70%);fill:#ffffff;stroke-width:2px;}#export-svg .node .neo-node{stroke:#000000;}#export-svg [data-look="neo"].node rect,#export-svg [data-look="neo"].cluster rect,#export-svg [data-look="neo"].node polygon{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node rect,#export-svg [data-look="neo"].node polygon,#export-svg [data-look="neo"].node path{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node .neo-line path{stroke:hsl(0, 0%, 70%);filter:none;}#export-svg [data-look="neo"].node circle{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node circle .state-start{fill:#000000;}#export-svg [data-look="neo"].statediagram-cluster rect{fill:#ffffff;stroke:url(#export-svg-gradient);stroke-width:1px;}#export-svg [data-look="neo"].icon-shape .icon{fill:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].icon-shape .icon-neo path{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg :root{--mermaid-font-family:"trebuchet ms",verdana,arial,sans-serif;}</style><g/><defs><symbol height="24" width="24" id="computer"><path d="M2 2v13h20v-13h-20zm18 11h-16v-9h16v9zm-10.228 6l.466-1h3.524l.467 1h-4.457zm14.228 3h-24l2-6h2.104l-1.33 4h18.45l-1.297-4h2.073l2 6zm-5-10h-14v-7h14v7z" transform="scale(.5)"/></symbol></defs><defs><symbol clip-rule="evenodd" fill-rule="evenodd" id="database"><path d="M12.258.001l.256.004.255.005.253.008.251.01.249.012.247.015.246.016.242.019.241.02.239.023.236.024.233.027.231.028.229.031.225.032.223.034.22.036.217.038.214.04.211.041.208.043.205.045.201.046.198.048.194.05.191.051.187.053.183.054.18.056.175.057.172.059.168.06.163.061.16.063.155.064.15.066.074.033.073.033.071.034.07.034.069.035.068.035.067.035.066.035.064.036.064.036.062.036.06.036.06.037.058.037.058.037.055.038.055.038.053.038.052.038.051.039.05.039.048.039.047.039.045.04.044.04.043.04.041.04.04.041.039.041.037.041.036.041.034.041.033.042.032.042.03.042.029.042.027.042.026.043.024.043.023.043.021.043.02.043.018.044.017.043.015.044.013.044.012.044.011.045.009.044.007.045.006.045.004.045.002.045.001.045v17l-.001.045-.002.045-.004.045-.006.045-.007.045-.009.044-.011.045-.012.044-.013.044-.015.044-.017.043-.018.044-.02.043-.021.043-.023.043-.024.043-.026.043-.027.042-.029.042-.03.042-.032.042-.033.042-.034.041-.036.041-.037.041-.039.041-.04.041-.041.04-.043.04-.044.04-.045.04-.047.039-.048.039-.05.039-.051.039-.052.038-.053.038-.055.038-.055.038-.058.037-.058.037-.06.037-.06.036-.062.036-.064.036-.064.036-.066.035-.067.035-.068.035-.069.035-.07.034-.071.034-.073.033-.074.033-.15.066-.155.064-.16.063-.163.061-.168.06-.172.059-.175.057-.18.056-.183.054-.187.053-.191.051-.194.05-.198.048-.201.046-.205.045-.208.043-.211.041-.214.04-.217.038-.22.036-.223.034-.225.032-.229.031-.231.028-.233.027-.236.024-.239.023-.241.02-.242.019-.246.016-.247.015-.249.012-.251.01-.253.008-.255.005-.256.004-.258.001-.258-.001-.256-.004-.255-.005-.253-.008-.251-.01-.249-.012-.247-.015-.245-.016-.243-.019-.241-.02-.238-.023-.236-.024-.234-.027-.231-.028-.228-.031-.226-.032-.223-.034-.22-.036-.217-.038-.214-.04-.211-.041-.208-.043-.204-.045-.201-.046-.198-.048-.195-.05-.19-.051-.187-.053-.184-.054-.179-.056-.176-.057-.172-.059-.167-.06-.164-.061-.159-.063-.155-.064-.151-.066-.074-.033-.072-.033-.072-.034-.07-.034-.069-.035-.068-.035-.067-.035-.066-.035-.064-.036-.063-.036-.062-.036-.061-.036-.06-.037-.058-.037-.057-.037-.056-.038-.055-.038-.053-.038-.052-.038-.051-.039-.049-.039-.049-.039-.046-.039-.046-.04-.044-.04-.043-.04-.041-.04-.04-.041-.039-.041-.037-.041-.036-.041-.034-.041-.033-.042-.032-.042-.03-.042-.029-.042-.027-.042-.026-.043-.024-.043-.023-.043-.021-.043-.02-.043-.018-.044-.017-.043-.015-.044-.013-.044-.012-.044-.011-.045-.009-.044-.007-.045-.006-.045-.004-.045-.002-.045-.001-.045v-17l.001-.045.002-.045.004-.045.006-.045.007-.045.009-.044.011-.045.012-.044.013-.044.015-.044.017-.043.018-.044.02-.043.021-.043.023-.043.024-.043.026-.043.027-.042.029-.042.03-.042.032-.042.033-.042.034-.041.036-.041.037-.041.039-.041.04-.041.041-.04.043-.04.044-.04.046-.04.046-.039.049-.039.049-.039.051-.039.052-.038.053-.038.055-.038.056-.038.057-.037.058-.037.06-.037.061-.036.062-.036.063-.036.064-.036.066-.035.067-.035.068-.035.069-.035.07-.034.072-.034.072-.033.074-.033.151-.066.155-.064.159-.063.164-.061.167-.06.172-.059.176-.057.179-.056.184-.054.187-.053.19-.051.195-.05.198-.048.201-.046.204-.045.208-.043.211-.041.214-.04.217-.038.22-.036.223-.034.226-.032.228-.031.231-.028.234-.027.236-.024.238-.023.241-.02.243-.019.245-.016.247-.015.249-.012.251-.01.253-.008.255-.005.256-.004.258-.001.258.001zm-9.258 20.499v.01l.001.021.003.021.004.022.005.021.006.022.007.022.009.023.01.022.011.023.012.023.013.023.015.023.016.024.017.023.018.024.019.024.021.024.022.025.023.024.024.025.052.049.056.05.061.051.066.051.07.051.075.051.079.052.084.052.088.052.092.052.097.052.102.051.105.052.11.052.114.051.119.051.123.051.127.05.131.05.135.05.139.048.144.049.147.047.152.047.155.047.16.045.163.045.167.043.171.043.176.041.178.041.183.039.187.039.19.037.194.035.197.035.202.033.204.031.209.03.212.029.216.027.219.025.222.024.226.021.23.02.233.018.236.016.24.015.243.012.246.01.249.008.253.005.256.004.259.001.26-.001.257-.004.254-.005.25-.008.247-.011.244-.012.241-.014.237-.016.233-.018.231-.021.226-.021.224-.024.22-.026.216-.027.212-.028.21-.031.205-.031.202-.034.198-.034.194-.036.191-.037.187-.039.183-.04.179-.04.175-.042.172-.043.168-.044.163-.045.16-.046.155-.046.152-.047.148-.048.143-.049.139-.049.136-.05.131-.05.126-.05.123-.051.118-.052.114-.051.11-.052.106-.052.101-.052.096-.052.092-.052.088-.053.083-.051.079-.052.074-.052.07-.051.065-.051.06-.051.056-.05.051-.05.023-.024.023-.025.021-.024.02-.024.019-.024.018-.024.017-.024.015-.023.014-.024.013-.023.012-.023.01-.023.01-.022.008-.022.006-.022.006-.022.004-.022.004-.021.001-.021.001-.021v-4.127l-.077.055-.08.053-.083.054-.085.053-.087.052-.09.052-.093.051-.095.05-.097.05-.1.049-.102.049-.105.048-.106.047-.109.047-.111.046-.114.045-.115.045-.118.044-.12.043-.122.042-.124.042-.126.041-.128.04-.13.04-.132.038-.134.038-.135.037-.138.037-.139.035-.142.035-.143.034-.144.033-.147.032-.148.031-.15.03-.151.03-.153.029-.154.027-.156.027-.158.026-.159.025-.161.024-.162.023-.163.022-.165.021-.166.02-.167.019-.169.018-.169.017-.171.016-.173.015-.173.014-.175.013-.175.012-.177.011-.178.01-.179.008-.179.008-.181.006-.182.005-.182.004-.184.003-.184.002h-.37l-.184-.002-.184-.003-.182-.004-.182-.005-.181-.006-.179-.008-.179-.008-.178-.01-.176-.011-.176-.012-.175-.013-.173-.014-.172-.015-.171-.016-.17-.017-.169-.018-.167-.019-.166-.02-.165-.021-.163-.022-.162-.023-.161-.024-.159-.025-.157-.026-.156-.027-.155-.027-.153-.029-.151-.03-.15-.03-.148-.031-.146-.032-.145-.033-.143-.034-.141-.035-.14-.035-.137-.037-.136-.037-.134-.038-.132-.038-.13-.04-.128-.04-.126-.041-.124-.042-.122-.042-.12-.044-.117-.043-.116-.045-.113-.045-.112-.046-.109-.047-.106-.047-.105-.048-.102-.049-.1-.049-.097-.05-.095-.05-.093-.052-.09-.051-.087-.052-.085-.053-.083-.054-.08-.054-.077-.054v4.127zm0-5.654v.011l.001.021.003.021.004.021.005.022.006.022.007.022.009.022.01.022.011.023.012.023.013.023.015.024.016.023.017.024.018.024.019.024.021.024.022.024.023.025.024.024.052.05.056.05.061.05.066.051.07.051.075.052.079.051.084.052.088.052.092.052.097.052.102.052.105.052.11.051.114.051.119.052.123.05.127.051.131.05.135.049.139.049.144.048.147.048.152.047.155.046.16.045.163.045.167.044.171.042.176.042.178.04.183.04.187.038.19.037.194.036.197.034.202.033.204.032.209.03.212.028.216.027.219.025.222.024.226.022.23.02.233.018.236.016.24.014.243.012.246.01.249.008.253.006.256.003.259.001.26-.001.257-.003.254-.006.25-.008.247-.01.244-.012.241-.015.237-.016.233-.018.231-.02.226-.022.224-.024.22-.025.216-.027.212-.029.21-.03.205-.032.202-.033.198-.035.194-.036.191-.037.187-.039.183-.039.179-.041.175-.042.172-.043.168-.044.163-.045.16-.045.155-.047.152-.047.148-.048.143-.048.139-.05.136-.049.131-.05.126-.051.123-.051.118-.051.114-.052.11-.052.106-.052.101-.052.096-.052.092-.052.088-.052.083-.052.079-.052.074-.051.07-.052.065-.051.06-.05.056-.051.051-.049.023-.025.023-.024.021-.025.02-.024.019-.024.018-.024.017-.024.015-.023.014-.023.013-.024.012-.022.01-.023.01-.023.008-.022.006-.022.006-.022.004-.021.004-.022.001-.021.001-.021v-4.139l-.077.054-.08.054-.083.054-.085.052-.087.053-.09.051-.093.051-.095.051-.097.05-.1.049-.102.049-.105.048-.106.047-.109.047-.111.046-.114.045-.115.044-.118.044-.12.044-.122.042-.124.042-.126.041-.128.04-.13.039-.132.039-.134.038-.135.037-.138.036-.139.036-.142.035-.143.033-.144.033-.147.033-.148.031-.15.03-.151.03-.153.028-.154.028-.156.027-.158.026-.159.025-.161.024-.162.023-.163.022-.165.021-.166.02-.167.019-.169.018-.169.017-.171.016-.173.015-.173.014-.175.013-.175.012-.177.011-.178.009-.179.009-.179.007-.181.007-.182.005-.182.004-.184.003-.184.002h-.37l-.184-.002-.184-.003-.182-.004-.182-.005-.181-.007-.179-.007-.179-.009-.178-.009-.176-.011-.176-.012-.175-.013-.173-.014-.172-.015-.171-.016-.17-.017-.169-.018-.167-.019-.166-.02-.165-.021-.163-.022-.162-.023-.161-.024-.159-.025-.157-.026-.156-.027-.155-.028-.153-.028-.151-.03-.15-.03-.148-.031-.146-.033-.145-.033-.143-.033-.141-.035-.14-.036-.137-.036-.136-.037-.134-.038-.132-.039-.13-.039-.128-.04-.126-.041-.124-.042-.122-.043-.12-.043-.117-.044-.116-.044-.113-.046-.112-.046-.109-.046-.106-.047-.105-.048-.102-.049-.1-.049-.097-.05-.095-.051-.093-.051-.09-.051-.087-.053-.085-.052-.083-.054-.08-.054-.077-.054v4.139zm0-5.666v.011l.001.02.003.022.004.021.005.022.006.021.007.022.009.023.01.022.011.023.012.023.013.023.015.023.016.024.017.024.018.023.019.024.021.025.022.024.023.024.024.025.052.05.056.05.061.05.066.051.07.051.075.052.079.051.084.052.088.052.092.052.097.052.102.052.105.051.11.052.114.051.119.051.123.051.127.05.131.05.135.05.139.049.144.048.147.048.152.047.155.046.16.045.163.045.167.043.171.043.176.042.178.04.183.04.187.038.19.037.194.036.197.034.202.033.204.032.209.03.212.028.216.027.219.025.222.024.226.021.23.02.233.018.236.017.24.014.243.012.246.01.249.008.253.006.256.003.259.001.26-.001.257-.003.254-.006.25-.008.247-.01.244-.013.241-.014.237-.016.233-.018.231-.02.226-.022.224-.024.22-.025.216-.027.212-.029.21-.03.205-.032.202-.033.198-.035.194-.036.191-.037.187-.039.183-.039.179-.041.175-.042.172-.043.168-.044.163-.045.16-.045.155-.047.152-.047.148-.048.143-.049.139-.049.136-.049.131-.051.126-.05.123-.051.118-.052.114-.051.11-.052.106-.052.101-.052.096-.052.092-.052.088-.052.083-.052.079-.052.074-.052.07-.051.065-.051.06-.051.056-.05.051-.049.023-.025.023-.025.021-.024.02-.024.019-.024.018-.024.017-.024.015-.023.014-.024.013-.023.012-.023.01-.022.01-.023.008-.022.006-.022.006-.022.004-.022.004-.021.001-.021.001-.021v-4.153l-.077.054-.08.054-.083.053-.085.053-.087.053-.09.051-.093.051-.095.051-.097.05-.1.049-.102.048-.105.048-.106.048-.109.046-.111.046-.114.046-.115.044-.118.044-.12.043-.122.043-.124.042-.126.041-.128.04-.13.039-.132.039-.134.038-.135.037-.138.036-.139.036-.142.034-.143.034-.144.033-.147.032-.148.032-.15.03-.151.03-.153.028-.154.028-.156.027-.158.026-.159.024-.161.024-.162.023-.163.023-.165.021-.166.02-.167.019-.169.018-.169.017-.171.016-.173.015-.173.014-.175.013-.175.012-.177.01-.178.01-.179.009-.179.007-.181.006-.182.006-.182.004-.184.003-.184.001-.185.001-.185-.001-.184-.001-.184-.003-.182-.004-.182-.006-.181-.006-.179-.007-.179-.009-.178-.01-.176-.01-.176-.012-.175-.013-.173-.014-.172-.015-.171-.016-.17-.017-.169-.018-.167-.019-.166-.02-.165-.021-.163-.023-.162-.023-.161-.024-.159-.024-.157-.026-.156-.027-.155-.028-.153-.028-.151-.03-.15-.03-.148-.032-.146-.032-.145-.033-.143-.034-.141-.034-.14-.036-.137-.036-.136-.037-.134-.038-.132-.039-.13-.039-.128-.041-.126-.041-.124-.041-.122-.043-.12-.043-.117-.044-.116-.044-.113-.046-.112-.046-.109-.046-.106-.048-.105-.048-.102-.048-.1-.05-.097-.049-.095-.051-.093-.051-.09-.052-.087-.052-.085-.053-.083-.053-.08-.054-.077-.054v4.153zm8.74-8.179l-.257.004-.254.005-.25.008-.247.011-.244.012-.241.014-.237.016-.233.018-.231.021-.226.022-.224.023-.22.026-.216.027-.212.028-.21.031-.205.032-.202.033-.198.034-.194.036-.191.038-.187.038-.183.04-.179.041-.175.042-.172.043-.168.043-.163.045-.16.046-.155.046-.152.048-.148.048-.143.048-.139.049-.136.05-.131.05-.126.051-.123.051-.118.051-.114.052-.11.052-.106.052-.101.052-.096.052-.092.052-.088.052-.083.052-.079.052-.074.051-.07.052-.065.051-.06.05-.056.05-.051.05-.023.025-.023.024-.021.024-.02.025-.019.024-.018.024-.017.023-.015.024-.014.023-.013.023-.012.023-.01.023-.01.022-.008.022-.006.023-.006.021-.004.022-.004.021-.001.021-.001.021.001.021.001.021.004.021.004.022.006.021.006.023.008.022.01.022.01.023.012.023.013.023.014.023.015.024.017.023.018.024.019.024.02.025.021.024.023.024.023.025.051.05.056.05.06.05.065.051.07.052.074.051.079.052.083.052.088.052.092.052.096.052.101.052.106.052.11.052.114.052.118.051.123.051.126.051.131.05.136.05.139.049.143.048.148.048.152.048.155.046.16.046.163.045.168.043.172.043.175.042.179.041.183.04.187.038.191.038.194.036.198.034.202.033.205.032.21.031.212.028.216.027.22.026.224.023.226.022.231.021.233.018.237.016.241.014.244.012.247.011.25.008.254.005.257.004.26.001.26-.001.257-.004.254-.005.25-.008.247-.011.244-.012.241-.014.237-.016.233-.018.231-.021.226-.022.224-.023.22-.026.216-.027.212-.028.21-.031.205-.032.202-.033.198-.034.194-.036.191-.038.187-.038.183-.04.179-.041.175-.042.172-.043.168-.043.163-.045.16-.046.155-.046.152-.048.148-.048.143-.048.139-.049.136-.05.131-.05.126-.051.123-.051.118-.051.114-.052.11-.052.106-.052.101-.052.096-.052.092-.052.088-.052.083-.052.079-.052.074-.051.07-.052.065-.051.06-.05.056-.05.051-.05.023-.025.023-.024.021-.024.02-.025.019-.024.018-.024.017-.023.015-.024.014-.023.013-.023.012-.023.01-.023.01-.022.008-.022.006-.023.006-.021.004-.022.004-.021.001-.021.001-.021-.001-.021-.001-.021-.004-.021-.004-.022-.006-.021-.006-.023-.008-.022-.01-.022-.01-.023-.012-.023-.013-.023-.014-.023-.015-.024-.017-.023-.018-.024-.019-.024-.02-.025-.021-.024-.023-.024-.023-.025-.051-.05-.056-.05-.06-.05-.065-.051-.07-.052-.074-.051-.079-.052-.083-.052-.088-.052-.092-.052-.096-.052-.101-.052-.106-.052-.11-.052-.114-.052-.118-.051-.123-.051-.126-.051-.131-.05-.136-.05-.139-.049-.143-.048-.148-.048-.152-.048-.155-.046-.16-.046-.163-.045-.168-.043-.172-.043-.175-.042-.179-.041-.183-.04-.187-.038-.191-.038-.194-.036-.198-.034-.202-.033-.205-.032-.21-.031-.212-.028-.216-.027-.22-.026-.224-.023-.226-.022-.231-.021-.233-.018-.237-.016-.241-.014-.244-.012-.247-.011-.25-.008-.254-.005-.257-.004-.26-.001-.26.001z" transform="scale(.5)"/></symbol></defs><defs><symbol height="24" width="24" id="clock"><path d="M12 2c5.514 0 10 4.486 10 10s-4.486 10-10 10-10-4.486-10-10 4.486-10 10-10zm0-2c-6.627 0-12 5.373-12 12s5.373 12 12 12 12-5.373 12-12-5.373-12-12-12zm5.848 12.459c.202.038.202.333.001.372-1.907.361-6.045 1.111-6.547 1.111-.719 0-1.301-.582-1.301-1.301 0-.512.77-5.447 1.125-7.445.034-.192.312-.181.343.014l.985 6.238 5.394 1.011z" transform="scale(.5)"/></symbol></defs><defs><marker orient="auto-start-reverse" markerHeight="12" markerWidth="12" markerUnits="userSpaceOnUse" refY="5" refX="7.9" id="arrowhead"><path d="M -1 0 L 10 5 L 0 10 z"/></marker></defs><defs><marker refY="4.5" refX="4" orient="auto" markerHeight="8" markerWidth="15" id="crosshead"><path style="stroke-dasharray: 0, 0;" d="M 1,2 L 6,7 M 6,2 L 1,7" stroke-width="1pt" stroke="#000000" fill="none"/></marker></defs><defs><marker orient="auto" markerHeight="28" markerWidth="20" refY="7" refX="15.5" id="filled-head"><path d="M 18,7 L9,13 L14,7 L9,1 Z"/></marker></defs><defs><marker orient="auto" markerHeight="40" markerWidth="60" refY="15" refX="15" id="sequencenumber"><circle r="6" cy="15" cx="15"/></marker></defs><g data-id="i6169d85a3a" data-et="note"><rect class="note" height="38" width="866" stroke="#666" fill="#EDF2AE" y="75" x="50"/><text dy="1em" class="noteText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="80" x="483"><tspan x="483">User Management</tspan></text></g><g data-id="i05ab0feb1d" data-et="note"><rect class="note" height="38" width="866" stroke="#666" fill="#EDF2AE" y="613" x="50"/><text dy="1em" class="noteText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="618" x="483"><tspan x="483">Workspace Invitation and Approval</tspan></text></g><g data-id="ic4c844a2dc" data-et="note"><rect class="note" height="38" width="866" stroke="#666" fill="#EDF2AE" y="875" x="50"/><text dy="1em" class="noteText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="880" x="483"><tspan x="483">Join Workspace Request</tspan></text></g><g data-id="ieac97aff3a" data-et="note"><rect class="note" height="38" width="866" stroke="#666" fill="#EDF2AE" y="1137" x="50"/><text dy="1em" class="noteText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="1142" x="483"><tspan x="483">Workspace Creation</tspan></text></g><g data-id="i8d3d926bcb" data-et="note"><rect class="note" height="38" width="866" stroke="#666" fill="#EDF2AE" y="1673" x="50"/><text dy="1em" class="noteText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="1678" x="483"><tspan x="483">Department Management</tspan></text></g><g data-id="i2d6792ebe0" data-et="note"><rect class="note" height="38" width="556" stroke="#666" fill="#EDF2AE" y="1935" x="866"/><text dy="1em" class="noteText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="1940" x="1144"><tspan x="1144">Ventilator Registration</tspan></text></g><g data-id="i54209b3c49" data-et="note"><rect class="note" height="38" width="556" stroke="#666" fill="#EDF2AE" y="2121" x="866"/><text dy="1em" class="noteText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="2126" x="1144"><tspan x="1144">Ventilator Monitoring</tspan></text></g><g data-id="i4c1a260717" data-et="note"><rect class="note" height="38" width="866" stroke="#666" fill="#EDF2AE" y="2445" x="50"/><text dy="1em" class="noteText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="2450" x="483"><tspan x="483">Patient Registration</tspan></text></g><g data-id="i9d59bcae8e" data-et="note"><rect class="note" height="38" width="556" stroke="#666" fill="#EDF2AE" y="2631" x="866"/><text dy="1em" class="noteText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="2636" x="1144"><tspan x="1144">Patient Monitoring</tspan></text></g><g data-id="if2d8e05e55" data-et="note"><rect class="note" height="38" width="150" stroke="#666" fill="#EDF2AE" y="2955" x="816"/><text dy="1em" class="noteText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="2960" x="891"><tspan x="891">Alert Generation</tspan></text></g><g data-id="i23017bddc0" data-et="note"><rect class="note" height="38" width="866" stroke="#666" fill="#EDF2AE" y="3125" x="50"/><text dy="1em" class="noteText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="3130" x="483"><tspan x="483">Notification Preferences</tspan></text></g><g data-id="i79955fd248" data-et="note"><rect class="note" height="38" width="556" stroke="#666" fill="#EDF2AE" y="3403" x="866"/><text dy="1em" class="noteText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="3408" x="1144"><tspan x="1144">Data Collection</tspan></text></g><g data-id="i36db4d70d3" data-et="note"><rect class="note" height="38" width="866" stroke="#666" fill="#EDF2AE" y="3543" x="50"/><text dy="1em" class="noteText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="3548" x="483"><tspan x="483">Data Analysis</tspan></text></g><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="128" x="216">Accesses Sign-Up Form</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="MobileApp" data-from="User" data-id="i79ba861478" data-et="message" class="messageLine0" y2="159" x2="356" y1="159" x1="76"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="174" x="316">Accesses Sign-Up Form</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="WebInterface" data-from="User" data-id="i90794b2480" data-et="message" class="messageLine0" y2="205" x2="556" y1="205" x1="76"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="220" x="624">Submits Sign-Up Form</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="MobileApp" data-id="i7e567f4fb6" data-et="message" class="messageLine0" y2="251" x2="887" y1="251" x1="361"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="266" x="724">Submits Sign-Up Form</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="WebInterface" data-id="i2be274dc3d" data-et="message" class="messageLine0" y2="297" x2="887" y1="297" x1="561"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="312" x="892">Generates OTP</text><path style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="BackendServer" data-id="if58ae8c988" data-et="message" class="messageLine0" d="M 892,343 C 952,333 952,373 892,363"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="388" x="485">Sends OTP via Email</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="User" data-from="BackendServer" data-id="i7878155bd5" data-et="message" class="messageLine0" y2="419" x2="79" y1="419" x1="890"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="434" x="482">Verifies OTP</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="User" data-id="iaed517d9aa" data-et="message" class="messageLine0" y2="465" x2="887" y1="465" x1="76"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="480" x="1043">Stores User Details</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="Database" data-from="BackendServer" data-id="id10309fd9f" data-et="message" class="messageLine0" y2="511" x2="1193" y1="511" x1="892"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="526" x="216">Logs In</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="MobileApp" data-from="User" data-id="ia2db7335a3" data-et="message" class="messageLine0" y2="557" x2="356" y1="557" x1="76"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="572" x="316">Logs In</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="WebInterface" data-from="User" data-id="i1a081231d6" data-et="message" class="messageLine0" y2="603" x2="556" y1="603" x1="76"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="666" x="316">Accepts Invitation</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="WebInterface" data-from="User" data-id="i4b8b40ff56" data-et="message" class="messageLine0" y2="697" x2="556" y1="697" x1="76"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="712" x="724">Submits Invitation Acceptance</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="WebInterface" data-id="ic013927c1a" data-et="message" class="messageLine0" y2="743" x2="887" y1="743" x1="561"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="758" x="892">Approves User</text><path style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="BackendServer" data-id="i248a272b08" data-et="message" class="messageLine0" d="M 892,789 C 952,779 952,819 892,809"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="834" x="1043">Updates Workspace Membership</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="Database" data-from="BackendServer" data-id="i479495f9a9" data-et="message" class="messageLine0" y2="865" x2="1193" y1="865" x1="892"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="928" x="316">Send request to join workspace</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="WebInterface" data-from="User" data-id="i648f1bb986" data-et="message" class="messageLine0" y2="959" x2="556" y1="959" x1="76"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="974" x="724">Submits request to Admin</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="WebInterface" data-id="ibc03ed2ea7" data-et="message" class="messageLine0" y2="1005" x2="887" y1="1005" x1="561"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="1020" x="892">Approves User</text><path style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="BackendServer" data-id="i6fcb2cce35" data-et="message" class="messageLine0" d="M 892,1051 C 952,1041 952,1081 892,1071"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="1096" x="1043">Updates Workspace Membership</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="Database" data-from="BackendServer" data-id="ia87dffc707" data-et="message" class="messageLine0" y2="1127" x2="1193" y1="1127" x1="892"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="1190" x="316">Accesses Workspace Creation Form</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="WebInterface" data-from="User" data-id="i69a2021e84" data-et="message" class="messageLine0" y2="1221" x2="556" y1="1221" x1="76"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="1236" x="724">Submits Workspace Creation Form</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="WebInterface" data-id="iac0d9cbaf7" data-et="message" class="messageLine0" y2="1267" x2="887" y1="1267" x1="561"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="1282" x="892">Initiates Verification Process</text><path style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="BackendServer" data-id="ib025e56f4a" data-et="message" class="messageLine0" d="M 892,1313 C 952,1303 952,1343 892,1333"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="1358" x="892">Successful Verification</text><path style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="BackendServer" data-id="i99adab27c5" data-et="message" class="messageLine0" d="M 892,1389 C 952,1379 952,1419 892,1409"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="1434" x="1043">Stores Workspace Details</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="Database" data-from="BackendServer" data-id="ic9e05ee29a" data-et="message" class="messageLine0" y2="1465" x2="1193" y1="1465" x1="892"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="1480" x="892">Assigns Admin</text><path style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="BackendServer" data-id="i96021e395b" data-et="message" class="messageLine0" d="M 892,1511 C 952,1501 952,1541 892,1531"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="1556" x="892">Unsuccessful Verification</text><path style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="BackendServer" data-id="ia6adc808e5" data-et="message" class="messageLine0" d="M 892,1587 C 952,1577 952,1617 892,1607"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="1632" x="485">Notify Admin</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="User" data-from="BackendServer" data-id="i5641d9609d" data-et="message" class="messageLine0" y2="1663" x2="79" y1="1663" x1="890"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="1726" x="316">Accesses Department Management Interface</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="WebInterface" data-from="User" data-id="ia0b3aa8756" data-et="message" class="messageLine0" y2="1757" x2="556" y1="1757" x1="76"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="1772" x="724">Submits Department Creation Form</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="WebInterface" data-id="ic47e852871" data-et="message" class="messageLine0" y2="1803" x2="887" y1="1803" x1="561"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="1818" x="1043">Stores Department Details</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="Database" data-from="BackendServer" data-id="iebfbbfb173" data-et="message" class="messageLine0" y2="1849" x2="1193" y1="1849" x1="892"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="1864" x="892">Assigns Department Admin</text><path style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="BackendServer" data-id="iaf53588ffe" data-et="message" class="messageLine0" d="M 892,1895 C 952,1885 952,1925 892,1915"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="1988" x="316">Accesses Ventilator Registration Form</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="WebInterface" data-from="User" data-id="i870f543c8c" data-et="message" class="messageLine0" y2="2019" x2="556" y1="2019" x1="76"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="2034" x="724">Submits Ventilator Registration Form</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="WebInterface" data-id="i57d840356f" data-et="message" class="messageLine0" y2="2065" x2="887" y1="2065" x1="561"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="2080" x="1043">Stores Ventilator Details</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="Database" data-from="BackendServer" data-id="i0da842a213" data-et="message" class="messageLine0" y2="2111" x2="1193" y1="2111" x1="892"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="2174" x="1146">Sends Real-Time Data</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="Ventilator" data-id="id339314b62" data-et="message" class="messageLine0" y2="2205" x2="895" y1="2205" x1="1396"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="2220" x="1043">Stores Real-Time Data</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="Database" data-from="BackendServer" data-id="if70cf3b8df" data-et="message" class="messageLine0" y2="2251" x2="1193" y1="2251" x1="892"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="2266" x="627">Updates Dashboard</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="MobileApp" data-from="BackendServer" data-id="if839afd8f0" data-et="message" class="messageLine0" y2="2297" x2="364" y1="2297" x1="890"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="2312" x="727">Updates Dashboard</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="WebInterface" data-from="BackendServer" data-id="ifdc3a817e3" data-et="message" class="messageLine0" y2="2343" x2="564" y1="2343" x1="890"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="2358" x="216">Views Dashboard</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="MobileApp" data-from="User" data-id="i16a3c86a52" data-et="message" class="messageLine0" y2="2389" x2="356" y1="2389" x1="76"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="2404" x="316">Views Dashboard</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="WebInterface" data-from="User" data-id="i24fa3f9a9c" data-et="message" class="messageLine0" y2="2435" x2="556" y1="2435" x1="76"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="2498" x="316">Accesses Patient Registration Form</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="WebInterface" data-from="User" data-id="iedea7f7a21" data-et="message" class="messageLine0" y2="2529" x2="556" y1="2529" x1="76"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="2544" x="724">Submits Patient Registration Form</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="WebInterface" data-id="ibd4e9e88ba" data-et="message" class="messageLine0" y2="2575" x2="887" y1="2575" x1="561"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="2590" x="1043">Stores Patient Details</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="Database" data-from="BackendServer" data-id="i8e96b22284" data-et="message" class="messageLine0" y2="2621" x2="1193" y1="2621" x1="892"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="2684" x="1146">Sends Real-Time Data</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="Ventilator" data-id="i4b188ee4fc" data-et="message" class="messageLine0" y2="2715" x2="895" y1="2715" x1="1396"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="2730" x="1043">Stores Real-Time Data</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="Database" data-from="BackendServer" data-id="iecc3e80d41" data-et="message" class="messageLine0" y2="2761" x2="1193" y1="2761" x1="892"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="2776" x="627">Updates Dashboard</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="MobileApp" data-from="BackendServer" data-id="i9c260ae81b" data-et="message" class="messageLine0" y2="2807" x2="364" y1="2807" x1="890"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="2822" x="727">Updates Dashboard</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="WebInterface" data-from="BackendServer" data-id="i8bd0207bdf" data-et="message" class="messageLine0" y2="2853" x2="564" y1="2853" x1="890"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="2868" x="216">Views Dashboard</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="MobileApp" data-from="User" data-id="if9c7d63e38" data-et="message" class="messageLine0" y2="2899" x2="356" y1="2899" x1="76"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="2914" x="316">Views Dashboard</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="WebInterface" data-from="User" data-id="i18efe67a17" data-et="message" class="messageLine0" y2="2945" x2="556" y1="2945" x1="76"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="3008" x="892">Detects Critical Event</text><path style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="BackendServer" data-id="i176c005a5d" data-et="message" class="messageLine0" d="M 892,3039 C 952,3029 952,3069 892,3059"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="3084" x="485">Sends Alert via SMS/Email/Push</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="User" data-from="BackendServer" data-id="i0841f5487d" data-et="message" class="messageLine0" y2="3115" x2="79" y1="3115" x1="890"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="3178" x="216">Accesses Notification Settings</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="MobileApp" data-from="User" data-id="ia993ed618d" data-et="message" class="messageLine0" y2="3209" x2="356" y1="3209" x1="76"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="3224" x="316">Accesses Notification Settings</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="WebInterface" data-from="User" data-id="i616e4625f6" data-et="message" class="messageLine0" y2="3255" x2="556" y1="3255" x1="76"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="3270" x="624">Submits Notification Preferences</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="MobileApp" data-id="i61a67fcce2" data-et="message" class="messageLine0" y2="3301" x2="887" y1="3301" x1="361"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="3316" x="724">Submits Notification Preferences</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="WebInterface" data-id="i45f105dc52" data-et="message" class="messageLine0" y2="3347" x2="887" y1="3347" x1="561"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="3362" x="1043">Updates Notification Preferences</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="Database" data-from="BackendServer" data-id="i00677c5e93" data-et="message" class="messageLine0" y2="3393" x2="1193" y1="3393" x1="892"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="3456" x="1146">Sends Real-Time Data</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="Ventilator" data-id="i32dc64f457" data-et="message" class="messageLine0" y2="3487" x2="895" y1="3487" x1="1396"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="3502" x="1043">Stores Real-Time Data</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="Database" data-from="BackendServer" data-id="i7b757a457e" data-et="message" class="messageLine0" y2="3533" x2="1193" y1="3533" x1="892"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="3596" x="216">Requests Report</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="MobileApp" data-from="User" data-id="i06cf6466a9" data-et="message" class="messageLine0" y2="3627" x2="356" y1="3627" x1="76"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="3642" x="316">Requests Report</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="WebInterface" data-from="User" data-id="i080b03d3bd" data-et="message" class="messageLine0" y2="3673" x2="556" y1="3673" x1="76"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="3688" x="624">Submits Report Request</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="MobileApp" data-id="i6e81eccd14" data-et="message" class="messageLine0" y2="3719" x2="887" y1="3719" x1="361"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="3734" x="724">Submits Report Request</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="WebInterface" data-id="i5e00095e3f" data-et="message" class="messageLine0" y2="3765" x2="887" y1="3765" x1="561"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="3780" x="1043">Retrieves Historical Data</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="Database" data-from="BackendServer" data-id="i9634cc9552" data-et="message" class="messageLine0" y2="3811" x2="1193" y1="3811" x1="892"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="3826" x="892">Analyzes Data</text><path style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="BackendServer" data-from="BackendServer" data-id="ic7ac11c876" data-et="message" class="messageLine0" d="M 892,3857 C 952,3847 952,3887 892,3877"/><text dy="1em" class="messageText" style="font-size: 16px; font-weight: 400;" alignment-baseline="middle" dominant-baseline="middle" text-anchor="middle" y="3902" x="485">Provides Report (PDF/CSV)</text><line style="fill: none;" marker-end="url(#arrowhead)" stroke="none" stroke-width="2" data-to="User" data-from="BackendServer" data-id="ib92f614edf" data-et="message" class="messageLine0" y2="3933" x2="79" y1="3933" x1="890"/></svg>

#### Explanation:

- **User**: Represents the end-user (e.g., healthcare providers, workspace admins).
- **MobileApp**: Represents the mobile application interface.
- **WebInterface**: Represents the web interface.
- **BackendServer**: Represents the backend server that processes data and manages configurations.
- **Database**: Represents the database that stores real-time and historical data.
- **Ventilator**: Represents the medical ventilators equipped with IoT capabilities.
- **HMS/EHR**: Represents the Hospital Management System (HMS) and Electronic Health Records (EHR) systems.

### 3.7 Use Case Diagrams

#### 1. User Management

```mermaid
graph TD
    A[User] -->|Sign Up| B[Mobile Application]
    A -->|Sign Up| C[Web Interface]
    B -->|Submit Form| D[Backend Server]
    C -->|Submit Form| D
    D -->|Generate OTP| E[Email Service]
    E -->|Send OTP| A
    A -->|Verify OTP| D
    D -->|Create Account| F[Database]
    A -->|Log In| B
    A -->|Log In| C
```

<svg aria-roledescription="flowchart-v2" role="graphics-document document" viewBox="4 4 524.9375 563" style="max-width: 524.9375px;" class="flowchart" xmlns="http://www.w3.org/2000/svg" width="100%" id="export-svg"><style xmlns="http://www.w3.org/1999/xhtml">@import url("https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.0/css/all.min.css"); p {margin: 0;}</style><style>#export-svg{font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:14px;fill:#333;}#export-svg .error-icon{fill:#ffffff;}#export-svg .error-text{fill:#000000;stroke:#000000;}#export-svg .edge-thickness-normal{stroke-width:1px;}#export-svg .edge-thickness-thick{stroke-width:3.5px;}#export-svg .edge-pattern-solid{stroke-dasharray:0;}#export-svg .edge-thickness-invisible{stroke-width:0;fill:none;}#export-svg .edge-pattern-dashed{stroke-dasharray:3;}#export-svg .edge-pattern-dotted{stroke-dasharray:2;}#export-svg .marker{fill:#000000;stroke:#000000;}#export-svg .marker.cross{stroke:#000000;}#export-svg svg{font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:14px;}#export-svg p{margin:0;}#export-svg .label{font-family:"trebuchet ms",verdana,arial,sans-serif;color:#333;}#export-svg .cluster-label text{fill:#000000;}#export-svg .cluster-label span{color:#000000;}#export-svg .cluster-label span p{background-color:transparent;}#export-svg .label text,#export-svg span{fill:#333;color:#333;}#export-svg .node rect,#export-svg .node circle,#export-svg .node ellipse,#export-svg .node polygon,#export-svg .node path{fill:#ffffff;stroke:#000000;stroke-width:1px;}#export-svg .rough-node .label text,#export-svg .node .label text,#export-svg .image-shape .label,#export-svg .icon-shape .label{text-anchor:middle;}#export-svg .node .katex path{fill:#000;stroke:#000;stroke-width:1px;}#export-svg .rough-node .label,#export-svg .node .label,#export-svg .image-shape .label,#export-svg .icon-shape .label{text-align:center;}#export-svg .node.clickable{cursor:pointer;}#export-svg .root .anchor path{fill:#000000!important;stroke-width:0;stroke:#000000;}#export-svg .arrowheadPath{fill:#000000;}#export-svg .edgePath .path{stroke:#000000;stroke-width:2.0px;}#export-svg .flowchart-link{stroke:#000000;fill:none;}#export-svg .edgeLabel{background-color:hsl(-120, 0%, 80%);text-align:center;}#export-svg .edgeLabel p{background-color:hsl(-120, 0%, 80%);}#export-svg .edgeLabel rect{opacity:0.5;background-color:hsl(-120, 0%, 80%);fill:hsl(-120, 0%, 80%);}#export-svg .labelBkg{background-color:rgba(204, 204, 204, 0.5);}#export-svg .cluster rect{fill:#ffffff;stroke:hsl(0, 0%, 90%);stroke-width:1px;}#export-svg .cluster text{fill:#000000;}#export-svg .cluster span{color:#000000;}#export-svg div.mermaidTooltip{position:absolute;text-align:center;max-width:200px;padding:2px;font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:12px;background:#ffffff;border:1px solid hsl(0, 0%, 90%);border-radius:2px;pointer-events:none;z-index:100;}#export-svg .flowchartTitleText{text-anchor:middle;font-size:18px;fill:#333;}#export-svg rect.text{fill:none;stroke-width:0;}#export-svg .icon-shape,#export-svg .image-shape{background-color:hsl(-120, 0%, 80%);text-align:center;}#export-svg .icon-shape p,#export-svg .image-shape p{background-color:hsl(-120, 0%, 80%);padding:2px;}#export-svg .icon-shape rect,#export-svg .image-shape rect{opacity:0.5;background-color:hsl(-120, 0%, 80%);fill:hsl(-120, 0%, 80%);}#export-svg .node .neo-node{stroke:#000000;}#export-svg [data-look="neo"].node rect,#export-svg [data-look="neo"].cluster rect,#export-svg [data-look="neo"].node polygon{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node rect,#export-svg [data-look="neo"].node polygon,#export-svg [data-look="neo"].node path{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node .neo-line path{stroke:hsl(0, 0%, 70%);filter:none;}#export-svg [data-look="neo"].node circle{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node circle .state-start{fill:#000000;}#export-svg [data-look="neo"].statediagram-cluster rect{fill:#ffffff;stroke:url(#export-svg-gradient);stroke-width:1px;}#export-svg [data-look="neo"].icon-shape .icon{fill:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].icon-shape .icon-neo path{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg :root{--mermaid-font-family:"trebuchet ms",verdana,arial,sans-serif;}</style><g><marker orient="auto" markerHeight="8" markerWidth="8" markerUnits="userSpaceOnUse" refY="5" refX="5" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-pointEnd"><path style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 0 0 L 10 5 L 0 10 z"/></marker><marker orient="auto" markerHeight="8" markerWidth="8" markerUnits="userSpaceOnUse" refY="5" refX="4.5" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-pointStart"><path style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 0 5 L 10 10 L 10 0 z"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5" refX="11" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-circleEnd"><circle style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" r="5" cy="5" cx="5"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5" refX="-1" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-circleStart"><circle style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" r="5" cy="5" cx="5"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5.2" refX="12" viewBox="0 0 11 11" class="marker cross flowchart-v2" id="export-svg_flowchart-v2-crossEnd"><path style="stroke-width: 2; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 1,1 l 9,9 M 10,1 l -9,9"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5.2" refX="-1" viewBox="0 0 11 11" class="marker cross flowchart-v2" id="export-svg_flowchart-v2-crossStart"><path style="stroke-width: 2; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 1,1 l 9,9 M 10,1 l -9,9"/></marker></g><linearGradient y2="0%" x2="100%" y1="0%" x1="0%" gradientUnits="objectBoundingBox" id="export-svg-gradient"><stop stop-opacity="1" stop-color="#0042eb" offset="0%"/><stop stop-opacity="1" stop-color="#eb0042" offset="100%"/></linearGradient><g class="subgraphs"/><g class="nodes"><g transform="translate(431.33422415597096, 37.5)" data-look="classic" data-et="node" data-node="true" data-id="A" id="flowchart-A-1324" class="node default"><rect stroke="url(#gradient)" height="51" width="89.5625" y="-25.5" x="-44.78125" data-id="A" style="" class="basic label-container"/><g transform="translate(-14.78125, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="29.5625"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>User</p></span></div></foreignObject></g></g><g transform="translate(434.5124969482422, 249.5)" data-look="classic" data-et="node" data-node="true" data-id="B" id="flowchart-B-1325" class="node default"><rect stroke="url(#gradient)" height="51" width="172.8499984741211" y="-25.5" x="-86.42499923706055" data-id="B" style="" class="basic label-container"/><g transform="translate(-56.42499923706055, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="112.8499984741211"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Mobile Application</p></span></div></foreignObject></g></g><g transform="translate(239.6374969482422, 249.5)" data-look="classic" data-et="node" data-node="true" data-id="C" id="flowchart-C-1327" class="node default"><rect stroke="url(#gradient)" height="51" width="146.9000015258789" y="-25.5" x="-73.45000076293945" data-id="C" style="" class="basic label-container"/><g transform="translate(-43.45000076293945, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="86.9000015258789"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Web Interface</p></span></div></foreignObject></g></g><g transform="translate(239.6374969482422, 391.5)" data-look="classic" data-et="node" data-node="true" data-id="D" id="flowchart-D-1329" class="node default"><rect stroke="url(#gradient)" height="51" width="159.6125030517578" y="-25.5" x="-79.8062515258789" data-id="D" style="" class="basic label-container"/><g transform="translate(-49.806251525878906, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="99.61250305175781"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Backend Server</p></span></div></foreignObject></g></g><g transform="translate(98.47708384195965, 533.5)" data-look="classic" data-et="node" data-node="true" data-id="E" id="flowchart-E-1333" class="node default"><rect stroke="url(#gradient)" height="51" width="145.5875015258789" y="-25.5" x="-72.79375076293945" data-id="E" style="" class="basic label-container"/><g transform="translate(-42.79375076293945, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="85.5875015258789"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Email Service</p></span></div></foreignObject></g></g><g transform="translate(266.23958079020184, 533.5)" data-look="classic" data-et="node" data-node="true" data-id="F" id="flowchart-F-1339" class="node default"><rect stroke="url(#gradient)" height="51" width="119.9375" y="-25.5" x="-59.96875" data-id="F" style="" class="basic label-container"/><g transform="translate(-29.96875, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="59.9375"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Database</p></span></div></foreignObject></g></g></g><g class="edges edgePaths"><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NDYzLjMyMDgzMTI5ODgyODEsInkiOjYzfSx7IngiOjQ2My4zMjA4MzEyOTg4MjgxLCJ5IjoyMjR9XQ==" data-id="L_A_B_0" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_B_0" d="M463.3208312988281,63L463.3208312988281,143.5L463.3208312988281,220"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NDM3LjczMTU0NTU4NDU0MjQsInkiOjYzfSx7IngiOjQzNy43MzE1NDU1ODQ1NDI0LCJ5IjoxMzN9LHsieCI6MjY0LjEyMDgyOTI2NDMyMjksInkiOjEzM30seyJ4IjoyNjQuMTIwODI5MjY0MzIyOSwieSI6MjI0fV0=" data-id="L_A_C_1" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_C_1" d="M437.7315455845424,63L437.7315455845424,125.92893218813452Q437.7315455845424,133 430.6604777726769,133L271.19189707618835,133Q264.1208292643229,133 264.1208292643229,140.07106781186548L264.1208292643229,178.5L264.1208292643229,220"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NDM0LjUxMjQ5Njk0ODI0MjIsInkiOjI3NX0seyJ4Ijo0MzQuNTEyNDk2OTQ4MjQyMiwieSI6MzQ4LjV9LHsieCI6Mjc5LjU0MDYyMjcxMTE4MTY0LCJ5IjozNDguNX0seyJ4IjoyNzkuNTQwNjIyNzExMTgxNjQsInkiOjM2Nn1d" data-id="L_B_D_2" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_B_D_2" d="M434.5124969482422,275L434.5124969482422,341.4289321881345Q434.5124969482422,348.5 427.4414291363767,348.5L283.91562271118164,348.5Q279.54062271118164,348.5 279.54062271118164,352.875L279.54062271118164,357.25L279.54062271118164,362"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MjM5LjYzNzQ5Njk0ODI0MjIsInkiOjI3NX0seyJ4IjoyMzkuNjM3NDk2OTQ4MjQyMiwieSI6MzY2fV0=" data-id="L_C_D_3" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_C_D_3" d="M239.6374969482422,275L239.6374969482422,320.5L239.6374969482422,362"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MjEzLjAzNTQxMzEwNjI4MjU2LCJ5Ijo0MTd9LHsieCI6MjEzLjAzNTQxMzEwNjI4MjU2LCJ5Ijo0MzQuNX0seyJ4IjoxMjIuNzQxNjY2MTU4MDQwNCwieSI6NDM0LjV9LHsieCI6MTIyLjc0MTY2NjE1ODA0MDM3LCJ5Ijo1MDh9XQ==" data-id="L_D_E_4" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_D_E_4" d="M213.03541310628256,417L213.03541310628256,427.4289321881345Q213.03541310628256,434.5 205.9643452944171,434.5L129.81273396990588,434.5Q122.7416661580404,434.5 122.7416661580404,441.5710678118655L122.74166615804039,471.25L122.74166615804037,504"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NzQuMjEyNTAxNTI1ODc4OSwieSI6NTA4fSx7IngiOjc0LjIxMjUwMTUyNTg3ODksInkiOjQ5MC41fSx7IngiOjQ1LCJ5Ijo0OTAuNX0seyJ4Ijo0NSwieSI6NDYyLjV9LHsieCI6NDUsInkiOjM5MS41fSx7IngiOjQ1LCJ5IjoyNDkuNX0seyJ4Ijo0NSwieSI6MTc4LjV9LHsieCI6NDUsInkiOjgwLjV9LHsieCI6Mzk5LjM0NzYxNzAxMzExMzg1LCJ5Ijo4MC41fSx7IngiOjM5OS4zNDc2MTcwMTMxMTM4NSwieSI6NjN9XQ==" data-id="L_E_A_5" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_E_A_5" d="M74.2125015258789,508L74.2125015258789,497.5710678118655Q74.2125015258789,490.5 67.14143371401343,490.5L52.071067811865476,490.5Q45,490.5 45,483.4289321881345L45,462.5L45,391.5L45,249.5L45,178.5L45,87.57106781186548Q45,80.5 52.071067811865476,80.5L394.97261701311385,80.5Q399.34761701311385,80.5 399.34761701311385,76.125L399.34761701311385,71.75L399.34761701311385,67"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NDEyLjE0MjI1OTg3MDI1NjcsInkiOjYzfSx7IngiOjQxMi4xNDIyNTk4NzAyNTY3LCJ5Ijo5OH0seyJ4Ijo5Ny41LCJ5Ijo5OH0seyJ4Ijo5Ny41LCJ5IjoxNzguNX0seyJ4Ijo5Ny41LCJ5IjozMjAuNX0seyJ4Ijo5Ny41LCJ5IjozNDguNX0seyJ4IjoxOTkuNzM0MzcxMTg1MzAyNzMsInkiOjM0OC41fSx7IngiOjE5OS43MzQzNzExODUzMDI3MywieSI6MzY2fV0=" data-id="L_A_D_6" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_D_6" d="M412.1422598702567,63L412.1422598702567,90.92893218813452Q412.1422598702567,98 405.0711920583912,98L104.57106781186548,98Q97.5,98 97.5,105.07106781186548L97.5,178.5L97.5,320.5L97.5,341.4289321881345Q97.5,348.5 104.57106781186548,348.5L195.35937118530273,348.5Q199.73437118530273,348.5 199.73437118530273,352.875L199.73437118530273,357.25L199.73437118530273,362"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MjY2LjIzOTU4MDc5MDIwMTg0LCJ5Ijo0MTd9LHsieCI6MjY2LjIzOTU4MDc5MDIwMTg0LCJ5Ijo1MDh9XQ==" data-id="L_D_F_7" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_D_F_7" d="M266.23958079020184,417L266.23958079020184,462.5L266.23958079020184,504"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NDUwLjUyNjE4ODQ0MTY4NTI0LCJ5Ijo2M30seyJ4Ijo0NTAuNTI2MTg4NDQxNjg1MjQsInkiOjE1MC41fSx7IngiOjQwMS4zOTU4MzIwNjE3Njc2LCJ5IjoxNTAuNX0seyJ4Ijo0MDEuMzk1ODMyMDYxNzY3NiwieSI6MjA2LjV9LHsieCI6NDA1LjcwNDE2MjU5NzY1NjI1LCJ5IjoyMDYuNX0seyJ4Ijo0MDUuNzA0MTYyNTk3NjU2MjUsInkiOjIyNH1d" data-id="L_A_B_8" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_B_8" d="M450.52618844168524,63L450.52618844168524,143.42893218813452Q450.52618844168524,150.5 443.45512062981976,150.5L408.46689987363305,150.5Q401.3958320617676,150.5 401.3958320617676,157.57106781186548L401.3958320617676,204.34583473205566Q401.3958320617676,206.5 403.5499973297119,206.5L403.5499973297119,206.5Q405.70416259765625,206.5 405.70416259765625,208.65416526794434L405.70416259765625,215.25L405.70416259765625,220"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NDI0LjkzNjkwMjcyNzM5OTU3LCJ5Ijo2M30seyJ4Ijo0MjQuOTM2OTAyNzI3Mzk5NTcsInkiOjExNS41fSx7IngiOjIwMi4xOTU4MzAwMjcyNjIzNiwieSI6MTE1LjV9LHsieCI6MjAyLjE5NTgzMDAyNzI2MjM2LCJ5IjoyMDYuNX0seyJ4IjoyMTUuMTU0MTY0NjMyMTYxNDQsInkiOjIwNi41fSx7IngiOjIxNS4xNTQxNjQ2MzIxNjE0NCwieSI6MjI0fV0=" data-id="L_A_C_9" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_C_9" d="M424.93690272739957,63L424.93690272739957,108.42893218813452Q424.93690272739957,115.5 417.8658349155341,115.5L209.26689783912784,115.5Q202.19583002726236,115.5 202.19583002726236,122.57106781186548L202.19583002726236,200.02083269755047Q202.19583002726236,206.5 208.6749973297119,206.5L210.77916463216144,206.5Q215.15416463216144,206.5 215.15416463216144,210.875L215.15416463216144,215.25L215.15416463216144,220"/></g><g class="edgeLabels"><g transform="translate(463.2270812988281, 178.5)" class="edgeLabel"><g transform="translate(-24.90625, -10.5)" data-id="L_A_B_0" class="label"><foreignObject height="21" width="49.8125"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Sign Up</p></span></div></foreignObject></g></g><g transform="translate(264.0270792643229, 178.5)" class="edgeLabel"><g transform="translate(-24.90625, -10.5)" data-id="L_A_C_1" class="label"><foreignObject height="21" width="49.8125"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Sign Up</p></span></div></foreignObject></g></g><g transform="translate(434.0749969482422, 320.5)" class="edgeLabel"><g transform="translate(-40.0625, -10.5)" data-id="L_B_D_2" class="label"><foreignObject height="21" width="80.125"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Submit Form</p></span></div></foreignObject></g></g><g transform="translate(239.1999969482422, 320.5)" class="edgeLabel"><g transform="translate(-40.0625, -10.5)" data-id="L_C_D_3" class="label"><foreignObject height="21" width="80.125"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Submit Form</p></span></div></foreignObject></g></g><g transform="translate(122.26666768391931, 462.5)" class="edgeLabel"><g transform="translate(-45.525001525878906, -10.5)" data-id="L_D_E_4" class="label"><foreignObject height="21" width="91.05000305175781"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Generate OTP</p></span></div></foreignObject></g></g><g transform="translate(44.6875, 320.5)" class="edgeLabel"><g transform="translate(-32.6875, -10.5)" data-id="L_E_A_5" class="label"><foreignObject height="21" width="65.375"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Send OTP</p></span></div></foreignObject></g></g><g transform="translate(97.34375, 249.5)" class="edgeLabel"><g transform="translate(-33.84375, -10.5)" data-id="L_A_D_6" class="label"><foreignObject height="21" width="67.6875"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Verify OTP</p></span></div></foreignObject></g></g><g transform="translate(266.1020800272624, 462.5)" class="edgeLabel"><g transform="translate(-47.86249923706055, -10.5)" data-id="L_D_F_7" class="label"><foreignObject height="21" width="95.7249984741211"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Create Account</p></span></div></foreignObject></g></g><g transform="translate(401.35833168029785, 178.5)" class="edgeLabel"><g transform="translate(-19.462499618530273, -10.5)" data-id="L_A_B_8" class="label"><foreignObject height="21" width="38.92499923706055"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Log In</p></span></div></foreignObject></g></g><g transform="translate(202.15832964579263, 178.5)" class="edgeLabel"><g transform="translate(-19.462499618530273, -10.5)" data-id="L_A_C_9" class="label"><foreignObject height="21" width="38.92499923706055"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Log In</p></span></div></foreignObject></g></g></g></svg>

#### 2. Workspace Management

```mermaid
graph TD
    A[Workspace Admin] -->|Access Workspace Creation Form| B[Web Interface]
    B -->|Fill Out Form| A
    A -->|Submit Form| B
    B -->|Submit Form| C[Backend Server]
    C -->|Initiate Verification Process| C
    C -->|Successful Verification| D[Create Workspace]
    D -->|Store Details| E[Database]
    D -->|Assign Admin| A
    C -->|Unsuccessful Verification| F[Deny Request]
```

<svg aria-roledescription="flowchart-v2" role="graphics-document document" viewBox="4 4 574.8937377929688 549" style="max-width: 574.8937377929688px;" class="flowchart" xmlns="http://www.w3.org/2000/svg" width="100%" id="export-svg"><style xmlns="http://www.w3.org/1999/xhtml">@import url("https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.0/css/all.min.css"); p {margin: 0;}</style><style>#export-svg{font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:14px;fill:#333;}#export-svg .error-icon{fill:#ffffff;}#export-svg .error-text{fill:#000000;stroke:#000000;}#export-svg .edge-thickness-normal{stroke-width:1px;}#export-svg .edge-thickness-thick{stroke-width:3.5px;}#export-svg .edge-pattern-solid{stroke-dasharray:0;}#export-svg .edge-thickness-invisible{stroke-width:0;fill:none;}#export-svg .edge-pattern-dashed{stroke-dasharray:3;}#export-svg .edge-pattern-dotted{stroke-dasharray:2;}#export-svg .marker{fill:#000000;stroke:#000000;}#export-svg .marker.cross{stroke:#000000;}#export-svg svg{font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:14px;}#export-svg p{margin:0;}#export-svg .label{font-family:"trebuchet ms",verdana,arial,sans-serif;color:#333;}#export-svg .cluster-label text{fill:#000000;}#export-svg .cluster-label span{color:#000000;}#export-svg .cluster-label span p{background-color:transparent;}#export-svg .label text,#export-svg span{fill:#333;color:#333;}#export-svg .node rect,#export-svg .node circle,#export-svg .node ellipse,#export-svg .node polygon,#export-svg .node path{fill:#ffffff;stroke:#000000;stroke-width:1px;}#export-svg .rough-node .label text,#export-svg .node .label text,#export-svg .image-shape .label,#export-svg .icon-shape .label{text-anchor:middle;}#export-svg .node .katex path{fill:#000;stroke:#000;stroke-width:1px;}#export-svg .rough-node .label,#export-svg .node .label,#export-svg .image-shape .label,#export-svg .icon-shape .label{text-align:center;}#export-svg .node.clickable{cursor:pointer;}#export-svg .root .anchor path{fill:#000000!important;stroke-width:0;stroke:#000000;}#export-svg .arrowheadPath{fill:#000000;}#export-svg .edgePath .path{stroke:#000000;stroke-width:2.0px;}#export-svg .flowchart-link{stroke:#000000;fill:none;}#export-svg .edgeLabel{background-color:hsl(-120, 0%, 80%);text-align:center;}#export-svg .edgeLabel p{background-color:hsl(-120, 0%, 80%);}#export-svg .edgeLabel rect{opacity:0.5;background-color:hsl(-120, 0%, 80%);fill:hsl(-120, 0%, 80%);}#export-svg .labelBkg{background-color:rgba(204, 204, 204, 0.5);}#export-svg .cluster rect{fill:#ffffff;stroke:hsl(0, 0%, 90%);stroke-width:1px;}#export-svg .cluster text{fill:#000000;}#export-svg .cluster span{color:#000000;}#export-svg div.mermaidTooltip{position:absolute;text-align:center;max-width:200px;padding:2px;font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:12px;background:#ffffff;border:1px solid hsl(0, 0%, 90%);border-radius:2px;pointer-events:none;z-index:100;}#export-svg .flowchartTitleText{text-anchor:middle;font-size:18px;fill:#333;}#export-svg rect.text{fill:none;stroke-width:0;}#export-svg .icon-shape,#export-svg .image-shape{background-color:hsl(-120, 0%, 80%);text-align:center;}#export-svg .icon-shape p,#export-svg .image-shape p{background-color:hsl(-120, 0%, 80%);padding:2px;}#export-svg .icon-shape rect,#export-svg .image-shape rect{opacity:0.5;background-color:hsl(-120, 0%, 80%);fill:hsl(-120, 0%, 80%);}#export-svg .node .neo-node{stroke:#000000;}#export-svg [data-look="neo"].node rect,#export-svg [data-look="neo"].cluster rect,#export-svg [data-look="neo"].node polygon{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node rect,#export-svg [data-look="neo"].node polygon,#export-svg [data-look="neo"].node path{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node .neo-line path{stroke:hsl(0, 0%, 70%);filter:none;}#export-svg [data-look="neo"].node circle{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node circle .state-start{fill:#000000;}#export-svg [data-look="neo"].statediagram-cluster rect{fill:#ffffff;stroke:url(#export-svg-gradient);stroke-width:1px;}#export-svg [data-look="neo"].icon-shape .icon{fill:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].icon-shape .icon-neo path{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg :root{--mermaid-font-family:"trebuchet ms",verdana,arial,sans-serif;}</style><g><marker orient="auto" markerHeight="8" markerWidth="8" markerUnits="userSpaceOnUse" refY="5" refX="5" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-pointEnd"><path style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 0 0 L 10 5 L 0 10 z"/></marker><marker orient="auto" markerHeight="8" markerWidth="8" markerUnits="userSpaceOnUse" refY="5" refX="4.5" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-pointStart"><path style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 0 5 L 10 10 L 10 0 z"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5" refX="11" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-circleEnd"><circle style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" r="5" cy="5" cx="5"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5" refX="-1" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-circleStart"><circle style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" r="5" cy="5" cx="5"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5.2" refX="12" viewBox="0 0 11 11" class="marker cross flowchart-v2" id="export-svg_flowchart-v2-crossEnd"><path style="stroke-width: 2; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 1,1 l 9,9 M 10,1 l -9,9"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5.2" refX="-1" viewBox="0 0 11 11" class="marker cross flowchart-v2" id="export-svg_flowchart-v2-crossStart"><path style="stroke-width: 2; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 1,1 l 9,9 M 10,1 l -9,9"/></marker></g><linearGradient y2="0%" x2="100%" y1="0%" x1="0%" gradientUnits="objectBoundingBox" id="export-svg-gradient"><stop stop-opacity="1" stop-color="#0042eb" offset="0%"/><stop stop-opacity="1" stop-color="#eb0042" offset="100%"/></linearGradient><g class="subgraphs"/><g class="nodes"><g transform="translate(432.86875915527344, 321.5)" data-look="classic" data-et="node" data-node="true" data-id="A" id="flowchart-A-2066" class="node default"><rect stroke="url(#gradient)" height="51" width="172.57500457763672" y="-25.5" x="-86.28750228881836" data-id="A" style="" class="basic label-container"/><g transform="translate(-56.28750228881836, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="112.57500457763672"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Workspace Admin</p></span></div></foreignObject></g></g><g transform="translate(198.05750885009766, 519.5)" data-look="classic" data-et="node" data-node="true" data-id="B" id="flowchart-B-2067" class="node default"><rect stroke="url(#gradient)" height="51" width="146.9000015258789" y="-25.5" x="-73.45000076293945" data-id="B" style="" class="basic label-container"/><g transform="translate(-43.45000076293945, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="86.9000015258789"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Web Interface</p></span></div></foreignObject></g></g><g transform="translate(280.89376068115234, 37.5)" data-look="classic" data-et="node" data-node="true" data-id="C" id="flowchart-C-2073" class="node default"><rect stroke="url(#gradient)" height="51" width="159.6125030517578" y="-25.5" x="-79.8062515258789" data-id="C" style="" class="basic label-container"/><g transform="translate(-49.806251525878906, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="99.61250305175781"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Backend Server</p></span></div></foreignObject></g></g><g transform="translate(280.89376068115234, 179.5)" data-look="classic" data-et="node" data-node="true" data-id="D" id="flowchart-D-2077" class="node default"><rect stroke="url(#gradient)" height="51" width="175.6875" y="-25.5" x="-87.84375" data-id="D" style="" class="basic label-container"/><g transform="translate(-57.84375, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="115.6875"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Create Workspace</p></span></div></foreignObject></g></g><g transform="translate(251.61251068115234, 321.5)" data-look="classic" data-et="node" data-node="true" data-id="E" id="flowchart-E-2079" class="node default"><rect stroke="url(#gradient)" height="51" width="119.9375" y="-25.5" x="-59.96875" data-id="E" style="" class="basic label-container"/><g transform="translate(-29.96875, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="59.9375"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Database</p></span></div></foreignObject></g></g><g transform="translate(478.10001373291016, 179.5)" data-look="classic" data-et="node" data-node="true" data-id="F" id="flowchart-F-2083" class="node default"><rect stroke="url(#gradient)" height="51" width="148.7249984741211" y="-25.5" x="-74.36249923706055" data-id="F" style="" class="basic label-container"/><g transform="translate(-44.36249923706055, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="88.7249984741211"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Deny Request</p></span></div></foreignObject></g></g></g><g class="edges edgePaths"><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6Mzg5LjcyNTAwOTkxODIxMjksInkiOjM0N30seyJ4IjozODkuNzI1MDA5OTE4MjEyOSwieSI6MzY0LjV9LHsieCI6MjcyLjQ4NzUxMDY4MTE1MjM0LCJ5IjozNjQuNX0seyJ4IjoyNzIuNDg3NTEwNjgxMTUyMzQsInkiOjQ0MS41fSx7IngiOjE4My4zNjc1MDk0NjA0NDkyLCJ5Ijo0NDEuNX0seyJ4IjoxODMuMzY3NTA5NDYwNDQ5MiwieSI6NDk0fV0=" data-id="L_A_B_0" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_B_0" d="M389.7250099182129,347L389.7250099182129,357.4289321881345Q389.7250099182129,364.5 382.6539421063474,364.5L279.5585784930178,364.5Q272.48751068115234,364.5 272.48751068115234,371.5710678118655L272.48751068115234,434.4289321881345Q272.48751068115234,441.5 265.41644286928687,441.5L190.4385772723147,441.5Q183.3675094604492,441.5 183.3675094604492,448.5710678118655L183.3675094604492,467.75L183.3675094604492,490"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MjEyLjc0NzUwODIzOTc0NjEsInkiOjQ5NH0seyJ4IjoyMTIuNzQ3NTA4MjM5NzQ2MSwieSI6NDU5fSx7IngiOjQzMi44Njg3NTkxNTUyNzM0NCwieSI6NDU5fSx7IngiOjQzMi44Njg3NTkxNTUyNzM0NCwieSI6MzQ3fV0=" data-id="L_B_A_1" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_B_A_1" d="M212.7475082397461,494L212.7475082397461,466.0710678118655Q212.7475082397461,459 219.8185760516116,459L425.79769134340796,459Q432.86875915527344,459 432.86875915527344,451.9289321881345L432.86875915527344,403L432.86875915527344,351"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NDc2LjAxMjUwODM5MjMzNCwieSI6MzQ3fSx7IngiOjQ3Ni4wMTI1MDgzOTIzMzQsInkiOjM2NC41fSx7IngiOjUzMS4yNjg3NjA2ODExNTIzLCJ5IjozNjQuNX0seyJ4Ijo1MzEuMjY4NzYwNjgxMTUyMywieSI6NDc2LjV9LHsieCI6MjQyLjEyNzUwNzAxOTA0Mjk4LCJ5Ijo0NzYuNX0seyJ4IjoyNDIuMTI3NTA3MDE5MDQyOTgsInkiOjQ5NH1d" data-id="L_A_B_2" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_B_2" d="M476.012508392334,347L476.012508392334,357.4289321881345Q476.012508392334,364.5 483.08357620419946,364.5L524.1976928692868,364.5Q531.2687606811523,364.5 531.2687606811523,371.5710678118655L531.2687606811523,469.4289321881345Q531.2687606811523,476.5 524.1976928692868,476.5L246.50250701904298,476.5Q242.12750701904298,476.5 242.12750701904298,480.875L242.12750701904298,485.25L242.12750701904298,490"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTUzLjk4NzUxMDY4MTE1MjM0LCJ5Ijo0OTR9LHsieCI6MTUzLjk4NzUxMDY4MTE1MjM0LCJ5Ijo0MDN9LHsieCI6MTUzLjk4NzUxMDY4MTE1MjM0LCJ5IjozMjEuNX0seyJ4IjoxNTMuOTg3NTEwNjgxMTUyMzQsInkiOjE3OS41fSx7IngiOjE1My45ODc1MTA2ODExNTIzNCwieSI6MTA4LjV9LHsieCI6MTUzLjk4NzUxMDY4MTE1MjM0LCJ5Ijo4MC41fSx7IngiOjI0MC45OTA2MzQ5MTgyMTI5LCJ5Ijo4MC41fSx7IngiOjI0MC45OTA2MzQ5MTgyMTI5LCJ5Ijo2M31d" data-id="L_B_C_3" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_B_C_3" d="M153.98751068115234,494L153.98751068115234,403L153.98751068115234,321.5L153.98751068115234,179.5L153.98751068115234,108.5L153.98751068115234,87.57106781186548Q153.98751068115234,80.5 161.05857849301782,80.5L236.6156349182129,80.5Q240.9906349182129,80.5 240.9906349182129,76.125L240.9906349182129,71.75L240.9906349182129,67"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MjAxLjA4NzUwOTE1NTI3MzQ0LCJ5IjoyOX0seyJ4IjoxODMuNTg3NTA5MTU1MjczNDQsInkiOjI5fSx7IngiOjE4My41ODc1MDkxNTUyNzM0NCwieSI6NDZ9LHsieCI6MjAxLjA4NzUwOTE1NTI3MzQ0LCJ5Ijo0Nn1d" data-id="L_C_C_4" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_C_C_4" d="M201.08750915527344,29L190.6585769671389,29Q183.58750915527344,29 183.58750915527344,36.071067811865476L183.58750915527344,41.625Q183.58750915527344,46 187.96250915527344,46L192.33750915527344,46L197.08750915527344,46"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MjgwLjg5Mzc2MDY4MTE1MjM0LCJ5Ijo2M30seyJ4IjoyODAuODkzNzYwNjgxMTUyMzQsInkiOjE1NH1d" data-id="L_C_D_5" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_C_D_5" d="M280.89376068115234,63L280.89376068115234,108.5L280.89376068115234,150"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MjUxLjYxMjUxMDY4MTE1MjM0LCJ5IjoyMDV9LHsieCI6MjUxLjYxMjUxMDY4MTE1MjM0LCJ5IjoyOTZ9XQ==" data-id="L_D_E_6" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_D_E_6" d="M251.61251068115234,205L251.61251068115234,250.5L251.61251068115234,292"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MzEwLjE3NTAxMDY4MTE1MjM0LCJ5IjoyMDV9LHsieCI6MzEwLjE3NTAxMDY4MTE1MjM0LCJ5IjoyMjIuNX0seyJ4Ijo0MzIuODY4NzU5MTU1MjczNDQsInkiOjIyMi41fSx7IngiOjQzMi44Njg3NTkxNTUyNzM0NCwieSI6Mjk2fV0=" data-id="L_D_A_7" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_D_A_7" d="M310.17501068115234,205L310.17501068115234,215.42893218813452Q310.17501068115234,222.5 317.2460784930178,222.5L425.79769134340796,222.5Q432.86875915527344,222.5 432.86875915527344,229.57106781186548L432.86875915527344,259.25L432.86875915527344,292"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MzIwLjc5Njg4NjQ0NDA5MTgsInkiOjYzfSx7IngiOjMyMC43OTY4ODY0NDQwOTE4LCJ5Ijo4MC41fSx7IngiOjQ3OC4xMDAwMTM3MzI5MTAxNiwieSI6ODAuNX0seyJ4Ijo0NzguMTAwMDEzNzMyOTEwMTYsInkiOjE1NH1d" data-id="L_C_F_8" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_C_F_8" d="M320.7968864440918,63L320.7968864440918,73.42893218813452Q320.7968864440918,80.5 327.8679542559573,80.5L471.0289459210447,80.5Q478.10001373291016,80.5 478.10001373291016,87.57106781186548L478.10001373291016,117.25L478.10001373291016,150"/></g><g class="edgeLabels"><g transform="translate(272.48751068115234, 403)" class="edgeLabel"><g transform="translate(-100, -21)" data-id="L_A_B_0" class="label"><foreignObject height="42" width="200"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table; white-space: break-spaces; line-height: 1.5; max-width: 200px; text-align: center; width: 200px;"><span class="edgeLabel"><p>Access Workspace Creation Form</p></span></div></foreignObject></g></g><g transform="translate(432.8187599182129, 403)" class="edgeLabel"><g transform="translate(-40.45000076293945, -10.5)" data-id="L_B_A_1" class="label"><foreignObject height="21" width="80.9000015258789"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Fill Out Form</p></span></div></foreignObject></g></g><g transform="translate(530.8312606811523, 403)" class="edgeLabel"><g transform="translate(-40.0625, -10.5)" data-id="L_A_B_2" class="label"><foreignObject height="21" width="80.125"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Submit Form</p></span></div></foreignObject></g></g><g transform="translate(153.55001068115234, 250.5)" class="edgeLabel"><g transform="translate(-40.0625, -10.5)" data-id="L_B_C_3" class="label"><foreignObject height="21" width="80.125"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Submit Form</p></span></div></foreignObject></g></g><g transform="translate(96.04375457763672, 37.5)" class="edgeLabel"><g transform="translate(-84.04375457763672, -10.5)" data-id="L_C_C_4" class="label"><foreignObject height="21" width="168.08750915527344"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Initiate Verification Process</p></span></div></foreignObject></g></g><g transform="translate(280.43125915527344, 108.5)" class="edgeLabel"><g transform="translate(-70.0374984741211, -10.5)" data-id="L_C_D_5" class="label"><foreignObject height="21" width="140.0749969482422"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Successful Verification</p></span></div></foreignObject></g></g><g transform="translate(251.1875114440918, 250.5)" class="edgeLabel"><g transform="translate(-40.07500076293945, -10.5)" data-id="L_D_E_6" class="label"><foreignObject height="21" width="80.1500015258789"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Store Details</p></span></div></foreignObject></g></g><g transform="translate(432.7812614440918, 250.5)" class="edgeLabel"><g transform="translate(-42.41250228881836, -10.5)" data-id="L_D_A_7" class="label"><foreignObject height="21" width="84.82500457763672"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Assign Admin</p></span></div></foreignObject></g></g><g transform="translate(477.91876220703125, 108.5)" class="edgeLabel"><g transform="translate(-77.8187484741211, -10.5)" data-id="L_C_F_8" class="label"><foreignObject height="21" width="155.6374969482422"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Unsuccessful Verification</p></span></div></foreignObject></g></g></g></svg>

#### 3. Ventilator Management

```mermaid
graph TD
    A[Workspace Admin] -->|Register Ventilator| B[Web Interface]
    B -->|Submit Form| C[Backend Server]
    C -->|Store Details| D[Database]
    E[Ventilator] -->|Send Data| C
    C -->|Process Data| D
    C -->|Update Dashboard| F[Mobile Application]
    C -->|Update Dashboard| G[Web Interface]
    A -->|View Dashboard| F
    A -->|View Dashboard| G
```

<svg aria-roledescription="flowchart-v2" role="graphics-document document" viewBox="4 4 606.2125244140625 510.5" style="max-width: 606.2125244140625px;" class="flowchart" xmlns="http://www.w3.org/2000/svg" width="100%" id="export-svg"><style xmlns="http://www.w3.org/1999/xhtml">@import url("https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.0/css/all.min.css"); p {margin: 0;}</style><style>#export-svg{font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:14px;fill:#333;}#export-svg .error-icon{fill:#ffffff;}#export-svg .error-text{fill:#000000;stroke:#000000;}#export-svg .edge-thickness-normal{stroke-width:1px;}#export-svg .edge-thickness-thick{stroke-width:3.5px;}#export-svg .edge-pattern-solid{stroke-dasharray:0;}#export-svg .edge-thickness-invisible{stroke-width:0;fill:none;}#export-svg .edge-pattern-dashed{stroke-dasharray:3;}#export-svg .edge-pattern-dotted{stroke-dasharray:2;}#export-svg .marker{fill:#000000;stroke:#000000;}#export-svg .marker.cross{stroke:#000000;}#export-svg svg{font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:14px;}#export-svg p{margin:0;}#export-svg .label{font-family:"trebuchet ms",verdana,arial,sans-serif;color:#333;}#export-svg .cluster-label text{fill:#000000;}#export-svg .cluster-label span{color:#000000;}#export-svg .cluster-label span p{background-color:transparent;}#export-svg .label text,#export-svg span{fill:#333;color:#333;}#export-svg .node rect,#export-svg .node circle,#export-svg .node ellipse,#export-svg .node polygon,#export-svg .node path{fill:#ffffff;stroke:#000000;stroke-width:1px;}#export-svg .rough-node .label text,#export-svg .node .label text,#export-svg .image-shape .label,#export-svg .icon-shape .label{text-anchor:middle;}#export-svg .node .katex path{fill:#000;stroke:#000;stroke-width:1px;}#export-svg .rough-node .label,#export-svg .node .label,#export-svg .image-shape .label,#export-svg .icon-shape .label{text-align:center;}#export-svg .node.clickable{cursor:pointer;}#export-svg .root .anchor path{fill:#000000!important;stroke-width:0;stroke:#000000;}#export-svg .arrowheadPath{fill:#000000;}#export-svg .edgePath .path{stroke:#000000;stroke-width:2.0px;}#export-svg .flowchart-link{stroke:#000000;fill:none;}#export-svg .edgeLabel{background-color:hsl(-120, 0%, 80%);text-align:center;}#export-svg .edgeLabel p{background-color:hsl(-120, 0%, 80%);}#export-svg .edgeLabel rect{opacity:0.5;background-color:hsl(-120, 0%, 80%);fill:hsl(-120, 0%, 80%);}#export-svg .labelBkg{background-color:rgba(204, 204, 204, 0.5);}#export-svg .cluster rect{fill:#ffffff;stroke:hsl(0, 0%, 90%);stroke-width:1px;}#export-svg .cluster text{fill:#000000;}#export-svg .cluster span{color:#000000;}#export-svg div.mermaidTooltip{position:absolute;text-align:center;max-width:200px;padding:2px;font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:12px;background:#ffffff;border:1px solid hsl(0, 0%, 90%);border-radius:2px;pointer-events:none;z-index:100;}#export-svg .flowchartTitleText{text-anchor:middle;font-size:18px;fill:#333;}#export-svg rect.text{fill:none;stroke-width:0;}#export-svg .icon-shape,#export-svg .image-shape{background-color:hsl(-120, 0%, 80%);text-align:center;}#export-svg .icon-shape p,#export-svg .image-shape p{background-color:hsl(-120, 0%, 80%);padding:2px;}#export-svg .icon-shape rect,#export-svg .image-shape rect{opacity:0.5;background-color:hsl(-120, 0%, 80%);fill:hsl(-120, 0%, 80%);}#export-svg .node .neo-node{stroke:#000000;}#export-svg [data-look="neo"].node rect,#export-svg [data-look="neo"].cluster rect,#export-svg [data-look="neo"].node polygon{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node rect,#export-svg [data-look="neo"].node polygon,#export-svg [data-look="neo"].node path{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node .neo-line path{stroke:hsl(0, 0%, 70%);filter:none;}#export-svg [data-look="neo"].node circle{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node circle .state-start{fill:#000000;}#export-svg [data-look="neo"].statediagram-cluster rect{fill:#ffffff;stroke:url(#export-svg-gradient);stroke-width:1px;}#export-svg [data-look="neo"].icon-shape .icon{fill:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].icon-shape .icon-neo path{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg :root{--mermaid-font-family:"trebuchet ms",verdana,arial,sans-serif;}</style><g><marker orient="auto" markerHeight="8" markerWidth="8" markerUnits="userSpaceOnUse" refY="5" refX="5" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-pointEnd"><path style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 0 0 L 10 5 L 0 10 z"/></marker><marker orient="auto" markerHeight="8" markerWidth="8" markerUnits="userSpaceOnUse" refY="5" refX="4.5" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-pointStart"><path style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 0 5 L 10 10 L 10 0 z"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5" refX="11" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-circleEnd"><circle style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" r="5" cy="5" cx="5"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5" refX="-1" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-circleStart"><circle style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" r="5" cy="5" cx="5"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5.2" refX="12" viewBox="0 0 11 11" class="marker cross flowchart-v2" id="export-svg_flowchart-v2-crossEnd"><path style="stroke-width: 2; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 1,1 l 9,9 M 10,1 l -9,9"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5.2" refX="-1" viewBox="0 0 11 11" class="marker cross flowchart-v2" id="export-svg_flowchart-v2-crossStart"><path style="stroke-width: 2; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 1,1 l 9,9 M 10,1 l -9,9"/></marker></g><linearGradient y2="0%" x2="100%" y1="0%" x1="0%" gradientUnits="objectBoundingBox" id="export-svg-gradient"><stop stop-opacity="1" stop-color="#0042eb" offset="0%"/><stop stop-opacity="1" stop-color="#eb0042" offset="100%"/></linearGradient><g class="subgraphs"/><g class="nodes"><g transform="translate(416.5216649373373, 37.5)" data-look="classic" data-et="node" data-node="true" data-id="A" id="flowchart-A-2474" class="node default"><rect stroke="url(#gradient)" height="51" width="172.57500457763672" y="-25.5" x="-86.28750228881836" data-id="A" style="" class="basic label-container"/><g transform="translate(-56.28750228881836, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="112.57500457763672"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Workspace Admin</p></span></div></foreignObject></g></g><g transform="translate(416.5216649373373, 179.5)" data-look="classic" data-et="node" data-node="true" data-id="B" id="flowchart-B-2475" class="node default"><rect stroke="url(#gradient)" height="51" width="146.9000015258789" y="-25.5" x="-73.45000076293945" data-id="B" style="" class="basic label-container"/><g transform="translate(-43.45000076293945, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="86.9000015258789"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Web Interface</p></span></div></foreignObject></g></g><g transform="translate(275.4862518310547, 321.5)" data-look="classic" data-et="node" data-node="true" data-id="C" id="flowchart-C-2477" class="node default"><rect stroke="url(#gradient)" height="51" width="159.6125030517578" y="-25.5" x="-79.8062515258789" data-id="C" style="" class="basic label-container"/><g transform="translate(-49.806251525878906, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="99.61250305175781"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Backend Server</p></span></div></foreignObject></g></g><g transform="translate(279.5145848592123, 481)" data-look="classic" data-et="node" data-node="true" data-id="D" id="flowchart-D-2479" class="node default"><rect stroke="url(#gradient)" height="51" width="119.9375" y="-25.5" x="-59.96875" data-id="D" style="" class="basic label-container"/><g transform="translate(-29.96875, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="59.9375"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Database</p></span></div></foreignObject></g></g><g transform="translate(248.88416798909506, 179.5)" data-look="classic" data-et="node" data-node="true" data-id="E" id="flowchart-E-2480" class="node default"><rect stroke="url(#gradient)" height="51" width="118.375" y="-25.5" x="-59.1875" data-id="E" style="" class="basic label-container"/><g transform="translate(-29.1875, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="58.375"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Ventilator</p></span></div></foreignObject></g></g><g transform="translate(504.02083587646484, 481)" data-look="classic" data-et="node" data-node="true" data-id="F" id="flowchart-F-2485" class="node default"><rect stroke="url(#gradient)" height="51" width="172.8499984741211" y="-25.5" x="-86.42499923706055" data-id="F" style="" class="basic label-container"/><g transform="translate(-56.42499923706055, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="112.8499984741211"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Mobile Application</p></span></div></foreignObject></g></g><g transform="translate(87.98333231608073, 481)" data-look="classic" data-et="node" data-node="true" data-id="G" id="flowchart-G-2487" class="node default"><rect stroke="url(#gradient)" height="51" width="146.9000015258789" y="-25.5" x="-73.45000076293945" data-id="G" style="" class="basic label-container"/><g transform="translate(-43.45000076293945, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="86.9000015258789"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Web Interface</p></span></div></foreignObject></g></g></g><g class="edges edgePaths"><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NDE2LjUyMTY2NDkzNzMzNzMsInkiOjYzfSx7IngiOjQxNi41MjE2NjQ5MzczMzczLCJ5IjoxNTR9XQ==" data-id="L_A_B_0" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_B_0" d="M416.5216649373373,63L416.5216649373373,108.5L416.5216649373373,150"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NDE2LjUyMTY2NDkzNzMzNzMsInkiOjIwNX0seyJ4Ijo0MTYuNTIxNjY0OTM3MzM3MywieSI6Mjc4LjV9LHsieCI6MzAyLjA4ODMzNTY3MzAxNDM0LCJ5IjoyNzguNX0seyJ4IjozMDIuMDg4MzM1NjczMDE0MzQsInkiOjI5Nn1d" data-id="L_B_C_1" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_B_C_1" d="M416.5216649373373,205L416.5216649373373,271.4289321881345Q416.5216649373373,278.5 409.4505971254718,278.5L306.46333567301434,278.5Q302.08833567301434,278.5 302.08833567301434,282.875L302.08833567301434,287.25L302.08833567301434,292"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MjkxLjQ0NzUwMjEzNjIzMDQ3LCJ5IjozNDd9LHsieCI6MjkxLjQ0NzUwMjEzNjIzMDQ3LCJ5IjozODJ9LHsieCI6MzU5LjA2MjUsInkiOjM4Mn0seyJ4IjozNTkuMDYyNSwieSI6NDM4fSx7IngiOjI5OS41MDQxNjgxOTI1NDU2LCJ5Ijo0Mzh9LHsieCI6Mjk5LjUwNDE2ODE5MjU0NTYsInkiOjQ1NS41fV0=" data-id="L_C_D_2" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_C_D_2" d="M291.44750213623047,347L291.44750213623047,374.9289321881345Q291.44750213623047,382 298.51856994809594,382L351.9914321881345,382Q359.0625,382 359.0625,389.0710678118655L359.0625,430.9289321881345Q359.0625,438 351.9914321881345,438L303.8791681925456,438Q299.5041681925456,438 299.5041681925456,442.375L299.5041681925456,446.75L299.5041681925456,451.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MjQ4Ljg4NDE2Nzk4OTA5NTA2LCJ5IjoyMDV9LHsieCI6MjQ4Ljg4NDE2Nzk4OTA5NTA2LCJ5IjoyOTZ9XQ==" data-id="L_E_C_3" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_E_C_3" d="M248.88416798909506,205L248.88416798909506,250.5L248.88416798909506,292"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MjU5LjUyNTAwMTUyNTg3ODksInkiOjM0N30seyJ4IjoyNTkuNTI1MDAxNTI1ODc4OSwieSI6NDU1LjV9XQ==" data-id="L_C_D_4" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_C_D_4" d="M259.5250015258789,347L259.5250015258789,401.25L259.5250015258789,451.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MzIzLjM3MDAwMjc0NjU4MjAzLCJ5IjozNDd9LHsieCI6MzIzLjM3MDAwMjc0NjU4MjAzLCJ5IjozNjQuNX0seyJ4Ijo0NzUuMjEyNTAxNTI1ODc4OSwieSI6MzY0LjV9LHsieCI6NDc1LjIxMjUwMTUyNTg3ODksInkiOjQ1NS41fV0=" data-id="L_C_F_5" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_C_F_5" d="M323.37000274658203,347L323.37000274658203,357.4289321881345Q323.37000274658203,364.5 330.4410705584475,364.5L468.14143371401343,364.5Q475.2125015258789,364.5 475.2125015258789,371.5710678118655L475.2125015258789,410L475.2125015258789,451.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MjI3LjYwMjUwMDkxNTUyNzM0LCJ5IjozNDd9LHsieCI6MjI3LjYwMjUwMDkxNTUyNzM0LCJ5IjozNjQuNX0seyJ4IjoxNDEsInkiOjM2NC41fSx7IngiOjE0MSwieSI6NDM4fSx7IngiOjExMi40NjY2NjQ2MzIxNjE0NSwieSI6NDM4fSx7IngiOjExMi40NjY2NjQ2MzIxNjE0NSwieSI6NDU1LjV9XQ==" data-id="L_C_G_6" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_C_G_6" d="M227.60250091552734,347L227.60250091552734,357.4289321881345Q227.60250091552734,364.5 220.53143310366187,364.5L148.07106781186548,364.5Q141,364.5 141,371.5710678118655L141,430.9289321881345Q141,438 133.92893218813452,438L116.84166463216145,438Q112.46666463216145,438 112.46666463216145,442.375L112.46666463216145,446.75L112.46666463216145,451.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NDU5LjY2NTQxNDE3NDM5NzgsInkiOjYzfSx7IngiOjQ1OS42NjU0MTQxNzQzOTc4LCJ5Ijo4MC41fSx7IngiOjU1MS4yMzc1MDMwNTE3NTc4LCJ5Ijo4MC41fSx7IngiOjU1MS4yMzc1MDMwNTE3NTc4LCJ5IjoxMDguNX0seyJ4Ijo1NTEuMjM3NTAzMDUxNzU3OCwieSI6MTc5LjV9LHsieCI6NTUxLjIzNzUwMzA1MTc1NzgsInkiOjMyMS41fSx7IngiOjU1MS4yMzc1MDMwNTE3NTc4LCJ5Ijo0MTB9LHsieCI6NTUxLjIzNzUwMzA1MTc1NzgsInkiOjQzOH0seyJ4Ijo1MzIuODI5MTcwMjI3MDUwOCwieSI6NDM4fSx7IngiOjUzMi44MjkxNzAyMjcwNTA4LCJ5Ijo0NTUuNX1d" data-id="L_A_F_7" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_F_7" d="M459.6654141743978,63L459.6654141743978,73.42893218813452Q459.6654141743978,80.5 466.7364819862633,80.5L544.1664352398923,80.5Q551.2375030517578,80.5 551.2375030517578,87.57106781186548L551.2375030517578,108.5L551.2375030517578,179.5L551.2375030517578,321.5L551.2375030517578,410L551.2375030517578,430.9289321881345Q551.2375030517578,438 544.1664352398923,438L537.2041702270508,438Q532.8291702270508,438 532.8291702270508,442.375L532.8291702270508,446.75L532.8291702270508,451.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MzczLjM3NzkxNTcwMDI3NjczLCJ5Ijo2M30seyJ4IjozNzMuMzc3OTE1NzAwMjc2NzMsInkiOjgwLjV9LHsieCI6NjMuNSwieSI6ODAuNX0seyJ4Ijo2My41LCJ5IjoxMDguNX0seyJ4Ijo2My41LCJ5IjoxNzkuNX0seyJ4Ijo2My41LCJ5IjozMjEuNX0seyJ4Ijo2My41LCJ5Ijo0MTB9LHsieCI6NjMuNSwieSI6NDU1LjV9XQ==" data-id="L_A_G_8" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_G_8" d="M373.37791570027673,63L373.37791570027673,73.42893218813452Q373.37791570027673,80.5 366.30684788841126,80.5L70.57106781186548,80.5Q63.5,80.5 63.5,87.57106781186548L63.5,108.5L63.5,179.5L63.5,321.5L63.5,410L63.5,432.75L63.5,451.5"/></g><g class="edgeLabels"><g transform="translate(416.22166570027673, 108.5)" class="edgeLabel"><g transform="translate(-57.20000076293945, -10.5)" data-id="L_A_B_0" class="label"><foreignObject height="21" width="114.4000015258789"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Register Ventilator</p></span></div></foreignObject></g></g><g transform="translate(416.0841649373373, 250.5)" class="edgeLabel"><g transform="translate(-40.0625, -10.5)" data-id="L_B_C_1" class="label"><foreignObject height="21" width="80.125"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Submit Form</p></span></div></foreignObject></g></g><g transform="translate(358.63750076293945, 410)" class="edgeLabel"><g transform="translate(-40.07500076293945, -10.5)" data-id="L_C_D_2" class="label"><foreignObject height="21" width="80.1500015258789"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Store Details</p></span></div></foreignObject></g></g><g transform="translate(248.4654172261556, 250.5)" class="edgeLabel"><g transform="translate(-33.08124923706055, -10.5)" data-id="L_E_C_3" class="label"><foreignObject height="21" width="66.1624984741211"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Send Data</p></span></div></foreignObject></g></g><g transform="translate(259.04375076293945, 410)" class="edgeLabel"><g transform="translate(-42.01874923706055, -10.5)" data-id="L_C_D_4" class="label"><foreignObject height="21" width="84.0374984741211"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Process Data</p></span></div></foreignObject></g></g><g transform="translate(474.97500228881836, 410)" class="edgeLabel"><g transform="translate(-58.76250076293945, -10.5)" data-id="L_C_F_5" class="label"><foreignObject height="21" width="117.5250015258789"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Update Dashboard</p></span></div></foreignObject></g></g><g transform="translate(140.76250076293945, 410)" class="edgeLabel"><g transform="translate(-58.76250076293945, -10.5)" data-id="L_C_G_6" class="label"><foreignObject height="21" width="117.5250015258789"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Update Dashboard</p></span></div></foreignObject></g></g><g transform="translate(550.9750022888184, 250.5)" class="edgeLabel"><g transform="translate(-51.23749923706055, -10.5)" data-id="L_A_F_7" class="label"><foreignObject height="21" width="102.4749984741211"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>View Dashboard</p></span></div></foreignObject></g></g><g transform="translate(63.23749923706055, 250.5)" class="edgeLabel"><g transform="translate(-51.23749923706055, -10.5)" data-id="L_A_G_8" class="label"><foreignObject height="21" width="102.4749984741211"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>View Dashboard</p></span></div></foreignObject></g></g></g></svg>

#### 4. Patient Management

```mermaid
graph TD
    A[Workspace Admin] -->|Register Patient| B[Web Interface]
    B -->|Submit Form| C[Backend Server]
    C -->|Store Details| D[Database]
    E[Ventilator] -->|Send Data| C
    C -->|Process Data| D
    C -->|Update Dashboard| F[Mobile Application]
    C -->|Update Dashboard| G[Web Interface]
    A -->|View Dashboard| F
    A -->|View Dashboard| G
```

<svg aria-roledescription="flowchart-v2" role="graphics-document document" viewBox="4 4 606.2125244140625 510.5" style="max-width: 606.2125244140625px;" class="flowchart" xmlns="http://www.w3.org/2000/svg" width="100%" id="export-svg"><style xmlns="http://www.w3.org/1999/xhtml">@import url("https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.0/css/all.min.css"); p {margin: 0;}</style><style>#export-svg{font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:14px;fill:#333;}#export-svg .error-icon{fill:#ffffff;}#export-svg .error-text{fill:#000000;stroke:#000000;}#export-svg .edge-thickness-normal{stroke-width:1px;}#export-svg .edge-thickness-thick{stroke-width:3.5px;}#export-svg .edge-pattern-solid{stroke-dasharray:0;}#export-svg .edge-thickness-invisible{stroke-width:0;fill:none;}#export-svg .edge-pattern-dashed{stroke-dasharray:3;}#export-svg .edge-pattern-dotted{stroke-dasharray:2;}#export-svg .marker{fill:#000000;stroke:#000000;}#export-svg .marker.cross{stroke:#000000;}#export-svg svg{font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:14px;}#export-svg p{margin:0;}#export-svg .label{font-family:"trebuchet ms",verdana,arial,sans-serif;color:#333;}#export-svg .cluster-label text{fill:#000000;}#export-svg .cluster-label span{color:#000000;}#export-svg .cluster-label span p{background-color:transparent;}#export-svg .label text,#export-svg span{fill:#333;color:#333;}#export-svg .node rect,#export-svg .node circle,#export-svg .node ellipse,#export-svg .node polygon,#export-svg .node path{fill:#ffffff;stroke:#000000;stroke-width:1px;}#export-svg .rough-node .label text,#export-svg .node .label text,#export-svg .image-shape .label,#export-svg .icon-shape .label{text-anchor:middle;}#export-svg .node .katex path{fill:#000;stroke:#000;stroke-width:1px;}#export-svg .rough-node .label,#export-svg .node .label,#export-svg .image-shape .label,#export-svg .icon-shape .label{text-align:center;}#export-svg .node.clickable{cursor:pointer;}#export-svg .root .anchor path{fill:#000000!important;stroke-width:0;stroke:#000000;}#export-svg .arrowheadPath{fill:#000000;}#export-svg .edgePath .path{stroke:#000000;stroke-width:2.0px;}#export-svg .flowchart-link{stroke:#000000;fill:none;}#export-svg .edgeLabel{background-color:hsl(-120, 0%, 80%);text-align:center;}#export-svg .edgeLabel p{background-color:hsl(-120, 0%, 80%);}#export-svg .edgeLabel rect{opacity:0.5;background-color:hsl(-120, 0%, 80%);fill:hsl(-120, 0%, 80%);}#export-svg .labelBkg{background-color:rgba(204, 204, 204, 0.5);}#export-svg .cluster rect{fill:#ffffff;stroke:hsl(0, 0%, 90%);stroke-width:1px;}#export-svg .cluster text{fill:#000000;}#export-svg .cluster span{color:#000000;}#export-svg div.mermaidTooltip{position:absolute;text-align:center;max-width:200px;padding:2px;font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:12px;background:#ffffff;border:1px solid hsl(0, 0%, 90%);border-radius:2px;pointer-events:none;z-index:100;}#export-svg .flowchartTitleText{text-anchor:middle;font-size:18px;fill:#333;}#export-svg rect.text{fill:none;stroke-width:0;}#export-svg .icon-shape,#export-svg .image-shape{background-color:hsl(-120, 0%, 80%);text-align:center;}#export-svg .icon-shape p,#export-svg .image-shape p{background-color:hsl(-120, 0%, 80%);padding:2px;}#export-svg .icon-shape rect,#export-svg .image-shape rect{opacity:0.5;background-color:hsl(-120, 0%, 80%);fill:hsl(-120, 0%, 80%);}#export-svg .node .neo-node{stroke:#000000;}#export-svg [data-look="neo"].node rect,#export-svg [data-look="neo"].cluster rect,#export-svg [data-look="neo"].node polygon{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node rect,#export-svg [data-look="neo"].node polygon,#export-svg [data-look="neo"].node path{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node .neo-line path{stroke:hsl(0, 0%, 70%);filter:none;}#export-svg [data-look="neo"].node circle{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node circle .state-start{fill:#000000;}#export-svg [data-look="neo"].statediagram-cluster rect{fill:#ffffff;stroke:url(#export-svg-gradient);stroke-width:1px;}#export-svg [data-look="neo"].icon-shape .icon{fill:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].icon-shape .icon-neo path{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg :root{--mermaid-font-family:"trebuchet ms",verdana,arial,sans-serif;}</style><g><marker orient="auto" markerHeight="8" markerWidth="8" markerUnits="userSpaceOnUse" refY="5" refX="5" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-pointEnd"><path style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 0 0 L 10 5 L 0 10 z"/></marker><marker orient="auto" markerHeight="8" markerWidth="8" markerUnits="userSpaceOnUse" refY="5" refX="4.5" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-pointStart"><path style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 0 5 L 10 10 L 10 0 z"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5" refX="11" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-circleEnd"><circle style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" r="5" cy="5" cx="5"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5" refX="-1" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-circleStart"><circle style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" r="5" cy="5" cx="5"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5.2" refX="12" viewBox="0 0 11 11" class="marker cross flowchart-v2" id="export-svg_flowchart-v2-crossEnd"><path style="stroke-width: 2; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 1,1 l 9,9 M 10,1 l -9,9"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5.2" refX="-1" viewBox="0 0 11 11" class="marker cross flowchart-v2" id="export-svg_flowchart-v2-crossStart"><path style="stroke-width: 2; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 1,1 l 9,9 M 10,1 l -9,9"/></marker></g><linearGradient y2="0%" x2="100%" y1="0%" x1="0%" gradientUnits="objectBoundingBox" id="export-svg-gradient"><stop stop-opacity="1" stop-color="#0042eb" offset="0%"/><stop stop-opacity="1" stop-color="#eb0042" offset="100%"/></linearGradient><g class="subgraphs"/><g class="nodes"><g transform="translate(416.5216649373373, 37.5)" data-look="classic" data-et="node" data-node="true" data-id="A" id="flowchart-A-2366" class="node default"><rect stroke="url(#gradient)" height="51" width="172.57500457763672" y="-25.5" x="-86.28750228881836" data-id="A" style="" class="basic label-container"/><g transform="translate(-56.28750228881836, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="112.57500457763672"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Workspace Admin</p></span></div></foreignObject></g></g><g transform="translate(416.5216649373373, 179.5)" data-look="classic" data-et="node" data-node="true" data-id="B" id="flowchart-B-2367" class="node default"><rect stroke="url(#gradient)" height="51" width="146.9000015258789" y="-25.5" x="-73.45000076293945" data-id="B" style="" class="basic label-container"/><g transform="translate(-43.45000076293945, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="86.9000015258789"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Web Interface</p></span></div></foreignObject></g></g><g transform="translate(275.4862518310547, 321.5)" data-look="classic" data-et="node" data-node="true" data-id="C" id="flowchart-C-2369" class="node default"><rect stroke="url(#gradient)" height="51" width="159.6125030517578" y="-25.5" x="-79.8062515258789" data-id="C" style="" class="basic label-container"/><g transform="translate(-49.806251525878906, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="99.61250305175781"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Backend Server</p></span></div></foreignObject></g></g><g transform="translate(279.5145848592123, 481)" data-look="classic" data-et="node" data-node="true" data-id="D" id="flowchart-D-2371" class="node default"><rect stroke="url(#gradient)" height="51" width="119.9375" y="-25.5" x="-59.96875" data-id="D" style="" class="basic label-container"/><g transform="translate(-29.96875, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="59.9375"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Database</p></span></div></foreignObject></g></g><g transform="translate(248.88416798909506, 179.5)" data-look="classic" data-et="node" data-node="true" data-id="E" id="flowchart-E-2372" class="node default"><rect stroke="url(#gradient)" height="51" width="118.375" y="-25.5" x="-59.1875" data-id="E" style="" class="basic label-container"/><g transform="translate(-29.1875, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="58.375"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Ventilator</p></span></div></foreignObject></g></g><g transform="translate(504.02083587646484, 481)" data-look="classic" data-et="node" data-node="true" data-id="F" id="flowchart-F-2377" class="node default"><rect stroke="url(#gradient)" height="51" width="172.8499984741211" y="-25.5" x="-86.42499923706055" data-id="F" style="" class="basic label-container"/><g transform="translate(-56.42499923706055, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="112.8499984741211"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Mobile Application</p></span></div></foreignObject></g></g><g transform="translate(87.98333231608073, 481)" data-look="classic" data-et="node" data-node="true" data-id="G" id="flowchart-G-2379" class="node default"><rect stroke="url(#gradient)" height="51" width="146.9000015258789" y="-25.5" x="-73.45000076293945" data-id="G" style="" class="basic label-container"/><g transform="translate(-43.45000076293945, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="86.9000015258789"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Web Interface</p></span></div></foreignObject></g></g></g><g class="edges edgePaths"><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NDE2LjUyMTY2NDkzNzMzNzMsInkiOjYzfSx7IngiOjQxNi41MjE2NjQ5MzczMzczLCJ5IjoxNTR9XQ==" data-id="L_A_B_0" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_B_0" d="M416.5216649373373,63L416.5216649373373,108.5L416.5216649373373,150"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NDE2LjUyMTY2NDkzNzMzNzMsInkiOjIwNX0seyJ4Ijo0MTYuNTIxNjY0OTM3MzM3MywieSI6Mjc4LjV9LHsieCI6MzAyLjA4ODMzNTY3MzAxNDM0LCJ5IjoyNzguNX0seyJ4IjozMDIuMDg4MzM1NjczMDE0MzQsInkiOjI5Nn1d" data-id="L_B_C_1" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_B_C_1" d="M416.5216649373373,205L416.5216649373373,271.4289321881345Q416.5216649373373,278.5 409.4505971254718,278.5L306.46333567301434,278.5Q302.08833567301434,278.5 302.08833567301434,282.875L302.08833567301434,287.25L302.08833567301434,292"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MjkxLjQ0NzUwMjEzNjIzMDQ3LCJ5IjozNDd9LHsieCI6MjkxLjQ0NzUwMjEzNjIzMDQ3LCJ5IjozODJ9LHsieCI6MzU5LjA2MjUsInkiOjM4Mn0seyJ4IjozNTkuMDYyNSwieSI6NDM4fSx7IngiOjI5OS41MDQxNjgxOTI1NDU2LCJ5Ijo0Mzh9LHsieCI6Mjk5LjUwNDE2ODE5MjU0NTYsInkiOjQ1NS41fV0=" data-id="L_C_D_2" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_C_D_2" d="M291.44750213623047,347L291.44750213623047,374.9289321881345Q291.44750213623047,382 298.51856994809594,382L351.9914321881345,382Q359.0625,382 359.0625,389.0710678118655L359.0625,430.9289321881345Q359.0625,438 351.9914321881345,438L303.8791681925456,438Q299.5041681925456,438 299.5041681925456,442.375L299.5041681925456,446.75L299.5041681925456,451.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MjQ4Ljg4NDE2Nzk4OTA5NTA2LCJ5IjoyMDV9LHsieCI6MjQ4Ljg4NDE2Nzk4OTA5NTA2LCJ5IjoyOTZ9XQ==" data-id="L_E_C_3" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_E_C_3" d="M248.88416798909506,205L248.88416798909506,250.5L248.88416798909506,292"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MjU5LjUyNTAwMTUyNTg3ODksInkiOjM0N30seyJ4IjoyNTkuNTI1MDAxNTI1ODc4OSwieSI6NDU1LjV9XQ==" data-id="L_C_D_4" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_C_D_4" d="M259.5250015258789,347L259.5250015258789,401.25L259.5250015258789,451.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MzIzLjM3MDAwMjc0NjU4MjAzLCJ5IjozNDd9LHsieCI6MzIzLjM3MDAwMjc0NjU4MjAzLCJ5IjozNjQuNX0seyJ4Ijo0NzUuMjEyNTAxNTI1ODc4OSwieSI6MzY0LjV9LHsieCI6NDc1LjIxMjUwMTUyNTg3ODksInkiOjQ1NS41fV0=" data-id="L_C_F_5" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_C_F_5" d="M323.37000274658203,347L323.37000274658203,357.4289321881345Q323.37000274658203,364.5 330.4410705584475,364.5L468.14143371401343,364.5Q475.2125015258789,364.5 475.2125015258789,371.5710678118655L475.2125015258789,410L475.2125015258789,451.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MjI3LjYwMjUwMDkxNTUyNzM0LCJ5IjozNDd9LHsieCI6MjI3LjYwMjUwMDkxNTUyNzM0LCJ5IjozNjQuNX0seyJ4IjoxNDEsInkiOjM2NC41fSx7IngiOjE0MSwieSI6NDM4fSx7IngiOjExMi40NjY2NjQ2MzIxNjE0NSwieSI6NDM4fSx7IngiOjExMi40NjY2NjQ2MzIxNjE0NSwieSI6NDU1LjV9XQ==" data-id="L_C_G_6" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_C_G_6" d="M227.60250091552734,347L227.60250091552734,357.4289321881345Q227.60250091552734,364.5 220.53143310366187,364.5L148.07106781186548,364.5Q141,364.5 141,371.5710678118655L141,430.9289321881345Q141,438 133.92893218813452,438L116.84166463216145,438Q112.46666463216145,438 112.46666463216145,442.375L112.46666463216145,446.75L112.46666463216145,451.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6NDU5LjY2NTQxNDE3NDM5NzgsInkiOjYzfSx7IngiOjQ1OS42NjU0MTQxNzQzOTc4LCJ5Ijo4MC41fSx7IngiOjU1MS4yMzc1MDMwNTE3NTc4LCJ5Ijo4MC41fSx7IngiOjU1MS4yMzc1MDMwNTE3NTc4LCJ5IjoxMDguNX0seyJ4Ijo1NTEuMjM3NTAzMDUxNzU3OCwieSI6MTc5LjV9LHsieCI6NTUxLjIzNzUwMzA1MTc1NzgsInkiOjMyMS41fSx7IngiOjU1MS4yMzc1MDMwNTE3NTc4LCJ5Ijo0MTB9LHsieCI6NTUxLjIzNzUwMzA1MTc1NzgsInkiOjQzOH0seyJ4Ijo1MzIuODI5MTcwMjI3MDUwOCwieSI6NDM4fSx7IngiOjUzMi44MjkxNzAyMjcwNTA4LCJ5Ijo0NTUuNX1d" data-id="L_A_F_7" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_F_7" d="M459.6654141743978,63L459.6654141743978,73.42893218813452Q459.6654141743978,80.5 466.7364819862633,80.5L544.1664352398923,80.5Q551.2375030517578,80.5 551.2375030517578,87.57106781186548L551.2375030517578,108.5L551.2375030517578,179.5L551.2375030517578,321.5L551.2375030517578,410L551.2375030517578,430.9289321881345Q551.2375030517578,438 544.1664352398923,438L537.2041702270508,438Q532.8291702270508,438 532.8291702270508,442.375L532.8291702270508,446.75L532.8291702270508,451.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MzczLjM3NzkxNTcwMDI3NjczLCJ5Ijo2M30seyJ4IjozNzMuMzc3OTE1NzAwMjc2NzMsInkiOjgwLjV9LHsieCI6NjMuNSwieSI6ODAuNX0seyJ4Ijo2My41LCJ5IjoxMDguNX0seyJ4Ijo2My41LCJ5IjoxNzkuNX0seyJ4Ijo2My41LCJ5IjozMjEuNX0seyJ4Ijo2My41LCJ5Ijo0MTB9LHsieCI6NjMuNSwieSI6NDU1LjV9XQ==" data-id="L_A_G_8" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_G_8" d="M373.37791570027673,63L373.37791570027673,73.42893218813452Q373.37791570027673,80.5 366.30684788841126,80.5L70.57106781186548,80.5Q63.5,80.5 63.5,87.57106781186548L63.5,108.5L63.5,179.5L63.5,321.5L63.5,410L63.5,432.75L63.5,451.5"/></g><g class="edgeLabels"><g transform="translate(416.3279164632162, 108.5)" class="edgeLabel"><g transform="translate(-49.806251525878906, -10.5)" data-id="L_A_B_0" class="label"><foreignObject height="21" width="99.61250305175781"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Register Patient</p></span></div></foreignObject></g></g><g transform="translate(416.0841649373373, 250.5)" class="edgeLabel"><g transform="translate(-40.0625, -10.5)" data-id="L_B_C_1" class="label"><foreignObject height="21" width="80.125"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Submit Form</p></span></div></foreignObject></g></g><g transform="translate(358.63750076293945, 410)" class="edgeLabel"><g transform="translate(-40.07500076293945, -10.5)" data-id="L_C_D_2" class="label"><foreignObject height="21" width="80.1500015258789"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Store Details</p></span></div></foreignObject></g></g><g transform="translate(248.4654172261556, 250.5)" class="edgeLabel"><g transform="translate(-33.08124923706055, -10.5)" data-id="L_E_C_3" class="label"><foreignObject height="21" width="66.1624984741211"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Send Data</p></span></div></foreignObject></g></g><g transform="translate(259.04375076293945, 410)" class="edgeLabel"><g transform="translate(-42.01874923706055, -10.5)" data-id="L_C_D_4" class="label"><foreignObject height="21" width="84.0374984741211"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Process Data</p></span></div></foreignObject></g></g><g transform="translate(474.97500228881836, 410)" class="edgeLabel"><g transform="translate(-58.76250076293945, -10.5)" data-id="L_C_F_5" class="label"><foreignObject height="21" width="117.5250015258789"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Update Dashboard</p></span></div></foreignObject></g></g><g transform="translate(140.76250076293945, 410)" class="edgeLabel"><g transform="translate(-58.76250076293945, -10.5)" data-id="L_C_G_6" class="label"><foreignObject height="21" width="117.5250015258789"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Update Dashboard</p></span></div></foreignObject></g></g><g transform="translate(550.9750022888184, 250.5)" class="edgeLabel"><g transform="translate(-51.23749923706055, -10.5)" data-id="L_A_F_7" class="label"><foreignObject height="21" width="102.4749984741211"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>View Dashboard</p></span></div></foreignObject></g></g><g transform="translate(63.23749923706055, 250.5)" class="edgeLabel"><g transform="translate(-51.23749923706055, -10.5)" data-id="L_A_G_8" class="label"><foreignObject height="21" width="102.4749984741211"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>View Dashboard</p></span></div></foreignObject></g></g></g></svg>

#### 5. Alerts and Notifications

```mermaid
graph TD
    A[Backend Server] -->|Detect Critical Event| B[Alert Generation]
    B -->|Generate Alert| C[Notification Service]
    C -->|Send Alert| D[User]
    D -->|Update Preferences| E[Mobile Application]
    D -->|Update Preferences| F[Web Interface]
    E -->|Submit Form| A
    F -->|Submit Form| A
    A -->|Update Preferences| G[Database]
```

<svg aria-roledescription="flowchart-v2" role="graphics-document document" viewBox="4 4 421.75 652.5" style="max-width: 421.75px;" class="flowchart" xmlns="http://www.w3.org/2000/svg" width="100%" id="export-svg"><style xmlns="http://www.w3.org/1999/xhtml">@import url("https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.0/css/all.min.css"); p {margin: 0;}</style><style>#export-svg{font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:14px;fill:#333;}#export-svg .error-icon{fill:#ffffff;}#export-svg .error-text{fill:#000000;stroke:#000000;}#export-svg .edge-thickness-normal{stroke-width:1px;}#export-svg .edge-thickness-thick{stroke-width:3.5px;}#export-svg .edge-pattern-solid{stroke-dasharray:0;}#export-svg .edge-thickness-invisible{stroke-width:0;fill:none;}#export-svg .edge-pattern-dashed{stroke-dasharray:3;}#export-svg .edge-pattern-dotted{stroke-dasharray:2;}#export-svg .marker{fill:#000000;stroke:#000000;}#export-svg .marker.cross{stroke:#000000;}#export-svg svg{font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:14px;}#export-svg p{margin:0;}#export-svg .label{font-family:"trebuchet ms",verdana,arial,sans-serif;color:#333;}#export-svg .cluster-label text{fill:#000000;}#export-svg .cluster-label span{color:#000000;}#export-svg .cluster-label span p{background-color:transparent;}#export-svg .label text,#export-svg span{fill:#333;color:#333;}#export-svg .node rect,#export-svg .node circle,#export-svg .node ellipse,#export-svg .node polygon,#export-svg .node path{fill:#ffffff;stroke:#000000;stroke-width:1px;}#export-svg .rough-node .label text,#export-svg .node .label text,#export-svg .image-shape .label,#export-svg .icon-shape .label{text-anchor:middle;}#export-svg .node .katex path{fill:#000;stroke:#000;stroke-width:1px;}#export-svg .rough-node .label,#export-svg .node .label,#export-svg .image-shape .label,#export-svg .icon-shape .label{text-align:center;}#export-svg .node.clickable{cursor:pointer;}#export-svg .root .anchor path{fill:#000000!important;stroke-width:0;stroke:#000000;}#export-svg .arrowheadPath{fill:#000000;}#export-svg .edgePath .path{stroke:#000000;stroke-width:2.0px;}#export-svg .flowchart-link{stroke:#000000;fill:none;}#export-svg .edgeLabel{background-color:hsl(-120, 0%, 80%);text-align:center;}#export-svg .edgeLabel p{background-color:hsl(-120, 0%, 80%);}#export-svg .edgeLabel rect{opacity:0.5;background-color:hsl(-120, 0%, 80%);fill:hsl(-120, 0%, 80%);}#export-svg .labelBkg{background-color:rgba(204, 204, 204, 0.5);}#export-svg .cluster rect{fill:#ffffff;stroke:hsl(0, 0%, 90%);stroke-width:1px;}#export-svg .cluster text{fill:#000000;}#export-svg .cluster span{color:#000000;}#export-svg div.mermaidTooltip{position:absolute;text-align:center;max-width:200px;padding:2px;font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:12px;background:#ffffff;border:1px solid hsl(0, 0%, 90%);border-radius:2px;pointer-events:none;z-index:100;}#export-svg .flowchartTitleText{text-anchor:middle;font-size:18px;fill:#333;}#export-svg rect.text{fill:none;stroke-width:0;}#export-svg .icon-shape,#export-svg .image-shape{background-color:hsl(-120, 0%, 80%);text-align:center;}#export-svg .icon-shape p,#export-svg .image-shape p{background-color:hsl(-120, 0%, 80%);padding:2px;}#export-svg .icon-shape rect,#export-svg .image-shape rect{opacity:0.5;background-color:hsl(-120, 0%, 80%);fill:hsl(-120, 0%, 80%);}#export-svg .node .neo-node{stroke:#000000;}#export-svg [data-look="neo"].node rect,#export-svg [data-look="neo"].cluster rect,#export-svg [data-look="neo"].node polygon{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node rect,#export-svg [data-look="neo"].node polygon,#export-svg [data-look="neo"].node path{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node .neo-line path{stroke:hsl(0, 0%, 70%);filter:none;}#export-svg [data-look="neo"].node circle{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node circle .state-start{fill:#000000;}#export-svg [data-look="neo"].statediagram-cluster rect{fill:#ffffff;stroke:url(#export-svg-gradient);stroke-width:1px;}#export-svg [data-look="neo"].icon-shape .icon{fill:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].icon-shape .icon-neo path{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg :root{--mermaid-font-family:"trebuchet ms",verdana,arial,sans-serif;}</style><g><marker orient="auto" markerHeight="8" markerWidth="8" markerUnits="userSpaceOnUse" refY="5" refX="5" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-pointEnd"><path style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 0 0 L 10 5 L 0 10 z"/></marker><marker orient="auto" markerHeight="8" markerWidth="8" markerUnits="userSpaceOnUse" refY="5" refX="4.5" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-pointStart"><path style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 0 5 L 10 10 L 10 0 z"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5" refX="11" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-circleEnd"><circle style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" r="5" cy="5" cx="5"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5" refX="-1" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-circleStart"><circle style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" r="5" cy="5" cx="5"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5.2" refX="12" viewBox="0 0 11 11" class="marker cross flowchart-v2" id="export-svg_flowchart-v2-crossEnd"><path style="stroke-width: 2; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 1,1 l 9,9 M 10,1 l -9,9"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5.2" refX="-1" viewBox="0 0 11 11" class="marker cross flowchart-v2" id="export-svg_flowchart-v2-crossStart"><path style="stroke-width: 2; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 1,1 l 9,9 M 10,1 l -9,9"/></marker></g><linearGradient y2="0%" x2="100%" y1="0%" x1="0%" gradientUnits="objectBoundingBox" id="export-svg-gradient"><stop stop-opacity="1" stop-color="#0042eb" offset="0%"/><stop stop-opacity="1" stop-color="#eb0042" offset="100%"/></linearGradient><g class="subgraphs"/><g class="nodes"><g transform="translate(304.72291310628253, 339)" data-look="classic" data-et="node" data-node="true" data-id="A" id="flowchart-A-2168" class="node default"><rect stroke="url(#gradient)" height="51" width="159.6125030517578" y="-25.5" x="-79.8062515258789" data-id="A" style="" class="basic label-container"/><g transform="translate(-49.806251525878906, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="99.61250305175781"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Backend Server</p></span></div></foreignObject></g></g><g transform="translate(331.3249969482422, 481)" data-look="classic" data-et="node" data-node="true" data-id="B" id="flowchart-B-2169" class="node default"><rect stroke="url(#gradient)" height="51" width="161.95000457763672" y="-25.5" x="-80.97500228881836" data-id="B" style="" class="basic label-container"/><g transform="translate(-50.97500228881836, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="101.95000457763672"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Alert Generation</p></span></div></foreignObject></g></g><g transform="translate(301.3520812988281, 623)" data-look="classic" data-et="node" data-node="true" data-id="C" id="flowchart-C-2171" class="node default"><rect stroke="url(#gradient)" height="51" width="179.8375015258789" y="-25.5" x="-89.91875076293945" data-id="C" style="" class="basic label-container"/><g transform="translate(-59.91875076293945, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="119.8375015258789"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Notification Service</p></span></div></foreignObject></g></g><g transform="translate(308.9343719482422, 37.5)" data-look="classic" data-et="node" data-node="true" data-id="D" id="flowchart-D-2173" class="node default"><rect stroke="url(#gradient)" height="51" width="89.5625" y="-25.5" x="-44.78125" data-id="D" style="" class="basic label-container"/><g transform="translate(-14.78125, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="29.5625"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>User</p></span></div></foreignObject></g></g><g transform="translate(331.3249969482422, 197)" data-look="classic" data-et="node" data-node="true" data-id="E" id="flowchart-E-2175" class="node default"><rect stroke="url(#gradient)" height="51" width="172.8499984741211" y="-25.5" x="-86.42499923706055" data-id="E" style="" class="basic label-container"/><g transform="translate(-56.42499923706055, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="112.8499984741211"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Mobile Application</p></span></div></foreignObject></g></g><g transform="translate(136.4499969482422, 197)" data-look="classic" data-et="node" data-node="true" data-id="F" id="flowchart-F-2177" class="node default"><rect stroke="url(#gradient)" height="51" width="146.9000015258789" y="-25.5" x="-73.45000076293945" data-id="F" style="" class="basic label-container"/><g transform="translate(-43.45000076293945, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="86.9000015258789"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Web Interface</p></span></div></foreignObject></g></g><g transform="translate(155.3812484741211, 481)" data-look="classic" data-et="node" data-node="true" data-id="G" id="flowchart-G-2183" class="node default"><rect stroke="url(#gradient)" height="51" width="119.9375" y="-25.5" x="-59.96875" data-id="G" style="" class="basic label-container"/><g transform="translate(-29.96875, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="59.9375"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Database</p></span></div></foreignObject></g></g></g><g class="edges edgePaths"><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MzMxLjMyNDk5Njk0ODI0MjIsInkiOjM2NC41fSx7IngiOjMzMS4zMjQ5OTY5NDgyNDIyLCJ5Ijo0NTUuNX1d" data-id="L_A_B_0" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_B_0" d="M331.3249969482422,364.5L331.3249969482422,410L331.3249969482422,451.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MzMxLjMyNDk5Njk0ODI0MjIsInkiOjUwNi41fSx7IngiOjMzMS4zMjQ5OTY5NDgyNDIyLCJ5Ijo1OTcuNX1d" data-id="L_B_C_1" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_B_C_1" d="M331.3249969482422,506.5L331.3249969482422,552L331.3249969482422,593.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MjcxLjM3OTE2NTY0OTQxNDA2LCJ5Ijo1OTcuNX0seyJ4IjoyNzEuMzc5MTY1NjQ5NDE0MDYsInkiOjU4MH0seyJ4Ijo0NC41LCJ5Ijo1ODB9LHsieCI6NDQuNSwieSI6NTUyfSx7IngiOjQ0LjUsInkiOjQ4MX0seyJ4Ijo0NC41LCJ5Ijo0MTB9LHsieCI6NDQuNSwieSI6MjY4fSx7IngiOjQ0LjUsInkiOjE5N30seyJ4Ijo0NC41LCJ5IjoxMjZ9LHsieCI6NDQuNSwieSI6ODAuNX0seyJ4IjoyODYuNTQzNzQ2OTQ4MjQyMiwieSI6ODAuNX0seyJ4IjoyODYuNTQzNzQ2OTQ4MjQyMiwieSI6NjN9XQ==" data-id="L_C_D_2" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_C_D_2" d="M271.37916564941406,597.5L271.37916564941406,587.0710678118655Q271.37916564941406,580 264.3080978375486,580L51.571067811865476,580Q44.5,580 44.5,572.9289321881345L44.5,552L44.5,481L44.5,410L44.5,268L44.5,197L44.5,126L44.5,87.57106781186548Q44.5,80.5 51.571067811865476,80.5L282.1687469482422,80.5Q286.5437469482422,80.5 286.5437469482422,76.125L286.5437469482422,71.75L286.5437469482422,67"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MzMxLjMyNDk5Njk0ODI0MjIsInkiOjYzfSx7IngiOjMzMS4zMjQ5OTY5NDgyNDIyLCJ5IjoxNzEuNX1d" data-id="L_D_E_3" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_D_E_3" d="M331.3249969482422,63L331.3249969482422,117.25L331.3249969482422,167.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MzA4LjkzNDM3MTk0ODI0MjIsInkiOjYzfSx7IngiOjMwOC45MzQzNzE5NDgyNDIyLCJ5Ijo5OH0seyJ4IjoxMzYuNDQ5OTk2OTQ4MjQyMiwieSI6OTh9LHsieCI6MTM2LjQ0OTk5Njk0ODI0MjIsInkiOjE3MS41fV0=" data-id="L_D_F_4" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_D_F_4" d="M308.9343719482422,63L308.9343719482422,90.92893218813452Q308.9343719482422,98 301.8633041363767,98L143.52106476010766,98Q136.4499969482422,98 136.4499969482422,105.07106781186548L136.4499969482422,134.75L136.4499969482422,167.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MzMxLjMyNDk5Njk0ODI0MjIsInkiOjIyMi41fSx7IngiOjMzMS4zMjQ5OTY5NDgyNDIyLCJ5IjozMTMuNX1d" data-id="L_E_A_5" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_E_A_5" d="M331.3249969482422,222.5L331.3249969482422,268L331.3249969482422,309.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTM2LjQ0OTk5Njk0ODI0MjIsInkiOjIyMi41fSx7IngiOjEzNi40NDk5OTY5NDgyNDIyLCJ5IjoyOTZ9LHsieCI6Mjc4LjEyMDgyOTI2NDMyMjksInkiOjI5Nn0seyJ4IjoyNzguMTIwODI5MjY0MzIyOSwieSI6MzEzLjV9XQ==" data-id="L_F_A_6" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_F_A_6" d="M136.4499969482422,222.5L136.4499969482422,288.9289321881345Q136.4499969482422,296 143.52106476010766,296L273.7458292643229,296Q278.1208292643229,296 278.1208292643229,300.375L278.1208292643229,304.75L278.1208292643229,309.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6Mjc4LjEyMDgyOTI2NDMyMjksInkiOjM2NC41fSx7IngiOjI3OC4xMjA4MjkyNjQzMjI5LCJ5IjozODJ9LHsieCI6MTU1LjM4MTI0ODQ3NDEyMTEsInkiOjM4Mn0seyJ4IjoxNTUuMzgxMjQ4NDc0MTIxMSwieSI6NDU1LjV9XQ==" data-id="L_A_G_7" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_G_7" d="M278.1208292643229,364.5L278.1208292643229,374.9289321881345Q278.1208292643229,382 271.0497614524574,382L162.45231628598657,382Q155.3812484741211,382 155.3812484741211,389.0710678118655L155.3812484741211,418.75L155.3812484741211,451.5"/></g><g class="edgeLabels"><g transform="translate(331.23749923706055, 410)" class="edgeLabel"><g transform="translate(-63.41250228881836, -10.5)" data-id="L_A_B_0" class="label"><foreignObject height="21" width="126.82500457763672"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Detect Critical Event</p></span></div></foreignObject></g></g><g transform="translate(330.96874618530273, 552)" class="edgeLabel"><g transform="translate(-45.14374923706055, -10.5)" data-id="L_B_C_1" class="label"><foreignObject height="21" width="90.2874984741211"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Generate Alert</p></span></div></foreignObject></g></g><g transform="translate(44.29999923706055, 339)" class="edgeLabel"><g transform="translate(-32.29999923706055, -10.5)" data-id="L_C_D_2" class="label"><foreignObject height="21" width="64.5999984741211"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Send Alert</p></span></div></foreignObject></g></g><g transform="translate(331.08749771118164, 126)" class="edgeLabel"><g transform="translate(-62.26250076293945, -10.5)" data-id="L_D_E_3" class="label"><foreignObject height="21" width="124.5250015258789"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Update Preferences</p></span></div></foreignObject></g></g><g transform="translate(136.21249771118164, 126)" class="edgeLabel"><g transform="translate(-62.26250076293945, -10.5)" data-id="L_D_F_4" class="label"><foreignObject height="21" width="124.5250015258789"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Update Preferences</p></span></div></foreignObject></g></g><g transform="translate(330.8874969482422, 268)" class="edgeLabel"><g transform="translate(-40.0625, -10.5)" data-id="L_E_A_5" class="label"><foreignObject height="21" width="80.125"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Submit Form</p></span></div></foreignObject></g></g><g transform="translate(136.0124969482422, 268)" class="edgeLabel"><g transform="translate(-40.0625, -10.5)" data-id="L_F_A_6" class="label"><foreignObject height="21" width="80.125"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Submit Form</p></span></div></foreignObject></g></g><g transform="translate(155.14374923706055, 410)" class="edgeLabel"><g transform="translate(-62.26250076293945, -10.5)" data-id="L_A_G_7" class="label"><foreignObject height="21" width="124.5250015258789"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Update Preferences</p></span></div></foreignObject></g></g></g></svg>

#### 6. Data Analytics

```mermaid
graph TD
    A[User] -->|Request Report| B[Mobile Application]
    A -->|Request Report| C[Web Interface]
    B -->|Submit Request| D[Backend Server]
    C -->|Submit Request| D
    D -->|Retrieve Data| E[Database]
    D -->|Analyze Data| F[Data Analytics]
    F -->|Generate Report| G[Report Service]
    G -->|Provide Report| A
```

<svg aria-roledescription="flowchart-v2" role="graphics-document document" viewBox="4 4 436.2500305175781 652.5" style="max-width: 436.2500305175781px;" class="flowchart" xmlns="http://www.w3.org/2000/svg" width="100%" id="export-svg"><style xmlns="http://www.w3.org/1999/xhtml">@import url("https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.0/css/all.min.css"); p {margin: 0;}</style><style>#export-svg{font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:14px;fill:#333;}#export-svg .error-icon{fill:#ffffff;}#export-svg .error-text{fill:#000000;stroke:#000000;}#export-svg .edge-thickness-normal{stroke-width:1px;}#export-svg .edge-thickness-thick{stroke-width:3.5px;}#export-svg .edge-pattern-solid{stroke-dasharray:0;}#export-svg .edge-thickness-invisible{stroke-width:0;fill:none;}#export-svg .edge-pattern-dashed{stroke-dasharray:3;}#export-svg .edge-pattern-dotted{stroke-dasharray:2;}#export-svg .marker{fill:#000000;stroke:#000000;}#export-svg .marker.cross{stroke:#000000;}#export-svg svg{font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:14px;}#export-svg p{margin:0;}#export-svg .label{font-family:"trebuchet ms",verdana,arial,sans-serif;color:#333;}#export-svg .cluster-label text{fill:#000000;}#export-svg .cluster-label span{color:#000000;}#export-svg .cluster-label span p{background-color:transparent;}#export-svg .label text,#export-svg span{fill:#333;color:#333;}#export-svg .node rect,#export-svg .node circle,#export-svg .node ellipse,#export-svg .node polygon,#export-svg .node path{fill:#ffffff;stroke:#000000;stroke-width:1px;}#export-svg .rough-node .label text,#export-svg .node .label text,#export-svg .image-shape .label,#export-svg .icon-shape .label{text-anchor:middle;}#export-svg .node .katex path{fill:#000;stroke:#000;stroke-width:1px;}#export-svg .rough-node .label,#export-svg .node .label,#export-svg .image-shape .label,#export-svg .icon-shape .label{text-align:center;}#export-svg .node.clickable{cursor:pointer;}#export-svg .root .anchor path{fill:#000000!important;stroke-width:0;stroke:#000000;}#export-svg .arrowheadPath{fill:#000000;}#export-svg .edgePath .path{stroke:#000000;stroke-width:2.0px;}#export-svg .flowchart-link{stroke:#000000;fill:none;}#export-svg .edgeLabel{background-color:hsl(-120, 0%, 80%);text-align:center;}#export-svg .edgeLabel p{background-color:hsl(-120, 0%, 80%);}#export-svg .edgeLabel rect{opacity:0.5;background-color:hsl(-120, 0%, 80%);fill:hsl(-120, 0%, 80%);}#export-svg .labelBkg{background-color:rgba(204, 204, 204, 0.5);}#export-svg .cluster rect{fill:#ffffff;stroke:hsl(0, 0%, 90%);stroke-width:1px;}#export-svg .cluster text{fill:#000000;}#export-svg .cluster span{color:#000000;}#export-svg div.mermaidTooltip{position:absolute;text-align:center;max-width:200px;padding:2px;font-family:"trebuchet ms",verdana,arial,sans-serif;font-size:12px;background:#ffffff;border:1px solid hsl(0, 0%, 90%);border-radius:2px;pointer-events:none;z-index:100;}#export-svg .flowchartTitleText{text-anchor:middle;font-size:18px;fill:#333;}#export-svg rect.text{fill:none;stroke-width:0;}#export-svg .icon-shape,#export-svg .image-shape{background-color:hsl(-120, 0%, 80%);text-align:center;}#export-svg .icon-shape p,#export-svg .image-shape p{background-color:hsl(-120, 0%, 80%);padding:2px;}#export-svg .icon-shape rect,#export-svg .image-shape rect{opacity:0.5;background-color:hsl(-120, 0%, 80%);fill:hsl(-120, 0%, 80%);}#export-svg .node .neo-node{stroke:#000000;}#export-svg [data-look="neo"].node rect,#export-svg [data-look="neo"].cluster rect,#export-svg [data-look="neo"].node polygon{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node rect,#export-svg [data-look="neo"].node polygon,#export-svg [data-look="neo"].node path{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node .neo-line path{stroke:hsl(0, 0%, 70%);filter:none;}#export-svg [data-look="neo"].node circle{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].node circle .state-start{fill:#000000;}#export-svg [data-look="neo"].statediagram-cluster rect{fill:#ffffff;stroke:url(#export-svg-gradient);stroke-width:1px;}#export-svg [data-look="neo"].icon-shape .icon{fill:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg [data-look="neo"].icon-shape .icon-neo path{stroke:url(#export-svg-gradient);filter:drop-shadow( 0px 1px 2px rgba(0, 0, 0, 0.25));}#export-svg :root{--mermaid-font-family:"trebuchet ms",verdana,arial,sans-serif;}</style><g><marker orient="auto" markerHeight="8" markerWidth="8" markerUnits="userSpaceOnUse" refY="5" refX="5" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-pointEnd"><path style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 0 0 L 10 5 L 0 10 z"/></marker><marker orient="auto" markerHeight="8" markerWidth="8" markerUnits="userSpaceOnUse" refY="5" refX="4.5" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-pointStart"><path style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 0 5 L 10 10 L 10 0 z"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5" refX="11" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-circleEnd"><circle style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" r="5" cy="5" cx="5"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5" refX="-1" viewBox="0 0 10 10" class="marker flowchart-v2" id="export-svg_flowchart-v2-circleStart"><circle style="stroke-width: 1; stroke-dasharray: 1, 0;" class="arrowMarkerPath" r="5" cy="5" cx="5"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5.2" refX="12" viewBox="0 0 11 11" class="marker cross flowchart-v2" id="export-svg_flowchart-v2-crossEnd"><path style="stroke-width: 2; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 1,1 l 9,9 M 10,1 l -9,9"/></marker><marker orient="auto" markerHeight="11" markerWidth="11" markerUnits="userSpaceOnUse" refY="5.2" refX="-1" viewBox="0 0 11 11" class="marker cross flowchart-v2" id="export-svg_flowchart-v2-crossStart"><path style="stroke-width: 2; stroke-dasharray: 1, 0;" class="arrowMarkerPath" d="M 1,1 l 9,9 M 10,1 l -9,9"/></marker></g><linearGradient y2="0%" x2="100%" y1="0%" x1="0%" gradientUnits="objectBoundingBox" id="export-svg-gradient"><stop stop-opacity="1" stop-color="#0042eb" offset="0%"/><stop stop-opacity="1" stop-color="#eb0042" offset="100%"/></linearGradient><g class="subgraphs"/><g class="nodes"><g transform="translate(323.4343719482422, 37.5)" data-look="classic" data-et="node" data-node="true" data-id="A" id="flowchart-A-2264" class="node default"><rect stroke="url(#gradient)" height="51" width="89.5625" y="-25.5" x="-44.78125" data-id="A" style="" class="basic label-container"/><g transform="translate(-14.78125, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="29.5625"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>User</p></span></div></foreignObject></g></g><g transform="translate(345.8249969482422, 197)" data-look="classic" data-et="node" data-node="true" data-id="B" id="flowchart-B-2265" class="node default"><rect stroke="url(#gradient)" height="51" width="172.8499984741211" y="-25.5" x="-86.42499923706055" data-id="B" style="" class="basic label-container"/><g transform="translate(-56.42499923706055, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="112.8499984741211"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Mobile Application</p></span></div></foreignObject></g></g><g transform="translate(150.9499969482422, 197)" data-look="classic" data-et="node" data-node="true" data-id="C" id="flowchart-C-2267" class="node default"><rect stroke="url(#gradient)" height="51" width="146.9000015258789" y="-25.5" x="-73.45000076293945" data-id="C" style="" class="basic label-container"/><g transform="translate(-43.45000076293945, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="86.9000015258789"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Web Interface</p></span></div></foreignObject></g></g><g transform="translate(319.22291310628253, 339)" data-look="classic" data-et="node" data-node="true" data-id="D" id="flowchart-D-2269" class="node default"><rect stroke="url(#gradient)" height="51" width="159.6125030517578" y="-25.5" x="-79.8062515258789" data-id="D" style="" class="basic label-container"/><g transform="translate(-49.806251525878906, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="99.61250305175781"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Backend Server</p></span></div></foreignObject></g></g><g transform="translate(176.5, 481)" data-look="classic" data-et="node" data-node="true" data-id="E" id="flowchart-E-2273" class="node default"><rect stroke="url(#gradient)" height="51" width="119.9375" y="-25.5" x="-59.96875" data-id="E" style="" class="basic label-container"/><g transform="translate(-29.96875, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="59.9375"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Database</p></span></div></foreignObject></g></g><g transform="translate(345.8249969482422, 481)" data-look="classic" data-et="node" data-node="true" data-id="F" id="flowchart-F-2275" class="node default"><rect stroke="url(#gradient)" height="51" width="148.7125015258789" y="-25.5" x="-74.35625076293945" data-id="F" style="" class="basic label-container"/><g transform="translate(-44.35625076293945, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="88.7125015258789"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Data Analytics</p></span></div></foreignObject></g></g><g transform="translate(320.39166259765625, 623)" data-look="classic" data-et="node" data-node="true" data-id="G" id="flowchart-G-2277" class="node default"><rect stroke="url(#gradient)" height="51" width="152.5999984741211" y="-25.5" x="-76.29999923706055" data-id="G" style="" class="basic label-container"/><g transform="translate(-46.29999923706055, -10.5)" style="" class="label"><rect/><foreignObject height="21" width="92.5999984741211"><div xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="nodeLabel"><p>Report Service</p></span></div></foreignObject></g></g></g><g class="edges edgePaths"><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MzQ1LjgyNDk5Njk0ODI0MjIsInkiOjYzfSx7IngiOjM0NS44MjQ5OTY5NDgyNDIyLCJ5IjoxNzEuNX1d" data-id="L_A_B_0" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_B_0" d="M345.8249969482422,63L345.8249969482422,117.25L345.8249969482422,167.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MzIzLjQzNDM3MTk0ODI0MjIsInkiOjYzfSx7IngiOjMyMy40MzQzNzE5NDgyNDIyLCJ5Ijo5OH0seyJ4IjoxNTAuOTQ5OTk2OTQ4MjQyMiwieSI6OTh9LHsieCI6MTUwLjk0OTk5Njk0ODI0MjIsInkiOjE3MS41fV0=" data-id="L_A_C_1" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_A_C_1" d="M323.4343719482422,63L323.4343719482422,90.92893218813452Q323.4343719482422,98 316.3633041363767,98L158.02106476010766,98Q150.9499969482422,98 150.9499969482422,105.07106781186548L150.9499969482422,134.75L150.9499969482422,167.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MzQ1LjgyNDk5Njk0ODI0MjIsInkiOjIyMi41fSx7IngiOjM0NS44MjQ5OTY5NDgyNDIyLCJ5IjozMTMuNX1d" data-id="L_B_D_2" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_B_D_2" d="M345.8249969482422,222.5L345.8249969482422,268L345.8249969482422,309.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MTUwLjk0OTk5Njk0ODI0MjIsInkiOjIyMi41fSx7IngiOjE1MC45NDk5OTY5NDgyNDIyLCJ5IjoyOTZ9LHsieCI6MjkyLjYyMDgyOTI2NDMyMjksInkiOjI5Nn0seyJ4IjoyOTIuNjIwODI5MjY0MzIyOSwieSI6MzEzLjV9XQ==" data-id="L_C_D_3" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_C_D_3" d="M150.9499969482422,222.5L150.9499969482422,288.9289321881345Q150.9499969482422,296 158.02106476010766,296L288.2458292643229,296Q292.6208292643229,296 292.6208292643229,300.375L292.6208292643229,304.75L292.6208292643229,309.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MjkyLjYyMDgyOTI2NDMyMjksInkiOjM2NC41fSx7IngiOjI5Mi42MjA4MjkyNjQzMjI5LCJ5IjozODJ9LHsieCI6MTc2LjUsInkiOjM4Mn0seyJ4IjoxNzYuNSwieSI6NDU1LjV9XQ==" data-id="L_D_E_4" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_D_E_4" d="M292.6208292643229,364.5L292.6208292643229,374.9289321881345Q292.6208292643229,382 285.5497614524574,382L183.57106781186548,382Q176.5,382 176.5,389.0710678118655L176.5,418.75L176.5,451.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MzQ1LjgyNDk5Njk0ODI0MjIsInkiOjM2NC41fSx7IngiOjM0NS44MjQ5OTY5NDgyNDIyLCJ5Ijo0NTUuNX1d" data-id="L_D_F_5" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_D_F_5" d="M345.8249969482422,364.5L345.8249969482422,410L345.8249969482422,451.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6MzQ1LjgyNDk5Njk0ODI0MjIsInkiOjUwNi41fSx7IngiOjM0NS44MjQ5OTY5NDgyNDIyLCJ5Ijo1OTcuNX1d" data-id="L_F_G_6" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_F_G_6" d="M345.8249969482422,506.5L345.8249969482422,552L345.8249969482422,593.5"/><path marker-end="url(#export-svg_flowchart-v2-pointEnd)" data-points="W3sieCI6Mjk0Ljk1ODMyODI0NzA3MDMsInkiOjU5Ny41fSx7IngiOjI5NC45NTgzMjgyNDcwNzAzLCJ5Ijo1ODB9LHsieCI6NTksInkiOjU4MH0seyJ4Ijo1OSwieSI6NTUyfSx7IngiOjU5LCJ5Ijo0ODF9LHsieCI6NTksInkiOjQxMH0seyJ4Ijo1OSwieSI6MjY4fSx7IngiOjU5LCJ5IjoxOTd9LHsieCI6NTksInkiOjEyNn0seyJ4Ijo1OSwieSI6ODAuNX0seyJ4IjozMDEuMDQzNzQ2OTQ4MjQyMiwieSI6ODAuNX0seyJ4IjozMDEuMDQzNzQ2OTQ4MjQyMiwieSI6NjN9XQ==" data-id="L_G_A_7" data-et="edge" data-edge="true" style="" class="edge-thickness-normal edge-pattern-solid edge-thickness-normal edge-pattern-solid flowchart-link" id="L_G_A_7" d="M294.9583282470703,597.5L294.9583282470703,587.0710678118655Q294.9583282470703,580 287.88726043520484,580L66.07106781186548,580Q59,580 59,572.9289321881345L59,552L59,481L59,410L59,268L59,197L59,126L59,87.57106781186548Q59,80.5 66.07106781186548,80.5L296.6687469482422,80.5Q301.0437469482422,80.5 301.0437469482422,76.125L301.0437469482422,71.75L301.0437469482422,67"/></g><g class="edgeLabels"><g transform="translate(345.3562469482422, 126)" class="edgeLabel"><g transform="translate(-49.03125, -10.5)" data-id="L_A_B_0" class="label"><foreignObject height="21" width="98.0625"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Request Report</p></span></div></foreignObject></g></g><g transform="translate(150.4812469482422, 126)" class="edgeLabel"><g transform="translate(-49.03125, -10.5)" data-id="L_A_C_1" class="label"><foreignObject height="21" width="98.0625"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Request Report</p></span></div></foreignObject></g></g><g transform="translate(345.6312484741211, 268)" class="edgeLabel"><g transform="translate(-49.806251525878906, -10.5)" data-id="L_B_D_2" class="label"><foreignObject height="21" width="99.61250305175781"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Submit Request</p></span></div></foreignObject></g></g><g transform="translate(150.7562484741211, 268)" class="edgeLabel"><g transform="translate(-49.806251525878906, -10.5)" data-id="L_C_D_3" class="label"><foreignObject height="21" width="99.61250305175781"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Submit Request</p></span></div></foreignObject></g></g><g transform="translate(176.29999923706055, 410)" class="edgeLabel"><g transform="translate(-42.79999923706055, -10.5)" data-id="L_D_E_4" class="label"><foreignObject height="21" width="85.5999984741211"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Retrieve Data</p></span></div></foreignObject></g></g><g transform="translate(345.46249771118164, 410)" class="edgeLabel"><g transform="translate(-41.63750076293945, -10.5)" data-id="L_D_F_5" class="label"><foreignObject height="21" width="83.2750015258789"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Analyze Data</p></span></div></foreignObject></g></g><g transform="translate(345.46874618530273, 552)" class="edgeLabel"><g transform="translate(-52.14374923706055, -10.5)" data-id="L_F_G_6" class="label"><foreignObject height="21" width="104.2874984741211"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Generate Report</p></span></div></foreignObject></g></g><g transform="translate(58.69375228881836, 339)" class="edgeLabel"><g transform="translate(-46.69375228881836, -10.5)" data-id="L_G_A_7" class="label"><foreignObject height="21" width="93.38750457763672"><div class="labelBkg" xmlns="http://www.w3.org/1999/xhtml" style="display: table-cell; white-space: normal; line-height: 1.5; max-width: 200px; text-align: center;"><span class="edgeLabel"><p>Provide Report</p></span></div></foreignObject></g></g></g></svg>

## 4. Verification

### 4.1 Verification Approaches and Methods

This section provides the verification approaches and methods planned to qualify the software. The verification process is designed to provide objective evidence that the software fulfills its specified requirements and characteristics. Verification activities will be conducted in parallel with the requirement items in Section 3 to ensure that each requirement is adequately tested and validated.

#### 4.1.1 Functional Requirements Verification

**4.1.1.1 User Management Verification**

- **Requirement ID**: VR-001
- **Description**: Verify that user account creation, workspace invitation and approval, and role-based access control are implemented correctly.
- **Approach**: Unit testing, integration testing, and user acceptance testing (UAT).
- **Methods**:
  - **Unit Testing**: Test individual components (e.g., sign-up form, invitation email) for correct functionality.
  - **Integration Testing**: Test the interaction between user management components and the backend server.
  - **UAT**: Conduct tests with real users to ensure the system meets their needs and expectations.

**4.1.1.2 Workspace Management Verification**

- **Requirement ID**: VR-002
- **Description**: Verify that workspace creation, department management, and user assignment to departments are implemented correctly.
- **Approach**: Unit testing, integration testing, and system testing.
- **Methods**:
  - **Unit Testing**: Test individual components (e.g., workspace creation form, department management interface) for correct functionality.
  - **Integration Testing**: Test the interaction between workspace management components and the backend server.
  - **System Testing**: Test the entire workspace management system to ensure all components work together as expected.

**4.1.1.3 Ventilator Management Verification**

- **Requirement ID**: VR-003
- **Description**: Verify that ventilator registration, monitoring, and configuration are implemented correctly.
- **Approach**: Unit testing, integration testing, and performance testing.
- **Methods**:
  - **Unit Testing**: Test individual components (e.g., ventilator registration form, monitoring dashboard) for correct functionality.
  - **Integration Testing**: Test the interaction between ventilator management components and the backend server.
  - **Performance Testing**: Test the system's ability to handle real-time data from multiple ventilators.

**4.1.1.4 Patient Management Verification**

- **Requirement ID**: VR-004
- **Description**: Verify that patient registration, monitoring, and treatment plan management are implemented correctly.
- **Approach**: Unit testing, integration testing, and system testing.
- **Methods**:
  - **Unit Testing**: Test individual components (e.g., patient registration form, monitoring dashboard) for correct functionality.
  - **Integration Testing**: Test the interaction between patient management components and the backend server.
  - **System Testing**: Test the entire patient management system to ensure all components work together as expected.

**4.1.1.5 Alerts and Notifications Verification**

- **Requirement ID**: VR-005
- **Description**: Verify that alert generation and notification delivery are implemented correctly.
- **Approach**: Unit testing, integration testing, and performance testing.
- **Methods**:
  - **Unit Testing**: Test individual components (e.g., alert generation logic, notification delivery) for correct functionality.
  - **Integration Testing**: Test the interaction between alert and notification components and the backend server.
  - **Performance Testing**: Test the system's ability to generate and deliver alerts in real-time.

**4.1.1.6 Data Analytics Verification**

- **Requirement ID**: VR-006
- **Description**: Verify that data collection, analysis, and reporting are implemented correctly.
- **Approach**: Unit testing, integration testing, and system testing.
- **Methods**:
  - **Unit Testing**: Test individual components (e.g., data collection module, analysis algorithms) for correct functionality.
  - **Integration Testing**: Test the interaction between data analytics components and the backend server.
  - **System Testing**: Test the entire data analytics system to ensure all components work together as expected.

#### 4.1.2 Quality of Service Verification

**4.1.2.1 Performance Verification**

- **Requirement ID**: VR-007
- **Description**: Verify that the system meets performance requirements, including response time, throughput, and real-time data processing.
- **Approach**: Performance testing, load testing, and stress testing.
- **Methods**:
  - **Performance Testing**: Test the system's response time and throughput under normal conditions.
  - **Load Testing**: Test the system's performance under increasing load to identify bottlenecks.
  - **Stress Testing**: Test the system's performance under extreme conditions to ensure it can handle peak loads.

**4.1.2.2 Security Verification**

- **Requirement ID**: VR-008
- **Description**: Verify that the system meets security requirements, including data encryption, user authentication, and role-based access control.
- **Approach**: Security testing, penetration testing, and code review.
- **Methods**:
  - **Security Testing**: Test the system's security features to ensure they meet specified requirements.
  - **Penetration Testing**: Conduct simulated attacks to identify vulnerabilities in the system.
  - **Code Review**: Review the codebase for security vulnerabilities and best practices.

**4.1.2.3 Reliability Verification**

- **Requirement ID**: VR-009
- **Description**: Verify that the system meets reliability requirements, including fault tolerance and error handling.
- **Approach**: Fault injection testing, reliability testing, and system testing.
- **Methods**:
  - **Fault Injection Testing**: Introduce faults into the system to test its fault tolerance and error handling capabilities.
  - **Reliability Testing**: Test the system's reliability over time to ensure it meets specified requirements.
  - **System Testing**: Test the entire system to ensure all components work together as expected.

**4.1.2.4 Availability Verification**

- **Requirement ID**: VR-010
- **Description**: Verify that the system meets availability requirements, including system uptime and disaster recovery.
- **Approach**: Availability testing, disaster recovery testing, and system testing.
- **Methods**:
  - **Availability Testing**: Test the system's uptime and availability to ensure it meets specified requirements.
  - **Disaster Recovery Testing**: Test the system's disaster recovery capabilities to ensure it can recover from catastrophic failures.
  - **System Testing**: Test the entire system to ensure all components work together as expected.

#### 4.1.3 Compliance Verification

**4.1.3.1 Report Format Verification**

- **Requirement ID**: VR-011
- **Description**: Verify that the system generates reports in the specified format compliant with healthcare regulations.
- **Approach**: Compliance testing and system testing.
- **Methods**:
  - **Compliance Testing**: Test the system's report generation capabilities to ensure they meet regulatory requirements.
  - **System Testing**: Test the entire system to ensure all components work together as expected.

**4.1.3.2 Data Naming Verification**

- **Requirement ID**: VR-012
- **Description**: Verify that the system adheres to standard data naming conventions.
- **Approach**: Code review and system testing.
- **Methods**:
  - **Code Review**: Review the codebase for adherence to standard data naming conventions.
  - **System Testing**: Test the entire system to ensure all components work together as expected.

**4.1.3.3 Accounting Procedures Verification**

- **Requirement ID**: VR-013
- **Description**: Verify that the system maintains an audit trail for all financial transactions.
- **Approach**: Compliance testing and system testing.
- **Methods**:
  - **Compliance Testing**: Test the system's audit trail capabilities to ensure they meet regulatory requirements.
  - **System Testing**: Test the entire system to ensure all components work together as expected.

**4.1.3.4 Audit Tracing Verification**

- **Requirement ID**: VR-014
- **Description**: Verify that the system maintains an audit trail for all changes to critical data fields and user activities.
- **Approach**: Compliance testing and system testing.
- **Methods**:
  - **Compliance Testing**: Test the system's audit trail capabilities to ensure they meet regulatory requirements.
  - **System Testing**: Test the entire system to ensure all components work together as expected.

## 5. Appendixes

The following documents will be created before the implementation phase based on the above requirements.

#### 1. Analysis Models

- **Description**: Detailed analysis models for every functionality, such as use case diagrams, sequence diagrams, and data flow diagrams, that provide a visual representation of the system's functionality and interactions.
- **Rationale**: Analysis models help stakeholders understand the system's architecture and behavior, making it easier to identify and address potential issues.

#### 2. User Stories

- **Description**: User stories that describe the system's functionality from the perspective of different user classes.
- **Rationale**: User stories help stakeholders understand the system's value and how it meets the needs of its users, facilitating better communication and collaboration.

#### 3. Test Cases

- **Description**: A set of test cases that outline the steps, inputs, and expected results for verifying the system's functionality.
- **Rationale**: Test cases provide a structured approach to testing the system, ensuring that all requirements are adequately verified and validated.

#### 4. Risk Analysis

- **Description**: A risk analysis that identifies potential risks, their impact, and mitigation strategies.
- **Rationale**: A risk analysis helps stakeholders understand the potential risks associated with the project and develop strategies to mitigate them, ensuring a smoother development and deployment process.

</div>
