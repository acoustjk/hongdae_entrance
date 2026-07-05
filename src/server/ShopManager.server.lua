local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")

-- [개발자 상품 및 특정 악기 경험치 가산량 매핑 설정]
-- 실제 서비스 시, 로블록스 웹 대시보드에서 생성한 개발자 상품의 ID로 변경하여 사용하세요.
local XP_PRODUCTS = {
	[1234567891] = { Role = "Drum", Amount = 1000 },     -- 베이스드럼 킥 팩 (+1000 Drum XP)
	[1234567892] = { Role = "Guitar", Amount = 1000 },   -- 프리미엄 기타줄 (+1000 Guitar XP)
	[1234567893] = { Role = "Bass", Amount = 1000 },     -- 묵직한 베이스줄 (+1000 Bass XP)
	[1234567894] = { Role = "Keyboard", Amount = 1000 }  -- 고성능 음원 모듈 (+1000 Keyboard XP)
}

-- 결제 완료 수신 처리 함수 (영수증 처리)
local function processReceipt(receiptInfo)
	local playerId = receiptInfo.PlayerId
	local productId = receiptInfo.ProductId
	local purchaseId = receiptInfo.PurchaseId
	
	-- 현재 서버에서 플레이어 찾기
	local player = Players:GetPlayerByUserId(playerId)
	if not player then
		-- 플레이어가 서버에 존재하지 않는 경우 (예: 로딩 중 튕김 등)
		-- 결제를 미결 상태로 남겨두어 플레이어가 재접속 시 다시 시도하도록 설정
		warn("[ShopManager] Player with ID " .. tostring(playerId) .. " not found in server. Postponing purchase " .. tostring(purchaseId))
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	
	-- 우리가 관리하는 경험치 상품인지 확인
	local productData = XP_PRODUCTS[productId]
	if not productData then
		-- 경험치 외 다른 결제 상품인 경우, 여기서 처리하지 않고 승인 처리하여 무시 (또는 다른 결제 스크립트가 처리)
		warn("[ShopManager] Product ID " .. tostring(productId) .. " is not mapped in Rhythm Shop. Skipping...")
		return Enum.ProductPurchaseDecision.PurchaseGranted
	end
	
	local role = productData.Role
	local xpAmount = productData.Amount
	
	print(string.format("[ShopManager] Processing purchase of Product ID: %s (%s +%d XP) for player: %s", tostring(productId), role, xpAmount, player.Name))
	
	-- ProgressManager API를 통해 유저 특정 악기 경험치 가산 및 저장
	local success, err = pcall(function()
		if _G.ProgressManager and _G.ProgressManager.AddInstrumentXP then
			_G.ProgressManager.AddInstrumentXP(player, role, xpAmount)
		elseif _G.ProgressManager and _G.ProgressManager.AddXP then
			_G.ProgressManager.AddXP(player, xpAmount) -- Fallback
		else
			error("ProgressManager API is not defined in global scope yet!")
		end
	end)
	
	if success then
		print(string.format("[ShopManager] Successfully processed purchase %s! Awarded %d %s XP to %s", tostring(purchaseId), xpAmount, role, player.Name))
		return Enum.ProductPurchaseDecision.PurchaseGranted
	else
		-- 처리 중 에러 발생 시 결제를 완료하지 않고 보류
		warn("[ShopManager] Error processing purchase " .. tostring(purchaseId) .. " for " .. player.Name .. ": " .. tostring(err))
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
end

-- 결제 콜백 바인딩
MarketplaceService.ProcessReceipt = processReceipt
print("[ShopManager] Server ProcessReceipt Callback Bound successfully.")
