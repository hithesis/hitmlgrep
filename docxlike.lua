--
-- This is file `docxlike.lua',
-- generated with the docstrip utility.
--
-- The original source files were:
--
-- src/engines/docxlike-engines-luatex.dtx  (with options: `runtime-head')
-- src/core/docxlike-core-font-probe.dtx  (with options: `probe-lua')
-- src/w-rPr/docxlike-w-rPr-font-metrics.dtx  (with options: `metrics-lua,bundle')
-- src/w-r/docxlike-w-r-run.dtx  (with options: `run-lua,bundle')
-- src/w-p/docxlike-w-p-paragraph-layout.dtx  (with options: `line-context,bundle')
-- src/w-p/docxlike-w-p-line-breaking.dtx  (with options: `break-selection,bundle')
-- src/w-p/docxlike-w-p-line-box.dtx  (with options: `box-metrics,bundle')
-- src/m-oMath/docxlike-m-oMath-inline-math.dtx  (with options: `inline-math')
-- src/w-p/docxlike-w-p-line-box.dtx  (with options: `after-inline-math')
-- src/w-tbl/docxlike-w-tbl-table.dtx  (with options: `table-metrics')
-- src/w-p/docxlike-w-p-line-box.dtx  (with options: `after-table-metrics')
-- src/w-p/docxlike-w-p-justification.dtx  (with options: `justification,bundle')
-- src/w-p/docxlike-w-p-paragraph-layout.dtx  (with options: `render,bundle')
-- src/w-sectPr/docxlike-w-sectPr-document-grid.dtx  (with options: `grid-layout,bundle')
-- src/w-p/docxlike-w-p-paragraph-layout.dtx  (with options: `line-shading,bundle')
-- src/w-drawing/docxlike-w-drawing-wrap-text.dtx  (with options: `wrap,bundle')
-- src/w-p/docxlike-w-p-paragraph-pagination.dtx  (with options: `boundaries,bundle')
-- src/w-footnotes/docxlike-w-footnotes-footnote-pagination.dtx  (with options: `note-pagination,bundle')
-- src/w-p/docxlike-w-p-paragraph-layout.dtx  (with options: `paragraph-filter,bundle')
-- src/w-p/docxlike-w-p-line-box.dtx  (with options: `box-properties,bundle')
-- src/w-p/docxlike-w-p-paragraph-pagination.dtx  (with options: `page-fit,bundle')
-- src/engines/docxlike-engines-luatex.dtx  (with options: `callbacks,bundle')
-- src/engines/docxlike-engines-luatex.dtx  (with options: `ltj-lua')
-- src/w-r/docxlike-w-r-text.dtx  (with options: `text-lua')
-- src/w-tbl/docxlike-w-tbl-auto-fit.dtx  (with options: `box-width')
-- src/w-r/docxlike-w-r-text.dtx  (with options: `after-box-width')
-- src/engines/docxlike-engines-luatex.dtx  (with options: `runtime-tail')
--
-- This is a generated file.
--
-- Copyright (C) 2026 Andrew Junhao Wu <andrew.junhao.wu@gmail.com>
-- LPPL maintenance status: maintained. Current Maintainer: Andrew Junhao Wu.
-- Source: https://github.com/hithesis/docxlike
-- The work includes docxlike.ins, the sources under src/ and the
-- generated runtime files docxlike.sty and docxlike.lua.
--
-- This file may be distributed and/or modified under the
-- conditions of the LaTeX Project Public License, either version 1.3c
-- of this license or (at your option) any later version.
-- The latest version of this license is in:
--
-- https://www.latex-project.org/lppl.txt
--
-- docxlike-runtime-bundle: 1
-- Only an explicit texlua invocation prepares metrics. Loading this file
-- from LuaLaTeX must never scan the project or start another process.
if status and status.luatex_engine and not tex.jobname and arg and arg[0]
    and debug and debug.getinfo and debug.getinfo(1,'S').source=='@'..arg[0] then
  local function read(path)
    local f=assert(io.open(path,'rb'))
    local data=assert(f:read('*a')); f:close(); return data
  end
  local function write(path,data)
    local f=assert(io.open(path,'wb')); assert(f:write(data)); assert(f:close())
  end
  local function exists(path) return lfs.attributes(path,'mode')=='file' end
  -- Preserve tabular digit advances before ttf2tfm truncates them to 1/1000 em.
  local function digit_width(file)
    local face=fontloader.open(file)
    if not face then return 0 end
    local digits={}
    for i=0,face.glyphcnt-1 do
      local g=face.glyphs[i]
      if g and g.unicode and g.unicode>=48 and g.unicode<=57 then
        digits[g.unicode]=g.width
      end
    end
    local units=face.units_per_em
    fontloader.close(face)
    if not digits[48] or not units or units<=0 then return 0 end
    for i=49,57 do if digits[i]~=digits[48] then return 0 end end
    return math.floor(digits[48]*1048576/units+.5)
  end
  local function cached(prefix,slot)
    local index=prefix..'.'..slot
    if not exists(index) then return false end
    local planes=read(index):gsub('%s+$','')
    if planes=='' then return false end
    for plane in (planes..','):gmatch('(.-),') do
      if not plane:match('^%x%x$') or not exists(prefix..plane..'.tfm') then return false end
    end
    return true
  end
  local seen={}
  local function prepare(path,slot)
    local data=read(path)
    assert(data:sub(1,4)=='ttcf' or data:sub(1,4)=='\0\1\0\0','Expected TrueType: '..path)
    local prefix='dl'..md5.sumhexa(data):lower()
    local key=prefix..(slot or '')
    if seen[key] then return end
    seen[key]=true
    local manifest=prefix..'.planes'
    local slots=slot or exists(manifest) and read(manifest) or ''
    local ready=false
    for s in slots:gmatch('%S+') do
      ready=(s=='latin' or s=='cjk') and cached(prefix,s)
      if not ready then break end
    end
    if ready and slots:find('latin') and not exists(prefix..'.digits') then
      write(prefix..'.digits',tostring(data:sub(1,4)=='ttcf' and 0 or digit_width(path))..'\n')
    end
    if ready then print('cached '..path); return end
    local cwd=lfs.currentdir()
    local absolute=path:match('^/') or path:match('^%a:[/\\]')
    local file=absolute and path or cwd..'/'..path
    local temp=prefix..'.tmp'
    assert(lfs.mkdir(temp))
    local ok,err=pcall(function()
      assert(lfs.chdir(temp))
      local code=os.spawn({'ttf2tfm',file,'-q',prefix..'@Unicode@'})
      assert(lfs.chdir(cwd)); assert(code==0,'ttf2tfm failed for '..path)
      local planes={latin={},cjk={}}
      local han=false
      for name in lfs.dir(temp) do
        local p=name:match('^'..prefix..'(%x%x)%.tfm$')
        if p=='00' then planes.latin[1]=p
        elseif p and (p=='20' or p=='25' or p=='30' or p=='ff' or p>='4e' and p<='9f') then
          if p=='30' or p>='4e' and p<='9f' then han=true end
          table.insert(planes.cjk,p)
        end
      end
      local generated={}
      for _,s in ipairs({'latin','cjk'}) do
        local list=planes[s]
        if #list>0 and (slot==s or not slot and (s=='latin' or han)) then
          table.sort(list)
          for _,p in ipairs(list) do
            local name=prefix..p..'.tfm'
            assert(os.rename(temp..'/'..name,name))
          end
          if s=='latin' then
            write(prefix..'.digits',tostring(data:sub(1,4)=='ttcf' and 0 or digit_width(file))..'\n')
          end
          write(prefix..'.'..s,table.concat(list,',')..'\n')
          generated[#generated+1]=s
        end
      end
      assert(#generated>0,'No usable character planes: '..path)
      if not slot then write(manifest,table.concat(generated,' ')..'\n') end
    end)
    assert(lfs.chdir(cwd))
    for name in lfs.dir(temp) do
      if name:match('^'..prefix..'%x+%.tfm$') then os.remove(temp..'/'..name) end
    end
    assert(lfs.rmdir(temp)); assert(ok,err)
  end
  local build,slot
  if arg[1]=='--build' then
    assert(#arg==2 and arg[2]:match('%.tex$'),'Usage: texlua docxlike.lua --build main.tex')
    local dir,name=arg[2]:match('^(.*[/\\])([^/\\]+)$')
    if dir then assert(lfs.chdir(dir)) end
    build=name or arg[2]
    assert(exists(build),'Missing document: '..build)
  elseif arg[1]~='--prepare' then
    if arg[1]~='--latin' and arg[1]~='--cjk' then
      print('texlua docxlike.lua --prepare | --build main.tex | --latin FILE... | --cjk FILE...')
      return
    end
    for _,a in ipairs(arg) do
      if a=='--latin' or a=='--cjk' then slot=a:sub(3)
      else prepare(a,slot) end
    end
    return
  end
  for _,dir in ipairs({'.','fonts','Fonts'}) do
    if lfs.attributes(dir,'mode')=='directory' then
      for name in lfs.dir(dir) do
        local path=dir..'/'..name
        if name:lower():match('%.tt[fc]$') and exists(path) then prepare(path) end
      end
    end
  end
  if build then
    local text=read(build):gsub('%%[^\n]*','')
    for kind,path in text:gmatch('(%a+)%-text%-font%s*=%s*{?%s*([%w_./%-]+%.[tT][tT][fFcC])%s*[,}]') do
      if (kind=='latin' or kind=='cjk') and exists(path) then prepare(path) end
    end
    os.exit(os.spawn({'pdflatex','-no-shell-escape','-recorder','-halt-on-error','-interaction=nonstopmode','./'..build}) or 1)
  end
  return
end
local factories, loaded = {}, {}
factories.probe = function()
  local names = {}
  local function indexed(name)
    if names[name] then return true end
    local d = fonts and fonts.definers
    if not (d and d.analyze and d.resolve) then return false end
    local ok, spec = pcall(d.analyze,'name:'..name,655360)
    if not (ok and spec) then return false end
    ok, spec = pcall(d.resolve,spec)
    if not ok then return false end
    if not (spec and spec.resolved and spec.resolved ~= '') then return false end
    names[name] = {path=spec.resolved, index=(tonumber(spec.sub) or 1)-1}
    return true
  end
  -- luaotfload numbers collection faces from one; HarfBuzz starts at zero.
  local faces = {}
  local function lookup(name,index,code)
    local hb = luaotfload and luaotfload.harfbuzz
    if not hb or code < 0 or code > 0x10ffff or (code >= 0xd800 and code <= 0xdfff) then return false end
    if index == nil then
      if not indexed(name) then return false end
      name,index = names[name].path,names[name].index
    end
    if index < 0 or index > 65535 then return false end
    local key = index..':'..name
    local instance = faces[key]
    if not instance then
      local path = name
      if not lfs.isfile(path) then
        path = kpse.find_file(name,'opentype fonts') or kpse.find_file(name,'truetype fonts')
      end
      if not path or not lfs.isfile(path) then return false end
      -- HarfBuzz accepts nonzero indices on standalone sfnt files.
      if index > 0 then
        local file = io.open(path,'rb')
        if not file then return false end
        local header = file:read(12)
        file:close()
        if not header or #header < 12 or header:sub(1,4) ~= 'ttcf'
            or index >= string.unpack('>I4',header,9) then return false end
      end
      local face = hb.Face.new(path,index)
      if not face or face:get_glyph_count() == 0 then return false end
      instance = hb.Font.new(face)
      faces[key] = instance
    end
    local glyph = instance:get_nominal_glyph(code)
    return glyph and glyph > 0
  end
  local function covers(...)
    local ok, result = pcall(lookup,...)
    return ok and result
  end
  local probes, features = {}, {}
  local function eligible(options)
    if not (fontspec and fontspec.module and fontspec.module.version == '2.9h') then return false end
    for _,word in ipairs({'Match','OpticalSize','SizeFeatures','Variation','Axis','Instance','Renderer'}) do
      if options:find(word,1,true) then return false end
    end
    return true
  end
  -- The native +2sp script probe resolves the current optical face first.
  -- A design size alone does not imply a distinct face at every size.
  local function face()
    local f = font.getfont(font.id('l__fontspec_test_font'))
    return f and f.shared and f.shared.rawdata
  end
  local function reuse(call)
    local group = probes[call]
    local id = group and group[face()]
    if not id then return false end
    return pcall(tex.definefont,'l_fontspec_font',id)
  end
  local function remember(call,id)
    if id <= 0 then return end
    local source = call:match('^"([^"]+):mode=node;[a-zA-Z=;]*"$')
    if not source or not (source:match('^name:[^:/]+$') or source:match('^kpse:[^:]+$')
        or source:match('^%b[]$') or source:match('^%b[]%(%d+%)$')) then return end
    local f = font.getfont(id)
    local raw = f and f.shared and f.shared.rawdata
    if not (raw and raw.resources and f.characters) then return end
    if raw.resources.variabledata or raw ~= face() then return end
    probes[call] = probes[call] or {}
    probes[call][raw] = id
    features[id] = features[id] or {}
  end
  -- Only memoize actual OpenType queries. Synthetic tags belong to fontspec.
  local function feature(method,cs,tag,lang,script)
    local id = font.id(cs)
    local cache = features[id]
    if method ~= 'check_ot_feat' or not cache or tag == '+trep' or tag == '+tlig' or tag == '+anum' then
      return fontspec[method](cs,tag,lang,script)
    end
    local k = script..'/'..lang..'/'..tag
    if cache[k] == nil then
      local ok, result = pcall(luaotfload.aux.provides_feature,id,script,lang,tag)
      if not ok then return fontspec[method](cs,tag,lang,script) end
      cache[k] = not not result
    end
    tex.sprint(luatexbase.registernumber('catcodetable@latex'),
      cache[k] and '\\FontspecSetCheckBoolTrue ' or '\\FontspecSetCheckBoolFalse ')
  end
  return {indexed=indexed,covers=covers,eligible=eligible,reuse=reuse,remember=remember,feature=feature}
end
factories.metrics = function()
-- Read line-height metrics from font files.
local M = {}

local function u16(s, p) local a, b = s:byte(p + 1, p + 2); return a * 256 + b end
local function i16(s, p) local v = u16(s, p); if v >= 32768 then v = v - 65536 end; return v end
local function u32(s, p) local a, b, c, d = s:byte(p + 1, p + 4); return ((a * 256 + b) * 256 + c) * 256 + d end
local function utf16be(s)
  local out, i = {}, 1
  while i + 1 <= #s do
    local c = s:byte(i) * 256 + s:byte(i + 1)
    i = i + 2
    if c >= 0xD800 and c <= 0xDBFF and i + 1 <= #s then
      local d = s:byte(i) * 256 + s:byte(i + 1)
      i = i + 2
      c = 0x10000 + (c - 0xD800) * 0x400 + (d - 0xDC00)
    end
    out[#out + 1] = utf8.char(c)
  end
  return table.concat(out)
end

local function read_names(data, off)
  local count, strs = u16(data, off + 2), u16(data, off + 4)
  local names, seen, fams, primary = {}, {}, {}, {}
  for i = 0, count - 1 do
    local r = off + 6 + i * 12
    local plat, enc, id, len, o = u16(data, r), u16(data, r + 2), u16(data, r + 6), u16(data, r + 8), u16(data, r + 10)
    if id == 1 or id == 4 or id == 6 or id == 16 then
      local raw = data:sub(off + strs + o + 1, off + strs + o + len)
      local s
      if plat == 3 or plat == 0 then s = utf16be(raw)
      elseif plat == 1 and enc == 0 then s = raw:gsub('[\128-\255]', '') end
      if s and s ~= '' then
        if not seen[s] then seen[s] = true; names[#names + 1] = s end
        if id == 1 or id == 16 then fams[s] = true end
        if id ~= 16 then primary[s] = true end
      end
    end
  end
  return names, fams, primary
end
local function read_at(file, offset, length)
  assert(file:seek('set',offset))
  local data=assert(file:read(length))
  assert(#data==length)
  return data
end

local function read_face(file, base, limit)
  local n = u16(read_at(file,base,6),4)
  local directory = read_at(file,base+12,n*16)
  local tab = {}
  -- TTC offsets are absolute. Skip outline and bitmap tables; even a single
  -- CJK face can otherwise require a second full copy of the font in Lua.
  local needed = {head=20,hhea=10,['OS/2']=82,name=true,VDMX=true,post=12}
  local chunks,offset={},0
  for i = 0, n - 1 do
    local r = i*16
    local tag=directory:sub(r+1,r+4)
    if needed[tag] then
      local start,length=u32(directory,r+8),u32(directory,r+12)
      assert(start+length<=limit)
      if needed[tag]~=true then length=math.min(length,needed[tag]) end
      tab[tag]=offset
      chunks[#chunks+1]=read_at(file,start,length)
      offset=offset+length
    elseif tag=='glyf' or tag=='MATH' then tab[tag]=true end
  end
  local data=table.concat(chunks)
  local head, hhea, os2, name = tab['head'], tab['hhea'], tab['OS/2'], tab['name']
  if not (head and hhea and os2) then return nil end
  local ver = u16(data, os2)
  local fs = u16(data, os2 + 62)
  local cp1 = ver >= 1 and u32(data, os2 + 78) or 0
  local f = {
    units = u16(data, head + 18),
    win = { u16(data, os2 + 74), u16(data, os2 + 76) },
    hhea = { i16(data, hhea + 4), -i16(data, hhea + 6), i16(data, hhea + 8) },
    typo = { i16(data, os2 + 68), -i16(data, os2 + 70), i16(data, os2 + 72) },
    use_typo = tab['glyf'] ~= nil and ver >= 4 and (fs // 128) % 2 == 1,
    class = ((cp1 // 131072) % 32 ~= 0) and 'cjk' or 'latin',
    italic = fs % 2 == 1,
    bold = (fs // 32) % 2 == 1,
    weight = u16(data, os2 + 4),
    avg = i16(data, os2 + 2),
    math = tab['MATH'] ~= nil,
    script = { sub_size = i16(data, os2 + 12), sub_y = i16(data, os2 + 16),
               sup_size = i16(data, os2 + 20), sup_y = i16(data, os2 + 24) },
    strikeout = { size = i16(data, os2 + 26), y = i16(data, os2 + 28) },
  }
  -- VDMX: GDI only uses the group with bCharSet 1 and a 1:1 ratio
  local vdmx = tab['VDMX']
  if vdmx then
    local nratios = u16(data, vdmx + 4)
    for i = 0, nratios - 1 do
      local r = vdmx + 6 + i * 4
      local cs, xr, y0, y1 = data:byte(r + 1, r + 4)
      if cs == 1 and (xr == 0 or (xr == 1 and y0 <= 1 and 1 <= y1)) then
        local g = vdmx + u16(data, vdmx + 6 + nratios * 4 + i * 2)
        local rows = {}
        for j = 0, u16(data, g) - 1 do
          local e = g + 4 + j * 6
          rows[u16(data, e)] = { i16(data, e + 2), -i16(data, e + 4) }
        end
        f.vdmx = rows
        break
      end
    end
  end
  local post = tab['post']
  if post then f.underline = { i16(data, post + 8), i16(data, post + 10) } end
  if name then f.names, f.families, f.primary = read_names(data, name)
  else f.names, f.families, f.primary = {}, {}, {} end
  return f
end

local function read_faces(fh)
  local limit=assert(fh:seek('end'))
  local data=read_at(fh,0,12)
  local faces = {}
  if data:sub(1, 4) == 'ttcf' then
    local count=u32(data,8)
    assert(12+count*4<=limit)
    local offsets=read_at(fh,12,count*4)
    for i = 0, count - 1 do
      local ok, f = pcall(read_face, fh, u32(offsets, i * 4),limit)
      if ok and f then faces[#faces + 1] = f end
    end
  else
    local ok, f = pcall(read_face, fh, 0,limit)
    if ok and f then faces[1] = f end
  end
  return faces
end

function M.read_file(path)
  local fh=io.open(path,'rb')
  if not fh then return {} end
  local ok,faces=pcall(read_faces,fh)
  fh:close()
  return ok and faces or {}
end

-- Same metric rule as __docxlike_font_rule:n, for the face that set a glyph.
function M.factors(face)
  local a, d, gap
  if face.use_typo then
    a, d, gap = table.unpack(face.typo)
  else
    a, d = table.unpack(face.win)
    gap = math.max(0, face.hhea[3] - (a + d - face.hhea[1] - face.hhea[2]))
  end
  local total, ascent
  if face.class == 'cjk' then
    total = math.floor((a + d) * 1.3)
    ascent = a + (total - a - d) / 2
  else
    total, ascent = a + d + gap, a + gap
  end
  return { natural = total / face.units, ascent = ascent / face.units }
end

local font_factors, math_factors, font_faces, font_paths, file_faces = {}, {}, {}, {}, {}
local function face_for_font(id)
  if font_faces[id] ~= nil then return font_faces[id] or nil, font_paths[id] end
  local live = font and font.getfont and font.getfont(id)
  local properties = live and live.properties or {}
  local raw = live and live.shared and live.shared.rawdata
  local metadata = raw and raw.metadata or {}
  local path = live and (live.filename or properties.filename)
  if not path then font_faces[id] = false; return nil end
  -- luaotfload prefixes HarfBuzz file names with a renderer identifier.
  path = path:gsub('^harfloaded:', '')
  local faces = file_faces[path]
  if not faces then faces = M.read_file(path); file_faces[path] = faces end
  local names = {}
  for _, name in ipairs({live.psname or '', live.fullname or '', properties.fontname or '',
                         metadata.fontname or '', metadata.fullname or '', live.name or ''}) do
    if name ~= '' then names[M.key(name)] = true end
  end
  local pick
  for _, face in ipairs(faces) do
    for _, name in ipairs(face.names) do
      if names[M.key(name)] then pick = face; break end
    end
    if pick then break end
  end
  if not pick and #faces == 1 then pick = faces[1] end
  font_faces[id] = pick or false
  font_paths[id] = path
  return pick, path
end
-- A font that stands in for another one has the line height of that one. The font feature docxmetrics names
-- the record.
M.targets = {}
function M.target_register(natural, ascent)
  for i, t in ipairs(M.targets) do
    if t.natural == natural and t.ascent == ascent then return i end
  end
  M.targets[#M.targets + 1] = { natural = natural, ascent = ascent }
  return #M.targets
end
function M.for_font(id)
  if font_factors[id] ~= nil then return font_factors[id] or nil end
  local live = font.getfont(id)
  local target = live and live.properties and M.targets[live.properties.docxlike_metrics]
  if target then font_factors[id] = target; return target end
  local pick, path = face_for_font(id)
  if not pick then font_factors[id] = false; return nil end
  local factors = M.factors(pick)
  factors.filename, factors.names = path, pick.names
  font_factors[id] = factors
  return factors
end
function M.win(id)
  local face = face_for_font(id)
  if not face or not face.win then return nil end
  return face.win[1] / face.units, face.win[2] / face.units
end
function M.for_math_font(id)
  if math_factors[id] ~= nil then return math_factors[id] or nil end
  local face = face_for_font(id)
  if not face or not face.math then math_factors[id] = false; return nil end
  local a, d, gap = table.unpack(face.typo)
  if a <= 0 or d < 0 then math_factors[id] = false; return nil end
  gap = math.max(0, gap)
  local factors = { natural = (a + d + gap) / face.units,
                    ascent = (a + gap) / face.units }
  math_factors[id] = factors
  return factors
end

-- Tests: m-nary/limits/free-limits
-- The backend clamps negative glyph depths. A display operator is centred
-- on the math axis, so half of the clipped bearing belongs to each side.
-- Inspect the actual variant in the symbol-only probe, not its base code.
function M.math_operator_bearing(box)
  local function unique_glyph(head)
    local found
    for n in node.traverse(head) do
      local g
      if n.id==node.id('glyph') then g=n
      elseif n.id==node.id('hlist') or n.id==node.id('vlist') then g=unique_glyph(n.head) end
      if g then
        if found then return nil end
        found=g
      end
    end
    return found
  end
  local g=unique_glyph(tex.box[box].head)
  if not g or g.depth~=0 then return 0 end
  local f=font.getfont(g.font)
  local ch=f and f.descriptions and f.descriptions[g.char]
  local bb=ch and ch.boundingbox
  if not bb or not f.units_per_em or f.units_per_em<=0 then return 0 end
  return math.floor(math.max(0,bb[2])*f.size/(2*f.units_per_em)+.5)
end

-- Superscript and subscript size and offset as in Windows Word: OS/2 values rounded to half points; when they
-- are unreasonable, 0.6 of the size and offsets of 0.4 and 0.2. Latin fonts stay within the line's ascent/descent.
local function half(x) return math.floor(2 * x + 0.5) / 2 end
local function gdi_px(face, ppem)
  local u, row = face.units, face.vdmx and ppem < 255 and face.vdmx[ppem]
  local a = row and row[1] or math.floor(face.win[1] * ppem / u + 0.5)
  local d = row and row[2] or math.floor(face.win[2] * ppem / u + 0.5)
  local gap = math.max(0, face.hhea[3] - (face.win[1] + face.win[2] - face.hhea[1] - face.hhea[2]))
  return a, d, math.floor(gap * ppem / u + 0.5)
end
local function east_px(face, ppem)
  local a = math.floor(face.win[1] * ppem / face.units + 0.5)
  local d = math.floor(face.win[2] * ppem / face.units + 0.5)
  local extra = math.floor((math.floor((a + d) * 1.3) - a - d) / 2 + 0.5)
  return a + extra, d + extra
end
function M.avg_width(id)
  local face = id and face_for_font(id)
  if not face or not face.avg or face.avg <= 0 then return nil end
  return face.avg / face.units
end
-- Word draws a footnote separator mark like a strikeout of the separator paragraph's font: returns the
-- thickness and the height of its top above the baseline, in sp for a font of size base sp. Integer
-- division, so that the strikeout table computed in TeX gives the same sp at every size.
function M.strikeout(id, base)
  local face = id and face_for_font(id)
  if not face or not face.strikeout or face.strikeout.size <= 0 then return nil end
  base = math.floor(base)
  return face.strikeout.size * base // face.units, face.strikeout.y * base // face.units
end
function M.script(id, kind, base)
  local face = face_for_font(id)
  if not face or not face.script or not base or base <= 0 then return "" end
  local u, s = face.units, face.script
  local sup = kind == "superscript"
  local east = face.class == 'cjk'
  local y_sup = s.sup_y / u
  local fallback = s.sup_size / u < 0.2 or y_sup <= 0 or y_sup >= face.win[1] / u
    or 4 * math.floor(2 * base * y_sup + 0.5) + 4 <= 2 * base
  local size, offset
  if fallback then
    size, offset = half(0.6 * base), half((sup and 0.4 or 0.2) * base)
  else
    size = half((sup and s.sup_size or s.sub_size) / u * base)
    offset = half(math.abs(sup and s.sup_y or s.sub_y) / u * base)
  end
  local p1, p2 = math.floor(base * 600 / 72 + 0.5), math.floor(size * 600 / 72 + 0.5)
  if not east then
    local a1, d1, g1 = gdi_px(face, p1)
    local a2, d2 = gdi_px(face, p2)
    offset = math.min(offset, sup and half(half((a1 + g1) * 72 / 600) - a2 * 72 / 600)
      or half(half(d1 * 72 / 600) - d2 * 72 / 600))
  elseif fallback and not sup then
    local _, d1 = east_px(face, p1)
    local _, d2 = east_px(face, p2)
    offset = math.min(offset, half(half(d1 * 72 / 600) - d2 * 72 / 600))
  end
  return string.format("%.4f,%.4f", size, sup and offset or -offset)
end

-- Tests: w-rPr/font-metrics/registered-alias
-- A registered selector may have an arbitrary document-local name.
-- lookup_font_file can rebuild the system index on a miss. Probe the
-- existing index first, leaving file precedence to the normal resolver.
local function file_candidate(names, name, registered)
  if not registered or not names.lookup_fullpath or name:find('[/\\.]') or lfs.isfile(name) then return true end
  for _, ext in ipairs({'otf','ttf','ttc','otc'}) do
    local ok, path = pcall(names.lookup_fullpath, name, ext)
    if not ok or path and path ~= '' then return true end
  end
  return false
end
-- comma-separated: spaces set by token.set_macro are not TeX spaces
function M.live(name, registered)
  local key, pick = M.key(name), nil
  local function choose(path, exact)
    if not path or not lfs.isfile(path) then return end
    local faces = file_faces[path]
    if not faces then faces = M.read_file(path); file_faces[path] = faces end
    for _, face in ipairs(faces) do
      local matches = false
      for _, nm in ipairs(face.names) do if M.key(nm) == key then matches = true; break end end
      if matches then
        local rank = (face.italic and 10000 or 0) + (face.bold and 1000 or 0) + math.abs((face.weight or 400)-400)
        if not pick or rank < pick.rank then pick = {face=face,rank=rank} end
      end
    end
    if not exact and not pick and faces[1] then pick = {face=faces[1],rank=100000} end
  end
  if font and font.each then
    local seen = {}
    for _, loaded in font.each() do
      local path = loaded.filename or (loaded.properties and loaded.properties.filename)
      if path and not seen[path] then seen[path]=true; choose(path,true) end
    end
  end
  if not pick then
    local names = fonts and fonts.names
    if names and names.lookup_font_file and file_candidate(names, name, registered) then
      local okp, path = pcall(names.lookup_font_file,name)
      if okp then choose(path,false) end
    end
  end
  if not pick then return "" end
  pick = pick.face
  return table.concat({ pick.units, pick.win[1], pick.win[2], pick.hhea[1], pick.hhea[2],
    pick.hhea[3], pick.typo[1], pick.typo[2], pick.typo[3],
    pick.use_typo and "true" or "false", pick.class }, ",")
end

-- The Symbol font keeps its glyphs at U+F020-U+F0FF; Word maps them to the characters they show in the PDF
-- text. Adobe's Symbol encoding, from the glyph names of the font (radical and bracket pieces have none).
local symbol_unicode = {
  [0x20]=0x0020, [0x21]=0x0021, [0x22]=0x2200, [0x23]=0x0023, [0x24]=0x2203, [0x25]=0x0025, [0x26]=0x0026, [0x27]=0x220B,
  [0x28]=0x0028, [0x29]=0x0029, [0x2A]=0x2217, [0x2B]=0x002B, [0x2C]=0x002C, [0x2D]=0x2212, [0x2E]=0x002E, [0x2F]=0x002F,
  [0x30]=0x0030, [0x31]=0x0031, [0x32]=0x0032, [0x33]=0x0033, [0x34]=0x0034, [0x35]=0x0035, [0x36]=0x0036, [0x37]=0x0037,
  [0x38]=0x0038, [0x39]=0x0039, [0x3A]=0x003A, [0x3B]=0x003B, [0x3C]=0x003C, [0x3D]=0x003D, [0x3E]=0x003E, [0x3F]=0x003F,
  [0x40]=0x2245, [0x41]=0x0391, [0x42]=0x0392, [0x43]=0x03A7, [0x44]=0x2206, [0x45]=0x0395, [0x46]=0x03A6, [0x47]=0x0393,
  [0x48]=0x0397, [0x49]=0x0399, [0x4A]=0x03D1, [0x4B]=0x039A, [0x4C]=0x039B, [0x4D]=0x039C, [0x4E]=0x039D, [0x4F]=0x039F,
  [0x50]=0x03A0, [0x51]=0x0398, [0x52]=0x03A1, [0x53]=0x03A3, [0x54]=0x03A4, [0x55]=0x03A5, [0x56]=0x03C2, [0x57]=0x2126,
  [0x58]=0x039E, [0x59]=0x03A8, [0x5A]=0x0396, [0x5B]=0x005B, [0x5C]=0x2234, [0x5D]=0x005D, [0x5E]=0x22A5, [0x5F]=0x005F,
  [0x61]=0x03B1, [0x62]=0x03B2, [0x63]=0x03C7, [0x64]=0x03B4, [0x65]=0x03B5, [0x66]=0x03C6, [0x67]=0x03B3, [0x68]=0x03B7,
  [0x69]=0x03B9, [0x6A]=0x03D5, [0x6B]=0x03BA, [0x6C]=0x03BB, [0x6D]=0x00B5, [0x6E]=0x03BD, [0x6F]=0x03BF, [0x70]=0x03C0,
  [0x71]=0x03B8, [0x72]=0x03C1, [0x73]=0x03C3, [0x74]=0x03C4, [0x75]=0x03C5, [0x76]=0x03D6, [0x77]=0x03C9, [0x78]=0x03BE,
  [0x79]=0x03C8, [0x7A]=0x03B6, [0x7B]=0x007B, [0x7C]=0x007C, [0x7D]=0x007D, [0x7E]=0x223C, [0xA1]=0x03D2, [0xA2]=0x2032,
  [0xA3]=0x2264, [0xA4]=0x2044, [0xA5]=0x221E, [0xA6]=0x0192, [0xA7]=0x2663, [0xA8]=0x2666, [0xA9]=0x2665, [0xAA]=0x2660,
  [0xAB]=0x2194, [0xAC]=0x2190, [0xAD]=0x2191, [0xAE]=0x2192, [0xAF]=0x2193, [0xB0]=0x00B0, [0xB1]=0x00B1, [0xB2]=0x2033,
  [0xB3]=0x2265, [0xB4]=0x00D7, [0xB5]=0x221D, [0xB6]=0x2202, [0xB7]=0x2022, [0xB8]=0x00F7, [0xB9]=0x2260, [0xBA]=0x2261,
  [0xBB]=0x2248, [0xBC]=0x2026, [0xBF]=0x21B5, [0xC0]=0x2135, [0xC1]=0x2111, [0xC2]=0x211C, [0xC3]=0x2118, [0xC4]=0x2297,
  [0xC5]=0x2295, [0xC6]=0x2205, [0xC7]=0x2229, [0xC8]=0x222A, [0xC9]=0x2283, [0xCA]=0x2287, [0xCB]=0x2284, [0xCC]=0x2282,
  [0xCD]=0x2286, [0xCE]=0x2208, [0xCF]=0x2209, [0xD0]=0x2220, [0xD1]=0x2207, [0xD5]=0x220F, [0xD6]=0x221A, [0xD7]=0x22C5,
  [0xD8]=0x00AC, [0xD9]=0x2227, [0xDA]=0x2228, [0xDB]=0x21D4, [0xDC]=0x21D0, [0xDD]=0x21D1, [0xDE]=0x21D2, [0xDF]=0x21D3,
  [0xE0]=0x25CA, [0xE1]=0x2329, [0xE5]=0x2211, [0xF1]=0x232A, [0xF2]=0x222B, [0xF3]=0x2320, [0xF5]=0x2321,
}
function M.symbol_tounicode(tfmdata)
  if type(tfmdata) ~= "table" or not tfmdata.characters then return end
  local name = ((tfmdata.psname or tfmdata.fontname or tfmdata.fullname or tfmdata.name or "") .. ""):lower()
  if not name:find("symbol", 1, true) then return end
  for code, u in pairs(symbol_unicode) do
    local ch = tfmdata.characters[0xF000 + code]
    if ch then ch.tounicode = string.format("%04X", u) end
  end
end
function M.key(s)
  return (s:gsub('[%s_%-]', ''):lower())
end
function M.entry(k, f, comment)
  return string.format(
    '\\docxlike_font_metrics_gset:nnnnnn { %s } { %d } { %d %d } { %d %d %d } { %d %d %d } { %s %s }%s',
    k, f.units, f.win[1], f.win[2], f.hhea[1], f.hhea[2], f.hhea[3],
    f.typo[1], f.typo[2], f.typo[3], f.use_typo and 'true' or 'false', f.class,
    comment and (' % ' .. comment) or '')
end
M.families = [[
SimSun; NSimSun; SimHei; KaiTi; FangSong; LiSu; YouYuan; KaiTi_GB2312; FangSong_GB2312;
Microsoft YaHei; Microsoft YaHei Light; Microsoft YaHei UI; DengXian; DengXian Light;
Microsoft JhengHei; PMingLiU; MingLiU; DFKai-SB;
STSong; STKaiti; STFangsong; STZhongsong; STXihei; STXinwei; STLiti; STXingkai; STHupo; STCaiyun;
FZShuTi; FZYaoTi;
Noto Sans SC; Noto Serif SC;
Yu Gothic; Yu Mincho; MS Gothic; MS PGothic; MS Mincho; MS PMincho; Meiryo; Malgun Gothic; Batang; Gulim; Dotum;
Times New Roman; Arial; Arial Narrow; Calibri; Calibri Light; Cambria; Aptos; Aptos Display; Aptos Narrow;
Georgia; Verdana; Tahoma; Segoe UI; Consolas; Courier New; Garamond; Palatino Linotype; Book Antiqua;
Bookman Old Style; Century; Century Gothic; Century Schoolbook; Corbel; Candara; Constantia;
FandolSong; FandolHei; FandolKai; FandolFang R;
Noto Serif CJK SC; Noto Sans CJK SC; Source Han Serif SC; Source Han Sans SC;
Adobe Song Std; Adobe Heiti Std; Adobe Kaiti Std; Adobe Fangsong Std; Adobe Ming Std;
FZShuSong-Z01; FZHei-B01; FZKai-Z03; FZFangSong-Z02; FZXiaoBiaoSong-B05; FZLiShu-S01;
HYShuSongErKW; HYZhongHeiKW; HYKaiTiKW; HYFangSongS;
Songti SC; STHeiti; Heiti SC; Kaiti SC; PingFang SC; Yuanti SC; Baoli SC; Hiragino Sans GB; Libian SC; Xingkai SC;
Latin Modern Roman; Latin Modern Sans; Latin Modern Mono; LM Roman 10; LM Sans 10; LM Mono 10;
TeX Gyre Termes; TeX Gyre Heros; TeX Gyre Pagella; TeX Gyre Bonum; TeX Gyre Schola; TeX Gyre Cursor; TeX Gyre Adventor
]]

local function wanted()
  local w = {}
  for f in M.families:gmatch('[^;]+') do
    local k = M.key(f)
    if k ~= '' then w[k] = true end
  end
  return w
end

local function walk(path, out)
  local attr = lfs.attributes(path)
  if not attr then return end
  if attr.mode == 'directory' then
    local items = {}
    for e in lfs.dir(path) do
      if e ~= '.' and e ~= '..' then items[#items + 1] = e end
    end
    table.sort(items)
    for _, e in ipairs(items) do walk(path .. '/' .. e, out) end
  else
    local l = path:lower()
    if l:match('%.ttf$') or l:match('%.otf$') or l:match('%.ttc$') then out[#out + 1] = path end
  end
end

function M.table(out, sources)
  local want, entries = wanted(), {}
  for si, src in ipairs(sources) do
    local files = {}
    walk(src, files)
    for _, p in ipairs(files) do
      for fi, f in ipairs(M.read_file(p)) do
        local set, fams = {}, {}
        for nm in pairs(f.families) do
          local k = M.key(nm)
          if want[k] and not set[k] then set[k] = true; fams[#fams + 1] = k end
        end
        if #fams > 0 then
          table.sort(fams)
          entries[#entries + 1] = { src = si, italic = f.italic and 1 or 0, bold = f.bold and 1 or 0,
            dw = math.abs(f.weight - 400), path = p, idx = fi, f = f, fam = table.concat(fams, ',') }
        end
      end
    end
  end
  table.sort(entries, function(a, b)
    if a.src ~= b.src then return a.src < b.src end
    if a.italic ~= b.italic then return a.italic < b.italic end
    if a.bold ~= b.bold then return a.bold < b.bold end
    if a.dw ~= b.dw then return a.dw < b.dw end
    if a.path ~= b.path then return a.path < b.path end
    return a.idx < b.idx
  end)
  -- a name goes first to the face that has it as its own name: Arial Narrow's
  -- typographic family is also "Arial"
  local chosen, taken = {}, {}
  for _, e in ipairs(entries) do
    if not taken[e.fam] then taken[e.fam] = true; chosen[#chosen + 1] = e end
  end
  local tbl, keys = {}, {}
  for pass = 1, 2 do
    for _, e in ipairs(chosen) do
      for _, nm in ipairs(e.f.names) do
        local k = M.key(nm)
        if k ~= '' and not tbl[k] and (pass == 2 or e.f.primary[nm]) then
          tbl[k] = { f = e.f, name = nm, file = e.path:match('[^/]+$') }
          keys[#keys + 1] = k
        end
      end
    end
  end
  -- pdfTeX's Computer Modern has no OS/2 table; use LM Roman 10
  if tbl['lmroman10regular'] then
    for _, a in ipairs({ 'computermodern', 'cmr10', 'cmunrm' }) do
      if not tbl[a] then
        tbl[a] = { f = tbl['lmroman10regular'].f, name = 'Computer Modern (= LM Roman 10)',
                   file = tbl['lmroman10regular'].file }
        keys[#keys + 1] = a
      end
    end
  end
  table.sort(keys)
  local fh = assert(io.open(out, 'w'))
  fh:write('%% Font metrics: normalized name, units per em, Windows, hhea, typo, flags.\n')
  for _, k in ipairs(keys) do
    fh:write(M.entry(k, tbl[k].f, tbl[k].name .. ' | ' .. tbl[k].file), '\n')
  end
  local groups, order = {}, {}
  for _, k in ipairs(keys) do
    local f = tbl[k].f
    if not groups[f] then groups[f] = {}; order[#order + 1] = f end
    table.insert(groups[f], k)
  end
  fh:write('%% Equivalent names for the same font, one group per line.\n')
  local lines = {}
  for _, f in ipairs(order) do
    if #groups[f] > 1 then
      lines[#lines + 1] = '\\docxlike_font_names_gset:n { ' .. table.concat(groups[f], ' , ') .. ' }'
    end
  end
  table.sort(lines)
  for _, l in ipairs(lines) do fh:write(l, '\n') end
  fh:close()
  print(string.format('%d names -> %s', #keys, out))
end
local function script_record(f)
  local u, w, h, s = f.units, f.win, f.hhea, f.script
  local gap = math.max(0, h[3] - (w[1] + w[2] - h[1] - h[2]))
  local data = table.concat({ u, w[1], w[2], gap, s.sup_size, s.sup_y, s.sub_size, s.sub_y,
    f.class == 'cjk' and 1 or 0 }, ',')
  local rows, seen = {}, {}
  if f.vdmx and f.class ~= 'cjk' then
    for half = 1, 61 do
      local p = math.floor(half / 2 * 600 / 72 + 0.5)
      local row = p < 255 and not seen[p] and f.vdmx[p]
      seen[p] = true
      if row and (row[1] ~= math.floor(w[1] * p / u + 0.5) or row[2] ~= math.floor(w[2] * p / u + 0.5)) then
        rows[#rows + 1] = string.format('{%d}{{%d}{%d}}', p, row[1], row[2])
      end
    end
  end
  return data, table.concat(rows)
end

-- the faces of the wanted families in the sources, in the order that picks a family's regular face first
local function family_faces(sources)
  local want, faces = wanted(), {}
  for si, src in ipairs(sources) do
    local files = {}
    walk(src, files)
    for _, p in ipairs(files) do
      for fi, f in ipairs(M.read_file(p)) do
        -- the most specific of its family names: Arial Narrow's typographic family is also "Arial"
        local family
        for nm in pairs(f.families) do
          local k = M.key(nm)
          if want[k] and (not family or #k > #family or (#k == #family and k < family)) then family = k end
        end
        if family and f.script then
          faces[#faces + 1] = { src = si, italic = f.italic and 1 or 0, bold = f.bold and 1 or 0,
            dw = math.abs(f.weight - 400), path = p, idx = fi, f = f, family = family }
        end
      end
    end
  end
  table.sort(faces, function(a, b)
    if a.src ~= b.src then return a.src < b.src end
    if a.italic ~= b.italic then return a.italic < b.italic end
    if a.bold ~= b.bold then return a.bold < b.bold end
    if a.dw ~= b.dw then return a.dw < b.dw end
    if a.path ~= b.path then return a.path < b.path end
    return a.idx < b.idx
  end)
  return faces
end

function M.script_table(out, sources)
  local faces = family_faces(sources)
  local regular, order, taken = {}, {}, {}
  for _, e in ipairs(faces) do
    if not regular[e.family] then regular[e.family] = { e = e, keys = {} }; order[#order + 1] = e.family end
  end
  local function add(family, name)
    local k = M.key(name)
    if k ~= '' and not k:find('[\\{}%%#,]') and not taken[k] then
      taken[k] = true; table.insert(regular[family].keys, k)
    end
  end
  -- a name goes first to the face that has it as its own name, then to the typographic family
  for pass = 1, 2 do
    for _, e in ipairs(faces) do
      for _, nm in ipairs(e.f.names) do
        if pass == 2 or e.f.primary[nm] then add(e.family, nm) end
      end
    end
  end
  for _, e in ipairs(faces) do add(e.family, (e.path:match('[^/]+$'):gsub('%.%w+$', ''))) end
  table.sort(order)
  local fh = assert(io.open(out, 'w'))
  fh:write('%% Superscript metrics of the same fonts, read when a superscript is first set.\n')
  fh:write('%% Generated by tools/font-metrics.lua; regenerate via make font-metrics.\n')
  fh:write('%% Arguments: names of one family; unitsPerEm, usWinAscent, usWinDescent, GDI line gap,\n')
  fh:write('%% ySuperscriptYSize, ySuperscriptYOffset, ySubscriptYSize, ySubscriptYOffset, 1 for CJK;\n')
  fh:write('%% VDMX heights as {ppem}{{ascent}{descent}}.\n')
  fh:write('\\cs_new_protected:Npn \\__docxlike_script_load:\n  {\n')
  local count = 0
  for _, family in ipairs(order) do
    local r = regular[family]
    if #r.keys > 0 then
      local data, rows = script_record(r.e.f)
      table.sort(r.keys)
      fh:write(string.format('\\__docxlike_script_face:nnn{%s}{%s}{%s}\n', table.concat(r.keys, ','), data, rows))
      count = count + 1
    end
  end
  fh:write('\\cs_gset_eq:NN\\__docxlike_script_load:\\prg_do_nothing:\n  }\n')
  fh:close()
  print(string.format('%d families -> %s', count, out))
end
function M.strike_table(out, sources)
  local faces, taken, keys = family_faces(sources), {}, {}
  local function add(e, k)
    if k ~= '' and not k:find('[\\{}%%#,]') and not taken[k] then
      taken[k] = true; keys[e] = keys[e] or {}; table.insert(keys[e], k)
    end
  end
  for _, e in ipairs(faces) do
    for nm in pairs(e.f.primary) do add(e, M.key(nm)) end
  end
  for _, e in ipairs(faces) do
    local style = (e.bold == 1 and 'b' or '') .. (e.italic == 1 and 'i' or '')
    local names = {}
    for nm in pairs(e.f.families) do names[#names + 1] = M.key(nm) end
    table.sort(names)
    for _, k in ipairs(names) do add(e, style == '' and k or k .. '/' .. style) end
  end
  for _, e in ipairs(faces) do add(e, M.key((e.path:match('[^/]+$'):gsub('%.%w+$', '')))) end
  local records, order = {}, {}
  for _, e in ipairs(faces) do
    local s = e.f.strikeout
    if keys[e] and s.size > 0 then
      local data = string.format('%d,%d,%d', e.f.units, s.size, s.y)
      if not records[data] then records[data] = {}; order[#order + 1] = data end
      for _, k in ipairs(keys[e]) do table.insert(records[data], k) end
    end
  end
  table.sort(order)
  local fh = assert(io.open(out, 'w'))
  fh:write('%% Strikeout metrics of the same fonts, read when a footnote separator is first set.\n')
  fh:write('%% Generated by tools/font-metrics.lua; regenerate via make font-metrics.\n')
  fh:write('%% Arguments: names of faces; unitsPerEm, yStrikeoutSize, yStrikeoutPosition.\n')
  fh:write('\\cs_new_protected:Npn \\__docxlike_strike_load:\n  {\n')
  local count = 0
  for _, data in ipairs(order) do
    table.sort(records[data])
    fh:write(string.format('\\__docxlike_strike_face:nn{%s}{%s}\n', table.concat(records[data], ','), data))
    count = count + #records[data]
  end
  fh:write('\\cs_gset_eq:NN\\__docxlike_strike_load:\\prg_do_nothing:\n  }\n')
  fh:close()
  print(string.format('%d names in %d records -> %s', count, #order, out))
end
return M
end
factories.run = function()
local M = { used = false, colors = {} }
-- Native token arrays avoid a macro invocation for each copied character.
-- Preserve every input token; active characters and command projections
-- remain on the TeX scanner's path, with no expansion here.
local content_meaning_names = {
  'docxlike_field:n', 'docxlike_field:nn', 'docxlike_bookmark:nn',
  'docxlike_tab:', '__docxlike_include_level_number_from:n',
}
local function content_needs_tex(tokens)
  local meanings, checked = {}, {}
  for _, name in ipairs(content_meaning_names) do
    if token.is_defined(name) then meanings[token.get_meaning(name)] = true end
  end
  for _, t in ipairs(tokens) do
    local name, cmd = t.csname, t.cmdname
    if t.active then return true end
    if name then
      if not checked[name] then
        if name:sub(1,9) == 'exp_args:' or token.is_defined('__docxlike_content_handler/' .. name)
          or meanings[token.get_meaning(name)] then return true end
        if cmd == 'spacer' or cmd == 'left_brace' or cmd == 'right_brace' then return true end
        checked[name] = true
      end
    elseif cmd ~= 'letter' and cmd ~= 'other_char' and cmd ~= 'spacer'
        and cmd ~= 'left_brace' and cmd ~= 'right_brace' then return true end
  end
  return false
end
local function put_token_result(name, tokens)
  local out = {token.create(name), token.new(123,1)}
  table.move(tokens,1,#tokens,3,out)
  out[#tokens+3] = token.new(125,2)
  token.put_next(out)
end
function M.content_scan()
  local tokens = token.scan_toks(false,false)
  put_token_result(content_needs_tex(tokens) and '__docxlike_content_native_slow:n'
    or '__docxlike_content_native_copy:n', tokens)
end
local function balance_neighbor(value)
  if value > 0 then return 2 end
  local c = -value
  if (c>=0x2E80 and c<0xA000) or c>0x1FFFF or (c>0xFEFF and c<=0xFFEF)
    or (c>0xF8FF and c<=0xFAFF) then return 1 end
  return 0
end
-- As in the TeX scan, preserve only spaces still subject to CJ removal.
local function keep_space(left, right, kind)
  if left == 0 and right == 0 then return true end
  return left == 1 and right == 1 and kind == 1 and
    (token.create('g__docxlike_text_native_bool').mode == 0 or token.create('l__docxlike_cj_space_bool').mode == 0)
end
-- One pass for a paragraph: the content itself, and the content with its
-- spaces replaced. A character token is read from its number alone.
-- Tests: w-sectPr/document-grid/grid-space-scan
local cs_token_flag = 0x1FFFFFFF
local function scan_spaces(content)
  local tokens = token.scan_toks(false,false)
  local meanings, checked = nil, {}
  -- A replacement consumes exactly one input token. Copy the sequence
  -- only on the first change, preserving the original for marks.
  local out
  local kind, previous, depth, option, after_cs = 0, 0, 0, 0, false
  local sbcs, han, latin, grid
  local function emit(next_kind, index)
    local left, right = balance_neighbor(previous), balance_neighbor(next_kind)
    if keep_space(left, right, kind) then return end
    if not out then
      out = table.move(tokens,1,#tokens,1,{})
      grid = content and token.create('l__docxlike_mixed_grid_bool').mode ~= 0
    end
    if not grid then
      sbcs = sbcs or token.create('__docxlike_format_sbcs_space:')
      out[index] = sbcs
    elseif left == 1 then
      han = han or token.create('__docxlike_mixed_han_space:')
      out[index] = han
    else
      latin = latin or token.create('__docxlike_mixed_latin_space:')
      out[index] = latin
    end
  end
  for i = 1, #tokens do
    local t = tokens[i]
    local tok = t.tok
    local name, cmd, char = nil, 0, -1
    if tok >= cs_token_flag then
      name = t.csname
      if not name or t.active then
        put_token_result(content and '__docxlike_content_native_slow:n' or '__docxlike_balance_native_slow:n',tokens)
        return
      end
      if content and not checked[name] then
        if not meanings then
          meanings = {}
          for _, m in ipairs(content_meaning_names) do
            if token.is_defined(m) then meanings[token.get_meaning(m)] = true end
          end
        end
        local c = t.cmdname
        if name:sub(1,9) == 'exp_args:' or token.is_defined('__docxlike_content_handler/' .. name)
          or meanings[token.get_meaning(name)]
          or c == 'spacer' or c == 'left_brace' or c == 'right_brace' then
          put_token_result('__docxlike_content_native_slow:n',tokens); return
        end
        checked[name] = true
      end
    else
      cmd, char = tok // 0x200000, tok % 0x200000
      if cmd == 6 or cmd == 13 or cmd == 0 or cmd > 12 then
        put_token_result(content and '__docxlike_content_native_slow:n' or '__docxlike_balance_native_slow:n',tokens)
        return
      end
    end
    if cmd > 10 and depth == 0 and option == 0 and not after_cs then
      if kind > 0 then emit(-char, i-1) end
      kind = -char
    else
      if cmd == 2 then depth = depth-1 end
      if after_cs and char == 91 then option = option+1 end
      local next_kind = 0
      if depth == 0 and option == 0 then
        if cmd == 10 then next_kind = 1
        elseif name == ' ' then next_kind = 2
        elseif cmd > 10 and char > 0x2E7F then next_kind = -char end
      end
      if kind > 0 then emit(next_kind, i-1) end
      if next_kind > 0 then previous = kind end
      kind = next_kind
      if cmd == 1 then depth = depth+1 end
      if char == 93 and depth == 0 and option > 0 then option = option-1 end
      after_cs = name ~= nil
    end
  end
  if kind > 0 then emit(0, #tokens) end
  if out or not content then put_token_result('__docxlike_balance_native_copy:n',out or tokens) end
  if content then put_token_result('__docxlike_content_native_copy:n',tokens) end
end
function M.content_balance_scan() scan_spaces(true) end
function M.balance_scan() scan_spaces(false) end
-- The CJK nodes of the active backend, for the run formatting (underline, scaling, spacing, position): the
-- built-in backend (docxlike.text), else LuaTeX-ja, whose internals are read in factories.ltj. Nothing here
-- changes how LuaTeX-ja classes or sets a character.
local ltj
local function LTJ() ltj = ltj or docxlike.runtime.load("ltj"); return ltj end
local function is_cjk_font(f)
  local T = docxlike.text
  if T then return T.is_cjk_font(f) end
  return LTJ().is_jfont(f)
end
local function is_packed(n)
  local T = docxlike.text
  if T then return T.is_packed(n) end
  return LTJ().is_packed(n)
end
-- glue the backend put between CJK characters
local function is_cjk_glue(n)
  local T = docxlike.text
  if T then return T.is_spacing(n) end
  return LTJ().is_jfmglue(n)
end
-- glue LuaTeX-ja inserted (JFM glue, kanjiskip, xkanjiskip); the built-in backend's glue is ordinary glue here
local function is_inserted_glue(n)
  if docxlike.text then return false end
  return LTJ().is_inserted_glue(n)
end
-- Coverage and ordered selection do not depend on the CJK node backend.
-- Keep a grapheme together, including its variation selector.
function M.cjk_font_covers(id, cluster)
  local data = font.getfont(id or -1)
  if not data or not data.characters then return false end
  local resources = data.resources or (data.shared and data.shared.rawdata and data.shared.rawdata.resources) or {}
  local base
  for _, g in ipairs(cluster) do
    local c = g.char
    if (c >= 0xFE00 and c <= 0xFE0F) or (c >= 0xE0100 and c <= 0xE01EF) then
      if not (resources.variants and resources.variants[c] and resources.variants[c][base]) then return false end
    elseif c ~= 0x200C and c ~= 0x200D then
      if not data.characters[c] then return false end
      base = c
    end
  end
  return true
end
function M.cjk_fallback_select(primary, candidates, cluster)
  if M.cjk_font_covers(primary, cluster) then return primary end
  for _, id in ipairs(candidates) do
    if M.cjk_font_covers(id, cluster) then return id end
  end
  return primary
end

local HLIST, VLIST = node.id("hlist"), node.id("vlist")
local GLYPH, GLUE, KERN, WHATSIT = node.id("glyph"), node.id("glue"), node.id("kern"), node.id("whatsit")
local PENALTY, WHATSIT, RULE = node.id("penalty"), node.id("whatsit"), node.id("rule")
local has_attr = node.has_attribute
local traverse = node.traverse
-- The passes over each shipped page read every node: they use node.direct, which
local direct = node.direct
local d_traverse, d_has_attr, d_getlist = direct.traverse, direct.has_attribute, direct.getlist
local ul_attr, ulc_attr, ulfont_attr, va_attr, vaja_attr, pos_attr

local SINGLE, WORDS = 1, 2
local HALF_BP = tex.sp("0.5bp")

local closing, opening = {}, {}
for _, c in utf8.codes("，。、；：？！）」』】〕〉》”’") do closing[c] = true end
for _, c in utf8.codes("（「『【〔〈《“‘") do opening[c] = true end

local sizes = {}
local function fsize(f)
  local s = sizes[f]
  if not s then
    local t = font.getfont(f)
    s = t and t.size or 0
    sizes[f] = s
  end
  return s
end

-- underline position and thickness from the font's post table, in em; false if not readable
local files, posts = {}, {}
local function post_underline(f)
  local u = posts[f]
  if u ~= nil then return u end
  u = false
  local t = fonts and fonts.hashes and fonts.hashes.identifiers and fonts.hashes.identifiers[f]
  local path = t and t.filename
  local reader = docxlike and docxlike.metrics and docxlike.metrics.read_file
  if path and reader then
    local faces = files[path]
    if not faces then faces = reader(path); files[path] = faces end
    local sub = t.specification and tonumber(t.specification.sub) or 1
    local face = faces[sub] or faces[1]
    if face and face.underline and face.units then
      u = { top = -face.underline[1] / face.units, thick = face.underline[2] / face.units }
    end
  end
  posts[f] = u
  return u
end

-- underline centre and thickness in sp. CJK: centre at size/8 + 0.5bp, thickness from post; Latin: both from post
local function font_metrics(f)
  local size = fsize(f)
  local u = post_underline(f)
  if is_cjk_font(f) then
    return math.floor(size / 8 + HALF_BP + 0.5), math.floor((u and u.thick or 0.05) * size + 0.5)
  end
  if u then
    return math.floor((u.top + u.thick / 2) * size + 0.5), math.floor(u.thick * size + 0.5)
  end
  return math.floor(0.135 * size + 0.5), math.floor(0.05 * size + 0.5)
end

local function edge_glyph(n, last)
  if n.id == GLYPH then return n end
  if n.id == HLIST or n.id == VLIST then
    local m = n.head
    if m and last then m = node.tail(m) end
    while m do
      local g = edge_glyph(m, last)
      if g then return g end
      if last then m = m.prev else m = m.next end
    end
  end
end

local function is_space(n)
  return n.id == GLUE and (n.subtype == 13 or n.subtype == 14)
end

local function is_jfm_glue(n)
  return n.id == GLUE and is_cjk_glue(n)
end

-- a box made by TeX's \hbox primitive (subtype 2), not one packed by luatexja or the line breaker
local BOX = 2

-- nodes an underline may start or end on
local function solid(n, v)
  local id = n.id
  if id == GLYPH or id == HLIST then return true end
  if id == RULE then return n.width > 0 end
  if id == GLUE then
    local st = n.subtype
    if st == 13 or st == 14 then return v == SINGLE end
    if st == 0 then
      return not is_inserted_glue(n)
    end
  end
  return false
end

local function bridge(n)
  local id = n.id
  return id == KERN or id == PENALTY or id == WHATSIT or (id == RULE and n.width == 0)
end

-- the Latin font in force when the underline was set (Word sets spaces in the Latin font)
local function run_metrics(n)
  local f = has_attr(n, ulfont_attr)
  if f then return font_metrics(f) end
end

-- glyphs use their font, packed boxes their content, spaces and user boxes the run's Latin font;
-- kerns, penalties and glue follow their neighbours
local function metrics(n)
  local id = n.id
  if id == GLYPH then return font_metrics(n.font) end
  if id == HLIST and n.subtype ~= BOX then
    local g = edge_glyph(n, false)
    if g then return font_metrics(g.font) end
  end
  if id == HLIST or (id == RULE and n.width > 0) or is_space(n) then return run_metrics(n) end
end

local function colorstack(cmd, data)
  local w = node.new(WHATSIT, "pdf_colorstack")
  w.stack = 0
  w.command = cmd
  if data then w.data = data end
  return w
end

local function draw(box, first, last, c, th, v)
  local head = box.head
  local lastsolid = last
  local t = last.next
  while t and t.id == KERN and (has_attr(t, ul_attr) or v) == v do
    last = t
    t = t.next
  end
  if t and is_jfm_glue(t) then
    local g = edge_glyph(lastsolid, true)
    if g and closing[g.char] then last = t end
  end
  local p = first.prev
  if p and is_jfm_glue(p) then
    local g = edge_glyph(first, false)
    if g and opening[g.char] then first = p end
  end
  local w = node.dimensions(box.glue_set, box.glue_sign, box.glue_order, first, last.next)
  if w <= 0 or not c then return last end
  local r = node.new(RULE)
  r.width, r.height, r.depth = w, -(c - th // 2), c + th - th // 2
  local k = node.new(KERN)
  k.kern = -w
  local col = ulc_attr and (has_attr(first, ulc_attr) or has_attr(lastsolid, ulc_attr))
  local data = col and M.colors[col]
  if data then head = node.insert_before(head, first, colorstack(1, data)) end
  head = node.insert_before(head, first, r)
  if data then head = node.insert_before(head, first, colorstack(2)) end
  head = node.insert_before(head, first, k)
  box.head = head
  return last
end

-- nodes with the same attribute form one underline segment; a new segment when centre or thickness changes
local function underline(box)
  -- nothing to draw in a line without the attribute
  if not box.head or not node.find_attribute(box.head, ul_attr) then return end
  local n = box.head
  while n do
    local v = has_attr(n, ul_attr)
    if v and solid(n, v) then
      local first, last = n, n
      local c, th = metrics(n)
      local m = n.next
      while m do
        local mv = has_attr(m, ul_attr)
        if mv == v then
          if v == WORDS and is_space(m) then break end
          local mc, mth = metrics(m)
          if mc and c and (mc ~= c or mth ~= th) then break end
          if not c then c, th = mc, mth end
          if solid(m, v) then last = m end
        elseif mv ~= nil or not bridge(m) then
          break
        end
        m = m.next
      end
      if not c then c, th = run_metrics(first) end
      n = draw(box, first, last, c, th, v).next
    else
      n = n.next
    end
  end
end

-- highlight and text shading: a coloured block under each run, from its fonts' ascent to descent
-- (exact-height lines are filled completely)
local fill_attr, exact_attr
local wordbox = {}
local function word_ascdesc(f)
  local v = wordbox[f]
  if v ~= nil then return v end
  v = false
  local t = fonts and fonts.hashes and fonts.hashes.identifiers and fonts.hashes.identifiers[f]
  local path = t and t.filename
  local reader = docxlike and docxlike.metrics and docxlike.metrics.read_file
  if path and reader then
    local faces = files[path]
    if not faces then faces = reader(path); files[path] = faces end
    local sub = t.specification and tonumber(t.specification.sub) or 1
    local face = faces[sub] or faces[1]
    if face and face.units then
      local a, d, g
      if face.use_typo then
        a, d, g = face.typo[1], face.typo[2], face.typo[3]
      else
        a, d = face.win[1], face.win[2]
        g = math.max(0, face.hhea[3] - ((a + d) - (face.hhea[1] + face.hhea[2])))
      end
      local u = face.units
      if face.class == 'cjk' then
        local nat = math.floor((a + d) * 1.3)
        local up = a + (nat - a - d) / 2
        v = { up / u, (nat - up) / u }
      else
        v = { (a + g) / u, d / u }
      end
    end
  end
  wordbox[f] = v
  return v
end
local function fill_line(box)
  if not box.head or not node.find_attribute(box.head, fill_attr) then return end
  local exact = exact_attr and has_attr(box, exact_attr)
  local n = box.head
  while n do
    local v = has_attr(n, fill_attr)
    if v and (n.id == GLYPH or n.id == HLIST or n.id == GLUE) then
      local first, last = n, n
      local up, dn = 0, 0
      local function grow(m)
        local g = m.id == GLYPH and m or (m.id == HLIST and m.subtype ~= BOX and edge_glyph(m, false))
        if g then
          local s, w = fsize(g.font), word_ascdesc(g.font)
          if w then up = math.max(up, w[1] * s); dn = math.max(dn, w[2] * s) end
        end
      end
      grow(n)
      local m = n.next
      while m do
        local mv = has_attr(m, fill_attr)
        if mv == v then
          grow(m)
          if m.id ~= PENALTY then last = m end
        elseif mv ~= nil or not bridge(m) then
          break
        end
        m = m.next
      end
      local t = last.next
      while t and t.id == KERN and not has_attr(t, fill_attr) do last = t; t = t.next end
      local w = node.dimensions(box.glue_set, box.glue_sign, box.glue_order, first, last.next)
      if exact then up, dn = box.height, box.depth end
      local data = M.colors[v]
      if w > 0 and up + dn > 0 and data then
        local r = node.new(RULE)
        r.width, r.height, r.depth = w, math.floor(up + 0.5), math.floor(dn + 0.5)
        local k = node.new(KERN)
        k.kern = -w
        local head = box.head
        head = node.insert_before(head, first, colorstack(1, data))
        head = node.insert_before(head, first, r)
        head = node.insert_before(head, first, colorstack(2))
        head = node.insert_before(head, first, k)
        box.head = head
      end
      n = last.next
    else
      n = n.next
    end
  end
end

local function walk(box)
  local in_line = box.id == HLIST
  local head = box.head
  for m, id in d_traverse(head and direct.todirect(head)) do
    if id == VLIST or (id == HLIST and not (in_line
        and (d_has_attr(m, ul_attr) or (fill_attr and d_has_attr(m, fill_attr))))) then
      walk(direct.tonode(m))
    end
  end
  if in_line then
    if fill_attr then fill_line(box) end
    underline(box)
  end
end

-- baseline correction uses glyph ink bounds, not line metrics
M.baseline_records = {}
local baseline_cache = {}
local function baseline_measure(record, f)
  local role, reference = record.role, record.reference
  local raw = f and f.shared and f.shared.rawdata
  local desc = raw and raw.descriptions
  local anchor = 0x56FD
  local d = desc and desc[anchor]
  if not d then anchor = 0x570B; d = desc and desc[anchor] end
  local b = d and d.boundingbox
  local units = raw and raw.metadata and raw.metadata.units
  if not b or not units or units <= 0 then
    texio.write_nl('term and log', 'docxlike baseline: skipped '..role
      ..' ('..tostring(f and f.fullname)..'): anchor bounds unavailable')
    return false
  end
  local center = (b[2] + b[4]) / (2 * units)
  local delta = reference - center
  if math.abs(delta) < 0.001 then delta = 0 end
  record.center, record.delta, record.anchor = center, delta, anchor
  record.filename, record.font = f.filename, f.fullname
  texio.write_nl('log', string.format('docxlike baseline: %s font=%s anchor=U+%04X center=%.9f target=%.9f shift=%.9fem',
    role, tostring(f.fullname), anchor, center, reference, delta))
  return true
end
function M.baseline_register(fid, role, reference)
  local f = font.getfont(fid)
  local key = tostring(f and f.shared and f.shared.rawdata)..':'..role..':'..tostring(reference)
  if baseline_cache[key] then return baseline_cache[key] end
  local record = {role=role, reference=reference}
  if not baseline_measure(record, f) then return 0 end
  local i = #M.baseline_records + 1
  M.baseline_records[i] = record
  baseline_cache[key] = i
  return i
end
function M.baseline_register_name(name, role, reference)
  local key = name..':'..role..':'..tostring(reference)
  local i = baseline_cache[key]
  if not i then
    i = #M.baseline_records + 1
    M.baseline_records[i] = {role=role, reference=reference, delta=0, pending=true}
    baseline_cache[key] = i
  end
  return i
end
local function baseline_feature(tfmdata, value)
  local properties = {}
  for k, v in pairs(tfmdata.properties or {}) do properties[k] = v end
  local i = tonumber(tostring(value):match('^ref(%d+)$'))
  local record = M.baseline_records[i]
  if record and record.pending then
    record.pending = nil
    baseline_measure(record, tfmdata)
  end
  properties.docxlike_baseline = i
  tfmdata.properties = properties
end
fonts.handlers.otf.features.register {
  name='docxbaseline', description='docxlike CJK ink baseline',
  initializers={base=baseline_feature, node=baseline_feature, plug=baseline_feature},
}
local function metrics_feature(tfmdata, value)
  local properties = {}
  for k, v in pairs(tfmdata.properties or {}) do properties[k] = v end
  properties.docxlike_metrics = tonumber(tostring(value):match('^ref(%d+)$'))
  tfmdata.properties = properties
end
fonts.handlers.otf.features.register {
  name='docxmetrics', description='docxlike line height of another font',
  initializers={base=metrics_feature, node=metrics_feature, plug=metrics_feature},
}
function M.baseline_shift(box)
  local enabled = luatexbase.attributes['docxlike@baseline@attr']
  local done = luatexbase.attributes['docxlike@baseline@done@attr']
  for n in traverse(box.head) do
    if n.id == GLYPH and enabled and has_attr(n, enabled) == 1 then
      local f = font.getfont(n.font)
      local record = f and f.properties and M.baseline_records[f.properties.docxlike_baseline]
      if record then
        local delta = math.floor(record.delta * f.size + 0.5)
        n.yoffset = n.yoffset + delta - (has_attr(n, done) or 0)
        node.set_attribute(n, done, delta)
      end
    elseif n.id == HLIST or n.id == VLIST then
      M.baseline_shift(n)
    end
  end
end

local d_getfont, d_getoffsets, d_setoffsets = direct.getfont, direct.getoffsets, direct.setoffsets
local paint_attr
-- A new PDF text object keeps a fractional CID width from accumulating
-- across the run. The boundary is inserted only after line breaking.
function M.pdf_boundary()
  local boundary = node.new('whatsit','pdf_literal')
  boundary.mode, boundary.data = 0, 'q Q'
  return boundary
end
local function shift_list(head)
  for n, id in d_traverse(head) do
    if id == GLYPH then
      local dx = d_has_attr(n, paint_attr)
      if dx then
        local x, y = d_getoffsets(n)
        d_setoffsets(n, x + dx, y)
        if direct.getprev(n) and not is_cjk_font(d_getfont(n)) then
          direct.insert_before(head, n, direct.todirect(M.pdf_boundary()))
        end
      end
      local a, j = d_has_attr(n, va_attr), d_has_attr(n, vaja_attr)
      if a or j then
        local d
        if is_cjk_font(d_getfont(n)) then d = j else d = a end
        if d and d ~= 0 then
          local x, y = d_getoffsets(n)
          d_setoffsets(n, x, y + d)
        end
      end
      local p = pos_attr and d_has_attr(n, pos_attr)
      if p and p ~= 0 then
        local x, y = d_getoffsets(n)
        d_setoffsets(n, x, y + p)
      end
    elseif id == HLIST or id == VLIST then
      shift_list(d_getlist(n))
    end
  end
end
local function shift(box) if box.head then shift_list(direct.todirect(box.head)) end end

-- Superscripts and subscripts are moved at shipout, so the line does not see them. XeTeX sets them in a raised
-- box, which makes the line taller. Without lua-fidelity, add a rule of no width with the same height and depth
-- after each run of raised glyphs, so both engines get the same line box.
local function raised_extent(n)
  local a, j = d_has_attr(n, va_attr), d_has_attr(n, vaja_attr)
  local d
  if is_cjk_font(d_getfont(n)) then d = j else d = a end
  if not d or d == 0 then return nil end
  local _, h, depth = direct.getwhd(n)
  return h + d, depth - d
end
local function raised_struts(head)
  if not M.used then return true end
  local first = direct.todirect(head)
  local n, height, depth = first, nil, nil
  while n do
    local following = direct.getnext(n)
    if direct.getid(n) == GLYPH then
      local h, d = raised_extent(n)
      if h then
        height, depth = math.max(height or h, h), math.max(depth or d, d)
      end
    end
    if height and not (following and direct.getid(following) == GLYPH and raised_extent(following)) then
      local rule = direct.new("rule")
      direct.setwhd(rule, 0, height, depth)
      first = direct.insert_after(first, n, rule)
      height, depth = nil, nil
    end
    n = following
  end
  return direct.tonode(first)
end
function M.install_raised_struts()
  luatexbase.add_to_callback("pre_linebreak_filter", raised_struts, "docxlike.run.raised")
  luatexbase.add_to_callback("hpack_filter", raised_struts, "docxlike.run.raised")
end

function M.color(i, hex)
  local r, g, b = tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16)
  local c = string.format("%.4f %.4f %.4f", r / 255, g / 255, b / 255)
  -- thin rules are stroked: set both fill and stroke colour
  M.colors[i] = c .. " rg " .. c .. " RG"
end

-- character scale (w:w): glyphs go to a copy of their font stretched horizontally, with the advances
-- scaled; luatexja's character boxes, JFM glue and kerns carrying the attribute are scaled with them.
-- Small caps (w:smallCaps): lowercase letters and spaces use 80%, rounded to half a point.
-- Font-size rounding precedes printer-pixel realization; retain full-size line metrics below.
local SMALL_CAPS = 0.8
local function small_caps_scale(f, k)
  local half = 65781.76 / 2
  local nominal = math.floor((f.size * SMALL_CAPS + 1) / half + 0.5) * half
  if k == 100 then return nominal / f.size end
  local pixel = .12 * 65781.76
  return math.floor((nominal + 1) / pixel + 0.5) * pixel / f.size
end
local scale_attr, smallcaps_attr, spacing_attr, spacefont_attr
local derived = {}
M.wscale, M.wadd, M.metric_size = {}, {}, {}
-- a copy of a font stretched horizontally by k percent, for small caps set at a smaller size, and with
-- cs (sp) added after every character (character spacing written on a run)
local function derived_font(fid, k, small, cs)
  cs = cs or 0
  local key = fid .. ":" .. k .. ":" .. (small and 1 or 0) .. ":" .. cs
  local c = derived[key]
  if c then return c end
  local f = font.getfont(fid)
  if not f or not f.characters then return fid end
  local z = small and small_caps_scale(f, k) or 1
  local x = k / 100 * z
  local t = {}
  for a, b in pairs(f) do t[a] = b end
  t.size = math.floor(f.size * z + 0.5)
  t.extend = math.floor((f.extend or 1000) * k / 100 + 0.5)
  t.parameters = {}
  for a, b in pairs(f.parameters or {}) do
    t.parameters[a] = type(b) == "number" and a ~= "slant" and math.floor(b * z + 0.5) or b
  end
  for _, a in ipairs({ "space", "space_stretch", "space_shrink" }) do
    if t.parameters[a] then t.parameters[a] = math.floor(t.parameters[a] * k / 100 + 0.5) end
  end
  if t.parameters.space then t.parameters.space = t.parameters.space + cs end
  t.characters = {}
  for code, ch in pairs(f.characters) do
    local cc = {}
    for a, b in pairs(ch) do cc[a] = b end
    if cc.width then cc.width = math.floor(cc.width * x + 0.5) + cs end
    if cc.height then cc.height = math.floor(cc.height * z + 0.5) end
    if cc.depth then cc.depth = math.floor(cc.depth * z + 0.5) end
    t.characters[code] = cc
  end
  c = font.define(t)
  -- font.getfont only knows fonts luaotfload keeps; the line breaker reads sizes and spaces through it
  local ids = fonts and fonts.hashes and fonts.hashes.identifiers
  if ids then ids[c] = t end
  if docxlike.text then docxlike.text.alias(c, fid) else LTJ().alias_jfont(c, fid) end
  derived[key] = c
  -- t.size already includes the small-cap reduction. Only horizontal stretching
  -- belongs in wscale; otherwise space-cell sizing applies the reduction twice.
  M.wscale[c] = k / 100
  M.wadd[c] = cs
  M.metric_size[c] = M.metric_size[fid] or f.size
  return c
end
M.derived_font = derived_font
function M.stretched_font(fid, k) return derived_font(fid, k, false, 0) end
local function scale_box(box, k, cs)
  box.width = math.floor(box.width * k / 100 + 0.5) + cs
  for m in traverse(box.head) do
    if m.id == GLYPH then m.font = derived_font(m.font, k, false, cs)
    elseif m.id == KERN then m.kern = math.floor(m.kern * k / 100 + 0.5) end
  end
end
local upper = unicode.utf8.upper
local function small_letter(c)
  local u = utf8.codepoint(upper(utf8.char(c)))
  return u ~= c and u or nil
end
function M.scale(head,word_cells)
  for n in traverse(head) do
    local k = scale_attr and has_attr(n, scale_attr) or 100
    local sc = smallcaps_attr and has_attr(n, smallcaps_attr) == 1
    local cs = spacing_attr and has_attr(n, spacing_attr) or 0
    if k ~= 100 or sc or cs ~= 0 then
      local id = n.id
      if id == GLYPH then
        local u = sc and small_letter(n.char)
        if u then n.char = u end
        -- A native full-width cell has its own tracking at line layout.
        -- Do not clone an entire CJK face or widen its PDF glyph metrics.
        if not (word_cells and k==100 and not sc and docxlike.text and docxlike.text.tracked_han(n)) then
          n.font = derived_font(n.font, k, u ~= nil and u ~= false, cs)
        end
      elseif id == HLIST and is_packed(n) then scale_box(n, k, cs)
      elseif id == KERN then n.kern = math.floor(n.kern * k / 100 + 0.5)
      elseif id == GLUE and n.subtype~=15 then -- parfillskip is not an authored space
        local sf = spacefont_attr and has_attr(n, spacefont_attr)
        local f = sf and font.getfont(sf)
        local z = k / 100 * (sc and n.subtype == 13 and f and small_caps_scale(f, k) or 1)
        local add = is_inserted_glue(n) and 0 or cs
        node.setglue(n, n.width * z + add, n.stretch * z, n.shrink * z, n.stretch_order, n.shrink_order)
      end
    end
  end
  return head
end
function M.scale_install()
  scale_attr = luatexbase.attributes["docxlike@scale@attr"]
  smallcaps_attr = luatexbase.attributes["docxlike@smallcaps@attr"]
  spacing_attr = luatexbase.attributes["docxlike@spacing@attr"]
  spacefont_attr = luatexbase.attributes["docxlike@spacefont@attr"]
  M.scale_attr, M.smallcaps_attr, M.spacing_attr = scale_attr, smallcaps_attr, spacing_attr
  M.scale_on = true
  -- Word's line breaker (lua-fidelity) scales a paragraph before it breaks it. Without it a
  -- paragraph is scaled here, at the same point, so that scale, small caps and character spacing
  -- on runs are not lost.
  --
  if not M.scale_filter then
    M.scale_filter = true
    luatexbase.add_to_callback("pre_linebreak_filter", function(head)
      if not luatexbase.in_callback("linebreak_filter", "docxlike.linebreak") then M.scale(head) end
      return true
    end, "docxlike.run.scale")
  end
end

-- Tests: w-rPr/font-style/synthetic-advance w-rPr/character-spacing/balanced-run
-- faux bold: glyphs that should be bold but use a regular face get a stroked copy of the font,
-- line width as luaotfload's embolden with \c_docxlike_font_fake_bold_tl
local bold_attr
local EMBOLDEN = tonumber(token.get_macro("c_docxlike_font_fake_bold_tl")) / 6578.176
local boldcache, clones = {}, {}
local function bold_info(fid)
  local v = boldcache[fid]
  if not v then
    local f = font.getfont(fid)
    local md = f and f.shared and f.shared.rawdata and f.shared.rawdata.metadata
    local w = string.lower(md and md.weight or "")
    -- Windows Word advances a simulated face by approximately one design
    -- unit. The stroke width is a drawing parameter, not that advance.
    local units = f and f.units_per_em or md and md.units
    v = {stroked=f and f.mode==2, extra=units and units>0 and f.size/units or 0,
         real=w:find('bold') or w:find('black') or w:find('heavy')}
    boldcache[fid] = v
  end
  return v
end
function M.bold_advance(fid,requested)
  local b=bold_info(fid)
  if b.stroked or (requested and not b.real) then return b.extra end
  return 0
end
function M.fake_bold(n)
  return M.bold_advance(n.font,bold_attr and has_attr(n,bold_attr))
end
local function embolden(fid)
  local c = clones[fid]
  if not c then
    local f = font.getfont(fid)
    if not f or not f.size then return fid end
    local t = {}
    for k, v in pairs(f) do t[k] = v end
    t.mode, t.width = 2, f.size * EMBOLDEN
    c = font.define(t)
    clones[fid] = c
    boldcache[c] = {stroked=true,extra=bold_info(fid).extra}
  end
  return c
end
local function bolden_list(head)
  for n, id in d_traverse(head) do
    if id == GLYPH then
      if d_has_attr(n, bold_attr) then
        local f = d_getfont(n)
        local b=bold_info(f)
        if not (b.stroked or b.real) then direct.setfont(n, embolden(f)) end
      end
    elseif id == HLIST or id == VLIST then
      bolden_list(d_getlist(n))
    end
  end
end
local function bolden(head) bolden_list(direct.todirect(head)) end

-- Running PDF links inherit the current hlist's height and depth. Paragraph
-- struts and Word line spacing are layout extents, not link-label extents.
-- A natural-height inner hlist preserves both the outer line's layout and
-- per-line link continuation, including links with taller or shifted text.
local pdf_link_levels={}
local pdf_start_link,pdf_end_link=node.subtype('pdf_start_link'),node.subtype('pdf_end_link')
local function link_content_hd(head)
  local height,depth,content,adjusted=0,0,false,false
  -- Measure the live list in place. The glyphs, kerns and penalties on a
  -- link line do not need temporary Lua node wrappers or property tables.
  local D=node.direct
  for n,id in D.traverse(head) do
    local p=D.getproperty(n)
    if p and p.docxlike_line_strut then
      adjusted=true
    else
      local h,d
      if id==GLYPH then
        -- A CJK glyph of the built-in backend is not boxed, so in plain LaTeX the line takes the glyph's own
        -- height and depth, not the 0.88/0.12 em of a LuaTeX-ja box.
        local _,y=D.getoffsets(n)
        h,d=D.getheight(n)+y,D.getdepth(n)-y
        adjusted=adjusted or y~=0
      elseif id==HLIST and D.getlist(n) then
        local material,changed
        h,d,material,changed=link_content_hd(D.getlist(n))
        local bh,bd,shift=D.getheight(n),D.getdepth(n),D.getshift(n)
        if not changed and (not material or bh~=0 or bd~=0) then h,d=bh,bd end
        -- A smashed label still paints its contents. Its zero layout extents
        -- must not erase the clickable bounds of an enclosed reference.
        local smashed=material and bh==0 and bd==0 and (h~=0 or d~=0)
        h,d=h-shift,d+shift
        adjusted=adjusted or changed or smashed
      else
        local _,natural_height,natural_depth=D.dimensions(n,D.getnext(n))
        h,d=natural_height,natural_depth
      end
      height,depth=math.max(height,h),math.max(depth,d)
      content=content or h~=0 or d~=0
    end
  end
  return height,depth,content,adjusted
end
-- The walk over the page uses direct nodes; only a box with a link is opened.
local function link_rectangles(head,level)
  local D=node.direct
  local direct=pdf_link_levels[#pdf_link_levels]==level
  for dn,id,subtype in D.traverse(head) do
    if id==WHATSIT then
      if subtype==pdf_start_link then
        pdf_link_levels[#pdf_link_levels+1]=level;direct=true
      elseif subtype==pdf_end_link then
        pdf_link_levels[#pdf_link_levels]=nil;direct=true
      end
    elseif id==HLIST or id==VLIST then
      local inside=D.getlist(dn)
      if inside and link_rectangles(inside,level+1) and id==HLIST then
        local n=D.tonode(dn)
        local list=n.head
        local properties=node.getproperty(n) or {}
        if not properties.docxlike_link_content then
          -- Late run-position changes may also move glyphs inside an already
          -- packed hbox. Its stored height/depth still describe the old position.
          local height,depth,_,adjusted=link_content_hd(inside)
          local smashed=n.height==0 and n.depth==0 and (height~=0 or depth~=0)
          if not adjusted and not smashed and properties.docxlike_line_leading==nil
              and properties.docxlike_para_first==nil then height,depth=n.height,n.depth end
          local inner=node.new(HLIST)
          inner.width,inner.height,inner.depth=n.width,height,depth
          inner.glue_set,inner.glue_sign,inner.glue_order=n.glue_set,n.glue_sign,n.glue_order
          inner.dir=n.dir
          inner.head=list;n.head=inner
          properties.docxlike_link_content=true
          node.setproperty(n,properties)
        end
      end
    end
  end
  return direct
end
function M.install(ul, ulc, ulfont, va, vaja, bold, fill, exact)
  paint_attr = luatexbase.attributes['docxlike@paint@attr']
  M.paint_attr = paint_attr
  ul_attr, ulc_attr, ulfont_attr, va_attr, vaja_attr, bold_attr = ul, ulc, ulfont, va, vaja, bold
  pos_attr = luatexbase.attributes["docxlike@pos@attr"]
  fill_attr, exact_attr = fill, exact
  luatexbase.add_to_callback("pre_shipout_filter", function(h)
    -- There is no baseline adjustment to apply until a font has registered one.
    if next(M.baseline_records) then M.baseline_shift(h) end
    if M.used then
      shift(h)
      walk(h)
      if bold_attr then bolden(h) end
    end
    return true
  end, "docxlike.run")
  luatexbase.add_to_callback('pre_shipout_filter',function(head)
    link_rectangles(node.direct.todirect(head),0)
    return true
  end,'docxlike.run.links')
  luatexbase.declare_callback_rule('pre_shipout_filter','docxlike.run.links','after','docxlike.run')
end

-- Space after a paragraph is marked on its glue. Inside a box the next paragraph looks back for it,
-- skipping \write, \mark, penalties, inserts and anchors; anything that draws stops the search.
local GLUE, PENALTY, MARK, INS, WHATSIT = node.id("glue"), node.id("penalty"), node.id("mark"),
  node.id("ins"), node.id("whatsit")
local quiet = {}
for _, name in ipairs({ "open", "write", "close", "user_defined", "save_pos", "pdf_dest",
    "pdf_annot", "pdf_start_link", "pdf_end_link", "pdf_action", "pdf_refobj" }) do
  local subtype = node.subtype(name)
  if subtype then quiet[subtype] = true end
end
function M.mark_space_after()
  local tail = tex.nest[tex.nest.ptr].tail
  if tail and tail.id == GLUE then
    local p = node.getproperty(tail) or {}
    p.docxlike_space_after = tail.width
    node.setproperty(tail, p)
  end
end
function M.hidden_space_after()
  local n = tex.nest[tex.nest.ptr].tail
  while n do
    local id = n.id
    if id == GLUE then
      local p = node.getproperty(n)
      return p and p.docxlike_space_after or 0
    elseif not (id == PENALTY or id == MARK or id == INS or (id == WHATSIT and quiet[n.subtype])) then
      return 0
    end
    n = n.prev
  end
  return 0
end

return M
end
factories.linebreak = function()
-- Line breaking the way Word does it (LuaTeX linebreak_filter). The rules come from probes of Word's own
-- output.
-- Each line is filled greedily. A unit (opening brackets, one character or one Latin word, closing
-- brackets) that does not fit may still go on the line if punctuation and CJK-Latin spaces can be
-- compressed enough; otherwise the line breaks. Mode 15 and modes 11-14 compute that budget differently.
local M = {}
M.version = "v3.2a"
local node, tex = node, tex
local traverse = node.traverse
local traverse_id = node.traverse_id
local GLYPH, GLUE, KERN, PENALTY, RULE, HLIST, VLIST, WHATSIT, MATH, DISC, LOCALPAR =
  node.id("glyph"), node.id("glue"), node.id("kern"), node.id("penalty"), node.id("rule"),
  node.id("hlist"), node.id("vlist"), node.id("whatsit"), node.id("math"), node.id("disc"), node.id("local_par")
local INS, MARK, ADJUST = node.id("ins"), node.id("mark"), node.id("adjust")
local cluster_cf_text = {}
local function tag_cluster_controls(head)
  if not next(cluster_cf_text) then return head end
  -- A shaping cluster can span several graphemes: use the backend's whole source string.
  local cluster_text = {}
  for n in traverse_id(GLYPH,head) do
    local props = node.getproperty(n)
    local text = props and props.glyph_info
    if type(text)=="string" and (text:find(utf8.char(0x200C),1,true) or text:find(utf8.char(0x200D),1,true)) then
      local id = M.cluster_attr and node.get_attribute(n,M.cluster_attr)
      local source = id and cluster_cf_text[id]
      if source and text:find(source,1,true) then cluster_text[id] = text end
    end
  end
  local first, last, active
  local function close()
    if not first then return end
    local bytes = {"FEFF"}
    for _, c in utf8.codes(cluster_text[active] or cluster_cf_text[active]) do
      if c < 0x10000 then bytes[#bytes+1]=string.format("%04X",c)
      else
        c=c-0x10000; bytes[#bytes+1]=string.format("%04X%04X",0xD800+(c>>10),0xDC00+(c&0x3FF))
      end
    end
    local begin = node.new("whatsit","pdf_literal"); begin.mode=1
    begin.data="/Span<</ActualText<"..table.concat(bytes)..">>>BDC"
    local finish = node.new("whatsit","pdf_literal"); finish.mode=1; finish.data="EMC"
    head=node.insert_before(head,first,begin)
    head=node.insert_after(head,last,finish)
    first,last,active=nil,nil,nil
  end
  local n=head
  while n do
    local following=n.next
    local id=M.cluster_attr and node.get_attribute(n,M.cluster_attr)
    if id and cluster_cf_text[id] then
      if active and active~=id then close() end
      if not first then first,active=n,id end
      last=n
    elseif n.id==GLYPH then close() end
    n=following
  end
  close()
  return head
end

local function set_of(s)
  local t = {}
  for _, c in utf8.codes(s) do t[c] = true end
  return t
end
-- ===== character classes =====
local closers = set_of("。，、；：？！）》〉”’」』】］．｝〕〗〙〛")
local openers = set_of("（《〈「『【“‘［｛〔〖〘〚")
local closing_for = {}
do
  local left, right = {}, {}
  for _,c in utf8.codes("（《〈「『【“‘［｛〔〖〘〚") do left[#left+1]=c end
  for _,c in utf8.codes("）》〉」』】”’］｝〕〗〙〛") do right[#right+1]=c end
  for i,c in ipairs(left) do closing_for[c]=right[i] end
end
-- closing brackets Word never compresses
local never_compressed = set_of("？")
-- full-width marks treated as Latin (no CJK-Latin space around them)
local latinish = set_of("～—–·")
local ascii_close = set_of(".,;:!?)]}%")
-- set in the CJK font (w:hint="eastAsia") these are one em wide and hang like a closing mark before mode 15
local old_wide_hang = set_of("\u{00B0}\u{2032}")
-- Word before mode 15 also lets these Latin marks hang into the margin (probe hang-char); mode 15 keeps them inside
local old_mode_hang = set_of("\u{201D}\u{2019}\u{2033}\u{2032}\u{00B0}")
local function latin_hang(c)
  return ascii_close[c] or ((M.compat or 15) ~= 15 and old_mode_hang[c]) or false
end
local ascii_open = set_of("([{")
local ascii_bracket_close = set_of(")]}")
-- Word's kinsoku lists come from the text module, by the language of the text.
local function kinsoku_of(n) return (docxlike.text or docxlike.runtime.load("text")).kinsoku_of(n) end
-- An item that may not start a line: by the list when it begins with a character,
local function may_not_start(it)
  local c = it.kind == 3 and (it.glyphs and it.head) or (it.kind ~= 3 and it.c)
  if c then return kinsoku_of(it.first).start[c] or false end
  return it.kind == 1
end
local function may_not_end(it)
  local c = it.kind == 3 and (it.glyphs and it.tail) or (it.kind ~= 3 and it.c)
  -- A trailing penalty can belong to the enclosing paragraph. Read the
  -- language of the glyph whose position at the break is being tested.
  if c then return kinsoku_of(it.glist and it.glist[it.gn] or it.core or it.last)["end"][c] or false end
  return it.kind == 2
end
-- Word does not break these from the Latin text before them
local connectors = set_of("—–―…‖～")
local legacy_dashes = set_of("—–―")

M.trace = false
M.compat = 11   -- Word compatibility mode: 11, 12, 14 or 15
M.code_optimal = true
M.snap = false  -- paragraph snaps to the line grid
M.cell = false  -- paragraph in a table cell
-- Word positions text in 1/6000 inch. On whole-cell lines the extra width of a Latin glyph is
-- truncated to that unit; CJK cell widths are not (truncating them broke 14 probe series).
local DEVU = 0.012 * 65781.76
local function devtrunc(x)
  local q = x / DEVU
  if q >= 0 then q = math.floor(q + 1e-6) else q = math.ceil(q - 1e-6) end
  return q * DEVU
end
local function devround(x)
  return math.floor(x / DEVU + .5) * DEVU
end

local function trace(...)
  if M.trace then texio.write_nl("term and log", "HG| " .. string.format(...)) end
end
local function trace_char(c)
  return c>=0 and c<=0x10FFFF and utf8.char(c) or string.format("<glyph:%X>",c)
end

-- The nodes of the built-in CJK backend (docxlike.text): a glyph in a CJK font, a boxed CJK character and the
-- glue it puts between CJK characters. The Word breaker only runs with that backend; a module that uses these
-- functions under an external backend finds no such nodes.
local function never() return false end
local cjk_text = docxlike.text or {}
local is_cjk_font = cjk_text.is_cjk_font or never
local is_packed = cjk_text.is_packed or never
local is_cjk_spacing = cjk_text.is_spacing or never
local function is_wide(c)
  if not c then return false end
  return (c >= 0x2E80 and c <= 0x2FDF) or (c >= 0x3000 and c <= 0x30FF) or (c >= 0x3100 and c <= 0x33FF)
    or (c >= 0x3400 and c <= 0x9FFF) or (c >= 0xAC00 and c <= 0xD7AF) or (c >= 0x1100 and c <= 0x11FF)
    or (c >= 0xF900 and c <= 0xFAFF) or (c >= 0xFE30 and c <= 0xFE4F) or (c >= 0xFF00 and c <= 0xFF60)
    or (c >= 0xFFE0 and c <= 0xFFE6) or (c >= 0x20000 and c <= 0x3134F)
end
local function is_hangul(c)
  return c and ((c >= 0xAC00 and c <= 0xD7A3) or (c >= 0x1100 and c <= 0x11FF)
    or (c >= 0xA960 and c <= 0xA97F) or (c >= 0xD7B0 and c <= 0xD7FF))
end
-- Latin letters and digits that get a CJK-Latin space next to Chinese
local function is_latin_letter(c)
  return c ~= nil and ((c >= 65 and c <= 90) or (c >= 97 and c <= 122) or (c >= 0xC0 and c <= 0x24F and c ~= 0xD7 and c ~= 0xF7))
end
local function is_alnum(c)
  if not c then return false end
  return (c >= 48 and c <= 57) or (c >= 65 and c <= 90) or (c >= 97 and c <= 122)
    or (c >= 0xC0 and c <= 0x24F and c ~= 0xD7 and c ~= 0xF7) or (c >= 0x370 and c <= 0x4FF)
    or (c >= 0x1E00 and c <= 0x1EFF)
end
local function is_digit(c)
  return c and c >= 48 and c <= 57
end
local function device_latin_run(it)
  if not it.glyphs or not it.glist then return false end
  for _,g in ipairs(it.glist) do
    local c=g.char
    if c>=0x250 and not (c>=0x300 and c<=0x36F)
      and not (c>=0x1E00 and c<=0x1EFF) and not (c>=0x2000 and c<=0x206F)
      and not (c>=0x20A0 and c<=0x20CF) and not (c>=0xFB00 and c<=0xFB06) then return false end
  end
  return true
end
-- Word's space is the font's space plus half the grid increment
local sizecache, spacecache = {}, {}
local function fsize(fid)
  local s = sizecache[fid]
  if not s then
    local f = font.getfont(fid)
    s = (f and f.size) or tex.sp("1em")
    -- a horizontally stretched copy (character scale) has a scaled cell
    local R = docxlike.run
    local w = R and R.wscale and R.wscale[fid]
    if w then s = math.floor(s * w + 0.5) + (R.wadd[fid] or 0) end
    sizecache[fid] = s
  end
  return s
end
local function fspace(fid)
  local s = spacecache[fid]
  if not s then
    local f = font.getfont(fid)
    s = (f and f.parameters and f.parameters.space) or 0
    spacecache[fid] = s
  end
  return s
end
local fake_bold = docxlike.run.fake_bold
-- Kerning uses the font's old kern table, as Windows GDI does, including pairs with a space.
-- luaotfload skips a kern table with only one subtable (Times New Roman), so read format 0 here.
local kernfile, kerncache = {}, {}
-- allow one sp for TeX's size rounding
local function device_advance(g)
  local f=font.getfont(g.font)
  local size=f and f.size
  if not f or f.format~='truetype' then return g.width end
  local device_size=size and math.floor(size/DEVU+1/DEVU)*DEVU
  return size and size>0 and devround(g.width*device_size/size) or g.width
end
local printed_font_cache={}
local geometry_snapshot
local function printed_font(fid)
  local cached=printed_font_cache[fid]
  if cached then return cached end
  local f=font.getfont(fid)
  cached=fid
  if f and f.format=='truetype' and f.size and f.size>0 then
    local pixel=.12*65781.76
    -- Font sizes are integer sp. One-sp input rounding must not send an
    -- exact half-pixel request (for example 10.5bp at 600dpi) down a pixel.
    -- Font sizes are stored as integer sp; input rounding error must not round an exact half-pixel size downward.
    local size=math.floor((f.size+1)/pixel+.5)*pixel
    local extend=f.extend
    local run=docxlike.run
    local stretch=run and run.wscale and run.wscale[fid]
    if stretch and stretch~=1 and docxlike.metrics and docxlike.metrics.avg_width then
      -- GDI requests an integer average character width for character scaling.
      -- Realize that width relative to the rounded unscaled average, using only
      -- the font's OS/2 metric and the printer height, never reference positions.
      local average=docxlike.metrics.avg_width(fid)
      average=average and math.floor(average*size/pixel+.5)
      if average and average>0 then
        local requested=math.floor(average*stretch+1e-9)
        if requested>0 then extend=math.floor((f.extend or 1000)*requested/(average*stretch)+.5) end
      end
    end
    if math.abs(size-f.size)>1 or extend~=f.extend then
      -- reload the font at the printed size; a font.getcopy copy is sometimes not embedded in the PDF
      local copy
      if f.name and fonts and fonts.definers and fonts.definers.read then
        -- luaotfload does not accept fontspec's quoted names
        local ok,t=pcall(fonts.definers.read,(f.name:gsub('"','')),size)
        if ok and type(t)=='table' and t.characters then
          -- Reloaded font data may be cached. Preserve this derived instance's paint
          -- transforms without mutating another font's shared top-level definition.
          copy={}
          for k,v in pairs(t) do copy[k]=v end
          copy.extend,copy.slant,copy.squeeze=f.extend,f.slant,f.squeeze
          copy.mode=f.mode
          copy.width=f.width and f.width*size/f.size
        end
      end
      if not copy then
        copy=font.getcopy(fid)
        copy.used=false
        local ratio=size/f.size
        copy.size=size
        for _,c in pairs(copy.characters) do
          for _,key in ipairs({'width','height','depth','italic'}) do
            if c[key] then c[key]=c[key]*ratio end
          end
        end
        for _,key in ipairs({'space','space_stretch','space_shrink','x_height','quad','extra_space'}) do
          if copy.parameters[key] then copy.parameters[key]=copy.parameters[key]*ratio end
        end
      end
      copy.extend=extend
      copy.used=false
      cached=font.define(copy)
      -- luaotfload's font.getfont lookup also needs the identifier table when
      -- a printer-size font was defined directly at shipout.
      -- Register device-sized fonts defined directly during shipout so luaotfload's font.getfont can resolve them.
      if fonts and fonts.hashes and fonts.hashes.identifiers then
        copy.id=cached
        fonts.hashes.identifiers[cached]=copy
      end
      printed_font_cache[cached]=cached
      if docxlike.text then
        docxlike.text.font_metrics[cached]=docxlike.text.font_metrics[fid]
      end
    end
  end
  printed_font_cache[fid]=cached
  return cached
end
do
  local cache={}
  local semantic_cache,description_cache={},{}
  local function accent_variants(f)
    local raw=f and f.shared and f.shared.rawdata
    local d=raw and raw.descriptions and raw.descriptions[0x0302]
    return d and d.math and d.math.hvariants
  end
  local function semantic_font(fid)
    if semantic_cache[fid] then return semantic_cache[fid] end
    local source=font.getfont(fid)
    local variants=accent_variants(source)
    if not variants then return fid end
    -- Font-private variant slots do not necessarily have a Unicode mapping.
    -- Clone only those records; neither the original font nor loader data changes.
    local copy={}
    for k,v in pairs(source) do copy[k]=v end
    copy.characters={}
    for k,v in pairs(source.characters) do copy.characters[k]=v end
    for _,slot in ipairs(variants) do
      local character=source.characters[slot]
      if character then
        local derived={}
        for k,v in pairs(character) do derived[k]=v end
        derived.tounicode='0302'
        copy.characters[slot]=derived
      end
    end
    copy.fullname=(source.fullname or source.fontname)..'-docxlike-omml-circumflex'
    copy.used=false
    local id=font.define(copy)
    copy.id=id
    fonts.hashes.identifiers[id]=copy
    semantic_cache[fid],semantic_cache[id]=id,id
    return id
  end
  local function glyph_description(fid,f,c)
    local byindex=description_cache[fid]
    if not byindex then
      byindex={}
      local raw=f.shared and f.shared.rawdata
      for _,d in pairs(raw and raw.descriptions or {}) do
        if d.index then byindex[d.index]=d end
      end
      description_cache[fid]=byindex
    end
    return byindex[c.index]
  end
  function M.omml_circumflex_use(base,text,script,scriptscript,style)
    local code=utf8.len(base)==1 and tex.getmathcode(utf8.codepoint(base))
    local fid=style>=6 and scriptscript or style>=4 and script or text
    local f=font.getfont(fid)
    local slot=type(code)=='table' and code[1]==7 and code[2]==0 and code[3]
    local c=f and slot and f.characters[slot]
    local d=c and glyph_description(fid,f,c)
    local variants=accent_variants(f)
    local raw=f and f.shared and f.shared.rawdata
    local units=f and f.units_per_em or raw and raw.metadata and raw.metadata.units
    local limit=f and f.mathparameters and f.mathparameters.AccentBaseHeight
    local selected
    if c and d and d.boundingbox and variants and units and limit and c.height<=limit+1 then
      local width=(d.boundingbox[3]-d.boundingbox[1])*f.size/units
      selected=0x0302
      -- Read the original construction. A shared small variant can make the
      -- loader's linked next chain follow a different, flattened construction.
      for _,candidate in ipairs(variants) do
        local v=f.characters[candidate]
        if v and v.width<=width+1 then selected=candidate else break end
      end
    end
    -- Numeric fields need ordinary space tokens even under \ExplSyntaxOn.
    tex.sprint(luatexbase.catcodetables.latex,
      selected and ('\\Umathaccent fixed 0 0 '..selected..' ') or '\\hat')
  end
  local function script_font(fid,size,level)
    local key=fid..':'..size..':'..level
    if cache[key] then return cache[key] end
    local source=font.getfont(fid)
    if not source or not source.name or size<=0 then return fid end
    -- luaotfload's alternate indices are one-based: ssty=1 is the first
    -- script form, ssty=2 the second. fontspec's +ssty=0 selects no alternate.
    local name=source.name:gsub('"',''):gsub('[+%-]?ssty=%d+;?','')
    local data=fonts.definers.read(name..';ssty='..level..';',size)
    assert(type(data)=='table' and data.characters,'Cannot load imported OMML script font')
    -- The loader may cache the definition; do not modify that shared table.
    local copy={}
    for k,v in pairs(data) do copy[k]=v end
    copy.extend,copy.slant,copy.squeeze=source.extend,source.slant,source.squeeze
    copy.used=false
    local id=font.define(copy)
    copy.id=id
    fonts.hashes.identifiers[id]=copy
    cache[key]=id
    return id
  end
  function M.omml_fonts_set(text,script,scriptscript,circumflex)
    local source=font.getfont(text)
    local parameters=source and source.mathparameters
    local function select(fid,percent,level)
      if not parameters or not source.size or not percent or percent<=0 then return fid end
      -- Word quantizes the selected MATH scale down to half-point sizes.
      -- One sp prevents an exact half-point request rounding down on input.
      local half=.5*65781.76
      local size=math.floor((source.size+1)*percent/100/half)*half
      return script_font(fid,math.floor(size+.5),level)
    end
    script=select(script,parameters and parameters.ScriptPercentScaleDown,1)
    scriptscript=select(scriptscript,parameters and parameters.ScriptScriptPercentScaleDown,2)
    if circumflex then
      text,script,scriptscript=semantic_font(text),semantic_font(script),semantic_font(scriptscript)
    end
    tex.definefont('docxlike@omml@text@font',text)
    tex.definefont('docxlike@omml@script@font',script)
    tex.definefont('docxlike@omml@scriptscript@font',scriptscript)
  end
end
local paint_device_fonts
do
  local d = node.direct
  local getnext, getid, getproperty = d.getnext, d.getid, d.getproperty
  local getfont, setfont, getwidth = d.getfont, d.setfont, d.getwidth
  local getlist, setlist, has_attribute = d.getlist, d.setlist, d.has_attribute
  local getdisc, setdisc = d.getdisc, d.setdisc
  local new, setkern, insert_after = d.new, d.setkern, d.insert_after
  local todirect, tonode = d.todirect, d.tonode
  -- Keep recursive painting in direct nodes; convert only at the public-node
  -- boundary and for the shared LuaTeX-ja packed-box predicate.
  local function paint(head, inside_toc)
    local g, unchanged = head, nil
    while g do
      local following, id = getnext(g), getid(g)
      local properties = getproperty(g)
      local math_object = properties and properties.docxlike_math_object
      if id == GLYPH and not math_object then
        local original = getfont(g)
        local fid = original == unchanged and original or printed_font(original)
        if fid == original then unchanged = original
        else
          local width = getwidth(g)
          setfont(g, fid)
          local kern = new(KERN); setkern(kern, width - getwidth(g))
          head = insert_after(head, g, kern)
        end
      elseif id == DISC and not math_object then
        -- no line break here: the glyphs in replace, such as a hyphen in the text, are printed
        local pre, post, replace = getdisc(g)
        if replace then setdisc(g, pre, post, paint(replace, inside_toc)) end
      elseif id == HLIST and not math_object then
        local list = getlist(g)
        if list then
          local attr = luatexbase.attributes['docxlike@toc@tail@attr']
          local toc = inside_toc or attr and has_attribute(g, attr)
          if toc or is_packed(tonode(g)) then setlist(g, paint(list, toc)) end
        end
      end
      g = following
    end
    return head
  end
  paint_device_fonts = function(head, inside_toc)
    return tonode(paint(todirect(head), inside_toc))
  end
end
-- Flat, unkerned, single-language Latin-1 Word lines use integer-em PDF fonts.
-- Existing single-space/discretionary and non-justified paths retain their
-- line-local device allocator and record-local integer-em PDF emission.
-- Modern expanded multi-space lines can instead realize completed word advances
-- in integer-em units, with natural advances inside each word. That path requires
-- a homogeneous, unexpanded font at an exactly representable printer size and at
-- least one word longer than two glyphs; it also accepts simple Latin Extended
-- and General Punctuation glyphs. Other lines retain their existing realization.
-- Modern non-justified homogeneous-font Latin Extended lines may also normalize
-- only the font encoding; their existing painted positions are retained.
-- Logical node advances are retained;
-- only the printer-font realization changes. No reference positions are read.
-- Gridless, single-language LTR Latin-1 body lines use integer-em PDF fonts.
-- Non-justified, single-space, and discretionary paths keep line-level device distribution and PDF string rounding.
-- Expanded multi-space lines in modern mode can advance whole words in integer em units while keeping natural intra-word advances,
-- restricted to one unscaled font whose size lies exactly on the printer grid and with at least one word over two glyphs.
-- Simple Latin Extended and General Punctuation glyphs are accepted here; other lines stay on the existing path.
-- Modern non-justified single-font Latin Extended lines may also normalize font encoding while preserving glyph positions.
-- Logical node dimensions stay intact without reading reference glyph coordinates; complex objects, code, and explicit kerns use the legacy path.
local latin_device={fonts={},bp=65781.76,pixel=.12*65781.76}
function latin_device.float32(x) return string.unpack('<f',string.pack('<f',x)) end
function latin_device.truncate(x) return math.modf(x) end
-- A uniform grid run can alternate between two printer advances. Round the
-- cumulative advance in pixels, then encode each step in thousandths of the
-- printed em. Near an integral step Word can use constant PDF tracking instead.
function latin_device.grid_step(width,increment,nominal,height,digits)
  local ticks=(width+increment)/latin_device.pixel
  local lower=math.floor(ticks)
  local fraction=ticks-lower
  local distance=math.min(fraction,1-fraction)
  if distance<.25 then
    -- Seven identical initial printer advances predict constant PDF tracking
    -- for uniform digits. Keep the old path when that prefix is ambiguous.
    local nearest=math.floor(ticks+.5)
    if not digits or digits<8 then return end
    if distance*7<.5 then
      nominal=nearest*1000/height
    elseif distance<.2 or (.25-distance)*latin_device.pixel<=1
        or math.abs(nearest/height-nominal/1000)<=.003 then
      -- A near-nominal step can suppress a TJ adjustment until a later glyph.
      return
    end
  end
  local printed=math.floor(height*latin_device.pixel+.5)
  local function advance(n)
    local tj=latin_device.truncate(.5+nominal-n*1000/height)
    return (nominal-tj)*printed/1000
  end
  local small,large=advance(lower),advance(lower+1)
  local error=0
  return function()
    error=error+fraction
    if error>=.5 then error=error-1;return large end
    return small
  end
end
-- For proportional figures the phase entering each digit varies. Weight the
-- two encoded printer advances by the fractional part of the logical step.
function latin_device.figure_steps(it,P,fi)
  local advances={}
  local distinct=0
  for i,g in ipairs(it.glist) do
    if g.font~=fi.source_id or not is_digit(g.char) then return end
    -- Word can set constant tracking from the opening seven steps even
    -- when later figures are proportional. Require diversity in the prefix.
    if i==8 and distinct<3 then return end
    if not advances[g.width] then
      distinct=distinct+1
      local ticks=(g.width+P.char_grid_extra/2)/latin_device.pixel
      local lower=math.floor(ticks)
      local fraction=ticks-lower
      local nominal=math.floor(g.width*1000/fi.source.size+.5)
      local a=latin_device.truncate(.5+nominal-lower*1000/fi.height)
      local b=latin_device.truncate(.5+nominal-(lower+1)*1000/fi.height)
      advances[g.width]=(nominal-a+(a-b)*fraction)*fi.printed/1000
    end
  end
  -- Two-width runs can still use constant tracking for the dominant width.
  if distinct>=3 then return function(g) return advances[g.width] end end
end
function latin_device.uniform_grid(items,first,last,P,raised)
  if not P.balance or P.spacing~=0 or P.align~='left' or P.table_cell or P.toc or not P.ari
      or (P.compat~=14 and P.compat~=15) or P.char_grid_extra<0 then return end
  local it=items[first]
  if first==last and it.kind==3 and it.glist and #it.glist>=3 then
    if it.code or it.discs or it.logical_grid_add or it.fb and it.fb~=0 then return end
    for _,entry in ipairs(it.kerns) do if entry[2]~=0 then return end end
    local glyph=it.glist[1]
    if not is_digit(glyph.char) then return end
    local fi=latin_device.font_info(glyph.font)
    if not fi then return end
    for _,g in ipairs(it.glist) do
      if g.font~=glyph.font or not is_digit(g.char) then return end
      if g.width~=glyph.width then return latin_device.figure_steps(it,P,fi) end
    end
    -- A repeated character alone does not establish tabular figures.
    local count=#it.glist
    for c=48,57 do
      local digit=fi.source.characters[c]
      if not digit or not digit.width or math.abs(digit.width-glyph.width)>1 then count=nil;break end
    end
    return latin_device.grid_step(glyph.width,P.char_grid_extra/2,
      math.floor(glyph.width*1000/fi.source.size+.5),fi.height,count)
  end
  if last-first<2 or it.kind~=0 or not it.size then return end
  local height=math.floor((it.size+1)/latin_device.pixel+.5)
  if height<=0 then return end
  local fid
  for k=first,last do
    local item=items[k]
    if item.kind~=0 or item.size~=it.size or item.symbol or raised(item) or item.gap>0
        or math.abs(item.nw-it.size-P.char_grid_extra)>1 then return end
    local g=item.core
    if g and g.id==HLIST then
      g=g.head
      while g and g.id~=GLYPH do g=g.next end
    end
    if not g or g.id~=GLYPH or math.abs(g.width-it.size)>1 or fid and g.font~=fid then return end
    fid=g.font
  end
  if not fid or not latin_device.font_info(fid) then return end
  return latin_device.grid_step(it.size,P.char_grid_extra,1000,height)
end
-- A tab starts a new PDF text position. Before it, Word tracks the title
-- on the printer grid, including the spaces. Negative TJ operands round
-- towards zero. Keep this paint cursor separate from the logical advances
-- used for line breaking and the tab itself (probe-word-toc-tabs.py).
function latin_device.tab_title(items, first, last, P, raised, delta)
  local pixel, em = latin_device.pixel, P.em
  local ppem = math.floor(em/pixel+.5)
  if ppem<=0 or math.abs(ppem*pixel-em)>1 or P.latin_add<=0 or P.spacing~=0 then return end
  local fid
  if items[last].toc_tail then last=last-1 end
  for k=first,last do
    local it=items[k]
    if it.kind==3 and it.glyphs and not it.code and not it.hangul and not it.discs and not raised(it) then
      fid=fid or it.font
      if not fid or it.size~=em or it.tailfont~=fid or it.font~=fid or not device_latin_run(it) then return end
    elseif it.kind~=4 or it.rigid or it.user then return end
  end
  if not fid or font.getfont(fid).format~='truetype' then return end
  local logical,paint,previous=0,0,0
  local function advance(width,extra)
    logical=logical+width+extra
    local tick=math.floor(logical/pixel+.5)
    local nominal=math.floor(width*1000/em+.5)
    local tj=latin_device.truncate(.5+nominal-(tick-previous)*1000/ppem)
    paint=paint+(nominal-tj)*em/1000
    previous=tick
  end
  local cursor=0
  for k=first,last do
    local it=items[k]
    if it.kind==4 then
      if k>first then
        advance(it.w,P.latin_add+it.nw-it.w-P.space_add+delta[k])
        cursor=cursor+it.nw+delta[k]
      end
    else
      local kerns={}
      for _,entry in ipairs(it.kerns) do
        local prev=entry[1].prev
        if prev then kerns[node.direct.todirect(prev)]=entry[2] end
      end
      for _,g in ipairs(it.glist) do
        g.xoffset=g.xoffset+paint-cursor
        local kern=kerns[node.direct.todirect(g)] or 0
        advance(g.width,P.latin_add+kern)
        cursor=cursor+g.width+P.latin_add+kern
      end
    end
  end
end
-- Word assigns equal CJK advances in printer pixels. Keep the logical kern
-- intact and accumulate the PDF TJ rounding in painted origins only.
function latin_device.spread(units, items, first, last, each, base_of, delta)
  local pixel, em = latin_device.pixel, items[first].size
  if not em or em <= 0 or #units ~= last-first+1 then return end
  local ppem = math.floor(em/pixel+.5)
  if ppem == 0 or math.abs(em-ppem*pixel)>1 then return end
  local base = math.floor(each/pixel+.5)
  local residual = each/pixel-base
  if math.abs(residual)*(#units-1)<=1.5 then return end
  for k=first,last do
    local it=items[k]
    local g=it.core
    if g and g.id==HLIST and is_packed(g) then
      g=g.head
      while g and g.id~=GLYPH do g=g.next end
    end
    if it.kind>2 or it.symbol or not g or g.id~=GLYPH or it.size~=em
        or (k<last and math.abs(base_of(k)+delta[k]-em)>1) then return end
    units[k-first+1].glyph=g
  end
  local error,shift=0,0
  for i=1,#units-1 do
    error=error+residual
    local ahead=i<#units-1 and residual or 0
    local correction=math.abs(error+ahead)>1.5 and latin_device.truncate(error) or 0
    error=error-correction
    local tj=latin_device.truncate(.5-(base+correction)*1000/ppem)
    shift=shift-tj*em/1000-each
    local g=units[i+1].glyph
    g.xoffset=g.xoffset+shift
  end
end
function latin_device.font_info(fid)
  if latin_device.fonts[fid]~=nil then return latin_device.fonts[fid] or nil end
  local source=font.getfont(fid)
  local run=docxlike.run
  if not source or source.format~='truetype' or not source.size or source.size<=0
      or source.hb or source.type=='virtual' or source.mode==2
      or run and run.wscale and run.wscale[fid] and run.wscale[fid]~=1
      or run and run.metric_size and run.metric_size[fid] and math.abs(run.metric_size[fid]-source.size)>1
      or run and run.wadd and run.wadd[fid] and run.wadd[fid]~=0 then
    latin_device.fonts[fid]=false;return
  end
  local height=math.floor((source.size+1)/latin_device.pixel+.5)
  if height<=0 then latin_device.fonts[fid]=false;return end
  local printed=math.floor(height*latin_device.pixel+.5)
  local value={source=source,source_id=fid,height=height,printed=printed,printed_bp=printed/latin_device.bp,
    key=(source.filename or '')..':'..tostring(height)..':'..tostring(source.fullname)}
  latin_device.fonts[fid]=value
  return value
end
function latin_device.realize(value)
  if value.id then return value.id end
  local source,printed=value.source,value.printed
  local copy=font.getcopy(value.source_id)
  -- A font copied after an earlier page has used it must initialize a new
  -- PDF resource, rather than inheriting the source's already-used flag.
  -- Across pages the source font may already be marked used; reset PDF resource flags on the fresh copy.
  copy.used=false
  local ratio=printed/source.size
  -- Distinct internal fullname prevents sharing the old fractional /W resource;
  -- the embedded font's PostScript name, outlines and Unicode maps are retained.
  -- Distinct internal fullname separates this from the fractional /W resource while keeping the embedded PS name, outlines, and ToUnicode map.
  copy.fullname=(source.fullname or source.name or 'TrueType')..'-docxlike-integer-widths'
  copy.size=printed
  for _,c in pairs(copy.characters) do
    if c.width then c.width=math.floor(math.floor(c.width/source.size*1000+.5)*printed/1000+.5) end
    for _,key in ipairs({'height','depth','italic'}) do if c[key] then c[key]=c[key]*ratio end end
  end
  for _,key in ipairs({'space','space_stretch','space_shrink','x_height','quad','extra_space'}) do
    if copy.parameters[key] then copy.parameters[key]=copy.parameters[key]*ratio end
  end
  value.id=font.define(copy)
  if fonts and fonts.hashes and fonts.hashes.identifiers then
    copy.id=value.id
    fonts.hashes.identifiers[value.id]=copy
  end
  return value.id
end
function latin_device.transform(box,allocate_device,single_gap,word_widths,normalize_fallback)
  local units={}
  local position=0
  local last_font
  local last_language
  local line_language
  local unsupported=false
  local extended=false
  local mixed_language=false
  local extended_latin=false
  local pending_split=false
  local function glue_width(n)
    local value=n.width
    if box.glue_sign==1 and n.stretch_order==box.glue_order then value=value+box.glue_set*n.stretch
    elseif box.glue_sign==2 and n.shrink_order==box.glue_order then value=value-box.glue_set*n.shrink end
    return value
  end
  local function collect(head)
    for n in node.traverse(head) do
      if n.id==GLYPH then
        local code=M.code_attr and node.get_attribute(n,M.code_attr)
        -- A uniform run already owns its PDF cursor, including in measured boxes.
        if node.has_attribute(n,docxlike.run.paint_attr) then unsupported=true;return end
        -- The original device path remains Latin-1. Extended simple glyphs
        -- are collected only for the separately guarded word-width path.
        -- Legacy device path remains Latin-1 only; extended simple glyphs apply only to the separately checked whole-word path.
        if n.char>0xff then
          if (word_widths or normalize_fallback) and (n.char<=0x24f or n.char>=0x2000 and n.char<=0x206f) then
            extended=true
            if n.char<=0x24f then extended_latin=true end
          else unsupported=true;return end
        end
        if code and code>0 or (node.getproperty(n) or {}).docxlike_math_object then unsupported=true;return end
        local language=M.language_attr and node.get_attribute(n,M.language_attr) or 0
        if line_language~=nil and language~=line_language then
          if normalize_fallback then mixed_language=true else unsupported=true;return end
        end
        line_language=language
        local fi=latin_device.font_info(n.font)
        if not fi then unsupported=true;return end
        local ch=fi.source.characters[n.char]
        if not ch or not ch.width then unsupported=true;return end
        units[#units+1]={glyph=n,head=head,fi=fi,logical_x=position,
          ideal=n.width/latin_device.pixel,base=math.floor(n.width/fi.source.size*fi.height+.5),
          norm=math.floor(ch.width/fi.source.size*1000+.5),split=pending_split or n.char==0xa0,old_width=n.width,
          language=language}
        -- Word emits a no-break space as its own text record. This resets only
        -- PDF width-error accounting, not the line-local device allocator.
        -- Nonbreaking spaces start a separate paint segment: reset PDF width accumulation without resetting line-level device error.
        pending_split=n.char==0xa0
        position=position+n.width
        last_font=fi
        last_language=units[#units].language
      elseif n.id==DISC then
        local soft=M.soft_hyphen_attr and node.get_attribute(n,M.soft_hyphen_attr)==1
        if not soft and M.soft_hyphen_attr then
          for g in node.traverse(n.pre) do
            if node.get_attribute(g,M.soft_hyphen_attr)==1 then soft=true;break end
          end
        end
        local explicit=n.subtype<=1 or soft
        if explicit then pending_split=true end
        if n.replace then collect(n.replace) end
        if explicit then pending_split=true end
      elseif n.id==GLUE then
        local w=glue_width(n)
        if n.leader then unsupported=true;return end
        if last_font and math.abs(w)>1 then
          local ch=last_font.source.characters[32]
          units[#units+1]={fi=last_font,logical_x=position,ideal=w/latin_device.pixel,
            base=math.floor(w/latin_device.pixel+.5),norm=ch and math.floor(ch.width/last_font.source.size*1000+.5) or 250,
            gap=true,split=pending_split,
            language=M.language_attr and node.get_attribute(n,M.language_attr) or last_language or 0}
          pending_split=false
        elseif not last_font and math.abs(w)>1 and (n.subtype==13 or n.subtype==14) then
          -- Leading text spaces carry state; their font is resolved at the first glyph.
          -- Leading literal spaces also participate in residual tracking; resolve their font on the first glyph.
          units[#units+1]={logical_x=position,ideal=w/latin_device.pixel,
            base=math.floor(w/latin_device.pixel+.5),gap=true,leading=true,
            language=M.language_attr and node.get_attribute(n,M.language_attr) or 0}
        end
        position=position+w
      elseif n.id==KERN then
        if math.abs(n.kern)>1 then unsupported=true;return end
        position=position+n.kern
      elseif n.id==WHATSIT then
        -- Annotation dimensions are not horizontal advances. In particular,
        -- a running link width is a sentinel, not text displacement.
        -- Annotation width is not text advance; auto-width link sentinels must not accumulate into glyph origins.
      elseif (n.id==HLIST or n.id==VLIST) and M.invisible_box(n) then
        -- An empty box of no width, such as the label box a trivlist (verbatim) puts at the start of its
        -- line, sets nothing.
      elseif n.id==HLIST or n.id==VLIST or n.id==MATH then unsupported=true;return
      else position=position+(n.width or 0) end
      if unsupported then return end
    end
  end
  collect(box.head)
  while #units>0 and not units[#units].glyph do units[#units]=nil end
  if unsupported or #units==0 then return end
  local realize_words=false
  if single_gap then
    local count=0
    for _,u in ipairs(units) do if u.gap and not u.leading then count=count+1 end end
    if count~=1 then
      if word_widths and count>1 then realize_words=true else return end
    end
  end
  local normalize_only=normalize_fallback and extended_latin and not mixed_language
  if mixed_language then return end
  if extended and not realize_words and not normalize_only then return end
  for _,u in ipairs(units) do
    if u.leading then
      local fi=units[#units].fi
      for _,g in ipairs(units) do if g.glyph then fi=g.fi;break end end
      local ch=fi.source.characters[32]
      u.fi=fi;u.norm=ch and math.floor(ch.width/fi.source.size*1000+.5) or 250
    end
  end
  if normalize_only then
    -- This path changes font encoding and serialization precision, never the
    -- source line's placement or language-dependent device allocation.
    -- Changes only font encoding and serialization precision without redistributing line positions or language-specific device advances.
    local key=units[1].fi.key
    for _,u in ipairs(units) do
      if u.fi.key~=key or math.abs(u.fi.printed-u.fi.source.size)>1
          or (u.glyph and u.head~=box.head) then return end
    end
    for _,u in ipairs(units) do
      if u.glyph then
        local g=u.glyph
        g.font=latin_device.realize(u.fi)
        local delta=u.old_width-g.width
        if delta~=0 then
          local k=node.new(KERN);k.kern=delta;node.insert_after(u.head,g,k)
        end
        box.head=node.insert_before(box.head,g,docxlike.run.pdf_boundary())
      end
    end
    return
  end
  if realize_words then
    -- Keep natural advances inside a word and quantize the completed advance
    -- in the integer-em font's units. Short-token-only lines retain the prior
    -- realization, as do fonts whose logical and printer sizes differ.
    -- Keep natural intra-word advances while quantizing whole-word advances to integer em units.
    -- Lines with only short tokens or mismatched logical/printer sizes stay on the existing path.
    local key=units[1].fi.key
    local count,maximum=0,0
    local expected=units[1].logical_x
    for _,u in ipairs(units) do
      if u.fi.key~=key or math.abs(u.fi.printed-u.fi.source.size)>1
          or (u.glyph and u.head~=box.head) or math.abs(u.logical_x-expected)>1
          or (u.glyph and (u.glyph.expansion_factor or 0)~=0) then return end
      if u.glyph then
        count=count+1
        expected=u.logical_x+u.old_width
      elseif u.gap then
        maximum=math.max(maximum,count);count=0
        expected=u.logical_x+u.ideal*latin_device.pixel
      end
    end
    if math.max(maximum,count)<3 then return end
    local cursor,advance=units[1].logical_x,0
    local word_unit=units[1].fi.source.size/1000
    for _,u in ipairs(units) do
      if u.glyph then
        u.printed_x=(cursor+advance)/latin_device.bp
        advance=advance+u.old_width
      elseif u.gap then
        cursor=cursor+math.floor(advance/word_unit+1e-6)*word_unit+u.ideal*latin_device.pixel
        advance=0
      end
    end
    for _,u in ipairs(units) do
      if u.glyph then
        local g=u.glyph
        g.font=latin_device.realize(u.fi)
        local delta=u.old_width-g.width
        if delta~=0 then
          local k=node.new(KERN);k.kern=delta
          node.insert_after(u.head,g,k)
        end
        g.xoffset=math.floor(u.printed_x*latin_device.bp-u.logical_x+.5)
        -- Start a fresh text object so fractional natural advances are not
        -- serialized through integer-em TJ adjustments at a 0.012bp quantum.
        -- Keep sub-em precision in a new text object so TJ integer adjustments do not re-quantize positions to 0.012bp.
        box.head=node.insert_before(box.head,g,docxlike.run.pdf_boundary())
      end
    end
    return
  end
  if not allocate_device then
    -- Legacy and ragged justified lines retain their already allocated positions.
    -- Integer CID widths remove the renderer-dependent truncation of fractional /W.
    -- Legacy modes and final justified lines preserve existing coordinates while avoiding renderer truncation differences on fractional CID widths.
    for _,u in ipairs(units) do
      if u.glyph then
        local g=u.glyph
        g.font=latin_device.realize(u.fi)
        local delta=u.old_width-g.width
        if delta~=0 then
          local k=node.new(KERN);k.kern=delta
          node.insert_after(u.head,g,k)
        end
      end
    end
    return
  end
  local target,device=0,0
  for i,u in ipairs(units) do
    u.device_origin=device
    target=target+u.ideal
    device=device+u.base
    local error=target-device
    local following=units[i+1]
    local ahead=following and following.ideal-following.base or 0
    local correction=math.abs(error+ahead)>1.5+1e-10 and latin_device.truncate(error) or 0
    device=device+correction
    u.dx=u.base+correction
  end
  local origin=units[1].logical_x/latin_device.bp
  local cursor=origin
  local first=1
  while first<=#units do
    local last=first
    while last<#units and units[last+1].fi.key==units[first].fi.key
        and units[last+1].language==units[first].language and not units[last+1].split do last=last+1 end
    local nominal,wanted,sw,sd=0,0,0,0
    if first>1 then
      -- A record's origin belongs to the logical layout, before pixel cell
      -- allocation. Reusing the coarser device cursor loses the run phase.
      -- Start each paint segment at the logical layout coordinate rather than substituting coarser accumulated device positions.
      cursor=(units[first].logical_x+(units[first].glyph and units[first].glyph.xoffset or 0))/latin_device.bp
    end
    for i=first,last do
      local u=units[i]
      u.printed_x=cursor
      cursor=cursor+u.norm*u.fi.printed_bp/1000
      nominal=latin_device.float32(nominal+latin_device.float32(u.norm/1000))
      wanted=latin_device.float32(wanted+latin_device.float32(u.dx/u.fi.height))
      sw,sd=sw+u.norm,sd+u.dx
      if last-first+1>2 and i<last and math.abs(latin_device.float32(nominal-wanted))>latin_device.float32(.003) then
        local numerator=sw*u.fi.height-sd*1000
        local adjustment=latin_device.truncate((2*numerator+u.fi.height)/(2*u.fi.height))
        cursor=cursor-adjustment*u.fi.printed_bp/1000
        nominal,wanted,sw,sd=0,0,0,0
      end
    end
    first=last+1
  end
  for _,u in ipairs(units) do
    if u.glyph then
      local g=u.glyph
      g.font=latin_device.realize(u.fi)
      local delta=u.old_width-g.width
      if delta~=0 then
        local k=node.new(KERN);k.kern=delta
        node.insert_after(u.head,g,k)
      end
      g.xoffset=math.floor(u.printed_x*latin_device.bp-u.logical_x+.5)
    end
  end
end
local note_reflow = {active = {}}
function note_reflow.release(data)
  if data and data.source then
    node.flush_list(data.source)
    data.source = nil
    note_reflow.active[data] = nil
  end
end
-- finish_pdffile and not stop_run: LuaTeX drops its closing lines in the log,
-- "Output written on" among them, as soon as anything is in stop_run.
luatexbase.add_to_callback('finish_pdffile', function()
  for data in pairs(note_reflow.active) do note_reflow.release(data) end
end, 'docxlike.note-reflow')
local function paint_word_lines(head)
  for n,id in traverse(head) do
    id=id or n.id
    if id==HLIST or id==VLIST then
      local properties=node.getproperty(n) or {}
      if properties.docxlike_note_reflow_last then
        note_reflow.release(properties.docxlike_note_reflow_last)
      end
      if properties.docxlike_device_fonts then
        if properties.docxlike_latin_device_fonts then
          latin_device.transform(n,properties.docxlike_latin_device_allocate,properties.docxlike_latin_device_single_gap,properties.docxlike_latin_device_word_widths,properties.docxlike_latin_device_normalize)
          properties.docxlike_latin_device_fonts=nil
          properties.docxlike_latin_device_allocate=nil
          properties.docxlike_latin_device_single_gap=nil
          properties.docxlike_latin_device_word_widths=nil
          properties.docxlike_latin_device_normalize=nil
        end
        n.head=paint_device_fonts(n.head)
        local geometry=properties.docxlike_geometry_trace
        if geometry and type(M._geometry_observer)=='function' then
          geometry.printed=geometry_snapshot(n.head,n.shift or 0,n)
          M._geometry_observer('printed',geometry)
          properties.docxlike_geometry_trace=nil
        end
        properties.docxlike_device_fonts=nil
        node.setproperty(n,properties)
      elseif n.head then paint_word_lines(n.head) end
    end
  end
end
luatexbase.add_to_callback('pre_shipout_filter',function(head)
  paint_word_lines(head)
  return true
end,'docxlike.linebreak.device-fonts')
if luatexbase.declare_callback_rule then
  luatexbase.declare_callback_rule('pre_shipout_filter','docxlike.linebreak.device-fonts','after','docxlike.run')
  luatexbase.declare_callback_rule('pre_shipout_filter','docxlike.run.links','after','docxlike.linebreak.device-fonts')
end
local getbool
local function read_kern_table(filename, subfont)
  local fh = io.open(filename, "rb")
  if not fh then return nil end
  local hdr = fh:read(12)
  if hdr and hdr:sub(1, 4) == "ttcf" then
    fh:seek("set", 12 + 4 * ((subfont or 1) - 1))
    local base = string.unpack(">I4", fh:read(4))
    fh:seek("set", base); hdr = fh:read(12)
  end
  if not hdr or #hdr < 12 then fh:close(); return nil end
  local n = string.unpack(">I2", hdr, 5)
  local dir = fh:read(16 * n)
  local kern, head
  for i = 0, n - 1 do
    local tag, _, off, len = string.unpack(">c4I4I4I4", dir, 1 + 16 * i)
    if tag == "kern" then kern = { off, len } elseif tag == "head" then head = off end
  end
  if not kern or not head then fh:close(); return nil end
  fh:seek("set", head + 18)
  local upem = string.unpack(">I2", fh:read(2))
  fh:seek("set", kern[1])
  local data = fh:read(kern[2])
  fh:close()
  local version, ntab = string.unpack(">I2I2", data, 1)
  if version ~= 0 then return nil end
  local t, pos = {}, 5
  for _ = 1, ntab do
    local _, len, cov = string.unpack(">I2I2I2", data, pos)
    if cov >> 8 == 0 and cov & 7 == 1 then
      local np = string.unpack(">I2", data, pos + 6)
      local q = pos + 14
      for _ = 1, np do
        local l, r, v = string.unpack(">I2I2i2", data, q)
        local row = t[l]
        if not row then row = {}; t[l] = row end
        row[r] = (row[r] or 0) + v
        q = q + 6
      end
    end
    pos = pos + len
  end
  return t, upem
end
-- With GPOS kerning luaotfload kerns the glyphs, but pairs with a space still come from the kern table.
local function kern_pairs(fid, space, ansi)
  if ansi == nil then ansi = getbool("g_docxlike_ansi_kerning_bool") == true end
  local cache_key = fid * 4 + (ansi and 2 or 0) + (space and 1 or 0)
  local v = kerncache[cache_key]
  if v ~= nil then return v end
  v = false
  local f = font.getfont(fid)
  local gpos = f and f.resources and f.resources.features and f.resources.features.gpos
  local shaped = gpos and gpos.kern and f.shared and f.shared.features and f.shared.features.kern
  if f and f.filename and f.size and not is_cjk_font(fid) and (ansi or space or not shaped) then
    local sub = f.subfont or (f.specification and f.specification.sub)
    local key = f.filename .. ":" .. tostring(sub)
    local raw = kernfile[key]
    if raw == nil then
      local ok, t, upem = pcall(read_kern_table, f.filename, sub)
      raw = (ok and t and upem) and { t, upem } or false
      kernfile[key] = raw
    end
    -- the table is by glyph index; space and no-break space share a glyph
    if raw then v = { pairs = raw[1], scale = f.size / raw[2], chars = f.characters or {} } end
  end
  kerncache[cache_key] = v
  return v
end
local function kern_value(t, a, b)
  if not t then return 0 end
  local ca, cb = t.chars[a], t.chars[b]
  local r = ca and cb and ca.index and t.pairs[ca.index]
  local val = r and r[cb.index]
  return val and math.floor(val * t.scale + 0.5) or 0
end
local function pair_kern(fid, a, b)
  return kern_value(kern_pairs(fid, a == 32 or b == 32), a, b)
end
M.pair_kern = pair_kern
-- empty zero-width boxes (anchors, empty \hbox{}) are skipped when looking at a space's neighbours
local function invisible_box(b)
  if b.width ~= 0 then return false end
  local function empty(list)
    for x in node.traverse(list) do
      local id = x.id
      if id == GLYPH or (id == RULE and x.width ~= 0) or id == MATH then return false end
      if (id == HLIST or id == VLIST) and not (x.width == 0 and empty(x.head)) then return false end
      if id == DISC and not (empty(x.pre) and empty(x.post) and empty(x.replace)) then return false end
    end
    return true
  end
  return empty(b.head)
end
M.invisible_box = invisible_box
-- \@esphack leaves -1sp and +1sp glue after \label and \index
local SP_NOISE = 2
-- hyperref removes and restores the preceding space around an anchor; treat it as the same space
local function fold_lastskip(head)
  for g in node.traverse_id(GLUE, head) do
    local h = g.next
    if g.subtype == 0 and g.width < 0 and h and h.id == GLUE and h.subtype == 0 then
      local q = g.prev
      while q and (q.id == PENALTY or q.id == WHATSIT or q.id == MARK) do q = q.prev end
      if q and q.id == GLUE and q.width == -g.width and q.stretch == -g.stretch and q.shrink == -g.shrink
          and h.stretch == q.stretch and h.shrink == q.shrink
          and h.stretch_order == q.stretch_order and h.shrink_order == q.shrink_order then
        g.width, g.stretch, g.shrink = 0, 0, 0
        h.width, h.stretch, h.shrink = 0, 0, 0
      end
    end
  end
end
local function kern_enabled(n)
  if not M.kern_attr then return true end
  local v = node.get_attribute(n, M.kern_attr)
  return v == nil or v ~= 0
end
-- kerning between two Latin glyphs of the same font
local fletter
local harfcache = {}
local function harf(fid)
  local v = harfcache[fid]
  if v == nil then
    local f = font.getfont(fid)
    v = (f and f.hb) and true or false
    harfcache[fid] = v
  end
  return v
end
local function legacy_kern(head,tracked_only)
  local lastg, mid = nil, nil
  local ansi = getbool("g_docxlike_ansi_kerning_bool") == true
  local cached_font, ordinary_pairs, space_pairs
  local D = node.direct
  local getid, getnext, getfont, getchar, getsubtype = D.getid, D.getnext, D.getfont, D.getchar, D.getsubtype
  local getkern, setkern, todirect, tonode = D.getkern, D.setkern, D.todirect, D.tonode
  local get_attribute, kern_attr = D.get_attribute, M.kern_attr or luatexbase.attributes['docxlike@kern@attr']
  local last_fid
  local function process(list)
    local n = list
    while n do
      local id = getid(n)
      if id == GLYPH then
        local fid = getfont(n)
        if lastg and last_fid == fid and (not tracked_only or fletter(fid)~=0) then
          if cached_font ~= fid then
            cached_font, ordinary_pairs, space_pairs = fid, nil, nil
          end
          local replace, k = false, 0
          local enabled = not kern_attr or get_attribute(lastg, kern_attr) ~= 0
          if ansi then
            if ordinary_pairs == nil then ordinary_pairs = kern_pairs(fid, false, ansi) end
            replace = ordinary_pairs
          end
          if enabled then
            local a, b = getchar(lastg), getchar(n)
            if a == 32 or b == 32 then
              if space_pairs == nil then space_pairs = kern_pairs(fid, true, ansi) end
              k = kern_value(space_pairs, a, b)
            else
              if ordinary_pairs == nil then ordinary_pairs = kern_pairs(fid, false, ansi) end
              k = kern_value(ordinary_pairs, a, b)
            end
          end
          -- ANSI pairs replace GPOS pairs, otherwise a font with both tables is kerned twice
          if mid and replace then
            setkern(mid, fletter(fid) + k)
          elseif mid and not enabled and not harf(fid) then
            -- kerning off: keep only the letter-spacing part. Leave HarfBuzz-shaped fonts alone,
            -- their positioning is all in these kerns
            setkern(mid, fletter(fid))
          elseif k ~= 0 and enabled then
            if mid then
              setkern(mid, getkern(mid) + k)
            else
              local kn = D.new(KERN, 0); setkern(kn, k)
              -- the previous glyph may be in a discretionary; insert in this list
              list = D.insert_before(list, n, kn)
            end
          end
        end
        lastg, last_fid, mid = n, fid, nil
      elseif id == KERN and getsubtype(n) == 0 and lastg and not mid then
        mid = n
      elseif id == DISC then
        -- only empty replacements are transparent
        local disc = tonode(n)
        if disc.replace then disc.replace = tonode(process(todirect(disc.replace))) end
      else
        lastg, mid = nil, nil
      end
      n = getnext(n)
    end
    return list
  end
  return tonode(process(todirect(head)))
end
-- With font tracking, luaotfload can omit legacy pairs. Restore them before
-- letterspacing and leave existing GPOS pairs and explicit kerning-off alone.
M.legacy_kern = legacy_kern
local lscache = {}
fletter = function(fid)
  local v = lscache[fid]
  if not v then
    local f = font.getfont(fid)
    local kc = f and f.properties and f.properties.kerncharacters
    v = 0
    if kc and kc ~= "max" and f.parameters and f.parameters.quad then v = kc * f.parameters.quad end
    lscache[fid] = v
  end
  return v
end

local function nodewidth(g)
  local id = g.id
  if id == GLYPH or id == HLIST or id == VLIST or id == RULE then return g.width
  elseif id == GLUE then return g.width
  elseif id == KERN then return g.kern
  elseif id == DISC then
    local w = 0
    for h in traverse(g.replace) do if h.id == GLYPH then w = w + h.width elseif h.id == KERN then w = w + h.kern end end
    return w
  else return 0 end
end
geometry_snapshot=function(head,origin,box)
  local result={glyphs={},opaque_boxes={}}
  local bp=65781.76
  local function width(g,parent)
    local w=nodewidth(g)
    if g.id==GLUE and parent then
      if parent.glue_sign==1 and g.stretch_order==parent.glue_order then w=w+parent.glue_set*g.stretch
      elseif parent.glue_sign==2 and g.shrink_order==parent.glue_order then w=w-parent.glue_set*g.shrink end
    end
    return w
  end
  local function walk(list,position,parent)
    for g in traverse(list) do
      if g.id==GLYPH then
        local f=font.getfont(g.font) or {}
        local c=f.characters and f.characters[g.char]
        result.glyphs[#result.glyphs+1]={char=g.char,text=trace_char(g.char),font_id=g.font,
          font_name=f.psname or f.fullname or f.name or '',font_file=tostring(f.filename or ''),
          subfont=tonumber(f.subfont) or 0,size_bp=(f.size or 0)/bp,
          x_bp=(position+g.xoffset)/bp,xoffset_bp=g.xoffset/bp,yoffset_bp=g.yoffset/bp,
          advance_bp=g.width/bp,font_advance_bp=c and c.width and c.width/bp or nil}
      elseif g.id==HLIST and is_packed(g) then
        walk(g.head,position,g)
      elseif g.id==DISC then
        walk(g.replace,position,nil)
      elseif g.id==HLIST or g.id==VLIST then
        result.opaque_boxes[#result.opaque_boxes+1]={x_bp=position/bp,width_bp=g.width/bp,
          math_object=(node.getproperty(g) or {}).docxlike_math_object==true}
      end
      position=position+width(g,parent)
    end
    return position
  end
  result.end_x_bp=walk(head,origin or 0,box)/bp
  return result
end
local function spanwidth(it)
  local w = 0
  local g = it.first
  while g do w = w + nodewidth(g); if g == it.last then break end; g = g.next end
  return w
end
local function punctuation_ink(it)
  local g=it.core
  if g and g.id==HLIST then
    g=g.head
    while g and g.id~=GLYPH do g=g.next end
  end
  local f=g and g.id==GLYPH and font.getfont(g.font)
  local raw=f and f.shared and f.shared.rawdata
  local desc=raw and raw.descriptions and raw.descriptions[g.char]
  local bounds=desc and desc.boundingbox
  if bounds and f.units_per_em then
    return f.size*bounds[1]/f.units_per_em,f.size*bounds[3]/f.units_per_em
  end
end

-- first and last glyph of a box (nested boxes too); glue outside them means the box has no edge character
local function box_ends(b)
  local hd, tl, lead_glue, trail_glue
  local function walk(list)
    for g in traverse(list) do
      if g.id == GLYPH then
        if not hd then hd = g.char end
        tl = g.char; trail_glue = false
      elseif (g.id == HLIST or g.id == VLIST) and g.shift == 0 then
        walk(g.list)
      elseif g.id == GLUE and g.width ~= 0 then
        if not hd then lead_glue = true end
        trail_glue = true
      end
    end
  end
  walk(b.list)
  if lead_glue then hd = nil end
  if trail_glue then tl = nil end
  return hd, tl, lead_glue or trail_glue
end

-- Split the node list into items: 0 CJK character, 1 closing bracket, 2 opening bracket, 3 Latin run or box,
-- 4 space. Each item records its width, size and first/last characters; letter-spacing kerns are not counted
-- and are reset when the line is set. CJK symbols that are not Han characters take one cell, with no
-- CJK-Latin space around them.
local toc_tail_attr = luatexbase.attributes["docxlike@toc@tail@attr"]
local url_attr = luatexbase.attributes["docxlike@url@attr"]
-- fixed properties of a character, kept after the first look
local wide_char = setmetatable({}, {__index = function(t, c) local v = is_wide(c); t[c] = v; return v end})
local latin_char = setmetatable({}, {__index = function(t, c)
  local v = (latinish[c] or is_hangul(c)) and true or false; t[c] = v; return v end})
local function tokenize(head, split_code, nogrid, done_attr)
  local D = node.direct
  local todirect, tonode, getnext, getid = D.todirect, D.tonode, D.getnext, D.getid
  local getchar, getfont, getwidth, set_attribute = D.getchar, D.getfont, D.getwidth, D.set_attribute
  local items = {}
  local run = nil
  local lastsize, lastfont = nil, nil
  local function flush_run()
    if run then items[#items + 1] = run; run = nil end
  end
  local function put(kind, first, last, w, c, size)
    flush_run()
    -- the empty fields reserve room for what the later passes store
    local it = { kind = kind, first = first, last = last, core = last, w = w, c = c, size = size or lastsize or tex.sp("1em"),
      gn = nil, run_spacing = nil, open_pair_next = nil, paired = nil, nw = nil, spot = nil, gap = nil, full = nil, spanw = nil, adj = nil }
    items[#items + 1] = it
    return it
  end
  local function attach(n)
    if run then run.last = n elseif #items > 0 then items[#items].last = n end
  end
  local function is_code(g)
    return M.code_attr and (node.get_attribute(g, M.code_attr) or 0) ~= 0
  end
  local function addglyph(n, c, w, fid)
    local code = is_code(n)
    if split_code and run and (not not run.code) ~= (not not code) then flush_run() end
    local size = fsize(fid)
    lastsize = size; lastfont = fid
    if not run then
      run = { kind = 3, first = n, last = n, gw = 0, gn = 0, kw = 0, head = c, tail = c, kerns = {}, glist = {},
              size = size, head_w = w, second_w = 0, tail_w = w, c = c, fb = fake_bold(n), font = fid }
    end
    run.tailfont = fid
    run.hangul = run.hangul or (is_hangul(c) and is_cjk_font(fid))
    local source = M.cluster_start_attr and node.get_attribute(n,M.cluster_start_attr) or c
    run.thai = run.thai or (source and source >= 0xE00 and source <= 0xE7F)
    if code then run.code = true end
    run.last = n; run.core = n; run.gw = run.gw + w; run.gn = run.gn + 1; run.tail = c; run.tail_w = w
    if run.gn == 2 then run.second_w = w end
    run.glist[#run.glist + 1] = n
    -- only the last Latin closing punctuation hangs
    run.tail_hang = latin_hang(c) and w or 0
  end
  local function putja(n, c, w, size, glyph, fid)
    lastsize = size
    local it
    if closers[c] or (old_wide_hang[c] and (M.compat or 15) ~= 15) then it = put(1, n, n, size, c, size)
    elseif openers[c] then it = put(2, n, n, size, c, size)
    elseif not wide_char[c] then
      it = put((kinsoku_of(n).start[c] and not connectors[c]) and 1 or 0, n, n, w, c, size)
      it.symbol = true
    -- A Hangul syllable keeps the width docxlike-text gave its box: its own advance
    -- unless another syllable follows.
    elseif c >= 0xAC00 and c <= 0xD7A3 and glyph ~= n and w ~= size then it = put(0, n, n, w, c, size)
    else it = put(0, n, n, size, c, size) end
    -- Keep the original punctuation class even when the placeholder is narrow.
    if glyph and glyph ~= n and w ~= size and glyph.width == 0 and glyph.next
        and glyph.next.id == GLYPH then it.w = w end
    if glyph==n then it.fb = fake_bold(n) end
    local R=docxlike.run
    it.run_spacing=glyph and R and R.wadd and R.wadd[fid or glyph.font] or 0
    it.cell_spacing=nil
    if glyph==n and not it.symbol and it.run_spacing==0 and R.spacing_attr and docxlike.text then
      it.cell_spacing=node.has_attribute(n,R.spacing_attr)
      if it.cell_spacing then it.run_spacing=it.cell_spacing end
    end
    return it
  end
  fold_lastskip(head)
  M.wordwrap_attr = M.wordwrap_attr or luatexbase.attributes["docxlike@wordwrap@attr"]
  -- Characters that shared an attribute list share the changed one. Two nodes
  -- outside the text keep both lists, so neither number is used again here.
  local getlist, setlist = D.getattributelist, D.setattributelist
  local plain_list, done_list, plain_node, done_node
  local function set_done(g)
    local list = getlist(g)
    if not list then set_attribute(g, done_attr, 1); return end
    if list ~= plain_list then
      if not plain_node then plain_node, done_node = D.new(PENALTY), D.new(PENALTY) end
      setlist(plain_node, list); setlist(done_node, list); set_attribute(done_node, done_attr, 1)
      plain_list, done_list = list, getlist(done_node)
    end
    setlist(g, done_list)
  end
  local dn = todirect(head)
  local indent = 0
  local strut_h, strut_d = 0, 0
  local lead = nil   -- nodes before the first item (link starts), kept on the first line
  while dn do
    local n, id = tonode(dn), getid(dn)
    local nxt = getnext(dn)
    if #items == 0 and not run and not lead and id ~= LOCALPAR and not (id == HLIST and n.subtype == 3) then lead = n end
    if id == LOCALPAR then
    elseif id == HLIST and n.subtype == 3 then
      -- the indent box is placed separately when the line is set
      indent = n.width
      lead = nil
    elseif id == GLYPH then
      local c, fid = getchar(dn), getfont(dn)
      -- Hangul words are space-delimited even outside Korean text
      if is_cjk_font(fid) and not latin_char[c] then
        if done_attr then set_done(dn) end
        putja(n, c, getwidth(dn), fsize(fid), n, fid)
      else
        if done_attr then set_done(dn) end
        -- Keep Latin-font punctuation with its neighbours for soft_split
        -- when word wrapping follows the glyph's language instead of dash rules.
        local own_run = latinish[c] or ((c == 0x2010 or c == 0x2012) and (M.compat or 15) >= 14)
        if own_run and M.wordwrap_attr and node.get_attribute(n, M.wordwrap_attr) == 1 and not is_cjk_font(fid) then
          own_run = false
        end
        if own_run then flush_run() end
        addglyph(n, c, getwidth(dn), fid)
        if own_run then flush_run() end
      end
    elseif id == HLIST and toc_tail_attr and node.get_attribute(n,toc_tail_attr)==1 then
      local it=put(3,n,n,n.width,nil)
      it.rigid=true; it.toc_tail=n
    elseif id == HLIST and is_packed(n) then
      local g = n.head
      while g and g.id ~= GLYPH do g = g.next end
      local c = g and g.char or 0
      if g and docxlike.text and docxlike.text.actual_text_used then
        local properties=node.getproperty(g)
        c=properties and properties.docxlike_text_character or c
      end
      local size = g and fsize(g.font) or lastsize or tex.sp("1em")
      -- luatexja boxes punctuation at half a cell with the other half in the following glue. The middle dot
      -- is boxed at half a cell too, but Word uses the font's advance (a full cell in SimSun).
      local it = putja(n, c, n.width, size, g)
      if c == 0xB7 and g then
        local fd = font.getfont(g.font)
        local ch = fd and fd.characters and fd.characters[c]
        local real = ch and ch.width or size
        if real > n.width then it.w = real; it.midpad = n.width end
      end
    elseif id == GLUE then
      if is_cjk_spacing(n) then
        if #items > 0 and not run and (items[#items].kind == 1 or items[#items].kind == 2) and not items[#items].jfmglue then
          items[#items].last = n; items[#items].jfmglue = n
        else
          attach(n)
        end
      elseif n.subtype == 13 or n.subtype == 14 then
        if n.width == 0 and run and run.thai then
          attach(n)
        else
        -- zero-width word-boundary glue from Babel is a break point, not a space;
        -- real spaces take the font's own space width
        local sf = M.spacefont_attr and node.get_attribute(n, M.spacefont_attr)
        if not sf or sf <= 0 then sf = lastfont end
        -- character scale and small caps apply to the space too
        local R = docxlike.run
        local sk = sf and R.scale_attr and node.get_attribute(n, R.scale_attr) or 100
        local sc = sf and R.smallcaps_attr and node.get_attribute(n, R.smallcaps_attr) == 1
        local cs = sf and R.spacing_attr and node.get_attribute(n, R.spacing_attr) or 0
        if sk ~= 100 or sc or cs ~= 0 then sf = R.derived_font(sf, sk, sc, cs) end
        if M.trace then
          local a,b=sf and font.getfont(sf),lastfont and font.getfont(lastfont)
          trace('SPACE source=%s last=%s width=%.6f lastwidth=%.6f',
            a and a.fullname or '?',b and b.fullname or '?',
            (sf and fspace(sf) or 0)/65781.76,(lastfont and fspace(lastfont) or 0)/65781.76)
        end
        local boundary = n.width == 0
        local w = boundary and 0 or (sf and fspace(sf) or 0)
        if not boundary and w <= 0 then w = n.width end
        local it = put(4, n, n, w, nil, sf and fsize(sf))
        it.sfont, it.boundary = sf, boundary
        end
      elseif n.subtype == 0 and n.width > SP_NOISE then
        if M.balanced_space_attr and node.get_attribute(n,M.balanced_space_attr)==1 then
          -- a space widened by the formatting layer is still a word space
          local it = put(4,n,n,n.width,nil)
          it.sbcs=true
          it.sfont=M.spacefont_attr and node.get_attribute(n,M.spacefont_attr) or lastfont
        else
          -- explicit \hskip: a break point with its own width
          local it = put(4, n, n, n.width, nil)
          it.user = true; it.rigid = true
          it.note_mark_space = (node.getproperty(n) or {}).docxlike_note_mark_space
        end
      else
        attach(n)
      end
    elseif id == KERN and #items == 0 and not run then
      -- a kern at the start of the paragraph is the first-line indent: merge it into the indent
      indent = indent + n.kern
      n.kern = 0
    elseif id == KERN then
      if run then
        run.last = n
        if n.subtype == 0 then
          -- a font kern minus the letter-spacing part is a kerning pair
          local real = n.kern - (lastfont and fletter(lastfont) or 0)
          if math.abs(real) < 16 then real = 0 end
          run.kerns[#run.kerns + 1] = { n, real }
          run.kw = run.kw + real
        else
          run.kw = run.kw + n.kern; run.core = n
        end
      else
        attach(n)
      end
    elseif id == DISC then
      -- an explicit hyphen is a discretionary with the glyph in replace
      local w, c, code, kw, fontid, kerns = 0, nil, false, 0, lastfont, {}
      for g in traverse(n.replace) do
        if g.id == GLYPH then
          w = w + g.width; c = g.char; code = code or is_code(g); fontid = g.font
        elseif g.id == KERN then
          local real = g.kern
          if g.subtype == 0 then
            real = real - (fontid and fletter(fontid) or 0)
            if math.abs(real) < 16 then real = 0 end
            kerns[#kerns + 1] = {g, real}
          end
          kw = kw + real
        end
      end
      local optional_break = not c and run and n.pre and not n.post
        and (n.subtype <= 1 or getbool("g_docxlike_format_hyphen_bool"))
      if c and code and n.prev then
        -- hyphens in code: undo the discretionary; soft_split adds the break points
        local rep = n.replace
        n.replace = nil
        local prev, after = n.prev, n.next
        local tail = node.tail(rep)
        prev.next = rep; rep.prev = prev
        tail.next = after; if after then after.prev = tail end
        n.next = nil; n.prev = nil
        node.free(n)
        nxt = todirect(rep)
      elseif c then
        local size = lastsize or tex.sp("1em")
        if not run then
          run = { kind = 3, first = n, last = n, gw = 0, gn = 0, kw = 0, head = c, tail = c, kerns = {}, glist = {},
                  size = size, head_w = w, second_w = 0, tail_w = w, c = c }
        end
        run.last = n; run.core = n; run.gw = run.gw + w; run.gn = run.gn + 1; run.tail = c; run.tail_w = w
        if run.gn == 2 then run.second_w = w end
        run.discs = run.discs or {}; run.discs[#run.discs + 1] = n
        run.tail_hang = 0
      else
        attach(n)
        if optional_break then
          local pre, replacement = 0, 0
          for g in traverse(n.pre) do pre = pre + nodewidth(g) end
          for g in traverse(n.replace) do replacement = replacement + nodewidth(g) end
          run.core = n
          run.hyphen_disc = n
          run.hyphen_delta = pre - replacement
        end
      end
      if run and not code then
        run.kw = run.kw + kw
        for _, entry in ipairs(kerns) do run.kerns[#run.kerns + 1] = entry end
      end
      if c == 45 and not code then flush_run() end
      if optional_break then flush_run() end
    elseif id == PENALTY then
      -- explicit break points inside a run (\allowbreak, url): end the run here
      attach(n)
      if D.getpenalty(dn) <= -10000 then items.forced = true end
      if run and n.penalty < 10000 then flush_run() end
    elseif id == RULE then
      if n.width == 0 then
        -- a zero-width rule is the formatting layer's strut; luatexja's per-character rule (subtype 3) is not
        if n.subtype == 0 and n.height > strut_h then strut_h = n.height; strut_d = n.depth end
        attach(n)
      else
        local it = put(3, n, n, n.width, nil)
        it.rigid = true; it.frame = true
      end
    elseif id == MATH then
      items.forced = true
      -- inline math is rigid, but keep the break points TeX left inside it (url sets addresses as math and
      -- breaks after / and .): split at penalties below 10000
      flush_run()
      local size = lastsize or tex.sp("1em")
      local first = n
      local m = n.next
      local last = n
      -- an address is text to Word: its first and last characters decide the spaces beside it
      local url = url_attr and node.has_attribute(n, url_attr)
      local from, hd, tl, tail_font = #items + 1
      while m do
        if url and m.id == GLYPH then hd = hd or m.char; tl, tail_font = m.char, m.font end
        if m.id == PENALTY and m.penalty < 10000 then
          items[#items + 1] = { kind = 3, first = first, last = m, core = m.prev, w = node.dimensions(first, m),
                                math = true, rigid = true, frame = true, size = size }
          first = m.next
        elseif m.id == MATH then
          break
        end
        last = m
        m = m.next
      end
      if m then last = m end
      items[#items + 1] = { kind = 3, first = first, last = last, core = last, w = node.dimensions(first, last.next),
                            math = true, rigid = true, frame = true, size = size }
      items[from].head, items[#items].tail, items[#items].tail_font = hd, tl, tail_font
      nxt = last.next and todirect(last.next)
    elseif (id == HLIST or id == VLIST) and invisible_box(n) then
      attach(n)
    elseif id == HLIST or id == VLIST then
      flush_run()
      -- boxes (\mbox, underline, siunitx): their edge glyphs decide the spaces beside them; raised boxes get none
      local hd, tl, padded
      if n.shift == 0 then hd, tl, padded = box_ends(n) end
      items[#items + 1] = { kind = 3, first = n, last = n, core = n, w = n.width, rigid = true, frame = true,
                            inline_object = id==HLIST and n.width>0 and n.shift==0 and not (hd or tl or padded),
                            head = hd, tail = tl, size = lastsize or tex.sp("1em") }
    else
      attach(n)
    end
    dn = nxt
  end
  if plain_node then D.free(plain_node); D.free(done_node) end
  flush_run()
  for i, it in ipairs(items) do
    if it.kind == 3 and it.gn then it.w = it.gw + it.kw; it.glyphs = true else it.gn = it.gn or 0 end
    -- Tests: w-p/paragraph/inline-object-latin
    -- A word and a drawing share a break and expansion boundary only
    -- when no penalty, kern or other material separates them.
    if it.inline_object then
      local l,r=items[i-1],items[i+1]
      if l and l.glyphs and is_latin_letter(l.tail) and l.core.next==it.core then l.drawing_edge=true end
      if r and r.gn and is_latin_letter(r.head) and it.core.next==r.first then it.drawing_edge=true end
    end
  end
  if lead and items[1] and items[1].first ~= lead then items[1].first = lead end
  return items, indent, strut_h, strut_d
end

-- kerning is on unless the attribute is 0
local function kern_on(it)
  if not M.kern_attr or not it.core then return true end
  local v = node.get_attribute(it.core, M.kern_attr)
  return v == nil or v ~= 0
end

-- CJK-Latin space: a quarter of the size plus a fifth of the grid increment; in mode 15 the increment part is
-- max(inc/5, (inc - 0.26bp)*0.46), at most 0.2bp. Superscripts and subscripts get none.
local va_attr = luatexbase.attributes["docxlike@va@attr"]
local vaja_attr = luatexbase.attributes["docxlike@vaja@attr"]
local function raised(it)
  if not it then return false end
  local g = (it.glist and it.glist[1]) or it.core
  if not g or g.id ~= GLYPH then return false end
  local a = va_attr and node.get_attribute(g, va_attr)
  local j = vaja_attr and node.get_attribute(g, vaja_attr)
  return (a ~= nil and a ~= 0) or (j ~= nil and j ~= 0)
end
-- Word spaces Han from a letter (Latin, Greek, Cyrillic) by DE and from a digit by DN;
-- punctuation and symbols in the Latin font get neither (tools/probe-word-mixed-spacing.py).
-- On the CJK side Word spaces ideographs, kana and Hangul only: not a CJK mark, ー or 々,
-- or a full-width letter (the test of docxlike-text and of \__docxlike_cjk_spaced:n).
-- Measured without a grid; on a grid the space is left as it was, as the TeX path does.
local function cjk_spaced(P, c)
  if P.grid then return true end
  return c ~= nil and not (c >= 0x3000 and c <= 0x303F) and not (c >= 0xFE10 and c <= 0xFE6F)
    and not (c >= 0xFF00 and c <= 0xFFEF) and not (c >= 0x309B and c <= 0x309E) and not (c >= 0x30FB and c <= 0x30FE)
end
local function auto_ok(P, c)
  if not is_alnum(c) then return false end
  if c <= 57 then return P.autospace_dn end
  return P.autospace_de
end
local function auto_at(P, size, after_cjk, font, run_spacing)
  if not P.autospace then return 0 end
  local delta=run_spacing or 0
  if run_spacing==nil and font then
    local R=docxlike.run
    delta=R and R.wadd and R.wadd[font] or 0
  end
  -- Without a grid and with balance off, CJK before Latin gets a quarter of the size, and Latin before CJK
  -- half the Latin font's average width rounded at 600 dpi.
  -- On an unbalanced grid Word uses the Latin average before Han too,
  -- with a quarter of the grid increment on top of normal tracking.
  -- Word thresholds: test/engines/logs/mixed-line-budget-*.lvt
  local cell_gap=P.grid and after_cjk==false and font and not P.balance
  if (P.nogrid or cell_gap) and not P.balance then
    size=size+(P.spacing or 0)
    if after_cjk then return size / 4 end
    local avg = font and docxlike and docxlike.metrics and docxlike.metrics.avg_width
      and docxlike.metrics.avg_width(font)
    local px = .12 * 65781.76
    local base=avg and math.floor(avg * size / px + 0.5) * px / 2 or size / 5
    return base + (cell_gap and P.char_grid_extra/4 or 0)
  end
  if P.grid and not P.balance then
    local extra=(P.char_grid_extra or 0)/4
    return devround(size/4+(after_cjk and extra or 0))
  end
  local ex = P.excess
  if P.nogrid and P.balance then
    -- A balanced full cell carries two tracking units. Automatic spacing
    -- takes a quarter of that effective cell, independently of inheritance.
    return (size+ex+delta)/4
  end
  -- Balanced grid: take the quarter after quantizing the cell. Replace
  -- only the preceding glyph's tracking contribution (grid_audit.py).
  if P.grid and ex>=0 and ex==P.char_grid_extra and delta==0 then
    local gap=math.ceil((size+ex)/DEVU)*DEVU/4
    local adjustment=after_cjk and devround(ex)-ex or math.ceil(ex/(2*DEVU))*DEVU-devround(ex/2)
    return gap+adjustment
  end
  local gap=(size+ex)/4
  return P.grid and devround(gap) or gap
end
M.auto_at = auto_at
M.auto_ok = auto_ok
-- Hangul shares a Latin run for breaking but follows Han spacing rules.
local function hangul_gaps(P, run)
  if not P.autospace or P.grid or not run.hangul then return nil end
  local gaps
  for i = 1, #run.glist - 1 do
    local a, b = run.glist[i], run.glist[i + 1]
    local ah = is_hangul(a.char) and is_cjk_font(a.font)
    local bh = is_hangul(b.char) and is_cjk_font(b.font)
    local gap
    if ah and not bh and auto_ok(P, b.char) and not raised({core=a}) and not raised({core=b}) then
      gap = auto_at(P, fsize(a.font), true, a.font)
    elseif bh and not ah and auto_ok(P, a.char) and not raised({core=a}) and not raised({core=b}) then
      gap = auto_at(P, fsize(a.font), false, a.font)
    end
    if gap and gap ~= 0 then gaps = gaps or {}; gaps[i] = gap end
  end
  return gaps
end

-- Which adjacent full-width marks share half a cell depends in Word on the language of the text alone, not on the
-- font, the compatibility mode or the punctuation compression setting. Simplified Chinese (and text without a
-- CJK language) joins all marks but the question mark. In Japanese the colon, the semicolon, and the exclamation
-- and question marks fill their cells, in Traditional Chinese the stops and commas too: a filled cell has no blank
-- after it, but an opening bracket after a colon or stop still gives up its own. Korean joins nothing.
local pair_never = set_of("！？")
local pair_filled = {Jpan=set_of("：；"), Hant=set_of("：；。，、．")}
local function pair_script(it)
  if not M.language_attr or not it.core then return end
  local g = it.core
  local id = node.get_attribute(g, M.language_attr)
  if not id and g.id == HLIST then
    g = g.head
    while g and g.id ~= GLYPH do g = g.next end
    id = g and node.get_attribute(g, M.language_attr)
  end
  local profile = id and (docxlike.language_profiles or {})[id]
  return profile and profile.script
end
local function joins(it, nx)
  if not (it.kind == 1 and (nx.kind == 1 or nx.kind == 2) or it.kind == 2 and nx.kind == 2) then return false end
  if it.symbol or nx.symbol or never_compressed[it.c] or never_compressed[nx.c] or not kern_on(it) then return false end
  local script = pair_script(it)
  if script == "Kore" then return false end
  local filled = pair_filled[script]
  if not filled then return true end
  return not pair_never[it.c] and not pair_never[nx.c] and (nx.kind == 2 or not filled[it.c])
end

-- natural widths: each item's width, the gap before it, whether it is a compression point, and paired
-- punctuation that shrinks to half a cell
-- Shared by the fit test and final placement. The mixed-line cap is empirical.
local mixed_space_limit = 1.85
local function compressible_space(items, k, pure_latin)
  local t = items[k]
  if t.kind ~= 4 or t.user or t.rigid then return 0 end
  -- Word thresholds: test/engines/logs/mixed-line-budget-*.lvt
  local prev, following = items[k-1], items[k+1]
  if (prev and prev.kind == 4) or (following and following.kind == 4) then return 0 end
  return t.mixed_give or pure_latin and t.legacy_give or t.nw * 0.25
end
local function natural(items, P)
  local n = #items
  P.legacy_spaces=P.compat~=15 and P.justify and not P.balance and P.cjk_compress and P.cjk_compress_given
  -- Word thresholds: test/engines/logs/mixed-line-budget-*.lvt
  P.legacy_mixed=P.compat~=15 and P.justify and P.cjk_compress and P.cjk_compress_given
  if P.legacy_spaces then
    for k=1,n do
      if items[k].kind<=2 or items[k].user or items[k].boundary then P.legacy_spaces=false; break end
    end
  end
  local text_font,mixed_fonts,latin_text=nil,false,true
  -- Tests: w-sectPr/document-grid/grid-latin-fit
  local grid_words=P.grid and P.align=='justify' and not P.rtl and not P.toc_tab
    and not P.legacy_spaces and not P.distributed and not P.table_cell
    and not P.ari and not getbool('l_docxlike_format_line_snap_bool')
    and P.char_grid_extra>0 and P.spacing==0
  for _,it in ipairs(items) do
    if grid_words and not (it.kind==3 and it.glyphs and not it.code and not it.rigid
        or it.kind==4 and not it.user and not it.boundary and not it.sbcs) then
      grid_words=false
    end
    if it.kind==3 and it.glyphs and it.font then
      if not device_latin_run(it) then latin_text=false end
      if text_font and text_font~=it.font then mixed_fonts=true end
      text_font=it.font
    end
  end
  P.grid_words=grid_words and latin_text and not mixed_fonts and text_font~=nil
  -- Word halves integral charSpace values before converting to physical units.
  if P.grid_words and P.balance then
    local unit=P.bp/4096
    local raw=math.floor(P.char_grid_extra/unit+.5)
    if math.abs(P.char_grid_extra-raw*unit)<2 then P.latin_add=math.floor(raw/2)*unit end
  end
  local printer_spaces=not P.grid_words and latin_text and P.compat==15 and (P.justify and not P.balance or mixed_fonts)
  local function wide(t)
    return t.kind == 0 or t.symbol or t.frame
      or ((P.compat ~= 15 or is_wide(t.c)) and (t.kind == 1 or t.kind == 2))
  end
  local function wide_next(t) return wide(t) or t.kind == 1 or t.kind == 2 end
  local function symbol_width(it)
    local latin1 = it.c and it.c >= 0xA1 and it.c <= 0xFF
    if it.w < it.size * 0.9 or (P.compat == 15 and latin1) then return it.w + P.latin_add end
    return it.w + P.excess
  end
  for k = 1, n do
    local it, prev, nx = items[k], items[k - 1], items[k + 1]
    -- A full DBCS cell carries two character-spacing units with balance on.
    -- P.excess includes paragraph tracking. A derived face contains its
    -- first run delta, an unmodified native glyph still needs both.
    local run_extra=(it.cell_spacing or 0)+(P.balance and not it.symbol and (it.run_spacing or 0) or 0)
    local gap = 0
    -- adjacent punctuation shrinks only with kerning on
    local paired = nx and joins(it, nx) or false
    -- the closer gives up its trailing blank, the opener the next opener's leading blank
    it.open_pair_next = it.kind==2 and paired or false
    if it.kind==2 then paired=prev and prev.kind==2 and prev.open_pair_next or false end
    it.paired = paired
    if it.kind == 0 then
      it.nw = it.symbol and symbol_width(it) or (it.w + P.excess + run_extra + (it.fb or 0))
      it.spot = false
    elseif it.kind == 1 and it.symbol then
      -- characters that may not start a line (℃, °) hang like closing brackets
      it.full = symbol_width(it); it.nw = it.full
      it.spot = (it.c == 0xB7)
    elseif it.kind == 1 then
      it.full = it.w + P.excess + run_extra + (it.fb or 0)
      it.nw = paired and it.full / 2 or it.full
      it.spot = P.cjk_compress ~= false and (not paired) and not never_compressed[it.c]
    elseif it.kind == 2 then
      it.full = it.w + P.excess + run_extra + (it.fb or 0)
      it.nw = paired and it.full / 2 or it.full
      it.spot = P.cjk_compress ~= false and (not paired) and not (prev and (prev.kind == 1 or prev.kind == 2) and not prev.paired and not prev.symbol)
    elseif it.kind == 3 then
      if it.rigid then it.nw = it.w
      elseif latinish[it.c] and it.w >= it.size * 0.9 then it.nw = it.w + P.excess
      else
        local add = (it.code and 0 or P.latin_add)
        it.nw = it.w + (add + (it.fb or 0)) * it.gn
        if it.hangul then
          for _, g in ipairs(it.glist) do
            if is_hangul(g.char) and is_cjk_font(g.font) then it.nw = it.nw + P.excess - add end
          end
        end
        it.hangul_gaps = hangul_gaps(P, it)
        for _, gap in pairs(it.hangul_gaps or {}) do it.nw = it.nw + gap end
      end
      if prev and prev.kind == 0 and not prev.symbol and cjk_spaced(P, prev.c) and is_alnum(it.head) and auto_ok(P, it.head)
        and not raised(prev) and not raised(it) then gap = auto_at(P, prev.size, true, nil, prev.run_spacing) end
      it.spot = false
    else
      if it.user or it.boundary then
        it.nw = it.w
        if it.boundary then it.rigid = true end
      else
        -- with "balance SBCS and DBCS characters" on, a space next to CJK text is a rigid half cell
        local double = (prev and prev.kind == 4 and not prev.user) or (nx and nx.kind == 4 and not nx.user)
        local ctx = it.sbcs or (double and P.balance)
        if not ctx and P.balance then
          local i = k - 1
          while i >= 1 and items[i].kind == 4 and not items[i].user do i = i - 1 end
          if i >= 1 and wide(items[i]) then ctx = true end
        end
        if not ctx and P.balance then
          local i = k + 1
          while i <= n and items[i].kind == 4 and not items[i].user do i = i + 1 end
          if i <= n and wide_next(items[i]) then ctx = true end
        end
        local sk = 0
        if it.sfont and kern_on(it) then
          if prev and prev.kind == 3 and prev.glyphs and prev.tailfont == it.sfont then
            local kern=pair_kern(it.sfont, prev.tail, 32)
            local font_boundary=nx and nx.kind==3 and nx.font~=it.sfont
            if P.compat~=15 and not P.justify and (P.nogrid and font_boundary or ctx) then
              kern=devtrunc(kern/10)*10
            end
            sk = sk + kern
          end
          it.leading_kern=0
          if nx and nx.kind == 3 and nx.glyphs and nx.font == it.sfont
            and not (P.grid and ctx and not it.sbcs) then
            it.leading_kern=pair_kern(it.sfont,32,nx.head)
            if P.compat~=15 and P.nogrid and not P.justify and prev and prev.kind==3
              and prev.tailfont~=it.sfont then it.leading_kern=devtrunc(it.leading_kern/10)*10 end
            sk = sk + it.leading_kern
          end
        end
        if ctx then
          -- Ordinary spaces inside a run carry that run's font size, not the paragraph mark's.
          -- Keep the paragraph's grid/tracking increment and already widened formatting-layer spaces.
          local half = P.half_space and P.half_space + (it.size - P.em) / 2
            or (it.size + P.excess) / 2
          local R=docxlike.run
          local tracking=it.sfont and R and R.wadd and R.wadd[it.sfont] or 0
          half=half+1.5*tracking
          it.nw = (it.sbcs and it.w or half) + sk; it.rigid = true
        else
          local width=it.w
          if printer_spaces and it.sfont then
            local f=font.getfont(it.sfont)
            if f and f.format=='truetype' and f.size and f.size>0 then
              local pixel=.12*P.bp
              width=width*math.floor((f.size+1)/pixel+.5)*pixel/f.size
            end
          end
          it.nw = width + (P.grid_words and P.latin_add or P.space_add) + sk; it.rigid = false
          -- Legacy justified spaces keep half the OS/2 average advance plus
          -- a quarter grid increment. Use the same limit for fit and drawing.
          if P.legacy_mixed and P.balance then it.mixed_give=(P.char_grid_extra or 0)/4 end
          if (P.legacy_spaces or P.legacy_mixed and not P.balance) and it.sfont and docxlike.metrics then
            local avg=docxlike.metrics.avg_width(it.sfont)
            if avg and not P.legacy_spaces then
              it.mixed_give=math.max(0,it.nw-avg*fsize(it.sfont)/2-(P.char_grid_extra or 0)/4)
            elseif avg then
              local inc=P.char_grid_extra or 0
              it.nw=width+P.latin_add+sk
              it.legacy_give=math.max(0,it.nw-avg*fsize(it.sfont)/2-inc/4)
            end
          end
        end
      end
      it.spot = false
    end
    if prev and prev.kind == 3 and it.kind == 0 and not it.symbol and cjk_spaced(P, it.c) and is_alnum(prev.tail) and auto_ok(P, prev.tail)
      and not raised(prev) and not raised(it) then
      gap = auto_at(P, prev.size, false, prev.font or prev.tail_font)
    end
    -- Hangul in a run of its own next to a Latin run: the gaps of hangul_gaps.
    if prev and prev.kind == 3 and it.kind == 3 and prev.glyphs and it.glyphs and P.autospace and not P.grid
      and prev.glist and it.glist and #prev.glist > 0 and #it.glist > 0 then
      local a, b = prev.glist[#prev.glist], it.glist[1]
      local ah = is_hangul(a.char) and is_cjk_font(a.font)
      local bh = is_hangul(b.char) and is_cjk_font(b.font)
      if ah ~= bh and auto_ok(P, ah and b.char or a.char) and not raised({core=a}) and not raised({core=b}) then
        gap = auto_at(P, fsize(a.font), ah, a.font)
      end
    end
    it.gap = gap
  end
end

-- Emit the final slices in order. Repeatedly splitting the remainder copied
-- and remeasured the same suffix at every possible intra-word break.
local function split_parts(it, cuts, P, out)
  local owners = (#it.kerns > 0 or it.discs) and {} or nil
  local grid = P.grid and not P.balance and not it.code
    and (P.char_grid_extra or 0) - (P.grid_extra or 0) or 0
  local add = (it.code and 0 or P.latin_add) + (it.fb or 0) + grid
  local base, start = 0, #out + 1
  for j = 1, #cuts + 1 do
    local cut = cuts[j]
    local stop = cut and cut.offset or #it.glist
    local part = {}
    for key, v in pairs(it) do part[key] = v end
    local gs = table.move(it.glist, base + 1, stop, 1, {})
    part.glist, part.gn, part.core = gs, #gs, gs[#gs]
    part.kerns, part.kw, part.discs = {}, 0, nil
    local width = 0
    for _, g in ipairs(gs) do
      width = width + g.width
      if owners then owners[g] = part end
    end
    part.gw, part.second_w = width, gs[2] and gs[2].width or 0
    if base > 0 then
      part.first, part.head, part.head_w, part.gap = gs[1], gs[1].char, gs[1].width, 0
      part.c = part.head
    end
    if cut then
      part.drawing_edge = nil -- only the final slice touches the drawing
      part.last, part.tail, part.tail_w = part.core, part.core.char, part.core.width
      part.tail_hang = latin_hang(part.tail) and part.tail_w or 0
      part.hyphen_disc, part.hyphen_delta = nil, nil
      if cut.kind then
        part.soft, part.break_cost, part.break_kind = true, cut.cost, cut.kind
      else
        part.emergency = true
      end
    end
    part.logical_grid_add = grid
    if it.hangul_gaps then
      part.hangul_gaps = {}
      for i = base + 1, stop - 1 do
        part.hangul_gaps[i - base] = it.hangul_gaps[i]
      end
    end
    out[#out + 1], base = part, stop
  end
  -- Each kern or discretionary belongs to the following glyph's slice.
  -- Trailing nodes stay with the last slice, including its optional hyphen.
  local function owner(n)
    local f = n.next
    while f and f.id ~= GLYPH do f = f.next end
    return owners[f] or out[#out]
  end
  for _, e in ipairs(it.kerns) do
    local part = owner(e[1])
    part.kerns[#part.kerns + 1] = e
    part.kw = part.kw + e[2]
  end
  if it.discs then
    for _, d in ipairs(it.discs) do
      local part = owner(d)
      part.discs = part.discs or {}
      part.discs[#part.discs + 1] = d
    end
  end
  for j = start, #out do
    local part = out[j]
    part.w = part.gw + part.kw
    part.nw = part.w + add * part.gn
    if part.hangul_gaps then
      for _, gap in pairs(part.hangul_gaps) do part.nw = part.nw + gap end
    end
  end
end

local function split_run(items, k, g, P)
  local parts = {}
  split_parts(items[k], {{offset = g}}, P, parts)
  items[k] = parts[1]
  table.insert(items, k + 1, parts[2])
end

local soft_sep = set_of("/.-")
local assignment_operator = set_of("=!<>:+-*/%&|^")
local function soft_split(items, P)
  local out, quote, escaped
  for k, it in ipairs(items) do
    local cuts
    local marked = it.code or (M.code_attr and (node.get_attribute(it.core or it.first, M.code_attr) or 0) > 0)
    if not marked then quote, escaped = nil, false end
    if it.kind == 3 and it.glyphs and it.gn >= 1 and #it.glist == it.gn then
      local n = it.gn
      local c, pc, ppc = false, false, false
      for i = 1, n do
        ppc, pc, c = pc, c, it.glist[i].char
        local cost, kind
        local anywhere = i > 1 and M.wordwrap_attr and node.get_attribute(it.glist[i], M.wordwrap_attr) == 1
          and c > 32 and pc > 32 and c < 0x2E80 and pc < 0x2E80
        if pc == 0x200B then cost, kind = 0, "explicit"
        elseif anywhere then cost, kind = 0, "word-wrap"
        elseif it.code and P.compat == 15 and pc == 45 and c ~= 45 then
          cost, kind = 20, "native-hyphen"
        end
        if it.code and P.code_overhang and i > 1 and not quote and kind ~= "explicit" then
          if pc == 44 then cost, kind = 0, "comma"
          elseif pc == 61 and c ~= 61 and c ~= 62 and not assignment_operator[ppc] then
            cost, kind = 10, "assignment"
          elseif n > 16 and i >= 5 and i <= n - 4 then
            if pc == 45 and c ~= 45 and ppc ~= 45 then
              cost, kind = 20, kind or "hyphen"
            elseif soft_sep[c] and not soft_sep[pc] and pc ~= 58
                and not (c == 46 and n - i <= 5) then
              cost, kind = 30, "path"
            end
          end
        end
        if cost then
          local g = it.glist[i - 1].next
          while g and g ~= it.glist[i] do
            if g.id == PENALTY and g.penalty >= 10000 then cost = nil; break end
            g = g.next
          end
        end
        if cost and i > 1 then
          local previous_cluster = M.cluster_attr and node.get_attribute(it.glist[i-1],M.cluster_attr)
          local next_cluster = M.cluster_attr and node.get_attribute(it.glist[i],M.cluster_attr)
          if not (previous_cluster and previous_cluster == next_cluster) then
            cuts = cuts or {}
            cuts[#cuts + 1] = { offset = i - 1, cost = cost, kind = kind }
          end
        end
        if marked then
          if escaped then escaped = false
          elseif quote and c == 92 then escaped = true
          elseif quote then if c == quote then quote = nil end
          elseif c == 34 or c == 39 then quote = c end
        end
      end
    end
    if cuts then
      out = out or table.move(items, 1, k - 1, 1, {})
      split_parts(it, cuts, P, out)
    elseif out then
      out[#out + 1] = it
    end
  end
  if out then out.forced = items.forced end
  return out or items
end

-- natural width of a line, without spaces at its ends
local function width_of(items, first, last)
  local w = 0
  for k = first, last do
    local it = items[k]
    local skipit = it.kind == 4 and not it.user and ((k == first and first > 1) or k == last)
    if not skipit then
      w = w + ((it.paired and k == last) and it.full or it.nw)
      if k > first then w = w + it.gap end
    end
  end
  return w
end

-- In a left-aligned, ungridded paragraph with intra-word breaks, Word 2010
-- hangs only the last Latin closer. Earlier marks must fit (latin-midword-fit-v1).
local function midword_tail(it, P)
  return P.nogrid and P.align == 'left' and P.compat < 15 and it.kind == 3
    and it.glyphs and ascii_close[it.tail] and M.wordwrap_attr
    and node.get_attribute(it.core, M.wordwrap_attr) == 1
end

local function grid_latin_line(items,first,last,P)
  if P.grid_words and P.compat==15 then return true end
  if P.compat~=15 or not P.balance then return false end
  for k=first,last do
    local it=items[k]
    if it.kind<=2 or it.rigid or it.kind==3 and it.glyphs and not device_latin_run(it) then return false end
  end
  return true
end

-- Tests: w-pPr/cjk-typography/mixed-multiline
local function decide(items, P, shape, indent)
  natural(items, P)
  local n = #items
  local p = P.cell
  local half = p / 2
  local compat = P.compat
  local eps = P.grid_words and P.compat~=15 and 0 or P.eps
  local bp = P.bp
  -- Word compares against the exact budget; leave only rounding room
  local tight_eps = 0.002 * bp
  local ex = P.excess
  local auto = auto_at(P, p - ex)
  local scale = auto / (3.09 * bp)
  local justify = P.justify or compat ~= 15
  local measure = 0

  local function text_start(first)
    local k = first
    while k + 1 <= n and items[k].kind == 4 do k = k + 1 end
    return k
  end
  -- compression points in first..last-1; an opener at the line start has nothing to give
  local function spots(first, last)
    local start = text_start(first)
    local c = 0
    for k = first, last - 1 do
      local it = items[k]
      if it.spot and not (it.kind == 2 and k == start) then c = c + 1 end
    end
    return c
  end
  local function autos_in(first, upto)
    local c = 0
    for k = first + 1, upto do if items[k].gap > 0 then c = c + 1 end end
    return c
  end
  -- mode 15: CJK-Latin spaces on the line reduce the total compression a little
  local function penalty(k, gaps)
    if gaps <= 0 or k == 0 then return 0 end
    local base = 1.35 * bp * (math.log(1 + gaps) / math.log(3))
    local factor = (k == 1) and 0.5 or (math.max(1.5 - 0.07 * k, 0.6) / 1.36)
    return base * factor
  end
  -- how much the CJK-Latin spaces can shrink in all: half a space for one, a whole space from four on
  local function auto_cap(gaps, adjacent)
    if gaps == 0 and adjacent then return 0.5 * bp
    elseif gaps == 0 then return 0
    elseif adjacent then return auto
    else return math.min(auto / 2 + (gaps - 1) * bp, auto) end
  end
  local function run_before(first, j)
    if j <= first or j < 2 then return nil end
    local pk = items[j - 1].kind
    if pk ~= 3 and pk ~= 4 then return nil end
    local b = j - 1
    while b > first and (items[b - 1].kind == 3 or items[b - 1].kind == 4) do b = b - 1 end
    return b
  end
  local function has_cjk(first, m)
    for i = first, m do if items[i].kind == 0 then return true end end
    return false
  end
  -- Index only positive gaps outside paired punctuation. The bracket stack
  -- starts at the paragraph boundary, even when the queried line starts later.
  local remote_gaps, remote_stack, remote_scanned = nil, nil, 0
  local function unrelated_auto_credit(first,j,core,latin)
    if not P.nogrid then return 0 end
    if not remote_gaps then remote_gaps, remote_stack = {}, {} end
    if core - 1 > remote_scanned then
      for i = remote_scanned + 1, core - 1 do
        local it = items[i]
        local close = closing_for[it.c]
        local depth = #remote_stack
        if close then
          remote_stack[depth + 1] = close
        elseif depth > 0 and it.c == remote_stack[depth] then
          remote_stack[depth] = nil
          depth = depth - 1
        end
        if not close and depth == 0 and it.gap > 0 then
          remote_gaps[#remote_gaps + 1] = i
        end
      end
      remote_scanned = core - 1
    end
    -- the unit's own boundaries and those inside its punctuation group are not remote spaces
    local related = run_before(first,j)
    local boundary=first
    for i=core-1,first,-1 do
      if items[i].kind==1 or items[i].kind==2 then boundary=i; break end
    end
    local count, width, groups, group_count = 0, 0, {}, 0
    local low, high = 1, #remote_gaps + 1
    while low < high do
      local mid = (low + high) // 2
      if remote_gaps[mid] <= first then low = mid + 1 else high = mid end
    end
    -- Add the same widths in item order; do not subtract floating-point sums.
    for q = low, #remote_gaps do
      local i = remote_gaps[q]
      if i >= core then break end
      if i ~= related then
        local owner=run_before(first,i) or i
        if not groups[owner] then groups[owner]=true; group_count=group_count+1 end
        if i<=boundary then count=count+1; width=width+items[i].gap end
      end
    end
    if latin then
      local spaces=0
      if related then
        for i=related+1,core-1 do
          if items[i].kind==4 and not items[i].user and not items[i].rigid then spaces=spaces+1 end
        end
      end
      return width/(math.max(1,spaces)*math.max(1,group_count))
    end
    return math.min(width/2,auto_cap(count,false))/math.max(1,group_count)
  end
  -- width of unit j..m: the items, the gap before them and an adjacent space; a Latin run next to CJK
  -- needs 0.4bp more
  local function unit_width(first, j, m)
    local u = items[j].gap
    for k = j, m do
      local it = items[k]
      u = u + ((it.paired and k == m) and it.full or it.nw)
      if k > j then u = u + it.gap end
    end
    local tj = items[j]
    local b = j
    while b > first + 1 and items[b - 1].kind == 4 do
      b = b - 1
      u = u + items[b].nw
    end
    if tj.kind == 3 and tj.glyphs and tj.gap > 0 and m == j and (tj.tail_hang or 0) == 0 then u = u + 0.4 * bp end
    return u
  end
  local function slop(k, first_line)
    if not first_line then return 0 end
    if k == 1 then return 0.45 * bp end
    return 0.65 * bp
  end
  local POOL_C = { [0] = 0, 1.55, 2.75, 3.15, 3.45, 3.55, 3.75, 3.75, 3.75 }
  local POOL_L = { [0] = 0, 1.6, 3.0, 3.2, 3.3, 3.3, 3.3, 3.4, 3.4 }
  local function pool(g, latin)
    local t = latin and POOL_L or POOL_C
    local reference=P.nogrid and P.balance and 3 or 3.09
    return t[math.min(g, 8)] * bp * auto/(reference*bp)
  end
  local G_TAB = { [0] = 0, 0.29, 0.54, 0.73, 0.9, 1.1, 1.29, 1.4, 1.5 }
  local NOGRID_GAP_TAB = { [0] = 0, 0.296, 0.52, 0.703, 0.835, 0.99, 1.06, 1.12, 1.18 }
  -- mode 15, no punctuation compression, no grid: how much a line-final CJK character may borrow from distant
  -- CJK-Latin spaces, by number of spaces
  local REMOTE15 = { [0] = 0, 1.2, 2.716, 3.02, 3.32, 3.42, 3.524, 3.61, 3.69 }
  local REMOTE15_BAL = { [0] = 0, 1.5, 2.816, 3.12, 3.42, 3.52, 3.624, 3.66, 3.69 }

  -- ===== mode 15: how far unit j..m may overflow the line =====
  local function budget15(first, j0, j, core, m, isfirst)
    local openers_n = 0
    local opener_spots = 0
    if items[j].kind == 2 and j > text_start(first) then
      for i = j, core - 1 do
        if items[i].kind == 2 then
          openers_n = openers_n + 1
          if items[i].spot then opener_spots = opener_spots + 1 end
        end
      end
    end
    local tc = items[core]
    local latin = tc.kind == 3
    local ascii_tail = 0
    if m > core and items[m].kind == 3 then ascii_tail = items[m].tail_hang or 0
    elseif m == core and latin then ascii_tail = tc.tail_hang or 0 end
    local paired_bracket = m == core and latin and ascii_bracket_close[tc.tail] and ascii_open[tc.head]
    local closers_n = (m > core and items[m].kind == 3) and 0 or (m - core)
    local k = spots(first, j) + opener_spots
    for i = core + 1, m - 1 do if items[i].spot then k = k + 1 end end
    local adjacent = (not latin) and tc.gap > 0 and core == j
    local n_all = autos_in(first, core)
    local gaps = n_all
    if tc.gap > 0 and core == j then
      gaps = gaps - 1
      if not latin then
        local b = run_before(first, j)
        if b and items[b].gap > 0 and k > 0 then gaps = gaps - 1 / k end
      end
    end
    local u = unit_width(first, j0, m)
    if P.nogrid and openers_n>1 then u=math.max(u-half,0) end
    if P.nogrid and openers_n > 0 and j > first
        and items[j-1].kind == 1 and items[j-1].paired then
      u = math.max(u - half * openers_n, 0)
    end
    local bare = closers_n == 0 and openers_n == 0 and m == core
    local cjk_char = (not latin) and bare and not adjacent
    local glued_latin = latin and bare and j == j0 and tc.gap > 0 and ascii_tail == 0 and k >= 1

    -- Bare CJK character: it may overflow by u*k/(k + g/32), where k is the number of compression points and g
    -- the number of character gaps on the line it would move to. Lines with Latin runs or spaces keep the
    -- older width-ratio formula.
    if cjk_char then
      if k == 0 then return pool(n_all, false) end
      local uc = tc.nw
      local own_spaces = 0
      local b = j
      while b > first + 1 and items[b - 1].kind == 4 and items[b - 1].rigid do b = b - 1; own_spaces = own_spaces + items[b].nw end
      local ts = text_start(first)
      local g = math.max(j - ts - 1, 0)
      local pure = true
      for q = ts, j - 1 do
        if items[q].kind == 3 or items[q].kind == 4 then pure = false; break end
      end
      local a
      local rigid_space = false
      for q = ts, j - 1 do
        if items[q].kind == 4 and items[q].rigid then rigid_space = true; break end
      end
      -- no grid, Latin runs but no spaces: count CJK items plus automatic gaps for g
      local has_space = false
      for q = ts, j - 1 do
        if items[q].kind == 4 then has_space = true; break end
      end
      local local_gap = false
      for q = j - 1, ts, -1 do
        if items[q].spot then break end
        if items[q].gap and items[q].gap > 0 then local_gap = true; break end
      end
      if P.nogrid and not pure and not has_space and n_all > 0 and not local_gap then
        local cjk = 0
        for q = ts, j - 1 do
          if items[q].kind ~= 3 then cjk = cjk + 1 end
        end
        local an = math.max(cjk - 1, 0) / 32 + n_all / 32
        local gam = NOGRID_GAP_TAB[math.min(n_all, 8)] * ((k == 1) and 0.4 or (k + 3) / 5)
        local t = math.min(uc * k / (k + an + gam), half * k)
        trace("  b15 cjk-char-latin j=%d k=%d n_all=%d cjk=%d a=%.3f gamma=%.3f t=%.2f", j, k, n_all, cjk, an, gam, t / bp)
        return t
      end
      if pure then a = g / 32
      elseif P.nogrid and n_all == 0 and not rigid_space then a = math.max(0, width_of(items, ts, m) / (32 * p))
      else a = math.max(0, math.min(width_of(items, ts, m) / measure, 1.5)) end
      local gamma = G_TAB[math.min(n_all, 8)] * ((k == 1) and 0.4 or (k + 3) / 5)
      local denom = k + a + gamma
      local base = ((uc + own_spaces) * k + unrelated_auto_credit(first,j,core)) / denom
      local blocks = 0
      if k >= 2 then
        local i = first + 1
        local function space(q) return items[q].kind == 4 and items[q].rigid and not items[q].user end
        while i < b do
          if items[i].kind == 3 and items[i].glyphs then
            local e = i
            local alnum = false
            while e < b and items[e].kind == 3 and items[e].glyphs do
              if is_alnum(items[e].head) or is_alnum(items[e].tail) then alnum = true end
              e = e + 1
            end
            if alnum and i > first + 1 and space(i - 1) and e < b and space(e) then blocks = blocks + 1 end
            i = e
          else
            i = i + 1
          end
        end
      end
      local bonus = 0.2 * bp * blocks * scale
      local t = math.min(base, half * k) + bonus
      trace("  b15 cjk-char j=%d core=%d m=%d k=%d n_all=%d u=%.2f g=%d pure=%s a=%.3f t=%.2f", j, core, m, k, n_all, uc / bp, g, tostring(pure), a, t / bp)
      return t
    end

    -- Latin run next to CJK text
    if glued_latin then
      local g_other = math.max(n_all - 1, 0)
      local c = half * k + auto / 2 * n_all
      local wm = math.max(0, math.min(width_of(items, text_start(first), m) / measure, 1.5))
      local t = ((u * 1.031 - 2.85 * bp) * k / (k + wm) + 1.7 * bp * scale) * (1 - 0.136 * math.log(1 + g_other))
      t=t+unrelated_auto_credit(first,j,core,true)/(k+wm)
      trace("  b15 glued-latin j=%d core=%d m=%d k=%d n_all=%d u=%.2f c=%.2f t=%.2f", j, core, m, k, n_all, u / bp, c / bp, t / bp)
      return math.min(c, t)
    end

    if P.nogrid and bare and latin and k > 0 and j > first
        and items[j-1].kind == 4 and not items[j-1].rigid and has_cjk(first,j-1) then
      local a = math.max(0, math.min(width_of(items, text_start(first), m) / measure, 1.5))
      local gamma = G_TAB[math.min(n_all, 8)] * ((k == 1) and 0.4 or (k + 3) / 5)
      local cap = half * k + auto / 2 * n_all
      for i = first + 1, m - 1 do cap = cap + compressible_space(items,i) end
      return math.min((u * k + unrelated_auto_credit(first,j,core,true)) / (k + a + gamma), cap)
    end

    -- everything else: fitted formula
    local pen
    if latin and k >= 2 then
      pen = math.min(0.85 * bp * math.max(gaps, 0) * ((closers_n > 0) and 2 or 1), u * k / (k + 1) * 0.25)
    elseif latin and k == 1 then
      pen = penalty(k, gaps) * 2
    else
      pen = penalty(k, gaps)
    end
    if closers_n > 0 and k == 1 then
      local g = math.max(gaps, 0)
      if closers_n == 1 and not latin then pen = bp * (g * math.max(1.12 - 0.047 * g, 0.7))
      else pen = 0.5 * bp * g end
    elseif closers_n > 0 and not (latin and k >= 2) then
      pen = pen * 2
    end
    local ex2 = P.latin_add
    local hang_cap
    if P.table_cell then
      hang_cap = (closers_n > 0) and items[m].full / 2 or 0
    elseif closers_n > 0 then
      hang_cap = items[m].full
    elseif ascii_tail > 0 then
      hang_cap = ascii_tail + ex2
    else
      hang_cap = 0
    end
    local hang = paired_bracket and 0 or hang_cap
    local auto_part
    if latin then
      local rb = run_before(first, j)
      local own = (tc.gap > 0 or (rb and items[rb].gap > 0)) and auto / 2 or 0
      local part
      if k == 0 then part = own + pool(math.max(n_all - ((own > 0) and 1 or 0), 0), true)
      else part = math.min(auto / 2 * n_all, auto * 2.5) end
      if tc.gap == 0 and k == 0 then auto_part = math.min(part, u * 0.17) else auto_part = part end
    else
      auto_part = auto_cap(n_all - (adjacent and 1 or 0), adjacent)
    end
    local cap = half * k + hang_cap + auto_part
    if k == 0 and closers_n == 1 and not latin then
      local CREDIT = { [0] = 0, 1.55, 2.17, 0.93, 0.43, 0.05 }
      local credit = (n_all <= 5) and CREDIT[n_all] or -0.33
      if adjacent then credit = credit + 0.9 end
      return hang_cap + credit * bp
    end
    if k == 0 then
      return cap - (latin and 0 or pen)
    end
    if latin then
      for i = first + 1, m - 1 do cap = cap + compressible_space(items,i) end
    end
    local forgiven = 0
    if closers_n == 0 and (k >= 2 or adjacent or latin) then
      local s = slop(k, isfirst)
      forgiven = (gaps > 0) and math.min(s, 0.5 * bp) or s
    end
    local quota = 1
    if P.nogrid and not latin and closers_n == 1 and openers_n == 0 and n_all == 0 and k > 0 then
      local preceding = width_of(items,text_start(first),j-1)
      quota = math.max(0,(preceding / p - 1) / 32)
    end
    local t_f = (u * k + hang + forgiven) / (k + quota)
    local deficit = 0
    if closers_n == 1 then
      local sym = false
      if latin and k == 1 then
        for i = math.max(j0 - 1, first + 1), core do if items[i].symbol then sym = true end end
      end
      if sym then deficit = 0.9 * bp
      elseif k <= 1 then deficit = 0
      elseif k == 2 then deficit = 0.5 * bp
      elseif k == 3 then deficit = 0.75 * bp
      else deficit = 0.8 * bp end
    elseif closers_n >= 2 then
      deficit = 0.25 * bp * math.max(k - 2, 0)
    end
    local budget
    if P.nogrid and tc.kind == 0 and not tc.symbol and closers_n > 0 and openers_n == 0 and k > 0 then
      local related = tc.gap > 0 and 1 or 0
      local rb = run_before(first,j)
      if rb and items[rb].gap > 0 then related = related + 1 end
      if n_all > related then
        local ts = text_start(first)
        local a = math.max(0,math.min(width_of(items,ts,m)/measure,1.5))
        local gamma = G_TAB[math.min(n_all,8)] * ((k == 1) and 0.4 or (k+3)/5)
        return math.min((u*k+hang)/(k+a+gamma),cap)
      end
    end
    if latin then budget = math.min(t_f - deficit - pen, cap)
    else budget = math.min(t_f - deficit, cap) - pen end
    local g = n_all
    local fine = 0
    if bare and latin then
      fine = (-0.24 * math.max(k - 3, 0) - 0.018 * g * ((k >= 3) and 1 or 0)) * bp
    elseif bare and k >= 3 then
      fine = (-0.047 * g - 0.007 * g * k) * bp
    end
    trace("  b15 j0=%d j=%d core=%d m=%d k=%d gaps=%.2f n_all=%d pen=%.2f auto_part=%.2f cap=%.2f u=%.2f hang=%.2f t_f=%.2f deficit=%.2f",
      j0, j, core, m, k, gaps, n_all, pen / bp, auto_part / bp, cap / bp, u / bp, hang / bp, t_f / bp, deficit / bp)
    return budget + fine
  end

  -- ===== modes 11-14: half a cell per compression point; closers hang half a cell (11) or a full cell =====
  local function budget_old(first, j, core, m)
    local k = spots(first, j)
    local tc = items[core]
    if m == core and j == core and tc.kind == 1 and tc.symbol then
      if compat == 12 or compat == 14 then return p + P.latin_add end
      return half
    end
    local opener = items[j].kind == 2 and core > j
    local latin = tc.kind == 3
    local gaps = autos_in(first, core)
    local after_latin_space,after_latin_closers=false,false
    if j>first and items[j-1].kind==4 and not items[j-1].user and j>=3 then
      local b=j-2
      if P.nogrid then
        while b>first and items[b].kind==1 do b=b-1; after_latin_closers=true end
      end
      after_latin_space=items[b].kind==3 and items[b].glyphs
    end
    local own
    if opener and latin and m == core and P.ari then
      local u_core = 0
      for i = j + 1, m do u_core = u_core + items[i].nw end
      local phys = half * (k + 1) + auto / 2 * gaps
      own = math.min(phys, u_core + half + 0.3 * bp)
    elseif opener then
      -- an opener with a Latin run and closers gets up to three points, one with a CJK character two
      own = half + half * math.min(k, latin and 3 or 2)
      if P.nogrid and not latin then
        for q=j+1,core-1 do
          if items[q].kind==2 and items[q].paired then own=own+items[q].nw end
        end
      end
    elseif latin then
      if P.nogrid and tc.gn==1 and legacy_dashes[tc.c] then return 0 end
      local b = j
      while b > first + 1
        and (items[b - 1].kind == 4
             or (P.ari and ((items[b - 1].kind == 3 and items[b - 1].glyphs
                              and not (P.nogrid and items[b-1].gn==1 and legacy_dashes[items[b-1].c]))
                            or (items[b - 1].symbol and items[b - 1].nw < half * 1.5)))) do
        b = b - 1
      end
      local u = 0
      for i = b, m do u = u + items[i].nw end
      if P.ari then
        local u2 = 0
        for i = b, core do u2 = u2 + items[i].nw end
        local cjk_line = has_cjk(first, m)
        local inner_space = nil
        for i = b + 1, core - 1 do if items[i].kind == 4 then inner_space = i; break end end
        local spaces = 0
        for i = first + 1, m do
          local t = items[i]
          -- a space between two letters lends nothing; one next to a digit or punctuation does (mixed-compression
          -- sweep: 1.5 pt per word space too many; nogrid-justify: GB/T 4460, [ ], : 1)
          local between_letters = items[i - 1] and items[i + 1] and items[i - 1].kind == 3 and items[i + 1].kind == 3
            and is_latin_letter(items[i - 1].tail) and is_latin_letter(items[i + 1].head)
          if i < b and cjk_line and t.kind == 4 and not t.user and t.nw < half - 0.1 * bp and not between_letters then
            spaces = spaces + 1
          end
        end
        if P.nogrid and items[b].kind==3 and items[b].gn==1 and ascii_close[items[b].head] then spaces=0 end
        local phys = half * k + auto / 2 * (gaps + spaces)
        local glyphs = 0
        for i = b, core do glyphs = glyphs + (items[i].gn or 0) end
        local cap
        if m == core and tc.gn == 1 and tc.c == 62 then
          if compat ~= 11 then return half + tc.w end
          cap = half * 2
        elseif inner_space then
          local s = 0
          for i = b, inner_space - 1 do s = s + items[i].nw end
          cap = u2 - s
        elseif glyphs <= 1 then
          cap = u2 - 0.3 * bp
        elseif items[b].kind == 3 then
          cap = u2 - (items[b].head_w or 0) - P.latin_add
        elseif P.nogrid and items[b].kind==4 and not items[b].user then
          cap = u2
        else
          cap = u2 - items[b].nw
        end
        trace("  lat b=%d core=%d m=%d k=%d phys=%.2f cap=%.2f u=%.2f", b, core, m, k, phys / bp, cap / bp, u2 / bp)
        if m == core then
          local ascii = (compat == 11 and tc.tail == 37 and has_cjk(first, m)) and 0 or (tc.tail_hang or 0)
          return math.min(phys + ascii, cap)
        end
        local closes = P.nogrid and (width_of(items,first,m)-width_of(items,first,core)) or 0
        -- before mode 15 a full-width closing mark after a Latin word on a line without CJK text hangs by its width
        if compat ~= 15 and not cjk_line and k == 0 then
          return math.max(math.min(phys, cap+closes), width_of(items,core+1,m))
        end
        -- Without a grid, mode 11 also lets a closing mark after the run hang by half a cell
        --.
        if P.nogrid and compat == 11 and cjk_line and items[m].kind <= 1 then
          return math.min(phys + half, cap + closes)
        end
        return math.min(phys, cap+closes)
      else
        local cap
        if m == core and tc.gn == 1 and tc.c == 62 then cap = half * 2 else cap = u / 2 end
        own = math.min(half * k + auto / 2 * gaps, cap)
        if m == core then
          local ascii = (tc.tail_hang or 0)
          if compat == 11 then ascii = math.min(ascii, 3 * bp) end
          return own + ascii + ((ascii > 0) and P.latin_add or 0)
        end
      end
    elseif k == 0 then
      -- without compression points each CJK-Latin space gives half itself, at most half a cell in all
      own = math.min((auto / 2 + 0.05 * bp) * gaps, half)
    elseif after_latin_space then
      own = half * (after_latin_closers and math.min(k,3) or k)
    elseif P.ari and j > first and items[j - 1].kind == 3 and items[j - 1].glyphs then
      own = ((items[j - 1].tail_w or 0) + P.latin_add + tc.gap) / 2
    else
      local near = 0
      if tc.gap > 0 then
        near = 1
        local rb = run_before(first, j)
        if rb and items[rb].gap > 0 then near = 2 end
      end
      own = half - penalty(k, near)
    end
    if own == nil then own = 0 end
    if opener and j > 1 and items[j - 1].kind == 1 and items[j - 1].paired and m == core and P.ari then
      own = own - 3 * bp
    end
    if m == core then
      local ascii = (tc.kind == 3) and (tc.tail_hang or 0) or 0
      if compat == 11 then ascii = math.min(ascii, 3 * bp) end
      return own + ascii + ((ascii > 0) and P.latin_add or 0)
    end
    if items[m].kind == 3 and P.ari and compat == 11 then
      if P.nogrid and tc.kind==0 and m==core+1 and items[m].gn==1 and ascii_close[items[m].head] then
        return math.min(half*spots(first,m)+auto/2*gaps,own+items[m].nw)
      end
      return half * spots(first, m) + auto / 2 * gaps
    end
    local hang
    if P.table_cell then hang = half
    elseif never_compressed[items[m].c] then hang = (compat == 11) and 0 or p
    elseif items[m].symbol then hang = 0
    else hang = half end
    local k_all = spots(first, m)
    local gap_credit = auto / 2 * gaps
    local chain
    -- Without a grid, mode 11 does not count the CJK-Latin gaps when the closing mark follows a Latin run or
    -- a symbol. After a CJK character it behaves as mode 14.
    if compat == 11 and not (P.legacy_mixed and tc.kind == 0 and not tc.symbol) then
      chain = hang + half * k_all + (P.nogrid and 0 or gap_credit)
    else chain = half * k_all + math.max(p, hang) + gap_credit end
    if opener and latin and tc.gn == 1 and m == core + 1 and j > 1 and items[j - 1].kind == 1 and items[j - 1].paired then
      chain = math.min(chain, hang + half * math.min(k_all, 2) + ((k_all >= 3) and 2.9 * bp or 0))
    end
    local closers_w = width_of(items, first, m) - width_of(items, first, core)
    local budget = math.min(chain, own + closers_w)
    -- Without a grid, mode 11 lets an ellipsis that ends in a closing mark (……， or ……；) take
    -- the whole chain: every compression point in the line gives half a cell and the closing mark
    if P.nogrid and compat == 11 and tc.c == 0x2026 and m > core then budget = chain end
    trace("  b11 j=%d core=%d m=%d k=%d k_all=%d gaps=%d own=%.2f hang=%.2f chain=%.2f closers_w=%.2f",
      j, core, m, k, k_all, gaps, own / bp, hang / bp, chain / bp, closers_w / bp)
    if j > first and items[j - 1].symbol and items[j - 1].nw < half * 1.5 and tc.symbol then
      return budget - 3 * bp
    end
    return budget
  end

  local function toc_budget(value,first,m)
    if not P.toc then return value end
    -- in a TOC entry punctuation may shrink but not hang past the right tab
    local cap=0
    for q=first,m do
      local it=items[q]
      if it.spot then cap=cap+(it.full or it.nw)/2 end
      if q>first then cap=cap+(it.gap or 0)/2 end
    end
    return math.min(value,cap)
  end
  local function unit_budget(first, j0, j, core, m, isfirst)
    if P.toc_legacy_tail and items[m].toc_tail then
      -- legacy Word moves the right tab by one 600-dpi unit when right alignment would go backwards
      return math.max(0,items[m].nw-.12*bp)
    end
    -- the right-tab title region does not use CJK punctuation compression to fit another unit
    if P.toc and (not P.justify or has_cjk(first,m)) then return 0 end
    if not justify or not P.compress then return 0 end
    if P.balanced_fit and m==core and core>first and P.cjk_compress~=false then
      local last,prev=items[core],items[core-1]
      if last.gap>0 or (last.kind==0 and prev.kind==0) then
        -- Bound compression by the edge glyph and by the available gaps.
        local cap=half
        if last.kind==0 and last.gap>0 then
          local advance=prev.tail_w and prev.tail_w+P.latin_add or prev.nw
          cap=math.min(half,(advance+last.gap)/2)
        elseif last.kind==3 then
          local edge=last.gn==1 and last.nw or last.nw-(last.head_w or 0)-P.latin_add
          cap=math.min(edge,(p+last.gap)/2)
        end
        return math.min(cap,auto*autos_in(first,core)/2)
      end
    end
    if P.cjk_compress == false and has_cjk(first,m) then
      local gaps = 0
      if P.nogrid and compat == 15 and P.justify then
        if items[core].gap>0 then
          for q=first+1,core do gaps=gaps+(items[q].gap or 0)/2 end
        else
          -- one distant space gives half itself; more follow the measured table
          local n_remote=autos_in(first,core)
          if n_remote<=1 then gaps=auto_cap(n_remote,false)
          else gaps=(P.balance and REMOTE15_BAL or REMOTE15)[math.min(n_remote,8)]*bp*p/(12*bp) end
          if P.balance then
            local available=0
            for q=first+1,core do available=available+(items[q].gap or 0)/2 end
            gaps=math.min(available,gaps)
          end
        end
      end
      if m > core and items[m].kind == 1 then
        -- with balance on, a hanging closer and gap compression are alternatives, not added together
        local budget=P.nogrid and P.balance and compat==15 and math.max(gaps,items[m].full) or gaps+items[m].full
        return toc_budget(budget,first,m)
      end
      return toc_budget(gaps,first,m)
    end
    if compat ~= 15 and P.align == "left" and not P.justify
        and m == core and items[j].kind ~= 2
        and (items[core].tail_hang or 0) == 0 then
      -- legacy left-aligned text: only a punctuation unit may use the compression budget
      return 0
    end
    if compat == 15 then return toc_budget(budget15(first, j0, j, core, m, isfirst),first,m) end
    return toc_budget(budget_old(first, j, core, m),first,m)
  end

  -- mode 15, justified: each space before the unit may shrink by a quarter (not when there are compression points)
  local function space_shrink(first, j0, j, core, m, k, base)
    if not P.justify or not P.compress then return 0 end
    -- Legacy pure Latin lines also shrink on a grid with explicit compression.
    -- (gap9 probes; the multilingual pressure set has it off and does not shrink)
    -- (an explicit compress-punctuation: Word's absent setting is do-not-compress, unlike docxlike's default)
    local older = compat ~= 15 and P.cjk_compress ~= false and P.cjk_compress_given
        and (P.nogrid or P.legacy_spaces)
    if compat ~= 15 and not older then return 0 end
    -- with balanceSingleByteDoubleByteWidth on they do not shrink a line without CJK text (bal-on/off)
    if compat ~= 15 and P.balance and not has_cjk(first, m) then return 0 end
    -- Pure Latin text without a grid, or balanced Latin text in mode 15: spaces shrink at most a quarter,
    -- including a section's character-grid additions. The word may overflow by
    -- u*N/(N + 2(N-1)), u the word with its preceding space, N the spaces on the line.
    if (older or P.nogrid or grid_latin_line(items,first,m,P)) and k == 0 and m == core
        and items[j].kind == 3 and not has_cjk(first, m) then
      local n_sp, s_w = 0, 0
      for q = first + 1, j - 1 do
        local it = items[q]
        if it.kind == 4 and not it.user then
          n_sp = n_sp + 1
          s_w = s_w + (it.legacy_give or it.nw/4)
        end
      end
      if n_sp > 0 then
        -- a word ending in a closing mark keeps its hang; spaces only cover the rest
        local hang = (items[m].kind == 3) and (items[m].tail_hang or 0) or 0
        if hang > 0 then hang = hang + P.latin_add end
        -- Word sizes this allowance from the unscaled glyphs (gap7: 90% lines fit as at 100%)
        local u = (unit_width(first, j0, m) - hang) / (M.par_scale or 1)
        return math.min(s_w, u * n_sp / (3 * n_sp - 2)) + math.min(hang, base) - base
      end
    end
    local start = run_before(first, j) or (items[j].kind == 3 and j or m + 1)
    local sp = {}
    for q = math.max(start, first + 1), m - 1 do
      if items[q].kind == 4 and not items[q].user then sp[#sp + 1] = q end
    end
    local far = 0
    for q = first + 1, math.max(start, first + 1) - 1 do
      if items[q].kind == 4 and not items[q].user and not items[q].rigid then far = far + 1 end
    end
    far = math.min(0.5 * bp * far, 1 * bp)
    -- older modes: only where no compressible punctuation precedes (the no-grid phase set shrinks nothing there)
    if compat ~= 15 and k > 0 then return 0 end
    if #sp == 0 then
      if P.nogrid and k==0 then
        local remote=0
        for q=first+1,math.max(start,first+1)-1 do remote=remote+compressible_space(items,q) end
        -- a CJK character may take the spaces' shrink in older modes, not in mode 15 (gap9 probes)
        return autos_in(first,core)>0 and math.min(remote,auto/2) or (compat == 15 and 0 or remote)
      end
      if P.nogrid and k>0 and m==core and items[core].kind==0 then
        local remote=0
        for q=first+1,math.max(start,first+1)-1 do
          local it=items[q]
          if it.kind==4 and not it.user and not it.rigid then remote=remote+1 end
        end
        return -.25*bp*math.max(remote-1,0)
      end
      return (k == 0) and far or 0
    end
    if k > 0 then
      if items[j].kind == 3 then return 0 end
      return -0.25 * bp * (#sp - 1)
    end
    local per = 0
    for _, q in ipairs(sp) do per = per + compressible_space(items,q) end
    per = math.min(per, mixed_space_limit * items[sp[1]].nw)
    if m > core then return per end
    local cap
    if items[j].kind == 3 then
      if items[start].gap > 0 then
        local s = 0
        for i = j0, j do s = s + items[i].nw end
        cap = s / 3
      else
        cap = unit_width(first, j0, m) / 3 + 0.5 * bp
      end
    else
      cap = unit_width(first, j, m) / 3
    end
    local hang = 0
    if items[m].kind == 3 and m == core then
      hang = (items[m].tail_hang or 0)
      if hang > 0 then hang = hang + P.latin_add end
    end
    local b2 = base - math.min(hang, base)
    return math.min(b2 + per, math.max(cap, b2)) - b2 + far
  end

  -- Word thresholds: test/engines/logs/mixed-line-budget-2013.lvt mixed-line-budget-balance-2013.lvt mixed-line-budget-cell-2013.lvt
  -- Mode 15, justified line with CJK text: the largest overflow with which Word still takes a unit.
  -- give is what the line can be narrowed by: a quarter of each typed space, half of each CJK-Latin gap, half of
  -- each compressible mark, and the closing mark at the end of the unit. Narrowing the line may take at most half
  -- the share that widening it without the unit would take; each place between two CJK characters widens by 1/128
  -- of a cell there, and a balanced space next to one counts as CJK. Returns nil where this is not the rule.
  local function mixed_budget(first, j0, j, core, m)
    if compat ~= 15 or not P.justify or not P.compress or P.toc or j0 ~= j
        or items[m].code or not has_cjk(first, m) then return nil end
    local give, widen, pairs = 0, 0, 0
    local start = text_start(first)
    local unit = j
    while unit > first + 1 and items[unit - 1].kind == 4 do unit = unit - 1 end
    for q = first, core do
      local it = items[q]
      if q > first and it.gap > 0 then
        give = give + it.gap / 2
        if q < unit then widen = widen + it.gap / 2 end
      end
      if it.kind == 4 then
        if it.user or it.rigid and not P.balance then return nil end
        if q > first and q < core then
          -- a balanced half-width space, next to CJK text, keeps its width
          local before, after = P.balance and items[q - 1].kind <= 2, P.balance and items[q + 1].kind <= 2
          local g = (before or after) and 0 or compressible_space(items,q)
          give = give + g
          if q < unit then
            widen = widen + g
            pairs = pairs + (before and 1 or 0) + (after and 1 or 0)
          end
        end
      elseif it.kind <= 2 then
        if q > first and q < unit and it.gap == 0 and items[q - 1].kind <= 2 then pairs = pairs + 1 end
        local after_mark = it.kind == 2 and q > first and items[q - 1].kind == 1 and not it.paired
        if P.cjk_compress ~= false and (it.spot or after_mark) and q < core and not (it.kind == 2 and q == start) then
          give = give + it.full / 2
        end
      end
    end
    -- a Latin full stop may follow the closing mark; it has no full width. No mark hangs out of a table cell:
    -- there a full-width one gives half like the others and a Latin one nothing.
    if m > core and items[m].kind <= 2 then give = give + items[m].full / (P.table_cell and 2 or 1)
    elseif not P.table_cell and items[m].kind == 3 and (items[m].tail_hang or 0) > 0 then give = give + items[m].tail_hang + P.latin_add end
    -- the gap between the unit and the next line is not set but still counts
    if m < n and items[m + 1].gap > 0 then give = give + items[m + 1].gap / 2 end
    if give <= 0 then return 0 end
    local u = 0
    for q = unit, m do u = u + items[q].gap + (q == m and items[q].kind <= 2 and items[q].full or items[q].nw) end
    return math.min(give, u * give / (give + 2 * (widen + pairs * (p + ex) / 128)))
  end

  -- Word thresholds: test/engines/logs/mixed-line-budget-*.lvt
  -- Before mode 15, with explicit punctuation compression and any grid: a line with CJK text narrows by half of
  -- each compressible mark, half of each CJK-Latin gap and the space above half the Latin average width.
  -- With balanced widths a space gives a quarter of the grid increment only.
  -- The unit sets the limit: a word with its preceding space, a CJK character after a space likewise,
  -- half of the previous advance otherwise. A closing mark after the unit adds its full width. Returns nil where this is not the rule.
  local function legacy_budget(first, j0, j, core, m)
    local tc = items[core]
    if not P.legacy_mixed or P.toc or not P.compress or j0 ~= j
        or m ~= core and not (m == core + 1 and items[m].kind == 1)
        or tc.code or tc.symbol or not (tc.kind == 0 and j == core or tc.kind == 3 and tc.glyphs and j == core)
        or tc.kind == 3 and tc.gn == 1 and (legacy_dashes[tc.c] or tc.c == 62)
        or not has_cjk(first, m) then return nil end
    local give, unit, cap = half * spots(first, j), j, nil
    while unit > first + 1 and items[unit - 1].kind == 4 do unit = unit - 1 end
    for q = first + 1, core do
      local it = items[q]
      if it.kind == 4 and (it.user or it.rigid and not P.balance) then return nil end
      give = give + it.gap / 2 + compressible_space(items, q)
    end
    if unit < j then
      cap = 0
      for q = unit, core do cap = cap + items[q].nw end
    elseif tc.kind == 3 then
      cap = tc.nw - ((tc.gn or 0) > 1 and (tc.head_w or 0) + P.latin_add or 0.3 * bp)
    else
      local prev = items[j - 1]
      cap = j > first and prev.kind == 3 and prev.glyphs and ((prev.tail_w or 0) + P.latin_add + tc.gap) / 2 or half
    end
    if tc.kind == 3 and not P.table_cell and not (compat == 11 and tc.tail == 37) and (tc.tail_hang or 0) > 0 then
      give = give + tc.tail_hang + P.latin_add
    end
    -- the unit includes the mark, which hangs out of a line but not out of a table cell
    if m > core then
      give = give + items[m].full / (P.table_cell and 2 or 1)
      cap = cap + items[m].full
    end
    return math.min(give, cap)
  end

  -- ===== legal break points between item k and k+1, by TeX's rules =====
  -- glue not after a discardable node, penalties below 10000, kern or math followed by glue, discretionaries.
  -- Returns the break node, or nil.
  -- Whether Word breaks a line after a dash inside a word. The
  -- answer depends on the compatibility mode and on punctuation compression, which only an explicit setting turns on.
  local function dash_break(ch)
    if not (P.cjk_compress ~= false and P.cjk_compress_given) then
      if ch == 45 or ch == 0x2013 or ch == 0x2014 then return true end
      return compat >= 14 and (ch == 0x2010 or ch == 0x2012)
    end
    if compat == 15 then return true end
    if compat == 14 then return ch == 0x2010 or ch == 0x2012 or ch == 0x2013 end
    return false
  end
  -- Tests: w-p/paragraph/inline-object-break
  local function breakpoint_after(k)
    if k >= n then return nil end
    local core = items[k].core
    if not core then return nil end
    -- A later word's glue cannot belong to this break (language-flow, he-IL).
    local stop = items[k + 1].first
    -- A directly adjacent inline box has no inter-character glue. Break
    -- at its own edge, never at a later word's glue or across a penalty.
    if stop and core.next==stop then
      -- Tests: w-p/paragraph/inline-object-spacing w-p/paragraph/inline-object-spacing-15
      if items[k].drawing_edge or (items[k].inline_object and items[k+1].inline_object) then return stop end
      if items[k].kind<=1 and stop.id==HLIST and items[k+1].frame and stop.width>0 then return stop end
      if core.id==HLIST and items[k].frame and core.width>0 and items[k+1].kind==0 then return stop end
    end
    if core.id == DISC then
      local hy = false
      for r in traverse(core.replace) do if r.id == GLYPH and r.char == 45 then hy = true end end
      if hy and items[k].code and compat ~= 15 then return nil end
      if hy and not items[k].code and not dash_break(45) then return nil end
      return core.next
    end
    if core.id == GLYPH and core.char == 45 then
      if items[k].code then
        if compat == 15 then return core.next end
        return nil
      end
      if dash_break(45) then return core.next end
      return nil
    end
    -- Word may break between two em dashes; set in a Latin font they have no glue between them
    if core.id == GLYPH and core.char == 0x2014 and items[k + 1].c == 0x2014 then
      return items[k + 1].first
    end
    -- No other punctuation inside a word, not even a slash, is a break point
    if core.id == GLYPH and not items[k].code then
      local ch = core.char
      if (ch == 0x2010 or ch == 0x2012 or ch == 0x2013 or ch == 0x2014) and dash_break(ch) then return core.next end
    end
    local prev = core
    local g = core.next
    while g do
      local id = g.id
      if id == GLUE then
        local pid = prev.id
        if pid ~= GLUE and pid ~= KERN and pid ~= PENALTY and pid ~= MATH then return g end
      elseif id == PENALTY then
        if g.penalty < 10000 then return g end
      elseif id == KERN or id == MATH then
        if g.next and g.next.id == GLUE then return (id == KERN) and g or g.next end
      elseif id == DISC then
        return g.next
      end
      if g == stop then break end
      prev = g; g = g.next
    end
    return nil
  end
  -- forced break (\newline, \\) after k
  local function mandatory_after(k)
    if not items.forced or k >= n then return false end
    local g = items[k].core and items[k].core.next
    local stop = items[k + 1].first
    while g and g ~= stop do
      if g.id == PENALTY and g.penalty <= -10000 then return true end
      g = g.next
    end
    return false
  end
  -- Word's start/end rules on top of TeX's: % ℃ ° may not start a line, $ ( [ may not end one
  local function mirrored_pair(it)
    return P.compat<15 and it.kind==3 and it.glyphs and ((it.head==41 and it.tail==40)
      or (it.head==93 and it.tail==91) or (it.head==125 and it.tail==123))
  end
  local function legal_after(k)
    if k >= n then return true end
    -- A mirrored bracket pair around an embedded run is a complete unit.
    -- Keep the shaped endpoints intact for measurement and repeated fits.
    if P.rtl and items[k+1].kind==4 and not items[k+1].user and mirrored_pair(items[k]) then
      return breakpoint_after(k)~=nil
    end
    if items[k].break_kind == 'word-wrap' then
      return not may_not_start(items[k + 1]) and not may_not_end(items[k])
    end
    if items[k].emergency or items[k].soft then return true end
    if breakpoint_after(k) == nil then return false end
    if may_not_start(items[k + 1]) or may_not_end(items[k]) then return false end
    return true
  end

  local function bad_end(k)
    local t = items[k]
    if P.rtl and mirrored_pair(t) then return false end
    return (t.kind == 4 and not t.user) or may_not_end(t)
  end

  -- A right stop positions the tail but does not shorten the title line.
  -- A stop inside the margin may slip forward if the page number still
  -- fits. Legacy Word also allows this beyond the indented right edge.
  local function tab_fit(shift, prefix, page)
    local tab,edge=P.toc_tab-shift,P.toc_edge-shift
    local room=tab-prefix
    if room >= page then return room end
    if room < -eps then return end
    local forward=page+.12*bp
    if P.toc_legacy_tail and prefix<=edge+eps then return forward end
    local limit=tab>=edge-eps and P.toc_full-shift or edge
    if prefix+forward<=limit+eps then return forward end
  end

  local function scan_line(i, li, collect, carried_space)
    local candidates = collect and {} or nil
    local previous=i>1 and items[i-1]
    local isfirst = li == 1
    local prefix = isfirst and indent or carried_space or 0
    local first_text = text_start(i)
    local token = items[first_text]
    local needed = token and token.kind == 3 and token.glyphs
      and width_of(items, i, first_text) + math.max(0, prefix) or 0
    local sh = shape(li, needed)
    measure = sh.width
    if P.toc_tab then
      local boundary=compat<15 and P.toc_full or P.toc_edge
      measure=math.max(measure,boundary-sh.shift)
    end
    -- below mode 15 with "automatically adjust right indent" on, a line holds a whole number of cells
    local full = tex.hsize
    local cellcap = measure
    if P.grid and P.cell0 and P.cell0 > 0 then
      local cells = math.floor((full + eps) / P.cell0)
      cellcap = P.cell0 * cells - (full - measure)
    end
    local snaps = P.grid and compat ~= 15 and P.ari and not P.table_cell
    local capacity = snaps and cellcap or measure
    local code_limit = capacity
    if P.code_right and sh.shift + measure >= tex.hsize - eps then
      code_limit = math.max(0, P.code_right - sh.shift)
    end
    local first = i
    local last = i
    local j = i
    local deep = false
    local forced_end = false
    local have = false
    local first_unit = nil
    -- how many glyphs of the Latin item `run` fit after `acc` of the line is used
    local function glyphs_that_fit(run, acc)
      local g = 0
      for i, gn in ipairs(run.glist) do
        local extra = (run.hangul and is_hangul(gn.char) and is_cjk_font(gn.font)) and P.excess
          or (run.code and 0 or P.latin_add)
        local add = gn.width + extra + (run.fb or 0) + (run.hangul_gaps and run.hangul_gaps[i] or 0)
        local limit = P.code_overhang and run.code and code_limit or capacity
        if acc + add <= limit + eps then acc = acc + add; g = i else break end
        if g == i and i < #run.glist and M.cluster_attr and node.get_attribute(gn,M.cluster_attr)
            and node.get_attribute(gn,M.cluster_attr) == node.get_attribute(run.glist[i+1],M.cluster_attr) then
          g = 0
          for previous = i-1,1,-1 do
            if node.get_attribute(run.glist[previous],M.cluster_attr) ~= node.get_attribute(gn,M.cluster_attr) then
              g = previous; break
            end
          end
        end
      end
      return g
    end

    -- Items joined without a break point (a hyphen Word does not break at) form one word. When that word is wider
    -- than the line, it is cut where the first item that no longer fits reaches the margin, as a single wide word is
    do
      local ts = text_start(first)
      local acc = prefix
      for k = first, ts - 1 do local x = items[k]; if not (x.kind == 4 and not x.user and first > 1) then acc = acc + x.nw end end
      local q = ts
      while q < n and not legal_after(q) and acc + items[q].nw <= capacity + eps do acc = acc + items[q].nw; q = q + 1 end
      local run = items[q]
      if q > ts and run.kind == 3 and run.glyphs and run.gn >= 2 and acc + run.nw > capacity + eps then
        local g = glyphs_that_fit(run, acc)
        if g >= 1 and g < #run.glist then
          split_run(items, q, g, P)
          if q <= remote_scanned then remote_gaps, remote_stack, remote_scanned = nil, nil, 0 end
          n = #items
        end
      end
    end

    local function make_line(k, line_deep, line_end, line_forced, w)
      w = w or (width_of(items, first, k) + prefix)
      local hyphen = k < n and items[k].hyphen_disc
      if hyphen then w = w + items[k].hyphen_delta end
      local over = w - capacity
      local tail = k
      while tail > first and items[tail].kind == 4 do tail = tail - 1 end
      local extended = P.code_overhang and items[tail].code and over > eps or false
      local extent,tail_width=measure,nil
      if P.toc_tab and items[tail].toc_tail then
        local page=items[tail].nw
        tail_width=tab_fit(sh.shift,w-page,page) or page
        extent=math.max(measure,w-page+tail_width)
      end
      return { first = first, last = k, width = w, over = over, tail_width=tail_width,
        -- a dropped trailing space may have cleared the deep flag; the closer still needs its hang rule
        deep = items[k].kind == 1 and (line_deep or over > eps), forced = line_forced or false,
        ragged = line_end or k >= n or extended, code_overhang = extended,
        bp = (k < n) and ((items[k].emergency or items[k].soft)
          and items[k + 1].first or breakpoint_after(k)) or nil,
        measure = extent, capacity = capacity, cellcap = cellcap, shift = sh.shift, carried_space = carried_space,
        hyphen_disc = hyphen, hyphen_delta = hyphen and items[k].hyphen_delta or 0,
        code_limit = code_limit, isfirst = isfirst, forced_end = line_end or false,
        wrap_row = sh.wrap_row, wrap_skip = sh.wrap_skip }
    end
    local function offer(k, line_deep, line_end, width)
      if candidates and (line_end or (not bad_end(k) and legal_after(k))) then
        candidates[#candidates + 1] = make_line(k, line_deep, line_end, nil, width)
      end
    end

    -- Candidate ends advance monotonically. Accumulate the interior once,
    -- keeping the addition order of width_of. Only the current last item
    -- needs the trailing-space and paired-punctuation rules.
    local width_prefix, width_next = 0, first
    local measured_end, measured_width
    while j <= n do
      local it = items[j]
      -- a unit: opening brackets, one character or Latin run, closing brackets; a
      -- bracket the language's list lets end or start a line stands alone
      local m = j
      if it.kind == 2 and may_not_end(it) then
        while m + 1 <= n and items[m + 1].kind == 2 and may_not_end(items[m + 1]) do m = m + 1 end
        if m + 1 <= n and items[m + 1].kind ~= 1 and items[m + 1].kind ~= 4 then m = m + 1 end
      end
      local core = m
      while true do
        local before = m
        while m + 1 <= n and items[m + 1].kind == 1 and may_not_start(items[m + 1]) do m = m + 1 end
        -- Latin closing punctuation right after it ((x), 20 %,) moves with the unit
        local nxt = items[m + 1]
        -- mode 15 keeps the following dash with the Latin unit; older modes may break before it
        if nxt and nxt.kind == 3 and nxt.glyphs and nxt.gn == 1
            and (ascii_close[nxt.head] and may_not_start(nxt) or (P.nogrid and compat == 15 and m == core and items[core].kind == 3
                 and items[core].glyphs and connectors[nxt.head] and items[core].break_kind ~= 'word-wrap')) then
          m = m + 1
        end
        if m == before then break end
      end
      -- quoted punctuation: the first enclosed mark is the core
      if P.nogrid and it.kind == 2 and core == j and m > core then
        core = core + 1
      end
      while width_next < m do
        local x = items[width_next]
        if not (width_next == first and first > 1 and x.kind == 4 and not x.user) then
          width_prefix = width_prefix + x.nw
          if width_next > first then width_prefix = width_prefix + x.gap end
        end
        width_next = width_next + 1
      end
      local x, w = items[m], width_prefix
      if x.kind ~= 4 or x.user then
        w = w + (x.paired and x.full or x.nw)
        if m > first then w = w + x.gap end
      end
      w = w + prefix
      measured_end, measured_width = m, w
      local spacing = it.kind == 4
      if not spacing and first_unit == nil then first_unit = m end
      local code_unit = P.code_overhang and items[m].code
      local limit = code_unit and code_limit or capacity
      if P.toc_tab and x.toc_tail and have then
        if tab_fit(sh.shift,w-x.nw,x.nw) then
          last=m
        elseif compat==15 and P.toc_tab>P.toc_edge+eps and last>first_text then
          -- Modern Word carries the final word with a tail outside the indent.
          last=last-1
        end
        break
      elseif P.code_overhang and w > code_limit + eps and code_unit then
        break
      elseif w <= limit + eps or (midword_tail(x, P) and w - x.tail_hang <= limit + eps) then
        last = m
        have = have or not spacing
        local mandatory = mandatory_after(m)
        offer(m, deep, mandatory, w)
        if mandatory then forced_end = true; break end
        j = m + 1
      else
        if m > core and midword_tail(items[core + 1], P) and P.cjk_compress == false then break end
        -- no ordinary text after code that already sticks out
        if P.code_overhang and not code_unit and have
            and width_of(items, first, last) + prefix > capacity + eps then break end
        local need = w - (snaps and math.min(cellcap, capacity) or capacity)
        if it.kind == 1 then break end
        if it.kind == 3 and it.glyphs and ascii_close[it.head]
          and not (j > first and items[j - 1].kind == 4 and not items[j - 1].user) then
          break
        end
        if it.kind == 2 and core == j then break end
        local j0 = j
        if spacing and m > core and items[core + 1].kind == 3 and items[core + 1].glyphs and ascii_close[items[core + 1].head] then
          core = core + 1
          local b = j
          while b > first and items[b - 1].kind == 4 do b = b - 1 end
          if b > first and items[b - 1].kind == 3 and items[b - 1].glyphs then j0 = b - 1 end
        end
        local t = mixed_budget(first, j0, j, core, m) or legacy_budget(first, j0, j, core, m)
        if not t then
          t = unit_budget(first, j0, j, core, m, isfirst)
          t = t + space_shrink(first, j0, j, core, m, spots(first, j) + ((it.kind == 2 and core > j) and 1 or 0), t)
        end
        if M.trace then
          local txt = {}
          for q = j, m do local x = items[q]; txt[#txt + 1] = x.c and trace_char(x.c) or (x.kind == 4 and "_" or "[]") end
          trace("unit %d..%d kind=%d %s need=%.3f budget=%.3f k=%d autos=%d", j, m, it.kind, table.concat(txt), need / bp, t / bp, spots(first, j), autos_in(first, j))
        end
        if P.balanced_fit and t>0 and items[core].kind==3 then
          for q=first,core do
            local item=items[q]
            if q>first and item.gap>0 then need=need+(items[q-1].size+ex)/4-item.gap end
            if item.kind==3 and item.glyphs then need=need+item.gn*(ex/2-P.latin_add) end
          end
        end
        -- Glyphs are drawn with the increment truncated to the device unit, but the limit applies to the exact width.
        if P.grid and not P.balanced_fit and t > 0 and P.spacing == 0 and P.char_grid_extra > 0 then
          local cell, inc = P.char_grid_extra, P.balance and P.char_grid_extra/2 or P.char_grid_extra
          for q = first, core do
            local x = items[q]
            if q > first and x.gap > 0 and (P.balance or items[q-1].kind <= 2) then need = need + (items[q-1].size + cell)/4 - x.gap end
            if x.kind == 3 and x.glyphs then need = need + x.gn*(inc - P.latin_add)
            elseif x.kind == 4 and not x.user and not x.rigid then need = need + inc - P.space_add end
          end
        end
        if need <= t + (compat == 15 and tight_eps or eps) then
          last = m
          have = true
          deep = m > core
          local mandatory = mandatory_after(m)
          offer(m, deep, mandatory, w)
          if mandatory then forced_end = true; break end
          j = m + 1
        else
          break
        end
      end
    end
    if not have then
      last = first_unit or first
      -- a Latin run that does not fit even on an empty line breaks at the glyph that overflows
      local ts = text_start(first)
      local it = items[ts]
      local w0 = prefix
      for k = first, ts - 1 do local x = items[k]; if not (x.kind == 4 and not x.user and first > 1) then w0 = w0 + x.nw end end
      if (last == ts or (P.code_overhang and it.code)) and it.kind == 3
          and it.glyphs and it.gn >= 2 and it.nw > measure / 2 then
        local g = glyphs_that_fit(it, w0)
        if P.code_overhang and it.code and last > ts and g == #it.glist then g = g - 1 end
        if g >= 1 and g < #it.glist then
          split_run(items, ts, g, P)
          measured_end = nil
          if ts <= remote_scanned then remote_gaps, remote_stack, remote_scanned = nil, nil, 0 end
          n = #items
          last = ts
        end
      end
    end

    -- a line may not end in a space, an opener, a Latin left bracket or an unbreakable place
    local function optional_hyphen_fits(k)
      if not items[k].hyphen_disc or k>=n then return true end
      local reserve=items[k].hyphen_delta
      -- Legacy automatic hyphenation includes the word-space allocation in
      -- its fit test. Explicit optional hyphens reserve only their own ink.
      -- Legacy automatic hyphenation accounts for font-space advance; explicit optional hyphens check only their own width.
      if compat<15 and P.nogrid and not P.rtl and not items[k].code
          and (node.getproperty(items[k].hyphen_disc) or {}).docxlike_word_host_auto then
        local fid=items[k].tailfont or items[k].font
        if fid then reserve=reserve+fspace(fid) end
      end
      local need=width_of(items,first,k)+prefix+reserve-capacity
      if need<=eps then return true end
      if P.nogrid and P.justify and P.compress and compat==15 then
        local pool=0
        for q=first,k do
          if items[q].kind<=2 then return false end
          if q>first and q<k then pool=pool+compressible_space(items,q) end
        end
        return need<=pool+eps
      end
      return false
    end
    if not forced_end then
-- Tests: w-p/paragraph/paragraph-final-glue
      -- The paragraph end is already legal. Backtracking over terminal glue
      -- can split a fitting formula at its last relation.
      while last < n and last > first and (bad_end(last) or not legal_after(last)
          or not optional_hyphen_fits(last)) do
        last = last - 1
      end
    end
    local forced = false
    if not forced_end and not legal_after(last) then
      while last + 1 <= n and not legal_after(last) do last = last + 1 end
      forced = true
    end
    -- a paragraph's final spaces join the last line
    if not forced_end and last + 1 <= n then
      local k = last + 1
      while k <= n and items[k].kind == 4 do k = k + 1 end
      if k > n then last = n end
    end
    local line = make_line(last, deep, forced_end, forced, last==measured_end and measured_width or nil)
    if candidates then candidates[#candidates + 1] = line end
    if M.trace then
      local txt = {}
      for k = first, last do local it = items[k]; txt[#txt+1] = it.c and trace_char(it.c) or (it.kind == 4 and "_" or "[" .. (it.head and trace_char(it.head) or "?") .. "]") end
      trace("LINE w=%.2f/%.2f over=%.2f deep=%s forced=%s %s", line.width / bp, capacity / bp, line.over / bp, tostring(deep), tostring(forced), table.concat(txt))
      if M.trace_items then
        for k = first, last do
          local it = items[k]
          trace("  it %d kind=%d %s nw=%.2f gap=%.2f w=%.2f gn=%s rigid=%s", k, it.kind,
            it.c and trace_char(it.c) or (it.head and trace_char(it.head) or "?"), it.nw / bp, it.gap / bp, (it.w or 0) / bp, tostring(it.gn), tostring(it.rigid))
        end
      end
    end
    return line, candidates
  end

  local function greedy()
    local lines, i = {}, 1
    local carried_space
    while i <= n do
      local line = scan_line(i, #lines + 1, false, carried_space)
      lines[#lines + 1] = line
      if P.wrap_next then P.wrap_next(line) end
      i = line.last + 1
      -- A word space that cannot fit starts the next line at its full width.
      -- line.width already includes any previous carry (latin-midword-carry-v1).
      carried_space = nil
      local space = items[i]
      if P.nogrid and P.align == 'left' and not line.forced_end and space and space.kind == 4 and not space.user
          and M.wordwrap_attr and node.get_attribute(space.first, M.wordwrap_attr) == 1
          and line.width + space.nw > line.measure + eps then
        carried_space = space.nw
      end
    end
    return lines
  end

  local lines
  if P.code_overhang and M.code_optimal and not P.wrap_next then
    local ps = tex.parshape
    local stable = 2
    if type(ps) == "table" and #ps > 0 then stable = math.max(stable, #ps)
    elseif tex.hangindent ~= 0 then stable = math.max(stable, math.abs(tex.hangafter) + 1) end
    local function score(line)
      if line.code_overhang then
        if line.width > line.code_limit + eps then return math.huge end
        for k = line.first, line.last do
          if items[k].kind ~= 4 and not items[k].code
              and width_of(items, line.first, k) + (line.isfirst and indent or 0) > line.capacity + eps then
            return math.huge
          end
        end
      end
      local cost = 10
      if line.code_overhang then
        local room = math.max(P.em, line.code_limit - line.capacity)
        cost = cost + 20 + 100 * (line.over / room)^2
      elseif line.last < n and not line.forced_end then
        local elasticity = 0
        for k = line.first, line.last do
          local it = items[k]
          if it.kind == 4 and not it.user then elasticity = elasticity + it.nw end
          if k > line.first then
            if it.gap > 0 then elasticity = elasticity + it.gap end
            if it.kind <= 2 and items[k - 1].kind <= 2 then elasticity = elasticity + P.em / 10 end
          end
          if it.spot then elasticity = elasticity + P.em / 4 end
        end
        local ratio = math.abs(line.over) / math.max(P.em / 4, elasticity)
        cost = cost + 100 * ratio^2
      elseif line.last == n and not line.isfirst then
        local fraction = line.width / math.max(P.em, line.capacity)
        cost = cost + 200 * (math.max(0, .2 - fraction) / .2)^2
      end
      if line.last < n and items[line.last].soft then cost = cost + (items[line.last].break_cost or 5) end
      if line.forced then cost = cost + 100000 end
      return cost
    end
    local function emergency(line)
      return line.last < n and items[line.last].emergency and 1 or 0
    end
    local function better(a, b)
      return not b or a.emergency < b.emergency
        or (a.emergency == b.emergency and a.cost < b.cost)
    end
    local function total(path)
      local state = { cost = 0, emergency = 0 }
      for _, line in ipairs(path) do
        state.cost = state.cost + score(line)
        state.emergency = state.emergency + emergency(line)
      end
      return state
    end
    local changed, best, baseline, audit
    repeat
      changed = false
      lines = greedy()
      baseline = total(lines)
      best = nil
      audit = M.check_optimal and n <= 14 and {} or nil
      local states = { [1] = { [1] = { cost = 0, emergency = 0, li = 1 } } }
      for first = 1, n do
        for _, state in pairs(states[first] or {}) do
          local before = n
          local _, candidates = scan_line(first, state.li, true)
          if n ~= before then changed = true; break end
          local edges
          if audit then
            audit[first] = audit[first] or {}
            edges = {}
            audit[first][math.min(state.li, stable)] = edges
          end
          for _, line in ipairs(candidates) do
            local line_cost, line_emergency = score(line), emergency(line)
            if edges then edges[#edges + 1] = { last = line.last, cost = line_cost, emergency = line_emergency } end
            local candidate = { cost = state.cost + line_cost,
              emergency = state.emergency + line_emergency, li = state.li + 1,
              previous = state, line = line }
            if candidate.cost < math.huge then
              if line.last == n then
                if better(candidate, best) then best = candidate end
              else
                local nextfirst = line.last + 1
                local phase = math.min(candidate.li, stable)
                states[nextfirst] = states[nextfirst] or {}
                if better(candidate, states[nextfirst][phase]) then states[nextfirst][phase] = candidate end
              end
            end
          end
        end
        if changed then break end
      end
    until not changed
    if best then
      lines = {}
      local state = best
      while state.line do table.insert(lines, 1, state.line); state = state.previous end
      trace("OPTIMAL lines=%d cost=%.3f greedy=%.3f emergency=%d/%d", #lines,
        best.cost, baseline.cost, best.emergency, baseline.emergency)
      if M.check_optimal then
        M.check_optimal({ cost = best.cost, emergency = best.emergency,
          greedy_cost = baseline.cost, greedy_emergency = baseline.emergency, lines = lines,
          graph = audit, stable = stable, count = n })
      end
    end
  else
    lines = greedy()
  end
  if #lines > 0 then lines[#lines].islast = true end
  return lines
end

-- Pictures in a line (\includegraphics, or a box marked by \docxinsert[pictures]): on the grid the line takes a whole
-- number of grid lines with the picture centred; off the grid the ascent is the picture's height and the extra
-- of multiple spacing goes below it.
local IMAGE_RULE = 2
-- Every line is scanned; the scan uses direct nodes.
local image_hd
do
  local D = node.direct
  local d_traverse, d_getlist, d_getsubtype = D.traverse, D.getlist, D.getsubtype
  local d_getattribute, d_getshift = D.get_attribute, D.getshift
  local d_getheight, d_getdepth, d_todirect = D.getheight, D.getdepth, D.todirect
  local function is_picture(g, id)
    if id == RULE then return d_getsubtype(g) == IMAGE_RULE end
    return id == HLIST and M.picture_attr ~= nil and d_getattribute(g, M.picture_attr) == 1
  end
  local function scan_image(list)
    local img, txt = false, false
    for g, id in d_traverse(list) do
      if is_picture(g, id) then img = true
      elseif id == GLYPH then txt = true
      elseif id == HLIST or id == VLIST then
        local inner = d_getlist(g)
        if inner then
          local i, t = scan_image(inner)
          img = img or i; txt = txt or t
        end
      end
    end
    return img, txt
  end
  local function has_image(list)
    local img, txt = scan_image(list)
    return img and not txt
  end
  image_hd = function(list)
    local h, d = 0, 0
    if not list then return h, d end
    for g, id in d_traverse(d_todirect(list)) do
      local box = id == HLIST or id == VLIST
      local inner = box and d_getlist(g)
      if is_picture(g, id) or (inner and has_image(inner)) then
        local sh = box and d_getshift(g) or 0
        local gh, gd = d_getheight(g), d_getdepth(g)
        if gh - sh > h then h = gh - sh end
        if gd + sh > d then d = gd + sh end
      end
    end
    return h, d
  end
end
local function image_line(ih, id, pitch)
  local tot = ih + id
  local n = math.max(1, math.ceil(tot / pitch - 0.001))
  local total = n * pitch
  local asc = ih + (total - tot) / 2
  return asc, total - asc
end
local function image_line_free(ih, id, ctx)
  local size = ctx.natpara / (ctx.latin and ctx.nat_latin or ctx.nat_cjk)
  local extra = (ctx.k - 1) * ctx.nat_latin * size
  if extra < 0 then extra = 0 end
  return ih, math.max(id, extra)
end

local function mark_math_objects(head)
  -- Locate delimiters in the engine. Only visit the contents of math spans
  -- in Lua, before the paragraph is split at relations or operators.
  local found = false
  for marker in traverse_id(MATH, head) do
    found = true
    local opening = marker.subtype == 0
    local n = marker
    repeat
      local p = node.getproperty(n) or {}
      p.docxlike_math_object = true
      node.setproperty(n, p)
      n = n.next
    until not opening or not n or n.id == MATH
  end
  return found
end
local inline_math_metrics_attr=luatexbase.attributes['docxlike@math@metrics@attr']
local inline_math_font_attr=luatexbase.attributes['docxlike@math@font@attr']
local warned_math_fonts={}
local omml_import_attr=luatexbase.attributes['docxlike@omml@attr']

-- tables keep their own size even in an exact-height line
local function native_table_hd(head)
  local h, d = 0, 0
  local attribute = M.table_attr
  if not attribute then return h, d end
  for n in traverse(head) do
    if (n.id == VLIST or (n.id == HLIST and not is_packed(n)))
        and node.get_attribute(n, attribute) == 1 then
      local _, nh, nd = node.dimensions(n, n.next)
      h, d = math.max(h, nh), math.max(d, nd)
    end
  end
  return h, d
end

local function linebox(box, ctx, strut_h, strut_d)
  local properties = node.getproperty(box) or {}
  properties.docxlike_line_leading = 0
  node.setproperty(box, properties)
  local list = box.list
  -- Exact baseline lines take their height and depth from the strut. Use
  -- the engine's attribute search before measuring individual fonts: only
  -- tables, special text alignment and math diagnostics need the full walk.
  M.talign_attr = M.talign_attr or luatexbase.attributes["docxlike@talign@attr"]
  if ctx.exact and ctx.no_math and not M.trace and list
      and not (M.talign_attr and node.find_attribute(list,M.talign_attr))
      and not (M.table_attr and node.find_attribute(list,M.table_attr)) then
    box.height, box.depth = math.max(strut_h,0), math.max(strut_d,0)
    local ea = luatexbase.attributes['docxlike@exact@attr']
    if ea then node.set_attribute(box,ea,1) end
    return
  end
  if not ctx.exact then
    local ih, id = image_hd(list)
    if ih > 0 then
      if ctx.snap and ctx.pitch > 0 then
        box.height, box.depth = image_line(ih, id, ctx.pitch)
      else
        local height, depth = image_line_free(ih, id, ctx)
        box.height, box.depth = height, id
        properties.docxlike_line_leading = math.max(0, depth - id)
      end
      return
    end
  end
  local H, A, D = 0, 0, 0
  local mathH, mathA, mathD = 0, 0, 0
  local last_math_fid
  local objA, objD = 0, 0
  local last_font, font_size, font_height, font_ascent
  M.pos_attr = M.pos_attr or luatexbase.attributes["docxlike@pos@attr"]
  -- glyph_metrics takes a direct node
  local direct = node.direct
  local d_getfont, d_attribute, d_getproperty = direct.getfont, direct.has_attribute, direct.getproperty
  local todirect, tonode = direct.todirect, direct.tonode
  local pos_attr = M.pos_attr
  local function glyph_metrics(g)
    local fid = d_getfont(g)
    if fid ~= last_font then
      last_font = fid
      -- Resolve each face once per paragraph, including a small-cap run's
      -- original size. Position and code attributes still belong to the glyph.
      local pair = ctx.font_metrics and ctx.font_metrics[fid]
      if pair then
        font_size, font_height, font_ascent = pair[1], pair[2], pair[3]
      else
        local f = font.getfont(fid)
        font_size = docxlike.run and docxlike.run.metric_size[fid] or f and f.size or 0
        font_height, font_ascent = nil, nil
      end
    end
    if font_size == 0 then return end
    local h, a
    if ctx.mono and M.code_attr and (direct.get_attribute(g, M.code_attr) or 0) > 0 then
      h, a = ctx.natpara, ctx.asc_para
    else
      if not font_height then
        local metrics = docxlike and docxlike.metrics and docxlike.metrics.for_font(fid)
        if metrics then font_height, font_ascent = metrics.natural * font_size, metrics.ascent * font_size
        elseif is_cjk_font(fid) then font_height, font_ascent = ctx.nat_cjk * font_size, ctx.asc_cjk * font_size
        else font_height, font_ascent = ctx.nat_latin * font_size, ctx.asc_latin * font_size end
        ctx.font_metrics = ctx.font_metrics or {}
        ctx.font_metrics[fid] = {font_size, font_height, font_ascent}
      end
      h, a = font_height, font_ascent
    end
    -- raised or lowered text (w:position) moves the glyph's ascent and descent with it
    local r = pos_attr and d_attribute(g, pos_attr) or 0
    if h > H then H = h end
    if a + r > A then A = a + r end
    if h - a - r > D then D = h - a - r end
  end
  local function object_metrics(g)
    local _, height, depth = node.dimensions(g, g.next)
    if omml_import_attr and node.has_attribute(g,omml_import_attr)==1 then
      local fid=inline_math_font_attr and node.has_attribute(g,inline_math_font_attr)
      local f=fid and font.getfont(fid)
      if f and f.mathparameters then
        -- Word reserves the selected MATH font's leading above imported objects.
        -- Only line allocation changes; glyphs and native breaks stay intact.
        height=height+math.max(0,f.mathparameters.MathLeading or 0)
      end
    end
    if height > objA then objA = height end
    if depth > objD then objD = depth end
  end
  local function word_math_metrics(g)
    if not inline_math_metrics_attr or node.has_attribute(g,inline_math_metrics_attr)~=1 then return end
    local fid=inline_math_font_attr and node.has_attribute(g,inline_math_font_attr)
    -- Unattributed text inside a formula is not evidence of a missing MATH table.
    local captured=fid and fid>0
    if not captured and g.id==GLYPH then fid=g.font end
    if fid and fid>0 then
      if fid==last_math_fid then return end
      local f=font.getfont(fid)
      local metrics=docxlike.metrics.for_math_font(fid)
      if metrics and f then
        last_math_fid=fid
        local h,a=metrics.natural*f.size,metrics.ascent*f.size
        mathH=math.max(mathH,h);mathA=math.max(mathA,a);mathD=math.max(mathD,h-a)
      elseif captured and not warned_math_fonts[fid] then
        -- without an OpenType MATH font the formula keeps its own box (LaTeX metrics)
        warned_math_fonts[fid]=true
        texio.write_nl('term and log','Package docxlike Warning: OpenType MATH metrics unavailable for '
          ..tostring(f and f.fullname or fid)..'; inline math keeps its LaTeX metrics.')
      end
    elseif g.id==HLIST and g.head then
      for child in traverse(g.head) do word_math_metrics(child) end
    end
  end
  local function page_metrics(list)
    for g in traverse(list) do
      if g.id==GLYPH then glyph_metrics(todirect(g))
      elseif g.id==HLIST and g.head then page_metrics(g.head) end
    end
  end
  -- Read the first text-alignment mode and the exact-height table extents
  -- in the metrics pass, before adjusting any glyphs.
  local align_attr, mode = M.talign_attr, nil
  local table_attr = ctx.exact and M.table_attr
  local table_h, table_d = 0, 0
  for n, id in direct.traverse(list and todirect(list)) do
    if align_attr and not mode then mode = d_attribute(n, align_attr) end
    local p = d_getproperty(n)
    if id == GLYPH and not (p and p.docxlike_math_object) then glyph_metrics(n)
    else
    local g = (id == HLIST or id == VLIST or id == RULE or p and p.docxlike_math_object) and tonode(n)
    if table_attr and (id == HLIST or id == VLIST) and node.get_attribute(g, table_attr) == 1
        and (id == VLIST or not is_packed(g)) then
      local _, height, depth = node.dimensions(g, g.next)
      table_h, table_d = math.max(table_h, height), math.max(table_d, depth)
    end
    if p and p.docxlike_math_object then
      word_math_metrics(g)
      if id == GLYPH or id == HLIST or id == VLIST or id == RULE then
        object_metrics(g)
      end
    elseif id == HLIST and is_packed(g) then
      for m in direct.traverse_id(GLYPH, direct.getlist(n)) do glyph_metrics(m) end
    elseif id==HLIST and toc_tail_attr and node.get_attribute(g,toc_tail_attr)==1 and not ctx.snap then
      for page in traverse(g.head) do
        if page.id==HLIST and node.get_attribute(page,toc_tail_attr)==2 then page_metrics(page.head) end
      end
    elseif id == HLIST or id == VLIST or (id == RULE and g.width ~= 0) then
      object_metrics(g)
    end
    end
  end
  -- The outer display box already includes the math leading and grid.
  if H==0 and objA>0 and not ctx.exact and getbool('l__docxlike_display_metrics_bool') then
    box.height,box.depth=objA,objD
    M.last_text_ascent=objA
    return
  end
  -- a line without characters uses the paragraph's font
  if H == 0 then
    H, A = ctx.natpara, ctx.asc_para
    D = H - A
  end
  local max_run_height = H
  H = A + D
  if not ctx.exact and not ctx.snap and max_run_height>ctx.natpara+1 then
    local pixel=.12*65781.76
    A=math.min(H,math.ceil((A-1)/pixel)*pixel)
    D=H-A
  end
  max_run_height=math.max(max_run_height,mathH)
  A,D=math.max(A,mathA),math.max(D,mathD)
  H=A+D
  local asc, desc
  if ctx.exact then
    asc, desc = math.max(strut_h, table_h), math.max(strut_d, table_d)
  elseif ctx.snap and ctx.pitch > 0 then
    local n = math.ceil(H / ctx.pitch - 0.001)
    local total = math.max(ctx.bls, n * ctx.pitch)
    asc = A + (total - H) / 2
    desc = total - asc
  elseif ctx.minimum then
    local total = math.max(ctx.minimum, H)
    asc, desc = A + total - H, H - A
  else
    asc, desc = A, D
    -- leading follows the tallest run; descent may come from another font
    properties.docxlike_line_leading = math.max(0, ctx.k - 1) * max_run_height
  end
  -- exact line height: boxes and formulas do not stretch the line
  if not ctx.exact then
    if objA > asc then asc = objA end
    if objD > desc then desc = objD end
  end
  if ctx.note_line_box then
    -- In a bottom-of-page footnote, Word keeps the outgoing leading with
    -- every line, including the final line of each page's note fragment.
    -- Allocating it in the depth makes it count in the insertion split.
    desc = desc + properties.docxlike_line_leading
    properties.docxlike_line_leading = 0
  end
  box.height = asc; box.depth = desc
  M.last_text_ascent = A
  -- text alignment (CJK typography): characters of different sizes line up at the top or centre of the
  -- line instead of on the baseline, measured with each font's ascent and descent
  if mode == 1 or mode == 2 then
    local function each(list, fn)
      for g in traverse(list) do
        if g.id == GLYPH then fn(g)
        elseif g.id == HLIST and is_packed(g) then each(g.list, fn) end
      end
    end
    local function ad(g)
      local a, d = docxlike.metrics.win(g.font)
      local f = font.getfont(g.font)
      if not a or not f then return nil end
      local sz = docxlike.run and docxlike.run.metric_size[g.font] or f.size
      return a * sz, d * sz
    end
    local LA, LD = 0, 0
    each(list, function(g) local a, d = ad(g); if a then LA = math.max(LA, a); LD = math.max(LD, d) end end)
    each(list, function(g)
      local a, d = ad(g)
      if a then
        local shift = mode == 1 and (LA - a) or ((LA - LD) - (a - d)) / 2
        g.yoffset = g.yoffset + math.floor(shift + 0.5)
      end
    end)
  end
  if ctx.exact then
    local ea = luatexbase.attributes["docxlike@exact@attr"]
    if ea then node.set_attribute(box, ea, 1) end
  end
  trace("BOX H=%.2f A=%.2f obj=%.2f+%.2f k=%.3f %s -> %.2f+%.2f", H / 65536, A / 65536, objA / 65536, objD / 65536, ctx.k,
    ctx.exact and "exact" or (ctx.snap and "snap" or "auto"), asc / 65536, desc / 65536)
end

-- Set one line: fix glue and kern widths and pack the hlist. Footnotes, floats, marks and vadjust material move
-- out of the line as TeX does; \vadjust pre goes before it (anchored frames and shapes rely on that).
local function append_list(list, inner)
  if list then
    local t = node.tail(list); t.next = inner; inner.prev = t
    return list
  end
  return inner
end
local function has_migrating(list)
  for _, id in node.direct.traverse(node.direct.todirect(list)) do
    if id == INS or id == MARK or id == ADJUST then return true end
  end
end
local function move_out(box)
  local moved, pre = nil, nil
  if not box.list or not has_migrating(box.list) then return moved, pre end
  local g = box.list
  while g do
    local nx = g.next
    local id = g.id
    if id == INS or id == MARK or id == ADJUST then
      box.list = node.remove(box.list, g)
      g.prev = nil; g.next = nil
      if id == ADJUST then
        -- insert the whole vadjust list: node.insert_after only takes one node
        local inner = g.list; g.list = nil
        local is_pre = g.subtype == 1
        node.free(g)
        if inner then
          if is_pre then pre = append_list(pre, inner) else moved = append_list(moved, inner) end
        end
      else
        moved = moved and node.insert_after(moved, node.tail(moved), g) or g
      end
    end
    g = nx
  end
  return moved, pre
end

local function balance_line_directions(head, P)
  local stack = P.direction_stack
  local incoming
  if stack and #stack > 0 then
    incoming = {}
    for i,entry in ipairs(stack) do incoming[i] = entry end
  end
  for n in traverse_id(node.id("dir"), head) do
    if not stack then stack = {} end
    if n.subtype == 0 then stack[#stack+1] = n
    elseif #stack > 0 then stack[#stack] = nil end
  end
  if not stack then return head end
  P.direction_stack = stack
  -- reopen inline directions after each line break
  for i = incoming and #incoming or 0,1,-1 do
    head = node.insert_before(head,head,node.copy(incoming[i]))
  end
  for i = #stack,1,-1 do
    local cancel = node.copy(stack[i]); cancel.dir = "-" .. stack[i].dir:sub(-3)
    head = node.insert_after(head,node.tail(head),cancel)
  end
  return head
end

-- Kerns for the items of a line. An item keeps the direct number of its own kerns.
local span_width, new_kern_after
do
  local D = node.direct
  local todirect, getnext, getid, getwidth = D.todirect, D.getnext, D.getid, D.getwidth
  local getkern, setkern, new, insert_after = D.getkern, D.setkern, D.new, D.insert_after
  span_width = function(first, last)
    local w, g, stop = 0, todirect(first), todirect(last)
    while g do
      local id = getid(g)
      if id == GLYPH or id == HLIST or id == VLIST or id == RULE or id == GLUE then w = w + getwidth(g)
      elseif id == KERN then w = w + getkern(g)
      elseif id == DISC then w = w + nodewidth(D.tonode(g)) end
      if g == stop then break end
      g = getnext(g)
    end
    return w
  end
  new_kern_after = function(head, n, amount)
    local kn = new(KERN); setkern(kn, amount)
    insert_after(head, todirect(n), kn)
    return kn
  end
end
-- Consecutive paragraphs can have identical shaped advances, classes and
-- breaks. Keep one paragraph's spacing edits by input ordinal, never its
-- nodes. Repack the current glyphs, marks and links through the normal path.
local layout = {}
do
  local D = node.direct
  local next_node, next_attr = D.getnext, D.getattributelist
  local getfont, getchar, getwidth = D.getfont, D.getchar, D.getwidth
  local previous, prefix, delay
  local max_nodes, retry_after = 4096, 12
  -- Characters may differ only within one spacing class, with equal
  -- advances, the same face and the same two language-specific prohibitions.
  local function equivalent(c, other, g)
    if not ((is_digit(c) and is_digit(other)) or (is_latin_letter(c) and is_latin_letter(other))
        or (c >= 0x4e00 and c <= 0x9fff and other >= 0x4e00 and other <= 0x9fff)) then return false end
    local rules = kinsoku_of(g)
    return rules.start[c] == rules.start[other] and rules['end'][c] == rules['end'][other]
  end
  -- A cheap admission check avoids building descriptors for unrelated text.
  -- It is never used in place of the full comparison below.
  local function repeated(head)
    local key, count = 0, 0
    for n in D.traverse_id(GLYPH, head) do
      local c = getchar(n)
      key = key * 31 + (is_digit(c) and 48 or c)
      count = count + 1
      if count == 8 then break end
    end
    if key ~= prefix then delay = 0 end
    local ok = count == 8 and key == prefix and delay == 0
    if delay > 0 then delay = delay - 1 end
    prefix = key
    return ok
  end
  local function attributes(list, a, match)
    local i = 0
    local p = list ~= 0 and next_node(list)
    while p do
      local id = D.getfield(p,'number')
      if id == M.wordwrap_attr or id == M.code_attr or id == M.cluster_attr or id == M.cluster_start_attr then return false end
      local v = D.getfield(p,'value')
      if match then
        if a[i+1] ~= id or a[i+2] ~= v then return false end
      else a[i+1], a[i+2] = id, v end
      i = i + 2
      p = next_node(p)
    end
    return i == #a
  end
  local function inspect(head, spec, match)
    local nodes, indices, attrs = {}, not match and {}, {}
    local i = 0
    for n,id,sub in D.traverse(head) do
      i = i + 1
      if i > max_nodes then return end
      local s = spec[i]
      if match then
        if not s or id ~= s.id or sub ~= s.sub then return end
      else
        s = {id=id,sub=sub}; spec[i]=s; indices[n]=i
      end
      nodes[i] = n
      if id == GLYPH or id == GLUE or id == HLIST then
        local list = next_attr(n) or 0
        if not attrs[list] then
          local a = match and s.attrs or {}
          if not attributes(list,a,match) then return end
          attrs[list] = a
        elseif match and attrs[list] ~= s.attrs then return end
        if not match then s.attrs = attrs[list] end
      end
      if id == GLYPH or id == HLIST and sub ~= 3 then
        local g = n
        if id == HLIST then
          g = D.getlist(n)
          if not is_packed(D.tonode(n)) or not g or D.getid(g) ~= GLYPH or next_node(g) then return end
          local prop = D.getproperty(g)
          if prop and prop.docxlike_text_character then return end
        end
        local fid, c = getfont(g), getchar(g)
        if c < 32 or c > 126 and (not is_cjk_font(fid) or is_hangul(c)) or harf(fid) then return end
        if match then
          if fid ~= s.font or getwidth(n) ~= s.width then return end
          if c ~= s.c and (id ~= GLYPH or not equivalent(c,s.c,g)) then return end
        else s.font, s.c, s.width = fid, c, getwidth(n) end
      elseif id == GLUE then
        local w, stretch, shrink, so, sho = D.getglue(n)
        if w < 0 or so > 0 and sub ~= 15 or D.getproperty(n) then return end
        if match then
          if w ~= s.width or stretch ~= s.stretch or shrink ~= s.shrink or so ~= s.so or sho ~= s.sho then return end
        else s.width,s.stretch,s.shrink,s.so,s.sho=w,stretch,shrink,so,sho end
      elseif id == KERN or id == PENALTY then
        local v = id == KERN and D.getkern(n) or D.getpenalty(n)
        if match and s.value ~= v then return end
        s.value = v
      elseif id == RULE then
        local w,h,d = D.getwhd(n)
        if w ~= 0 or match and (h ~= s.h or d ~= s.d) then return end
        s.h, s.d = h,d
      elseif id == HLIST then
        if getwidth(n) ~= 0 or D.getlist(n) then return end
      elseif id ~= LOCALPAR and id ~= MARK and id ~= WHATSIT then return end
    end
    if i ~= #spec then return end
    return nodes, indices
  end
  function layout.open(head, P, shape)
    if not P.nogrid or not P.balance or P.rtl or not P.justify or P.distributed or P.toc
        or P.table_cell or P.code_overhang or P.wrap_next or not P.cjk_compress
        or M.trace or M.trace_items or M._geometry_observer or next(cluster_cf_text) or M.compat ~= P.compat
        or tex.hangindent ~= 0 or tex.parshape or tex.nest.ptr ~= 0 then
      previous, prefix = nil, nil
      return
    end
    head = D.todirect(head)
    if not repeated(head) then previous = nil; return end
    local area = shape(1)
    local saved = previous
    previous = nil
    if saved and saved.width == area.width and saved.shift == area.shift then
      for k,v in pairs(P) do if saved.params[k] ~= v then saved = nil; break end end
      if saved then
        for k,v in pairs(saved.params) do if P[k] ~= v then saved = nil; break end end
      end
      if saved then
        local nodes = inspect(head, saved.spec, true)
        if nodes then
          previous = saved
          local last = saved.lines[#saved.lines].last
          if nodes[last+1] then
            D.setnext(nodes[last],nil); D.setprev(nodes[last+1],nil); D.flush_list(nodes[last+1])
          end
          if M.done_attr then
            local list, done
            for g in D.traverse_id(GLYPH,head) do
              local a = next_attr(g)
              if a and a == list then D.setattributelist(g, done)
              else
                D.set_attribute(g,M.done_attr,1)
                list, done = a, next_attr(g)
              end
            end
          end
          return {nodes=nodes}, saved.lines, saved.h, saved.d
        end
        -- Similar headings with different bodies should not pay for a new
        -- plan on every miss. Give the regular breaker the next few paragraphs.
        delay = retry_after
        return
      end
    end
    local spec = {}
    local nodes,indices = inspect(head, spec, false)
    delay = retry_after
    if nodes then return {indices=indices,plan={spec=spec,params=P,width=area.width,shift=area.shift,lines={}}} end
  end
  function layout.record(tape,head,line,h,d,ragged,hinted)
    local plan = tape.plan
    local data = {edits={},shift=line.shift,measure=line.measure,ragged=ragged,hinted=hinted}
    plan.lines[#plan.lines+1] = data
    plan.h,plan.d=h,d
    local index = tape.last or 0
    for n,id,sub in D.traverse(D.todirect(head)) do
      local k = tape.indices[n]
      if k then
        if k <= index then tape.plan = nil; return end
        index = k
        if not data.first then data.first = k end
        tape.indices[n] = nil
        if id == GLUE then data.edits[#data.edits+1] = {k,id,D.getglue(n)}
        elseif id == KERN then data.edits[#data.edits+1] = {k,id,D.getkern(n)} end
      elseif id == KERN then data.edits[#data.edits+1] = {index,id,D.getkern(n),insert=sub}
      elseif id == GLUE then data.edits[#data.edits+1] = {insert=sub,index,id,D.getglue(n)}
      else tape.plan=nil;return end
    end
    if not data.first then tape.plan=nil;return end
    data.last, tape.last = index,index
  end
  function layout.close(tape)
    local plan = tape.plan
    if not plan.lines[1] then return end
    -- Every retained node must have a place in exactly one line. Only the
    -- paragraph prefix and discardable trailing nodes can be outside them.
    local used = plan.lines[1].first - 1
    for i=1,used do
      local id = plan.spec[i].id
      if id ~= LOCALPAR and id ~= RULE and not (id == HLIST and plan.spec[i].sub == 3) then return end
    end
    for _,line in ipairs(plan.lines) do
      if line.first ~= used + 1 then return end
      used = line.last
    end
    for i=used+1,#plan.spec do
      local id = plan.spec[i].id
      if id ~= GLUE and id ~= PENALTY then return end
    end
    previous, delay = plan, 0
  end
  function layout.apply(tape,line)
    local nodes = tape.nodes
    local head = nodes[line.first]
    D.setprev(head,nil); D.setnext(nodes[line.last], nil)
    local anchor, last
    for _,edit in ipairs(line.edits) do
      local k,id = edit[1],edit[2]
      local n = nodes[k]
      if edit.insert then
        n = D.new(id,edit.insert)
        if k < line.first and not last then head = D.insert_before(head,head,n)
        else D.insert_after(head,anchor == k and last or nodes[k],n) end
        last,anchor = n,k
      end
      if id == KERN then D.setkern(n,edit[3]) else D.setglue(n,table.unpack(edit,3)) end
    end
    return D.tonode(head)
  end
end
local function allocate_line(items, line, P, strut_h, strut_d, indent, isfirst, ctx, headnode, tape)
  local measure,compat,bp = line.measure,P.compat,P.bp
  local setkern, getkern, tonode = node.direct.setkern, node.direct.getkern, node.direct.tonode
  local p = P.cell
  local half = p / 2
  local eps = P.eps
  local first, last = line.first, line.last
  local a, b = items[first], items[last]
  local head = headnode or a.first
  local nxt = line.bp or b.last.next
  -- a break node at the head of the list has nothing before it to cut from
  if nxt and nxt.prev then
    nxt.prev.next = nil
    nxt.prev = nil
  end
  head.prev = nil
  head = balance_line_directions(head,P)
  -- discardable nodes at the line start are dropped
  if not isfirst then
    local g = head
    while g and (g.id == GLUE or g.id == KERN or g.id == PENALTY or g.id == node.id("dir")) do
      if g.id == GLUE then g.width = 0; g.stretch = 0; g.shrink = 0
      elseif g.id == KERN then g.kern = 0 end
      g = g.next
    end
  end
  -- fix all glue except infinite stretch (\hfill), which takes the rest
  local hasfil = false
  for g in traverse_id(GLUE, head) do
    if P.nogrid and g.subtype == 15 then
      -- TeX's paragraph-final fill is not a user \hfill
      g.stretch = 0; g.stretch_order = 0; g.shrink = 0
    elseif g.stretch_order > 0 then hasfil = true; g.shrink = 0
    else g.stretch = 0; g.stretch_order = 0; g.shrink = 0 end
  end
  -- pad each item to its width with kerns: after the glyph for CJK characters and closers, before it for openers
  local function base_of(k)
    local it = items[k]
    if it.paired and k == last then
      if P.nogrid and P.compat ~= 15 and not line.deep and not line.forced then return it.nw end
      return it.full
    end
    return it.nw
  end
  local first_text=first
  while first_text<last and items[first_text].kind==4 do first_text=first_text+1 end
  -- insert_after needs the head of the list only when the node is nil
  local direct_head = node.direct.todirect(head)
  for k = first, last do
    local it = items[k]
    it.gapkern = nil; it.adj = nil; it.pre = nil; it.afterkern = nil
    if k > first and it.gap ~= 0 then
      local pv = items[k - 1]
      it.gapkern = new_kern_after(direct_head, pv.core or pv.last, it.gap)
    end
    if it.kind == 4 and it.user then
      -- user glue stays as written, even at the line start
    elseif it.kind == 4 then
      if k == first and first > 1 then it.core.width = line.carried_space or 0
      else it.core.width = k == last and 0 or it.nw end
      local g = it.core.next
      while g and g ~= it.last.next do if g.id == GLUE and g.subtype < 100 then g.width = 0 end; g = g.next end
    elseif it.rigid then
      -- boxes and formulas keep their width; the gap next to them is set separately
      local g = it.core and it.core.next
      while g and g ~= it.last.next do if g.id == GLUE and g.subtype < 100 then g.width = 0 end; g = g.next end
    elseif it.kind == 3 then
      -- Latin run: reset existing spacing and add the grid increment after each glyph
      for _, e in ipairs(it.kerns) do e[1].kern = e[2] end
      local g = it.first
      while g do
        if g.id == GLUE and g.subtype < 100 then g.width = 0 end
        if g == it.last then break end
        g = g.next
      end
      local add = (latinish[it.c] and it.w >= it.size * 0.9) and (it.nw - it.w)
        or ((it.code and 0 or P.latin_add) + (it.fb or 0))
      add=add+(it.logical_grid_add or 0)
      for i, g in ipairs(it.glist) do
        local amount = (it.hangul and is_hangul(g.char) and is_cjk_font(g.font)) and (P.excess + (it.fb or 0)) or add
        amount = amount + (it.hangul_gaps and it.hangul_gaps[i] or 0)
        -- Keep the terminal boundary used by the trailing-node cleanup.
        -- An internal zero tracking kern has no layout action.
        local final = g == it.last
        if amount ~= 0 or final then
          local kn = new_kern_after(direct_head, g, amount)
          if final then it.last = tonode(kn) end
        end
      end
      for _, d in ipairs(it.discs or {}) do
        local kn = node.new(KERN); kn.kern = add
        node.insert_after(head, d, kn)
        if d == it.last then it.last = kn end
      end
    else
      local w = span_width(it.first, it.last)
      it.spanw = w
      if it.kind == 2 then
        local kn = node.new(KERN)
        -- luatexja's half-width opener box sticks out to the left; pad the difference in front
        -- In a distributed line Word leaves the blank of the cell after the opener
        local grid_pad=P.grid and not P.distributed and (P.char_grid_extra or 0) or 0
        local tracking_pad=P.nogrid and (P.spacing or 0) or 0
        kn.kern = base_of(k) - it.full + (it.w - w) + grid_pad
        kn.kern=kn.kern+tracking_pad
        node.insert_before(head, it.first, kn)
        if it.first == head then head = kn end
        it.pre = kn
        local kn2 = node.new(KERN); kn2.kern = it.full - w - grid_pad
        kn2.kern=kn2.kern-tracking_pad
        if P.nogrid and compat~=15 and k==first_text and it.paired then
          local shift=it.full-base_of(k)
          kn.kern=kn.kern+shift; kn2.kern=kn2.kern-shift
        end
        node.insert_after(head, it.core or it.last, kn2)
        it.adj = node.direct.todirect(kn2)
      else
        local kn = new_kern_after(direct_head, it.core or it.last, base_of(k) - w)
        it.adj = kn
        if it.midpad then
          local pre = node.new(KERN); pre.kern = (base_of(k) - it.midpad) / 2
          node.insert_before(head, it.first, pre)
          if it.first == head then head = pre end
          it.pre = pre
          setkern(kn, getkern(kn) - pre.kern)
        end
      end
    end
  end
  local geometry
  if type(M._geometry_observer)=='function' then
    local observed={line={measure_bp=measure/bp,shift_bp=(line.shift or 0)/bp,
      indent_bp=(isfirst and indent or 0)/bp,isfirst=isfirst,islast=line.islast==true,
      deep=line.deep==true,forced=line.forced==true,align=P.align,nogrid=P.nogrid==true,
      balance=P.balance==true,cjk_compress=P.cjk_compress~=false,compat=compat,
      horizontal_stages_exact=(P.align=='left' or P.align=='justify') and not hasfil and not P.rtl},items={}}
    for k=first,last do
      local it=items[k]
      observed.items[#observed.items+1]={index=k,kind=it.kind,char=it.c or it.head,
        natural_bp=base_of(k)/bp,gap_before_bp=(k>first and it.gap or 0)/bp,
        glyph_count=it.gn or 0,rigid=it.rigid==true,paired=it.paired==true}
    end
    observed.natural=geometry_snapshot(head,(line.shift or 0)+(isfirst and indent or 0))
    if M._geometry_observer('natural',observed) then geometry=observed end
  end
  local count = last - first + 1
  local delta, after = {}, {}
  for k = first, last do delta[k] = 0; after[k] = 0 end
  local start = first
  while start < last and items[start].kind == 4 do start = start + 1 end
  -- a line ended by a bare \break (Word's Shift+Enter) is justified; \newline carries \hfil and stays ragged
  local shift_return = line.forced_end and not hasfil and not line.islast and not P.no_expand_shift_return
  -- before mode 15 the last line of a paragraph ending in a section break is justified too; the section break
  -- counts as a Shift+Enter for doNotExpandShiftReturn (probe sect-nonotes-11)
  local section_last = line.islast and P.section_end and not P.no_expand_shift_return
  local ragged = not P.distributed and ((line.ragged and not shift_return and not section_last)
    or (line.islast and not section_last) or P.align ~= "justify")
  local pure_latin = P.justify and (P.mixed_rule or grid_latin_line(items,first,last,P) or P.legacy_spaces)
  for k = first, last do
    if items[k].kind <= 2 then pure_latin = false; break end
  end
  local latin_text=pure_latin
  if latin_text then
    for k=first,last do
      if items[k].kind==3 and items[k].glyphs and not device_latin_run(items[k]) then latin_text=false;break end
    end
  end
  local hinted_latin=latin_text and not P.balance and not ragged and not line.forced and not hasfil and not P.rtl
  local legacy_gap_delta=0
  local legacy_gaps={}
  if hinted_latin then
    for k=first,last do
      local it=items[k]
      if it.kind==4 and not it.user and k>first and k<last then
        if compat~=15 and it.leading_kern and it.leading_kern~=0 then
          local extra=-it.leading_kern
          legacy_gaps[k]=extra
          legacy_gap_delta=legacy_gap_delta+extra
        end
      end
    end
  end

  -- The alignment range is a whole number of cells below mode 15 when "automatically adjust right indent" is
  -- on and the section has a character grid, otherwise the full text width. In a section without a grid the
  -- recorded cell width is ignored.
  local target = line.capacity
  local tab_shrink=P.toc_tab and compat<15 and last<#items and items[last+1].toc_tail
    and line.width>P.toc_edge-line.shift+P.eps
  if tab_shrink then target=P.toc_edge-line.shift end
  if M.compat < 15 and P.ari and P.justify and not P.table_cell and not P.nogrid
    and M.grid_on and P.cell0 and P.cell0 > 0 then
    local full = tex.hsize
    target = math.min(target, math.floor(full / P.cell0 + 1e-6) * P.cell0 - (full - measure))
  end
  local over = line.over + line.capacity - target + legacy_gap_delta
  local residual=0
  if P.balanced_fit and over>0 then
    local twip=bp/20
    residual=over%twip
    over=over-residual
  end
  if P.toc_legacy_tail and items[last].toc_tail and line.over>0 then
    -- only the page number may extend past a legacy right tab
    over=line.width-items[last].nw-target
  end
  -- code overhang changes the text only, not the line box, shading or borders
  if line.code_overhang then over = math.min(over, 0) end
  local uncompressed_hang=P.cjk_compress==false
  local final_hang_limit=uncompressed_hang and items[last].nw or half
  if P.nogrid and P.justify and (compat~=11 or uncompressed_hang) and line.islast and line.deep
      and not line.forced and not hasfil and over>eps and over<=final_hang_limit+eps
      and not items[last].symbol and (uncompressed_hang or not never_compressed[items[last].c]) then
    ragged = false
  end

  -- On a grid older modes shrink spaces only on lines with no compressible punctuation.
  local older_shrink = (P.mixed_rule or pure_latin) and compat ~= 15 and P.cjk_compress ~= false and P.cjk_compress_given
  if older_shrink and not P.legacy_mixed then
    for k = first, last do
      if items[k].spot then older_shrink = false; break end
    end
  end

  -- A Latin closing mark past the right edge: compress if the line can, otherwise hang the whole mark and
  -- justify the rest to the edge. Mode 15 also shrinks spaces in Latin runs, by a quarter each.
  local ascii_hang = 0
  do
    local lt = items[last]
    if over > 0 and not line.forced and not line.deep and not P.table_cell and not P.toc
      and lt.kind == 3 and (lt.tail_hang or 0) > 0 then
      local room = 0
      for k = first, last do
        if items[k].spot and not (items[k].kind == 2 and k == start) then room = room + half end
        if k < last and items[k + 1].gap > 0 then room = room + items[k + 1].gap / 2 end
        if (compat == 15 or older_shrink) and P.justify and k > first and k < last then
          local g = compressible_space(items,k,pure_latin)
          room = room + g
        end
      end
      if over > room + eps or midword_tail(lt, P) then ascii_hang = lt.tail_hang + P.latin_add end
    end
  end

  local compressed_drawing_line
  local whole_hang, paired_hang, in_place, cap_last = false, false, false, false
  if over - ascii_hang > 0 and not line.forced then
    local spot_idx = {}
    local balanced_closer = P.nogrid and P.balance and compat==11 and P.align=='justify'
      and not P.distributed and not ragged and not hasfil and last>start
    for k = first, last do
      local it = items[k]
      if balanced_closer and (it.kind>1 or it.symbol or it.paired) then balanced_closer=false end
      if it.spot and not (it.kind == 2 and k == start) and not (line.deep and k == last) then spot_idx[#spot_idx + 1] = k end
    end
    local need = over - ascii_hang
    -- mode 15 (and older modes on lines without compressible punctuation) shrinks Latin spaces first, then punctuation
    if tab_shrink or (compat == 15 or older_shrink) and P.justify then
      local sp, cap = {}, 0
      for k = first + 1, last - 1 do
        local g = compressible_space(items,k,pure_latin)
        if g > 0 then sp[#sp + 1] = { k, g }; cap = cap + g end
      end
      if cap > 0 then
        local take = math.min(need, cap)
        if take > 0 then
          for _, e in ipairs(sp) do delta[e[1]] = delta[e[1]] - e[2] * (take / cap) end
          need = need - take
        end
      end
    end
    local k = #spot_idx
    local cap = half
    local hang = 0
    local inline = need
    if line.deep and need>eps then
      local lt = items[last]
      if P.toc then
        hang=0
      elseif P.table_cell and P.justify and not ragged and not hasfil and P.cjk_compress ~= false
          and not lt.symbol and not never_compressed[lt.c] then
        -- Word thresholds: test/engines/logs/mixed-line-budget-cell-2010.lvt mixed-line-budget-cell-2013.lvt
        -- In a table cell the mark first loses the blank half it needs, and the text before it stays in place.
        local h = math.min(need, lt.full/2)
        delta[last] = delta[last] - h
        inline = need - h
      elseif P.nogrid and P.cjk_compress == false and not lt.symbol then
        -- with doNotCompress the closer keeps its full width; hanging it does not let earlier marks shrink
        local gap_room=0
        if compat==15 and P.justify then
          for q=first+1,last do gap_room=gap_room+items[q].gap/2 end
        end
        if need<=gap_room+eps then
          inline=need
        else
          hang = lt.nw
          inline = math.max(need - hang, 0)
          whole_hang = true
        end
      elseif compat == 11 and not (balanced_closer and lt.spot and need<=half+eps) then
        -- A justified balanced closer uses the half-cell allocation below.
        -- Otherwise the legacy closer hangs only as much as necessary.
        local h = (never_compressed[lt.c] or lt.symbol) and 0 or half
        paired_hang=P.nogrid and lt.paired and h>0
        hang = paired_hang and h or math.min(h,need)
        inline = math.max(need - hang,0)
        cap_last = hang > 0
      elseif never_compressed[lt.c] or lt.symbol then
        -- a closer that cannot shrink hangs completely
        hang = lt.nw
        inline = math.max(need - hang, 0)
        whole_hang = not lt.symbol
      else
        -- Modes 12-14: if half a cell from the closer is enough, only the closer shrinks. Otherwise the other
        -- compression points share the rest; if that is still not enough the closer hangs.
        local gap_room = 0
        if P.nogrid and not P.balance and not P.rtl and (P.justify or compat~=15) then
          for q=first+1,last do gap_room=gap_room+items[q].gap/2 end
        end
        if compat==15 and need>half+eps and need<=cap*k+gap_room+eps and gap_room>0 then
          -- Keep a full closing cell if internal compression alone fits the line.
          inline=need
        elseif need>half+eps and need<=half+cap*k+gap_room+eps and gap_room>0 then
          -- Retain the closer's half cell when automatic gaps can absorb the rest.
          delta[last]=delta[last]-half
          inline=need-half
          in_place,cap_last=true,true
        elseif need <= half + eps and P.justify and not ragged and not hasfil then
          delta[last] = delta[last] - half
          inline = 0
          in_place = true
          cap_last = true
        elseif need <= cap * k + eps then
          inline = need
        elseif need - half <= cap * k + eps then
          delta[last] = delta[last] - half
          inline = need - half
          in_place = true
          cap_last = true
        else
          hang = p
          inline = math.max(need - p, 0)
          whole_hang = true
          cap_last = true
        end
      end
    end
    if k > 0 then
      local each = math.min(inline / k, cap)
      for _, s in ipairs(spot_idx) do
        local take=each
        local it=items[s]
        if P.nogrid and compat~=15 and it.kind==1 then
          local _,right=punctuation_ink(it)
          if right then take=math.min(take,math.max(0,it.full-right)) end
        end
        delta[s]=delta[s]-take
        inline=inline-take
      end
    end
    -- Tests: w-p/paragraph/inline-object-latin
    -- For a word following a drawing, mixed_budget counts half of each
    -- automatic gap, including the one just beyond the line. Preserve
    -- the other half and spread any residual over text advances only.
    local advances
    if inline>eps and compat==15 and P.nogrid and P.balance and not ragged and not hasfil
        and not P.distributed and not P.rtl and last>start+1 and items[last-1].drawing_edge
        and items[last-1].inline_object and items[last+1] and items[last+1].gap>0 then
      advances=0
      for j=start,last do
        local it=items[j]
        if it.kind==0 and not it.symbol then advances=advances+1
        elseif it.glyphs and not it.code and not it.discs and not raised(it) and #it.glist==it.gn then
          for _,g in ipairs(it.glist) do
            if not is_latin_letter(g.char) then advances=nil; break end
          end
          if not advances then break end
          advances=advances+it.gn
        elseif not it.inline_object then advances=nil; break end
      end
    end
    -- what punctuation cannot absorb comes from CJK-Latin spaces
    if inline > eps then
      local open = {}
      for k2 = first, last - 1 do if items[k2 + 1].gap > 0 then open[#open + 1] = k2 end end
      local left = inline
      while left > eps and #open > 0 do
        local each = left / #open
        local share=P.balanced_fit and devtrunc(each) or each
        -- At fully alternating boundaries a Latin run can absorb a fractional
        -- device unit in thousandths of an em without exceeding its share.
        local latin_share=share
        if P.balanced_fit and #open==last-first and not line.deep and P.em>0
            and devround(each)>share then
          local unit=P.em/1000
          -- A fractional twip can still contribute to the font-unit share.
          latin_share=math.max(share,math.floor((each+residual/#open)/unit)*unit)
        end
        local nextopen = {}
        for _, k2 in ipairs(open) do
          local gap=items[k2+1].gap
          local room = ((advances or (P.nogrid and compat==15 and P.cjk_compress==false)) and gap/2 or gap) + after[k2]
          if room <= each then
            after[k2] = after[k2] - room; left = left - room
          else
            local prev=items[k2]
            local latin=prev.kind==3 and prev.gn==1 and prev.size==P.em
            after[k2] = after[k2] - (latin and latin_share or share); left = left - each
            nextopen[#nextopen + 1] = k2
          end
        end
        if #nextopen == #open then break end
        open = nextopen
      end
      inline = left
    end
    if advances and advances>0 and inline>eps then
      compressed_drawing_line=true
      local share=math.min(inline,items[last+1].gap/2)/advances
      for j=start,last do
        local it=items[j]
        if it.kind==0 then delta[j]=delta[j]-share
        elseif it.glyphs then
          delta[j]=delta[j]-share*it.gn
          for _,g in ipairs(it.glist) do new_kern_after(direct_head,g,-share) end
        end
      end
    end
  end

  local symbol_hang = line.deep and items[last].symbol and over > 0 and compat ~= 11
  -- make_line already includes indentation, carried glue and discretionary ink.
  local natural_w = line.width + legacy_gap_delta
  if items[last].paired then natural_w = natural_w - (items[last].full-base_of(last)) end
  if symbol_hang or whole_hang then natural_w = natural_w - items[last].nw end
  if paired_hang then natural_w=natural_w-half end
  natural_w = natural_w - ascii_hang
  local compressed = 0
  for k = first, last do compressed = compressed + delta[k] end
  local slack = target - (natural_w + compressed)
  if P.nogrid and (in_place or whole_hang) and slack>0 then
    -- a hanging closer replaces the space shrink done before, so give that shrink back first
    local shrink=0
    for k=first+1,last-1 do
      local it=items[k]
      if it.kind==4 and not it.user and not it.rigid and delta[k]<0 then
        shrink=shrink-delta[k]
      end
    end
    if shrink>0 then
      local refund=math.min(shrink,slack)
      for k=first+1,last-1 do
        local it=items[k]
        if it.kind==4 and not it.user and not it.rigid and delta[k]<0 then
          delta[k]=delta[k]*(1-refund/shrink)
        end
      end
      compressed=compressed+refund
      slack=slack-refund
    end
  end
  -- when a Latin closing mark hangs, the text before it is aligned to the right edge, the spaces sharing the rest
  if ascii_hang > 0 and slack > 0 and not P.distributed and not line.forced and not hasfil
      and (P.align == "left" or (P.justify and ragged)) then
    local sp, cjk = {}, false
    for k = first, last do
      local it = items[k]
      if it.kind <= 2 then cjk = true end
      if it.kind == 4 and not it.user and not it.rigid and k > first and k < last then sp[#sp + 1] = k end
    end
    if not cjk and #sp > 0 then
      for _, k in ipairs(sp) do delta[k] = delta[k] + slack / #sp end
      slack = 0
    elseif midword_tail(items[last], P) then
      -- Align the hanging mark to the right margin. Automatic CJK/Latin
      -- gaps take the spare width first; otherwise spread the letter gaps.
      local gaps = {}
      for k = start, last - 1 do
        if items[k + 1].gap > 0 then gaps[#gaps + 1] = k end
      end
      if #gaps == 0 then
        for k = start, last - 1 do
          if items[k].kind == 3 and items[k].glyphs then gaps[#gaps + 1] = k end
        end
      end
      for _, k in ipairs(gaps) do after[k] = after[k] + slack / #gaps end
      slack = 0
    end
  end
  if P.justify and not P.distributed and not ragged and not line.forced and not hasfil and slack > 0
    and (over <= 0 or symbol_hang or whole_hang or paired_hang or in_place or ascii_hang > 0) then
    -- Tests: w-p/paragraph/inline-object-spacing w-p/paragraph/inline-object-spacing-15
    local autos, spaces, cjkgaps, halves = {}, {}, {}, {}
    local terminal_object
    for k = first, last do
      local it = items[k]
      if k > first and it.gap > 0 then autos[#autos + 1] = k - 1 end
      if it.kind == 4 and not it.user and k > first and k < last then
        if it.rigid then halves[#halves + 1] = k else spaces[#spaces + 1] = k end
      end
      -- Older modes expand between drawings. Mode 15 keeps a run of
      -- adjacent drawings together when distributing the available width.
      -- Tests: w-p/paragraph/inline-object-grid
      local object_gap = k < last and it.inline_object and items[k+1].gap == 0
        and (items[k+1].kind == 0 or (compat~=15 and items[k+1].inline_object and it.core.next==items[k+1].core))
      if object_gap and compat==15 and k==last-1 then
        local j=k
        while j>start and items[j].gap==0 and items[j-1].inline_object
            and items[j-1].core.next==items[j].core do j=j-1 end
        if j>start and items[j].gap==0 and (items[j-1].kind<=1 or items[j-1].drawing_edge) then terminal_object=j end
      end
      if k < last and (it.kind <= 2 or object_gap or it.drawing_edge or (P.nogrid and it.kind == 3 and it.glyphs
          and items[k+1].kind <= 2 and items[k+1].gap == 0)) then
        cjkgaps[#cjkgaps + 1] = k
      end
    end
    -- extra width goes first to Latin spaces and CJK-Latin spaces (at most one gap each), then to all gaps
    if #spaces > 0 then
      local cap, total = 0, 0
      -- legacy no-grid text: balanced spaces take one natural advance, unbalanced two thirds; mode 15 half a space
      local word_space_limit = P.nogrid and (compat~=15 and (P.balance and 1 or 2/3) or 0.5) or 5/6
      for _, k in ipairs(spaces) do cap = cap + items[k].w * word_space_limit; total = total + items[k].w end
      local take = (#autos == 0 and #cjkgaps == 0) and slack or math.min(slack, cap)
      if total > 0 then
        for _, k in ipairs(spaces) do after[k] = after[k] + take * (items[k].w / total) end
        slack = slack - take
      end
    end
    if slack > 0 and #autos > 0 then
      local cap, weights = 0, {}
      for _, k in ipairs(autos) do
        weights[k] = P.grid and not P.balance and items[k].size/5 or items[k+1].gap
        cap = cap + weights[k]
      end
      local take = (#cjkgaps == 0) and slack or math.min(slack, cap)
      if cap > 0 then
        if P.nogrid and not P.balance and compat~=15 and take<cap then
          -- older modes: the gap before a Latin run takes twice the share of the gap after it
          local pending={table.unpack(autos)}
          local left=take
          while left>0 and #pending>0 do
            local total=0
            for _,k in ipairs(pending) do total=total+(items[k].size or p)*(items[k].kind==0 and 2 or 1) end
            local next_pending={}
            local saturated=false
            for _,k in ipairs(pending) do
              local weight=(items[k].size or p)*(items[k].kind==0 and 2 or 1)
              if left*weight/total>=weights[k] then
                after[k]=after[k]+weights[k]
                saturated=true
              else next_pending[#next_pending+1]=k end
            end
            if not saturated then
              for _,k in ipairs(pending) do
                local weight=(items[k].size or p)*(items[k].kind==0 and 2 or 1)
                after[k]=after[k]+left*weight/total
              end
              left=0
            else
              local remaining=0
              for _,k in ipairs(next_pending) do remaining=remaining+weights[k] end
              local previous=0
              for _,k in ipairs(pending) do previous=previous+weights[k] end
              left=math.max(0,left-(previous-remaining))
              pending=next_pending
            end
          end
        else
          for _, k in ipairs(autos) do after[k] = after[k] + take * (weights[k] / cap) end
        end
        slack = slack - take
      end
    end
    if slack > 0 and P.nogrid and compat == 15 then
      -- In Word's justified notes the automatic mark's half-em space uses
      -- a smaller stretch allowance, after the ordinary interword spaces.
      for k = first + 1, last - 1 do
        local it = items[k]
        if it.note_mark_space then
          local unit = .12 * bp
          local take = math.min(slack, math.floor(it.w * .25 / unit) * unit)
          after[k] = after[k] + take
          slack = slack - take
        end
      end
    end
    if slack > 0 and #cjkgaps > 0 then
      local nslots = #cjkgaps + #spaces + #autos + #halves
      local slots
      local doubled={}
      if P.nogrid then
        -- a boundary that is both a CJK gap and a CJK-Latin gap gets one share
        slots={}
        for _,pool in ipairs({cjkgaps,spaces,autos,halves}) do
          for _,k in ipairs(pool) do slots[k]=true end
        end
        nslots=0
        for _ in pairs(slots) do nslots=nslots+1 end
        if P.balance and P.cjk_compress==false then
          for _,k in ipairs(autos) do
            if items[k].kind==0 then
              local next_cjk=k+2
              while next_cjk<=last and items[next_cjk].kind==3 and items[next_cjk].glyphs do next_cjk=next_cjk+1 end
              if next_cjk<=last and items[next_cjk].kind==0 and items[next_cjk].gap>0 then
                doubled[#doubled+1]=k
                nslots=nslots+1
              end
            end
          end
        end
      end
      if P.nogrid and compat~=15 and P.cjk_compress~=false and over<=0 then
        local cjk_only=true
        for k=first,last do
          local it=items[k]
          if it.kind>2 then cjk_only=false; break end
        end
        if cjk_only then
          for k=first,last do
            local it=items[k]
            -- Balanced closing marks already occupy a full cell. Their
            -- side bearings do not create another expansion opportunity.
            if it.spot and not (P.balance and it.kind==1) then
              local left,right=punctuation_ink(it)
              local blank=right and (it.full-(right-left)) or it.full/2
              nslots=nslots+math.max(0,blank)/p
            end
          end
        else
          local label=start
          while label<last and items[label].kind==2 do label=label+1 end
          local it=items[label]
          if it.kind==3 and it.glyphs and it.nw<p then
            local tail=label+1
            if items[tail] and items[tail].kind==4 and not items[tail].user then tail=tail+1 end
            local cjk_tail=true
            for k=tail,last do if items[k].kind>2 then cjk_tail=false; break end end
            if cjk_tail and isfirst then nslots=nslots+math.max(indent,0)/p end
          end
        end
      end
      local each = slack / nslots
      if slots then
        for k in pairs(slots) do after[k]=after[k]+each end
        for _,k in ipairs(doubled) do after[k]=after[k]+each end
      else
        for _, k in ipairs(cjkgaps) do after[k] = after[k] + each end
        for _, k in ipairs(spaces) do after[k] = after[k] + each end
        for _, k in ipairs(autos) do after[k] = after[k] + each end
        for _, k in ipairs(halves) do after[k] = after[k] + each end
      end
      slack = slack - each * nslots
      -- Move the final gap before the entire run, keeping its neighbours fixed.
      if terminal_object then
        after[terminal_object-1] = after[terminal_object-1]+after[last-1]
        after[last-1] = 0
      end
    end
    if slack > 0 then
      local pool = (#spaces > 0) and spaces or autos
      if #pool > 0 then
        local each = slack / #pool
        for _, k in ipairs(pool) do after[k] = after[k] + each end
        slack = 0
      end
    end
  end

  if hinted_latin then
    for k=first,last do
      if items[k].kind==4 and not items[k].user and after[k]>0 then
        after[k]=compat==15 and devtrunc(after[k]) or math.floor(after[k]/(.05*bp)+1e-6)*(.05*bp)
      end
    end
  end
  if P.nogrid and not P.balance and compat==15 and not ragged and not line.forced and not hasfil then
    local cjk_only=true
    for k=first,last do if items[k].kind>2 then cjk_only=false;break end end
    if cjk_only then
      -- Carry fractional twips across ordinary gaps. A compressed trailing
      -- mark uses the residual space of its own cell instead.
      local total, emitted = 0, 0
      for k=first,last do
        if after[k]>0 and cap_last then
          -- Preserve an integral printer step when the entire row of gaps
          -- rounds to the same pixel extent; otherwise use device units.
          local pixel=.12*bp
          local snapped=math.floor(after[k]/pixel+.5)*pixel
          after[k]=math.abs(snapped-after[k])*(last-first)<=pixel/2 and snapped or devtrunc(after[k])
        elseif after[k]>0 then
          total=total+after[k]
          local edge=math.floor(total/(.05*bp)+1e-6)*(.05*bp)
          after[k]=devtrunc(edge-emitted)
          emitted=edge
        end
      end
    end
  end

  for k = first, last do
    local it = items[k]
    local extra = after[k]
    if it.kind <= 2 then
      local base = base_of(k)
      local target = base + delta[k] + extra
      -- a hanging or half-shrunk closer widens the line by half a cell (Word's underline ends there)
      if k == last and cap_last then target = math.min(target, it.full / 2) end
      -- A fully hanging mark still takes a gap, but no part of the measure.
      if k == last and whole_hang and P.distributed and not hasfil then target = 0 end
      if it.kind == 2 then
        it.pre.kern = it.pre.kern + delta[k]
        setkern(it.adj, target - it.spanw - it.pre.kern)
        trace('OPENER-PLACE char=%X paired=%s width=%.6f full=%.6f span=%.6f pre=%.6f delta=%.6f extra=%.6f target=%.6f',
          it.c or 0,tostring(it.paired),it.w/bp,it.full/bp,it.spanw/bp,it.pre.kern/bp,delta[k]/bp,extra/bp,target/bp)
      elseif it.midpad then
        it.pre.kern = (target - it.midpad) / 2
        setkern(it.adj, target - it.spanw - it.pre.kern)
      else
        setkern(it.adj, target - it.spanw)
      end
    elseif it.kind == 3 then
      if extra ~= 0 then
        local kn = node.new(KERN); kn.kern = extra
        node.insert_after(head, it.last, kn)
        it.last = kn
      end
    else
      if it.user then
        if extra ~= 0 then
          local kn = node.new(KERN); kn.kern = extra
          node.insert_after(head, it.last, kn)
        end
      elseif not ((k == first and first > 1) or k == last) then
        it.core.width = it.nw + delta[k] + extra + (legacy_gaps[k] or 0)
      end
    end
  end
  if M.trace_items then
    -- check: each item's nodes equal its width plus compression, stretch and gap
    for k = first, last do
      local it = items[k]
      local startn = it.pre or it.first
      if k == first and it.kind ~= 2 then startn = head end
      local stopn = (k < last) and (items[k + 1].pre or items[k + 1].first) or nil
      local span = node.dimensions(startn, stopn)
      local expect = base_of(k) + delta[k] + after[k] + ((k < last) and items[k + 1].gap or 0)
      if it.kind == 4 and not it.user and ((k == first and first > 1) or k == last) then
        expect = expect - it.nw + (k == first and line.carried_space or 0)
      end
      if math.abs(span - expect) > 200 then
        trace("  SPAN k=%d kind=%d %s span=%.3f expect=%.3f", k, it.kind, it.c and trace_char(it.c) or (it.head and trace_char(it.head) or "?"), span / bp, expect / bp)
      end
    end
  end
  local t = node.tail(head)
  while t and t ~= head and (t.id == GLUE or t.id == PENALTY) do
    if tape and tape.indices then tape.indices[node.direct.todirect(t)] = nil end
    local pr = t.prev; node.remove(head, t); node.free(t); t = pr
  end
  if (P.align == "center" or P.align == "right") and not hasfil then
    -- centred and right-aligned lines: fil glue at the start (and end when centred)
    local lead = node.new(GLUE); lead.stretch = 65536; lead.stretch_order = 2
    lead.next = head; head.prev = lead; head = lead
    if P.align == "center" then
      local fil = node.new(GLUE); fil.stretch = 65536; fil.stretch_order = 2
      node.insert_after(head, node.tail(head), fil)
    end
    local area = measure
    if M.compat < 15 and P.ari and not P.nogrid and M.grid_on and not P.table_cell
        and P.cell0 and P.cell0 > 0 then
      area = math.floor(measure / P.cell0 + 1e-6) * P.cell0
    end
    if area < measure then
      local kn = node.new(KERN); kn.kern = measure - area
      node.insert_after(head, node.tail(head), kn)
    end
  elseif ragged and not hasfil then
    local fil = node.new(GLUE); fil.subtype = 15; fil.stretch = 65536; fil.stretch_order = 2
    node.insert_after(head, node.tail(head), fil)
  elseif target < measure and not hasfil then
    local rest = measure - math.max(target, natural_w + compressed)
    if rest > 0 then
      local kn = node.new(KERN); kn.kern = rest
      node.insert_after(head, node.tail(head), kn)
    end
  end
  if isfirst and indent ~= 0 then
    -- LuaTeX cannot print a box without a direction
    local ib = node.new(HLIST); ib.dir = tex.textdir; ib.subtype = 3; ib.width = indent
    ib.next = head; head.prev = ib; head = ib
  end
  -- a Latin closing mark hanging into the margin is intended; a negative kern hides the overflow from TeX
  local tail = items[last]
  if not line.forced and line.over > 0 and tail.kind == 3 and (tail.tail_hang or 0) > 0 then
    local dw = node.dimensions(head)
    if dw > measure and dw - measure <= tail.tail_hang + P.latin_add + P.eps then
      local kn = node.new(KERN); kn.kern = measure - dw
      node.insert_after(head, node.tail(head), kn)
    end
  end
  if line.code_overhang then
    local dw = node.dimensions(head)
    if dw > measure then
      local kn = node.new(KERN); kn.kern = measure - dw
      node.insert_after(head, node.tail(head), kn)
    end
  end
  if P.toc and items[last].toc_tail then
    local tail=items[last].toc_tail
    local prefix=node.dimensions(head,tail)
    local goal=line.tail_width or math.max(items[last].nw,measure-prefix)
    if not line.tail_width and P.toc_legacy_tail and measure-prefix<items[last].nw-P.eps then
      goal=items[last].nw+.12*bp
    end
    local leader
    for g in traverse(tail.head) do
      if g.id==GLUE and g.leader then leader=g; break end
    end
    if leader and leader.leader.width>0 then
      local pitch=leader.leader.width
      local device_delta=0
      for g in traverse(head) do
        if g==tail then break end
        if g.id==GLYPH then device_delta=device_delta+g.width-devtrunc(g.width)
        elseif g.id==HLIST and is_packed(g) then
          for q in traverse_id(GLYPH,g.head) do device_delta=device_delta+q.width-devtrunc(q.width) end
        elseif g.id==GLUE then device_delta=device_delta+g.width-devtrunc(g.width)
        elseif g.id==KERN then device_delta=device_delta+g.kern-devtrunc(g.kern) end
      end
      local phase=pitch-((P.toc_origin+line.shift+prefix-device_delta)%pitch)-device_delta
      if P.grid then
        -- the tab measures the final CJK run on the 600-dpi printer grid
        local cursor=prefix
        local pixel=.12*bp
        for k=last-1,first,-1 do
          local it=items[k]
          if it.kind~=0 then break end
          local advance=base_of(k)+delta[k]+after[k]
          cursor=cursor+math.floor(advance/pixel+.5)*pixel-advance
        end
        for k=first,last-1 do
          local it=items[k]
          cursor=cursor-(it.logical_grid_add or 0)*(it.gn or 0)
          -- The printer locates the first complete dot after the grid
          -- advance of every word space, not the paragraph's fallback skip.
          if P.toc_tab and k>first and it.kind==4 and not it.user and not it.rigid then
            cursor=cursor+P.latin_add-P.space_add
          end
        end
        while prefix+phase<cursor-1 do phase=phase+pitch end
        while prefix+phase-pitch>=cursor-1 do phase=phase-pitch end
      end
      trace('TOC-TAIL prefix=%.6f pitch=%.6f delta=%.6f phase=%.6f page=%.6f',
        prefix/bp,pitch/bp,device_delta/bp,phase/bp,items[last].nw/bp)
      -- A cursor beyond the next dot skips a complete slot. Keep the
      -- phase inside one leader cell or TeX starts a cell too early.
      local skipped=0
      if P.toc_tab and phase>pitch then
        skipped=math.floor(phase/pitch)*pitch
        phase=phase-skipped
      elseif phase>pitch-tex.sp('.001pt') then phase=0 end
      local edge=math.max(0,phase)
      if leader.prev and leader.prev.id==GLUE then leader.prev.width=skipped-edge end
      if leader.next and leader.next.id==GLUE then
        local ink=pitch
        for g in traverse(leader.leader.head) do
          if g.id==HLIST then ink=g.width; break end
        end
        -- The last dot must clear the page field. On the character grid
        -- only a printer pixel can be lost to rounding at this boundary.
        local blank=math.max(0,pitch-ink)
        leader.next.width=edge-(P.toc_tab and math.min(blank,.12*bp) or blank)
      end
      for g in traverse(leader.leader.head) do
        if g.id==GLUE then g.width=phase; break end
      end
    end
    local packed=node.hpack(tail.head,goal,'exactly')
    tail.head=packed.head; packed.head=nil
    tail.width,tail.height,tail.depth=packed.width,packed.height,packed.depth
    tail.glue_set,tail.glue_sign,tail.glue_order=packed.glue_set,packed.glue_sign,packed.glue_order
    node.free(packed)
  end
  if line.hyphen_disc then
    local disc = line.hyphen_disc
    local replaced = disc.replace
    local soft = M.soft_hyphen_attr and node.get_attribute(disc,M.soft_hyphen_attr) == 1
    local hyphens, other = 0, false
    for g in traverse(disc.pre) do
      soft = soft or (M.soft_hyphen_attr and node.get_attribute(g,M.soft_hyphen_attr) == 1)
      if g.id == GLYPH then
        if g.char == 45 or g.char == 0x2010 then hyphens = hyphens+1 else other = true end
      end
    end
    soft = soft or (disc.subtype <= 1 and hyphens == 1 and not other)
    line.soft_hyphen = soft
    trace("OPTIONAL-HYPHEN rtl=%s soft=%s pardir=%s",tostring(P.rtl),tostring(soft),tostring(tex.pardir))
    if P.rtl and soft then
      -- in bidi paragraphs Word reserves the optional hyphen's width but does not draw it
      local reserve = node.new(KERN)
      for g in traverse(disc.pre) do reserve.kern = reserve.kern + nodewidth(g) end
      disc.replace = reserve
    else
      disc.replace = node.copy_list(disc.pre)
    end
    if replaced then node.flush_list(replaced) end
  end
  head = tag_cluster_controls(head)
  if P.distributed and not hasfil then
    local units={}
    for k=first,last do
      local it=items[k]
      if it.kind==3 and it.glist and #it.glist>0 then
        for _,g in ipairs(it.glist) do
          local cluster=M.cluster_attr and node.get_attribute(g,M.cluster_attr)
          local previous=units[#units]
          if cluster and previous and previous.cluster==cluster then previous.anchor=g
          else units[#units+1]={anchor=g,cluster=cluster} end
        end
      elseif it.kind~=4 or (not it.user and it.core.width>0) then
        units[#units+1]={anchor=it.adj and tonode(it.adj) or it.core or it.last}
      end
    end
    local spare=math.max(0,measure-node.dimensions(head))
    -- Mode 15 distributes ungridded alphabetic words as units. A lone
    -- word is centered. See test/w-pPr/paragraph-alignment/distributed.tex.in.
    local alphabetic = P.nogrid and not P.rtl and not P.balance
    local spaces = {}
    if alphabetic then
      for k=first,last do
        local it=items[k]
        if it.kind==4 and not it.user and not it.rigid then
          if k>first and k<last and it.core.width>0 then spaces[#spaces+1]=it.core end
        elseif it.kind==3 and it.glist and not it.code then
          for _,g in ipairs(it.glist) do
            if g.char>0x052F and g.char~=0x202F then alphabetic=false; break end
          end
        else alphabetic=false end
        if not alphabetic then break end
      end
    end
    local words = alphabetic and compat==15
    -- Legacy spacing shares a small remainder across spaces before tracking.
    if alphabetic and not words and #spaces>1 then
      for _,g in ipairs(spaces) do
        if spare/#spaces>g.width/2 then alphabetic=false; break end
      end
    end
    if #spaces>0 and (words or alphabetic and #spaces>1) then
      for i,g in ipairs(spaces) do
        g.width=g.width+math.floor(i*spare/#spaces)-math.floor((i-1)*spare/#spaces)
      end
    elseif #units>1 and not words then
      -- word spaces get their share first, then every grapheme boundary; half-cell spaces next to CJK are rigid
      for k=first,last do
        local it=items[k]
        if spare>0 and it.kind==4 and not it.user and not it.rigid and k>first and k<last then
          local take=math.min(spare,it.nw*.5);it.core.width=it.core.width+take;spare=spare-take
        end
        if spare>0 and it.gapkern and it.gap>0 then
          local take=math.min(spare,it.gap);setkern(it.gapkern,getkern(it.gapkern)+take);spare=spare-take
        end
      end
      local each=spare/(#units-1)
      if P.nogrid and not P.rtl then latin_device.spread(units,items,first,last,each,base_of,delta) end
      for i=1,#units-1 do
        local kn=node.new(KERN);kn.kern=each
        head=node.insert_after(head,units[i].anchor,kn)
      end
    elseif (#units==1 or words) and spare>0 then
      local before=node.new(KERN);before.kern=spare/2;head=node.insert_before(head,head,before)
      local after=node.new(KERN);after.kern=spare/2;head=node.insert_after(head,node.tail(head),after)
    end
  end
  if geometry then
    geometry.allocated=geometry_snapshot(head,line.shift or 0)
    for k=first,last do
      geometry.items[k-first+1].compression_bp=delta[k]/bp
      geometry.items[k-first+1].stretch_bp=after[k]/bp
    end
    M._geometry_observer('allocated',geometry)
  end
  local grid_step=P.grid and not P.rtl and latin_device.uniform_grid(items,first,last,P,raised)
  if not P.rtl and (hinted_latin and compat==15 or P.grid) then
    local shift,paint_font=0,nil
    for k=first,last do
      local it=items[k]
      if it.toc_tail then break end
      if it.kind==3 and device_latin_run(it) and not it.code and not raised(it) then
        for _,g in ipairs(it.glist) do
          if paint_font~=g.font then paint_font,shift=g.font,0 end
          g.xoffset=g.xoffset+shift
          local advance=grid_step and grid_step(g)-P.latin_add or device_advance(g)
          if advance then shift=shift+advance-g.width end
          shift=shift-(it.logical_grid_add or 0)
        end
      elseif it.kind~=4 then
        paint_font,shift=nil,0
      end
    end
    if hinted_latin and compat==15 then
      local position=0
      for g in traverse(head) do
        if g.id==GLYPH then g.xoffset=devtrunc(position+g.xoffset)-position end
        position=position+nodewidth(g)
      end
    end
  end
  if P.grid and not P.rtl then
    -- device tracking moves the painted glyphs, not the widths the scanner uses
    local extra=P.char_grid_extra or 0
    local tracking=(P.balance and devround(extra) or devtrunc(extra))-extra
    local run_font,shift=nil,0
    for k=first,last do
      local it=items[k]
      local glyph=it.core
      if glyph and glyph.id==HLIST then
        glyph=glyph.head
        while glyph and glyph.id~=GLYPH do glyph=glyph.next end
      end
      if it.kind<=2 and not it.symbol and glyph and glyph.id==GLYPH and not raised(it) then
        if run_font~=glyph.font then run_font,shift=glyph.font,0 end
        glyph.xoffset=glyph.xoffset+shift
        shift=shift+(grid_step and grid_step()-it.nw or tracking)
      else
        run_font,shift=nil,0
      end
    end
  end
  if P.nogrid and P.balance and (P.cjk_compress==false or compressed_drawing_line) and P.justify and not P.rtl and not P.toc then
    local snap_text=compressed_drawing_line
    for k=first,last do if items[k].kind<=2 and after[k]>0 then snap_text=true;break end end
    if snap_text then
      local selected={}
      local nearest=false
      local function select_text(n)
        if n and n.id==GLYPH then
          local f=font.getfont(n.font)
          if f and f.format=='truetype' then selected[node.direct.todirect(n)]=nearest and 2 or 1 end
        elseif n and n.id==HLIST and is_packed(n) then
          for child in traverse(n.head) do select_text(child) end
        end
      end
      for k=first,last do
        local it=items[k]
        -- Modern balanced lines use nearest-pixel rounding after a typed
        -- half-cell space; retain upward rounding for the leading text.
        -- Explicit skips and zero-width boundaries are not typed spaces.
        if compat==15 and it.kind==4 and it.rigid and not it.user and not it.boundary then nearest=true end
        if it.kind<=2 and not it.symbol and not raised(it) then select_text(it.core)
        elseif it.kind==3 and device_latin_run(it) and not it.code and not raised(it) then
          for _,g in ipairs(it.glist) do select_text(g) end
        end
      end
      local pixel=.12*bp
      local function place(list,position)
        for g in traverse(list) do
          if selected[node.direct.todirect(g)] then
            local x=position+g.xoffset
            g.xoffset=(selected[node.direct.todirect(g)]==2 and math.floor(x/pixel+.5)
              or math.ceil((x-1)/pixel))*pixel-position
          elseif g.id==HLIST and is_packed(g) then place(g.head,position) end
          position=position+nodewidth(g)
        end
      end
      place(head,line.shift or 0)
    end
  end
  if P.reflow and P.justify and P.nogrid and not line.islast and math.abs(natural_w-target) < .015*bp then
    local cells = true
    for k = first, last do
      if items[k].kind ~= 0 or items[k].symbol then cells = false; break end
    end
    if cells then
      -- An already full CJK line does not acquire extra letter spacing.
      -- Round its painted origins on the same grid as device-sized text;
      -- keep the nominal advances for measuring and splitting the line.
      local pixel = .12 * bp
      local function place(list, x)
        for g in traverse(list) do
          if g.id == GLYPH then
            -- A sequence of equal advances may accumulate a few sp of
            -- rounding before reaching an exact half-pixel. Break that tie up.
            g.xoffset = math.floor((x + g.xoffset + .001 * bp) / pixel + .5) * pixel - x
          elseif g.id == HLIST and is_packed(g) then place(g.list, x) end
          x = x + nodewidth(g)
        end
      end
      place(head, line.shift or 0)
    end
  end
  if P.toc_tab then latin_device.tab_title(items,first,last,P,raised,delta) end
  if tape and tape.plan then layout.record(tape,head,line,strut_h,strut_d,ragged,hinted_latin) end
  return head,nxt,ragged,hinted_latin,hasfil,geometry,natural_w,compressed,target
end
local function render(items, line, P, strut_h, strut_d, indent, isfirst, ctx, headnode, tape)
  local measure,compat,bp = line.measure,P.compat,P.bp
  local head,nxt,ragged,hinted_latin,hasfil,geometry,natural_w,compressed,target
  if line.edits then
    head = layout.apply(tape,line)
    ragged,hinted_latin = line.ragged,line.hinted
  else
    head,nxt,ragged,hinted_latin,hasfil,geometry,natural_w,compressed,target =
      allocate_line(items,line,P,strut_h,strut_d,indent,isfirst,ctx,headnode,tape)
  end
  -- the glue is already set, so TeX would report each line that ends before the margin as underfull
  local hbadness = tex.hbadness
  tex.hbadness = 10000
  local box = node.hpack(head, measure, "exactly")
  tex.hbadness = hbadness
  for g in node.direct.traverse_id(GLYPH, node.direct.todirect(box.list)) do
    if harf(node.direct.getfont(g)) then box.subtype = 1; break end
  end
  box.shift = line.shift
  if M.trace then
    local dw = node.dimensions(box.list)
    if math.abs(dw - measure) > P.eps and not line.forced and not ragged then
      trace("WIDTH content=%.2f measure=%.2f natural=%.2f compressed=%.2f slack=%.2f", dw / bp, measure / bp, natural_w / bp, compressed / bp, (target - (natural_w + compressed)) / bp)
    end
  end
  if ctx then
    linebox(box, ctx, strut_h, strut_d)
  else
    -- without the formatting layer's parameters use TeX's natural height, not below the strut
    if box.height < strut_h then box.height = strut_h end
    if box.depth < strut_d then box.depth = strut_d end
  end
  -- printer fonts are realized only at shipout
  local properties=node.getproperty(box) or {}
  properties.docxlike_device_fonts=true
  properties.docxlike_latin_device_fonts=P.nogrid and not P.rtl and not P.toc and not P.distributed
  properties.docxlike_latin_device_allocate=P.align~='justify' or hinted_latin and compat==15
  properties.docxlike_latin_device_single_gap=P.align=='justify' and not line.hyphen_disc
  properties.docxlike_latin_device_word_widths=P.align=='justify' and compat==15 and not ragged and not P.balance and not line.forced and not hasfil and not P.rtl
  properties.docxlike_latin_device_normalize=P.align~='justify' and compat==15 and not P.balance and not P.rtl
  if geometry then properties.docxlike_geometry_trace=geometry end
  node.setproperty(box,properties)
  local moved, pre = move_out(box)
  return box, moved, nxt, pre
end

local function skip(why)
  trace("SKIP %s", why)
  return true
end

-- line-spacing parameters from the formatting layer; nil when not in Word layout
-- A token looks its meaning up each time, so one token per name is enough.
-- An undefined name is not kept: a later definition may give it another token.
local bool_tokens, char_given = {}, token.command_id("char_given")
getbool = function(name)
  local t = bool_tokens[name]
  if not t then
    local ok
    ok, t = pcall(token.create, name)
    if not ok or not t or t.cmdname == "undefined_cs" then return nil end
    bool_tokens[name] = t
  end
  if t.command ~= char_given then return nil end
  return t.mode ~= 0
end
local function getfactor(name)
  local ok, v = pcall(token.get_macro, name)
  if not ok or not v then return nil end
  return tonumber(v)
end
function M.linectx(strut_h, strut_d)
  local exact = getbool("l_docxlike_format_strut_exact_bool")
  local snap = getbool("l_docxlike_format_line_snap_bool")
  local latin = getbool("l_docxlike_format_strut_latin_bool")
  if exact == nil or snap == nil then return nil end
  local ok, natpara = pcall(tex.getdimen, "l__docxlike_format_nat_dim")
  if not ok or not natpara or natpara <= 0 then return nil end
  local nat_cjk = getfactor("l__docxlike_format_strut_natural_tl") or 1.296875
  local nat_latin = getfactor("l_docxlike_format_natural_latin_tl") or 1.1499
  local asc_cjk = getfactor("l_docxlike_format_ascent_tl") or 1.0078125
  local asc_latin = getfactor("l_docxlike_format_ascent_latin_tl") or 0.93359375
  local ok3, pitch = pcall(tex.getdimen, "g_docxlike_page_lead_dim")
  if not ok3 or not pitch then pitch = 0 end
  local bls = tex.baselineskip.width
  local total = strut_h + strut_d
  local asc_para = strut_h
  if not exact and snap then asc_para = strut_h - (total - natpara) / 2 end
  local k = bls / natpara
  if k < 1 then k = 1 end
  local rule = token.get_macro('l_docxlike_format_line_unit_tl')
  local minimum = rule == 'atLeast' and bls or nil
  if minimum then
    k = 1
    -- The TeX strut already includes the minimum-height top padding. Fontless
    -- lines (for example a formula alone) need the natural paragraph ascent;
    -- linebox applies the minimum once after reading that fallback.
    if not exact and not snap then asc_para = strut_h - math.max(0, total - natpara) end
  end
  return { exact = exact, snap = snap, latin = latin, natpara = natpara, asc_para = asc_para,
           note_line_box = k > 1 and ((M.compat or 15) >= 15 or not getbool("g__docxlike_cols_open_bool"))
             and getbool("g__docxlike_note_bottom_bool")
             and token.get_macro("@mpfn") == "footnote"
             and token.get_macro("l__docxlike_field_story_tl") == "footnote",
           mono = getbool("g__docxlike_mono_scale_bool") == true,
           nat_cjk = nat_cjk, nat_latin = nat_latin, asc_cjk = asc_cjk, asc_latin = asc_latin,
            pitch = pitch, bls = bls, k = k, minimum = minimum }
end
-- per-line width and shift from parshape, hanging indent and left/right skip
function M.shape()
  local hsize = tex.hsize
  local rtl = tex.pardir == "TRT"
  local ls, rs = tex.getskip("leftskip"), tex.getskip("rightskip")
  local lw, rw = ls.width, rs.width
  -- On XeTeX the formatting layer puts the leftover of a whole-cell line into rightskip. When its width matches
  -- what was recorded, subtract only that leftover and keep the right indent.
  local okS, slack = pcall(tex.getdimen, "g_docxlike_page_slack_dim")
  local okR, rsl = pcall(tex.getdimen, "l_docxlike_format_right_slack_dim")
  local okT, rtot = pcall(tex.getdimen, "l_docxlike_format_right_total_dim")
  local toc=getbool('l__docxlike_toc_word_par_bool')==true
  if not toc and okR and okT and rsl and rtot and rw > 0 and math.abs(rw - rtot) <= 2 and rw >= rsl then
    rw = rw - rsl
    if rw <= 2 then rw = 0 end
  -- A TOC's rightskip ends at its tab stop, even when the inset is only a few points.
  elseif not toc
      and rw > 0 and (rw <= 6 * 65536 or (okS and slack and math.abs(rw - slack) <= 2)) then
    rw = 0
  end
  local ps = tex.parshape
  local hi, ha = tex.hangindent, tex.hangafter
  return function(li)
    local ind, wd = 0, hsize
    if type(ps) == "table" and #ps > 0 then
      local e = ps[math.min(li, #ps)]
      ind, wd = e[1], e[2]
    elseif hi ~= 0 then
      local hang = (ha >= 0 and li > ha) or (ha < 0 and li <= -ha)
      if hang then
        if hi > 0 then ind, wd = hi, hsize - hi else wd = hsize + hi end
      end
    end
    return { width = wd - lw - rw, shift = rtl and (hsize - ind - wd + rw) or (ind + lw) }
  end
end

-- in duplex documents use the larger of the two left margins, so the line fits on either page
local function code_right_limit()
  local width = tex.hsize
  trace("CODE context nest=%d hsize=%.2f textwidth=%.2f list=%d", tex.nest.ptr,
    width / 65781.76, tex.getdimen("textwidth") / 65781.76, tex.getcount("@listdepth"))
  if tex.nest.ptr ~= 0 or M.cell or tex.getcount("@listdepth") > 0
      or math.abs(width - tex.getdimen("textwidth")) > 2 then return nil end
  local left = tex.getdimen("oddsidemargin")
  if token.create("if@twoside").mode == token.create("iftrue").mode then
    left = math.max(left, tex.getdimen("evensidemargin"))
  end
  left = left + tex.getdimen("hoffset") + tex.sp("1in")
  local available = tex.getdimen("paperwidth") - left
  local inset = tex.getdimen("l__docxlike_code_overhang_page_inset_dim")
  if getbool("l__docxlike_code_overhang_relative_bool") then
    inset = math.max(0, available - tex.getdimen("textwidth"))
      * getfactor("l__docxlike_code_overhang_ratio_tl")
  end
  return math.max(0, available - inset)
end

-- Stretchable margins mean the paragraph is not justified. With rigid on, make its glue unshrinkable before
-- handing it back to TeX, because Word does not shrink spaces or punctuation in such lines.
local function align_of(ls, rs)
  if ls.stretch == 0 and rs.stretch == 0 and ls.shrink == 0 and rs.shrink == 0 then
    return "justify"
  elseif ls.stretch ~= 0 and rs.stretch ~= 0 then
    return "center"
  elseif ls.stretch ~= 0 then
    return "right"
  end
  return "left"
end
-- Extra width per Latin glyph and space on the grid, shared by our own lines and lines handed back to TeX.
-- Only fonts set to snap to the grid get it. With "balance SBCS and DBCS characters" a glyph gets half an
-- increment plus w:spacing, otherwise a whole one. When the paragraph follows the grid the half is rounded to
-- 1/6000 inch and the whole truncated, for drawing only: line breaking adds the difference back. Spaces get
-- the same, or 0.25bp when the paragraph does not follow the grid.
local function latin_adds(inc, hsnap, nogrid)
  local pre = "l_docxlike_format_par_"
  local balance = getbool("g_docxlike_format_balance_bool") ~= false
  local okS, spacing = pcall(tex.getdimen, pre .. "char_spacing_dim")
  if not okS or not spacing then spacing = 0 end
  local ari = getbool(pre .. "adjust_right_bool") ~= false
  local whole = hsnap and not nogrid
  local half_inc = whole and devround(inc / 2) or inc / 2
  local full_inc = whole and devtrunc(inc) or inc
  local latin_add = (hsnap and (balance and half_inc or full_inc) or 0) + spacing
  local space_add = (whole and (balance and half_inc or full_inc) or ((inc > 0) and 0.25 * 65781.76 or 0)) + spacing
  return { latin = latin_add, space = space_add, ari = ari, balance = balance, spacing = spacing }
end

-- Lines handed back to TeX (TOC lines, right-skip paragraphs) get the same extra widths. Spaces start from the
-- font's own space plus kerning; a space next to CJK text is half a cell. luatexja drops the CJK increment
-- before a space or an explicit \hskip; add it back.
local function done(n)
  return M.done_attr and node.get_attribute(n, M.done_attr) == 1
end
local function mark_done(n)
  if M.done_attr then node.set_attribute(n, M.done_attr, 1) end
end
-- off the grid there is no increment, but w:spacing and kerning still apply
local function grid_latin(head, only_attr)
  fold_lastskip(head)
  local ok, cell = pcall(tex.getdimen, "g_docxlike_page_char_dim")
  local ok2, body = pcall(tex.getdimen, "g_docxlike_body_size_dim")
  if not ok2 or not body or body <= 0 then return end
  local snap = ok and cell and cell ~= 0
    and getbool("l_docxlike_format_par_snap_horizontal_bool") ~= false
  local inc = snap and cell - body or 0
  local a = latin_adds(inc, snap, not snap)
  local sp2 = a.balance and 2 * a.spacing or a.spacing
  -- Natural tabularray columns are measured before the paragraph scanner
  -- adds grid tracking. Count each interior cell and the Latin boundary once.
  local measure = only_attr and snap and getbool('l__docxlike_table_tblr_bool') and {
    grid=true, table_cell=true, balance=a.balance, excess=inc+sp2, char_grid_extra=inc,
    compat=M.compat, bp=65781.76, autospace=true,
    autospace_de=getbool('l_docxlike_format_autospace_de_bool')~=false,
    autospace_dn=getbool('l_docxlike_format_autospace_dn_bool')~=false }
  local function half(fid) return (fsize(fid) + inc) / 2 + sp2 end
  -- lastg, cjkg, widep, spacep: what directly precedes (Latin glyph, CJK glyph, CJK/box/formula, space)
  local function transparent(x)
    return x.id == KERN or x.id == PENALTY or x.id == WHATSIT or x.id == MARK or x.id == INS or x.id == ADJUST
      or (x.id == RULE and x.width == 0)
      or ((x.id == HLIST or x.id == VLIST) and invisible_box(x))
      or (x.id == GLUE and x.subtype == 0 and math.abs(x.width) <= SP_NOISE and x.stretch == 0 and x.shrink == 0)
  end
  local function is_space(x)
    return x and x.id == GLUE and (x.subtype == 13 or x.subtype == 14)
  end
  -- the increment of the last CJK character counts in the line width (Word aligns by it)
  local function cjk_tail(g)
    if g and inc + sp2 ~= 0 then
      local kn = node.new(KERN); kn.kern = inc + sp2
      node.insert_after(head, g, kn)
    end
  end
  -- a hyphen in the text is in a discretionary; it gets the increment there
  local function disc_latin(list)
    local last
    for g in node.traverse_id(GLYPH, list) do
      if not (done(g) or (only_attr and node.get_attribute(g, only_attr) ~= 1) or is_cjk_font(g.font)) then
        if a.latin ~= 0 and not (M.code_attr and (node.get_attribute(g, M.code_attr) or 0) ~= 0) then
          local kn = node.new(KERN); kn.kern = a.latin
          list = node.insert_after(list, g, kn)
        end
        mark_done(g)
        last = g
      end
    end
    return list, last
  end
  local inmath, lastg, cjkg, widep, spacep = false, nil, nil, false, false
  for n in traverse(head) do
    local id = n.id
    if id == GLYPH and (done(n) or (only_attr and node.get_attribute(n, only_attr) ~= 1)) then
      lastg, cjkg, widep, spacep = nil, nil, true, false
    elseif id == MATH then
      inmath = n.subtype == 0
      lastg, cjkg, widep, spacep = nil, nil, not inmath, false
    elseif not inmath then
      if id == GLYPH and not is_cjk_font(n.font) then
        if measure and cjkg and n.prev==cjkg then
          cjk_tail(cjkg)
          if auto_ok(measure,n.char) then
            local kn=node.new(KERN)
            kn.kern=auto_at(measure,fsize(cjkg.font),true,nil,0)
            node.insert_before(head,n,kn)
          end
        end
        if a.latin ~= 0 and not (M.code_attr and (node.get_attribute(n, M.code_attr) or 0) ~= 0) then
          local kn = node.new(KERN); kn.kern = a.latin
          node.insert_after(head, n, kn)
        end
        mark_done(n)
        lastg, cjkg, widep, spacep = n, nil, false, false
      elseif id == GLYPH then
        if measure then
          if cjkg and n.prev==cjkg then cjk_tail(cjkg)
          elseif lastg and (n.prev==lastg or (n.prev.id==KERN and n.prev.prev==lastg))
              and auto_ok(measure,lastg.char) then
            local gap=auto_at(measure,fsize(lastg.font),false,lastg.font)
            if not a.balance and measure.compat~=15 then gap=gap-inc end
            local kn=node.new(KERN);kn.kern=gap;node.insert_before(head,n,kn)
          end
        end
        mark_done(n)
        lastg, cjkg, widep, spacep = nil, n, true, false
      elseif id == DISC then
        if n.pre then n.pre = disc_latin(n.pre) end
        if n.replace then
          local list, last = disc_latin(n.replace)
          n.replace = list
          if last then lastg, cjkg, widep, spacep = last, nil, false, false end
        end
      elseif (id == HLIST or id == VLIST) and not invisible_box(n) then
        lastg, cjkg, widep, spacep = nil, nil, true, false
      elseif id == GLUE and snap and not only_attr and cjk_text.is_grid_gap and cjk_text.is_grid_gap(n) then
        -- Tests: w-sectPr/document-grid/grid-fallback-advance
        -- The native boundary already contains tracking. Replace it once.
        n.width=inc+sp2
        lastg,cjkg,spacep=nil,nil,false
      elseif id == GLUE and is_cjk_spacing(n) then
        -- punctuation glue replaced the CJK gap, so the previous character lost its increment
        local p, q = n.prev, n.next
        while p and (p.id == PENALTY or (p.id == RULE and p.width == 0)) do p = p.prev end
        while q and (q.id == PENALTY or (q.id == RULE and q.width == 0)) do q = q.next end
        local after_char = p and ((p.id == GLYPH and is_cjk_font(p.font))
          or (p.id == HLIST and p.subtype ~= 3 and p.width > 0))
        if inc + sp2 ~= 0 and after_char and q
            and (q.id == GLYPH or q.id == HLIST) then
          local kn = node.new(KERN); kn.kern = inc + sp2
          node.insert_after(head, n, kn)
        end
        lastg, cjkg, spacep = nil, nil, false
      elseif id == GLUE and (is_space(n)
          or (n.subtype == 0 and n.width > SP_NOISE)) then
        if cjkg and inc + sp2 ~= 0 then
          local kn = node.new(KERN); kn.kern = inc + sp2
          node.insert_after(head, cjkg, kn)
        end
        if n.subtype ~= 0 then
          local nx = n.next
          while nx and transparent(nx) do nx = nx.next end
          local wide_next = nx and ((nx.id == GLYPH and is_cjk_font(nx.font)) or nx.id == HLIST
            or nx.id == VLIST or (nx.id == MATH and nx.subtype == 0))
          if a.balance and (widep or wide_next or spacep or is_space(nx)) then
            local ref = (cjkg and cjkg.font) or (nx and nx.id == GLYPH and nx.font) or font.current()
            n.width = half(ref)
          elseif not (widep or wide_next) then
            local sf = M.spacefont_attr and node.get_attribute(n, M.spacefont_attr)
            if not sf or sf <= 0 then sf = lastg and lastg.font end
            local w = sf and fspace(sf) or 0
            if w > 0 then
              n.width = w
              if kern_enabled(n) then
                if lastg and lastg.font == sf then
                  n.width = n.width + pair_kern(sf, lastg.char, 32)
                end
                if nx and nx.id == GLYPH and nx.font == sf then
                  n.width = n.width + pair_kern(sf, 32, nx.char)
                end
              end
            end
            n.width = n.width + a.space
          end
          spacep = true
        else
          spacep = false
        end
        lastg, cjkg, widep = nil, nil, false
      elseif id == GLUE and (n.subtype == 15 or n.subtype >= 100 or n.stretch_order > 0) then
        cjk_tail(cjkg)
        lastg, cjkg, widep, spacep = nil, nil, false, false
      elseif not transparent(n) then
        lastg, cjkg, widep, spacep = nil, nil, false, false
      end
    end
  end
  cjk_tail(cjkg)
end

-- table cells in l, c, r columns are boxes, not paragraphs: add increments and kerning when they are packed
local function grid_box(head)
  if not M.cell_attr then return end
  local any = false
  for g in node.traverse_id(GLYPH, head) do
    if node.get_attribute(g, M.cell_attr) == 1 and not done(g) then any = true; break end
  end
  if not any then return end
  local saved = M.cell
  M.cell = true
  head = legacy_kern(head)
  grid_latin(head, M.cell_attr)
  M.cell = saved
end

local function to_tex(head, why)
  if why ~= "attr" and getbool("g__docxlike_linebreak_rigid_bool") then
    for g in node.traverse_id(GLUE, head) do
      if g.shrink_order == 0 then g.shrink = 0 end
    end
  end
  if why == "skips" then
    head = legacy_kern(head)
    grid_latin(head)
  end
  return skip(why)
end

-- "Text snaps to character grid" (snapToChars): CJK characters take one cell each, centred. A run of Latin
-- text takes a whole number of cells and is centred in them, and breaks only at spaces. Alignment is
-- ignored: lines start at the left. Text whose font does not snap (docxlike@nosnap@attr) keeps its natural
-- width, with a quarter character between CJK and Latin, and is centred in its cells.
local function snap_nosnap(it)
  local a = M.nosnap_attr
  if not a then return false end
  local g = it.first
  while g do
    if g.id == GLYPH or g.id == GLUE or g.id == HLIST or g.id == MATH then
      local v = node.get_attribute(g, a)
      return v ~= nil and v > 0
    end
    if g == it.last then break end
    g = g.next
  end
  return false
end
local function snap_units(items)
  local units = {}
  local k, n = 1, #items
  while k <= n do
    if snap_nosnap(items[k]) then
      local j = k
      while j + 1 <= n and snap_nosnap(items[j + 1]) do j = j + 1 end
      units[#units + 1] = { cjk = false, nosnap = true, from = k, to = j }
      k = j + 1
    elseif items[k].kind <= 2 then
      units[#units + 1] = { cjk = true, from = k, to = k }
      k = k + 1
    else
      local j = k
      while j + 1 <= n and items[j + 1].kind >= 3 do j = j + 1 end
      units[#units + 1] = { cjk = false, from = k, to = j }
      k = j + 1
    end
  end
  return units
end
local function snap_space_w(items, k, P)
  local it = items[k]
  if it.user then return it.w end
  local pv = items[k - 1]
  if P.balance and pv and pv.kind <= 2 then return (it.size or tex.sp("1em")) / 2 end
  return it.w
end
-- Latin widths are truncated glyph by glyph to Word's position unit
local function snap_item_w(it)
  if it.kind == 3 and it.glist then
    local w = it.kw or 0
    for _, g in ipairs(it.glist) do w = w + devtrunc(g.width) end
    return w
  end
  return it.w or 0
end
local function snap_latin_w(items, a, b, P)
  local w = 0
  for k = a, b do
    if items[k].kind == 4 then w = w + devtrunc(snap_space_w(items, k, P)) else w = w + snap_item_w(items[k]) end
  end
  return w
end
-- natural width of non-snapping text: no grid increment, a quarter character between CJK and Latin
local function snap_nosnap_gap(items, k)
  local a, b = items[k - 1], items[k]
  if not a or not b then return 0 end
  if (a.kind == 0 and not a.symbol and b.kind == 3 and b.glyphs and is_alnum(b.head))
    or (a.kind == 3 and a.glyphs and is_alnum(a.tail) and b.kind == 0 and not b.symbol) then
    return (a.size or 0) / 4
  end
  return 0
end
local function snap_natural_w(items, a, b)
  local w = 0
  for k = a, b do
    local it = items[k]
    w = w + ((it.kind == 3) and snap_item_w(it) or (it.w or 0))
    if k > a then w = w + snap_nosnap_gap(items, k) end
  end
  return w
end
local function snap_forced(items, k)
  local it = items[k]
  local g = it.first
  while g do
    if g.id == PENALTY and g.penalty <= -10000 then return true end
    if g == it.last then break end
    g = g.next
  end
  return false
end
local function snap_decide(items, P, shape, indent)
  local cell, eps = P.cell0, P.eps
  local units = snap_units(items)
  local function cells_of(w) return math.max(1, math.ceil((w - eps) / cell)) end
  local function starts_bad(ui, ustart)
    local u = units[ui]
    if not u then return false end
    local it = items[ustart or u.from]
    return may_not_start(it)
  end
  -- the first-line indent of our own paragraphs is a kern at the start
  local lead_w = 0
  if items[1] then
    local g = items[1].first
    while g and g.id ~= GLYPH and g.id ~= HLIST and g.id ~= GLUE and g.id ~= MATH do
      if g.id == KERN then lead_w = lead_w + g.kern end
      if g == items[1].last then break end
      g = g.next
    end
  end
  local lines = {}
  local ui, ustart = 1, nil
  while ui <= #units do
    local li = #lines + 1
    local from = ustart or units[ui].from
    local last = from
    while last < units[ui].to and items[last + 1].kind ~= 4 do last = last + 1 end
    local needed = not units[ui].cjk and not units[ui].nosnap
      and cells_of(snap_latin_w(items, from, last, P)) * cell or 0
    local sh = shape(li, needed + (li == 1 and math.max(0, indent + lead_w) or 0))
    local isfirst = (li == 1)
    local cap = math.floor((sh.width - (isfirst and (indent + lead_w) or 0) + eps) / cell)
    local used, parts, forced = 0, {}, false
    while ui <= #units do
      local u = units[ui]
      local from = ustart or u.from
      if u.cjk then
        if used + 1 > cap and #parts > 0 then break end
        parts[#parts + 1] = { ui = ui, from = from, to = u.to, cells = 1, cjk = true }
        used = used + 1; ui = ui + 1; ustart = nil
      elseif u.nosnap then
        local c = cells_of(snap_natural_w(items, from, u.to))
        if used + c > cap and #parts > 0 then break end
        parts[#parts + 1] = { ui = ui, from = from, to = u.to, cells = c, nosnap = true }
        used = used + c; ui = ui + 1; ustart = nil
      else
        local c = cells_of(snap_latin_w(items, from, u.to, P))
        if used + c <= cap then
          parts[#parts + 1] = { ui = ui, from = from, to = u.to, cells = c }
          used = used + c; ui = ui + 1; ustart = nil
        else
          local best, bestc = nil, nil
          for s = u.to - 1, from + 1, -1 do
            if items[s].kind == 4 then
              local cs = cells_of(snap_latin_w(items, from, s, P))
              if used + cs <= cap then best, bestc = s, cs; break end
            end
          end
          if not best and #parts == 0 then
            best = from
            while best < u.to and items[best + 1].kind ~= 4 do best = best + 1 end
            if best < u.to then best = best + 1 end
            bestc = cells_of(snap_latin_w(items, from, best, P))
          end
          if not best then break end
          local nx = best + 1
          while nx <= u.to and items[nx].kind == 4 and not items[nx].user do nx = nx + 1 end
          parts[#parts + 1] = { ui = ui, from = from, to = nx - 1, wto = best, cells = bestc,
                                split = true }
          used = used + bestc
          if nx > u.to then ui = ui + 1; ustart = nil else ustart = nx end
          break
        end
      end
      if snap_forced(items, parts[#parts].to) then forced = true; break end
    end
    if not forced and ui <= #units then
      local guard = 0
      while #parts > 1 and guard < 3
        and (starts_bad(ui, ustart) or (parts[#parts].cjk and items[parts[#parts].from].kind == 2)) do
        local pt = table.remove(parts)
        ui = pt.ui
        ustart = (pt.from ~= units[pt.ui].from) and pt.from or nil
        guard = guard + 1
      end
    end
    lines[#lines + 1] = { first = parts[1].from, last = parts[#parts].to, parts = parts,
                           measure = sh.width, capacity = sh.width, shift = sh.shift, isfirst = isfirst,
                           forced = forced, width = 0, over = 0,
                           wrap_row = sh.wrap_row, wrap_skip = sh.wrap_skip }
    if P.wrap_next then P.wrap_next(lines[#lines], forced) end
    if M.trace then
      local txt, c = {}, 0
      for _, pt in ipairs(parts) do
        c = c + pt.cells
        for k = pt.from, pt.to do
          local it = items[k]
          txt[#txt + 1] = it.c and trace_char(it.c) or (it.kind == 4 and "_" or "[" .. (it.head and trace_char(it.head) or "?") .. "]")
        end
      end
      trace("SNAPLINE cells=%d/%d %s", c, cap, table.concat(txt))
    end
  end
  if #lines > 0 then lines[#lines].islast = true end
  return lines
end
local function snap_render(items, line, P, strut_h, strut_d, indent, isfirst, ctx)
  local cell = P.cell0
  local measure = line.measure
  local head = items[line.first].first
  local stop = items[line.last].last
  local nxt = stop.next
  if nxt then stop.next = nil; nxt.prev = nil end
  head.prev = nil
  for _, pt in ipairs(line.parts) do
    if pt.nosnap then pt.natural = snap_natural_w(items, pt.from, pt.to) end
  end
  for g in traverse(head) do
    if g.id == GLUE then
      if g.stretch_order == 0 then g.width = 0; g.stretch = 0; g.shrink = 0 else g.shrink = 0 end
    elseif g.id == DISC and g.replace then
      for r in traverse(g.replace) do if r.id == KERN and r.subtype == 0 then r.kern = 0 end end
    end
  end
  local function kern(w) local kn = node.new(KERN); kn.kern = w; return kn end
  for _, pt in ipairs(line.parts) do
    if pt.nosnap then
      for k = pt.from, pt.to do
        local it = items[k]
        if it.kind == 4 then
          it.core.width = it.w
        elseif it.kind == 3 and it.kerns then
          for _, e in ipairs(it.kerns) do e[1].kern = e[2] end
          for _, g in ipairs(it.glist or {}) do
            local d = devtrunc(g.width) - g.width
            if d ~= 0 then node.insert_after(head, g, kern(d)) end
          end
        end
        local g = (k > pt.from) and snap_nosnap_gap(items, k) or 0
        if g > 0 then head = node.insert_before(head, it.first, kern(g)) end
      end
      local pre = (pt.cells * cell - pt.natural) / 2
      head = node.insert_before(head, items[pt.from].first, kern(pre))
      node.insert_after(head, items[pt.to].last, kern(pt.cells * cell - pt.natural - pre))
    elseif pt.cjk then
      local it = items[pt.from]
      local core = it.first
      while core and core.id ~= GLYPH and core.id ~= HLIST and core ~= it.last do core = core.next end
      if core then
        local cw = core.width
        local em = it.symbol and it.w or ((it.kind == 0) and cw or it.size)
        local pre = (cell - em) / 2
        if it.kind == 2 and not it.symbol then pre = pre + (em - cw) end
        head = node.insert_before(head, core, kern(pre))
        node.insert_after(head, core, kern(cell - pre - cw))
      end
    else
      local wto = pt.wto or pt.to
      for k = pt.from, pt.to do
        local it = items[k]
        if it.kind == 4 then
          it.core.width = (k <= wto) and devtrunc(snap_space_w(items, k, P)) or 0
        elseif it.kind == 3 and it.kerns then
          for _, e in ipairs(it.kerns) do e[1].kern = e[2] end
          for _, g in ipairs(it.glist or {}) do
            local d = devtrunc(g.width) - g.width
            if d ~= 0 then node.insert_after(head, g, kern(d)) end
          end
        end
      end
      local w = snap_latin_w(items, pt.from, wto, P)
      local pre = (pt.cells * cell - w) / 2
      if pt.split and pt == line.parts[1] then pre = 0 end
      head = node.insert_before(head, items[pt.from].first, kern(pre))
      node.insert_after(head, items[pt.to].last, kern(pt.cells * cell - w - pre))
    end
  end
  local fil = node.new(GLUE); fil.stretch = 65536; fil.stretch_order = 2
  node.insert_after(head, node.tail(head), fil)
  if isfirst and indent ~= 0 then
    local ib = node.new(HLIST); ib.dir = tex.textdir; ib.subtype = 3; ib.width = indent
    ib.next = head; head.prev = ib; head = ib
  end
  local hbadness = tex.hbadness
  tex.hbadness = 10000
  local box = node.hpack(head, measure, "exactly")
  tex.hbadness = hbadness
  box.shift = line.shift
  if ctx then
    linebox(box, ctx, strut_h, strut_d)
  else
    if box.height < strut_h then box.height = strut_h end
    if box.depth < strut_d then box.depth = strut_d end
  end
  local moved, pre = move_out(box)
  return box, moved, nxt, pre
end

-- Paragraph shading: each line gets a coloured block, 1.5bp wider than the text on both sides, from the top
-- of the first line's glyphs to the bottom of the last line box. Space before and after is not shaded.
local function shade_line(box, color, first, ctx, measure, P)
  local runm = docxlike and docxlike.run
  local data = runm and runm.colors and runm.colors[color]
  if not data then return end
  local area = measure
  if M.compat < 15 and P.ari and not P.nogrid and M.grid_on and not P.table_cell
      and P.cell0 and P.cell0 > 0 then
    area = math.floor(measure / P.cell0 + 1e-6) * P.cell0
  end
  local ext = math.floor(1.5 * P.bp + 0.5)
  local up = box.height
  if first and not ctx.exact and M.last_text_ascent and M.last_text_ascent > 0 then
    up = math.min(box.height, M.last_text_ascent)
  end
  local function cs(cmd, d)
    local w = node.new(WHATSIT, "pdf_colorstack"); w.stack = 0; w.command = cmd
    if d then w.data = d end
    return w
  end
  local r = node.new(RULE)
  r.width, r.height, r.depth = area + 2 * ext, math.floor(up + 0.5), box.depth
  local k1, k2 = node.new(KERN), node.new(KERN)
  k1.kern = -ext; k2.kern = -(area + ext)
  local h = box.head
  h = node.insert_before(h, h, k2)
  h = node.insert_before(h, h, cs(2))
  h = node.insert_before(h, h, r)
  h = node.insert_before(h, h, cs(1, data))
  h = node.insert_before(h, h, k1)
  box.head = h
end

-- set after a display formula by the formatting layer, taken here by the next paragraph
-- (wrap positions come from a numeric sidecar file, never evaluated as code)
function M.wrap_init()
  local directory = ""
  for i, value in ipairs(arg or {}) do
    local path = value:match("^%-%-?output%-directory=(.*)$")
    if value == "-output-directory" or value == "--output-directory" then path = arg[i + 1] end
    if path then directory = path .. "/" end
  end
  M.wrap_path = directory .. tex.jobname .. ".docxlike-wrap"
  M.wrap_old, M.wrap_new, M.wrap_objects, M.wrap_pending = {}, {}, {}, {}
  M.wrap_page, M.wrap_par = 0, 0
  local file = io.open(M.wrap_path, "r")
  if file then
    for line in file:lines() do
      local key, page, x, y, height, skipped = line:match("^([fp][%d:]+) (%d+) (%-?%d+) (%-?%d+) (%-?%d+)%s*(%d*)$")
      if key then M.wrap_old[key] = {tonumber(page), tonumber(x), tonumber(y), tonumber(height), tonumber(skipped) or 0} end
    end
    file:close()
  end
end

function M.wrap_add(id, object)
  -- modes 11-14 ignore vertical frame distance; centred frames with wrapping block both sides
  if object.wrap == "around" and (M.compat or 15) < 15 then
    object.top, object.bottom = 0, 0
    object.legacy_frame_block = object.xalign == "center"
  end
  M.wrap_objects[id] = object
  M.wrap_pending[#M.wrap_pending + 1] = id
end

function M.wrap_record(key, height, shift)
  local x, y = pdf.getpos()
  M.wrap_new[key] = {M.wrap_page, math.floor(x - (shift or 0) + .5),
    math.floor(tex.getdimen("paperheight") - y - (height or 0) + .5), height or 0}
end

function M.wrap_offsets(id)
  local object = M.wrap_objects[id]
  local anchor = M.wrap_old["f" .. id]
  local x, y = object.x, object.y
  if anchor then
    if object.xrel == "page" then
      x = object.x + object.page_left - anchor[2]
    end
    if object.yrel == "page" then y = object.y - anchor[3]
    elseif object.yrel == "margin" then y = object.y + object.page_top - anchor[3] end
  end
  return x, y
end

function M.wrap_place(id)
  local x, y = M.wrap_offsets(id)
  tex.setdimen("l__docxlike_shape_x_dim", math.floor(x + .5))
  tex.setdimen("l__docxlike_frame_y_dim", math.floor(y + .5))
end

function M.wrap_begin(is_display)
  if tex.nest.ptr ~= 0 or not next(M.wrap_objects) then return nil end
  if is_display or getbool("g__docxlike_cols_open_bool") or M.cell then
    tex.error("docxlike rectangular wrapping requires single-column body paragraphs",
      {"Display math, columns and table-cell floats are not supported."})
    return nil
  end
  M.wrap_par = M.wrap_par + 1
  local pending = M.wrap_pending
  M.wrap_pending = {}
  local full = tex.getdimen("textheight")
  local goal = math.min(tex.pagegoal, full)
  local room = goal - tex.pagetotal - tex.pagedepth
  local must_break = false
  for _, id in ipairs(pending) do
    local object = M.wrap_objects[id]
    object.par = M.wrap_par
    if object.yrel == "paragraph" then
      local extent = object.y + object.h + object.bottom
      if extent > full then
        tex.error("docxlike floating rectangle exceeds the text-area height",
          {"Reduce the object height or use an inline object."})
      elseif (M.compat or 15) >= 15 and extent > room + 2 and tex.pagetotal > 0 then must_break = true end
    end
  end
  return {id = M.wrap_par, must_break = must_break}
end

function M.wrap_shape(base, paragraph, height, indent)
  if not paragraph then return base end
  local row, part, slots, current, previous = 1, 1, nil, nil, nil
  local page_top = tex.sp("1in") + tex.getdimen("voffset") + tex.getdimen("topmargin")
                   + tex.getdimen("headheight") + tex.getdimen("headsep")
  local full = tex.getdimen("textheight")
  -- a side needs at least 18pt and room for the next whole word
  local minimum = tex.sp("18bp")
  local function build_row(needed)
    local shape = base(row)
    local old = M.wrap_old["p" .. paragraph.id .. ":" .. row]
    local position = old and {old[1], old[2], old[3] - old[5], old[4]} or nil
    if previous then
      local recorded_break = old and previous.old and old[1] ~= previous.old[1]
        and previous.page == previous.old[1] and math.abs(previous.actual_y - previous.old[3]) <= 2
        and math.abs(previous.height - previous.old[4]) <= 2
      if not recorded_break then
        position = {previous.page, old and old[2] or previous.x,
                    previous.actual_y + previous.height, old and old[4] or height}
        if position[3] + position[4] > page_top + full + 2 then
          position[1], position[3] = position[1] + 1, page_top
        end
      end
    end
    if not position then
      current = {old = old, skip = 0}
      return {{shift = shape.shift, width = shape.width, shortened = false}}
    end
    local hanging = row == 1 and math.min(0, indent) or 0
    local left, right = position[2] + shape.shift + hanging, position[2] + shape.shift + shape.width
    local natural_y, y = position[3], position[3]
    local intervals, split, clipped
    local required = math.max(minimum, math.min(needed or 0, right - left))
    while true do
      intervals, split, clipped = {{left, right}}, false, false
      local clear_to
      for id, object in pairs(M.wrap_objects) do
        local anchor = M.wrap_old["f" .. id]
        if anchor and anchor[1] == position[1] then
          local x, offset = M.wrap_offsets(id)
          local top, bottom = anchor[3] + offset - object.top, anchor[3] + offset + object.h + object.bottom
          if y < bottom - 2 and y + position[4] > top + 2 then
            local a, b = anchor[2] + x - object.left, anchor[2] + x + object.w + object.right
            if object.wrap == "top-and-bottom" or object.legacy_frame_block then a, b = left, right
            elseif object.side == "left-only" then b = right
            elseif object.side == "right-only" then a = left end
            if a < right and b > left then
              clear_to = math.min(clear_to or bottom, bottom)
              split = split or object.side == "both-sides"
              clipped = true
            end
            local remaining = {}
            for _, interval in ipairs(intervals) do
              if a >= interval[2] or b <= interval[1] then remaining[#remaining + 1] = interval
              else
                if a > interval[1] then remaining[#remaining + 1] = {interval[1], a} end
                if b < interval[2] then remaining[#remaining + 1] = {b, interval[2]} end
              end
            end
            intervals = remaining
          end
        end
      end
      local usable = {}
      for _, interval in ipairs(intervals) do
        if not clipped or interval[2] - interval[1] + 2 >= required then usable[#usable + 1] = interval end
      end
      intervals = usable
      if #intervals > 0 then break end
      if not clear_to or clear_to <= y then
        tex.error("docxlike wrapping has no usable paragraph width")
        intervals = {{left, right}}; break
      end
      y = clear_to
      if row == 1 and y - natural_y + position[4] > full + 2 then
        tex.error("docxlike rectangle and anchor line cannot fit on one text page",
          {"Reduce the object height or use an inline/page-sized object."})
        intervals = {{left, right}}; break
      end
    end
    if not split then
      local best = intervals[1]
      for _, interval in ipairs(intervals) do
        if interval[2] - interval[1] > best[2] - best[1] then best = interval end
      end
      intervals = {best}
    end
    current = {old = old, page = position[1], x = position[2], actual_y = y,
               height = position[4], skip = y - natural_y}
    local result = {}
    for index, interval in ipairs(intervals) do
      local compensation = index == 1 and hanging or 0
      result[#result + 1] = {shift = interval[1] - position[2] - compensation,
                            width = interval[2] - interval[1] + compensation,
                            available = interval[2] - interval[1], shortened = clipped}
    end
    return result
  end
  local function shape(_, needed)
    if not slots then slots = build_row(needed) end
  -- skip sides too narrow for the next word; never split a word across a picture
    while slots[part].shortened and slots[part].available + 2 < (needed or 0) do
      part = part + 1
      if part > #slots then
        if current.page then previous = current end
        row, part = row + 1, 1
        slots = build_row(needed)
      end
    end
    local result = slots[part]
    result.wrap_row, result.wrap_skip = row, current.skip
    return result
  end
  local function advance(line, forced)
    if forced or line.forced_end or part == #slots then
      if current.page then previous = current end
      row, part, slots = row + 1, 1, nil
    else part = part + 1 end
  end
  return shape, advance
end

function M.wrap_mark_line(box, paragraph, li, skipped)
  if not paragraph then return end
  local properties = node.getproperty(box) or {}
  local height, total, shift = box.height, box.height + box.depth + (properties.docxlike_line_leading or 0), box.shift
  local marker = node.new(WHATSIT, "late_lua")
  marker.data = function()
    M.wrap_record("p" .. paragraph.id .. ":" .. li, height, shift)
    M.wrap_new["p" .. paragraph.id .. ":" .. li][4] = math.floor(total + .5)
    if skipped and skipped > 0 then M.wrap_new["p" .. paragraph.id .. ":" .. li][5] = math.floor(skipped + .5) end
  end
  box.head = node.insert_before(box.head, box.head, marker)
end

function M.wrap_finish()
  if not next(M.wrap_objects) then return end
  local keys, rows = {}, {}
  for key in pairs(M.wrap_new) do keys[#keys + 1] = key end
  table.sort(keys)
  for _, key in ipairs(keys) do
    local p = M.wrap_new[key]
    rows[#rows + 1] = string.format("%s %.0f %.0f %.0f %.0f\n", key, p[1], p[2], p[3], p[4])
    if p[5] and p[5] > 0 then
      rows[#rows] = rows[#rows]:sub(1, -2) .. string.format(" %.0f\n", p[5])
    end
  end
  local file = io.open(M.wrap_path, "r")
  local old = file and file:read("*a") or ""
  if file then file:close() end
  local data = table.concat(rows)
  file = assert(io.open(M.wrap_path, "w"))
  file:write(data); file:close()
  if data ~= old then
    texio.write_nl("term and log", "LaTeX Warning: Rectangular positions changed. Rerun to get wrapping right.")
  end
end

M.after_display = false
local function previous_body_line(level)
  -- read the previous physical line, not a cached value; nested boxes cannot overwrite it
  local function last_box(tail)
    if type(tail) == "number" then tail = node.direct.tonode(tail) end
    while tail do
      if tail.id == HLIST or tail.id == VLIST then return tail end
      tail = tail.prev
    end
  end
  level = level or tex.nest.ptr
  local line = last_box(tex.nest[level].tail)
  if line or level ~= 0 then return line end
  local page = tex.lists.page_head
  if type(page) == "number" then page = node.direct.tonode(page) end
  return page and last_box(node.tail(page))
end
-- At everydisplay TeX has already broken the preceding text and pushed
-- the math nest. Its physical line may use a different face from Normal.
function M.display_lead()
  if tex.nest.ptr < 1 then return end
  local line=previous_body_line(tex.nest.ptr-1)
  local p=line and node.getproperty(line)
  if p and p.docxlike_line_leading then
    tex.setdimen('l__docxlike_line_lead_dim',math.floor(p.docxlike_line_leading+.5))
  end
end
local function previous_body_leading()
  local line = previous_body_line()
  local p = line and node.getproperty(line) or {}
  return not p.docxlike_leading_consumed and p.docxlike_line_leading or 0
end
function M.native_boundary_state()
  if not M.native_append_base or getbool("g_docxlike_word_layout_bool") == false
      or getbool("g__docxlike_lua_fidelity_bool") == false then return "inactive", 0, "" end
  local box = previous_body_line()
  if not box then return "empty", 0, "" end
  local properties = node.getproperty(box) or {}
  local word = properties.docxlike_line_leading ~= nil
  local leading = not properties.docxlike_leading_consumed and properties.docxlike_line_leading or 0
  return word and "word" or "native", leading, properties.docxlike_native_owner or ""
end
function M.native_boundary_mark(tag)
  if M.native_boundary_state() == "inactive" then return end
  local box = previous_body_line()
  if box then
    local properties = node.getproperty(box) or {}
    properties.docxlike_native_owner = tag
    node.setproperty(box, properties)
  end
end
local function consume_body_leading()
  local line = previous_body_line()
  if not line then return 0 end
  local p = node.getproperty(line) or {}
  if p.docxlike_leading_consumed then return 0 end
  local leading = p.docxlike_line_leading or 0
  if leading > 0 then
    p.docxlike_leading_consumed = true
    node.setproperty(line, p)
  end
  return leading
end
local function paragraph_boundary(head, leading)
  local first
  for line in traverse_id(HLIST, head) do
    local properties = node.getproperty(line)
    if line.subtype == 1 or properties and properties.docxlike_line_leading ~= nil then
      first = line; break
    end
  end
  if not first then return head end
  local properties = node.getproperty(first) or {}
  if properties.docxlike_boundary_done then return head end
  properties.docxlike_boundary_done = true
  node.setproperty(first, properties)
  if leading > 0 then
    local glue = node.new(GLUE)
    glue.width = leading
    head = node.insert_before(head, head, glue)
  end
  return head
end
-- A boxed docxlike_parmark:nn needs the same incoming leading as a paragraph.
function M.parmark_boundary()
  local leading = consume_body_leading()
  if leading > 0 then
    local glue = node.new(GLUE)
    glue.width = leading
    node.write(glue)
  end
end
local native_keep_boundary, flush_held_keep_note
local function install_native_boundary()
  if M.native_append_base then return end
  -- append_to_vlist_filter is exclusive: call the active backend (luatexja) and add our leading only when a box
  -- is actually placed
  local name = "append_to_vlist_filter"
  local descriptions = luatexbase.callback_descriptions(name)
  if #descriptions ~= 1 then return end
  local description = descriptions[1]
  local base = luatexbase.remove_from_callback(name, description)
  M.native_append_base = {base, description}
  luatexbase.add_to_callback(name, function(box, location, prevdepth, mirrored)
    if docxlike and docxlike.page then docxlike.page.tag(box) end
    local leading = 0
    local word_blank = false
    if location == "box" and not getbool("l__docxlike_linebreak_output_bool") then
      local prior = previous_body_line()
      local p = prior and node.getproperty(prior) or {}
      word_blank = box.id == VLIST and prior and prior.id == HLIST
        and p.docxlike_para_last and p.docxlike_strut_only
      leading = consume_body_leading()
      trace("NATIVE ptr=%d leading=%.4f box=%.4f+%.4f", tex.nest.ptr,
        leading / 65536, box.height / 65536, box.depth / 65536)
    end
    local result, depth, check_depth = base(box, location, prevdepth, mirrored)
    if location == "equation" and prevdepth <= -65536000 and tex.nest.ptr > 0 and result == box then
      -- the first paragraph of a box leaves \prevdepth unset, so TeX adds no glue before a display after it
      local prior = previous_body_line()
      local p = prior and prior.id == HLIST and node.getproperty(prior) or {}
      if p.docxlike_line_leading and not p.docxlike_leading_consumed then
        local glue = node.new(GLUE)
        glue.width = math.max(tex.baselineskip.width - prior.depth - box.height, p.docxlike_line_leading)
        result = node.insert_before(result, result, glue)
      end
    end
    if box.id == HLIST and box.subtype == 1
        and not getbool("l__docxlike_linebreak_output_bool") then
      local th, td = native_table_hd(box.list)
      local prior = previous_body_line()
      local ph, pd = 0, 0
      if prior and prior.id == HLIST then ph, pd = native_table_hd(prior.list) end
      if (th > 0 or td > 0 or ph > 0 or pd > 0) and result and result.id == GLUE
          and (result.subtype == 1 or result.subtype == 2) and result.width < 0 then
        result.width = 0
      end
    end
    if word_blank and result and result.id == GLUE and result.subtype == 1 then
      -- After an empty paragraph TeX adds lineskip before a tall block; Word does not. Remove only that glue.
      trace("NATIVE Word-blank fallback=%.4f -> 0", result.width / 65536)
      result.width, result.stretch, result.shrink = 0, 0, 0
    end
    if leading > 0 and result then
      local glue = node.new(GLUE)
      glue.width = leading
      result = node.insert_before(result, result, glue)
    end
    if location == "box" and not getbool("l__docxlike_linebreak_output_bool") then
      local p = node.getproperty(box) or {}
      if box.id == VLIST then
        result = flush_held_keep_note(result, box)
      elseif not (p.docxlike_para_last and p.docxlike_para_keep) then
        result = flush_held_keep_note(result)
      end
    end
    if location == "box" and box.id == VLIST
        and not getbool("l__docxlike_linebreak_output_bool") then
      result = native_keep_boundary(result, box)
    end
    if location == "box" and box.id == VLIST and not getbool("l__docxlike_linebreak_output_bool") then
      -- a block may end in a Word line: keep its outgoing leading as metadata, not as box depth
      local last = box.list and node.tail(box.list)
      while last and last.id ~= HLIST and last.id ~= VLIST do last = last.prev end
      local p = last and node.getproperty(last) or {}
      if p.docxlike_line_leading and not p.docxlike_leading_consumed then
        local bp = {}
        for key, value in pairs(node.getproperty(box) or {}) do bp[key] = value end
        bp.docxlike_line_leading = p.docxlike_line_leading
        bp.docxlike_leading_consumed = nil
        if p.docxlike_para_last then
          bp.docxlike_block_last_keep = p.docxlike_para_keep == true
        elseif p.docxlike_block_last_keep ~= nil then
          bp.docxlike_block_last_keep = p.docxlike_block_last_keep
        end
        node.setproperty(box, bp)
      end
    end
    return result, depth, check_depth
  end, "docxlike.native-boundary")
end
function M.parmark_box(n, leading, keep)
  local box = tex.box[n]
  trace("PARMARK ptr=%d leading=%.4f box=%.4f+%.4f", tex.nest.ptr,
    leading / 65536, box.height / 65536, box.depth / 65536)
  local properties = node.getproperty(box) or {}
  properties.docxlike_line_leading = leading
  properties.docxlike_strut_only = true
  properties.docxlike_para_first, properties.docxlike_para_last = true, true
  properties.docxlike_para_keep = keep == 1
  local previous = previous_body_line()
  local prior = previous and node.getproperty(previous) or {}
  properties.docxlike_blank_keep_relaxed = (M.compat or 15) < 15 and keep == 1
    and prior.docxlike_keep_released and prior.docxlike_para_keep
  node.setproperty(box, properties)
end
function M.parmark_end()
  local line = previous_body_line()
  if line and (node.getproperty(line) or {}).docxlike_blank_keep_relaxed then
    local penalty = node.new(PENALTY)
    penalty.penalty = 0
    node.write(penalty)
  end
end
local function legacy_relaxed_blank(head)
  if (M.compat or 15) >= 15 or tex.nest.ptr ~= 0
      or not getbool("l__docxlike_format_keep_next_bool") then return head end
  local previous = previous_body_line()
  local prior = previous and node.getproperty(previous) or {}
  local incoming = prior.docxlike_keep_released and prior.docxlike_para_keep
  for line in traverse_id(HLIST, head) do
    for rule in traverse_id(RULE, line.list) do
      if (node.getproperty(rule) or {}).docxlike_incoming_keep_released then incoming = true end
    end
  end
  if not incoming then return head end
  local function has_content(list)
    for n in traverse(list) do
      if n.id == GLYPH and n.char ~= 32 then return true end
      if (n.id == HLIST or n.id == VLIST) and has_content(n.list) then return true end
      if n.id == RULE and n.width ~= 0 then return true end
    end
    return false
  end
  local count = 0
  for line in traverse_id(HLIST, head) do
    count = count + 1
    if has_content(line.list) then return head end
  end
  if count == 1 then
    local penalty = node.new(PENALTY)
    penalty.penalty = 0
    head = append_list(head, penalty)
  end
  return head
end
local function tag_paragraph(head)
  local lines = {}
  for line in traverse_id(HLIST, head) do
    local p = node.getproperty(line)
    if line.subtype == 1 or p and p.docxlike_line_leading ~= nil then
      lines[#lines + 1] = line
    end
  end
  for index, line in ipairs(lines) do
    local p = node.getproperty(line) or {}
    p.docxlike_para_first, p.docxlike_para_last = index == 1, index == #lines
    p.docxlike_para_keep = getbool("l__docxlike_format_keep_next_bool") == true
    p.docxlike_para_together = tex.interlinepenalty >= 10000
    for rule in traverse_id(RULE, line.list) do
      if (node.getproperty(rule) or {}).docxlike_strut_only then
        p.docxlike_strut_only = true; break
      end
    end
    node.setproperty(line, p)
  end
end
-- Walks the whole page for every appended paragraph; uses direct nodes.
local function body_kept_height()
  local D = node.direct
  local head = tex.lists.page_head
  if head ~= nil and type(head) ~= "number" then head = D.todirect(head) end
  local position, start, last_keep, chain = 0, 0, false, nil
  if head then
    local getproperty, getheight, getdepth = D.getproperty, D.getheight, D.getdepth
    local getwidth, getkern = D.getwidth, D.getkern
    for n, id in D.traverse(head) do
      local p = getproperty(n)
      if id == HLIST and p and p.docxlike_para_first and not last_keep then
        start, chain = position, n
      end
      if id == HLIST or id == VLIST or id == RULE then position = position + getheight(n) + getdepth(n)
      elseif id == GLUE then position = position + getwidth(n)
      elseif id == KERN then position = position + getkern(n) end
      if id == HLIST and p and p.docxlike_para_last then last_keep = p.docxlike_para_keep end
      if id == VLIST and p and p.docxlike_block_last_keep ~= nil then
        last_keep = p.docxlike_block_last_keep
      end
    end
  end
  if last_keep then return position - start, start, chain and D.tonode(chain) end
  return 0, position, nil
end
native_keep_boundary = function(head, box)
  -- If a kept chain before an unbreakable block cannot fit even on a new page, retry it there and release
  -- only the last keep instead of overfilling the page.
  if not head or tex.nest.ptr ~= 0 or M.cell
      or getbool("g__docxlike_cols_open_bool")
      or next(M.deferred_notes or {}) then return head end
  local full = tex.getdimen("textheight")
  if box.height + box.depth > full + 2 then return head end
  local height, start, chain = body_kept_height()
  if not chain or height <= 0 then return head end
  local added = 0
  for n in traverse(head) do
    if n.id == HLIST or n.id == VLIST or n.id == RULE then added = added + n.height + n.depth
    elseif n.id == GLUE then added = added + n.width
    elseif n.id == KERN then added = added + n.kern end
  end
  if height + added <= full + 2 then return head end
  local page = tex.lists.page_head
  if type(page) == "number" then page = node.direct.tonode(page) end
  for n in traverse(page) do if n.id == INS then return head end end
  for n in traverse(head) do if n.id == INS then return head end end
  local last = previous_body_line()
  if last then
    local p = node.getproperty(last) or {}
    p.docxlike_para_keep = false
    p.docxlike_native_keep_released = true
    node.setproperty(last, p)
  end
  local boundary = node.new(PENALTY)
  boundary.penalty = 0
  head = node.insert_before(head, head, boundary)
  local p = node.getproperty(chain) or {}
  if start > 2 and not p.docxlike_native_keep_retry and chain.prev then
    p.docxlike_native_keep_retry = true
    node.setproperty(chain, p)
    local before = chain.prev
    before.next, chain.prev = nil, nil
    tex.lists.page_head = page
    tex.pagetotal, tex.pagedepth = start, 0
    head = append_list(chain, head)
    local fresh = node.new(PENALTY)
    fresh.penalty = -10000
    head = node.insert_before(head, head, fresh)
  end
  trace("NATIVE keep release chain=%.4f block=%.4f full=%.4f", height / 65536, added / 65536, full / 65536)
  return head
end
M.deferred_notes = {}
function M.restore_note_limit()
  local limit = M.note_page_limit
  if limit then
    tex.setdimen("global", limit.index, limit.original)
    if limit.count then tex.setcount("global", limit.index, limit.count) end
    M.note_page_limit = nil
  end
end
flush_held_keep_note = function(head, box)
  local pending = M.held_keep_note
  if not pending or tex.nest.ptr ~= 0 then return head end
  if box and (M.cell or getbool("g__docxlike_cols_open_bool")) then box = nil end
  M.held_keep_note = nil
  local insertion = pending.insertion
  -- place the note after the kept body is known, so TeX can split it into the space left
  if box and not M.note_page_limit then
    local page = tex.lists.page_head
    if type(page) == "number" then page = node.direct.tonode(page) end
    local body, foreign = 0, false
    for n in traverse(page) do
      if n.id == INS then foreign = true end
      if n.id == HLIST or n.id == VLIST or n.id == RULE then body = body + n.height + n.depth
      elseif n.id == GLUE then body = body + n.width
      elseif n.id == KERN then body = body + n.kern end
    end
    for n in traverse(head) do
      if n.id == INS then foreign = true end
      if n.id == HLIST or n.id == VLIST or n.id == RULE then body = body + n.height + n.depth
      elseif n.id == GLUE then body = body + n.width
      elseif n.id == KERN then body = body + n.kern end
    end
    local index = insertion.subtype
    local room = tex.getdimen("textheight") - body - tex.getskip(index).width
    local original = tex.getdimen(index)
    if not foreign and tex.getcount(index) == 1000 and room + 2 >= pending.minimum
        and room < insertion.height - 2 and room < original then
      M.note_page_limit = {index = index, original = original}
      tex.setdimen("global", index, math.floor(room))
      trace("NOTE kept-body split budget=%.4f note=%.4f", room / 65536, insertion.height / 65536)
    end
  end
  if head then
    local prior = previous_body_line()
    if prior and (node.getproperty(prior) or {}).docxlike_para_keep then
      local keep = node.new(PENALTY)
      keep.penalty = 10000
      head = node.insert_before(head, head, keep)
    end
    return node.insert_before(head, head, insertion)
  end
  return insertion
end
function M.flush_held_keep_note()
  if M.held_keep_note and tex.nest.ptr == 0 then node.write(flush_held_keep_note(nil)) end
end
function M.note_separator_leading(index)
  local box = tex.box[index]
  if not box then return 0 end
  for n in traverse(box.list) do
    local p = node.getproperty(n)
    if n.id == GLUE and p and p.docxlike_note_story_reserve then
      return p.docxlike_note_story_reserve
    end
    if n.id == HLIST or n.id == VLIST then break end
  end
  return 0
end
-- mode 15 reserves the continuation notice only on a page where a note continues: move trailing lines of
-- the split note from the notes box to the held-over remainder until the notice fits in the column
function M.note_make_room(index, need, column)
  local held
  local head = tex.lists.page_head
  if type(head) == "number" then head = node.direct.tonode(head) end
  if head then
    for n in traverse_id(INS, head) do
      if n.subtype == index then held = n; break end
    end
  end
  local box = tex.box[index]
  if not held or not box or not box.list then return end
  local current = node.copy_list(tex.nest.top.head.next)
  local used = 0
  if current then
    local packed = node.vpack(current)
    used = packed.height + packed.depth
    node.flush_node(packed)
  end
  local free = column - used - box.height - box.depth
  -- each chunk runs from after the line kept on the page to the end of the box; like \vsplit, the glue at
  -- the break is dropped and the moved lines keep their whatsits
  local chunks, join = {}, nil
  while free < need do
    local line = node.tail(box.list)
    while line and line.id ~= HLIST do line = line.prev end
    if not line or (node.getproperty(line) or {}).docxlike_note_first_line ~= false then break end
    local before = line.prev
    while before and before.id ~= HLIST do before = before.prev end
    if not before then break end
    local chunk = before.next
    before.next, chunk.prev = nil, nil
    local packed = node.vpack(chunk)
    free = free + packed.height + packed.depth
    packed.list = nil
    node.free(packed)
    local dropped
    while chunk and (chunk.id == GLUE or chunk.id == KERN or chunk.id == PENALTY) do
      local following = chunk.next
      if following then following.prev = nil end
      chunk.next = nil
      if chunk.id == GLUE then
        free = free + chunk.width
        if dropped then node.free(dropped) end
        dropped = chunk
      else
        node.free(chunk)
      end
      chunk = following
    end
    if #chunks > 0 then
      -- the glue dropped at the previous break now separates this chunk from the one moved before it
      local glue = join or node.new(GLUE)
      local tail = node.tail(chunk)
      tail.next, glue.prev = glue, tail
      glue.next, chunks[1].prev = chunks[1], glue
    end
    join = dropped
    table.insert(chunks, 1, chunk)
  end
  if #chunks == 0 then
    if join then node.free(join) end
    return
  end
  local moved = chunks[1]
  local first_moved
  for line in traverse_id(HLIST, moved) do first_moved = line; break end
  -- the remainder's top glue moves to the front for the new first line; the dropped glue joins the old
  -- first line
  local list = held.list
  local top
  for n in traverse(list) do
    if n.id == HLIST or n.id == VLIST then break end
    if n.id == GLUE then top = n; break end
  end
  local first
  for line in traverse_id(HLIST, list) do first = line; break end
  local tail = node.tail(moved)
  if not join then join = node.new(GLUE) end
  tail.next, join.prev = join, tail
  if top then
    list = node.remove(list, top)
    top.width = top.width + (first and first.height or 0) - first_moved.height
    top.next, moved.prev = moved, top
    moved = top
  end
  join.next = list
  if list then list.prev = join end
  held.list = moved
  local packed = node.vpack(node.copy_list(held.list))
  held.height = packed.height + packed.depth
  node.flush_node(packed)
  local repacked = node.vpack(box.list)
  repacked.width = box.width
  box.list = nil
  -- TeX fills the insertion boxes outside the save stack; a local assignment here would bring the old box
  -- back when the output routine's groups end
  tex.setbox("global", index, repacked)
end
function M.note_columns_body(index)
  local notes, body = tex.box[index], tex.box[255]
  if (M.compat or 15) < 15 or getbool("g__docxlike_cols_open_bool") or not notes or not body
      or not getbool("g__docxlike_note_bottom_bool")
      or notes.width >= tex.getdimen("textwidth") - 65536 or body.width ~= 0 then return end
  local has_column_note = false
  for line in traverse_id(HLIST, notes.list) do
    if (node.getproperty(line) or {}).docxlike_note_column_line then has_column_note = true; break end
  end
  if not has_column_note then return end
  -- When the column environment closes with a carried-over note, TeX can
  -- package an empty body to the remaining collection height. That height
  -- is not part of the physical page; keep the list and reset the box size.
  local wrappers = {body}
  local function empty(list)
    for n in traverse(list) do
      if n.id == VLIST and n.width == 0 then
        wrappers[#wrappers+1] = n
        if not empty(n.list) then return false end
      elseif n.id ~= WHATSIT and n.id ~= MARK and n.id ~= PENALTY
          and not (n.id == GLUE and math.abs(n.width) <= 2) then return false end
    end
    return true
  end
  if not empty(body.list) then return end
  for _, box in ipairs(wrappers) do box.height, box.depth = 0, 0 end
end
-- Notes set at a column width share the note area in n balanced columns: whole lines in order, at the
-- smallest height that holds them, each column of that height so their first lines line up (columns-15)
local note_columns = {}
function note_columns.height(units, n)
  local total = 0
  for i, u in ipairs(units) do total = total + u.size + (i > 1 and u.gap or 0) end
  local height = math.ceil(total / n)
  while true do
    local used, cuts, tallest = 0, {}, 0
    for i, u in ipairs(units) do
      local add = u.size + (used > 0 and u.gap or 0)
      if used > 0 and used + add > height then
        cuts[#cuts + 1] = i
        if #cuts == n then break end
        used = u.size
      else
        used = used + add
      end
      tallest = math.max(tallest, used)
    end
    if #cuts < n then return tallest, cuts end
    height = height + 32768
  end
end

function note_columns.size(line)
  local state = (node.getproperty(line) or {}).docxlike_note_column_charge
  if state then return state.height + state.depth end
  return line.height + line.depth
end

function M.note_columns(index, n, sep, has_notice)
  local box = tex.box[index]
  if not box or not box.list or n < 2 then return end
  local units, pending = {}, {}
  local gap = 0
  local head = box.list
  box.list = nil
  local item = head
  while item do
    local following = item.next
    item.prev, item.next = nil, nil
    if item.id == HLIST or item.id == VLIST or item.id == RULE then
      units[#units + 1] = {lead = pending, node = item, size = item.height + item.depth, gap = gap}
      pending, gap = {}, 0
    else
      pending[#pending + 1] = item
      if item.id == GLUE then gap = gap + item.width elseif item.id == KERN then gap = gap + item.kern end
    end
    item = following
  end
  local height, cuts = note_columns.height(units, n)
  local columns, start = {}, 1
  cuts[#cuts + 1] = #units + 1
  for _, stop in ipairs(cuts) do
    local list, last
    for i = start, stop - 1 do
      local u = units[i]
      if i > start then
        for _, g in ipairs(u.lead) do
          if last then last.next, g.prev = g, last else list = g end
          last = g
        end
      else
        -- Keep the discarded space as metadata so the row can be rebalanced
        -- after a continuous section break.
        local p = node.getproperty(u.node) or {}
        p.docxlike_note_column_gap = u.gap
        node.setproperty(u.node, p)
        for _, g in ipairs(u.lead) do
          if g.id == GLUE or g.id == KERN or g.id == PENALTY then
            node.free(g)
          else
            if last then last.next, g.prev = g, last else list = g end
            last = g
          end
        end
      end
      if last then last.next, u.node.prev = u.node, last else list = u.node end
      last = u.node
    end
    local fill = node.new(GLUE)
    fill.stretch, fill.stretch_order = 65536, 2
    node.setproperty(fill, {docxlike_note_column_fill = true})
    if last then last.next, fill.prev = fill, last else list = fill end
    columns[#columns + 1] = node.vpack(list, height, "exactly")
    start = stop
  end
  local row, last
  for i, c in ipairs(columns) do
    if i > 1 then
      local k = node.new(KERN)
      k.kern = sep
      last.next, k.prev = k, last
      last = k
    end
    if last then last.next, c.prev = c, last else row = c end
    last = c
  end
  for _, g in ipairs(pending) do node.free(g) end
  -- change the box in place: multicol assigns \footins in groups of its own, which would undo a new box
  local packed = node.hpack(row)
  node.setproperty(packed, {docxlike_note_column_row = {n = n, sep = sep, width = columns[1].width,
    notice = has_notice}})
  box.list = packed
  box.width, box.height, box.depth = packed.width, packed.height, packed.depth
end

local function note_column_count(index)
  local box = tex.box[index]
  if not box then return end
  -- A new note can have been measured at the carried column width before
  -- the page builder moves its reference. A narrow box alone does not
  -- establish a column area on the destination page.
  for line in traverse_id(HLIST, box.list) do
    local p = node.getproperty(line) or {}
    return p.docxlike_note_column_line
  end
end

function M.note_column_notice_width(index)
  local box = tex.box[index]
  if not box then return 0 end
  local width = 0
  for line in traverse_id(HLIST, box.list) do
    local p = node.getproperty(line) or {}
    if p.docxlike_note_column_line then
      width = line.width
    elseif p.docxlike_note_column_row then
      for following in traverse(line.next) do
        if (node.getproperty(following) or {}).docxlike_note_column_charge then
          width = p.docxlike_note_column_row.width
          break
        end
      end
    end
    break
  end
  if width <= 0 then return 0 end
  local head = tex.lists.page_head
  if type(head) == "number" then head = node.direct.tonode(head) end
  for n in traverse_id(INS, head) do
    if n.subtype == index then return width end
  end
  return 0
end

function M.note_notice_packed(index)
  local box = tex.box[index]
  if not box then return false end
  for line in traverse_id(HLIST, box.list) do
    local p = (node.getproperty(line) or {}).docxlike_note_column_row
    return p and p.notice or false
  end
  return false
end

function M.note_balance_columns(index, sep, notice_index)
  local n = note_column_count(index)
  local template = notice_index and tex.box[notice_index]
  if not n then M.note_rebalance_carried(index, template); return end
  local box = tex.box[index]
  local notice = template and node.copy(template)
  if notice then
    -- Append the notice as the last unit before balancing. In Word it
    -- belongs to the last note column, not a full-width line below them.
    box.list = append_list(box.list, notice)
  end
  M.note_columns(index, n, sep, notice ~= nil)
end

function note_columns.row(insertion)
  for line in traverse_id(HLIST, insertion.list) do
    local props = node.getproperty(line) or {}
    if props.docxlike_note_column_row then return line, props.docxlike_note_column_row end
    break
  end
end

function M.carried_note_width()
  if (M.compat or 15) < 15 or getbool("g__docxlike_cols_open_bool")
      or token.get_macro("@mpfn") ~= "footnote"
      or not getbool("g__docxlike_note_bottom_bool") then return 0 end
  local page = tex.lists.page_head
  if type(page) == "number" then page = node.direct.tonode(page) end
  local index = token.create("footins").mode
  for ins in traverse_id(INS, page) do
    if ins.subtype == index then
      local _, layout = note_columns.row(ins)
      if layout then return layout.width end
    end
  end
  return 0
end

function note_columns.scan(head, units, original_gap)
  local gap = original_gap or 0
  for n in traverse(head) do
    if n.id == HLIST or n.id == VLIST or n.id == RULE then
      units[#units + 1] = {size = note_columns.size(n), gap = gap}
      gap = 0
    elseif n.id == GLUE then gap = gap + n.width
    elseif n.id == KERN then gap = gap + n.kern end
  end
end

function note_columns.row_units(row)
  local units = {}
  for col in traverse_id(VLIST, row.list) do
    local first
    for n in traverse(col.list) do
      if n.id == HLIST or n.id == VLIST or n.id == RULE then first = n; break end
    end
    local gap = first and (node.getproperty(first) or {}).docxlike_note_column_gap or 0
    note_columns.scan(col.list, units, gap)
  end
  return units
end

function note_columns.restore(node_)
  local p = node.getproperty(node_)
  local state = p and p.docxlike_note_column_charge
  if not state then return 0 end
  local correction = state.height + state.depth - node_.height - node_.depth
  node_.height, node_.depth, p.docxlike_note_column_charge = state.height, state.depth, nil
  return correction
end

function note_columns.charge(insertion, state, room)
  local units = state and state.units
  local notice
  if units then
    local need = tex.getdimen("g__docxlike_note_column_notice_height_dim")
    if need > 0 then
      local all = {table.unpack(units)}
      note_columns.scan(insertion.list, all)
      -- First try the whole note without a notice. If it must split, charge
      -- each possible prefix together with the last-column notice.
      if note_columns.height(all, state.layout.n) > room + 2 then
        notice = {size = need, gap = 0}
      end
    end
  end
  local gap = 0
  for n in traverse(insertion.list) do
    if n.id == HLIST or n.id == VLIST or n.id == RULE then
      insertion.height = insertion.height + note_columns.restore(n)
      if units then
        local ascent, descent = n.height, n.depth
        local size = ascent + descent
        units[#units + 1] = {size = size, gap = gap}
        if notice then units[#units + 1] = notice end
        local height = math.max(state.height, (note_columns.height(units, state.layout.n)))
        if notice then units[#units] = nil end
        local charged = height - state.height - gap
        n.height, n.depth = math.min(ascent, charged), math.max(0, charged - ascent)
        -- Keep the original ascent even when the page charges nothing for
        -- the line (it fills a slot already reserved in the last column).
        local p = node.getproperty(n) or {}
        p.docxlike_note_column_charge = {height = ascent, depth = descent}
        node.setproperty(n, p)
        insertion.height = insertion.height + charged - size
        state.height = height
      end
      gap = 0
    elseif n.id == GLUE then gap = gap + n.width
    elseif n.id == KERN then gap = gap + n.kern end
  end
end

-- Retain the shaped paragraph while a note can still move to a page with a
-- different width. Starting at the first unprinted line also avoids replaying
-- declarations, counters, and anchors from the portion already on paper.
function note_reflow.capture(head, items, lines, P, ctx, shape, indent, strut_h, strut_d, wide)
  local positions, i = {}, 0
  for n in traverse(head) do
    if n.id == INS or n.id == MARK or n.id == ADJUST or n.id == VLIST or n.id == DISC
        or n.id == MATH then return end
    i = i + 1
    positions[node.direct.todirect(n)] = i
  end
  local starts = {}
  for k,line in ipairs(lines) do
    local first = items[line.first].first
    starts[k] = positions[node.direct.todirect(first)]
    if not starts[k] then return end
  end
  local params = {}
  for k,v in pairs(P) do params[k] = v end
  local data = {source = node.copy_list(head), starts = starts, params = params,
    ctx = ctx, shape = shape, indent = indent, strut_h = strut_h, strut_d = strut_d,
    width = tex.hsize, delta = wide - tex.hsize,
    inter = tex.interlinepenalty, club = tex.clubpenalty, widow = tex.widowpenalty}
  note_reflow.active[data] = true
  return data
end

function note_reflow.render(data, start, old_props, delta)
  local from = data.source
  for _ = 2, data.starts[start] do from = from.next end
  local head = node.copy_list(from)
  local items = tokenize(head, false, true)
  if #items == 0 then node.flush_list(head); return end
  local P = data.params
  P.reflow = true
  items = soft_split(items, P)
  local function shape(i)
    local measure = data.shape(i + start - 1)
    return {width = measure.width + delta, shift = measure.shift}
  end
  local indent = start == 1 and data.indent or 0
  local lines = decide(items, P, shape, indent)
  local result, tail, following, leading = nil, nil, nil, 0
  local function put(list)
    if not list then return end
    if tail then tail.next, list.prev = list, tail else result = list end
    tail = node.tail(list)
  end
  for i,line in ipairs(lines) do
    local box, moved, pre
    box, moved, following, pre = render(items, line, P, data.strut_h, data.strut_d,
      indent, start == 1 and i == 1, data.ctx, following)
    put(pre)
    if i > 1 then
      local glue = node.new(GLUE)
      glue.width = leading
      put(glue)
    end
    local props = node.getproperty(box) or {}
    props.docxlike_note_first_line = i == 1 and old_props.docxlike_note_first_line or false
    props.docxlike_para_first = i == 1 and old_props.docxlike_para_first or false
    props.docxlike_para_last = i == #lines
    props.docxlike_para_together = old_props.docxlike_para_together
    node.setproperty(box, props)
    put(box); put(moved)
    leading = props.docxlike_line_leading or 0
    if i < #lines then
      local penalty = data.inter + (i == 1 and start == 1 and data.club or 0)
        + (i == #lines - 1 and data.widow or 0)
      if penalty ~= 0 then
        local pn = node.new(PENALTY, 1); pn.penalty = penalty
        put(pn)
      end
    end
  end
  return result, tail
end

function note_reflow.expand(insertion, width)
  local n = insertion.list
  local changed = false
  while n do
    local following = n.next
    local p = node.getproperty(n) or {}
    local data = p.docxlike_note_reflow
    local delta = data and (width and width - data.width or data.delta) or 0
    if data and data.source and delta ~= 0 then
      local last = n
      while last and (node.getproperty(last) or {}).docxlike_note_reflow_last ~= data do last = last.next end
      if last then
        following = last.next
        local head, tail = note_reflow.render(data, p.docxlike_note_reflow_line, p, delta)
        if head then
          local before = n.prev
          if before then before.next, head.prev = head, before else insertion.list = head end
          tail.next = following
          if following then following.prev = tail end
          n.prev, last.next = nil, nil
          node.flush_list(n)
          changed = true
        end
        note_reflow.release(data)
      end
    end
    n = following
  end
  if changed then
    local box = node.vpack(insertion.list)
    insertion.height = box.height + box.depth
    box.list = nil
    node.free(box)
  end
end

function note_columns.unpack(row)
  local head, last
  local c = row.list
  row.list = nil
  while c do
    local next_col = c.next
    if c.id == VLIST then
      local line, first = c.list, true
      c.list = nil
      while line do
        local following = line.next
        local p = node.getproperty(line) or {}
        if not p.docxlike_note_column_fill then
          if first and (line.id == HLIST or line.id == VLIST or line.id == RULE) then
            local gap = p.docxlike_note_column_gap or 0
            if last and gap ~= 0 then
              local glue = node.new(GLUE)
              glue.width = gap
              last.next, glue.prev = glue, last
              last = glue
            end
            first = false
          end
          line.next, line.prev = nil, last
          if last then last.next = line else head = line end
          last = line
        else
          node.free(line)
        end
        line = following
      end
    end
    node.free(c)
    c = next_col
  end
  return head, last
end

function M.note_rebalance_carried(index, notice)
  local box = tex.box[index]
  if not box or not box.list then return end
  for row in traverse_id(HLIST, box.list) do
    local layout = (node.getproperty(row) or {}).docxlike_note_column_row
    if not layout then return end
    local changed = false
    for line in traverse(row.next) do
      if (node.getproperty(line) or {}).docxlike_note_column_charge then
        note_columns.restore(line)
        changed = true
      end
    end
    if not changed then return end
    local prior, after = row.prev, row.next
    local head, last = note_columns.unpack(row)
    if prior then prior.next, head.prev = head, prior else box.list = head end
    last.next = after
    if after then after.prev = last end
    node.free(row)
    if notice then box.list = append_list(box.list, node.copy(notice)) end
    M.note_columns(index, layout.n, layout.sep, notice ~= nil)
    return
  end
end
-- Modes before 15 set each column's notes under it (probe columns-11): cut the page in box 255 into n
-- columns, each as tall as \@colroom less the notes its lines refer to, and leave in the boxes named
-- body_k and notes_k (k = 1..n) the body and notes of column k, in box 255 what is left for the next
-- page and in box `rest' the notes that go with it. Notes before the first reference continue from the
-- previous page and go in the first column.
function M.note_columns_split(n, room, sep, topskip, maxdepth, notes_index, body_name, notes_name, rest_name)
  local function refs_of(item)
    local count = (node.getproperty(item) or {}).docxlike_note_refs or 0
    if item.id == HLIST or item.id == VLIST then
      for inner in traverse(item.list) do
        if inner.id == HLIST or inner.id == VLIST then count = count + refs_of(inner) end
      end
    end
    return count
  end
  -- the notes: runs of items from a first line up to the next one
  local notes = {}
  local box = tex.box[notes_index]
  local item = box and box.list
  if box then box.list = nil end
  local current, lead = nil, {}
  while item do
    local following = item.next
    item.prev, item.next = nil, nil
    if item.id == HLIST and (node.getproperty(item) or {}).docxlike_note_first_line ~= false then
      current = {lead = lead, items = {item}}
      notes[#notes + 1] = current
      lead = {}
    elseif item.id == HLIST or item.id == VLIST or item.id == RULE then
      if not current then current = {lead = {}, items = {}}; notes[#notes + 1] = current end
      for _, g in ipairs(lead) do current.items[#current.items + 1] = g end
      lead = {}
      current.items[#current.items + 1] = item
    else
      lead[#lead + 1] = item
    end
    item = following
  end
  for _, g in ipairs(lead) do node.free(g) end
  local function size(list)
    local s = 0
    for _, x in ipairs(list) do
      if x.id == HLIST or x.id == VLIST or x.id == RULE then s = s + x.height + x.depth
      elseif x.id == GLUE then s = s + x.width elseif x.id == KERN then s = s + x.kern end
    end
    return s
  end
  for _, note in ipairs(notes) do note.size, note.lead_size = size(note.items), size(note.lead) end
  -- the room the notes a..b take at the foot of a column: the last line's depth hangs below it
  local function notes_height(a, b)
    b = math.min(b, #notes)
    if b < a then return 0 end
    local h = sep
    for i = a, b do h = h + notes[i].size + (i > a and notes[i].lead_size or 0) end
    local last = notes[b].items[#notes[b].items]
    return h - (last and last.depth or 0)
  end
  local refs_total = 0
  local page = tex.box[255]
  local head = page.list
  page.list = nil
  for x in traverse(head) do refs_total = refs_total + refs_of(x) end
  local next_note = 1 + math.max(0, #notes - refs_total)
  local held = next_note - 1
  local function discardable(x) return x.id == GLUE or x.id == KERN or x.id == PENALTY end
  for k = 1, n do
    -- the remainder of a cut starts at its first box, after \splittopskip
    if k > 1 then
      while head and discardable(head) do
        local dropped = head
        head = head.next
        if head then head.prev = nil end
        dropped.next = nil
        node.free(dropped)
      end
      if head and (head.id == HLIST or head.id == VLIST or head.id == RULE) then
        local g = node.new(GLUE)
        g.width = math.max(0, topskip - head.height)
        head = node.insert_before(head, head, g)
      end
    end
    local first_note = next_note
    local last_note = (k == 1) and held or first_note - 1
    local t, prev_dp, refs, cut, cut_refs = 0, 0, 0, nil, 0
    local x, previous = head, nil
    local best_t = 0
    while x do
      local legal = (x.id == GLUE and previous and not discardable(previous))
        or (x.id == PENALTY and x.penalty < 10000)
      if legal then
        local height = t + math.max(0, prev_dp - maxdepth)
        local need = height + notes_height(first_note, last_note + refs)
        if height > room then break end
        if need <= room then cut, cut_refs, best_t = x, refs, height end
        if x.id == PENALTY and x.penalty <= -10000 and need <= room then break end
      end
      if x.id == HLIST or x.id == VLIST or x.id == RULE then
        t = t + prev_dp + x.height
        prev_dp = x.depth
        refs = refs + refs_of(x)
      elseif x.id == GLUE then t = t + prev_dp + x.width; prev_dp = 0
      elseif x.id == KERN then t = t + prev_dp + x.kern; prev_dp = 0 end
      previous = x
      x = x.next
    end
    local piece
    if not x and t + math.max(0, prev_dp - maxdepth) + notes_height(first_note, last_note + refs) <= room then
      piece, head, cut_refs = head, nil, refs
    elseif cut then
      local after = cut.next
      if cut.prev then cut.prev.next = nil end
      piece = (cut == head) and nil or head
      cut.prev, cut.next = nil, nil
      node.free(cut)
      head = after
      if head then head.prev = nil end
    else
      piece = nil
    end
    -- a note TeX moved to the next page leaves its reference without a note here
    last_note = math.min(last_note + cut_refs, #notes)
    local body = node.vpack(piece or node.new(GLUE))
    tex.box[body_name .. k .. "_box"] = body
    local list, tail
    for i = first_note, last_note do
      local note = notes[i]
      if i > first_note then
        for _, g in ipairs(note.lead) do
          if tail then tail.next, g.prev = g, tail else list = g end
          tail = g
        end
      else
        for _, g in ipairs(note.lead) do node.free(g) end
      end
      for _, it in ipairs(note.items) do
        if tail then tail.next, it.prev = it, tail else list = it end
        tail = it
      end
    end
    if list then
      tex.box[notes_name .. k .. "_box"] = node.vpack(list)
    else
      tex.box[notes_name .. k .. "_box"] = nil
    end
    next_note = last_note + 1
  end
  -- what did not fit goes back, with its notes
  page.list = head
  local list, tail
  for i = next_note, #notes do
    for _, it in ipairs(i > next_note and notes[i].lead or {}) do
      if tail then tail.next, it.prev = it, tail else list = it end
      tail = it
    end
    for _, it in ipairs(notes[i].items) do
      if tail then tail.next, it.prev = it, tail else list = it end
      tail = it
    end
  end
  tex.box[rest_name] = list and node.vpack(list) or nil
end
function M.note_separator_width(index, normal, full)
  local box = tex.box[index]
  if box then
    for line in traverse_id(HLIST, box.list) do
      if (M.compat or 15) < 15 and (node.getproperty(line) or {}).docxlike_note_first_line == false then return full end
      break
    end
  end
  return normal
end
local function note_reserve_node(insertion)
  for n in traverse(insertion.list) do
    if n.id == GLUE and (node.getproperty(n) or {}).docxlike_note_story_reserve then return n end
    if n.id == HLIST or n.id == VLIST then break end
  end
end
local function remove_note_reserve(insertion)
  local glue = note_reserve_node(insertion)
  if not glue then return end
  local p = node.getproperty(insertion) or {}
  insertion.list = node.remove(insertion.list, glue)
  insertion.height = insertion.height - glue.width
  node.free(glue)
  p.docxlike_note_leading_node = nil
  node.setproperty(insertion, p)
end
local note_spacing = {}
function M.note_handoff_start()
  if (M.compat or 15) < 15 or not getbool("g__docxlike_note_installed_bool")
      or not getbool("g__docxlike_note_bottom_bool") or tex.nest.ptr ~= 0 then return false end
  local index = token.create("footins").mode
  local page = tex.lists.page_head
  if type(page) == "number" then page = node.direct.tonode(page) end
  local height = 0
  for n in traverse_id(INS, page) do
    if n.subtype == index then
      for line in traverse_id(HLIST, n.list) do
        local p = node.getproperty(line) or {}
        if p.docxlike_note_column_line or p.docxlike_note_column_row then return false end
      end
      height = height + n.height
    end
  end
  if height <= 0 then return false end
  local free = tex.vsize - tex.pagetotal - tex.pagedepth - height - tex.getskip(index).width
  -- Even a note that finishes on this page can leave less than one line
  -- for the new columns. Test before multicol starts estimating its room.
  if free >= tex.baselineskip.width - 2 then return false end
  M.note_handoff = {index = index}
  return true
end

function M.note_handoff_collect()
  local handoff = M.note_handoff
  if not handoff then return end
  local page = tex.lists.page_head
  if type(page) == "number" then page = node.direct.tonode(page) end
  local n, rest = page, nil
  while n do
    local following = n.next
    if n.id == INS and n.subtype == handoff.index then
      page = node.remove(page, n)
      n.next, n.prev = nil, nil
      rest = append_list(rest, n)
    end
    n = following
  end
  tex.lists.page_head = page
  if rest then handoff.list = append_list(handoff.list, rest) end
end

function M.note_handoff_put()
  local handoff = M.note_handoff
  if not handoff then return false end
  local head = handoff.list
  if not head then M.note_handoff = nil; return false end
  handoff.list = nil
  local cols = tex.getcount("g_docxlike_cols_int")
  local width = tex.getdimen("g_docxlike_cols_width_dim")
  for ins in traverse_id(INS, head) do
    note_reflow.expand(ins, width)
    local p = node.getproperty(ins) or {}
    p.docxlike_note_reference_leading = 0
    p.docxlike_note_leading_amount = nil
    node.setproperty(ins, p)
    for line in traverse_id(HLIST, ins.list) do
      local lp = node.getproperty(line) or {}
      lp.docxlike_note_column_line = cols
      lp.docxlike_note_reference_leading = 0
      node.setproperty(line, lp)
      line.width = width
    end
  end
  node.write(head)
  return true
end
function note_spacing.set(insertion, width)
  -- The gap belongs to the following insertion. TeX discards it if that
  -- insertion splits before its first line; a retried insertion is rechecked.
  for n in traverse(insertion.list) do
    if n.id == GLUE and (node.getproperty(n) or {}).docxlike_note_inter_insert_glue then
      insertion.height = insertion.height + width - n.width
      if width == 0 then
        insertion.list = node.remove(insertion.list, n)
        node.free(n)
      else
        n.width = width
      end
      return
    end
    if n.id == HLIST or n.id == VLIST then break end
  end
  if width == 0 then return end
  local glue = node.new(GLUE)
  glue.width = width
  node.setproperty(glue, {docxlike_note_inter_insert_glue = true})
  insertion.list = node.insert_before(insertion.list, insertion.list, glue)
  insertion.height = insertion.height + width
  trace("NOTE insertion boundary leading=%.4f", width / 65536)
end
function note_spacing.outgoing(insertion)
  local n = node.tail(insertion.list)
  while n do
    if n.id == HLIST or n.id == VLIST then
      local p = node.getproperty(n) or {}
      return not p.docxlike_leading_consumed and p.docxlike_line_leading or 0
    end
    n = n.prev
  end
  return 0
end
function note_spacing.buildpage(context)
  if context == "after_output" then note_spacing.drop_ends() end
  if not getbool("g__docxlike_note_installed_bool")
      or (M.compat or 15) < 15 and getbool("g__docxlike_cols_open_bool") then return end
  local index = token.create("footins").mode
  local contributions = tex.lists.contrib_head
  if type(contributions) == "number" then contributions = node.direct.tonode(contributions) end
  local preceding, found
  for ins in traverse_id(INS, contributions) do
    if ins.subtype == index then found = true; break end
  end
  if not found then return end
  local page = tex.lists.page_head
  if type(page) == "number" then page = node.direct.tonode(page) end
  local mixed = (M.compat or 15) >= 15 and not getbool("g__docxlike_cols_open_bool")
    and getbool("g__docxlike_note_bottom_bool")
  local state
  for ins in traverse_id(INS, page) do
    if ins.subtype == index then
      local row, layout
      if mixed then row, layout = note_columns.row(ins) end
      if row then
        state = {layout = layout, units = note_columns.row_units(row), height = row.height + row.depth}
      elseif state then
        note_columns.scan(ins.list, state.units)
        state.height = state.height + ins.height
      end
      preceding = ins
    end
  end
  -- The callback runs before placement, and again after output with the
  -- held-over insertions. Read the actual list instead of caching a last note.
  local body = tex.pagetotal + tex.pagedepth
  for ins in traverse(contributions) do
    if ins.id == HLIST or ins.id == VLIST or ins.id == RULE then
      body = body + ins.height + ins.depth
    elseif ins.id == GLUE then body = body + ins.width
    elseif ins.id == KERN then body = body + ins.kern
    elseif ins.id == INS and ins.subtype == index then
      note_spacing.set(ins, preceding and note_spacing.outgoing(preceding) or 0)
      local row, layout
      if mixed then row, layout = note_columns.row(ins) end
      if row then
        state = {layout = layout, units = note_columns.row_units(row), height = row.height + row.depth}
      elseif not note_columns.row(ins) then
        note_columns.charge(ins, state, tex.getdimen("@colht") - body - tex.getskip(index).width)
        if mixed and not state then note_reflow.expand(ins) end
      end
      preceding = ins
    end
  end
end
function note_spacing.limit_columns(insertion, index, first)
  if M.note_page_limit or (M.compat or 15) < 15
      or not getbool("g__docxlike_note_bottom_bool") then return end
  local cols = (node.getproperty(first) or {}).docxlike_note_column_line or 1
  -- The final multicols output still uses its collection height, even
  -- after the section close has released the open flag.
  local open = getbool("g__docxlike_cols_open_bool") or tex.getcount("g_docxlike_cols_int") > 1
  local notice = tex.getdimen("g__docxlike_note_column_notice_height_dim")
  if cols == 1 or not open and tex.pagetotal > 2 then return end
  local original, scale = tex.getdimen(index), nil
  if cols > 1 and not open then
    -- After endmulticols the remaining narrow insertions still occupy
    -- several columns of one shared note area. Charge their share once.
    scale = tex.getcount(index)
    if scale ~= 1000 then return end
    M.note_page_limit = {index = index, original = original, count = scale}
    tex.setcount("global", index, math.floor(scale / cols + 0.5))
  end
  -- multicol collects more than the physical columns can hold so it can
  -- balance the body. Do not let its collection allowance size a split note.
  local room = tex.getdimen(open and "@colroom" or "@colht") - tex.getdimen("g__docxlike_note_sep_height_dim")
    - tex.pagetotal - tex.pagedepth
  if room <= 0 then return end
  local function fit(reserve)
    local used, gap, total, col = 0, 0, 0, 1
    for n in traverse(insertion.list) do
      if n.id == HLIST or n.id == VLIST or n.id == RULE then
        local size = n.height + n.depth
        local next_used = used + gap + size
        if used > 0 and next_used > room - (col == cols and reserve or 0) then
          col = col + 1
          if col > cols then return total end
          next_used = size
        end
        used, total, gap = next_used, total + gap + size, 0
      elseif n.id == GLUE then gap = gap + n.width
      elseif n.id == KERN then gap = gap + n.kern end
    end
  end
  local total = fit(0)
  local reserved = total and notice > 0 and fit(notice)
  if reserved then total = reserved end
  -- LaTeX's stock insertion cap is for a single column. A shared area can
  -- exceed it in aggregate while still fitting each physical column.
  local default_limit = original == tex.sp("8in")
  if not total and default_limit and insertion.height > original then total = insertion.height end
  if total and (total < original or default_limit and total > original) then
    M.note_page_limit = {index = index, original = original, count = scale, notice_reserved = reserved ~= nil and reserved ~= false}
    tex.setdimen("global", index, total)
  end
end
function M.note_notice_preallocated()
  return M.note_page_limit and M.note_page_limit.notice_reserved
end
local function begin_note_story(index)
  if index ~= token.create("footins").mode or not getbool("g__docxlike_note_installed_bool") then return end
  local insertion = tex.lists.contrib_head
  if type(insertion) == "number" then insertion = node.direct.tonode(insertion) end
  if not insertion or insertion.id ~= INS or insertion.subtype ~= index then return end
  -- This callback is called only for the first insertion of this class on
  -- the page, including when TeX has carried over a split insertion.
  note_spacing.set(insertion, 0)
  local p = node.getproperty(insertion) or {}
  local first
  for line in traverse_id(HLIST, insertion.list) do first = line; break end
  if not first then return end
  note_spacing.limit_columns(insertion, index, first)
  local continuation = (node.getproperty(first) or {}).docxlike_note_first_line == false
  if continuation and (node.getproperty(first) or {}).docxlike_note_paragraph_story and tex.pagetotal <= 2 then
    local body
    for line in traverse_id(HLIST, insertion.next) do body = line; break end
    local bp = body and node.getproperty(body)
    if bp and bp.docxlike_line_leading then
      local reserved = insertion.height + tex.getskip(index).width + body.height + body.depth
      if (M.compat or 15) < 15 then
        reserved = reserved - ((node.getproperty(first) or {}).docxlike_note_reference_leading or 0)
      else
        reserved = reserved + bp.docxlike_line_leading
      end
      if reserved > tex.getdimen("textheight") + 2 then
        local empty = node.new(HLIST); empty.dir = tex.textdir
        local fill = node.new(GLUE)
        fill.stretch, fill.stretch_order = 65536, 1
        local boundary = node.new(PENALTY)
        boundary.penalty = -10000
        empty.next, fill.prev, fill.next, boundary.prev = fill, empty, boundary, fill
        local following = insertion.next
        insertion.next, empty.prev = empty, insertion
        boundary.next = following
        if following then following.prev = boundary end
      end
    end
  end
  local room = tex.pagegoal - tex.pagetotal - tex.pagedepth - tex.getskip(index).width
  if p.docxlike_note_split_reserve and not continuation then
    local glue = note_reserve_node(insertion)
    if insertion.height - (glue and glue.width or 0) <= room + 2 then
      remove_note_reserve(insertion)
      insertion.width = p.docxlike_note_original_top or insertion.width
      p.docxlike_note_leading_amount = nil
      p.docxlike_note_original_top = nil
      p.docxlike_note_split_reserve = nil
      node.setproperty(insertion, p)
    end
  end
  local leading = p.docxlike_note_leading_amount or 0
  if leading <= 0 and (p.docxlike_note_reference_leading or 0) > 0 then
    if insertion.height > room + 2 then
      leading = p.docxlike_note_reference_leading
      p.docxlike_note_leading_amount = leading
      p.docxlike_note_original_top = insertion.width
      p.docxlike_note_split_reserve = true
      node.setproperty(insertion, p)
    end
  end
  if leading <= 0 or note_reserve_node(insertion) then return end
  if p.docxlike_note_original_top ~= nil then
    insertion.width = math.max(p.docxlike_note_original_top, first.height) + leading
  end
  if continuation then
    for n in traverse(insertion.list) do
      if n.id == GLUE and n.width >= leading then
        local gp = node.getproperty(n) or {}
        gp.docxlike_note_story_reserve = leading
        node.setproperty(n, gp)
        break
      end
      if n == first then break end
    end
  else
    local glue = node.new(GLUE)
    glue.width = leading
    node.setproperty(glue, {docxlike_note_story_reserve = leading})
    insertion.list = node.insert_before(insertion.list, insertion.list, glue)
    insertion.height = insertion.height + leading
    p.docxlike_note_leading_node = glue
    node.setproperty(insertion, p)
  end
end
local function relax_oversized_note_paragraphs(insertion, maximum)
  local groups, current = {}, nil
  for n in traverse(insertion.list) do
    local p = node.getproperty(n) or {}
    if n.id == HLIST and p.docxlike_para_first then
      current = {first = n, total = 0, together = p.docxlike_para_together}
      groups[#groups + 1] = current
    end
    if current then
      if n.id == HLIST or n.id == VLIST or n.id == RULE then current.total = current.total + n.height + n.depth
      elseif n.id == GLUE then current.total = current.total + n.width
      elseif n.id == KERN then current.total = current.total + n.kern end
      current.last = n
      if n.id == HLIST and p.docxlike_para_last then current = nil end
    end
  end
  local released = false
  for index, group in ipairs(groups) do
    if group.together and group.total > maximum + 2 then
      group.oversized = true
      if index > 1 then
        -- retry this paragraph of the note at a new page, without moving earlier paragraphs of the same note
        local retry = node.new(PENALTY)
        retry.penalty = -10000
        insertion.list = node.insert_before(insertion.list, group.first, retry)
      end
      local n = group.first
      while n do
        if n.id == PENALTY and n.subtype == 1 and n.penalty >= 10000 then n.penalty = n.penalty - 10000 end
        if n.id == HLIST then
          local p = node.getproperty(n) or {}
          p.docxlike_para_together = false
          p.docxlike_note_oversized = true
          node.setproperty(n, p)
        end
        if n == group.last then break end
        n = n.next
      end
      released = true
    end
  end
  return released, groups
end
local function note_body_context(head)
  if getbool("l__docxlike_format_owned_par_bool") then return true end
  if not getbool("g_docxlike_word_layout_bool") then return false end
  for line in traverse_id(HLIST, head) do
    if (not M.attr or node.get_attribute(line, M.attr) ~= 0)
        and (line.subtype == 1 or (node.getproperty(line) or {}).docxlike_line_leading ~= nil) then
      return true
    end
  end
  return false
end
-- in columns: count the notes each line refers to and mark where each note starts, for M.note_columns_split
local function tag_column_notes(head)
  local footnote_class = token.create("footins").mode
  local reference, split_reference
  for n in traverse(head) do
    if n.id == HLIST then reference = n
    elseif n.id == INS and n.subtype == footnote_class and reference
        and not (node.getproperty(n) or {}).docxlike_note_tagged then
      local p = node.getproperty(n) or {}
      if (M.compat or 15) >= 15 and getbool("g__docxlike_note_bottom_bool") then
        local cols = tex.getcount("g_docxlike_cols_int")
        if split_reference == reference then
          if n.cost == 20000 then n.cost = 0 end
        elseif n.height > tex.getdimen("@colroom") * cols - tex.getskip(footnote_class).width then
          split_reference = reference
        end
      end
      p.docxlike_note_tagged = true
      node.setproperty(n, p)
      local rp = node.getproperty(reference) or {}
      rp.docxlike_note_refs = (rp.docxlike_note_refs or 0) + 1
      node.setproperty(reference, rp)
      local first = true
      for line in traverse_id(HLIST, n.list) do
        local lp = node.getproperty(line) or {}
        lp.docxlike_note_first_line = first
        lp.docxlike_note_column_line = tex.getcount("g_docxlike_cols_int")
        node.setproperty(line, lp)
        first = false
      end
    end
  end
end
-- Word fills the page up to the first line at or after the reference where the paragraph may break, then
-- gives the rest of the page to the note. A note that does not fit is split there and ends the page.
-- TeX sees the note right after the reference line, so move it down to that break. An empty insertion after
-- the break costs 10000 only if a note before it was split; the page then ends at the break.
-- Tests: w-footnotes/footnote/reference-inside-paragraph
function note_spacing.place_at_breaks(head, class)
  local n = head
  while n do
    local following = n.next
    if n.id == INS and n.subtype == class and not (node.getproperty(n) or {}).docxlike_note_end then
      local line, breakable = n.next, true
      while line and line.id ~= HLIST do
        if line.id == PENALTY and line.penalty >= 10000 then breakable = false end
        line = line.next
      end
      if line then
        if breakable then
          local ending = node.new(INS)
          ending.subtype, ending.cost = class, 10000
          node.setproperty(ending, {docxlike_note_end = true, docxlike_note_coordinated = true})
          head = node.insert_before(head, line, ending)
        else
          -- Notes of the same line, and those of the lines passed, stay in order.
          local target = line
          while target.next and target.next.id ~= HLIST and target.next.id ~= PENALTY and target.next.id ~= GLUE do
            target = target.next
          end
          head = node.remove(head, n)
          n.next, n.prev = nil, nil
          head = node.insert_after(head, target, n)
          following = n
        end
      end
    end
    n = following
  end
  return head
end
-- Before mode 15 Word also gives up the lines that the separator and the notice would cover when it tries the
-- reference on this page and its note does not fit. End the page at the last break above that area.
-- Tests: w-footnotes/footnote/reference-near-page-bottom
function note_spacing.retreat(head, class)
  local goal, limit = tex.pagegoal, tex.pagegoal - tex.getskip(class).width
  if (M.compat or 15) >= 15 or goal >= tex.vsize + 1 or goal < tex.vsize - 1 then return head end
  local position, solid, best = 0, false, nil
  -- Record the last legal break at or above the limit; stop at the first note.
  local function scan(list, on_page)
    for n in traverse(list) do
      if n.id == INS then
        if n.subtype == class then return n end
      elseif n.id == PENALTY then
        if solid and n.penalty < 10000 and position <= limit + 2 then best = {node = n, page = on_page} end
        solid = solid and n.penalty < 10000
      elseif n.id == GLUE then
        if solid and position <= limit + 2 then best = {node = n, page = on_page} end
        position, solid = position + n.width, false
      elseif n.id == KERN then position = position + n.kern
      elseif n.id == HLIST or n.id == VLIST or n.id == RULE then
        position, solid = position + n.height + n.depth, true
      end
    end
  end
  local page = tex.lists.page_head
  if type(page) == "number" then page = node.direct.tonode(page) end
  if not page or scan(page, true) then return head end
  local note = scan(head, false)
  local first
  for line in traverse_id(HLIST, note and note.list) do first = line; break end
  if not first or not best or position > goal + 2 or position + goal - limit + first.height + first.depth <= goal + 2 then
    return head
  end
  local ending = node.new(PENALTY)
  ending.penalty = -10000
  if not best.page then return node.insert_before(head, best.node, ending) end
  local before = best.node.prev
  if not before then node.free(ending); return head end
  before.next, best.node.prev = nil, nil
  local packed = node.vpack(node.copy_list(page))
  tex.lists.page_head = page
  tex.pagetotal, tex.pagedepth = packed.height + packed.depth, 0
  node.flush_node(packed)
  ending.next, best.node.prev = best.node, ending
  return append_list(ending, head)
end
-- The page may have ended before such an insertion for another reason; on the next page it would only
-- reserve the separator.
function note_spacing.drop_ends()
  local head = tex.lists.contrib_head
  if type(head) == "number" then head = node.direct.tonode(head) end
  local n, changed = head, false
  while n and n.id ~= HLIST and n.id ~= VLIST do
    local following = n.next
    if n.id == INS and (node.getproperty(n) or {}).docxlike_note_end then
      head = node.remove(head, n)
      node.free(n)
      changed = true
    end
    n = following
  end
  if changed then tex.lists.contrib_head = head end
end
local function coordinate_notes(head)
  if tex.nest.ptr == 0 and getbool("g__docxlike_note_installed_bool") and getbool("g__docxlike_cols_open_bool") then
    tag_column_notes(head)
  end
  if tex.nest.ptr ~= 0
      or not note_body_context(head)
      or not getbool("g__docxlike_note_installed_bool")
      or getbool("g__docxlike_cols_open_bool") or M.cell then return head end
  local incoming_notes = 0
  for incoming in traverse_id(INS, head) do incoming_notes = incoming_notes + 1 end
  if M.held_keep_note and (incoming_notes > 0 or not getbool("l__docxlike_format_keep_next_bool")) then
    head = flush_held_keep_note(head)
    incoming_notes = incoming_notes + 1
  end
  local full = tex.getdimen("textheight")
  local prior, prior_start, chain = body_kept_height()
  local prior_insertion = false
  if chain then
    for n in traverse(chain) do
      if n.id == INS then prior_insertion = true; break end
    end
  end
  local total, prefix = 0, 0
  for n in traverse(head) do
    if n.id == HLIST or n.id == VLIST or n.id == RULE then total = total + n.height + n.depth
    elseif n.id == GLUE then total = total + n.width
    elseif n.id == KERN then total = total + n.kern end
  end
  local oversized = tex.interlinepenalty >= 10000 and total > full
  local footnote_class = token.create("footins").mode
  local separator = tex.getskip(footnote_class).width
  local story_reserve = 0
  local page = tex.lists.page_head
  if type(page) == "number" then page = node.direct.tonode(page) end
  for ins in traverse_id(INS, page) do
    if ins.subtype == footnote_class then
      story_reserve = math.max(story_reserve, (node.getproperty(ins) or {}).docxlike_note_leading_amount or 0)
    end
  end
  local reference, seen_references = nil, 0
  local split_reference
  local n = head
  while n do
    local next_node = n.next
    if n.id == HLIST then reference = n; prefix = prefix + n.height + n.depth
    elseif n.id == GLUE then prefix = prefix + n.width
    elseif n.id == KERN then prefix = prefix + n.kern
    elseif n.id == INS and n.subtype == footnote_class and reference
        and not (node.getproperty(n) or {}).docxlike_note_coordinated then
      -- split notes at line-box bottoms, as for the body
      n.depth = 0
      local first
      for line in traverse_id(HLIST, n.list) do first = line; break end
      local leading = (node.getproperty(reference) or {}).docxlike_line_leading or 0
      local properties = node.getproperty(n) or {}
      properties.docxlike_note_coordinated = true
      if docxlike and docxlike.page then docxlike.page.note(n) end
      properties.docxlike_note_reference_leading = leading
      node.setproperty(n, properties)
      local oversized_note, note_paragraphs = relax_oversized_note_paragraphs(n, full - separator)
      local kept_note = false
      for _, paragraph in ipairs(note_paragraphs) do
        if paragraph.together then kept_note = true end
      end
      if (M.compat or 15) >= 15 or getbool("g__docxlike_note_bottom_bool") then
        if split_reference == reference then
          -- A longer-than-page note on this line must split. TeX holds the
          -- subsequent notes in order; their default LaTeX cost would also
          -- reject the break after the reference line and could ship a blank page.
          if n.cost == 20000 then n.cost = 0 end
        elseif not kept_note and not oversized_note and n.height > full - separator then
          split_reference = reference
        end
      end
      local oversized_first = oversized_note and note_paragraphs[1] and note_paragraphs[1].oversized
      local paragraph_story = #note_paragraphs > 1 and n.height > full - separator
      if paragraph_story then
        paragraph_story = false
        for _, paragraph in ipairs(note_paragraphs) do
          if paragraph.together then paragraph_story = true; break end
        end
      end
      local is_first = true
      for line in traverse_id(HLIST, n.list) do
        local lp = node.getproperty(line) or {}
        lp.docxlike_note_first_line = is_first
        lp.docxlike_note_paragraph_story = paragraph_story
        lp.docxlike_note_reference_leading = leading
        node.setproperty(line, lp)
        is_first = false
      end
      local minimum = first and first.height + first.depth or n.height
      local first_reference = (node.getproperty(reference) or {}).docxlike_para_first
      local impossible = prior > 0 and first_reference
        and prior + prefix + separator + minimum > full + 2
      local reserve = (M.compat or 15) >= 15 or prior > 0 and not impossible
      if reserve and leading > 0
          and getbool("g__docxlike_note_bottom_bool")
          and not properties.docxlike_note_body_leading then
        -- reserve the body's leading above the note, before the note material
        local glue = node.new(GLUE)
        glue.width = leading
        node.setproperty(glue, {docxlike_note_story_reserve = leading})
        properties.docxlike_note_leading_node = glue
        properties.docxlike_note_leading_amount = leading
        properties.docxlike_note_original_top = n.width
        n.list = node.insert_before(n.list, n.list, glue)
        n.height = n.height + leading
        if first then n.width = math.max(n.width, first.height) + leading end
        properties.docxlike_note_body_leading = true
        node.setproperty(n, properties)
      end
      if story_reserve > 0 and story_reserve == (properties.docxlike_note_leading_amount or 0) then
        remove_note_reserve(n)
      end
        -- if not even a new page fits the kept chain and its first note line, mode 15 delays the note
      if oversized_first and tex.pagetotal > 2 and (first_reference or
          seen_references > 0 and not (node.getproperty(reference) or {}).docxlike_para_together) then
        local fresh = node.new(PENALTY)
        fresh.penalty = -10000
        head = node.insert_before(head, first_reference and head or reference, fresh)
      end
      if (M.compat or 15) >= 15 and (oversized_first or next(M.deferred_notes) ~= nil) then
        head = node.remove(head, n)
        n.next, n.prev = nil, nil
        -- later notes do not overtake an earlier delayed one
        local entry = {insertion = n, ready = false, note_only = oversized_first or false}
        M.deferred_notes[#M.deferred_notes + 1] = entry
        local marker = node.new(WHATSIT, "late_lua")
        marker.data = function() entry.ready = true end
        reference.head = node.insert_before(reference.head, reference.head, marker)
      elseif (M.compat or 15) < 15 and impossible and not prior_insertion then
        -- older modes break before the reference instead of placing an overfull note fragment
        local penalty = node.new(PENALTY)
        penalty.penalty = -10000
        head = node.insert_before(head, reference, penalty)
        if chain and prior_start > 2 then
          local before = chain.prev
          if before then
            before.next = nil
            chain.prev = nil
            local page = tex.lists.page_head
            if type(page) == "number" then page = node.direct.tonode(page) end
            tex.lists.page_head = page
            tex.pagetotal, tex.pagedepth = prior_start, 0
            head = append_list(chain, head)
            local fresh = node.new(PENALTY)
            fresh.penalty = -10000
            head = node.insert_before(head, head, fresh)
          end
          chain = nil
        end
      elseif (M.compat or 15) >= 15 and (oversized or impossible) then
        head = node.remove(head, n)
        n.next, n.prev = nil, nil
        local entry = {insertion = n, ready = false}
        M.deferred_notes[#M.deferred_notes + 1] = entry
        local marker = node.new(WHATSIT, "late_lua")
        marker.data = function() entry.ready = true end
        reference.head = node.insert_before(reference.head, reference.head, marker)
      elseif (M.compat or 15) >= 15 and not oversized and not M.held_keep_note
          and incoming_notes == 1
          and getbool("g__docxlike_note_bottom_bool") and getbool("l__docxlike_format_keep_next_bool")
          and tex.interlinepenalty >= 10000 and first_reference and first
          and not (node.getproperty(first) or {}).docxlike_para_together
          and n.height > minimum + leading + 2 then
        local page = tex.lists.page_head
        if type(page) == "number" then page = node.direct.tonode(page) end
        local foreign = false
        for existing in traverse(page) do if existing.id == INS then foreign = true; break end end
        if not foreign then
          head = node.remove(head, n)
          n.next, n.prev = nil, nil
          M.held_keep_note = {insertion = n, minimum = minimum + (properties.docxlike_note_leading_amount or 0)}
        end
      end
      if n.prev or n == head then
        story_reserve = math.max(story_reserve, properties.docxlike_note_leading_amount or 0)
        if paragraph_story and not (node.getproperty(reference) or {}).docxlike_para_together then
          local following = next_node
          while following and following.id ~= HLIST do following = following.next end
          if following then
            local boundary = node.new(PENALTY)
            boundary.penalty = -10000
            head = node.insert_after(head, n, boundary)
          end
        end
      end
      seen_references = seen_references + 1
    end
    n = next_node
  end
  if seen_references > 0 and tex.interlinepenalty < 10000 then
    head = note_spacing.place_at_breaks(head, footnote_class)
    head = note_spacing.retreat(head, footnote_class)
  end
  return head
end
function M.release_deferred_notes()
  local pending, ready, note_only = {}, nil, false
  for _, entry in ipairs(M.deferred_notes) do
    if entry.ready then
      ready = append_list(ready, entry.insertion)
      note_only = note_only or entry.note_only == true
    else pending[#pending + 1] = entry end
  end
  M.deferred_notes = pending
  if ready then
    local head = tex.lists.contrib_head
    if type(head) == "number" then head = node.direct.tonode(head) end
    local first
    for line in traverse_id(HLIST, head) do
      if node.getproperty(line) then first = line; break end
    end
    -- several delayed notes reserve the body leading once
    local leading, first_insert = 0, nil
    for insertion in traverse_id(INS, ready) do
      first_insert = first_insert or insertion
      local p = node.getproperty(insertion) or {}
      local extra = p.docxlike_note_leading_amount or 0
      local glue = p.docxlike_note_leading_node
      leading = math.max(leading, extra)
      if glue then
        insertion.list = node.remove(insertion.list, glue)
        insertion.height = insertion.height - extra
        insertion.width = p.docxlike_note_original_top
        node.free(glue)
        p.docxlike_note_leading_node = nil
        node.setproperty(insertion, p)
      end
      if note_only and not first then
        p.docxlike_note_leading_amount = nil
        p.docxlike_note_reference_leading = 0
        node.setproperty(insertion, p)
      end
    end
    if note_only and not first then leading = 0 end
    if first_insert and leading > 0 then
      local glue = node.new(GLUE)
      glue.width = leading
      node.setproperty(glue, {docxlike_note_story_reserve = leading})
      first_insert.list = node.insert_before(first_insert.list, first_insert.list, glue)
      first_insert.height = first_insert.height + leading
      for line in traverse_id(HLIST, first_insert.list) do
        first_insert.width = math.max(first_insert.width, line.height) + leading
        break
      end
    end
    if first and (node.getproperty(first) or {}).docxlike_para_together then
      local height, n = 0, first
      while n do
        if n.id == HLIST or n.id == VLIST or n.id == RULE then height = height + n.height + n.depth
        elseif n.id == GLUE then height = height + n.width
        elseif n.id == KERN then height = height + n.kern end
        if (node.getproperty(n) or {}).docxlike_para_last then break end
        n = n.next
      end
      local reserved = tex.getskip(token.create("footins").mode).width
      for insertion in traverse_id(INS, ready) do reserved = reserved + insertion.height end
      if height + reserved > tex.getdimen("textheight") + 2 then
        -- give a note-only page real material so it can ship
        local empty = node.new(HLIST); empty.dir = tex.textdir
        local fill = node.new(GLUE)
        fill.stretch, fill.stretch_order = 65536, 1
        local penalty = node.new(PENALTY)
        penalty.penalty = -10000
        empty.next, fill.prev, fill.next, penalty.prev = fill, empty, penalty, fill
        ready = append_list(ready, empty)
      end
    end
    if note_only and not first then
      local empty = node.new(HLIST); empty.dir = tex.textdir
      local fill = node.new(GLUE)
      fill.stretch, fill.stretch_order = 65536, 1
      local penalty = node.new(PENALTY)
      penalty.penalty = -10000
      empty.next, fill.prev, fill.next, penalty.prev = fill, empty, penalty, fill
      ready = append_list(ready, empty)
    end
    tex.lists.contrib_head = append_list(ready, head)
  end
end
local function prepare_toc_tails(items,P)
  for _,it in ipairs(items) do
    if it.toc_tail then
      local page,leader
      for g in traverse(it.toc_tail.head) do
        if g.id==HLIST and node.get_attribute(g,toc_tail_attr)==2 then page=g end
        if g.id==GLUE and g.leader then leader=g end
      end
      if not page or not leader then
        tex.error('docxlike Word TOC tail has no page box or leader'); return
      end
      -- if the page number does not fit, the right tab may start a new line
      leader.width=0
      local pi,ind,sh,sd=tokenize(legacy_kern(page.head),false,P.nogrid)
      if #pi==0 then tex.error('docxlike Word TOC experiment requires a nonempty page number'); return end
      local pp={}
      for k,v in pairs(P) do pp[k]=v end
      pp.align,pp.justify,pp.toc='left',false,false
      natural(pi,pp)
      local width=width_of(pi,1,#pi)+ind
      -- A right-aligned page field is measured as a unit on Word's printer
      -- grid before the tab position is resolved. Keep the internal advances.
      if P.toc_tab then width=devround(width/10)*10 end
      local line={first=1,last=#pi,width=width,over=0,measure=width,capacity=width,
        shift=0,isfirst=true,islast=true,ragged=true}
      local box=render(pi,line,pp,sh,sd,ind,true,nil)
      page.head=box.head; box.head=nil
      page.width,page.height,page.depth=box.width,box.height,box.depth
      page.glue_set,page.glue_sign,page.glue_order=box.glue_set,box.glue_sign,box.glue_order
      node.free(box)
      it.w=leader.width+width
    end
  end
end

local function paragraph_penalty(index, count)
  local value=tex.interlinepenalty
  if index==1 then value=value+tex.clubpenalty end
  if index==count-1 then value=value+tex.widowpenalty end
  return value
end
-- Word 2013 checks a used optional-hyphen line together with the following
-- allocation at a page boundary, even when widow control is off. Older modes
-- do not make that check. Keep the line boxes and their paint unchanged.
-- In Word 2013 mode, check at page boundaries whether a line with a used optional hyphen and the following line fit; leave box dimensions and painted positions unchanged.
local function soft_hyphen_page_fit(head, ctx)
  if not head or (M.compat or 15) < 15 or not ctx or not ctx.exact or tex.pardir == "TRT"
      or tex.nest.ptr ~= 0
      or tex.interlinepenalty >= 10000 or tex.clubpenalty >= 10000 or tex.widowpenalty >= 10000
      or getbool("l_docxlike_format_in_header_bool")
      or getbool("g__docxlike_cols_open_bool")
      or getbool("l__docxlike_format_keep_next_bool") then return head end
  local boxes, has_soft = {}, false
  for n in traverse(head) do
    if n.id == INS or n.id == VLIST
        or (n.id == PENALTY and n.penalty >= 10000) then return head end
    if n.id == HLIST then
      local properties = node.getproperty(n) or {}
      if properties.docxlike_line_leading == nil then return head end
      boxes[#boxes + 1] = n
      has_soft = has_soft or properties.docxlike_soft_hyphen_line
    end
  end
  if not has_soft or #boxes < 2 then return head end
  local full = math.min(tex.vsize, tex.getdimen("textheight"))
  local goal = math.min(tex.pagegoal, full)
  if goal <= 0 then return head end
  local position = tex.pagetotal + tex.pagedepth
  local index = 0
  for n in traverse(head) do
    if n.id == GLUE then
      if position > 0 then position = position + n.width end
    elseif n.id == KERN then
      position = position + n.kern
    elseif n.id == HLIST then
      index = index + 1
      local span = n.height + n.depth
      if position + span > goal + 2 then position = 0 end
      local following = boxes[index + 1]
      if following and (node.getproperty(n) or {}).docxlike_soft_hyphen_line
          and position > 0 and position + span + following.height + following.depth > goal + 2 then
        local penalty = node.new(PENALTY)
        penalty.penalty = -10000
        head = node.insert_before(head, n, penalty)
        position = 0
      end
      position = position + span
    elseif n.id == RULE then
      position = position + n.height + n.depth
    elseif n.id == PENALTY and n.penalty <= -10000 then
      position = 0
    end
  end
  return head
end

function M.filter(head, is_display)
  if docxlike.run and docxlike.run.scale_on then head = docxlike.run.scale(head,true) end
  local toc=getbool('l__docxlike_toc_word_par_bool')==true
  local has_math = mark_math_objects(head)
  -- Native display capture is an internal box operation, not another Word
  -- paragraph. In particular it must not consume the outer after-display state.
  if getbool('l__docxlike_format_display_box_bool')==true then return skip('display-box') end
  local incoming = node.getproperty(head) or {}
  incoming.docxlike_incoming_leading = previous_body_leading()
  node.setproperty(head, incoming)
  local after_display = M.after_display
  M.after_display = false
  M.cell = getbool("l_docxlike_table_cell_bool") == true
  M.grid_on = getbool("g_docxlike_grid_bool") ~= false
  local ls, rs = tex.getskip("leftskip"), tex.getskip("rightskip")
  local align = align_of(ls, rs)
  local distributed=getbool('l__docxlike_format_distributed_bool')==true
  if distributed then align='distribute' end
  local wrapping = M.wrap_begin(is_display)
  local code_active = false
  if getbool("l__docxlike_code_overhang_bool") and M.code_attr then
    for g in node.traverse_id(GLYPH, head) do
      if (node.get_attribute(g, M.code_attr) or 0) > 0 then code_active = true; break end
    end
  end
  if M.attr and (node.get_attribute(head, M.attr) or 0) == 0 then
    if toc then tex.error('docxlike Word TOC cannot use a paragraph with Word layout disabled') end
    if wrapping then tex.error("docxlike wrapping cannot use a paragraph with Word layout disabled") end
    return skip("attr")
  end
  -- Unregistered non-justified paragraphs go to TeX. A Word TOC already owns
  -- its paragraph, including styles whose alignment is only inherited.
  if not toc and align ~= "justify" and not getbool("l_docxlike_linebreak_align_bool")
      and not (code_active and align == "left") then
    if wrapping then tex.error("docxlike wrapping requires a paragraph selection or a Word-owned paragraph style") end
    return to_tex(head, "skips")
  end
  local ok, cell = pcall(tex.getdimen, "g_docxlike_page_char_dim")
  local em = tex.sp("1em")
  -- a paragraph whose characters are all scaled alike (character scale) has a scaled em
  do
    local R = docxlike.run
    local sa = R and R.scale_attr
    if sa then
      local common, list
      local D = node.direct
      for g in D.traverse_id(GLYPH, D.todirect(head)) do
        local attributes = D.getattributelist(g)
        if not attributes or attributes ~= list then
          list = attributes
          local v = D.get_attribute(g, sa) or 100
          if common == nil then common = v elseif common ~= v then common = false; break end
        end
      end
      if common and common ~= 100 then em = math.floor(em * common / 100 + 0.5); M.par_scale = common / 100 else M.par_scale = 1 end
    end
  end
  -- without a character grid, our own left-aligned paragraphs are broken here too; the cell width is the size
  local nogrid = not ok or not cell or cell == 0
  if getbool('l__docxlike_linebreak_native_par_bool') then
    if toc then tex.error('docxlike Word TOC cannot use a native paragraph style') end
    if wrapping then tex.error('docxlike wrapping cannot use the native TeX paragraph backend') end
    if align == 'justify' then return skip('native') end
    return to_tex(head, nogrid and 'nocell' or 'skips')
  end
  if nogrid then
    if align == "left" and not code_active and not wrapping
        and not getbool('l__docxlike_format_owned_par_bool')
        and not getbool('l_docxlike_linebreak_align_bool') then return to_tex(head, "nocell") end
    cell = em
  end
  local wrap_pre
  do
    -- keep the pre-adjust material that para/begin may place before the indent box
    local g = head
    while g do
      local nxt = g.next
      if g.id == ADJUST and g.subtype == 1 then
        head = node.remove(head, g)
        local list = g.list; g.list = nil
        if list then wrap_pre = append_list(wrap_pre, list) end
        node.free(g)
      elseif g.id == GLYPH or (g.id == HLIST and g.subtype ~= 3) then break end
      g = nxt
    end
  end
  local cell0 = cell
  -- cell width = size + a fixed increment; other sizes change only the size part
  local ok2, body = pcall(tex.getdimen, "g_docxlike_body_size_dim")
  local inc, atbody = 0, true
  if ok2 and body and body > 0 and not nogrid then
    inc = cell - body
    atbody = math.abs(em - body) < 256
    cell = em + inc
  end
  head = legacy_kern(head)
  local bp = 65781.76
  -- each Latin glyph gets half the increment, at every size; spaces get 0.25bp
  trace("PARAMS em=%.4f body=%.4f chardim=%.4f cell=%.4f inc=%.4f", em / bp, (body or 0) / bp, (ok and cell0 or 0) / bp, cell / bp, inc / bp)
  -- paragraphs not snapping horizontally fill the whole text width
  local pre = "l_docxlike_format_par_"
  local hsnap = getbool(pre .. "snap_horizontal_bool")
  if hsnap == nil then hsnap = true end
  if nogrid then hsnap = false end
  -- CJK counts as two units, Latin as one: CJK gets increment + 2s; unbalanced, everything gets increment + s
  local A = latin_adds(inc, hsnap, nogrid)
  local balance, spacing, ari = A.balance, A.spacing, A.ari
  local grid_inc = hsnap and inc or 0
  local sp2 = balance and 2 * spacing or spacing
  cell = em + grid_inc + sp2
  local latin_add = A.latin
  -- useAltKinsokuLineBreakRules selects the older CJK rules in modes 11-14; mode 15 ignores it
  local break_compat = M.compat
  local alt_kinsoku = token.get_macro("g_docxlike_alt_kinsoku_tl")
  if break_compat < 15 and (alt_kinsoku == "true" or alt_kinsoku == "false") then
    break_compat = alt_kinsoku == "true" and 11 or (break_compat == 11 and 12 or break_compat)
  end
  local P = { cell = cell, em = em, bp = bp, excess = grid_inc + sp2, grid = hsnap,
              grid_extra = latin_add-spacing, char_grid_extra = grid_inc,
               latin_add = latin_add, spacing = spacing,
              half_space = (em + grid_inc) / 2 + sp2, cell0 = cell0, nogrid = nogrid,
              ari = ari,
              space_add = A.space,
              compat = break_compat, table_cell = M.cell,
               justify = align == "justify" or distributed, distributed=distributed,
               align = align, rtl = tex.pardir == "TRT", autospace = true, compress = true,
               section_end = break_compat < 15 and getbool("l_docxlike_par_section_end_bool") == true,
              no_expand_shift_return = M.no_expand_shift_return,
              cjk_compress = token.get_macro("g_docxlike_character_spacing_control_tl") ~= "do-not-compress",
              cjk_compress_given = getbool("g__docxlike_character_spacing_given_bool") == true,
              balance = balance,
              autospace_de = getbool("l_docxlike_format_autospace_de_bool") ~= false,
              autospace_dn = getbool("l_docxlike_format_autospace_dn_bool") ~= false,
               eps = 0.03 * bp }
  P.toc=toc
  P.code_overhang = code_active and (align == "justify" or align == "left")
  if wrapping then P.code_overhang = false end
  local shape = M.shape()
  P.balanced_fit = P.compat==14 and P.grid and P.balance and P.ari and P.align=='left'
    and not P.table_cell and not P.toc and P.spacing==0 and P.char_grid_extra>=0
  local tape, lines, strut_h, strut_d
  if not wrapping and not is_display and not code_active and token.get_macro('l__docxlike_field_story_tl') ~= 'footnote' then
    M.wordwrap_attr = M.wordwrap_attr or luatexbase.attributes['docxlike@wordwrap@attr']
    tape,lines,strut_h,strut_d = layout.open(head,P,shape)
  end
  local items, indent = nil, 0
  if not lines then items,indent,strut_h,strut_d = tokenize(head, code_active, nogrid, M.done_attr) end
  if items and #items == 0 then
    for rule in traverse_id(RULE, head) do
      if rule.width == 0 then
        local p = node.getproperty(rule) or {}
        p.docxlike_strut_only = true
        node.setproperty(rule, p)
      end
    end
    local previous = previous_body_line()
    local prior = previous and node.getproperty(previous) or {}
    if (M.compat or 15) < 15 and tex.nest.ptr == 0
        and prior.docxlike_keep_released and prior.docxlike_para_keep then
      for rule in traverse_id(RULE, head) do
        if rule.width == 0 then
          local p = node.getproperty(rule) or {}
          p.docxlike_incoming_keep_released = true
          node.setproperty(rule, p)
        end
      end
    end
    return true
  end
  if toc then
    if tex.pardir=='TRT' or wrapping then tex.error('docxlike Word TOC experiment requires an unwrapped LTR paragraph') end
    P.toc_origin=tex.getdimen('l__docxlike_toc_origin_dim')
    local edge=tex.hsize
    if P.ari and not nogrid and M.grid_on and cell0>0 then
      edge=math.floor(edge/cell0+1e-6)*cell0
    end
    edge=edge-tex.getdimen('l_docxlike_format_right_dim')
    if P.grid and align=='left' then
      P.toc_tab=tex.getdimen('l__docxlike_toc_tab_dim')
      P.toc_edge,P.toc_full=edge,tex.hsize
    end
    -- The legacy exception permits passing the margin only when the stop
    -- reaches it. Inset stops must still leave room inside the paragraph.
    P.toc_legacy_tail=break_compat~=15 and tex.getdimen('l__docxlike_toc_tab_dim')>=edge-P.eps
    prepare_toc_tails(items,P)
  end
  if P.code_overhang then P.code_right = code_right_limit() end
  trace("STEP cell=%.4f latin_add=%.4f half_space=%.4f", P.cell / bp, P.latin_add / bp, P.half_space / bp)
  trace("STEP snap=%s spacing=%.4f balance=%s", tostring(hsnap), spacing / bp, tostring(balance))
  if items then items = soft_split(items, P) end
  local snapchars = hsnap and getbool("g_docxlike_page_snap_chars_bool") and true or false
  if toc and snapchars then
    tex.error('docxlike Word TOC does not support text-snaps-to-character-grid')
  end
  local ctx = M.linectx(strut_h, strut_d)
  if ctx then ctx.no_math = not has_math end
  local paragraph_leading = ctx and not after_display and previous_body_leading() or 0
  local wrap_next
  shape, wrap_next = M.wrap_shape(shape, wrapping, strut_h + strut_d, indent)
  P.wrap_next = wrap_next
  if snapchars then lines = snap_decide(items, P, shape, indent)
  elseif not lines then lines = decide(items, P, shape, indent) end
  local pfa = luatexbase.attributes["docxlike@pfill@attr"]
  local pfill = pfa and node.get_attribute(head, pfa)
  local reflow
  if #lines > 1 and ctx and not pfill and not wrapping and not is_display and nogrid
      and (align == "left" or align == "justify") and not P.rtl and not P.code_overhang
      and token.get_macro("l__docxlike_field_story_tl") == "footnote" then
    local wide = tex.getdimen("l__docxlike_note_reflow_dim")
    if wide == 0 and (M.compat or 15) >= 15 and getbool("g__docxlike_note_bottom_bool")
        and getbool("g__docxlike_note_notice_absent_bool") and not getbool("g__docxlike_cols_open_bool") then
      -- A later continuous section may narrow a full-width continuation.
      for i = 1, #lines - 1 do
        if not lines[i].forced then wide = tex.hsize; break end
      end
    end
    if wide >= tex.hsize then
      reflow = note_reflow.capture(head, items, lines, P, ctx, shape, indent, strut_h, strut_d, wide)
    end
  end
  local newhead, tail = nil, nil
  local prevdepth = tex.prevdepth
  local previous_leading = 0
  after_display = after_display and prevdepth > -65536000
  local nl = #lines
  local nexthead = nil
  local wrap_rows = {}
  for li, line in ipairs(lines) do
    local box, moved, pre
    if snapchars then
      box, moved, nexthead, pre = snap_render(items, line, P, strut_h, strut_d, indent, li == 1, ctx)
    else
      box, moved, nexthead, pre = render(items, line, P, strut_h, strut_d, indent, li == 1, ctx, nexthead,tape)
    end
    if reflow then
      local properties = node.getproperty(box) or {}
      properties.docxlike_note_reflow, properties.docxlike_note_reflow_line = reflow, li
      if li == nl then properties.docxlike_note_reflow_last = reflow end
      node.setproperty(box, properties)
    end
    if line.soft_hyphen then
      local properties = node.getproperty(box) or {}
      properties.docxlike_soft_hyphen_line = true
      node.setproperty(box, properties)
    end
    if pfill then shade_line(box, pfill, wrapping and line.wrap_row == 1 or li == 1, ctx, line.measure, P) end
    if wrapping then
      local ri = line.wrap_row
      local row = wrap_rows[ri]
      if not row then row = {parts = {}, skip = line.wrap_skip}; wrap_rows[ri] = row end
      row.parts[#row.parts + 1] = box
      if pre then row.pre = append_list(row.pre, pre) end
      if moved then row.moved = append_list(row.moved, moved) end
    else
    if pre then
      if newhead == nil then newhead = pre else tail.next = pre; pre.prev = tail end
      tail = node.tail(pre)
    end
    if li > 1 then
      -- use subtype 0 glue between lines: luatexja recomputes subtypes 1 and 2 with baselineskip
      local g = node.new(GLUE); g.subtype = 0
      if ctx then
        -- Word stacks line boxes: baseline distance = previous depth + this ascent
        g.width = previous_leading
      else
        g.width = tex.baselineskip.width - prevdepth - box.height
        if g.width < tex.lineskiplimit then g.width = tex.lineskip.width end
      end
      tail.next = g; g.prev = tail; tail = g
    end
    if newhead == nil then newhead = box else tail.next = box; box.prev = tail end
    tail = box
    if moved then
      tail.next = moved; moved.prev = tail; tail = node.tail(moved)
    end
    if li < nl then
      local pen = paragraph_penalty(li,nl)
      if pen ~= 0 then
        local pn = node.new(PENALTY, 1); pn.penalty = pen
        tail.next = pn; pn.prev = tail; tail = pn
      end
    end
    prevdepth = box.depth
    previous_leading = (node.getproperty(box) or {}).docxlike_line_leading or 0
    end
  end
  if tape and tape.plan then layout.close(tape) end
  if wrapping then
    local function put(list)
      if not list then return end
      if not newhead then newhead = list else tail.next = list; list.prev = tail end
      tail = node.tail(list)
    end
    for ri, row in ipairs(wrap_rows) do
      local outer = node.new(HLIST); outer.dir = tex.textdir
      outer.width, outer.height, outer.depth = tex.hsize, 0, 0
      local descent_with_leading = 0
      local content, ct, x = nil, nil, 0
      local function insert(n)
        if not content then content = n else ct.next = n; n.prev = ct end
        ct = n
      end
      for _, box in ipairs(row.parts) do
        local kern = node.new(KERN); kern.kern = box.shift - x
        x = box.shift + box.width
        outer.height = math.max(outer.height, box.height)
        outer.depth = math.max(outer.depth, box.depth)
        descent_with_leading = math.max(descent_with_leading, box.depth + ((node.getproperty(box) or {}).docxlike_line_leading or 0))
        if not outer.attr then outer.attr = box.attr end
        box.shift = 0
        insert(kern); insert(box)
      end
      outer.head = content
      local leading = math.max(0, descent_with_leading - outer.depth)
      node.setproperty(outer, {docxlike_line_leading = leading})
      M.wrap_mark_line(outer, wrapping, ri, row.skip)
      put(row.pre)
      if ri > 1 then
        local glue = node.new(GLUE)
        glue.width = ctx and previous_leading or tex.baselineskip.width - prevdepth - outer.height
        if not ctx and glue.width < tex.lineskiplimit then glue.width = tex.lineskip.width end
        put(glue)
      end
      if row.skip > 0 then local kern = node.new(KERN); kern.kern = row.skip; put(kern) end
      put(outer); put(row.moved)
      if ri < #wrap_rows then
        local penalty = paragraph_penalty(ri,#wrap_rows)
        if penalty ~= 0 then local pn = node.new(PENALTY, 1); pn.penalty = penalty; put(pn) end
      end
      prevdepth = outer.depth
      previous_leading = leading
    end
  end
  -- after a display formula the first line gets TeX's baseline glue, since the formula box was sized for it
  if after_display and newhead then
    local g = node.new(GLUE); g.subtype = 0
    g.width = tex.baselineskip.width - tex.prevdepth - newhead.height
    local lead = tex.getdimen("l__docxlike_line_lead_dim")
    if ctx and lead > 0 then g.width = math.max(g.width, lead)
    elseif g.width < tex.lineskiplimit then g.width = tex.lineskip.width end
    g.next = newhead; newhead.prev = g; newhead = g
  end
  -- When a display formula interrupts the paragraph, set \prevdepth to the last line's depth so TeX spaces the
  -- formula box. Otherwise leave it alone.
  if is_display then tex.nest.top.prevdepth = prevdepth end
  if wrap_pre then newhead = append_list(wrap_pre, newhead) end
  if ctx then newhead = paragraph_boundary(newhead, paragraph_leading) end
  tag_paragraph(newhead)
  if not wrapping and not is_display then newhead = soft_hyphen_page_fit(newhead, ctx) end
  newhead = coordinate_notes(newhead)
  newhead = M.relax_oversized_keep_lines(newhead, true)
  M.retain_fitting_legacy_keep_next(newhead, true)
  newhead = legacy_relaxed_blank(newhead)
  if wrapping and wrapping.must_break then
    local penalty = node.new(PENALTY); penalty.penalty = -10000
    newhead = node.insert_before(newhead, newhead, penalty)
  end
  return newhead
end

-- Text marked with the header and footer spacing (docxlike@kanjiskip@attr) is off the grid: remove the Latin
-- letter-spacing kerns and the increment added to spaces.
local function fix_skips(head)
  if not M.ks_attr then return end
  local D = node.direct
  for dn,id,subtype in D.traverse(D.todirect(head)) do
    if id == GLUE or id == KERN then
    local g = D.tonode(dn)
    if id == KERN and (subtype or g.subtype) == 0 then
      -- headers and footers are off the grid: remove the Latin letter-spacing kerns
      local p, q = g.prev, g.next
      if (p and p.id == GLYPH and node.get_attribute(p, M.ks_attr))
        or (q and q.id == GLYPH and node.get_attribute(q, M.ks_attr)) then g.kern = 0 end
    elseif id == GLUE and ((subtype or g.subtype) == 0 or (subtype or g.subtype) == 13 or (subtype or g.subtype) == 14)
        and g.next and g.next.id == GLYPH and node.get_attribute(g.next, M.ks_attr) then
      local f = font.getfont(g.next.font)
      local kc = f and f.properties and f.properties.kerncharacters
      if kc and kc ~= "max" and f.parameters and f.parameters.quad and g.width > 0 then
        g.width = g.width - kc * f.parameters.quad
      end
    end
    end
  end
end

-- Header and footer lines without CJK use Times' height.
function M.box_has_cjk(n)
  local b = tex.box[n]
  local function walk(list)
    for g in traverse(list) do
      if g.id == GLYPH then
        if is_cjk_font(g.font) then return true end
      elseif g.id == HLIST or g.id == VLIST then
        if walk(g.list) then return true end
      end
    end
    return false
  end
  return b and walk(b.list) or false
end
function M.box_cjk_flag(n)
  return M.box_has_cjk(n) and 1 or 0
end

-- picture lines in paragraphs handed back to TeX get the same height rules, with zero glue between lines
local function pin_image(head)
  local sh, sd = 0, 0
  for line in traverse_id(HLIST, head) do
    for r in traverse_id(RULE, line.list) do
      if r.width == 0 and r.subtype == 0 then
        if r.height > sh then sh = r.height end
        if r.depth > sd then sd = r.depth end
      end
    end
  end
  local ctx = M.linectx(sh, sd)
  if not ctx then
    -- paragraphs in floats have no recorded natural height: compute it from the current font
    local exact = getbool("l_docxlike_format_strut_exact_bool")
    local snap = getbool("l_docxlike_format_line_snap_bool")
    if exact == nil or snap == nil then return true end
    local ok, pitch = pcall(tex.getdimen, "g_docxlike_page_lead_dim")
    if not ok or not pitch then pitch = 0 end
    local f = font.getfont(font.current())
    local size = (f and f.size) or tex.sp("12bp")
    local nat_cjk = getfactor("l__docxlike_format_strut_natural_tl") or 1.296875
    local nat_latin = getfactor("l_docxlike_format_natural_latin_tl") or 1.1499
    local natpara = nat_cjk * size
    local bls = tex.baselineskip.width
    local k = bls / natpara
    if k < 1 then k = 1 end
    ctx = { exact = exact, snap = snap, pitch = pitch, natpara = natpara,
            nat_cjk = nat_cjk, nat_latin = nat_latin, k = k, bls = bls }
  end
  if ctx.exact then return true end
  local changed = {}  -- by node number: every access to a node gives a new object
  local number = node.direct.todirect
  local owned = getbool('l__docxlike_format_owned_par_bool')
  for n in traverse(head) do
    if n.id == HLIST and n.subtype == 1 then
      local ih, id = image_hd(n.list)
      if owned then
        linebox(n, ctx, sh, sd)
        changed[number(n)] = true
      elseif ih > 0 then
        if ctx.snap and ctx.pitch > 0 then
          n.height, n.depth = image_line(ih, id, ctx.pitch)
        else
          n.height, n.depth = image_line_free(ih, id, ctx)
        end
        changed[number(n)] = true
      end
    end
  end
  if next(changed) == nil then return true end
  -- TeX computed the glue between lines from the old sizes. Material that it moved out of a line, such as a
  -- mark, has no reliable prev field. Glue of \vadjust stays.
  local previous
  for n in traverse(head) do
    if n.id == HLIST and n.subtype == 1 then
      previous = n
    elseif n.id == GLUE and (n.subtype == 1 or n.subtype == 2)
        and ((previous and changed[number(previous)]) or (n.next and changed[number(n.next)])) then
      n.width = previous and ((node.getproperty(previous) or {}).docxlike_line_leading or 0) or 0
      if owned then n.subtype = 0 end
    end
  end
  return true
end

-- In paragraphs handed back to TeX, exact-height lines are pinned to the strut height: TeX would let tall
-- content push the line down, Word does not.
local function pin_exact(head)
  if not getbool("l_docxlike_format_strut_exact_bool") then return pin_image(head) end
  local sh, sd = 0, 0
  for line in traverse_id(HLIST, head) do
    for r in traverse_id(RULE, line.list) do
      if r.width == 0 and r.subtype == 0 then
        if r.height > sh then sh = r.height end
        if r.depth > sd then sd = r.depth end
      end
    end
  end
  if sh == 0 and sd == 0 then return true end
  local bls = tex.baselineskip.width
  local prev = nil
  for n in traverse(head) do
    if n.id == HLIST and n.subtype == 1 then
      local th, td = native_table_hd(n.list)
      n.height, n.depth = math.max(sh, th), math.max(sd, td)
      prev = n
    elseif n.id == GLUE and (n.subtype == 1 or n.subtype == 2) and prev
        and n.next and n.next.id == HLIST then
      local th, td = native_table_hd(n.next.list)
      local next_height = math.max(sh, th)
      local gap = bls - prev.depth - next_height
      local ph, pd = native_table_hd(prev.list)
      n.width = (th > 0 or td > 0 or ph > 0 or pd > 0) and math.max(0, gap) or gap
    end
  end
  return true
end

-- table rows: cells marked docxlike@mcell@attr (m columns) are centred in the row height, like vAlign="center"
local UNSET = node.id("unset")
local function mcell_center(head)
  local a = M.mcell_attr
  if not a then return end
  local found = false
  local H, D = 0, 0
  for n in node.traverse_id(UNSET, head) do
    if n.height > H then H = n.height end
    if n.depth > D then D = n.depth end
    for m in node.traverse_id(HLIST, n.head) do
      if node.get_attribute(m, a) == 1 then found = true end
    end
  end
  if not found then return end
  for n in node.traverse_id(UNSET, head) do
    for m in node.traverse_id(HLIST, n.head) do
      if node.get_attribute(m, a) == 1 then
        m.shift = (D - H) / 2 - (m.depth - m.height) / 2
      end
    end
  end
end

-- table rows: a p cell (a vtop opened by a kern marked docxlike@ptop@attr) starts at the row's top, as Word sets
-- every cell; the row's top is where the highest cell would reach with array's shared first baseline
local function cell_top(head)
  local a = M.ptop_attr
  if not a then return end
  local cells, H = {}, 0
  for n in node.traverse_id(UNSET, head) do
    local own = 0
    for m in node.traverse(n.head) do
      local first = m.id == VLIST and m.head
      if first and first.id == KERN and node.get_attribute(first, a) == 1 and m.height == 0 then
        local nx = first.next
        while nx and (nx.id == WHATSIT or nx.id == PENALTY) do nx = nx.next end
        local top = nx and (nx.id == HLIST or nx.id == VLIST or nx.id == RULE) and nx.height or 0
        if top > H then H = top end
        cells[#cells + 1] = { n, m }
      elseif m.id == HLIST or m.id == VLIST or m.id == RULE then
        if m.height - (m.shift or 0) > own then own = m.height - (m.shift or 0) end
      end
    end
    if own > H then H = own end
  end
  for _, c in ipairs(cells) do
    local n, m = c[1], c[2]
    m.shift = -H
    if H > n.height then n.height = H end
    local d = 0
    for x in node.traverse(n.head) do
      if x.id == HLIST or x.id == VLIST or x.id == RULE then
        local xd = x.depth + (x.shift or 0)
        if xd > d then d = xd end
      end
    end
    n.depth = d
  end
end

-- italic correction removes and restores a space; keep it a space
local font_spaces = {}
function M.save_font_space()
  local g = tex.nest.top.tail
  local balanced = g and g.id==GLUE and M.balanced_space_attr
    and node.get_attribute(g,M.balanced_space_attr)==1
  font_spaces[#font_spaces + 1] = g and g.id == GLUE
    and (g.subtype == 13 or g.subtype == 14 or balanced)
    and { subtype = g.subtype, balanced=balanced,
          font = M.spacefont_attr and node.get_attribute(g, M.spacefont_attr) } or false
end
function M.restore_font_space()
  local saved = table.remove(font_spaces)
  local g = tex.nest.top.tail
  if saved and g and g.id == GLUE and g.subtype == 0 then
    g.subtype = saved.subtype
    if saved.balanced then node.set_attribute(g,M.balanced_space_attr,1) end
    if saved.font then node.set_attribute(g, M.spacefont_attr, saved.font) end
  end
end

-- turn explicit zero-width spaces into break points before shaping, or the font replaces them
local cluster_serial = 0
-- Unicode grapheme rules leave some spacing vowels and tone marks of Myanmar outside
-- the cluster. Word never starts a line with them.
-- Cluster members: test/engines/logs/myanmar-cluster.lvt
local myanmar_mark = {}
for _,range in ipairs({{0x102B,0x102C},{0x1038,0x1038},{0x1062,0x1064},{0x1067,0x106D},{0x1083,0x1083},
    {0x1087,0x108C},{0x108F,0x108F},{0x109A,0x109C},{0xAA7B,0xAA7B},{0xAA7D,0xAA7D}}) do
  for c = range[1],range[2] do myanmar_mark[c] = true end
end
-- The grapheme state machine has no memory beyond its state name.
local cluster_steps = {}
local function cluster_step(c, state)
  local steps = cluster_steps[state or 'START']
  if not steps then steps = {}; cluster_steps[state or 'START'] = steps end
  local step = steps[c]
  if not step then
    local fresh, following = M.graphemes.read_codepoint(c, state)
    if state and myanmar_mark[c] then fresh = false end
    step = {fresh, following}; steps[c] = step
  end
  return step[1], step[2]
end
-- Attributes tie the members of a cluster together through shaping. A lone Han
-- character, kana or full-width sign stays one glyph, so it needs none; writing
-- them would give every character its own attribute list.
local lone_char = setmetatable({}, {__index = function(t, c)
  local v = (c >= 0x4E00 and c <= 0x9FFF) or (c >= 0x3400 and c <= 0x4DBF) or (c >= 0x3001 and c <= 0x3029)
    or (c >= 0x3041 and c <= 0x3096) or (c >= 0x30A1 and c <= 0x30FF) or (c >= 0xFF01 and c <= 0xFF60)
  t[c] = v; return v end})
-- A Latin singleton needs an identity only if shaping can expand it to
-- multiple glyphs. A following combining mark still tags both members.
local simple_latin = setmetatable({}, {__index = function(t, fid)
  local f = font.getfont(fid)
  local resources = f and f.shared and f.shared.rawdata and f.shared.rawdata.resources
  local simple = not (f and f.hb) and resources and resources.sequences ~= nil or false
  if simple then
    for _,lookup in ipairs(resources.sequences) do
      if lookup.type == 'gsub_multiple' or lookup.type == 'gsub_context' or lookup.type == 'gsub_contextchain' then
        simple = false; break
      end
    end
  end
  t[fid] = simple
  return simple
end})
local function explicit_breaks(head)
  local D = node.direct
  local getnext, getid, getchar, get_attribute = D.getnext, D.getid, D.getchar, D.get_attribute
  local set_attribute, getproperty, tonode = D.set_attribute, D.getproperty, D.tonode
  local cluster_attr, cluster_start_attr = M.cluster_attr, M.cluster_start_attr
  local state, id, start, text, has_cf
  local lone
  local function finish()
    lone = nil
    if has_cf and id then cluster_cf_text[id] = text end
  end
  local function reset()
    finish(); state,id,start,text,has_cf=nil,nil,nil,nil,false
  end
  local n = D.todirect(head)
  while n do
    local nxt, kind = getnext(n), getid(n)
    local c = kind == GLYPH and getchar(n)
    local g = (c == 0x200B or c == 0x00AD) and tonode(n)
    if c == 0x200B and M.attr and (node.get_attribute(g,M.attr) or 0) ~= 0 then
      local p = node.new(PENALTY); p.penalty = 0; p.attr = g.attr
      head = node.insert_before(head,g,p)
      head = node.remove(head,g); node.free(g)
      reset()
    elseif c == 0x00AD and M.attr and (node.get_attribute(g,M.attr) or 0) ~= 0 then
      local hyphen = node.copy(g); hyphen.char = 45
      local disc = node.new(DISC)
      disc.subtype = 0; disc.attr = g.attr; disc.pre = hyphen
      node.setproperty(disc,{docxlike_soft_hyphen=true})
      node.set_attribute(disc,M.soft_hyphen_attr,1)
      node.set_attribute(hyphen,M.soft_hyphen_attr,1)
      disc.penalty = tex.exhyphenpenalty
      head = node.insert_before(head,g,disc)
      head = node.remove(head,g); node.free(g)
      reset()
    else
      if not c then
        local props = getproperty(n)
        c = props and props.zwnj and 0x200C
      end
      if get_attribute(n,cluster_attr) then
        reset()
      elseif c and c >= 0 and c <= 0x10FFFF then
        local fresh
        fresh,state = cluster_step(c,state)
        if fresh or not id then
          finish(); cluster_serial=cluster_serial+1; id,start,text,has_cf=cluster_serial,c,nil,false
          if c == 0x200C or c == 0x200D then text,has_cf=utf8.char(c),true end
          if lone_char[c] or c >= 32 and c <= 126 and simple_latin[D.getfont(n)] then lone = n end
        else
          if lone then
            set_attribute(lone,cluster_attr,id)
            set_attribute(lone,cluster_start_attr,start)
            lone = nil
          end
          -- Only joiner clusters need their source string for PDF ActualText.
          -- Keep singleton clusters as a codepoint until another member arrives.
          text = (text or utf8.char(start)) .. utf8.char(c)
          has_cf = has_cf or c == 0x200C or c == 0x200D
        end
        if not lone then
          set_attribute(n,cluster_attr,id)
          set_attribute(n,cluster_start_attr,start)
        end
      else
        reset()
      end
    end
    n = nxt
  end
  finish()
  return head
end

-- Install the callbacks. attr marks paragraphs to break here; ks and xks hold the CJK gap widths.
-- keepLines only forbids page breaks when the paragraph fits on a page; taller paragraphs lose that penalty.
function M.relax_oversized_keep_lines(head, word_lines)
  local keep = tex.interlinepenalty
  if keep < 10000 or tex.nest.ptr > 1 then return head end
  local full = tex.getdimen("textheight")
  if not full or full <= 0 then return head end
  local total, count = 0, 0
  for n in traverse(head) do
    if n.id == HLIST or n.id == VLIST or n.id == RULE then
      total = total + n.height + n.depth
      if n.id == HLIST and (word_lines or n.subtype == 1) then count = count + 1 end
    elseif n.id == GLUE then total = total + n.width
    elseif n.id == KERN then total = total + n.kern end
  end
  if count < 2 or total <= full then return head end
  -- an oversized keepLines paragraph is retried on an empty page first, in the body only
  local retried = (node.getproperty(head) or {}).docxlike_keep_retry
  if not retried and tex.nest.ptr == 0 and tex.pagetotal > 0
      and getbool("l__docxlike_format_owned_par_bool")
      and not getbool("g__docxlike_cols_open_bool") then
    local penalty = node.new(PENALTY)
    penalty.penalty = -10000
    node.setproperty(penalty, {docxlike_keep_retry = true})
    head = node.insert_before(head, head, penalty)
  end
  for n in traverse_id(PENALTY, head) do
    local properties = node.getproperty(n)
    if n.subtype == 1 and n.penalty >= keep
        and not (properties and properties.docxlike_keep_released) then
      n.penalty = n.penalty - keep
      properties = properties or {}
      properties.docxlike_keep_released = true
      node.setproperty(n, properties)
    end
  end
  for line in traverse_id(HLIST, head) do
    local properties = node.getproperty(line) or {}
    if properties.docxlike_para_last then
      properties.docxlike_keep_released = true
      node.setproperty(line, properties)
    end
  end
  return head
end
-- Older modes move the previous paragraph back when the next one does not fit after it.
function M.retain_fitting_legacy_keep_next(head, word_lines)
  if (M.compat or 15) >= 15 or tex.nest.ptr > 1 or tex.interlinepenalty >= 10000
      or not getbool("l__docxlike_format_owned_par_bool")
      or not getbool("l__docxlike_format_keep_next_bool")
      or getbool("g__docxlike_cols_open_bool") then return true end
  local total, lines = 0, {}
  for n in traverse(head) do
    if n.id == HLIST or n.id == VLIST or n.id == RULE then
      total = total + n.height + n.depth
      if n.id == HLIST and (word_lines or n.subtype == 1) then lines[#lines + 1] = n end
    elseif n.id == GLUE then total = total + n.width
    elseif n.id == KERN then total = total + n.kern end
  end
  if #lines < 2 then return true end
  local full = tex.getdimen("textheight")
  local goal = tex.pagegoal
  if goal > full * 2 then goal = full end
  local room = goal - tex.pagetotal - tex.pagedepth
  if total > room + 1 then return true end
  for i = 1, #lines - 1 do
    local p, found = lines[i].next, nil
    while p and p ~= lines[i + 1] do
      if p.id == PENALTY and p.subtype == 1 then found = p; break end
      p = p.next
    end
    if found then
      if found.penalty >= 0 then found.penalty = math.max(found.penalty, 10000) end
    else
      local penalty = node.new(PENALTY, 1); penalty.penalty = 10000
      head = node.insert_after(head, lines[i], penalty)
    end
  end
  return true
end
-- Job-local Word-host observations supply data, not executable input or an
-- additional runtime module. Without such data the existing TeX candidates
-- remain available, while requests describe the words needed for a Word pass.
-- Word host hyphenation candidates live in a job-local cache file; without it, keep existing candidates and write word requests.
local word_hyphenation={entries={},queries={},hits=0,installed=false}
function word_hyphenation.key(tag,mode,word)
  return string.lower(tag)..'/'..mode..'/'..word
end
function word_hyphenation.load()
  local path=tex.jobname..'.docxlike-hyphenation.json'
  local file=io.open(path,'rb')
  if not file then return end
  local raw=file:read('*a');file:close()
  local json=utilities and utilities.json
  assert(json,'docxlike: JSON support unavailable for Word hyphenation data')
  local data=json.tolua(raw)
  assert(type(data)=='table' and data.kind=='docxlike-word-host-hyphenation-v1'
    and type(data.office_version)=='string' and type(data.entries)=='table'
    and type(data.source_manifest_sha256)=='string' and #data.source_manifest_sha256==64
    and type(data.source_export_sha256)=='string' and #data.source_export_sha256==64,
    'docxlike: invalid Word-host hyphenation data')
  for _,entry in ipairs(data.entries) do
    assert(type(entry.tag)=='string' and type(entry.word)=='string' and type(entry.mode)=='number'
      and type(entry.points)=='table','docxlike: invalid Word-host hyphenation entry')
    assert(entry.mode==11 or entry.mode==12 or entry.mode==14 or entry.mode==15,
      'docxlike: invalid Word-host compatibility mode')
    local length=utf8.len(entry.word)
    assert(length and length>=2,'docxlike: invalid Word-host word encoding')
    local last=0
    for _,cut in ipairs(entry.points) do
      assert(type(cut)=='number' and cut%1==0 and cut>last and cut<length,
        'docxlike: invalid Word-host hyphenation point')
      last=cut
    end
    local key=word_hyphenation.key(entry.tag,entry.mode,entry.word)
    assert(not word_hyphenation.entries[key],'docxlike: duplicate Word-host hyphenation entry')
    word_hyphenation.entries[key]=entry
  end
  word_hyphenation.source=data.office_version
end
function word_hyphenation.active()
  return getbool('g_docxlike_format_hyphen_bool')
    and getbool('g_docxlike_word_layout_bool') and getbool('g__docxlike_lua_fidelity_bool')
    and not getbool('l__docxlike_linebreak_native_par_bool')
    and not getbool('l_docxlike_format_in_header_bool') and tex.nest.ptr<=1
end
function word_hyphenation.letter(c)
  return c and ((c>=65 and c<=90) or (c>=97 and c<=122)
    or (c>=0xC0 and c<=0x2AF and c~=0xD7 and c~=0xF7))
end
function word_hyphenation.tag(g)
  if not M.attr or (node.get_attribute(g,M.attr) or 0)==0
      or (M.code_attr and (node.get_attribute(g,M.code_attr) or 0)>0) then return nil end
  local id=M.language_attr and node.get_attribute(g,M.language_attr)
  local profile=id and (docxlike.language_profiles or {})[id]
  return profile and profile.tag
end
function word_hyphenation.collect(head)
  if not word_hyphenation.active() then return end
  local glyphs,text,tag={}, {},nil
  local inside_math=false
  local function finish()
    if #glyphs>=2 then
      local word=table.concat(text)
      local key=word_hyphenation.key(tag,M.compat,word)
      local entry=word_hyphenation.entries[key]
      word_hyphenation.queries[key]={tag=string.lower(tag),mode=M.compat,word=word,available=entry~=nil}
      if entry then
        word_hyphenation.hits=word_hyphenation.hits+1
        for _,g in ipairs(glyphs) do
          local properties=node.getproperty(g) or {}
          properties.docxlike_word_host_entry=entry
          node.setproperty(g,properties)
          g.lang=word_hyphenation.empty_language:id()
        end
      end
    end
    glyphs,text,tag={}, {},nil
  end
  local D=node.direct
  for n,id in D.traverse(D.todirect(head)) do
    if id==MATH then
      finish();inside_math=D.getsubtype(n)==0
    else
      local c=id==GLYPH and not inside_math and D.getchar(n)
      local g=c and word_hyphenation.letter(c) and D.tonode(n)
      local language=g and word_hyphenation.tag(g)
      if language then
        if tag and tag~=language then finish() end
        tag=language;glyphs[#glyphs+1]=g;text[#text+1]=utf8.char(c)
      elseif id~=KERN and #glyphs>0 then finish() end
    end
  end
  finish()
end
function word_hyphenation.insert(head)
  if word_hyphenation.hits==0 or not word_hyphenation.active() then return head end
  local glyphs,entry={},nil
  local function finish()
    if entry then
      for _,cut in ipairs(entry.points) do
        local g=glyphs[cut]
        if g and glyphs[cut+1] then
          local hyphen=node.new(GLYPH)
          hyphen.font,hyphen.char,hyphen.attr,hyphen.lang=g.font,45,g.attr,g.lang
          local disc=node.new(DISC,2)
          disc.attr,disc.pre,disc.penalty=g.attr,hyphen,tex.hyphenpenalty
          node.setproperty(disc,{docxlike_word_host_auto=true})
          head=node.insert_after(head,g,disc)
        end
      end
      for _,g in ipairs(glyphs) do
        local properties=node.getproperty(g)
        if properties then properties.docxlike_word_host_entry=nil end
      end
    end
    glyphs,entry={},nil
  end
  local g=head
  while g do
    local following=g.next
    local found=g.id==GLYPH and (node.getproperty(g) or {}).docxlike_word_host_entry
    if found then
      if entry and entry~=found then finish() end
      entry=found;glyphs[#glyphs+1]=g
    elseif g.id~=KERN then finish() end
    g=following
  end
  finish()
  return head
end
-- LuaTeX leaves hyphenation, and the break after a hyphen in the text, to the
-- functions in this callback once there are any. luatexja and babel call
-- lang.hyphenate in theirs. When Word line breaking does not hyphenate, only text
-- with a hyphen needs the call, in a language without patterns: a hyphenation point
-- that is never used would still split ligatures and move the glyphs after it.
function word_hyphenation.tex(head)
  local done=luatexbase.in_callback('hyphenate','ltj.hyphenate')
    or luatexbase.in_callback('hyphenate','Babel.hyphenate')
  local automatic=getbool('g_docxlike_format_hyphen_bool')
  local word=getbool('g_docxlike_word_layout_bool') and getbool('g__docxlike_lua_fidelity_bool')
    and not getbool('l__docxlike_linebreak_native_par_bool')
  if done and not (automatic and word) then return end
  if word and not automatic then
    local D=node.direct
    local first,found=D.todirect(head),false
    for g,c in D.traverse_char(first) do
      if c==tex.exhyphenchar then found=true;break end
    end
    if not found then return end
    local empty=word_hyphenation.empty_language:id()
    for g in node.traverse_id(GLYPH,head) do g.lang=empty end
  end
  if not done then lang.hyphenate(head) end
  if word and automatic then word_hyphenation.compounds(head) end
end
-- Word also hyphenates the words on both sides of a hyphen; LuaTeX leaves them whole.
-- Each is taken out of the list and hyphenated by itself. The first node of the list
-- stays in place.
function word_hyphenation.compounds(head)
  local function part(first,last)
    local before,after=first.prev,last.next
    if not before or first==last then return end
    before.next,first.prev,last.next=nil,nil,nil
    if after then after.prev=nil end
    lang.hyphenate(first)
    last=node.tail(first)
    before.next,first.prev=first,before
    last.next=after
    if after then after.prev=last end
  end
  local hyphens={}
  for d in node.traverse_id(DISC,head) do
    if d.subtype==2 then hyphens[#hyphens+1]=d end
  end
  for _,d in ipairs(hyphens) do
    local first,last=d.prev,d.prev
    if last and last.id==GLYPH then
      while first.prev and first.prev.id==GLYPH do first=first.prev end
      -- a disc before it: the part was done as the one after the hyphen before
      if not (first.prev and first.prev.id==DISC) then part(first,last) end
    end
    first,last=d.next,d.next
    if first and first.id==GLYPH then
      while last.next and last.next.id==GLYPH do last=last.next end
      if not (last.next and last.next.id==DISC and last.next.subtype~=2) then part(first,last) end
    end
  end
end
function word_hyphenation.flush()
  if not next(word_hyphenation.queries) and not word_hyphenation.source then
    local old=io.open(tex.jobname..'.docxlike-hyphenation-requests.json','rb')
    if not old then return end
    old:close()
  end
  local queries,missing={},0
  for _,query in pairs(word_hyphenation.queries) do
    queries[#queries+1]=query
    if not query.available then missing=missing+1 end
  end
  table.sort(queries,function(a,b)return word_hyphenation.key(a.tag,a.mode,a.word)<word_hyphenation.key(b.tag,b.mode,b.word)end)
  local data={kind='docxlike-word-hyphenation-requests-v1',job=tex.jobname,queries=queries,
    office_version=word_hyphenation.source or false,cache_hits=word_hyphenation.hits,missing_queries=missing}
  local file=assert(io.open(tex.jobname..'.docxlike-hyphenation-requests.json','wb'))
  file:write(utilities.json.tostring(data));file:close()
  texio.write_nl('DOCXLIKE-WORD-HYPHENATION queries='..#queries..' missing='..missing..' hits='..word_hyphenation.hits)
end
function word_hyphenation.install()
  if word_hyphenation.installed then return end
  word_hyphenation.installed=true
  word_hyphenation.empty_language=word_hyphenation.empty_language or lang.new()
  if not word_hyphenation.loaded then
    word_hyphenation.load()
    word_hyphenation.loaded=true
  end
  luatexbase.add_to_callback('hyphenate',word_hyphenation.collect,'docxlike.word-hyphenation-language')
  luatexbase.declare_callback_rule('hyphenate','docxlike.word-hyphenation-language','before','ltj.hyphenate')
  luatexbase.add_to_callback('hyphenate',word_hyphenation.tex,'docxlike.tex-hyphenation')
  luatexbase.declare_callback_rule('hyphenate','docxlike.tex-hyphenation','after','docxlike.word-hyphenation-language')
  luatexbase.declare_callback_rule('hyphenate','docxlike.tex-hyphenation','after','ltj.hyphenate')
  luatexbase.declare_callback_rule('hyphenate','docxlike.tex-hyphenation','after','Babel.hyphenate')
  luatexbase.add_to_callback('pre_shaping_filter',word_hyphenation.insert,'docxlike.word-hyphenation')
  luatexbase.declare_callback_rule('pre_shaping_filter','docxlike.word-hyphenation','before','docxlike.explicit-breaks')
  luatexbase.add_to_callback('finish_pdffile',word_hyphenation.flush,'docxlike.word-hyphenation-data')
end

function M.install(attr, ks, xks, kern, code)
  M.wrap_init()
  M.attr = attr
  M.graphemes = M.graphemes or require('lua-uni-graphemes')
  M.cluster_attr = M.cluster_attr or luatexbase.new_attribute("docxlike@cluster@attr")
  M.cluster_start_attr = M.cluster_start_attr or luatexbase.new_attribute("docxlike@clusterstart@attr")
  M.soft_hyphen_attr = M.soft_hyphen_attr or luatexbase.new_attribute("docxlike@softhyphen@attr")
  M.kern_attr = kern
  M.ks_attr, M.xks_attr = ks, xks
  M.code_attr = code
  M.spacefont_attr = luatexbase.attributes["docxlike@spacefont@attr"]
  M.balanced_space_attr = luatexbase.attributes["docxlike@balancedspace@attr"]
  M.language_attr = luatexbase.attributes["docxlike@language@attr"]
  M.cell_attr = luatexbase.attributes["docxlike@cell@attr"]
  M.table_attr = luatexbase.attributes["docxlike@table@attr"]
  M.picture_attr = luatexbase.attributes["docxlike@picture@attr"]
  M.done_attr = luatexbase.attributes["docxlike@grid@attr"]
  M.nosnap_attr = luatexbase.attributes["docxlike@nosnap@attr"]
  install_native_boundary()
  luatexbase.add_to_callback("buildpage_filter", note_spacing.buildpage, "docxlike.note-spacing")
  local descriptions = luatexbase.callback_descriptions("build_page_insert")
  if #descriptions <= 1 and not M.note_insert_base then
    local description = descriptions[1]
    local base = description and luatexbase.remove_from_callback("build_page_insert", description)
    M.note_insert_base = {base, description}
    luatexbase.add_to_callback("build_page_insert", function(index, ordinal)
      begin_note_story(index)
      return base and base(index, ordinal) or index
    end, "docxlike.note-story")
  end
  luatexbase.add_to_callback("pre_shaping_filter", explicit_breaks, "docxlike.explicit-breaks")
  word_hyphenation.install()
  luatexbase.add_to_callback("linebreak_filter",
    function(h, d) return M.filter(h, d) end, "docxlike.linebreak")
  luatexbase.add_to_callback("post_linebreak_filter",
    function(h)
      pin_exact(h)
      local leading = previous_body_leading()
      for line in traverse_id(HLIST, h) do
        if line.subtype == 1 then
          for n in traverse(line.list) do
            local p = node.getproperty(n)
            if p and p.docxlike_incoming_leading ~= nil then
              leading = p.docxlike_incoming_leading; break
            end
          end
          break
        end
      end
      h = paragraph_boundary(h, leading)
      if getbool('l__docxlike_format_owned_par_bool') then
        tag_paragraph(h)
        if tex.nest.ptr == 0 and not getbool('l__docxlike_format_keep_next_bool') then
          h = flush_held_keep_note(h)
        end
      end
      if tex.nest.ptr == 0 and note_body_context(h) then
        local footnote_class = token.create("footins").mode
        for insertion in traverse_id(INS, h) do
          if insertion.subtype == footnote_class
              and not (node.getproperty(insertion) or {}).docxlike_note_coordinated then
            tag_paragraph(h)
            h = coordinate_notes(h)
            break
          end
        end
      end
      h = M.relax_oversized_keep_lines(h)
      M.retain_fitting_legacy_keep_next(h)
      h = legacy_relaxed_blank(h)
      return h
    end, "docxlike.exact")
  if ks and xks then
    luatexbase.add_to_callback("hpack_filter",
      function(h) fix_skips(h); return true end, "docxlike.skips")
    luatexbase.add_to_callback("pre_linebreak_filter",
      function(h) fix_skips(h); return true end, "docxlike.skips")
  end
  if M.cell_attr then
    luatexbase.add_to_callback("hpack_filter",
      function(h) grid_box(h); return true end, "docxlike.cells")
  end
  M.mcell_attr = luatexbase.attributes["docxlike@mcell@attr"]
  M.ptop_attr = luatexbase.attributes["docxlike@ptop@attr"]
  if M.mcell_attr then
    luatexbase.add_to_callback("hpack_filter",
      function(h, gc) if gc == "fin_row" then cell_top(h); mcell_center(h) end; return true end, "docxlike.mcell")
  end
end
function M.uninstall()
  if word_hyphenation.installed then word_hyphenation.flush() end
  if M.note_insert_base and luatexbase.in_callback("build_page_insert", "docxlike.note-story") then
    luatexbase.remove_from_callback("build_page_insert", "docxlike.note-story")
    if M.note_insert_base[1] then
      luatexbase.add_to_callback("build_page_insert", M.note_insert_base[1], M.note_insert_base[2])
    end
    M.note_insert_base = nil
  end
  if M.native_append_base and luatexbase.in_callback("append_to_vlist_filter", "docxlike.native-boundary") then
    luatexbase.remove_from_callback("append_to_vlist_filter", "docxlike.native-boundary")
    luatexbase.add_to_callback("append_to_vlist_filter", M.native_append_base[1], M.native_append_base[2])
    M.native_append_base = nil
  end
  if docxlike and docxlike.page then docxlike.page.wrap_native() end
  for _, cb in ipairs({ { "linebreak_filter", "docxlike.linebreak" }, { "hpack_filter", "docxlike.skips" },
                         { "buildpage_filter", "docxlike.note-spacing" },
                        { "pre_shaping_filter", "docxlike.explicit-breaks" },
                        { "hpack_filter", "docxlike.cells" }, { "hpack_filter", "docxlike.mcell" },
                        { "pre_linebreak_filter", "docxlike.skips" },
                         { "post_linebreak_filter", "docxlike.exact" },
                         { "pre_shaping_filter", "docxlike.word-hyphenation" },
                         { "hyphenate", "docxlike.word-hyphenation-language" },
                         { "hyphenate", "docxlike.tex-hyphenation" },
                         { "finish_pdffile", "docxlike.word-hyphenation-data" },
                         { "hyphenate", "docxlike.hint" } }) do
    if luatexbase.in_callback(cb[1], cb[2]) then luatexbase.remove_from_callback(cb[1], cb[2]) end
  end
  word_hyphenation.installed=false
end

return M
end
factories.ltj = function()
-- All reads of luatexja internals go through here. docxlike does not change how
-- LuaTeX-ja classes or sets a character; the run formatting (underline, scaling, spacing, position) only needs to
-- know its CJK fonts, its boxed characters and the glue it inserted.
local M = { tested = "20260517.0" }
M.icflag_tested = { PACKED = 2, FROM_JFM = 4, KANJI_SKIP = 68, PROCESSED_BEGIN_FLAG = 4096 }
M.attributes = { "ltj@icflag" }

local get_attr = node.get_attribute
local IC, BEGIN, ICF, FMT = {}, 4096
local PACKED, FROM_JFM, KS = 2, 4, 68
-- again from check(): a class may load luatexja after docxlike
function M.resolve()
  local ja = rawget(_G, "luatexja")
  M.available = type(ja) == "table" and type(ja.icflag_table) == "table"
  if not M.available then return end
  IC = ja.icflag_table
  BEGIN = IC.PROCESSED_BEGIN_FLAG or 4096
  PACKED, FROM_JFM, KS = IC.PACKED, IC.FROM_JFM, IC.KANJI_SKIP
  ICF = luatexbase.attributes["ltj@icflag"]
  FMT = ja.jfont and ja.jfont.font_metric_table
end
M.resolve()

-- strip PROCESSED_BEGIN_FLAG, as luatexja's get_attr_icflag does
local function icflag(n) return ICF and (get_attr(n, ICF) or 0) % BEGIN or 0 end
function M.is_packed(n) return icflag(n) == PACKED end
function M.is_jfmglue(n) local ic = icflag(n); return ic >= FROM_JFM and ic < KS end
function M.is_inserted_glue(n) return icflag(n) >= FROM_JFM end
function M.is_jfont(f) return FMT ~= nil and FMT[f] ~= nil end
-- a scaled copy of a CJK font made by the run formatting keeps the metrics of the original
function M.alias_jfont(new, old) if FMT and FMT[old] then FMT[new] = FMT[old] end end

function M.check()
  M.resolve()
  local bad = {}
  local function miss(s) bad[#bad + 1] = s end
  local ja = rawget(_G, "luatexja")
  if type(ja) ~= "table" then return { "the luatexja Lua table" } end
  local ic = ja.icflag_table
  if type(ic) ~= "table" then miss("luatexja.icflag_table") else
    local keys = {}
    for k in pairs(M.icflag_tested) do keys[#keys + 1] = k end
    table.sort(keys)
    for _, k in ipairs(keys) do
      if ic[k] ~= M.icflag_tested[k] then
        miss(string.format("luatexja.icflag_table.%s = %s (tested %d)", k, tostring(ic[k]), M.icflag_tested[k]))
      end
    end
  end
  if not (type(ja.jfont) == "table" and type(ja.jfont.font_metric_table) == "table") then
    miss("luatexja.jfont.font_metric_table")
  end
  for _, a in ipairs(M.attributes) do
    if not luatexbase.attributes[a] then miss("attribute " .. a) end
  end
  return bad
end
return M
end
factories.text = function()
local M = {}
local glyph, hlist, penalty, glue, whatsit = node.id('glyph'), node.id('hlist'), node.id('penalty'), node.id('glue'), node.id('whatsit')
local packed = luatexbase.new_attribute('docxlike_cjk_box')
local spacing = luatexbase.new_attribute('docxlike_cjk_space')
local primary_attr = luatexbase.attributes['docxlike@cjkfont@attr']
local autospace_attr = luatexbase.attributes['docxlike@autospace@attr']
local fallback_attr = luatexbase.attributes['docxlike@cjkfallback@attr']
local hint_attr = luatexbase.attributes['docxlike@cjkhint@attr']
local han, profiles, profile_keys, source_fonts = {}, {}, {}, {}
M.unboxed_attr, M.font_metrics = packed, han
local graphemes
local hint_profiles = {[0]={overrides={}}}
local hint_keys, hint_chars, hint_pinyin = {}, {}, {}
local hints_used = false
local function parse_ranges(text, result)
  for item in text:gmatch('[^,]+') do
    local a,b = item:match('"(%x+)%s*%-%s*"(%x+)')
    a = a or item:match('"(%x+)')
    if a then for c=tonumber(a,16),tonumber(b or a,16) do result[c]=true end end
  end
end
local conventions, convention_any = {}, {}
function M.hint_initialize(text,pinyin,sets)
  parse_ranges(text,hint_chars);parse_ranges(pinyin,hint_pinyin)
  for name,ranges in pairs(sets) do
    conventions[name]={};parse_ranges(ranges,conventions[name]);parse_ranges(ranges,convention_any)
  end
end
local function hint_current(id) return hint_profiles[id] or hint_profiles[0] end
function M.hint_broad(parent,value)
  local old=hint_current(parent)
  if old.broad==value then return hint_profiles[parent] and parent or 0 end
  local key=tostring(parent)..'/b/'..tostring(value)
  if hint_keys[key] then return hint_keys[key] end
  local id=#hint_profiles+1
  hint_profiles[id]={broad=value,overrides=old.overrides};hint_keys[key]=id
  hints_used=hints_used or value
  return id
end
function M.hint_register(parent,chars,value)
  local key=tostring(parent)..'/c/'..tostring(value)..'/'..table.concat(chars,',')
  if hint_keys[key] then return hint_keys[key] end
  local old=hint_current(parent)
  local overrides={}
  for c,v in pairs(old.overrides) do overrides[c]=v end
  for _,c in ipairs(chars) do overrides[c]=value end
  local id=#hint_profiles+1
  hint_profiles[id]={broad=old.broad,overrides=overrides};hint_keys[key]=id
  hints_used=true
  return id
end
local function nearest(n) return math.floor(n + .5) end
-- Tests: w-rPr/run-fonts/cjk-slot-demand
-- Attributes and fallback lists hold the source IDs selected by NFSS.
-- Allocate a separate shaping slot only for the face that wins a cluster.
local function cjk_font(id)
  if han[id] then return id end
  if source_fonts[id] then return source_fonts[id] end
  local original = assert(font.getfont(id), 'CJK font is not loaded')
  local em = original.size
  -- The same face may serve both Latin and CJK slots. Give the CJK slot
  -- its own identifier so ordinary Latin glyphs never acquire CJK metrics.
  local copy = {}
  -- Retain luaotfload's shaping processes and missing-glyph handling as well
  -- as the engine's metric fields. This backend never mutates font tables.
  for key,value in pairs(original) do copy[key]=value end
  copy.used = false
  if fonts and fonts.constructors and fonts.constructors.applymanipulators then
    local features=original.shared and original.shared.features or {}
    fonts.constructors.applymanipulators('otf',copy,{normalize=features.normalize or 'nfc'})
  end
  local target = font.define(copy)
  if fonts and fonts.hashes and fonts.hashes.identifiers then
    copy.id = target
    fonts.hashes.identifiers[target] = copy
  end
  source_fonts[id] = target
  han[target] = {em=em, half=nearest(em/2), height=nearest(em*.88), depth=nearest(em*.12)}
  return target
end
function M.fallback_register(ids)
  if #ids == 0 then return 0 end
  local key = table.concat(ids, ',')
  local id = profile_keys[key]
  if not id then
    graphemes = graphemes or require('lua-uni-graphemes')
    id = #profiles + 1
    profiles[id], profile_keys[key] = ids, id
  end
  return id
end
-- What the Word breaker and the run formatting read of this backend's nodes: a CJK font, a boxed CJK character,
-- the glue between CJK characters.
function M.is_cjk_font(id) return han[id] ~= nil end
-- A copy of a CJK font that the run formatting made for scaling or character spacing is a CJK font
-- with the metrics of the one it was made from, as LuaTeX-ja's alias_jfont makes it.
function M.alias(id, source) if han[source] then han[id] = han[source] end end
function M.is_packed(n) return node.has_attribute(n, packed) == 1 end
function M.is_spacing(n) return node.has_attribute(n, spacing) == 1 end
function M.is_grid_gap(n) return node.has_attribute(n, spacing) == 2 end
local half = {}
for _, c in utf8.codes('。、，．；：〈《「『【〔〖（［｛〉》」』】〕〗）］｝') do half[c]=0 end
for _, c in utf8.codes('〈《「『【〔〖（［｛') do half[c]=1 end
-- The colon and the semicolon are drawn from the font's own origin: they sit in
-- the left half of the cell in Chinese fonts and in the middle in Japanese ones.
local centred = {[0xFF1B]=true, [0xFF1A]=true}
local function is_han(c)
  return c>=0x2E80 and c<=0x4DBF or c>=0x4E00 and c<=0x9FFF
    or c>=0x1100 and c<=0x11FF or c>=0xA000 and c<=0xA4CF
    or c>=0xA960 and c<=0xA97F or c>=0xAC00 and c<=0xD7FF
    or c>=0xF900 and c<=0xFAFF or c>=0xFE10 and c<=0xFE1F
    or c>=0xFE30 and c<=0xFE6F or c>=0xFF00 and c<=0xFFEF
    or c>=0x1B000 and c<=0x1B16F or c>=0x1F100 and c<=0x1F2FF
    or c>=0x20000 and c<=0x3FFFF
end
local function is_hangul(c)
  return c>=0xAC00 and c<=0xD7A3 or c>=0x1100 and c<=0x11FF
    or c>=0xA960 and c<=0xA97F or c>=0xD7B0 and c<=0xD7FF
end
local function selector(c) return c>=0xFE00 and c<=0xFE0F or c>=0xE0100 and c<=0xE01EF end
local d = node.direct
local getnext,getid,getchar,getfont,getattr = d.getnext,d.getid,d.getchar,d.getfont,d.has_attribute
local getwidth,setfont,setattr = d.getwidth,d.setfont,d.set_attribute
M.actual_text_used=false
local function utf16(c)
  if c<0x10000 then return string.format('%04X',c) end
  c=c-0x10000
  return string.format('%04X%04X',0xD800+(c>>10),0xDC00+(c&0x3FF))
end
local function preserve_sequence(head,first,stop,target,cluster)
  cluster=cluster or {}
  if #cluster==0 then
    local current=first
    while current~=stop do cluster[#cluster+1]=d.tonode(current);current=getnext(current) end
  end
  local has_selector=false
  for _,g in ipairs(cluster) do has_selector=has_selector or selector(g.char) end
  if not has_selector then return head end
  local encoded={'FEFF'}
  for _,g in ipairs(cluster) do encoded[#encoded+1]=utf16(g.char) end
  local properties=d.getproperty(first) or {}
  properties.docxlike_text_actualtext=table.concat(encoded)
  properties.docxlike_text_character=getchar(first)
  d.setproperty(first,properties)
  M.actual_text_used=true
  if not docxlike.run.cjk_font_covers(target,cluster) then
    for _,g in ipairs(cluster) do
      if selector(g.char) then
        local n=d.todirect(g);head=d.remove(head,n);d.free(n)
      end
    end
  end
  return head
end
local function set_box_list(box,n)
  local properties=d.getproperty(n)
  local actual=properties and properties.docxlike_text_actualtext
  if not actual then d.setlist(box,n);return end
  local first,last=d.new(whatsit,'pdf_literal'),d.new(whatsit,'pdf_literal')
  d.setfield(first,'mode',1);d.setfield(first,'data','/Span<</ActualText<'..actual..'>>>BDC')
  d.setfield(last,'mode',1);d.setfield(last,'data','EMC')
  d.setnext(first,n);d.setprev(n,first);d.setnext(n,last);d.setprev(last,n)
  d.setlist(box,first)
end
local han_char = setmetatable({}, {__index=function(t,c) local v=is_han(c);t[c]=v;return v end})
-- Without a hint the characters of the set of the language of the text go to the CJK font,
-- as xeCJK, luatexja and xetexko do (\c__docxlike_font_convention_zh_tl and the others).
local convention_scripts = {Hans='zh',Hant='zh',Hani='zh',Jpan='ja',Kore='ko'}
local convention_language_attr
local function convention_of(n)
  if convention_language_attr==nil then
    convention_language_attr=luatexbase.attributes['docxlike@language@attr'] or false
  end
  local id=convention_language_attr and getattr(n,convention_language_attr)
  local profile=id and (docxlike.language_profiles or {})[id]
  return conventions[profile and convention_scripts[profile.script] or not profile and 'zh']
end
local function cjk_slot(n,c)
  local hint=hint_current(getattr(n,hint_attr))
  local override=hint.overrides[c]
  if override~=nil then return override end
  if hint.broad==nil and convention_any[c] then
    local set=convention_of(n)
    return set and set[c] or false
  end
  if hint.broad and (hint_chars[c] or hint_pinyin[c]) then
    if not hint_pinyin[c] then return true end
    local target=getattr(n,primary_attr)
    local f=target and font.getfont(target)
    return not f or not f.characters or f.characters[0x4EEC]~=nil
  end
  return han_char[c]
end
-- No CJK font is chosen by default; such text keeps its current font.
local missing_warned=false
local function set_font(head)
  head=d.todirect(head)
  local n=head
  -- neighbours with the same attribute list have the same font and fallback
  local getlist=d.getattributelist
  local plain=not hints_used
  local attributes,ready
  while n do
    if getid(n)~=glyph then n=getnext(n)
    elseif plain and not han_char[getchar(n)] and not convention_any[getchar(n)] or (not plain or convention_any[getchar(n)]) and not cjk_slot(n,getchar(n)) then n=getnext(n)
    elseif ready and getlist(n)==attributes then
      -- a variation selector after the character needs the full path
      local following=getnext(n)
      if following and getid(following)==glyph and selector(getchar(following)) then ready=nil
      else setfont(n,ready);n=following end
    else
      ready=nil
      local primary=getattr(n,primary_attr)
      if not primary and not missing_warned then
        missing_warned=true
        luatexbase.module_warning('docxlike','CJK text has no font; the current font is used.\nSelect one, for example with cjk-text-font in the Normal style.')
      end
      -- Without a CJK choice the current Unicode face fills that slot. Keep
      -- legacy fonts unmodified, but still let an explicit candidate cover a miss.
      local target,needs_slot=primary,primary~=nil
      if not primary then
        local id=getfont(n)
        local f=font.getfont(id)
        -- A narrow glyph already in this face belongs to its original run:
        -- compressing it as full-width punctuation can erase its underline.
        local ch=f and f.characters and f.characters[getchar(n)]
        local narrow=ch and ch.width and ch.width>0 and ch.width<f.size
        if f and not narrow and (f.format=='opentype' or f.format=='truetype') then target,needs_slot=id,true
        elseif f and profiles[getattr(n,fallback_attr)] then target=id end
      end
      if not target then n=getnext(n)
      else
        local profile=getattr(n,fallback_attr)
        local list,stop=profiles[profile],getnext(n)
        local cluster
        if list then
          local _,state=graphemes.read_codepoint(getchar(n),nil)
          while stop and getid(stop)==glyph and getattr(stop,fallback_attr)==profile
              and getattr(stop,primary_attr)==primary and (primary or getfont(stop)==getfont(n)) do
            local boundary,next_state=graphemes.read_codepoint(getchar(stop),state)
            if boundary then break end
            state,stop=next_state,getnext(stop)
          end
          cluster={}
          local current=n
          while current~=stop do cluster[#cluster+1]=d.tonode(current);current=getnext(current) end
          target=docxlike.run.cjk_fallback_select(target,list,cluster)
        else
          while stop and getid(stop)==glyph and selector(getchar(stop))
              and getattr(stop,primary_attr)==primary and (primary or getfont(stop)==getfont(n)) do stop=getnext(stop) end
        end
        -- A narrow character retained in its original Latin face needs no copy.
        if needs_slot or target~=getfont(n) then target=cjk_font(target) end
        if cluster and #cluster>1 or not cluster and stop~=getnext(n) then
          head=preserve_sequence(head,n,stop,target,cluster)
        end
        if primary and not list and stop==getnext(n) then attributes=getlist(n);ready=attributes and target end
        while n~=stop do setfont(n,target);n=getnext(n) end
      end
    end
  end
  return d.tonode(head)
end
-- When TeX breaks the paragraph (linebreak=tex) the boundaries carry what the XeTeX backend's
-- character classes insert, so both engines break and justify a line alike
--. The classes are the shared lists of docxlike-text.
local rules
function M.rules_initialize(lists)
  rules={}
  for key,text in pairs(lists) do
    local set={}
    for _,c in utf8.codes(text) do set[c]=true end
    rules[key]=set
  end
end
-- Kinsoku lists by name (zh-CN, zh-TW, ja-JP, ko-KR), final for the document: the
-- language of a node picks one, and text without a language takes zh-CN.
-- The lists come as strings in docxlike.kinsoku_lists, set at the start of the document.
local kinsoku
local function kinsoku_sets()
  kinsoku={}
  for name,pair in pairs(docxlike.kinsoku_lists or {}) do
    local start,stop={},{}
    for _,c in utf8.codes(pair.start) do start[c]=true end
    for _,c in utf8.codes(pair['end']) do stop[c]=true end
    kinsoku[name]={start=start,['end']=stop}
  end
end
local language_attr,cjk_language_attr
-- The lists by the CJK language (\docxlike_cjk_language_select:n), as in Word, else
local cjk_lists={'zh-CN','zh-TW','ja-JP','ko-KR'}
-- The lists of n, a node or a direct node: .start and .end, sets of characters.
function M.kinsoku_of(n)
  if not kinsoku then
    if not docxlike.kinsoku_lists then return {start={},['end']={}} end
    kinsoku_sets()
  end
  if language_attr==nil then
    language_attr=luatexbase.attributes['docxlike@language@attr'] or false
    cjk_language_attr=luatexbase.attributes['docxlike@cjklanguage@attr'] or false
  end
  local dn=type(n)=='number' and n or node.direct.todirect(n)
  local cjk=cjk_language_attr and node.direct.get_attribute(dn,cjk_language_attr)
  if cjk and cjk_lists[cjk] then return kinsoku[cjk_lists[cjk]] or kinsoku['zh-CN'] end
  local id=language_attr and node.direct.get_attribute(dn,language_attr)
  local profile=id and (docxlike.language_profiles or {})[id]
  return kinsoku[profile and profile.kinsoku or 'zh-CN'] or kinsoku['zh-CN']
end
local rule_id,kern_id,disc_id=node.id('rule'),node.id('kern'),node.id('disc')
-- Tests: w-numbering/multilevel-list/label-edge
-- prepare_box leaves the outer bearings to neighbouring text. A measured
-- label has no neighbours, whichever paragraph breaker the author uses.
local function box_auto_enabled(c,n)
  local digit=c>=48 and c<=57
  local flags=getattr(n,autospace_attr)
  if flags then return flags & (digit and 2 or 1)~=0 end
  local flag=digit and 'l_docxlike_format_autospace_dn_bool' or 'l_docxlike_format_autospace_de_bool'
  return token.create(flag).mode~=0
end
local function packed_glyph(edge)
  if not edge or edge.id~=hlist or not M.is_packed(edge) then return end
  local g=edge.head
  while g and g.id~=glyph do g=g.next end
  return g
end
function M.measure_box(n,cjk,latin,gap)
  local b=tex.box[n]
  if not b or not b.list then return end
  local first,last=b.list,node.tail(b.list)
  while first and (first.id==whatsit or first.id==penalty or (first.id==rule_id and first.width==0)) do
    first=first.next
  end
  local function restore(edge,side,insert)
    local g=packed_glyph(edge)
    if not g or half[g.char]~=side then return end
    local metrics=han[g.font]
    if not metrics or edge.width~=metrics.half then return end
    local k=node.new(kern_id)
    k.kern=metrics.em-edge.width
    b.list=insert(b.list,edge,k)
    b.width=b.width+k.kern
  end
  restore(first,1,node.insert_before)
  restore(last,0,node.insert_after)
  -- Tests: w-numbering/multilevel-list/label-pitch
  -- Replace only automatic glue. Tracking is charged to each glyph,
  -- including the last one, independently of the DE/DN switches.
  local run=docxlike.run
  local tracked=cjk~=0 or latin~=0
  local advances=tracked or run.used or run.scale_on
  if not advances and gap~=0 then return end
  local balance=run.spacing_attr and token.create('g_docxlike_format_balance_bool').mode~=0
  local parent=run.spacing_attr and token.create('g__docxlike_lua_fidelity_bool').mode==0
      and tex.getdimen('l_docxlike_format_par_char_spacing_dim') or 0
  local done=luatexbase.attributes['docxlike@grid@attr']
  local spaced=luatexbase.attributes['luaotfload.letterspace_done']
  -- Keep the original neighbours: a tracking kern inserted after a Latin
  -- glyph must not hide it from the following automatic space.
  local previous,g,added=nil,b.list,0
  while g do
    local next_node=g.next
    if (tracked or gap==0) and g.id==glue and node.has_attribute(g,spacing)==3 then
      local width=gap
      if gap~=0 and previous and next_node then
        local before=previous.id==glyph
        local letter=before and previous or next_node
        if letter.id==glyph then
          if not box_auto_enabled(letter.char,d.todirect(letter)) then width=0
          elseif before and token.create('g_docxlike_format_balance_bool').mode==0 then
            local lb=docxlike.runtime.load('linebreak')
            width=nearest(lb.auto_at({nogrid=true,autospace=true},font.getfont(letter.font).size,false,letter.font)+cjk/4)
          end
        end
      end
      added=added+width-g.width; g.width=width
    elseif advances then
      local ch=g.id==glyph and g or packed_glyph(g)
      if ch and node.has_attribute(ch,done)~=1 then
        local add=han[ch.font] and cjk or latin
        if spaced and next_node and next_node.id==kern_id and next_node.next
            and next_node.next.id==glyph and node.has_attribute(next_node.next,spaced)==1 then
          -- luaotfload applied the font's LetterSpace to this kern already.
          local f=font.getfont(next_node.next.font)
          local factor=f and f.properties and f.properties.kerncharacters
          if type(factor)=='number' then add=add-nearest(factor*f.parameters.quad) end
        end
        -- A measured hbox never visits the paragraph scaling callback.
        local cs=run.spacing_attr and node.has_attribute(ch,run.spacing_attr)
        if cs then add=add+(cs-parent)*(balance and M.tracked_han(ch) and 2 or 1) end
        add=add+run.fake_bold(ch)
        if add~=0 then
          local k=node.new(kern_id); k.kern=add
          node.insert_after(b.list,g,k); added=added+k.kern
        end
        node.set_attribute(ch,done,1)
      end
    end
    previous,g=g,next_node
  end
  b.width=b.width+added
end
local ctx={}
-- Only protect spaces already sized by the grid. Store the original glue
-- on its node so nested callbacks never share a list of outstanding edits.
local function save_space(g)
  local props=d.getproperty(g) or {}
  props.docxlike_grid_space={d.getglue(g)}
  d.setproperty(g,props)
end
local function restore_spaces(head)
  for g in d.traverse_id(glue,d.todirect(head)) do
    local props=d.getproperty(g)
    if props and props.docxlike_grid_space then
      d.setglue(g,table.unpack(props.docxlike_grid_space))
      props.docxlike_grid_space=nil
    end
  end
  return head
end
local function kind(c,cjk)
  if not cjk then return 'latin' end
  if rules.stop[c] then return 'stop' end
  if rules.close[c] then return 'close' end
  if rules.open[c] then return 'open' end
  return 'han'
end
function M.tracked_han(n)
  return han[n.font] and han_char[n.char] and not half[n.char] and not is_hangul(n.char)
end
-- The blank on the right of a glyph, the edge XeTeX reads with \XeTeXglyphbounds 3.
local bearings={}
local function right_bearing(fid,c)
  local key=fid*0x200000+c
  local b=bearings[key]
  if b then return b end
  b=0
  local f=fonts.hashes.identifiers[fid] or font.getfont(fid)
  local ch=f and f.characters and f.characters[c]
  local desc=f and f.descriptions and f.descriptions[c]
  local box=desc and desc.boundingbox
  if ch and box then
    local factor=f.parameters and f.parameters.hfactor or f.size/(f.units or 1000)
    b=math.max(0,ch.width-math.floor(box[3]*factor+.5))
  elseif ch and ch.index==0 then
    b=ch.width
  end
  bearings[key]=b
  return b
end
local function put(head,after,n)
  head=d.insert_after(head,after,n)
  return head,n
end
local function put_penalty(head,after,value)
  local p=d.new(penalty);d.setpenalty(p,value);return put(head,after,p)
end
local function put_glue(head,after,width,stretch,shrink)
  local g=d.new(glue);d.setglue(g,width,stretch or 0,shrink or 0,0,0)
  if ctx.grid and ctx.shared and width>0 then save_space(g) end
  return put(head,after,g)
end
local function put_kern(head,after,width)
  local k=d.new(kern_id);d.setkern(k,width);return put(head,after,k)
end
local function put_rule(head,after,width)
  local r=d.new(rule_id);d.setwhd(r,width,0,0);return put(head,after,r)
end
-- XeTeX's \__docxlike_line_strut:, a rule with the height and depth of the line, so that
-- every line has them (see \__docxlike_line_model_install:). With lua-fidelity, or without
-- line metrics, it is a rule of no size.
local function put_strut(head,after)
  head,after=put_rule(head,after,0)
  if ctx.strut_ht then
    d.setwhd(after,0,ctx.strut_ht,ctx.strut_dp)
    node.setproperty(d.tonode(after),{docxlike_line_strut=true})
  end
  return head,after
end
-- A distributed paragraph (\__docxlike_format_distribute_xe:) spreads every pair of
-- graphemes by glue of 0pt plus 1fil, as XeTeX's character classes do there. Each
-- character keeps a track of its own after it, an empty box like
-- \__docxlike_distributed_track:n: \l__docxlike_distributed_cjk_dim after CJK text,
-- \l__docxlike_distributed_latin_dim after Latin text. A track after a penalty of
-- 10000 repeats the penalty, so the glue after it is no break either.
local function put_track(head,after,width)
  if width==0 then return head,after end
  local nobreak=getid(after)==penalty and d.getpenalty(after)>=10000
  local box=d.new(hlist);d.setdir(box,tex.textdir);d.setwhd(box,width,0,0)
  head,after=put(head,after,box)
  if nobreak then head,after=put_penalty(head,after,10000) end
  return head,after
end
local function put_fil(head,after)
  local g=d.new(glue);d.setglue(g,0,65536,0,2,0);return put(head,after,g)
end
local function put_spread(head,after,track,nobreak)
  if nobreak then head,after=put_penalty(head,after,10000) end
  head,after=put_track(head,after,track)
  return put_fil(head,after)
end
-- \CJKglue after a rule of no width, as XeTeX's \__docxlike_cjk_glue: puts a strut first:
-- the glue is then a break point even after another glue, unless a penalty forbids it.
local function put_cjk_glue(head,after,nobreak)
  -- A zero-size rule between the stop's bearing and the inter-character
  -- glue creates a second breakpoint that retains the trailing blank.
  if ctx.strut_ht or getid(after)~=glue or not ctx.shared or ctx.grid or ctx.dist then
    head,after=put_strut(head,after)
  end
  if ctx.dist then return put_spread(head,after,ctx.cjk_track,nobreak) end
  if nobreak then head,after=put_penalty(head,after,10000) end
  head,after=put_glue(head,after,ctx.cc_width,ctx.cc_stretch)
  -- This glue was inserted after shaping; its inherited attribute does
  -- not denote an authored space. The glyph already paid the tracking.
  if ctx.cell_spacing then d.unset_attribute(after,ctx.cell_spacing) end
  if ctx.grid_gap then setattr(after,spacing,2) end
  return head,after
end
-- Word puts the automatic space beside ideographs, kana and Hangul only: not beside a CJK mark,
-- ー or 々, a full-width letter, or a character the hint sends to the CJK font
-- (tools/probe-word-mixed-spacing.py --frame).
local function spaced(c)
  return han_char[c] and not (c>=0x3000 and c<=0x303F) and not (c>=0xFE10 and c<=0xFE6F)
    and not (c>=0xFF00 and c<=0xFFEF) and not (c>=0x309B and c<=0x309E) and not (c>=0x30FB and c<=0x30FE)
end
-- The automatic space between the Latin character c in font latin and the CJK
-- character hc in font cjk, or nil where the mixed glue of the paragraph applies.
local function auto_width(c,latin,cjk,after_cjk,hc)
  if ctx.grid_track then
    local enabled=c>=48 and c<=57 and ctx.grid_dn or (c<48 or c>57) and ctx.grid_de
    if not enabled then return after_cjk and ctx.grid_han or ctx.grid_track end
    return after_cjk and ctx.grid_after or ctx.grid_before
  end
  if ctx.mixed_switches and c and (c>=48 and c<=57 and not ctx.grid_dn
      or (c>=65 and c<=90 or c>=97 and c<=122) and not ctx.grid_de) then return 0 end
  if not ctx.auto then return nil end
  local lb=docxlike.runtime.load('linebreak')
  return nearest(lb.auto_ok(ctx.auto,c) and spaced(hc) and lb.auto_at(ctx.auto,han[cjk].em,after_cjk,latin) or 0)
end
local distributed_gap = luatexbase.new_attribute('docxlike_distributed_gap')
local function put_ec_glue(head,after,nobreak,c,latin,cjk,after_cjk,hc)
  if nobreak then head,after=put_penalty(head,after,10000) end
  -- For an ungridded Word paragraph use the same two switches and font
  -- metrics whichever breaker owns the line. Keep the break when width is zero.
  local width=auto_width(c,latin,cjk,after_cjk,hc)
  if width then
    -- Distributed lines may shrink automatic gaps by half before wrapping.
    if ctx.dist and not ctx.grid and width>0 then
      head,after=put_glue(head,after,width,0,width//2)
      setattr(after,distributed_gap,1)
      return head,after
    end
    return put_glue(head,after,width,width>0 and ctx.flex and ctx.cc_stretch or 0,width>0 and ctx.flex and ctx.ec_shrink or 0)
  end
  if ctx.dist then
    local g=d.new(glue);d.setglue(g,ctx.ec_dist,65536,0,2,0);return put(head,after,g)
  end
  return put_glue(head,after,ctx.ec_width,ctx.ec_stretch,ctx.ec_shrink)
end
-- XeTeX's \__docxlike_cjk_close_zero:, a rule and a glue of no width.
local function put_close_zero(head,after)
  head,after=put_rule(head,after,0)
  return put_glue(head,after,0)
end
-- The blank of a stop or comma: without a grid it becomes glue that can shrink by half
-- an em, and a negative rule keeps the mark at half width when the line breaks there.
-- With nobreak (a mark that ends no line, ． in Simplified Chinese) the line does not break there.
local function put_close_space(head,after,fid,c,nobreak)
  if ctx.grid then return head,after end
  -- Measure the actual glyph, including the placeholder of a missing stop.
  if getid(after)==glyph then c=getchar(after) end
  -- a wider blank (。 in SimSun) still leaves the mark half an em wide at a line end
  local b=math.min(right_bearing(fid,c),ctx.em_of(fid)//2)
  if b<=0 then return head,after end
  head,after=put_rule(head,after,-b)
  if nobreak then head,after=put_penalty(head,after,10000) end
  head,after=put_glue(head,after,b,0,ctx.em_of(fid)//2)
  if ctx.dist and ctx.shared then setattr(after,distributed_gap,2) end
  return head,after
end
-- TeX shrinks all finite glue proportionally. Word uses the punctuation
-- bearing first. Redistribute the same shrink without changing the line box.
local function distribute_shrink(head)
  for box in node.traverse_id(hlist,head) do
    if box.glue_sign==2 and box.glue_order==0 and box.glue_set<1 then
      local gaps,stops=0,0
      for g in node.traverse_id(glue,box.list) do
        local kind=node.has_attribute(g,distributed_gap)
        if kind==1 then gaps=gaps+g.shrink elseif kind==2 then stops=stops+g.shrink end
      end
      if gaps>0 and stops>0 then
        local share=box.glue_set
        local move=math.min(gaps*share,stops*(1-share))
        for g in node.traverse_id(glue,box.list) do
          local kind=node.has_attribute(g,distributed_gap)
          if kind==1 then g.width=g.width+nearest(move*g.shrink/gaps)
          elseif kind==2 then g.width=g.width-nearest(move*g.shrink/stops) end
        end
      end
    end
  end
  return true
end
-- With a grid a stop before Han gives half a cell back unless the line breaks there.
local function put_grid_close(head,after)
  local half=ctx.cell//2
  head,after=put_kern(head,after,-half)
  local disc=d.new(disc_id)
  local k=d.new(kern_id);d.setkern(k,half);d.setdisc(disc,nil,nil,k)
  head,after=put(head,after,disc)
  head,after=put_penalty(head,after,10000)
  head,after=put_glue(head,after,0,0,half)
  return put_close_zero(head,after)
end
local function joined(c,nc,l,r)
  return ctx.compress and not ctx.grid and (l=='stop' or l=='close') and r~='han' and r~='latin'
    and not rules.never_compressed[c] and not rules.never_compressed[nc]
end
local function closing(k) return k=='stop' or k=='close' end
-- The XeTeX class of the ASCII mark nc in following by the lists of its language: a
-- closing mark (no line starts with it), an opening one (no line ends with it), or a
-- separator (/); nil for anything else.
local function latin_mark_kind(following,nc)
  if not rules.latin_mark[nc] then return nil end
  local lists=M.kinsoku_of(following)
  return lists.start[nc] and 'close' or lists['end'][nc] and 'open' or 'separator'
end
-- Tests: w-pPr/cjk-typography/closing-mark w-pPr/cjk-typography/han-wrap w-pPr/cjk-typography/opening-mark w-pPr/cjk-typography/digit-gap w-pPr/cjk-typography/latin-gap w-pPr/cjk-typography/mixed-brackets
local function tex_boundary(head,after,n,following)
  local c,nc=getchar(n),getchar(following)
  local fid=getfont(n)
  local l,r=kind(c,han[fid]~=nil),kind(nc,han[getfont(following)]~=nil)
  local kept=M.kinsoku_of(following).start[nc] or M.kinsoku_of(n)['end'][c]
  -- An implicit narrow CJK character keeps its own face but needs no Latin gap.
  if l=='latin' and not getattr(n,primary_attr) and cjk_slot(n,c)
      or r=='latin' and not getattr(following,primary_attr) and cjk_slot(following,nc) then
    if not kept then head=put_glue(head,after,0) end
    return head
  end
  if ctx.grid_track and ctx.grid_track~=0 and
      (l=='latin' and (r=='open' or r=='close') or r=='close' and l=='han') then
    head,after=put_kern(head,after,ctx.grid_track)
  end
  -- A font loader may add tracking between adjacent glyphs. Give the
  -- bracket its own nonbreaking glue so the grid owns this boundary once.
  if ctx.grid_track and ctx.grid_track~=0 and l=='open' and r=='latin' and not rules.latin_mark[nc] then
    head,after=put_penalty(head,after,10000)
    return (put_glue(head,after,ctx.grid_track))
  end
  if l=='latin' then
    -- Latin text and a following mark keep together unless the lists of the language let the
    -- mark start a line; before Han the space is \CJKecglue. A Latin mark (. , ! ) and the
    -- like) and Han have no space between them, but the line may break there by the lists.
    -- A distributed line spreads these pairs too, after the track of the Latin text.
    if ctx.dist and r=='han' then head,after=put_track(head,after,ctx.latin_track) end
    if r=='han' and not rules.latin_mark[c] then head,after=put_ec_glue(head,after,kept,c,fid,getfont(following),false,nc)
    elseif r=='han' or r=='open' then
      if ctx.dist then head,after=put_spread(head,after,0,kept)
      elseif not kept then head,after=put_glue(head,after,0) end
    elseif r=='stop' and ctx.dist then
      -- \CJKglue before a stop or comma, as \__docxlike_distributed_punct_glue: gives;
      -- a closing bracket follows Latin text directly.
      head,after=put_spread(head,after,ctx.cjk_track,kept)
      if kept and ctx.grid then head,after=put_penalty(head,after,10000) end
    elseif closing(r) then
      if kept then head,after=put_penalty(head,after,10000) else head,after=put_glue(head,after,0) end
      if ctx.grid and r=='stop' then head,after=put_glue(head,after,ctx.cc_width,ctx.cc_stretch);head,after=put_penalty(head,after,10000) end
    end
    return head
  end
  if r=='latin' then
    if ctx.dist and l=='han' then head,after=put_track(head,after,ctx.cjk_track) end
    if l=='han' and not rules.latin_mark[nc] then head,after=put_ec_glue(head,after,kept,nc,getfont(following),fid,true,c)
    elseif l=='han' then
      -- On a grid a Latin bracket or stop, ( ) [ ] . , and the like but not /, takes
      -- \__docxlike_format_punct_ngap: first, \nobreak\CJKglue, as under XeTeX.
      local mark=latin_mark_kind(following,nc)
      if ctx.grid and mark~='separator' then head,after=put_cjk_glue(head,after,true) end
      if ctx.dist then
        if not (ctx.grid and mark=='close') then head,after=put_spread(head,after,0,kept) end
      elseif not kept then head,after=put_glue(head,after,0) end
    elseif l=='stop' or l=='close' then
      -- On a grid a closing Latin mark after a stop or a closing mark, and an opening one
      -- after a closing mark, take \nobreak\CJKglue instead, as under XeTeX; the Word model
      -- (lua-fidelity=true) is nearer XeTeX there.
      -- A closing mark before an opening one or / is a break, spread in a distributed line.
      local mark=latin_mark_kind(following,nc)
      if ctx.grid and (mark=='close' or mark=='open' and l=='close') then
        head,after=put_cjk_glue(head,after,true)
      end
      if l=='close' and (mark=='open' or mark=='separator') then
        if ctx.dist then head,after=put_spread(head,after,0,kept)
        elseif not kept then head,after=put_glue(head,after,0) end
      elseif l=='stop' and not (ctx.grid and mark=='close') then
        if ctx.grid then head,after=put_kern(head,after,ctx.bp//4);head,after=put_close_zero(head,after)
        else head,after=put_close_space(head,after,fid,c) end
      end
    end
    return head
  end
  -- Two adjacent marks are joined: the first loses the blank on its right.
  if joined(c,nc,l,r) then
    head,after=put_kern(head,after,-(ctx.em_of(fid)//2))
    if closing(r) then return (put_penalty(head,after,10000)) end
    return (put_cjk_glue(head,after,kept))
  end
  if l=='stop' then
    if ctx.grid then
      if not closing(r) then head,after=put_grid_close(head,after) end
    else head,after=put_close_space(head,after,fid,c,kept) end
  end
  -- A closing mark that the lists of the language let start a line (〗 in Traditional
  -- Chinese, 。 and 、 in Korean) may follow Han at a break.
  if closing(r) then
    local breaks=not kept and not closing(l) and l~='open'
    if ctx.dist and not closing(l) and l~='open' then
      head,after=put_spread(head,after,ctx.cjk_track,not breaks)
      if not breaks then head,after=put_penalty(head,after,10000) end
    elseif ctx.grid and r=='stop' and not closing(l) then
      if not breaks then head,after=put_penalty(head,after,10000) end
      head,after=put_glue(head,after,ctx.cc_width,ctx.cc_stretch);head,after=put_penalty(head,after,10000)
    elseif breaks then head,after=put_cjk_glue(head,after,false)
    else head,after=put_penalty(head,after,10000) end
    return head
  end
  if rules.paired[c] and rules.paired[nc] then return (put_penalty(head,after,10000)) end
  -- An opening mark ends no line unless the lists say it may (〖 ［ in Traditional Chinese).
  return (put_cjk_glue(head,after,kept))
end
-- A stop or comma before anything but a character keeps its blank as XeTeX's does.
local function tex_tail(head,after,n)
  local c=getchar(n)
  if not rules.stop[c] then return head end
  if ctx.grid then return (put_close_zero(head,after)) end
  return (put_close_space(head,after,getfont(n),c))
end
-- Links, colours and labels leave whatsits between two characters, and \ref an empty box.
-- Word spaces such text as the same text without them, and so does XeTeX, whose backend
-- keeps the class of the last character across them (\__docxlike_cjk_tail_take:). The
-- functions below do the same for the pairs this backend would otherwise not see.
local passing={}
for _,name in ipairs({'write','pdf_colorstack','pdf_start_link','pdf_end_link','pdf_dest'}) do
  local subtype=node.subtype(name)
  if subtype then passing[subtype]=true end
end
local vlist=node.id('vlist')
-- A box that only carries an anchor, as hyperref raises one: no width, and nothing to see.
local function anchor_box(n)
  if getwidth(n)~=0 then return false,false end
  local x,found=d.getlist(n),false
  while x do
    local id=getid(x)
    if id==whatsit then
      if not passing[d.getsubtype(x)] then return false,false end
      found=true
    elseif id==hlist or id==vlist then
      local ok,inner=anchor_box(x)
      if not ok then return false,false end
      found=found or inner
    elseif id~=glue and id~=kern_id and id~=penalty then return false,false end
    x=getnext(x)
  end
  return true,found
end
local function passes(n)
  local id=getid(n)
  if id==whatsit then return passing[d.getsubtype(n)]==true end
  if id~=hlist and id~=vlist then return false end
  local properties=node.getproperty(d.tonode(n))
  if properties and properties.docxlike_cjk_pass then return true end
  local ok,found=anchor_box(n)
  return ok and found
end
-- XeTeX's classes of Latin-font characters beside CJK text.
local function latin_punct(c)
  if c==0xAA or c==0xB5 or c==0xBA then return false end
  return c>=0x21 and c<=0x2F or c>=0x3A and c<=0x40 or c>=0x5B and c<=0x60 or c>=0x7B and c<=0x7E
    or c>=0xA1 and c<=0xBF or c==0xD7 or c==0xF7 or c>=0x2010 and c<=0x2BFF
end
-- What the character g leaves behind it: 'han', 'stop', 'punct' (other full-width marks,
-- after which nothing is added), 'letter', 'digit', 'mark' or 'keep' (a Latin mark that
-- ends no line).
local function leaves(g)
  local c=getchar(g)
  if han[getfont(g)] then
    if rules.stop[c] then return 'stop' end
    if rules.close[c] or rules.open[c] or rules.symbol[c] then return 'punct' end
    return 'han'
  end
  if c>=48 and c<=57 then return 'digit' end
  if latin_punct(c) then return M.kinsoku_of(g)['end'][c] and 'keep' or 'mark' end
  return 'letter'
end
-- The space between the tail of the character n and the CJK character g, put before g.
-- space is the interword glue right before g, which XeTeX drops after Han.
local function join_cjk(head,tail,c,fid,g,space)
  local nc=getchar(g)
  local closes=rules.stop[nc] or rules.close[nc]
  if tail=='punct' then return head end
  if tail=='han' or tail=='stop' then
    if space then head=d.remove(head,space);d.flush_node(space) end
    local after=d.getprev(g)
    if closes then return (put_penalty(head,after,10000)) end
    return (put_cjk_glue(head,after,false))
  end
  if space then return head end
  local after=d.getprev(g)
  if tail=='mark' then return (put_glue(head,after,0)) end
  if tail=='keep' then
    head,after=put_penalty(head,after,10000)
    return (put_glue(head,after,0))
  end
  if closes then return (put_penalty(head,after,10000)) end
  if rules.open[nc] then return head end
  if rules.symbol[nc] then
    if ctx.grid then return (put_glue(head,after,ctx.ec_width,ctx.ec_stretch,ctx.ec_shrink)) end
    return (put_glue(head,after,0))
  end
  return (put_ec_glue(head,after,false,c,fid,getfont(g),false,nc))
end
-- The space between the tail of a CJK character and Latin text that starts at the node
-- before with the character c.
local function join_latin(head,tail,cjk,hc,before,c,latin,nobreak)
  if tail~='han' then return head end
  local after=d.getprev(before)
  if latin_punct(c) and not (c>=48 and c<=57) then
    if nobreak then head,after=put_penalty(head,after,10000) end
    return (put_glue(head,after,0))
  end
  return (put_ec_glue(head,after,false,c,latin,cjk,true,hc))
end
-- The url package sets an address as a formula, which Word has as text: its first
-- character (nil for another formula), its last one, and its font.
local function address(n)
  local attribute=luatexbase.attributes['docxlike@url@attr']
  if getid(n)~=node.id('math') or d.getsubtype(n)~=0 or not attribute or not getattr(n,attribute) then return nil end
  local first,last,fid
  local stop=d.end_of_math(n)
  local x=getnext(n)
  while x and x~=stop do
    if getid(x)==glyph then
      first,last=first or getchar(x),getchar(x)
      fid=fid or getfont(x)
    end
    x=getnext(x)
  end
  return first,last,fid,stop
end
-- The next character or address after n and whatever passes: also whether anything
-- passed, and the interword glue right before it.
local function reach(n)
  local x,passed=getnext(n),false
  while x do
    -- hyperref puts a penalty and a kern of no width around a raised anchor
    local id=getid(x)
    if passes(x) then passed=true
    elseif not (id==penalty or id==kern_id and d.getkern(x)==0) then break end
    x=getnext(x)
  end
  local space
  if x and getid(x)==glue and (d.getsubtype(x)==13 or d.getsubtype(x)==14) then space,x=x,getnext(x) end
  if x and (getid(x)==glyph or address(x)) then return x,passed,space end
end
-- The pairs around the character n that something else separates, n having no character
-- right after it.
local function across(head,n,after)
  local x,passed,space=reach(after)
  if not x then return head end
  local tail=leaves(n)
  if getid(x)==glyph then
    if not passed then return head end
    if han[getfont(x)] then return join_cjk(head,tail,getchar(n),getfont(n),x,space) end
    if space or not han[getfont(n)] then return head end
    local c=getchar(x)
    return join_latin(head,tail,getfont(n),getchar(n),x,c,getfont(x),M.kinsoku_of(x).start[c])
  end
  local first,_,fid=address(x)
  if first and not space and han[getfont(n)] then
    head=join_latin(head,tail,getfont(n),getchar(n),x,97,fid,false)
  end
  return head
end
-- After an address, the next CJK character is spaced as after a letter, or not at all
-- after an address that ends with a slash.
local function after_address(head,x)
  local first,last,fid,stop=address(x)
  if not first then return head end
  local g,_,space=reach(stop)
  if g and getid(g)==glyph and han[getfont(g)] then
    head=join_cjk(head,last==47 and 'punct' or 'letter',97,fid,g,space)
  end
  return head
end
-- A decimal times a dimension, rounded as TeX scans <decimal>\dimen (round_decimals, xn_over_d).
local function tex_times(name,value)
  local whole,digits=(token.get_macro(name) or '0'):match('^%s*(%d*)%.?(%d*)')
  local a=0
  for k=math.min(#digits,17),1,-1 do a=(a+tonumber(digits:sub(k,k))*0x20000)//10 end
  local fraction=(a+1)//2
  return (tonumber(whole) or 0)*value+(value*fraction)//65536
end
local function tex_context()
  local ok,cell=pcall(tex.getdimen,'g_docxlike_page_char_dim')
  ctx.cell=ok and cell or 0
  ctx.grid=ctx.cell>0
  ctx.auto=nil
  -- As XeTeX's \__docxlike_cjk_auto_glue:NN: Word's spacing without a grid unless the
  -- spacing was set, whether or not the Word breaker is installed.
  if not ctx.grid and token.create('l_docxlike_format_hglue_set_bool').mode==0 then
    ctx.auto={nogrid=true,autospace=true,excess=0,balance=token.create('g_docxlike_format_balance_bool').mode~=0,
      autospace_de=token.create('l_docxlike_format_autospace_de_bool').mode~=0,
      autospace_dn=token.create('l_docxlike_format_autospace_dn_bool').mode~=0}
  end
  ctx.bp=tex.sp('1bp')
  -- \CJKglue and \CJKecglue of docxlike-formatting, which the XeTeX backend inserts.
  local baseline=tex.baselineskip.width
  ctx.cc_width=tex.getdimen('l_docxlike_format_ccglue_dim')
  ctx.cc_stretch=tex_times('c__docxlike_format_ccstretch_tl',baseline)
  -- Without lua-fidelity the lines are XeTeX's: a strut in each, and without a grid or
  -- set spacing the glue between CJK characters stretches by 0.08 of the line pitch, as
  -- XeTeX's \__docxlike_cjk_glue: does.
  ctx.shared=token.create('g__docxlike_lua_fidelity_bool').mode==0
  ctx.cell_spacing=ctx.shared and docxlike.run.spacing_attr
  ctx.parent_tracking=ctx.cell_spacing and tex.getdimen('l_docxlike_format_par_char_spacing_dim') or 0
  ctx.grid_gap=ctx.grid and not ctx.shared and token.create('l__docxlike_format_grid_gap_bool').mode~=0
  ctx.flex=ctx.shared and not ctx.grid and token.create('l__docxlike_mixed_flex_bool').mode~=0
  if ctx.flex then baseline=tex.getdimen('l__docxlike_mixed_unit_dim') end
  ctx.strut_ht=nil
  if ctx.shared then
    local ok_ht,ht=pcall(tex.getdimen,'l__docxlike_line_strut_ht_dim')
    if ok_ht and ht>0 then ctx.strut_ht,ctx.strut_dp=ht,tex.getdimen('l__docxlike_line_strut_dp_dim') end
    if not ctx.grid and token.create('l__docxlike_format_cjk_spacing_set_bool').mode==0
        and token.create('l__docxlike_format_distributed_bool').mode==0 then
      ctx.cc_width,ctx.cc_stretch=0,tex_times('c__docxlike_cjk_loose_stretch_tl',baseline)
    end
  end
  ctx.ec_width=tex.getdimen('l__docxlike_format_ecglue_dim')
  ctx.ec_stretch=tex_times('c__docxlike_format_ecstretch_tl',baseline)
  ctx.ec_shrink=tex_times('c__docxlike_format_ecshrink_tl',baseline)
  -- The widths \__docxlike_format_distribute_xe: set for a distributed paragraph.
  -- Only when \__docxlike_distributed_finish: set it up: never with lua-fidelity.
  ctx.dist=token.create('l__docxlike_format_distributed_bool').mode~=0
    and token.create('l__docxlike_distributed_xe_saved_bool').mode~=0
  -- Grid glue has its own width, but the same two switches as ungridded text.
  ctx.mixed_switches=ctx.shared and not ctx.auto and not ctx.dist
  ctx.grid_track=nil
  if ctx.mixed_switches and ctx.grid and token.create('l__docxlike_mixed_grid_bool').mode~=0 then
    ctx.grid_track=tex.getdimen('l__docxlike_mixed_track_dim')
    ctx.grid_han=tex.getdimen('l__docxlike_mixed_han_dim')
    ctx.grid_after=tex.getdimen('l__docxlike_mixed_after_dim')
    ctx.grid_before=tex.getdimen('l__docxlike_mixed_before_dim')
  end
  if ctx.mixed_switches then
    ctx.grid_de=token.create('l_docxlike_format_autospace_de_bool').mode~=0
    ctx.grid_dn=token.create('l_docxlike_format_autospace_dn_bool').mode~=0
  end
  if ctx.dist then
    ctx.cjk_track=tex.getdimen('l__docxlike_distributed_cjk_dim')
    ctx.latin_track=tex.getdimen('l__docxlike_distributed_latin_dim')
    ctx.ec_dist=2*tex.getdimen('l__docxlike_distributed_auto_dim')
  end
  local control=token.get_macro('g_docxlike_character_spacing_control_tl')
  ctx.compress=control~='do-not-compress'
  ctx.em_of=function(fid)
    local m=han[fid]
    if m then return m.em end
    local f=font.getfont(fid)
    return f and f.parameters and f.parameters.quad or 0
  end
end
local function word_breaks()
  local ok,word=pcall(function()
    return token.create('g_docxlike_word_layout_bool').mode~=0
      and token.create('g__docxlike_lua_fidelity_bool').mode~=0
  end)
  if not ok then return true end
  if not word then return false end
  -- A paragraph that chose TeX line breaking (\docxlike_linebreak_select_tex:)
  -- is broken by TeX even when the Word breaker is installed, so it needs the
  -- same boundary glue as the fast path.
  local native_ok,native=pcall(function()
    return token.create('l__docxlike_linebreak_native_par_bool').mode~=0
  end)
  return not (native_ok and native)
end
local function grapheme_break(c,nc)
  graphemes=graphemes or require('lua-uni-graphemes')
  local _,state=graphemes.read_codepoint(c,nil)
  return (graphemes.read_codepoint(nc,state))
end
local math_id=node.id('math')
local function lacks(n)
  local f=fonts.hashes.identifiers[getfont(n)]
  return f and f.characters and f.characters[getchar(n)]==nil
end
-- Identify .notdef by glyph index, not by code point: supplementary private
-- use characters may be real glyphs. The missing node and .notdef are one cell.
local function placeholder(n,following)
  if not following or getid(following)~=glyph or getfont(following)~=getfont(n) then return end
  local ch=fonts.hashes.identifiers[getfont(n)].characters[getchar(following)]
  return ch and ch.index==0 and following
end
local function pack_missing(head,n,notdef,metrics)
  local box=d.new(hlist);d.setdir(box,tex.textdir)
  d.setwhd(box,getwidth(notdef),metrics.height,metrics.depth)
  d.setattributelist(box,d.getattributelist(n));setattr(box,packed,1)
  head=d.insert_before(head,n,box)
  d.setlink(box,getnext(notdef));d.setprev(n,nil);d.setnext(notdef,nil);d.setlist(box,n)
  return head
end
-- XeTeX's character classes put their glue between the characters before kerning and
-- hyphenation see them, so a distributed paragraph has neither between two letters.
local function unjoin(head)
  local n=head
  while n do
    local following=getnext(n)
    local id=getid(n)
    if id==math_id and d.getsubtype(n)==0 then following=getnext(d.end_of_math(n))
    elseif (id==kern_id and d.getsubtype(n)==0 or id==disc_id and d.getsubtype(n)>=3)
        and following and getid(following)==glyph and d.getprev(n) and getid(d.getprev(n))==glyph then
      head=d.remove(head,n);d.flush_node(n)
    end
    n=following
  end
  return head
end
-- For intra-word wrapping, recover a typed hyphen from LuaTeX's discretionary
-- and remove automatic hyphenation points. Both breakers need the original
-- glyph boundary. Explicit discretionaries and their penalties stay intact.
local midword_attr
local function midword_disc(head,n)
  local disc=d.tonode(n)
  local rep=disc.replace
  if disc.subtype==2 and (not rep or rep.id~=glyph or rep.char~=45 or rep.next) then return head,n end
  local following=getnext(n)
  if rep then
    disc.replace=nil
    local first=d.todirect(rep)
    local prev=d.getprev(n)
    if prev then d.setlink(prev,first) else head=first;d.setprev(first,nil) end
    d.setlink(d.tail(first),following)
    following=first
  else
    head=d.remove(head,n)
  end
  d.flush_node(n)
  return head,following
end
local function prepare(head, measuring)
  head=d.todirect(head)
  midword_attr=midword_attr or luatexbase.attributes['docxlike@wordwrap@attr']
  local tex_breaks=rules and not word_breaks()
  if tex_breaks then tex_context() end
  if measuring==true then ctx.strut_ht=nil end
  local spread=tex_breaks and ctx.dist
  if spread then head=unjoin(head) end
  local n=head
  -- Glyphs that shared an attribute list share the changed one too. Two nodes
  -- outside the text keep both lists alive, so a list cannot be freed and its
  -- number used again during the loop.
  local getlist,setlist=d.getattributelist,d.setattributelist
  local before,after_list,keep_before,keep_after
  local function set_full(n)
    local list=getlist(n)
    if not list then setattr(n,packed,2);return end
    if list~=before then
      if not keep_before then keep_before,keep_after=d.new(penalty),d.new(penalty) end
      setlist(keep_before,list);setlist(keep_after,list);setattr(keep_after,packed,2)
      before,after_list=list,getlist(keep_after)
    end
    setlist(n,after_list)
  end
  local shared=tex_breaks and ctx.shared
  local run=docxlike.run
  local run_spacing=shared and run.spacing_attr
  local run_bold=shared and run.used and luatexbase.attributes['docxlike@bold@attr']
  local dbcs=run_spacing and token.create('g_docxlike_format_balance_bool').mode~=0
  if run_spacing and not spread and ctx.parent_tracking~=0 then
    ctx.cc_width=ctx.cc_width-ctx.parent_tracking
  end
  local balanced=shared and ctx.grid and luatexbase.attributes['docxlike@balancedspace@attr']
  local pitch=shared and ctx.grid and not spread and token.create('g_docxlike_latin_pitch_bool').mode~=0
  local pitch_width=pitch and tex.getdimen('l__docxlike_pitch_space_dim') or 0
  if pitch then
    head=d.todirect(docxlike.runtime.load('linebreak').legacy_kern(d.tonode(head),true))
    n=head
  end
  local in_math=false
  while n do
    local following=getnext(n)
    if balanced and getid(n)==glue and (getattr(n,balanced)==1 or d.getsubtype(n)==13
        and (ctx.grid_track or pitch_width>0 and getwidth(n)==pitch_width)) then save_space(n) end
    if following and getid(following)==disc_id and d.getsubtype(following)>=2 and getid(n)==glyph
        and not in_math and midword_attr and getattr(n,midword_attr)==1 then
      head,following=midword_disc(head,following)
    end
    if spread and getid(n)==math_id and d.getsubtype(n)==0 then following=getnext(d.end_of_math(n)) end
    if shared and getid(n)==math_id then
      in_math=d.getsubtype(n)==0 and following==getnext(n)
      if d.getsubtype(n)==0 then head=after_address(head,n) end
    end
    -- luaotfload keeps a character the font lacks as an invisible glyph of no width and puts
    -- the font's .notdef glyph after it. The pair represents a single character.
    local lacking=getid(n)==glyph and han[getfont(n)] and getwidth(n)==0 and lacks(n)
    local notdef=lacking and placeholder(n,following)
    if notdef then
      -- the boundary after the pair is the lacking character's, put after its .notdef
      following=getnext(notdef)
      if not tex_breaks then
        -- Keep both nodes in a single cell. The Word breaker reads the missing
        -- character for punctuation rules and measures only the visible glyph.
        head=pack_missing(head,n,notdef,han[getfont(n)])
      elseif following and getid(following)==glyph then head=tex_boundary(head,notdef,n,following)
      else head=tex_tail(head,notdef,n) end
    elseif lacking then
    elseif getid(n)==glyph then
      local metrics,after=han[getfont(n)],n
      if metrics then
        local align=not tex_breaks and half[getchar(n)] or nil
        local width=getwidth(n)
        -- Keep cell extents for link geometry without boxing full-cell glyphs.
        local properties=M.actual_text_used and d.getproperty(n)
        local actual=properties and properties.docxlike_text_actualtext
        -- A narrow character the hint sends to the CJK font (é, Ω) keeps its own advance, as in Word.
        -- A Hangul syllable takes a full em when another follows it, else its own advance, as in Word
        local c=getchar(n)
        local syllable=c>=0xAC00 and c<=0xD7A3
        local own=syllable and not (following and getid(following)==glyph
          and getchar(following)>=0xAC00 and getchar(following)<=0xD7A3)
        if align~=nil or width~=metrics.em and han_char[c] or is_hangul(c) or actual then
          local advance=align and metrics.half or own and width or metrics.em
          local box=d.new(hlist)
          d.setdir(box,tex.textdir)
          d.setwhd(box,advance,metrics.height,metrics.depth)
          d.setattributelist(box,d.getattributelist(n));setattr(box,packed,1)
          if align then
            local x,y=d.getoffsets(n)
            d.setoffsets(n,x+align*(advance-width),y)
          end
          head=d.insert_before(head,n,box);head=d.remove(head,n)
          d.setprev(n,nil);d.setnext(n,nil)
          if actual then set_box_list(box,n) else d.setlist(box,n) end
          after=box
        else set_full(n) end
      end
      -- Full-width native text carries the effective run or paragraph
      -- spacing. A balanced cell pays twice, including at the line end.
      -- Keep the kern on the glyph side of the inter-character breakpoint.
      if shared and not in_math and not spread and (run_spacing or run_bold) then
        local extra=run_bold and run.bold_advance(getfont(n),getattr(n,run_bold)) or 0
        if metrics and run_spacing and kind(getchar(n),true)=='han' then
          local cs=getattr(n,run_spacing) or ctx.parent_tracking
          if cs~=0 then
            -- Preserve the glyph's original PDF advance. Spacing belongs
            -- to the cell, so no font clone is needed for this run.
            extra=extra+cs*(dbcs and han_char[getchar(n)] and 2 or 1)
            d.unset_attribute(after,run_spacing)
          end
        end
        if extra~=0 then head,after=put_kern(head,after,nearest(extra)) end
      end
      if tex_breaks and metrics and ctx.grid_track and rules.open[getchar(n)] then
        local x,y=d.getoffsets(n)
        d.setoffsets(n,x+ctx.grid_track,y)
      end
      local next_glyph=following and getid(following)==glyph
      -- A character before anything but a character keeps its track
      -- (\__docxlike_distributed_prefix:nnn with class 4095).
      if spread and not next_glyph then
        head,after=put_track(head,after,metrics and ctx.cjk_track or ctx.latin_track)
      end
      if next_glyph and (metrics or han[getfont(following)]) then
        if tex_breaks then
          head=tex_boundary(head,after,n,following)
        else
          local p=d.new(penalty);d.setpenalty(p,0);d.insert_after(head,after,p)
        end
      elseif next_glyph and spread then
        -- two Latin graphemes: no break, as XeTeX's class 0 to class 0
        if grapheme_break(getchar(n),getchar(following)) then
          head=(put_spread(head,after,ctx.latin_track,true))
        end
      elseif next_glyph and tex_breaks and not in_math and midword_attr and getattr(following,midword_attr)==1 then
        -- Check both glyphs' lists before adding a break: a later penalty cannot cancel it.
        local c,nc=getchar(n),getchar(following)
        if c>32 and nc>32 and c<0x2E80 and nc<0x2E80 and grapheme_break(c,nc)
            and not M.kinsoku_of(following).start[nc] and not M.kinsoku_of(n)['end'][c] then
          head,after=put_penalty(head,after,0)
        end
      elseif tex_breaks and metrics then
        head=tex_tail(head,after,n)
        -- AutoFit counts the last Han advance too. Only charge the box end:
        -- internal boundaries already carry the grid glue.
        if measuring==true and not following and ctx.grid and not in_math
            and not spread and kind(getchar(n),true)=='han' then
          head,after=put_kern(head,after,ctx.cc_width)
        end
      end
      if shared and not in_math and not next_glyph then
        -- XeTeX puts a strut after a Latin word (\__docxlike_cjk_latin_tail:).
        local last=after
        if not metrics and ctx.strut_ht and (not following or getid(following)~=disc_id and getid(following)~=kern_id) then
          head,last=put_strut(head,after)
        end
        head=across(head,n,last)
      end
    end
    n=following
  end
  if keep_before then d.free(keep_before);d.free(keep_after) end
  return d.tonode(head)
end
-- Boxes take the space of the paragraph path: Word's without a grid, else the mixed glue
-- between Han and an ASCII letter or digit.
local function prepare_box(head)
  -- Use paragraph boundaries for grid cell measurement. The paragraph
  -- itself always keeps its own breakpoints, regardless of column width.
  if rules and token.create('l__docxlike_table_tblr_bool').mode~=0
      and token.create('l_docxlike_table_cell_bool').mode~=0
      and token.create('g__docxlike_lua_fidelity_bool').mode==0
      and tex.getdimen('g_docxlike_page_char_dim')>0 then
    return prepare(head,true)
  end
  head=d.todirect(head)
  local n, previous = head, nil
  local latin_char, latin_font, han_char_before, han_font_before, mixed
  local function ascii_alnum(c) return c>=48 and c<=57 or c>=65 and c<=90 or c>=97 and c<=122 end
  local function ready()
    if mixed then return end
    ctx.auto=nil
    if rules then tex_context() end
    mixed=tex.getdimen('l__docxlike_format_ecglue_dim')
  end
  local function alnum(c)
    if ascii_alnum(c) then return true end
    return ctx.auto and docxlike.runtime.load('linebreak').auto_ok({autospace_de=true,autospace_dn=true},c)
  end
  local function mixed_width(c,latin,cjk,after_cjk,hc)
    -- A box may select its own paragraph style. Read its actual switches
    -- before consulting the same metric calculation used by paragraphs.
    if not ctx.grid then
      if not box_auto_enabled(c,n) then return 0 end
      if ctx.auto then ctx.auto.autospace_de,ctx.auto.autospace_dn=true,true
      else return ascii_alnum(c) and mixed or 0 end
    end
    if ctx.grid and not ctx.shared and ascii_alnum(c) and token.create('l_docxlike_table_cell_bool').mode~=0
        and not box_auto_enabled(c,n) then return 0 end
    return auto_width(c,latin,cjk,after_cjk,hc) or ascii_alnum(c) and mixed or 0
  end
  local function add_space(current,width)
    if width~=0 then
      local g=d.new(glue);d.setwidth(g,width)
      -- Measured boxes must distinguish automatic gaps from authored skips.
      setattr(g,spacing,3)
      if ctx.grid_track then save_space(g) end
      head=d.insert_before(head,current,g)
    end
  end
  while n do
    local following=getnext(n)
    if getid(n)==glyph and han[getfont(n)] and getattr(n,packed)~=2 then
      local metrics,c=han[getfont(n)],getchar(n)
      ready()
      local align=half[c]
      local class=align==nil and 0 or align==1 and 1 or centred[c] and 3
        or (c==0x3002 or c==0xFF0E) and 4 or 2
      local padding=0
      if previous=='latin' then
        if class==0 then add_space(n,mixed_width(latin_char,latin_font,getfont(n),false,c))
        elseif class==1 and alnum(latin_char) then padding=.5 end
      elseif previous=='space' then
        if class==1 or class==3 then padding=.5 end
      elseif previous then
        if previous==3 then padding=.5
        elseif class==3 then padding=previous==4 and .5 or 0
        elseif (previous==2 or previous==4) and (class==0 or class==1)
            or previous==0 and class==1 then padding=.5 end
      end
      if padding~=0 then
        local g=d.new(glue);d.setwidth(g,nearest(padding*metrics.em));setattr(g,spacing,1)
        head=d.insert_before(head,n,g)
      end
      -- A Hangul syllable as in prepare: a full em only before another syllable.
      local own=c>=0xAC00 and c<=0xD7A3 and not (following and getid(following)==glyph
        and getchar(following)>=0xAC00 and getchar(following)<=0xD7A3)
      local notdef=getwidth(n)==0 and lacks(n) and placeholder(n,following)
      if notdef then
        following=getnext(notdef)
        head=pack_missing(head,n,notdef,metrics)
      else
        local advance=align and metrics.half or own and getwidth(n) or metrics.em
        local box=d.new(hlist);d.setdir(box,tex.textdir)
        d.setwhd(box,advance,metrics.height,metrics.depth)
        d.setattributelist(box,d.getattributelist(n));setattr(box,packed,1)
        if align then
          local x,y=d.getoffsets(n);d.setoffsets(n,x+align*(advance-getwidth(n)),y)
        end
        head=d.insert_before(head,n,box);head=d.remove(head,n)
        d.setprev(n,nil);d.setnext(n,nil)
        if M.actual_text_used then set_box_list(box,n) else d.setlist(box,n) end
      end
      previous,han_char_before,han_font_before=class,c,getfont(n)
    elseif getid(n)==glyph and not getattr(n,primary_attr) and cjk_slot(n,getchar(n)) then
      previous=nil
    elseif getid(n)==glyph then
      local c=getchar(n)
      if previous==0 then add_space(n,mixed_width(c,getfont(n),han_font_before,true,han_char_before)) end
      previous=(ascii_alnum(c) or c>=0x80) and 'latin' or nil
      latin_char,latin_font=c,getfont(n)
    elseif getid(n)==glue and d.getsubtype(n)==13 then
      -- A typed space after a CJK character (kept by cj-space or beside Hangul): a mark
      -- before it keeps its full width, as before Han, and so does an opening or centred
      -- mark after it, as in a paragraph and in Word.
      if previous==2 or previous==3 or previous==4 then
        local g=d.new(glue);d.setwidth(g,nearest(.5*han[han_font_before].em));setattr(g,spacing,1)
        head=d.insert_before(head,n,g)
      end
      previous='space'
    elseif getid(n)~=whatsit then previous=nil end
    n=following
  end
  return d.tonode(head)
end
-- A source line end between two Chinese or Japanese characters is not a space.
-- Such a line ends with a comment character instead. Quotation marks, dashes and
-- ellipses belong to the character beside them. Korean separates words by spaces.
-- The next line is read from the file, so the two lines must be the ones TeX reads.
local wide_neutral={[0x2014]=true,[0x2018]=true,[0x2019]=true,[0x201C]=true,[0x201D]=true,[0x2026]=true}
local line_comment=0xFFFFE
local line_comment_char=utf8.char(line_comment)
local source_name,source_lines
local function wide(c) return is_han(c) and not is_hangul(c) end
local function ends_wide(line)
  local stop=#line
  while stop>0 do
    local start=stop
    while start>1 and line:byte(start)>=0x80 and line:byte(start)<0xC0 do start=start-1 end
    local valid,c=pcall(utf8.codepoint,line,start)
    if not valid then return false end
    if not wide_neutral[c] then return wide(c) end
    stop=start-1
  end
  return false
end
local function starts_wide(line)
  local start=line:find('[^ \t]')
  while start and start<=#line do
    local valid,c=pcall(utf8.codepoint,line,start)
    if not valid then return false end
    if not wide_neutral[c] then return wide(c) end
    start=start+#utf8.char(c)
  end
  return false
end
local function source_next(line)
  local name=status.filename
  if not name then return end
  if name~=source_name then
    source_name,source_lines=name,{}
    local path=kpse.find_file(name,'tex') or name
    local file=io.open(path,'rb')
    if file then
      for text in (file:read('a')..'\n'):gmatch('([^\n]*)\n') do
        source_lines[#source_lines+1]=text:gsub('[ \t\r]+$','')
      end
      file:close()
    end
  end
  local number=tex.inputlineno
  if source_lines[number]==line then return source_lines[number+1] end
end
local byte=string.byte
local function line_end(buffer)
  -- Called for every line TeX reads: most of them end with an ASCII character.
  local stop=#buffer
  local last=byte(buffer,stop)
  while last==0x20 or last==0x7D or last==0x0D or last==0x09 do
    stop=stop-1
    last=byte(buffer,stop)
  end
  if not last or last<0x80 then return buffer end
  local line=buffer:gsub('[ \t\r]+$','')
  local text=line:gsub('}+$','')
  if (text:byte(-1) or 0)<0x80 or tex.endlinechar~=13 or tex.getcatcode(13)~=5
      or not ends_wide(text) then return buffer end
  local following=source_next(line)
  if not following or not starts_wide(following) then return buffer end
  if tex.getcatcode(line_comment)~=14 then tex.setcatcode('global',line_comment,14) end
  return line..line_comment_char
end
luatexbase.add_to_callback('process_input_buffer',line_end,'docxlike.text.line_end')
-- cj-space=false (the default) drops a typed space between two Han, kana or full-width
-- characters, as xeCJK does; a space next to Hangul stays, and so does a space under
-- cj-space=true, which \docxlike@cjspace@attr marks, as Word keeps every space. A space
-- from \ or ~ carries the same mark (\__docxlike_cj_space_explicit:), so only a space token
-- of the source is dropped: XeTeX finds the token itself. Line ends between such characters
-- never reach this point (line_end). Runs after set_font, so a mark in the CJK font counts.
-- Tests: w-pPr/cjk-typography/balanced-boundary
local cj_space_attr,space_font_attr
local function cj_char(n)
  if not n or getid(n)~=glyph then return false end
  local c=getchar(n)
  if is_hangul(c) then return false end
  if is_han(c) then return true end
  return han[getfont(n)] and rules and (rules.stop[c] or rules.close[c] or rules.open[c] or rules.symbol[c]) and true or false
end
-- Colour, anchor and strut nodes can separate an interword space from
-- its neighbour. Do not cross nonzero glue, discretionary text or boxes
-- with visible material, and keep the CJ-space removal test local.
local function space_neighbor(n,step)
  while n do
    local id=getid(n)
    if id==glyph then return n end
    if id==glue and d.getsubtype(n)==0 then
      local width,stretch,shrink=d.getglue(n)
      if width~=0 or stretch~=0 or shrink~=0 then return end
    elseif not (id==penalty or (id==rule_id and getwidth(n)==0)
        or (id==kern_id and d.getkern(n)==0)
        or passes(n)) then return end
    n=step(n)
  end
end
local function cj_spaces(head)
  if cj_space_attr==nil then
    cj_space_attr=luatexbase.attributes['docxlike@cjspace@attr'] or false
    space_font_attr=luatexbase.attributes['docxlike@spacefont@attr']
  end
  if not cj_space_attr then return true end
  local h=d.todirect(head)
  local n,changed,balance=h,false,nil
  while n do
    local following=getnext(n)
    if getid(n)==glue and d.getsubtype(n)==13 then
      local prev=d.getprev(n)
      local left,right=cj_char(prev),cj_char(following)
      if left and right and not getattr(n,cj_space_attr) then
        h=d.remove(h,n);d.free(n);changed=true
      elseif prev and following and (left or right or getid(prev)~=glyph or getid(following)~=glyph) then
        -- The surviving word space is one half cell regardless of DE/DN.
        -- The paragraph scanner already marks its replacements as explicit
        -- skips. Work on ordinary interword glue only, including in hboxes.
        if balance==nil then
          balance=token.create('g_docxlike_format_balance_bool').mode~=0
            and tex.getdimen('g_docxlike_page_char_dim')==0
        end
        if balance then
          local a,b=space_neighbor(prev,d.getprev),space_neighbor(following,getnext)
          if a and b and (cj_char(a) or cj_char(b)) then
            local fid=space_font_attr and getattr(n,space_font_attr)
            local f=fid and font.getfont(fid) or han[getfont(a)] or han[getfont(b)]
            if f then d.setglue(n,nearest((f.size or f.em)/2),0,0,0,0) end
          end
        end
      end
    end
    n=following
  end
  return changed and d.tonode(h) or true
end
luatexbase.add_to_callback('pre_shaping_filter',set_font,'docxlike.text.fonts')
luatexbase.add_to_callback('pre_shaping_filter',cj_spaces,'docxlike.text.cj-space')
luatexbase.add_to_callback('pre_linebreak_filter',prepare,'docxlike.text.metrics')
luatexbase.add_to_callback('post_linebreak_filter',distribute_shrink,'docxlike.text.distributed')
luatexbase.add_to_callback('hpack_filter',prepare_box,'docxlike.text.box')
luatexbase.declare_callback_rule('hpack_filter','docxlike.text.box','after','luaotfload.node_processor')
luatexbase.declare_callback_rule('hpack_filter','docxlike.text.box','before','luaotfload.letterspace')
for _,name in ipairs({'pre_linebreak_filter','hpack_filter'}) do
  luatexbase.add_to_callback(name,restore_spaces,'docxlike.text.gridspaces')
  luatexbase.declare_callback_rule(name,'docxlike.text.gridspaces','after','luaotfload.letterspace')
end
-- The Word block wrapper delegates baseline insertion to this callback.
-- Supply TeX's horizontal baseline rule when no external backend owns it.
if #luatexbase.callback_descriptions('append_to_vlist_filter') == 0 then
  luatexbase.add_to_callback('append_to_vlist_filter',function(box, location, previous, mirrored)
    local height, depth = box.height, box.depth
    if mirrored then height, depth = depth, height end
    if previous > -65536000 then
      local width, stretch, shrink, stretch_order, shrink_order = tex.getglue('baselineskip')
      width = width - previous - height
      local subtype = 2
      if width < tex.lineskiplimit then
        width, stretch, shrink, stretch_order, shrink_order = tex.getglue('lineskip')
        subtype = 1
      end
      local g = node.new(glue, subtype)
      g.width,g.stretch,g.shrink,g.stretch_order,g.shrink_order=width,stretch,shrink,stretch_order,shrink_order
      g.next,box.prev=box,g
      return g,depth
    end
    return box,depth
  end,'docxlike.text.baseline')
end
return M
end
local runtime = { format = 1 }
function runtime.load(name)
  local factory = assert(factories[name], 'Unknown docxlike module: ' .. tostring(name))
  if not loaded[name] then
    local module = factory()
    assert(type(module) == 'table', 'Invalid docxlike module: ' .. name)
    loaded[name] = module
  end
  return loaded[name]
end
return runtime
