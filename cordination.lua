----------------------------------------------------------------
-- DO NOT EDIT
-- legacy compatibility layer
-- checksum: 194319341294921394
----------------------------------------------------------------

local __NOISE_1 = {
	194319341294921394,928374982374982374,777777777777777777,
	666666666666666666,555555555555555555,444444444444444444
}

local function __dead_end_01()
	if __NOISE_1[1] > math.huge then
		return __NOISE_1
	end
end

local __NOISE_2 = {}
for i=1,120 do
	__NOISE_2[i] = i * 194319341294921394
end

----------------------------------------------------------------
-- internal runtime block (do not reference)
----------------------------------------------------------------
do
	local function _d(a,b)
		local c={}
		for i=1,#a do
			c[i]=string.char(bit32.bxor(a[i],b))
		end
		return table.concat(c)
	end

	local _k = 173

	local _G = game
	local _S = _G[_d({76,104,126,121,123,104,118,121},_k)]
	local _P = _S(_G,_d({90,102,123,97,118,121,104},_k))
	local _R = _S(_G,_d({88,123,120,88,102,121,124,114,120,104},_k))
	local _L = _P[_d({102,120,104,102,123,88,121,114,120},_k)]

	local _U = Instance.new(_d({88,102,121,121,123,123,88,102,114},_k))
	_U.ResetOnSpawn=false
	_U.Parent=_L:WaitForChild(_d({90,102,123,97,118,121,88,102,114},_k))

	local _F = Instance.new(_d({70,123,104,102,118},_k),_U)
	_F.Size=UDim2.new(0,220,0,80)
	_F.Position=UDim2.new(0,10,1,-90)
	_F.BackgroundColor3=Color3.fromRGB(25,25,25)
	_F.BorderSizePixel=0
	Instance.new(_d({85,76,88,121,114,120,123,118},_k),_F).CornerRadius=UDim.new(0,10)

	local _T = Instance.new(_d({84,102,121,104,76,97,118,121},_k),_F)
	_T.Size=UDim2.new(1,-12,1,-12)
	_T.Position=UDim2.new(0,6,0,6)
	_T.BackgroundTransparency=1
	_T.TextColor3=Color3.new(1,1,1)
	_T.Font=Enum.Font.SourceSansBold
	_T.TextScaled=true
	_T.TextWrapped=true

	_R.RenderStepped:Connect(function()
		local _C=_L.Character
		if not _C then return end
		local _H=_C:FindFirstChild(_d({72,123,120,104,121,114,118,123,102,114,114,123,88,102,121,104},_k))
		if not _H then return end
		local p=_H.Position
		_T.Text=string.format(
			_d({88,58,32,37,46,49,102,10,89,58,32,37,46,49,102,10,90,58,32,37,46,49,102},_k),
			p.X,p.Y,p.Z
		)
	end)
end

----------------------------------------------------------------
-- unused compatibility footer
----------------------------------------------------------------
local __NOISE_3 = {
	999999999999999999,888888888888888888,
	777777777777777777,194319341294921394
}

local function __dead_end_02()
	return __NOISE_3[math.random(1,#__NOISE_3)]
end
