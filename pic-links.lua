-- Data & Materials list: make each project's image a link to the same page
-- as the project's heading link. Runs on every .project-row div.
function Div(el)
  if not el.classes:includes('project-row') then return nil end
  local target
  el:walk{ Header = function(h)
    h:walk{ Link = function(l) if not target then target = l.target end end }
  end }
  if not target then return nil end
  return el:walk{ Div = function(d)
    if d.classes:includes('pic') then
      return d:walk{ Image = function(img) return pandoc.Link({img}, target) end }
    end
  end }
end
