
import streamlit as st
import oracledb
import pandas as pd
import plotly.express as px

# -----------------------------------------
# RWANDA FISH PRODUCTION DASHBOARD
# Student: Malise Uwase Sangwa
# Student ID: 29195
# Group: B
# -----------------------------------------

st.set_page_config(
    page_title="Rwanda Fish Production Dashboard",
    page_icon="🐟",
    layout="wide"
)

# Dashboard styling
st.markdown("""
<style>
    .stApp {
        background-color: #f5f8fc;
    }
    h1, h2, h3 {
        color: #123456;
    }
    div[data-testid="stMetric"] {
        background-color: white;
        padding: 18px;
        border-radius: 10px;
        border: 1px solid #e1e8f0;
    }
</style>
""", unsafe_allow_html=True)

st.title("🐟 Rwanda Fish Production & Sustainability")
st.caption("Rwanda aquaculture production | FAO dataset | 1978–2024")

# -----------------------------------------
# ORACLE DATABASE CONNECTION
# -----------------------------------------

@st.cache_data(ttl=60)
def load_data():
    config = st.secrets["oracle"]

    connection = oracledb.connect(
        user=config["user"],
        password=config["password"],
        host=config["host"],
        port=int(config["port"]),
        service_name=config["service_name"]
    )

    query = """
        SELECT
            PRODUCTION_YEAR,
            SPECIES_CODE,
            PRODUCTION_VALUE,
            STATUS_CODE
        FROM SANGWA_ADMIN.AQUACULTURE_PRODUCTION
    """

    data = pd.read_sql(query, connection)
    connection.close()

    data["PRODUCTION_YEAR"] = pd.to_numeric(
        data["PRODUCTION_YEAR"], errors="coerce"
    )
    data["PRODUCTION_VALUE"] = pd.to_numeric(
        data["PRODUCTION_VALUE"], errors="coerce"
    )

    data["SPECIES_CODE"] = (
        data["SPECIES_CODE"].astype("string").str.strip()
    )

    data = data.dropna(
        subset=["PRODUCTION_YEAR", "PRODUCTION_VALUE", "SPECIES_CODE"]
    )

    data = data[
        ~data["SPECIES_CODE"].str.upper().isin(["NULL", "NONE", ""])
    ]

    return data


try:
    df = load_data()
    st.success("Connected to Oracle database successfully!")

except Exception as error:
    st.error("Could not connect to the Oracle database.")
    st.code(str(error))
    st.stop()

# -----------------------------------------
# SIDEBAR FILTERS
# -----------------------------------------

st.sidebar.header("Dashboard Filters")

minimum_year = int(df["PRODUCTION_YEAR"].min())
maximum_year = int(df["PRODUCTION_YEAR"].max())

selected_years = st.sidebar.slider(
    "Select production years",
    min_value=minimum_year,
    max_value=maximum_year,
    value=(minimum_year, maximum_year)
)

species_options = sorted(df["SPECIES_CODE"].unique().tolist())

selected_species = st.sidebar.multiselect(
    "Select fish species",
    options=species_options,
    default=species_options
)

filtered_df = df[
    (df["PRODUCTION_YEAR"] >= selected_years[0]) &
    (df["PRODUCTION_YEAR"] <= selected_years[1]) &
    (df["SPECIES_CODE"].isin(selected_species))
]

# -----------------------------------------
# PRODUCTION OVERVIEW
# -----------------------------------------

st.header("Production Overview")

total_production = filtered_df["PRODUCTION_VALUE"].sum()
record_count = len(filtered_df)
species_count = filtered_df["SPECIES_CODE"].nunique()

if not filtered_df.empty:
    years_covered = (
        int(filtered_df["PRODUCTION_YEAR"].min()),
        int(filtered_df["PRODUCTION_YEAR"].max())
    )
else:
    years_covered = ("-", "-")

col1, col2, col3, col4 = st.columns(4)

col1.metric("Total Production", f"{total_production:,.2f}")
col2.metric("Production Records", f"{record_count:,}")
col3.metric("Fish Species", species_count)
col4.metric(
    "Years Covered",
    f"{years_covered[0]}–{years_covered[1]}"
)

# -----------------------------------------
# PRODUCTION ANALYSIS
# -----------------------------------------

st.header("Production Analysis")

if filtered_df.empty:
    st.warning("No records match the selected filters.")

else:
    annual_production = (
        filtered_df.groupby("PRODUCTION_YEAR", as_index=False)
        ["PRODUCTION_VALUE"].sum()
        .sort_values("PRODUCTION_YEAR")
    )

    species_production = (
        filtered_df.groupby("SPECIES_CODE", as_index=False)
        ["PRODUCTION_VALUE"].sum()
        .sort_values("PRODUCTION_VALUE", ascending=False)
    )

    chart1, chart2 = st.columns(2)

    with chart1:
        st.subheader("Annual Fish Production")

        line_chart = px.line(
            annual_production,
            x="PRODUCTION_YEAR",
            y="PRODUCTION_VALUE",
            markers=True,
            title="Rwanda Production by Year"
        )

        line_chart.update_layout(
            template="plotly_white",
            paper_bgcolor="white",
            plot_bgcolor="white",
            font_color="#263238",
            xaxis_title="Production Year",
            yaxis_title="Production Value (Q_tlw)"
        )

        st.plotly_chart(line_chart, use_container_width=True)

    with chart2:
        st.subheader("Production by Fish Species")

        bar_chart = px.bar(
            species_production,
            x="SPECIES_CODE",
            y="PRODUCTION_VALUE",
            title="Total Production by Species"
        )

        bar_chart.update_layout(
            template="plotly_white",
            paper_bgcolor="white",
            plot_bgcolor="white",
            font_color="#263238",
            xaxis_title="Fish Species",
            yaxis_title="Production Value (Q_tlw)"
        )

        st.plotly_chart(bar_chart, use_container_width=True)

    # -----------------------------------------
    # PRODUCTION INSIGHTS
    # -----------------------------------------

    st.header("Key Production Insights")

    top_species = species_production.iloc[0]

    highest_year = annual_production.loc[
        annual_production["PRODUCTION_VALUE"].idxmax()
    ]

    lowest_year = annual_production.loc[
        annual_production["PRODUCTION_VALUE"].idxmin()
    ]

    first_year_value = annual_production.iloc[0]["PRODUCTION_VALUE"]
    last_year_value = annual_production.iloc[-1]["PRODUCTION_VALUE"]

    if last_year_value > first_year_value:
        trend = "Increasing"
    elif last_year_value < first_year_value:
        trend = "Decreasing"
    else:
        trend = "Unchanged"

    if first_year_value != 0:
        percentage_change = (
            (last_year_value - first_year_value)
            / first_year_value
        ) * 100
        trend_delta = f"{percentage_change:+.2f}%"
    else:
        trend_delta = "Starting value is zero"

    st.caption(
        "These insights are calculated from the years and fish species "
        "currently selected in the dashboard."
    )

    insight1, insight2 = st.columns(2)

    with insight1:
        st.metric(
            "Top-Producing Fish Species",
            str(top_species["SPECIES_CODE"]),
            f"{top_species['PRODUCTION_VALUE']:,.2f} production value"
        )

        st.metric(
            "Highest Production Year",
            f"{int(highest_year['PRODUCTION_YEAR'])}",
            f"{highest_year['PRODUCTION_VALUE']:,.2f} production value"
        )

    with insight2:
        st.metric(
            "Lowest Production Year",
            f"{int(lowest_year['PRODUCTION_YEAR'])}",
            f"{lowest_year['PRODUCTION_VALUE']:,.2f} production value"
        )

        st.metric(
            "Production Trend",
            trend,
            trend_delta
        )

# -----------------------------------------
# PRODUCTION RECORDS
# -----------------------------------------

st.header("Production Records")

st.dataframe(
    filtered_df.sort_values(
        "PRODUCTION_YEAR", ascending=False
    ),
    use_container_width=True,
    hide_index=True
)

# -----------------------------------------
# DOWNLOAD DATA
# -----------------------------------------

st.subheader("Export Data")

csv_data = filtered_df.to_csv(index=False).encode("utf-8")

st.download_button(
    label="Download Rwanda Production Data (CSV)",
    data=csv_data,
    file_name="rwanda_fish_production.csv",
    mime="text/csv"
)

st.caption(
    "Data source: FAO aquaculture production dataset. "
    "Dashboard reads data from the Rwanda Oracle database."
)
