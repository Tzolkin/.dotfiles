/**
 * Turn Time Extension
 *
 * Shows the response time of each turn in the footer status bar:
 *   ⏳ 1.2s   (while streaming)
 *   ✓ 4.3s   (when the turn completes)
 */
import type { ExtensionAPI } from "@earendil-works/pi-coding-agent";

function fmt(ms: number): string {
	if (ms < 1000) return `${Math.round(ms)}ms`;
	return `${(ms / 1000).toFixed(1)}s`;
}

export default function (pi: ExtensionAPI) {
	let turnStart: number | null = null;

	pi.on("turn_start", async (_event, ctx) => {
		turnStart = Date.now();
		const theme = ctx.ui.theme;
		ctx.ui.setStatus("turn-time", theme.fg("dim", "⏳ …"));
	});

	pi.on("message_update", async (event, ctx) => {
		// Live elapsed time while the assistant is streaming.
		if (turnStart === null) return;
		if ((event.message as { role?: string } | undefined)?.role !== "assistant") return;
		const theme = ctx.ui.theme;
		ctx.ui.setStatus("turn-time", theme.fg("dim", `⏳ ${fmt(Date.now() - turnStart)}`));
	});

	pi.on("turn_end", async (_event, ctx) => {
		if (turnStart === null) return;
		const elapsed = Date.now() - turnStart;
		turnStart = null;
		const theme = ctx.ui.theme;
		const check = theme.fg("success", "✓");
		const text = theme.fg("dim", ` ${fmt(elapsed)}`);
		ctx.ui.setStatus("turn-time", check + text);
	});
}
