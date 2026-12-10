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
end

function love.update(dt)
  -- Runs every frame. dt is the time since the last frame, in seconds.
  local speed = 400
  if love.keyboard.isDown("left") then x = x - speed * dt end
  if love.keyboard.isDown("right") then x = x + speed * dt end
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
      star.y = star.y + 250 * dt

      if star.x > x and star.x <x + puffW and star.y > y and star.y < y + puffH then
        score = score + 1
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
end

function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  end
end
