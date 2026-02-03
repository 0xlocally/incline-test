export type LeadStatus = 'new' | 'contacted' | 'qualified' | 'converted' | 'rejected';

export interface Lead {
  id: string;
  business_name: string;
  filing_type: string;
  filing_date: string;
  entity_type: string | null;
  address: string | null;
  city: string | null;
  state: string;
  zip_code: string | null;
  registered_agent: string | null;
  contact_name: string | null;
  contact_email: string | null;
  contact_phone: string | null;
  sos_file_number: string | null;
  source_url: string | null;
  raw_data: Record<string, unknown> | null;
  status: LeadStatus;
  created_at: string;
  updated_at: string;
}

export interface Score {
  id: string;
  lead_id: string;
  overall_score: number;
  revenue_potential: number;
  risk_complexity: number;
  accessibility: number;
  reasoning: string | null;
  model_version: string;
  scored_at: string;
  created_at: string;
}

export interface Database {
  public: {
    Tables: {
      leads: {
        Row: Lead;
        Insert: Omit<Lead, 'id' | 'created_at' | 'updated_at'> & {
          id?: string;
          created_at?: string;
          updated_at?: string;
        };
        Update: Partial<Omit<Lead, 'id' | 'created_at'>>;
      };
      scores: {
        Row: Score;
        Insert: Omit<Score, 'id' | 'created_at'> & {
          id?: string;
          created_at?: string;
        };
        Update: Partial<Omit<Score, 'id' | 'created_at'>>;
      };
    };
  };
}
