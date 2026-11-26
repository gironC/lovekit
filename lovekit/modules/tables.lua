local Tables = {}

function Tables.findValue(items, value, order)
  --order 'a' asc 'd' desc
  local index = 0
  if order == 'a' then
    for a = 1, #items do
      if items[a] == value then
        index = a
        return index
      end
    end
  else
    for a = #items, 1, -1 do
      if items[a] == value then
        index = a
        return index
      end
    end
  end
  return index
end

function Tables.findObjectValue(items, prop, value, order)
  --order 'a' asc 'd' desc
  local index = 0
  if order == 'a' then
    for a = 1, #items do
      if items[a][prop] == value then
        index = a
        return index
      end
    end
  else
    for a = #items, 1, -1 do
      if items[a][prop] == value then
        index = a
        return index
      end
    end
  end
  return index
end

return Tables
