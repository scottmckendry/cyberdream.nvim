local colors = require("cyberdream.colors")
local util = require("cyberdream.util")

local M = {}

local hue_steps = { "100", "200", "300", "400", "500", "600", "700", "800", "900" }

--- Build a 9-step hue scale anchored at the provided color.
--- @param color string
--- @param bg string
--- @param fg string
--- @return table
local function hue_scale(color, bg, fg)
    return {
        ["100"] = util.blend(color, fg, 0.4),
        ["200"] = util.blend(color, fg, 0.6),
        ["300"] = util.blend(color, fg, 0.8),
        ["400"] = color,
        ["500"] = util.blend(color, bg, 0.8),
        ["600"] = util.blend(color, bg, 0.6),
        ["700"] = util.blend(color, bg, 0.45),
        ["800"] = util.blend(color, bg, 0.3),
        ["900"] = util.blend(color, bg, 0.18),
    }
end

--- Build the neutral 9-step hue scale.
--- @param c table
--- @return table
local function neutral_scale(c)
    return {
        ["100"] = c.fg,
        ["200"] = util.blend(c.fg, c.grey, 0.6),
        ["300"] = c.grey,
        ["400"] = c.bg_highlight,
        ["500"] = util.blend(c.bg_highlight, c.bg_alt, 0.5),
        ["600"] = c.bg_alt,
        ["700"] = util.blend(c.bg_alt, c.bg, 0.7),
        ["800"] = util.blend(c.bg_alt, c.bg, 0.4),
        ["900"] = c.bg,
    }
end

--- Render a hue scale as JSON.
--- @param name string
--- @param scale table
--- @return string
local function render_hue(name, scale)
    local lines = {}
    for _, step in ipairs(hue_steps) do
        table.insert(lines, string.format('        "%s": "%s"', step, scale[step]))
    end
    return string.format('      "%s": {\n%s\n      }', name, table.concat(lines, ",\n"))
end

--- Generate cyberdream theme for opencode (v2 theme format).
--- @param variant string: variant name, e.g. "default", "light", "muted"
function M.generate(variant)
    local c = vim.tbl_extend("force", {}, colors[variant])

    c.mode = variant == "light" and "light" or "dark"
    c.diffAddedBg = util.blend(c.bg, c.green, 0.8)
    c.diffRemovedBg = util.blend(c.bg, c.red, 0.8)
    c.text_faint = util.blend(c.bg, c.grey, 0.7)
    c.raised_high = util.blend(c.bg_alt, c.bg_highlight, 0.5)
    c.red_muted = util.blend(c.bg, c.red, 0.8)
    c.orange_muted = util.blend(c.bg, c.orange, 0.8)
    c.green_muted = util.blend(c.bg, c.green, 0.8)
    c.cyan_muted = util.blend(c.bg, c.cyan, 0.8)

    local hues = {
        { "gray", neutral_scale(c) },
        { "red", hue_scale(c.red, c.bg, c.fg) },
        { "orange", hue_scale(c.orange, c.bg, c.fg) },
        { "yellow", hue_scale(c.yellow, c.bg, c.fg) },
        { "green", hue_scale(c.green, c.bg, c.fg) },
        { "cyan", hue_scale(c.cyan, c.bg, c.fg) },
        { "blue", hue_scale(c.blue, c.bg, c.fg) },
        { "purple", hue_scale(c.purple, c.bg, c.fg) },
    }
    local rendered_hues = {}
    for _, hue in ipairs(hues) do
        table.insert(rendered_hues, render_hue(hue[1], hue[2]))
    end
    table.insert(rendered_hues, '      "accent": "$hue.cyan"')
    table.insert(rendered_hues, '      "interactive": "$hue.cyan"')
    table.insert(rendered_hues, '      "neutral": "$hue.gray"')
    c.hue_scales = table.concat(rendered_hues, ",\n")

    local template = [==[
{
  "$schema": "https://opencode.ai/theme.json",
  "base": {
    "categorical": ["cyan", "purple", "green", "orange", "red"],
    "text": {
      "base": "${fg}",
      "muted": "${grey}",
      "faint": "${text_faint}",
      "selection": "${fg}",
      "action": {
        "primary": {
          "base": "${fg}",
          "$hovered": "${fg}",
          "$focused": "${fg}",
          "$pressed": "${cyan}",
          "$selected": "${cyan}",
          "$disabled": "${grey}"
        },
        "secondary": {
          "base": "${grey}",
          "$hovered": "${fg}",
          "$focused": "${cyan}",
          "$pressed": "${grey}",
          "$selected": "${cyan}",
          "$disabled": "${text_faint}"
        },
        "destructive": {
          "base": "${bg}",
          "$hovered": "${bg}",
          "$focused": "${bg}",
          "$pressed": "${bg}",
          "$selected": "${bg}",
          "$disabled": "${grey}"
        }
      },
      "formfield": {
        "base": "${fg}",
        "$hovered": "${cyan}",
        "$focused": "${cyan}",
        "$pressed": "${cyan}",
        "$selected": "${cyan}",
        "$disabled": "${grey}"
      },
      "feedback": {
        "error": { "base": "${red}", "muted": "${red_muted}" },
        "warning": { "base": "${orange}", "muted": "${orange_muted}" },
        "success": { "base": "${green}", "muted": "${green_muted}" },
        "info": { "base": "${cyan}", "muted": "${cyan_muted}" }
      }
    },
    "background": {
      "base": "${bg}",
      "selection": "${bg_highlight}",
      "raised": {
        "base": "${bg_alt}",
        "high": "${raised_high}",
        "max": "${bg_highlight}"
      },
      "action": {
        "primary": {
          "base": "transparent",
          "$hovered": "${bg_alt}",
          "$focused": "${cyan}",
          "$pressed": "${bg_highlight}",
          "$selected": "transparent",
          "$disabled": "${bg_alt}"
        },
        "secondary": {
          "base": "transparent",
          "$hovered": "${bg_alt}",
          "$focused": "${cyan}",
          "$pressed": "${bg_highlight}",
          "$selected": "transparent",
          "$disabled": "${bg_alt}"
        },
        "destructive": {
          "base": "${red}",
          "$hovered": "${red}",
          "$focused": "${red}",
          "$pressed": "${red}",
          "$selected": "${red}",
          "$disabled": "${bg_alt}"
        }
      },
      "formfield": {
        "base": "${bg}",
        "$hovered": "${bg_alt}",
        "$focused": "${bg_alt}",
        "$pressed": "${bg_alt}",
        "$selected": "${bg_alt}",
        "$disabled": "${bg_alt}"
      },
      "feedback": {
        "error": { "base": "${bg}" },
        "warning": { "base": "${bg}" },
        "success": { "base": "${bg}" },
        "info": { "base": "${bg}" }
      }
    },
    "@dialog": {
      "background": {
        "base": "$background.raised.base",
        "raised": {
          "high": "$background.raised.max"
        },
        "action": {
          "primary": {
            "$hovered": "$background.raised.max"
          },
          "secondary": {
            "$hovered": "$background.raised.max"
          }
        }
      }
    },
    "border": {
      "base": "${grey}"
    },
    "scrollbar": {
      "base": "${blue}"
    },
    "diff": {
      "text": {
        "added": "${green}",
        "removed": "${red}",
        "context": "${bg_alt}",
        "hunkHeader": "${blue}"
      },
      "background": {
        "added": "${diffAddedBg}",
        "removed": "${diffRemovedBg}",
        "context": "${bg_alt}"
      },
      "highlight": {
        "added": "${green}",
        "removed": "${red}"
      },
      "lineNumber": {
        "text": "${grey}",
        "background": {
          "added": "${diffAddedBg}",
          "removed": "${diffRemovedBg}"
        }
      }
    },
    "syntax": {
      "comment": "${grey}",
      "keyword": "${orange}",
      "function": "${blue}",
      "variable": "${fg}",
      "string": "${green}",
      "number": "${orange}",
      "type": "${purple}",
      "operator": "${purple}",
      "punctuation": "${fg}"
    },
    "markdown": {
      "text": "${fg}",
      "heading": "${fg}",
      "link": "${blue}",
      "linkText": "${blue}",
      "code": "${grey}",
      "blockQuote": "${grey}",
      "emphasis": "${magenta}",
      "strong": "${orange}",
      "horizontalRule": "${grey}",
      "listItem": "${blue}",
      "listEnumeration": "${cyan}",
      "image": "${blue}",
      "imageText": "${pink}",
      "codeBlock": "${bg_highlight}"
    }
  },
  "${mode}": {
    "hue": {
${hue_scales}
    }
  }
}
]==]
    return util.parse_extra_template(template, c)
end

return M
