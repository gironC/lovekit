local Title = {}

local hexColors = require('lovekit.modules.hexcolors')

function Title:enter()
  --enter code
end

function Title:leave()
  --leave code
end

function Title:update(dt)
  --update code
end

function Title:draw()
  --draw code
  love.graphics.setColor(hexColors.hexColor("#FF0000"))
  love.graphics.print('title scene')
end

return Title
