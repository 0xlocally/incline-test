-- Lead Generation Tool for Commercial Insurance Brokers
-- Initial Database Schema

-- Create enum for lead status
CREATE TYPE lead_status AS ENUM ('new', 'contacted', 'qualified', 'converted', 'rejected');

-- Leads table: stores business filings collected from Texas SOS and other sources
CREATE TABLE leads (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

  -- Business information
  business_name TEXT NOT NULL,
  filing_type TEXT NOT NULL,
  filing_date DATE NOT NULL,
  entity_type TEXT,

  -- Address information
  address TEXT,
  city TEXT,
  state TEXT NOT NULL DEFAULT 'TX',
  zip_code TEXT,

  -- Contact information
  registered_agent TEXT,
  contact_name TEXT,
  contact_email TEXT,
  contact_phone TEXT,

  -- Source tracking
  sos_file_number TEXT,
  source_url TEXT,
  raw_data JSONB,

  -- Lead management
  status lead_status NOT NULL DEFAULT 'new',

  -- Timestamps
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Scores table: stores AI-generated scores for each lead
CREATE TABLE scores (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  lead_id UUID NOT NULL REFERENCES leads(id) ON DELETE CASCADE,

  -- Scoring metrics (0-100 scale)
  overall_score INTEGER NOT NULL CHECK (overall_score >= 0 AND overall_score <= 100),
  revenue_potential INTEGER NOT NULL CHECK (revenue_potential >= 0 AND revenue_potential <= 100),
  risk_complexity INTEGER NOT NULL CHECK (risk_complexity >= 0 AND risk_complexity <= 100),
  accessibility INTEGER NOT NULL CHECK (accessibility >= 0 AND accessibility <= 100),

  -- AI reasoning
  reasoning TEXT,
  model_version TEXT NOT NULL,
  scored_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

  -- Timestamps
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Indexes for common queries
CREATE INDEX idx_leads_status ON leads(status);
CREATE INDEX idx_leads_filing_date ON leads(filing_date DESC);
CREATE INDEX idx_leads_city ON leads(city);
CREATE INDEX idx_leads_created_at ON leads(created_at DESC);
CREATE INDEX idx_scores_lead_id ON scores(lead_id);
CREATE INDEX idx_scores_overall_score ON scores(overall_score DESC);

-- Updated_at trigger function
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Apply trigger to leads table
CREATE TRIGGER update_leads_updated_at
  BEFORE UPDATE ON leads
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();

-- Row Level Security (RLS) policies
ALTER TABLE leads ENABLE ROW LEVEL SECURITY;
ALTER TABLE scores ENABLE ROW LEVEL SECURITY;

-- For now, allow all operations (you can restrict this based on auth later)
CREATE POLICY "Allow all operations on leads" ON leads FOR ALL USING (true);
CREATE POLICY "Allow all operations on scores" ON scores FOR ALL USING (true);
