local function replace_rocket_turret_launcher_sounds(value, visited)
  if type(value) ~= "table" or visited[value] then
    return
  end

  visited[value] = true

  if type(value.filename) == "string" then
    local launcher_number = value.filename:match(
      "^__space%-age__/sound/ammo/rocket%-turret%-launcher%-([1-7])%.ogg$"
    )

    if launcher_number then
      value.filename = "__the-missile-knows-meme-sounds__/sound/rocket-turret-launcher-"
        .. launcher_number
        .. ".ogg"
    end
  end

  for _, child in pairs(value) do
    replace_rocket_turret_launcher_sounds(child, visited)
  end
end

replace_rocket_turret_launcher_sounds(data.raw, {})
