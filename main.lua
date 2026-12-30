local ss = require('startscrean')
local r1 = require("round1")

function love.load()
  font = love.graphics.newFont(50)
  tfont = love.graphics.newFont(30)
  state = "play"
  ss.draw()
  resetgame()
end

function resetgame()
  k = 1
  rgb = {1,1,0,1,0,1,0,1,1}
  colord = {}
  colors = {}
  average1 = {}
  taverage = 0
  avgflag = false
  max1 = 1
  min1 = 0
  turn = 1
  countdown = 0
  counter = 0
  flag = false
  for i=1,24 do
    local rt = love.math.random(0,2)
    table.insert(colord,rt)
    local tr = love.math.random(0,2)
    table.insert(colors,tr)
  end

end

function love.update(dt)
  if countdown>0 then
    countdown = countdown-dt
  end
  if countdown<0 then
    counter = counter+dt
  end
  -- if avgflag then
  --   for i=1,#(average1) do
  --     taverage = taverage+average1[i]
  --   end
  --   avgflag=false
  -- end
end

function love.draw()
  if state=="play" then
    ss.draw()
    return
  end
  if turn>=5 then
    avgflag=true
    r1.draw()
    return
  end
  if state == "start" then
    if countdown<0 and counter<2 then
      rindex = colord[k]+1
      gindex = colord[k]+2
      bindex = colord[k]+3
      love.graphics.setBackgroundColor(rgb[rindex],rgb[gindex],rgb[bindex],.5)
      flag = true
      love.graphics.setColor(0,0,0)
    elseif countdown<0 and counter>2 then
      love.graphics.setBackgroundColor(0,0,0,1)

      taverage = taverage+2
      countdown = 2
      counter = 0
      turn = turn +1
    else
      love.graphics.setBackgroundColor(0,0,0,1)

    end
  end

    -- love.graphics.print(colord)
    -- love.graphics.print(colors,0,50)
    -- love.graphics.setColor(rgb[k],rgb[k+1],rgb[k+2])
    -- love.graphics.rectangle('fill',0,0,50,50)
    -- love.graphics.setColor(0,1,1)
    -- love.graphics.rectangle("fill",100,100,50,50)
    -- love.graphics.setColor(1,0,1)
    -- love.graphics.rectangle("fill",200,200,50,50)


end

function love.keypressed(key)
  if key=="kpenter" or key=="return" then
    countdown = 2

    state="start"
  end

  if key=="space" and flag then
    flag = false
    taverage = taverage+counter
    if min1<counter then
      min1 = counter
    end
    if counter<max1 then
      flag = false
      max1 = counter
    end
    countdown = 2
    counter = 0
    turn = turn +1
  end

end
