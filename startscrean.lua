local ss = {}

function ss.draw()
  love.graphics.setFont(font)
  love.graphics.print("Press 'Enter' to Start the Game",50,100,0)
  love.graphics.setFont(tfont)
  love.graphics.print("Otherwise Leave is the best Option",90,150,0)
  love.graphics.printf("Press 'Space' as you will see the coloured screen",200,300,400,"center",0,1.1,1.4)

end

return ss
