local es = {}

function es.draw()
  love.graphics.setBackgroundColor(0,0,0,1)
  love.graphics.setColor(1,1,1)
  love.graphics.print("Your fastest reaction time for Round 2 was",50,70,0,1.2,1.7)
  love.graphics.print(min2,250,130,0,1.3,1.7)
  love.graphics.print("And slowest reaction time was ",100,200,0,1.4,1.6)
  love.graphics.print(max2,250,260,0,1.3,1.7)
  love.graphics.print("With the Average of",180,310,0,1.3,1.7)
  love.graphics.print(taverage/(c),250,370,0,1.3,1.7)
  love.graphics.setColor(0,1,0)
  love.graphics.print("To Play Again press 'Enter'",150,450,0,1.4,1.2)
  love.graphics.setColor(1,1,1)
end

return es