# ABAP CDS & Fiori Learning Project

## Overview
This repository documents my personal learning journey in SAP ABAP, focusing on Core Data Services (CDS), RAP concepts, and Fiori Elements.  
The goal of this project is not to build a production-ready system, but to understand how enterprise-grade SAP applications are designed, modeled, and exposed to UI.

## Learning Objectives
- Understand CDS layering (Interface View / Consumption View)
- Learn RAP fundamentals and service exposure
- Implement Value Help using Domain-based and CDS-based approaches
- Apply Fiori Elements annotations for UI behavior
- Understand enterprise data modeling using SAP Dictionary

## Tech Stack
- SAP BTP ABAP Environment (Trial)
- ABAP Development Tools (ADT) in Eclipse
- ABAP CDS
- RAP (RESTful ABAP Programming Model)
- Fiori Elements

## Architecture & Concepts
This project follows SAP-recommended layering and design principles:
- **Database Tables** for persistent data modeling
- **CDS Interface Views (ZI_*)** for data access and associations
- **CDS Consumption Views (ZC_*)** for semantic and UI exposure
- **Metadata Extensions** for UI layout definitions
- **Service Definitions & Bindings** to expose data as OData services

## Key Implementations
- Employee master data with related Contact and Address information
- Domain-based Value Help (e.g., Gender) using DD07T / DDCDS views
- Custom CDS-based Value Help (e.g., Country)
- Text associations and semantic annotations
- Fiori Elements Object Page and List Report behavior

## Notes & Learnings
- SAP systems are transport-based; GitHub is used here for documentation and knowledge sharing rather than as a source-of-truth repository
- CDS annotations can be split between Consumption Views and Metadata Extensions depending on their purpose
- Value Help behavior in Fiori Elements depends on key/text modeling rather than annotations alone

## Disclaimer
This project is for learning purposes only.  
Some SAP Dictionary objects (Domains, Data Elements) are described conceptually and are not fully represented as source code due to SAP system constraints.
