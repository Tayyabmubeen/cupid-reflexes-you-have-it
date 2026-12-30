local r1 = {}

function r1.draw()
  love.graphics.setBackgroundColor(0,0,0,.1)
  love.graphics.setColor(1,1,1)
  love.graphics.print("You have not qualified for Round 2",50,40,0,1.5,1.5)
  love.graphics.print("To Play again press 'Enter'",100,100,0,1.5,3)
  love.graphics.print("Your quickest reaction was "..max1,50,250,0,1.3)
  love.graphics.print("Your slowest reaction was "..min1,130,300,0,1)
  love.graphics.print(average1,300,500)
end

return r1
