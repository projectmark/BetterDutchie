import { readFileSync } from 'node:fs';

process.stdin.on('error', () => {});

try {
  const rulesUrl = new URL('../rules/AGENTS.md', import.meta.url);
  const raw = readFileSync(rulesUrl, 'utf8');
  const content = raw.replace(/^---\r?\n[\s\S]*?\r?\n---\r?\n*/, '').trim();

  if (content.length > 0) {
    process.stdout.write(
      JSON.stringify({
        hookSpecificOutput: {
          hookEventName: 'SessionStart',
          additionalContext: content,
        },
      })
    );
  }
} catch {
  // Fail gracefully so the hook never blocks a Claude Code session.
} finally {
  process.stdin.destroy();
}
