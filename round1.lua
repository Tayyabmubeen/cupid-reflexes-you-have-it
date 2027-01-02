local r1 = {}

function r1.draw()
  love.graphics.setBackgroundColor(0,0,0,.1)
  love.graphics.setColor(1,1,1)
  love.graphics.print("To continue for Round 2",50,40,0,1.5,1.5)
  love.graphics.print("press 'Right Shift'",100,100,0,1.5,2.5)
  love.graphics.print("Your quickest reaction was "..max1,50,250,0,1.3)
  love.graphics.print("Your slowest reaction was "..min1,130,300,0,1.3)
  love.graphics.setColor(0,1,0)
  love.graphics.print("With average reaction time",150,350,0,1.5,1.3)
  love.graphics.setColor(1,1,1)
  love.graphics.print(taverage/(turn-1),200,400,0,1.6,2)
end

return r1

