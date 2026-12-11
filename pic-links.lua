-- Make images links, so a picture goes where its title goes.
-- 1. Data & Materials list: in each .project-row, the image links to the
--    heading's link.
-- 2. Home page cards: in .routes, each card's image links to its heading's link.
-- 3. Any div with a link="..." attribute (e.g. the home photo): its images
--    link there.

local function heading_target(el)
  local target
  el:walk{ Header = function(h)
    h:walk{ Link = function(l) if not target then target = l.target end end }
  end }
  return target
end

local function link_images(el, target)
  return el:walk{ Image = function(img) return pandoc.Link({img}, target) end }
end

function Div(el)
  if el.attributes['link'] then
    local t = el.attributes['link']
    el.attributes['link'] = nil
    return link_images(el, t)
  end
  if el.classes:includes('project-row') then
    local t = heading_target(el)
    if not t then return nil end
    return el:walk{ Div = function(d)
      if d.classes:includes('pic') then return link_images(d, t) end
    end }
  end
  if el.classes:includes('routes') then
    for i, card in ipairs(el.content) do
      if card.t == 'Div' then
        local t = heading_target(card)
        if t then el.content[i] = link_images(card, t) end
      end
    end
    return el
  end
end
