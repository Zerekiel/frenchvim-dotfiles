return {
	{
		"FabijanZulj/blame.nvim",
		cmd = { "BlameToggle" },
		config = function()
			require("blame").setup()
			local utils = require("blame.utils")
			require("blame").setup({
				max_summary_width = 40,
				format_fn = function(line_porcelain, config, idx)
					local hash = string.sub(line_porcelain.hash, 0, 7)
					local is_committed = hash ~= "0000000"

					if not is_committed then
						return {
							idx = idx,
							values = {
								{ textValue = "Not committed", hl = "Comment" },
							},
							format = "%s",
						}
					end

					local date_text
					if config.relative_date_if_recent then
						date_text = utils.format_recent_date(config.date_format, line_porcelain.committer_time)
					else
						date_text = utils.format_time(config.date_format, line_porcelain.committer_time)
					end

					local summary = line_porcelain.summary
					if #summary > config.max_summary_width then
						summary = string.sub(summary, 0, config.max_summary_width - 3) .. "..."
					end

					return {
						idx = idx,
						values = {
							{ textValue = hash, hl = "Comment" },
							{ textValue = date_text, hl = hash },
							{ textValue = line_porcelain.author, hl = hash },
							{ textValue = summary, hl = hash },
						},
						format = "%s %s %s %s",
					}
				end,
			})
		end,
	},
}
