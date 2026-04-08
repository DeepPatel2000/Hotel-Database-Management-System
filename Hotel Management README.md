# Hotel Database Management System

A portfolio-ready business analysis and data analytics project that models core hotel operations across a multi-property hotel chain. This project was originally developed in a university setting and has been reframed to showcase practical skills relevant to Business Analyst, Junior Business Analyst, and Junior Data Analyst roles.

## Project Summary
Hotels generate data across bookings, rooms, payments, departments, employees, suppliers, facilities, and services. In many organizations, this information is fragmented across teams and systems, making it difficult to answer operational questions quickly.

This project designs a relational database solution to centralize hotel operations data and support reporting, analysis, and decision-making. The system enables stakeholders to analyze bookings, monitor service availability, review revenue trends, and understand how departments, employees, suppliers, and facilities connect across hotel locations.

## Business Problem
Hotel managers need visibility into:
- which hotels offer specific services and facilities
- which employees and departments support bookings and operations
- which customers generate higher revenue
- how payments and bookings trend over time
- how suppliers support hotel operations across locations

Without a structured data model, answering these questions is slow, manual, and inconsistent.

## Objective
Build a database-driven prototype that:
- models hotel business entities and their relationships
- supports operational and management reporting
- enables SQL-based analysis of bookings, services, payments, and staffing
- demonstrates business analysis, data modeling, and analytical querying skills

## Scope
The solution includes the following business domains:
- Hotel chain and hotel locations
- Rooms, room types, and room pricing
- Customers and bookings
- Payments, invoices, and bills
- Employees and departments
- Facilities and hotel services
- Suppliers supporting hotel operations

## Business Analyst Contribution
In this project, I:
- translated a business scenario into a structured database solution
- identified key entities, relationships, business rules, assumptions, and limitations
- created an entity relationship model for the system
- mapped operational requirements into tables, keys, and reporting outputs
- designed analytical queries to answer business questions tied to hotel performance and service delivery

## Data Analyst Contribution
From a data perspective, I:
- structured relational data for analysis and reporting
- wrote SQL queries using joins, filtering, aggregation, ordering, subqueries, `GROUP BY`, and `HAVING`
- analyzed booking activity, customer payment behavior, hotel services, and revenue patterns
- built reports that transform transactional data into business insights

## Tools Used
- SQL
- Microsoft Access
- Relational Database Design
- ER Modeling
- Data Analysis
- Reporting and Query Design

## Data Model
The database includes tables such as:
- `Hotel_Chain`
- `Hotel`
- `Department`
- `Employee`
- `Facilities`
- `Hotel_Service`
- `Suppliers`
- `Customer`
- `Booking`
- `Room`
- `Room_Type`
- `Room_Price`
- `Payment`
- `Invoice`
- `Bill`

## Key Business Rules
- Two different customers cannot book the same room at the same time.
- Customers can book one or multiple rooms.
- Booking cancellations should reflect hotel cancellation policy.
- Rebooking depends on room or equivalent room availability.

## Sample Business Questions Answered
This project includes queries that answer questions such as:
1. How many departments exist across hotel operations?
2. What services are offered at each hotel?
3. Which hotels offer shopping-related services?
4. Which hotels offer bundled services such as breakfast, restaurant, and drinks?
5. Which employee accepted a given booking?
6. Which customers paid more than the average payment amount?
7. Which employees work in the service department?
8. How many customers booked a specific hotel?
9. What was the total payment revenue in 2022?

## Example Insights
- Identified hotels offering specific service combinations such as shopping and dining.
- Linked booking records to employees for stronger accountability and traceability.
- Flagged customers with above-average payment totals for revenue analysis.
- Summarized annual revenue using payment data.
- Counted bookings by hotel to compare demand across locations.

