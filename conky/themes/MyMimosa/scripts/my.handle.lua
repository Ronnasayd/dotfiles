---@diagnostic disable: lowercase-global, undefined-global

package.path = package.path .. ';' .. os.getenv('HOME') .. '/.config/conky/MyMimosa/scripts/?.lua'
local cfg = require('config')

-- why: conky scales ${image} position and size by the display DPI factor (125%), cairo does not
image_scale = 125 / 100
-- hazard: calibration knob, measured from a screenshot; ${image} lands this many px right/down of cairo's origin
image_origin = 5
window_width = math.floor(cfg.window_width_ref / image_scale)
window_height = cfg.window_height_ref

bg_main_padding_x = math.floor(window_width * 0.01)
bg_main_padding_y = math.floor(window_width * 0.045)
bg_main_width = math.floor(window_width * 0.21)
bg_main_aspect = 2.2
bg_main_height = bg_main_aspect * bg_main_width
bg_main_pos_x = window_width - bg_main_width - bg_main_padding_x
bg_main_pos_y = bg_main_padding_y
print("BG-MAIN " .. bg_main_width .. "x" .. bg_main_height .. " at " .. bg_main_pos_x .. "," .. bg_main_pos_y)
-- bg_main_path = "~/.config/conky/MyMimosa/res/dark4/bg-main.png"


bg_rss_padding_x = math.floor(window_width * 0.01)
bg_rss_padding_y = math.floor(window_width * 0.045)
bg_rss_width = math.floor(window_width * 0.16)
bg_rss_aspect = 1.2
bg_rss_height = bg_rss_aspect * bg_rss_width
bg_rss_pos_x = bg_rss_padding_x
bg_rss_pos_y = bg_rss_padding_y
print("BG-RSS " .. bg_rss_width .. "x" .. bg_rss_height .. " at " .. bg_rss_pos_x .. "," .. bg_rss_pos_y)
-- bg_rss_path = "~/.config/conky/MyMimosa/res/dark4/bg-rss.png"


bg_rings_padding_x = math.floor(window_width * 0.01)
-- bg_rings_padding_y = math.floor(window_width * 0.235)
bg_rings_padding_y = bg_rss_padding_y + bg_rss_height + math.floor(window_height * 0.01)
bg_rings_width = math.floor(window_width * 0.16)
bg_rings_aspect = 1
bg_rings_height = bg_rings_aspect * bg_rings_width
bg_rings_pos_x = bg_rings_padding_x
bg_rings_pos_y = bg_rings_padding_y
print("BG-RINGS " .. bg_rings_width .. "x" .. bg_rings_height .. " at " .. bg_rings_pos_x .. "," .. bg_rings_pos_y)
-- bg_rings_path = "~/.config/conky/MyMimosa/res/dark4/bg-piece-s.png"



bg_calendar_padding_x = math.floor(window_width * 0.01)
-- bg_calendar_padding_y = math.floor(window_width * 0.4)
bg_calendar_padding_y = bg_rings_padding_y + bg_rings_height + math.floor(window_height * 0.01)
bg_calendar_width = math.floor(window_width * 0.27)
bg_calendar_aspect = 0.31
bg_calendar_height = bg_calendar_aspect * bg_calendar_width
bg_calendar_pos_x = bg_calendar_padding_x
bg_calendar_pos_y = bg_calendar_padding_y
print("BG-CALENDAR " ..
  bg_calendar_width .. "x" .. bg_calendar_height .. " at " .. bg_calendar_pos_x .. "," .. bg_calendar_pos_y)
-- bg_calendar_path = "~/.config/conky/MyMimosa/res/dark4/bg-piece-h.png"



bg_player_padding_x = math.floor(window_width * 0.01)
bg_player_padding_y = math.floor(window_width * 0.265)
bg_player_width = math.floor(window_width * 0.17)
bg_player_aspect = 1.4
bg_player_height = bg_player_aspect * bg_player_width
bg_player_pos_y = bg_player_padding_y
bg_player_pos_x = window_width - bg_main_width - bg_player_width - bg_player_padding_x
print("BG-PLAYER " .. bg_player_width .. "x" .. bg_player_height .. " at " .. bg_player_pos_x .. "," .. bg_player_pos_y)
-- bg_player_path = "~/.config/conky/MyMimosa/res/dark4/bg-piece-s.png"

player_img_width = 180
player_img_height = player_img_width
player_img_padding_x = 10

radius = 34
thickness = 16
padding_y = 116
initial_space = bg_rings_padding_y + 2 * radius - 10
empty = 46


settings_table = {

  {
    name = 'cpu',
    arg = 'cpu0',
    max = 100,
    bg_colour = 0xffffff,
    bg_alpha = 0.2,
    fg_colour = tonumber('0x' .. cfg.colors.color1),
    fg_alpha = 1,
    y = initial_space + padding_y,
    x = bg_rings_padding_x + bg_rings_width / 4 + thickness / 2 + math.floor(window_width * 0.01),
    radius = radius,
    thickness = thickness,
    start_angle = 0,
    end_angle = 360,
    icon = "",
    icon_size = 24,
    suffix = '%',
  },
  {
    name = 'memperc',
    arg = '',
    max = 100,
    bg_colour = 0xFFFFFFF,
    bg_alpha = 0.2,
    fg_colour = tonumber('0x' .. cfg.colors.color2),
    fg_alpha = 1,
    y = initial_space + padding_y + 2 * radius + thickness + empty,
    x = bg_rings_padding_x + bg_rings_width / 4 + thickness / 2 + math.floor(window_width * 0.01),
    radius = radius,
    thickness = thickness,
    start_angle = 0,
    end_angle = 360,
    icon = "",
    icon_size = 20,
    suffix = '%',
    real_max = 31.1
  },
  {
    name = 'swapperc',
    arg = '',
    max = 100,
    bg_colour = 0xFFFFFFF,
    bg_alpha = 0.0,
    fg_colour = 0x01c386,
    fg_alpha = 1,
    y = initial_space + padding_y + 2 * radius + thickness + empty,
    x = bg_rings_padding_x + bg_rings_width / 4 + thickness / 2 + math.floor(window_width * 0.01),
    radius = radius,
    thickness = thickness,
    start_angle = 0,
    end_angle = 360,
    icon = '',
    icon_size = 16,
    suffix = '%'
  },
  {
    name = 'battery_percent',
    arg = 'BAT1',
    max = 100,
    bg_colour = 0xFFFFFF,
    bg_alpha = 0.2,
    fg_colour = tonumber('0x' .. cfg.colors.color3),
    fg_alpha = 1,
    y = initial_space + padding_y,
    x = bg_rings_padding_x + bg_rings_width / 4 + thickness / 2 + math.floor(window_width * 0.1),
    radius = radius,
    thickness = thickness,
    start_angle = 0,
    end_angle = 360,
    icon = "󰂎",
    icon_size = 16,
    suffix = '%'
  },
  {
    name = 'acpitemp',
    arg = '',
    max = 100,
    bg_colour = 0xFFFFFF,
    bg_alpha = 0.2,
    fg_colour = tonumber('0x' .. cfg.colors.color4),
    fg_alpha = 1,
    y = initial_space + padding_y + 2 * radius + thickness + empty,
    x = bg_rings_padding_x + bg_rings_width / 4 + thickness / 2 + math.floor(window_width * 0.1),
    radius = radius,
    thickness = thickness,
    start_angle = 0,
    end_angle = 360,
    icon = "",
    icon_size = 16,
    suffix = '°'
  },


}

require 'cairo'

function rgb_to_r_g_b(colour, alpha)
  return ((colour / 0x10000) % 0x100) / 255., ((colour / 0x100) % 0x100) / 255., (colour % 0x100) / 255., alpha
end

-- {extra line width, alpha factor}, outermost first
neon_layers = { { 12, 0.05 }, { 8, 0.10 }, { 4, 0.25 } }

-- invariant: keeps the current path, so the caller still strokes or fills it afterwards
function neon_glow(cr, r, g, b, a, width)
  for _, layer in ipairs(neon_layers) do
    cairo_set_source_rgba(cr, r, g, b, a * layer[2])
    cairo_set_line_width(cr, width + layer[1])
    cairo_stroke_preserve(cr)
  end
end

-- invariant: consumes the current path (glow + gradient body, then clears it)
function neon_tube(cr, r, g, b, a, width)
  neon_glow(cr, r, g, b, a, width)
  -- why: classic neon = white core fading into a coloured edge; many narrowing strokes,
  -- each a bit whiter, give a gradient across the width with no visible step
  local steps, core_w = 12, width * 0.2
  for i = 0, steps do
    local s = i / steps
    local m = s * s
    cairo_set_source_rgba(cr, r + (1 - r) * m, g + (1 - g) * m, b + (1 - b) * m, a)
    cairo_set_line_width(cr, width - (width - core_w) * s)
    cairo_stroke_preserve(cr)
  end
  cairo_new_path(cr)
end

function rounded_rect(cr, x, y, w, h, rad)
  cairo_new_sub_path(cr)
  cairo_arc(cr, x + w - rad, y + rad, rad, -math.pi / 2, 0)
  cairo_arc(cr, x + w - rad, y + h - rad, rad, 0, math.pi / 2)
  cairo_arc(cr, x + rad, y + h - rad, rad, math.pi / 2, math.pi)
  cairo_arc(cr, x + rad, y + rad, rad, math.pi, 3 * math.pi / 2)
  cairo_close_path(cr)
end

-- why: frame PNGs (res/dark5/*.png, the alpha masks used by python/background-blur.py) have a
-- transparent margin and rounded corners; panels = opaque rectangles {x, y, w, h} in mask pixels,
-- measured with `magick <mask> -alpha extract -threshold 50% -connected-components 4`
frame_masks = {
  piece_s = { w = 686, h = 686, r = 26, panels = { { 8, 8, 670, 670 } } },
  piece_h = { w = 660, h = 244, r = 26, panels = { { 11, 8, 638, 228 } } },
  player = { w = 440, h = 684, r = 26, panels = { { 8, 8, 424, 668 } } },
  main = {
    w = 686, h = 1395, r = 34,
    panels = {
      { 20, 20, 646, 255 },
      { 20, 295, 313, 255 }, { 353, 295, 313, 255 },
      { 20, 570, 646, 255 },
      { 20, 845, 313, 255 }, { 353, 845, 313, 255 },
      { 20, 1120, 646, 255 },
    },
  },
}

-- invariant: x, y, w, h are the same values passed to ${image -p -s}; masks stretch per axis
function draw_frame_neon(cr, x, y, w, h, mask, colour)
  x, y = image_origin + x * image_scale, image_origin + y * image_scale
  w, h = w * image_scale, h * image_scale
  local sx, sy = w / mask.w, h / mask.h
  local rad = mask.r * math.min(sx, sy)
  local r, g, b = rgb_to_r_g_b(colour, 1)
  for _, p in ipairs(mask.panels) do
    rounded_rect(cr, x + p[1] * sx, y + p[2] * sy, p[3] * sx, p[4] * sy, rad)
  end
  -- why: one stroke over all panels avoids glow layers of neighbours stacking twice in the gaps
  neon_tube(cr, r, g, b, 1, 4)
end

function draw_frames_neon(cr)
  local c = tonumber('0x' .. cfg.colors.color1)
  draw_frame_neon(cr, bg_rss_pos_x, bg_rss_pos_y, bg_rss_width, bg_rss_height, frame_masks.piece_s, c)
  draw_frame_neon(cr, bg_rings_pos_x, bg_rings_pos_y, bg_rings_width, bg_rings_height, frame_masks.piece_s, c)
  draw_frame_neon(cr, bg_calendar_pos_x, bg_calendar_pos_y, bg_calendar_width, bg_calendar_height,
    frame_masks.piece_h, c)
  draw_frame_neon(cr, bg_main_pos_x, bg_main_pos_y, bg_main_width, bg_main_height, frame_masks.main, c)
  -- invariant: mirrors Mimosa.conf sectionPlayer, which shows the player frame only while Playing or Paused
  local status = conky_parse('${execi 2 playerctl status}'):match('%a+')
  if status == 'Playing' or status == 'Paused' then
    draw_frame_neon(cr, bg_player_pos_x, bg_player_pos_y, bg_player_width, bg_player_height, frame_masks.player, c)
  end
end

function draw_ring(cr, cr2, t, pt)
  local w, h = conky_window.width, conky_window.height

  local xc, yc, ring_r, ring_w, sa, ea = pt['x'], pt['y'], pt['radius'], pt['thickness'], pt['start_angle'],
      pt['end_angle']
  local bgc, bga, fgc, fga = pt['bg_colour'], pt['bg_alpha'], pt['fg_colour'], pt['fg_alpha']

  if (pt['name'] == 'cpu' or pt['name'] == 'memperc' or pt['name'] == 'acpitemp') and t >= 0.95 then
    fgc = 0xd90707
  elseif (pt['name'] == 'cpu' or pt['name'] == 'memperc' or pt['name'] == 'acpitemp') and t >= 0.85 then
    fgc = 0xeb9d09
  end

  local angle_0 = sa * (2 * math.pi / 360) - math.pi / 2
  local angle_f = ea * (2 * math.pi / 360) - math.pi / 2
  local t_arc = t * (angle_f - angle_0)


  -- Draw background ring
  cairo_arc(cr, xc, yc, ring_r, angle_0, angle_f)
  cairo_set_source_rgba(cr, rgb_to_r_g_b(bgc, bga))
  cairo_set_line_width(cr, ring_w)
  cairo_stroke(cr)


  local fr, fg, fb = rgb_to_r_g_b(fgc, fga)

  if not cfg.neon then
    cairo_arc(cr, xc, yc, ring_r, angle_0, angle_0 + t_arc)
    cairo_set_source_rgba(cr, fr, fg, fb, fga)
    cairo_stroke(cr)
  -- why: a zero-length arc with round caps would still paint a glowing dot at 0%
  elseif t_arc > 0 then
    cairo_set_line_cap(cr, CAIRO_LINE_CAP_ROUND)
    cairo_arc(cr, xc, yc, ring_r, angle_0, angle_0 + t_arc)
    neon_tube(cr, fr, fg, fb, fga, ring_w)
    -- hazard: round caps on the closed background ring would overlap and brighten its seam
    cairo_set_line_cap(cr, CAIRO_LINE_CAP_BUTT)
  end

  cairo_set_font_size(cr2, pt['icon_size'])
  cairo_select_font_face(cr2, "FiraCode Nerd Font Mono", CAIRO_FONT_SLANT_NORMAL, CAIRO_FONT_WEIGHT_NORMAL);
  cairo_move_to(cr2, xc - pt['icon_size'] / 3, yc + pt['icon_size'] / 4)
  cairo_text_path(cr2, pt["icon"])
  if cfg.neon then
    neon_glow(cr2, fr, fg, fb, 1, 1)
  end
  cairo_set_source_rgb(cr2, 1, 1, 1)
  cairo_fill(cr2)

  cairo_select_font_face(cr2, "Roboto", CAIRO_FONT_SLANT_NORMAL, CAIRO_FONT_WEIGHT_BOLD);
  cairo_set_font_size(cr2, 15)
  if pt['name'] == 'cpu' then
    cairo_move_to(cr2, xc - 14, yc + 45 + 12)
    cairo_show_text(cr2, string.format("%03.0f%s", t * 100, pt['suffix']))
    cairo_move_to(cr2, xc - 14 - 14, yc + 45 + 24)
    cairo_show_text(cr2, string.format("%s", cpu_freq_mean(16)))
  elseif pt['name'] == 'memperc' then
    cairo_move_to(cr2, xc - 14, yc + 45 + 12)
    cairo_show_text(cr2, string.format("%03.0f%s", t * 100, pt['suffix']))
    cairo_move_to(cr2, xc - 14 - 10, yc + 45 + 24)
    cairo_show_text(cr2, string.format("%03.2f GB", t * pt['real_max']))
  elseif pt['name'] == 'swapperc' then
    -- cairo_move_to(cr2, xc + 18, yc + 45)
    -- cairo_show_text(cr2, string.format(" / %03.0f%s", t * 100, pt['suffix']))
    -- cairo_move_to(cr2, xc + 18, yc + 45 + 12)
    -- cairo_show_text(cr2, string.format(" / %03.2f GB", t * 8))
  else
    cairo_move_to(cr2, xc - 14, yc + 45 + 12)
    cairo_show_text(cr2, string.format("%03.0f%s", t * 100, pt['suffix']))
  end
end

function conky_ring_stats()
  local function setup_rings(cr, cr2, pt)
    local str = ''
    local value = 0

    str = string.format('${%s %s}', pt['name'], pt['arg'])
    str = conky_parse(str)

    value = tonumber(str)
    if value == nil then value = 0 end
    pct = value / pt['max']

    draw_ring(cr, cr2, pct, pt)
  end

  if conky_window == nil then return end
  local cs = cairo_xlib_surface_create(conky_window.display, conky_window.drawable, conky_window.visual,
    conky_window.width, conky_window.height)

  local cr = cairo_create(cs)
  local cr2 = cairo_create(cs)

  local updates = conky_parse('${updates}')
  update_num = tonumber(updates)


  if update_num > 5 then
    if cfg.neon then
      draw_frames_neon(cr)
    end
    for i in pairs(settings_table) do
      setup_rings(cr, cr2, settings_table[i])
    end
  end
  cairo_surface_destroy(cs)
  cairo_destroy(cr)
  cairo_destroy(cr2)
end

function conky_graph_example()
  return math.random(0, 100)
end

function conky_render_bar()
  bg = conky_parse(
    '${exec jq .bar <  ~/.config/conky/MyMimosa/.cache/ref.json }')
  bg = bg:gsub('"', '')
  return string.format("${image %s -s %sx%s -p %s,%s}", bg, window_width, 42, 0, 0)
end

function conky_render_rss()
  bg = conky_parse(
    '${exec jq .rss <  ~/.config/conky/MyMimosa/.cache/ref.json }')
  bg = bg:gsub('"', '')
  return string.format("${image %s -s %sx%s -p %s,%s}", bg, bg_rss_width, bg_rss_height, bg_rss_pos_x, bg_rss_pos_y)
end

function conky_render_main_bg()
  bg = conky_parse(
    '${exec jq .main <  ~/.config/conky/MyMimosa/.cache/ref.json }')
  bg = bg:gsub('"', '')
  return string.format("${image %s -s %sx%s -p %s,%s}", bg, bg_main_width, bg_main_height, bg_main_pos_x,
    bg_main_pos_y)
end

function conky_render_vert_bg()
  bg = conky_parse(
    '${exec jq .vert <  ~/.config/conky/MyMimosa/.cache/ref.json }')
  bg = bg:gsub('"', '')
  return string.format("${image %s -s %sx%s -p %s,%s}", bg, bg_rings_width, bg_rings_height, bg_rings_pos_x,
    bg_rings_pos_y)
end

function conky_render_calendar_bg()
  bg = conky_parse(
    '${exec jq .calendar <  ~/.config/conky/MyMimosa/.cache/ref.json }')
  bg = bg:gsub('"', '')
  return string.format("${image %s -s %sx%s -p %s,%s}", bg, bg_calendar_width, bg_calendar_height,
    bg_calendar_pos_x, bg_calendar_pos_y)
end

function conky_render_player_bg()
  bg = conky_parse(
    '${exec jq .player <  ~/.config/conky/MyMimosa/.cache/ref.json }')
  bg = bg:gsub('"', '')
  return string.format("${image %s -s %sx%s -p %s,%s}", bg, bg_player_width, bg_player_height, bg_player_pos_x,
    bg_player_pos_y)
end

function conky_render_player_image(flag)
  if flag == "1" then
    banner = get_command_output("playerctl metadata mpris:artUrl| awk -F'file://' '{print $2}'")
  else
    banner = "~/.config/conky/MyMimosa/res/not-found.png"
  end
  bg_player_height = bg_player_aspect * bg_player_width
  bg_pos_x = 0 + bg_player_padding_x + 30
  bg_pos_y = 0 + bg_player_padding_y + 40

  bg_pos_x = bg_pos_x + window_width - bg_main_width - bg_player_width - bg_player_padding_x + player_img_padding_x -
      math.floor(window_width * 0.01)
  return string.format("${image %s -s %sx%s -p %s,%s}", banner, player_img_width, player_img_height, bg_pos_x,
    bg_pos_y)
end

function conky_base_offset()
  offset = window_width - bg_main_width - bg_main_padding_x
  return string.format("${offset %d}", offset)
end

function conky_player_base_offset()
  offset = window_width - bg_main_width - bg_player_width + 10
  return string.format("${offset %d}", offset)
end

function conky_base_voffset()
  voffset = bg_main_padding_y
  return string.format("${voffset %d}", voffset)
end

function conky_my_color(name)
  return string.format("${color %s}", cfg.colors["color" .. name])
end

function conky_percent_voffset(percent)
  voffset = math.floor(window_height * percent)
  return string.format("${voffset %d}", voffset)
end

function conky_base_vert_voffset()
  voffset = bg_rings_padding_y
  return string.format("${voffset %d}", voffset)
end

function conky_icon_offset()
  offset = bg_rings_padding_x + bg_rings_width / 2 + thickness / 2 - 10
  return string.format("${offset %d}", offset)
end

function conky_icon_voffset(index)
  voffset = 46
  return string.format("${voffset %d}", voffset)
end

function conky_downspeed_graph()
  return string.format("${downspeedgraph %s 15,110 %s %s}", cfg.interface, cfg.colors.color1, cfg.colors.color4)
end

function conky_upspeed_graph()
  return string.format("${upspeedgraph %s 15,110 %s %s}", cfg.interface, cfg.colors.color1, cfg.colors.color4)
end

counter = 0
function conky_rotate_text(text, limit)
  counter = counter + 1
  value = conky_parse(text)
  value_size = string.len(value)
  if value_size <= tonumber(limit) then
    return string.format("%s", value)
  end
  current = counter % value_size + 1
  p1 = string.sub(value, current, value_size)
  p2 = string.sub(value, 1, current)
  result = string.sub(string.format("%s - %s", p1, p2), 1, limit)
  return result
end

function cpu_freq_mean(number_cpus)
  value = 0.0
  for i = 1, number_cpus, 1 do
    value = value + tonumber(conky_parse(string.format('${freq %d}', i)))
  end
  return string.format("%.0f Mhz", value / number_cpus)
end

function conky_cpu_freq_mean(number_cpus)
  return cpu_freq_mean(number_cpus)
end

function conky_top_cpu(number)
  name = conky_parse(string.format("${top name %d}", number))
  value = conky_parse(string.format("${top cpu %d}", number))
  name = name:gsub("%s+", "")
  value = value:gsub("%s+", "")
  value = tonumber(value)
  if #name > 8 then
    name = string.sub(name, 1, 8)
  end
  name = lpad(name, 16, ' ')
  final = string.format("%05.2f %% %s", value, name)
  color = "${color}"
  font = "${font Roboto:size=8}"
  if value > 20 then
    color = "${color2}"
    font = "${font Roboto:bold:size=8}"
  end
  return conky_parse(font .. color .. final)
end

function conky_top_mem(number)
  name = conky_parse(string.format("${top_mem name %d}", number))
  value = conky_parse(string.format("${top_mem mem %d}", number))
  name = name:gsub("%s+", "")
  value = value:gsub("%s+", "")
  value = tonumber(value)
  if #name > 8 then
    name = string.sub(name, 1, 8)
  end
  name = lpad(name, 16, ' ')
  final = string.format("%05.2f %% %s", value, name)
  color = "${color}"
  font = "${font Roboto:size=8}"
  if value > 20 then
    color = "${color2}"
    font = "${font Roboto:bold:size=8}"
  end
  return conky_parse(font .. color .. final)
end

function conky_calendar()
  file = io.open('/tmp/conky-calendar', 'r')
  contents = file:read("*a")
  file:close()
  offset = bg_calendar_padding_x + 20
  offset_str = string.format('${offset %d}${font Roboto:size=8}', offset)
  contents = string.gsub(contents, "offset|", offset_str)
  contents = string.gsub(contents, "bold|", "${font Roboto:bold:size=8} ")
  contents = offset_str ..
      "${lua_parse my_color 10}${font FiraCode Nerd Font:size=12}󰃭${font Roboto:bold:size=9}  Events${color}\n${font Roboto:size=8}" .. contents
  return conky_parse(contents)
end

function lpad(str, len, char)
  char = char or ' ' -- Default character is space
  return string.rep(char, len - #str) .. str
end

function split_lines(str, regex)
  local lines = {}
  for line in str:gmatch(regex) do
    table.insert(lines, line)
  end
  return lines
end

function get_command_output(command)
  local handle = io.popen(command)
  local result = handle:read("*a") -- Read all output
  handle:close()
  return result
end
