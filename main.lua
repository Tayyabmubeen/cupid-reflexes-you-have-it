local ss = require('startscrean')
local r1 = require("round1")
local es = require("endscrean")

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
  taverage = 0
  avgflag = false
  max1 = 1
  min1 = 0
  turn = 1
  countdown = 2
  counter = 0
  flag = false
  for i=1,24 do
    local rt = love.math.random(0,2)
    table.insert(colord,rt)
    local tr = love.math.random(0,2)
    table.insert(colors,tr)
  end
  rd = 0
  gd = 0
  bd = 0
  rs = 0
  gs = 0
  bs = 0

end


function love.update(dt)
  rd = 3*colord[k]+1
  gd = 3*colord[k]+2
  bd = 3*colord[k]+3
  rs = 3*colors[k]+1
  gs = 3*colors[k]+2
  bs = 3*colors[k]+3
  if countdown>0 then
    countdown = countdown-dt
  end
  if countdown<0 then
    counter = counter+dt
  end
end


function love.draw()
  if state=="play" then
    ss.draw()
    return
  end
  if turn>=5 and state ~= "round2" then
    avgflag=true
    r1.draw()
    return
  end
  if turn==5 and state == 'round2' then
    es.draw()
    return
  end
  if state == "start" then
    if countdown<0 and counter<2 then
      rindex = 3*colord[k]+1
      gindex = 3*colord[k]+2
      bindex = 3*colord[k]+3
      love.graphics.setBackgroundColor(rgb[3*colord[k]+1],rgb[gindex],rgb[bindex],.5)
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
  if state == "round2" then
    if countdown<0 and counter<2 then
      love.graphics.setBackgroundColor(rgb[rd],rgb[gd],rgb[bd])
      flag = true
      love.graphics.setColor(0,0,0)
    elseif countdown<0 and counter>0 then
      love.graphics.setBackgroundColor(0,0,0,1)
      taverage = taverage+2
      countdown = 2
      counter = 0
      turn = turn+1
    else
      love.graphics.setBackgroundColor(0,0,0,1)
      love.graphics.setColor(1,1,1)
      love.graphics.print("If Screen Color is this",40,100,0,1.6)
      love.graphics.print("Then press 'Space' otherwise 'LeftShift'",70,420,0,1.3)
      love.graphics.print(colors,0,40)
      love.graphics.print(colord,0,80)
      love.graphics.setColor(rgb[rs],rgb[gs],rgb[bs])
      love.graphics.rectangle("fill",250,200,300,200)
      love.graphics.setColor(1,1,1)

    end
  end
end



function love.keypressed(key)
  if key=="kpenter" or key=="return" and state == "play" then
    countdown = 2
    state="start"
  end

  if key=="space" and flag  and state ~= "round2" and counter > 0 then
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
    k = k+1
    counter = 0
    turn = turn +1
  end

  if key=="rshift" and turn==5 and state~='round2' then
    state = 'round2'
    resetgame()
  end

  if state == "round2" and flag then

    flag = false
    countdown = 2
    k = k+1
    counter = 0
    turn = turn +1

    if key=='space' and colord[k]==colors[k] and counter>0 then
      taverage = taverage+counter
      if min1<counter  then min1 = counter end
      if counter<max1 then flag = false max1 = counter end
  
    elseif key == 'lshift'  and colord[k]~=colors[k] then
      taverage = taverage+counter
      if min1<counter then min1 = counter end
      if counter<max1 then flag = false max1 = counter end
    end
  end
end
