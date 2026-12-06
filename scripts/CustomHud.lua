CustomHud = {
  Items = {
    boost = {},
    final_time = {},
    input_display = {},
    item_roulette = {},
    lap_counter = {},
    speedometer = {},
    timer = {},
    social_media = {}
  }
}

CustomHud.Items.input_display.draw = function(data)

  if data == nil then return end

  local fade = 0

  if Config.Settings.MISC.disable_input_display_after_finish_race then
    if (Display.isHUDfinished(data)) then return end
    fade = data.fade
  end

  local x,y = Config.Settings.CUSTOM_HUD.input_display.position.x, Config.Settings.CUSTOM_HUD.input_display.position.y
  local colors = Config.Settings.INPUT_DISPLAY_COLORS
  local scale = Config.Settings.CUSTOM_HUD.input_display.scale

  local j = Input.getGhostInput(data.player_input)

  if Config.Settings.HACKS.live_ghost and Config.Settings.HACKS_EXTRA_BUTTONS.display_inputs and data.finished_run == 0 then
    j = Input.getGhostInput(data.ghost_input)
  end


  local palette = {
       0x000000ff,
       0xff0000ff,
       0x008000ff,
       0xff8000ff,
       0x00ff00ff,
       0xffff00ff,
       0x800080ff,
       0x808080ff,
       0x0000ffff,
       0x00ffffff,
       0xff00ffff,
       0xff80ffff,
       0xffffffff
  }

  local finalPalette = {
    colors['layout_border'],
    j['left'] and colors['button_pressed'] or colors['button_unpressed'],
    j['L'] and colors['button_pressed'] or colors['button_unpressed'],
    j['B'] and colors['button_pressed'] or colors['button_unpressed'],
    colors['background'],
    j['down'] and colors['button_pressed'] or colors['button_unpressed'],
    j['up'] and colors['button_pressed'] or colors['button_unpressed'],
    j['R'] and colors['button_pressed'] or colors['button_unpressed'],
    j['right'] and colors['button_pressed'] or colors['button_unpressed'],
    j['A'] and colors['button_pressed'] or colors['button_unpressed'],
    j['X'] and colors['button_pressed'] or colors['button_unpressed'],
    j['Y'] and colors['button_pressed'] or colors['button_unpressed'],
    colors['layout_fill']
  }

  Bitmap.printImageIndexed(x,y,"resources/input_display.bmp", palette, finalPalette, fade, scale)

end

CustomHud.Items.boost.draw = function(data)

    if (Display.isHUDfinished(data)) then return end

    local colors = Config.Settings.BOOST_COLORS
    local boost = data.boost
    local prb = data.prb
    local scale = Config.Settings.CUSTOM_HUD.boost.scale
    local x,y = Config.Settings.CUSTOM_HUD.boost.position.x, Config.Settings.CUSTOM_HUD.boost.position.y

    palette = {
         0x000000ff,
         0x00ff00ff
    }

    local border = colors.empty_border
    if boost > 0 then
      border = (prb > 0) and colors.prb_border or colors.normal_border
    end
    local fill = (prb > 0) and colors.prb_fill or colors.normal_fill

    finalPalette = {
        border,
        colors.background
    }

    gui.box(x + 6*scale, y + 5*scale, x + 206*scale, y + 15*scale, Utils.setColorFade(colors.background_fill, data.fade), Utils.setColorFade(colors.background_fill, data.fade))

    if boost > 0 then
      gui.box(x + 6*scale, y + 5*scale, x + (boost * 2 + 6)*scale, y + 15*scale, Utils.setColorFade(fill, data.fade), Utils.setColorFade(fill, data.fade))
    end

    Bitmap.printImageIndexed(x,y,"resources/boost.bmp", palette, finalPalette, data.fade, scale)

end

CustomHud.Items.final_time.draw = function(data)

  if data.finished_run < 1 or data.time_lap < 140 then return end

  local position = Config.Settings.CUSTOM_HUD.final_time.position
  local scale = Config.Settings.CUSTOM_HUD.final_time.scale



  local x,y = position.x, position.y
  local bordercolor = 0x000000ff
  local fillcolor = 0xffffffff
  local fillcolor_best = 0xffffffff

  if data.time_lap % 16 < 4 then fillcolor_best = 0xffffffff
  elseif data.time_lap % 16 < 8 then fillcolor_best = 0xffc600ff
  elseif data.time_lap % 16 < 12 then fillcolor_best = 0xff5a5aff
  else fillcolor_best = 0xffc600ff
  end

  local x_offset = 0
  local t_lap = 160 - data.time_lap
  if t_lap > 0 then x_offset = 135 * t_lap / 20 end

  if Config.Settings.MISC.show_time_label_on_final_time then MarioFont.drawTimeLabel({x = x+x_offset*scale, y = y}, bordercolor, fillcolor_best, data.fade, scale) end
  MarioFont.drawTimer({x = x+1+38*scale+x_offset*scale, y = y}, data.final_timer, bordercolor, fillcolor_best, data.fade, scale)

  for i=1,data.totallaps,1 do
    local x_offset = 0
    local t_lap = 160 + i*4 - data.time_lap
    if t_lap > 0 then x_offset = 135 * t_lap / 20 end

    if i == 1 then
      if Config.Settings.MISC.show_time_label_on_final_time then MarioFont.drawLapLabel({x = x-9*scale+x_offset*scale, y = y+24*scale}, bordercolor, fillcolor, data.fade, scale) end
    end
    if Config.Settings.MISC.show_time_label_on_final_time then MarioFont.drawChar(x+27*scale+ x_offset*scale, y+24*scale+16*(i-1)*scale, tostring(i), bordercolor, fillcolor, data.fade, scale) end
    MarioFont.drawTimer({x = x+1+38*scale+x_offset*scale, y = y+24*scale+16*(i-1)*scale}, data.lap_timer[i], bordercolor, fillcolor, data.fade, scale)
  end

end

CustomHud.Items.item_roulette.draw = function(data)

  if (Display.isHUDfinished(data)) then return end

  local x, y = Config.Settings.CUSTOM_HUD.item_roulette.position.x, Config.Settings.CUSTOM_HUD.item_roulette.position.y
  local scale = Config.Settings.CUSTOM_HUD.item_roulette.scale

  if data.shroom == 3 then Bitmap.printImage(x,y,"resources/item_shroom3.bmp", data.fade, scale)
  elseif data.shroom == 2 then Bitmap.printImage(x,y,"resources/item_shroom2.bmp", data.fade, scale)
  elseif data.shroom == 1 then Bitmap.printImage(x,y,"resources/item_shroom1.bmp", data.fade, scale)
  elseif data.shroom == 0 then Bitmap.printImage(x,y,"resources/item_shroom0.bmp", data.fade, scale)
  end

end

CustomHud.Items.lap_counter.draw = function(data)

  if (Display.isHUDfinished(data)) then return end

  local x, y = Config.Settings.CUSTOM_HUD.lap_counter.position.x, Config.Settings.CUSTOM_HUD.lap_counter.position.y
  local scale = Config.Settings.CUSTOM_HUD.lap_counter.scale

  if data.totallaps >= 1 and data.totallaps <= 5 then
    if data.lap > 1 and data.time_lap < 120 and data.time_lap % 12 > 7 and data.finished_run == 0 then
      Bitmap.printImage(x,y,"resources/lap_empty.bmp", data.fade, scale)
    else
      Bitmap.printImage(x,y,"resources/lap_" .. data.lap .. ".bmp", data.fade, scale)
    end
    Bitmap.printImage(x+(59 * scale),y+(3 * scale),"resources/lap_total" .. data.totallaps .. ".bmp", data.fade, scale)
  end

end

CustomHud.Items.speedometer.draw = function(data)

  if (Display.isHUDfinished(data)) then return end

  local NUMBERLENGTH = 6

  local x, y = Config.Settings.CUSTOM_HUD.speedometer.position.x, Config.Settings.CUSTOM_HUD.speedometer.position.y
  local scale = Config.Settings.CUSTOM_HUD.speedometer.scale
  if not Config.Settings.MISC.show_slash_on_kmh then
    x = x + 6 * scale
  end

  local speed = string.format("%.2f" ,math.abs(data.real_speed / 360))

  if not Config.Settings.MISC.show_kmh_decimals then
    speed = math.floor(speed)
  end

  speed_str = (string.rep(" ", NUMBERLENGTH) .. tostring(speed)):sub(-NUMBERLENGTH,-1)

  MarioFont.drawString({x = x, y = y}, speed_str, 0x000000ff, 0xffffffff, data.fade, scale)

  if Config.Settings.MISC.show_slash_on_kmh then
    MarioFont.drawKmhSlashLabel({x = x + (MarioFont.NUMBER_SIZE * NUMBERLENGTH + 2) * scale, y = y}, 0x000000ff, 0xffffffff, data.fade, scale)
  else
    MarioFont.drawKmhLabel({x = x + (MarioFont.NUMBER_SIZE * NUMBERLENGTH + 2) * scale, y = y}, 0x000000ff, 0xffffffff, data.fade, scale)
  end

end

CustomHud.Items.timer.draw = function(data)

  if (Display.isHUDfinished(data)) then return end

  local position = Config.Settings.CUSTOM_HUD.timer.position
  local scale = Config.Settings.CUSTOM_HUD.timer.scale

  local bordercolor = 0x000000ff
  local fillcolor = 0xffffffff

  local timer_position = {x = position.x + 1 + 38 * scale, y = position.y}

  if data.lap > 1 and data.time_lap < 128 then
    if data.time_lap % 16 < 4 then fillcolor = 0xffffffff
    elseif data.time_lap % 16 < 8 then fillcolor = 0xffc600ff
    elseif data.time_lap % 16 < 12 then fillcolor = 0xff5a5aff
    else fillcolor = 0xffc600ff
    end

    if Config.Settings.MISC.show_time_label_on_timer then MarioFont.drawLapLabel(position, bordercolor, fillcolor, data.fade, scale) end
    if data.finished_run == 1 then
      MarioFont.drawTimer(timer_position, data.lap_timer[data.lap], bordercolor, fillcolor, data.fade, scale)
    else
      MarioFont.drawTimer(timer_position, data.lap_timer[data.lap-1], bordercolor, fillcolor, data.fade, scale)
    end
  else
    if Config.Settings.MISC.show_time_label_on_timer then MarioFont.drawTimeLabel(position, bordercolor, fillcolor, data.fade, scale) end
    MarioFont.drawTimer(timer_position, data.current_timer, bordercolor, fillcolor, data.fade, scale)
  end

end

CustomHud.Items.social_media.draw = function(data)

  if data.finished_run < 1 or data.time_lap < 140 then return end

  local position = Config.Settings.CUSTOM_HUD_EXTRA.social_media.position
  local scale = Config.Settings.CUSTOM_HUD_EXTRA.social_media.scale

  local x,y = position.x, position.y

  local items = Config.Settings.SOCIAL_MEDIA.items
  local max_items = Config.Edit_Panel.HUD_SOCIALS.max_items

  for i=1,#items,1 do
    local x_offset = 0
    local t_lap = 160 + 36 + i*#items - data.time_lap
    if t_lap > 0 then x_offset = 270 * t_lap / 20 end

    local height = y + (i - 1 - #items + max_items) * 40

    if Config.Settings.SOCIAL_MEDIA.items[i].icon ~= nil and Config.Settings.SOCIAL_MEDIA.items[i].icon ~= '' then
      local icon = 'resources/social/' .. Config.Settings.SOCIAL_MEDIA.items[i].icon .. '.bmp'
      Bitmap.printImage(x + x_offset*scale, height, icon, data.fade, 1)
    end

    if Config.Settings.SOCIAL_MEDIA.items[i].text ~= nil and Config.Settings.SOCIAL_MEDIA.items[i].text ~= '' then
      local scaleText = Config.Settings.SOCIAL_MEDIA.items[i].scale or 1
      Display.MKDSText(x + x_offset*scale + 32 + 7, height + 5, Config.Settings.SOCIAL_MEDIA.items[i].text, scaleText*scale, 0xffffffff, data.fade)
    end
  end
end
