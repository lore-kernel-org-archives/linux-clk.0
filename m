Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607688;
	b=S1+C04F5AafQKvE6UzI7W1TZsfHX3guJXHEe2Bi526Va/2o8gX79jdpwg/9ucpxTXsRV
	 RflLMMXd1qrR9vkfYKyAhuJ1cEwRaQTpVLpVy7dp94gbZP+vBLObLwEABC+L6mABoBcyP
	 xRVcC7POBdKW+y5NJ/4WM5CUP3zqMbvWssEqDX68UMVf3MgJ8ntq5eV6FN+C1KdTlCQeo
	 14CBRxWzsUdTS930ZK9jE+5vImfNO9e7YHvcNk8S+Hx9+yoQJoLdj7Q8OYoPap6uiSY8O
	 EAtXHcqew73BqkSFWNJK0GdJylmWswIio/ziBTSyGjwcQ/At2QN520k3+7H1iC8ZAvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607688;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0RrVif/gOW2+NiwJqwS/PROOUAUQ5T+DotVlMWMpIAk=;
	b=nhH7wloL/K1vjT/1/3Xx2ISe8XzQHzbFq0uYjVrdLlWGqfQnxW6WrAxSXo9nRmNnoo1M
	 nkJJtrk2vVjt6U374ALKsXhpuwboRpa0oow79JdAcZKCfvv/Jpdg5WyVVjYHEVu03QGWq
	 dnuYAsjYCFbckZxL4CZHKDJOcCU4aLoFelQCqAs1LYWEjh/sHGAYfzBgIdx5VvRQWmjN/
	 G0UqxP1AK2AwvRqzo29CPJXptXfl1hZD0fK7K35DCoEvLMevlAorPRzhWg+Cb6FaRyCZS
	 qruyaft+/U2R4aU8Nenyx/dYcwiutxKG7nlwFwaPdchRWLExE9hrDJytwl1/9bQeaYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=A5PMY+So;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C95CB606A683;
	Fri, 18 Dec 2026 15:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C95CB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=A5PMY+So
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797607679;
	bh=qrRVkJIRhVoFQOCk+h3CjGWeJ3hdBgbaIKPCZujtSjI=;
	h=From:Date:Subject:To:Cc:From;
	b=A5PMY+So/hcT/ABMnw4eLubA0Ac4v9lqvkG+VsdEPNWylZp7sGPPo1yL1mhfXVR/X
	 wg/oyU8VMY6UaRFG3tc8t1hyDQA28b9+bYIAAxGGTLseUg92MUMbKS+NwVYDJRPvDv
	 cvAOICUtZPo4eXj6QXeCEAETsbDBPUXKgUcVgZ+XCt6ZnmOT/dgBltvIHj8Reh7d6D
	 MdYmvP8iuCezqZHR08SmXNIuzMnk9w6W/hgPc0HITi/LV6gF5JPfbbpLZx+8W1CMLQ
	 aHO2xCaZ8jbi/FOU0+PivdDGPb24tjTS4qIj+sTcVzPo/6cg57wr04HPOu2oJSxwiP
	 Oh17hiNVbmHOQ==
Received: from johnny.home (unknown [100.64.1.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: aferraris)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E3E6A17E02F2;
	Fri, 18 Dec 2026 16:27:58 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Date: Fri, 18 Dec 2026 16:27:53 +0100
Subject: [PATCH] clk: mediatek: mt8196-topckgen: fix DSP parent clock name
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-fix-topckgen-osc-v1-1-8edb8192624b@collabora.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3bTMCt2S/ILk7PTUPN384mTdNKNUSxODRNOUFMMkJaC2gqJUoBq
 wkdGxEH5xaVJWanIJyByl2loAG2cHT3QAAAA=
X-Change-ID: 20261218-fix-topckgen-osc-f2e940a5dd1b
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>, 
 Laura Nao <laura.nao@collabora.com>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 kernel@collabora.com, Arnaud Ferraris <arnaud.ferraris@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1061;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=qrRVkJIRhVoFQOCk+h3CjGWeJ3hdBgbaIKPCZujtSjI=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrJVD+lKLXiqRgajhs54LoH20NxX8FlkQqRe1aJ
 yzLvx9qTA2JAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCayVQ/gAKCRDT67WWa7mR
 lnbzEACdQdLTyGEdmAxNnUujX8YoqVD4ruG23IKYsimMsUkzLqE3Jx1IGKLol85X4naXE2XZgCk
 B/ml/e26/zp9d7B7/v3D0H3jVoi+s2hhNlYyyX8k39iBhB9LGf2Y/E5quZnjHdLhVe5S8VkeI3i
 kjc9CisXcoq4DwuUx1Xow7EJxlxlGvAmxpPYYLGe6S43dGsAwOnvHv93neMdlgV9v7DD5pfUALV
 VOiDqTEqLKdFsRvkC7KPVKRahYHanw8SpQHw86Xv0w03ptnjL6GUe7vG0RTLZHbEA9hR7aLsij4
 ce8gQZ+UfGiQVe+aO4E2gRyWpQLYYqdMGvj5BWbaJeYpHrb3zUmzenZTZJskNLLTvmKadZEYdRp
 DO+FUCsFN15vHLxzZyef9lI12m81hfHwvNq7EBIIpEqrC9WFLAlS43mIcWHT0lpwGrqiBqgFSQ1
 XxY+D4V3HVOVcU0IrDYJUMsREfdvEUfpmRIBoNTau07kZMLcmeyAkbR0aKCbpNEwqmJ/i/C1REo
 SLSy4OlOyXiikdooLnhHk4WDxS/8WdvtOZONc70fEh8WdXk2tkcqhW318MneqUlSC+LxLnRv0Qc
 nPx0710J0cdYpO421TfeVI0wzdDPEIz2rwMwOL4QVf13u5JdbGZLLcdCPBFnpVINGd3UdL5KWFf
 xBD+YNjHSpzLmwA==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196

The last entry in dsp_parents[] refer to a non-existent clock ("osc"),
which only exists in downstream drivers as a fixed 1:1 divider of
"ulposc". Fix this by directly using "ulposc" here.

Fixes: 895ab0134d64 ("clk: mediatek: Add MT8196 topckgen clock support")
Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
 drivers/clk/mediatek/clk-mt8196-topckgen.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mt8196-topckgen.c b/drivers/clk/mediatek/clk-mt8196-topckgen.c
index 6ace11ef6b69..a5436e97d793 100644
--- a/drivers/clk/mediatek/clk-mt8196-topckgen.c
+++ b/drivers/clk/mediatek/clk-mt8196-topckgen.c
@@ -382,7 +382,7 @@ static const char * const dsp_parents[] = {
 	"univpll_d6_d2",
 	"osc_d2",
 	"univpll_d5",
-	"osc"
+	"ulposc"
 };
 
 static const char * const mfg_ref_parents[] = {

---
base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
change-id: 20261218-fix-topckgen-osc-f2e940a5dd1b

Best regards,
--  
Arnaud Ferraris <arnaud.ferraris@collabora.com>

