Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797232675;
	b=Ubkbpo1jzY9Wzqe0xb0Bjr2m3XYVMPS2UKu48dTGO+qlzYzb+AwD8A04atzdgj9SowXO
	 Uo7VHxCGOHKiHwhsmNaKmGi35d8dKm4bd/RsiVH+XnK62r8ps0Z3hfiY2ito03SuZIK7m
	 ayKwt1B9Yk+odU/0R5a7J4cqwVmULg4hvE4XJwjITw43sIwW6ocaOt4PLwIu2BxXpZBSi
	 yy9+aR5Jm4GxusAj+xWsQs0O8jxCsOllNqbQduxNLOq1WnAC5SCo7zuq3R2f+YJ6ye5YU
	 PKH27EiKxIPaI14Not8VZlxM19GadQ0W94ofmu7nGmP12k5qC7M5vIJzvLMIXe3CP2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232675;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=rXuhaNzL4J6Vdo8lzK9rrNmFFZ8dccyTeoh1fOT7DO0=;
	b=1oLqPbDKB9sDyg1n8qqzPcVlMMpspoWZUdJBskPhHzqSaGOwLFGrGwH42ulACaLsuwg1
	 S0QvaI3a4tketVpEfbUjoyzYapCfKpA8tniOLV6boRiX7/F0mmWgbFaoZRCqM6ADBFjQK
	 91mIUsO7+lY9hzcRHw1Az11FseGn5xzjJkHqSIBggXl+tFfE9yKiGK1HwORIe2VhtfDHV
	 hxWaVM0PWswaUgIJapXSx+8gF31O5X0rQ81AM423CU7i9L0lctDp+5Wk9FdAyqHU2vjFE
	 d6STGxXrmIVQan9DM9nvQq5ahc95CAvWdoVf5RxY70Plm8oXZ5/07VXpKOxJG8dJ2Ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=H4J2eHyr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D681606A327;
	Mon, 14 Dec 2026 07:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D681606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=H4J2eHyr
ARC-Seal: i=1; a=rsa-sha256; t=1797232650; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=JfRQUtYrbZjGVpavVtJCvbuzYTQyu57LgFA1iA7Sv4S/G+yqgNuuISoFX8d7TAjGN4naHzC+hBSP0W7J0F5oXSKCPlqYgOEpQ6LzFiZezjp8Grj1PlvHwI4sefo2vjdrQScC8bT0iqT03Il3vBWcStnxSR9XCLlOiI2DuhBIvoI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797232650; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=rXuhaNzL4J6Vdo8lzK9rrNmFFZ8dccyTeoh1fOT7DO0=; 
	b=DCnLwuHUz6ZE6sZcrH/MVprStl+n3ppa3Jiv2lRNhY8qVLsUN3tMXXle88O5feeAdd8fkNqwYkfnuoa2SPuUMtzBJbow7cAqr1SIjxG7Ge1O30lThsJ9L8vY4PgWnYCZqpG4MMDlMFLH7gXBoNKVOCNhEk4UokqQxAXWg3fdCZU=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=H4J2eHyrmz5wRtI1bODSurlaWEdsfGDpGAYuCmywtbu10a1C/+0xWoSBMNFbL1yEnB81qEiz/asKjO1ezNPe9IrTk6rP06LfPc0aNtJVKkR8bIqj6x/jv6o4k25cYqabbssXaxHapJRyAvkXJK5nCA5LHxkz90Sf/3X2tBkx5OA=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=rXuhaNzL4J6Vdo8lzK9rrNmFFZ8dccyTeoh1fOT7DO0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797232648342279.9740963669477;
	Mon, 14 Dec 2026 12:47:28 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Subject: [PATCH 0/5] clk: qcom: Add Camano GCC, RPMh clocks and TCSR
Date: Mon, 14 Dec 2026 07:17:18 +0000
Message-Id: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3eTE3MS8fN3knGzdZAPTpBQzAyPTZEMjJaCGgqLUtMwKsGHRsRB
 +cWlSVmpyCcgEpdpaACepIXduAAAA
X-Change-ID: 20261214-camano-clk-c05bd6025c12
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Add the Global Clock Controller binding and driver, the RPMh clock
controller compatible and driver data, and the TCSR clock controller
compatible (SM8550 fallback) for the Qualcomm Camano SoC (e.g. SM7550).

Tested on the OnePlus Nord CE 4.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
Aditya Choudhury (5):
      dt-bindings: clock: qcom: document the Camano Global Clock Controller
      clk: qcom: Add Global Clock controller (GCC) driver for Camano
      dt-bindings: clock: qcom: Document the Camano RPMH Clock Controller
      clk: qcom: rpmh: Add support for RPMH clocks on Camano
      dt-bindings: clock: qcom: document the Camano TCSR Clock Controller

 .../devicetree/bindings/clock/qcom,camano-gcc.yaml |   70 +
 .../devicetree/bindings/clock/qcom,rpmhcc.yaml     |    1 +
 .../bindings/clock/qcom,sm8550-tcsr.yaml           |    5 +
 drivers/clk/qcom/Kconfig                           |   10 +
 drivers/clk/qcom/Makefile                          |    1 +
 drivers/clk/qcom/clk-rpmh.c                        |   22 +
 drivers/clk/qcom/gcc-camano.c                      | 3294 ++++++++++++++++++++
 include/dt-bindings/clock/qcom,camano-gcc.h        |  222 ++
 8 files changed, 3625 insertions(+)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261214-camano-clk-c05bd6025c12

Best regards,
--  
Aditya Choudhury <mail@inferno0230.in>

