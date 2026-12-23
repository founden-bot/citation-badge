-- A researcher's citation figures on their own page, kept current by itself.
--   {{< citation-figure 0000-0003-2925-5413 >}}                     a line in the page's own type
--   {{< citation-figure 0000-0003-2925-5413 show="citations,h" >}}  which figures, in this order
--   {{< citation-figure 0000-0003-2925-5413 value="citations" >}}   one number, for a sentence of your own
--   {{< citation-figure 0000-0003-2925-5413 as="card" >}}           a small image card
-- Outside HTML (PDF, Word) it is a plain link to the same record.

local HOST = "https://frontierresearch.co"
local script_added = false

local function text(v)
  return v and pandoc.utils.stringify(v) or ""
end

-- Only what an address can carry: letters, digits, commas.
local function words(v)
  return (text(v):gsub("[^%w,]", ""))
end

return {
  ["citation-figure"] = function(args, kwargs)
    local orcid = text(args[1]):upper()
    if not orcid:match("^%d%d%d%d%-%d%d%d%d%-%d%d%d%d%-%d%d%d[%dX]$") then
      quarto.log.warning("citation-figure needs an ORCID iD, such as 0000-0003-2925-5413; it was given '" .. orcid .. "'")
      return pandoc.Null()
    end
    local show, list, value, as = words(kwargs["show"]), words(kwargs["list"]), words(kwargs["value"]), words(kwargs["as"])
    local query = {}
    if list ~= "" then query[#query + 1] = "list=" .. list end
    if show ~= "" then query[#query + 1] = "show=" .. show end
    local suffix = #query > 0 and "?" .. table.concat(query, "&") or ""
    local record = HOST .. "/record/" .. orcid .. suffix

    if not quarto.doc.is_format("html") then
      return pandoc.Link(value ~= "" and "(number on this record)" or "Citation record", record)
    end
    if as == "card" then
      return pandoc.Link({ pandoc.Image("Citation record", HOST .. "/api/figure/" .. orcid .. ".svg" .. suffix) }, record)
    end
    if not script_added then
      quarto.doc.include_text("after-body", '<script async src="' .. HOST .. '/figure.js"></script>')
      script_added = true
    end
    local attributes = { ["data-frontier"] = orcid }
    if list ~= "" then attributes["data-list"] = list end
    if value ~= "" then
      attributes["data-value"] = value
      return pandoc.Span({}, pandoc.Attr("", {}, attributes))
    end
    if show ~= "" then attributes["data-show"] = show end
    return pandoc.Link("Citation record", record, "", pandoc.Attr("", {}, attributes))
  end,
}
