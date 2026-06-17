# Dashboard Data Model

The Power BI dashboard was designed using a star-schema analytical model.

Separate fact and dimension tables were used instead of a denormalized master table to improve:
- KPI accuracy
- Query performance
- Memory efficiency
- Scalability
- Relationship management

The model includes:
- Orders fact table
- Payments fact table
- Order Items fact table
- Customer dimension
- Product dimension
- Seller dimension
- Date dimension