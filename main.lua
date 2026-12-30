local ss = require('startscrean')


function love.load()
  font = love.graphics.newFont(50)
  tfont = love.graphics.newFont(30)
  state = "play"
  ss.draw()
  resetgame()
end

function resetgame()
  countdown = 0
end

function love.update(dt)
  if countdown>0 then
    countdown = countdown-dt
  end
end

function love.draw()
  if state=="play" then
    ss.draw()
    return
  end
  if state == "start" then
    
  end
    
end

function love.keypressed(key)
  if key=="kpenter" or key=="return" then
    state="start"
  end
end