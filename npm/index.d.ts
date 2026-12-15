declare module '@apiverve/economicindicators' {
  export interface economicindicatorsOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface economicindicatorsResponse {
    status: string;
    error: string | null;
    data: USEconomicIndicatorsData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface USEconomicIndicatorsData {
      count:      number | null;
      indicators: Indicator[];
      updatedAt:  Date | null;
  }
  
  interface Indicator {
      id:                  null | string;
      name:                null | string;
      unit:                null | string;
      period:              null | string;
      value:               number | null;
      previousValue:       number | null;
      change:              number | null;
      changePercent:       number | null;
      yearAgoValue:        number | null;
      yearOverYearPercent: number | null;
      history:             History[];
  }
  
  interface History {
      period: null | string;
      value:  number | null;
  }

  export default class economicindicatorsWrapper {
    constructor(options: economicindicatorsOptions);

    execute(callback: (error: any, data: economicindicatorsResponse | null) => void): Promise<economicindicatorsResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: economicindicatorsResponse | null) => void): Promise<economicindicatorsResponse>;
    execute(query?: Record<string, any>): Promise<economicindicatorsResponse>;
  }
}
