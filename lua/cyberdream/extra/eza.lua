local colors = require("cyberdream.colors")
local util = require("cyberdream.util")

local M = {}

--- Generate cyberdream theme for https://github.com/eza-community/eza
--- @param variant string: Variation of the colorscheme to use.
function M.generate(variant)
    local template = [==[
# cyberdream theme for eza
colourful: true

filekinds:
  normal: {foreground: "${fg}"}
  directory: {foreground: "${blue}", is_bold: true}
  symlink: {foreground: "${cyan}"}
  pipe: {foreground: "${orange}"}
  block_device: {foreground: "${yellow}", is_bold: true}
  char_device: {foreground: "${yellow}", is_bold: true}
  socket: {foreground: "${pink}"}
  special: {foreground: "${purple}"}
  executable: {foreground: "${green}", is_bold: true}
  mount_point: {foreground: "${blue}", is_bold: true, is_underline: true}

perms:
  user_read: {foreground: "${green}"}
  user_write: {foreground: "${yellow}"}
  user_execute_file: {foreground: "${red}", is_bold: true}
  user_execute_other: {foreground: "${red}", is_bold: true}
  group_read: {foreground: "${green}"}
  group_write: {foreground: "${yellow}"}
  group_execute: {foreground: "${red}"}
  other_read: {foreground: "${green}"}
  other_write: {foreground: "${yellow}"}
  other_execute: {foreground: "${red}"}
  special_user_file: {foreground: "${purple}"}
  special_other: {foreground: "${purple}"}
  attribute: {foreground: "${grey}"}

size:
  major: {foreground: "${green}"}
  minor: {foreground: "${cyan}"}
  number_byte: {foreground: "${green}"}
  number_kilo: {foreground: "${green}"}
  number_mega: {foreground: "${yellow}"}
  number_giga: {foreground: "${orange}"}
  number_huge: {foreground: "${red}"}
  unit_byte: {foreground: "${grey}"}
  unit_kilo: {foreground: "${grey}"}
  unit_mega: {foreground: "${grey}"}
  unit_giga: {foreground: "${grey}"}
  unit_huge: {foreground: "${grey}"}

users:
  user_you: {foreground: "${cyan}"}
  user_root: {foreground: "${red}", is_bold: true}
  user_other: {foreground: "${purple}"}
  group_yours: {foreground: "${blue}"}
  group_other: {foreground: "${grey}"}
  group_root: {foreground: "${red}"}

links:
  normal: {foreground: "${magenta}"}
  multi_link_file: {foreground: "${orange}"}

git:
  new: {foreground: "${green}"}
  modified: {foreground: "${yellow}"}
  deleted: {foreground: "${red}"}
  renamed: {foreground: "${cyan}"}
  typechange: {foreground: "${purple}"}
  ignored: {foreground: "${grey}"}
  conflicted: {foreground: "${red}", is_bold: true}

git_repo:
  branch_main: {foreground: "${green}"}
  branch_other: {foreground: "${yellow}"}
  git_clean: {foreground: "${green}"}
  git_dirty: {foreground: "${yellow}"}

security_context:
  colon: {foreground: "${grey}"}
  user: {foreground: "${cyan}"}
  role: {foreground: "${blue}"}
  typ: {foreground: "${purple}"}
  range: {foreground: "${magenta}"}

file_type:
  image: {foreground: "${pink}"}
  video: {foreground: "${magenta}"}
  music: {foreground: "${cyan}"}
  lossless: {foreground: "${cyan}", is_bold: true}
  crypto: {foreground: "${red}"}
  document: {foreground: "${fg}"}
  compressed: {foreground: "${orange}"}
  temp: {foreground: "${grey}"}
  compiled: {foreground: "${yellow}"}
  build: {foreground: "${yellow}", is_bold: true}
  source: {foreground: "${green}"}

punctuation: {foreground: "${grey}"}
date: {foreground: "${blue}"}
inode: {foreground: "${magenta}"}
blocks: {foreground: "${cyan}"}
header: {foreground: "${fg}", is_underline: true}
octal: {foreground: "${purple}"}
flags: {foreground: "${magenta}"}

symlink_path: {foreground: "${cyan}"}
control_char: {foreground: "${red}"}
broken_symlink: {foreground: "${red}"}
broken_path_overlay: {foreground: "${grey}", is_underline: true}
]==]

    return util.parse_extra_template(template, colors[variant])
end

return M
