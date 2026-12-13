-- Add DeepSeek Harness (`dsh --profile acp`) as a builtin ACP agent.
--
-- Probe evidence (dsh 0.2.2-rc.5):
--   `dsh --profile acp` serves Agent Client Protocol v1 over stdio:
--   initialize -> protocolVersion 1, agentInfo {name:"deepseek-harness-acp", version:"0.0.1"},
--   agentCapabilities {mcpCapabilities:{http:true}, promptCapabilities:{image:false,audio:false,embeddedContext:false},
--                      sessionCapabilities:{close:{},list:{},resume:{}}}
--   session/new -> returns `model` and `reasoning_effort` configOptions.
--
-- `dsh --version` prints `0.2.2-rc.5` and exits 0, so the default PATH probe applies.
-- Reuse the embedded DeepSeek logo at `/api/assets/logos/ai-major/deepseek.svg`.
INSERT INTO agent_metadata
    (id, agent_id, icon, name, backend, agent_type, agent_source, agent_source_info,
     enabled, command, args, env, native_skills_dirs, behavior_policy, yolo_id,
     agent_capabilities, sort_order, created_at, updated_at)
VALUES
    ('d5e8a4f2', 'd5e8a4f2', '/api/assets/logos/ai-major/deepseek.svg', 'DeepSeek Harness',
     'deepseek-harness', 'acp', 'builtin', '{"binary_name":"dsh"}',
     1, 'dsh', '["--profile","acp"]', '[]',
     NULL,
     '{"supports_side_question":false}',
     NULL,
     '{"mcp_capabilities":{"http":true},"prompt_capabilities":{"image":false,"audio":false,"embedded_context":false},"session_capabilities":{"close":{},"list":{},"resume":{}}}',
     3350,
     unixepoch('now','subsec')*1000, unixepoch('now','subsec')*1000)
ON CONFLICT(id) DO UPDATE SET
    agent_id = excluded.agent_id,
    icon = excluded.icon,
    name = excluded.name,
    description = NULL,
    backend = excluded.backend,
    agent_type = excluded.agent_type,
    agent_source = excluded.agent_source,
    agent_source_info = excluded.agent_source_info,
    enabled = excluded.enabled,
    command = excluded.command,
    args = excluded.args,
    env = excluded.env,
    native_skills_dirs = excluded.native_skills_dirs,
    behavior_policy = excluded.behavior_policy,
    yolo_id = excluded.yolo_id,
    sort_order = excluded.sort_order,
    updated_at = unixepoch('now','subsec')*1000;
