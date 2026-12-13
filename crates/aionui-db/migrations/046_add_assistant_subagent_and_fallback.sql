-- Migration 046: Add subagent_callable and fallback agent/model columns to assistant_definitions
ALTER TABLE assistant_definitions ADD COLUMN subagent_callable INTEGER NOT NULL DEFAULT 0;
ALTER TABLE assistant_definitions ADD COLUMN fallback_agent_id TEXT;
ALTER TABLE assistant_definitions ADD COLUMN fallback_model_value TEXT;
