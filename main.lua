function love.load()
  -- Runs once when the game starts.
  x, y = 400, 300
  sky = love.graphics.newImage("sky background.jpg")
  bgm = love.audio.newSource("music.mp3", "stream")
    bgm:setLooping(true)
    bgm:setVolume(0.5)
    bgm:play()
    puff = love.graphics.newImage("puff.png")
    scale = 0.15
    score = 0
    stars = {}
    spawnTimer = 0
    winFont = love.graphics.newFont(60)
    catchSound = love.audio.newSource("sfx/sound-effect.wav", "static")
    catchSound:setVolume(1.0)

end

function love.update(dt)
  -- Runs every frame. dt is the time since the last frame, in seconds.
  if score >= 15 then
    return
  end
  local speed = 400
  if love.keyboard.isDown("left") then x = x - speed * dt end
  if love.keyboard.isDown("right") then x = x + speed * dt end
      local touches = love.touch.getTouches()
    if #touches > 0 then
        local tx = love.touch.getPosition(touches[1])
        if tx < love.graphics.getWidth() / 2 then
            x = x - speed * dt
        else
            x = x + speed * dt
        end
    elseif love.mouse.isDown(1) then
        if love.mouse.getX() < love.graphics.getWidth() / 2 then
            x = x - speed * dt
        else
            x = x + speed * dt
        end
    end

   local puffWidth = puff:getWidth() * scale
  x = math.max(0, math.min(love.graphics.getWidth() - puffWidth, x))
    spawnTimer = spawnTimer + dt
    if spawnTimer >= 1 then
      spawnTimer = 0
      table.insert(stars, {
          x = math.random(20, love.graphics.getWidth() - 20),
          y = -10
      })
  end
      local puffW = puff:getWidth() * scale
      local puffH = puff:getHeight() * scale

  for i = #stars, 1, -1 do
      local star = stars[i]
      local starSpeed = 200 + (score * 25)
      star.y = star.y + starSpeed * dt

      if star.x > x and star.x <x + puffW and star.y > y and star.y < y + puffH then
        score = score + 1
      catchSound:stop()
      catchSound:play()
        table.remove(stars, i)
      elseif star.y > love.graphics.getHeight() + 20 then
        table.remove(stars,i)
      end
  end
end

function love.draw()
  -- Runs every frame after update. Draw everything here.
  love.graphics.draw(sky,0,0,0,
  love.graphics.getWidth() /sky:getWidth(),
  love.graphics.getHeight() /sky:getHeight())
  love.graphics.setColor(1, 0.85, 0.1)
          for i, star in ipairs(stars) do
          love.graphics.circle("fill", star.x, star.y, 12)
        end
        love.graphics.setColor(1, 1, 1)
        love.graphics.draw(puff, x, y, 0, scale, scale)
  love.graphics.print("Stars collected:" .. score .. "/15", 10, 10)
  if score >=15 then
  local oldFont = love.graphics.getFont()
    love.graphics.setFont(winFont)
    love.graphics.printf("YOU WIN!", 0, love.graphics.getHeight() / 2 - 30, love.graphics.getWidth(), "center")
    love.graphics.setFont(oldFont)
            local rx = love.graphics.getWidth() / 2
        local ry = love.graphics.getHeight() / 2 + 65
        love.graphics.setLineWidth(4)
        love.graphics.arc("line", "open", rx, ry, 18, 0.5, 5.5)
        love.graphics.polygon("fill", rx + 16, ry - 11, rx + 7, ry - 3, rx + 21, ry + 1)
        love.graphics.setLineWidth(1)

  end
  end

function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  end
end

function love.mousepressed(mx, my, button)
    if button == 1 and score >= 15 then
        local rx = love.graphics.getWidth() / 2
        local ry = love.graphics.getHeight() / 2 + 65
        local dist = math.sqrt((mx - rx)^2 + (my - ry)^2)
        if dist <= 25 then
            score = 0
            stars = {}
            spawnTimer = 0
        end
    end
end
