using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.USEconomicIndicators
{
    /// <summary>
    /// Query options for the US Economic Indicators API
    /// </summary>
    public class USEconomicIndicatorsQueryOptions
    {
        /// <summary>
        /// One indicator or a comma-separated list; leave it out for all eleven. One of: retailsales, housingstarts, buildingpermits, housingcompletions, newhomesales, newhomesupply, constructionspending, durablegoods, corecapitalgoods, businessinventories, inventorysalesratio
        /// </summary>
        [JsonProperty("indicator")]
        public string Indicator { get; set; }

        /// <summary>
        /// Include the last 24 months for each indicator
        /// </summary>
        [JsonProperty("history")]
        public bool? History { get; set; }
    }
}
