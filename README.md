# Global COVID-19 Analysis: A Data Engineering Project

📖 **Overview**  

This repository contains the code and documentation for a data engineering project that transforms raw COVID-19 data into an interactive **Power BI dashboard**. The full data pipeline—from cleaning and transformation in **Azure Synapse Analytics** to the creation of analytical views—is documented here, showcasing a practical end-to-end workflow.

**Project by:** Malek Anas | [LinkedIn Profile](https://www.linkedin.com/in/malek-anas)  

---

🚀 **The Challenge**  

The goal was to take a large, raw dataset of global COVID-19 cases and build a reliable, high-performance dashboard. This required not just cleaning the data, but also structuring it to make **Power BI queries fast and efficient**.

---

🛠️ **Tech Stack**  

- **Azure Synapse Analytics:** Core data warehousing and processing engine for large-scale data.  
- **SQL:** Primary language for data cleaning, transformation, and creating analytical views.  
- **Power BI:** Visualization tool to connect to Synapse views and build the interactive dashboard.  

---

⚙️ **Project Workflow**  

The project followed a clear, three-step data engineering process:

1. **Schema & Data Ingestion**  
   A new, clean table (`COVID_INFO`) was created in Synapse with an optimized structure, including a **CLUSTERED COLUMNSTORE INDEX** for analytical performance.  

2. **Transformation & Cleaning**  
   Raw data was loaded into `COVID_INFO`. Data types were corrected (e.g., casting `updated` to `DATE`) to ensure quality and consistency.  

3. **Creating Analytical Views**  
   Several SQL views were created to optimize dashboard performance and simplify Power BI logic:  
   - `vu_top_countries`: Top 10 countries by total confirmed cases.  
   - `vu_covid_summary`: Global summary of confirmed, recovered, and active cases.  
   - `vu_covid_trend`: Data grouped by date to visualize trends over time.  
   - `vu_location`: Location-based summary for top countries.  

---

📊 **Dashboard Preview**  

The final Power BI dashboard provides insights into global COVID-19 trends, including:  

- Top countries by confirmed cases  
- Overall summary of confirmed, deaths, recovered, and active cases  
- Trend analysis over time

![Dashboard Preview](powerbi/covid-dashboard.png)