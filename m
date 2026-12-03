Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309444;
	b=HiiNdtaGYUrI1eDAmmLTCGxbbnSBc04fVZAnRntz7h9vLheTPv4H8j1Rf0fRIMrH3pUR
	 E9D8WCRRLM4pZ93mk6JPkqnnCzA6/gD3NceOfP/qmBSRDm8unekKzyNldWyqIJuzhFinh
	 cwiqzDSLv1CnYh5Nhr3MoeI0qdyPbPBidFpkiBfb2Nps2cJQKH5ReOZhTfow5W4195vs8
	 mQos+T4LKvEvwZpzfGPNpwzeyVWEqhNWRDamdDOtCCalcosYlgGuJAmfjcC2Yn4fGUfoh
	 t2ph4KiUS9ghLdK4vQbwzLUrN/YRJeuzCz33tclx7MA/ltH+nFYqMBwH2xYz/PwQMMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309444;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RiyymjYqRMyQN794kj1rKf1R1agUda38v7hQDgzANLo=;
	b=yTHt2Je78IndDJO+T3sUqjbu/OrI8Z5ugfKyw6n3QRyqLYshHQW7358D9YanYU+1+w7/
	 9cIwNHaGVsBSI5iPktGa5+ps2sudnqPwTcyPi9PrfJ4FdjKObeFFcfiI4mVoJkyCfjdNq
	 OPevK3WMynbzRiEBrLaca2zEiArx6TrWpyK6x2Q/elc3P6rKq8a0ZyEWv3bO9FXV1KRdX
	 g6aUKIJFJN9LS8L2nemAY1ABp7UCwg2J/hY+0Xwoanqs7O4vE1Pu402G92iHu33+IKilf
	 c5cIYW5ZIbZBaXJb2DQhDY9sDQOoFqvcchmnJ5BQtadapZ3Y/2FufG3Xg+sib9baycA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=DDlTUoJE;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A397606A336;
	Thu,  3 Dec 2026 14:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A397606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=DDlTUoJE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796309441;
	bh=o+HCUnwr/dohI92461154ju85yzue5j2VoHg2iXuftI=;
	h=From:Subject:Date:To:Cc:From;
	b=DDlTUoJEh3tPlBfqusSn/GWS/qTVXJP0gJJkLMMW2OJcfVFJV1SSQ04d/n19o8xFP
	 ya8eV5gEALXPKJbSATZSfXtUmiIBKNINk3meTZoMQKvJKdX/ZOzqWV4fUxCiHIv1pu
	 GHtpvgNXdjpBPB/XBpMswWIP29MLiJCWbgxBoAE3lAPhf5Iv1dNs8IoPdtKX4RsA9y
	 3BRNu3XHUtnlCJ2c6PzS6Ux1y7P+PqrR0ZxP5VO2zKPn4FaN8iWYjr2hVKilILSSul
	 zeEsOLGCziOPymhhha2cmy469513LXNH5BOJyJqGLrua71w+uG834bLYb3LPROYei6
	 Oa7IRK1+Admzw==
Received: from johnny.home (unknown [100.64.1.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: aferraris)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id C856917E0883;
	Thu, 03 Dec 2026 15:50:40 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Subject: [PATCH 0/2] clk: mediatek: mt8196: Add clocks needed for Ethernet
Date: Thu, 03 Dec 2026 15:49:57 +0100
Message-Id: <20261203-mt8196-net-clocks-v1-0-c23567b55dff@collabora.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAxA0auQrmnClEgcrkJYSC1agYFMR2NCu
 LujLt/i/x1MoopBW+wQ5aWma8hwZQF8v4SboF6zgSpqHFU1LunsfINBEvK88mTo5TTywDV5Ysj
 dFmXU9+/Z9X/bc3gIp+8IjuMDy1lg23UAAAA=
X-Change-ID: 20261203-mt8196-net-clocks-9e5fcbc3292c
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Richard Cochran <richardcochran@gmail.com>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org, 
 kernel@collabora.com, Arnaud Ferraris <arnaud.ferraris@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=770;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=o+HCUnwr/dohI92461154ju85yzue5j2VoHg2iXuftI=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrEYHAm5NxFG/VrCd1sFsTn2Ym2uqCA87y3R5zT
 oA8DnPFIQKJAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCaxGBwAAKCRDT67WWa7mR
 lt82D/9YURxcm5RDqhkuccHwFAQk+vJeRUnrrCoY/VyCbcXEZnKmfuhkJWxhnCUwYH4pGYwrXv1
 AcWH2JpJL4UKUq79vJZT0Ct/vdziTrh3PjGWqNNTiEwiA67n9GNw8dYezvh7pRJVkKLN/Yeqc9C
 BwubwHqacxKU03uCDf6zGyTlZpW/xKVsY26m3YXgoZN9M3e77xdW+lAmrzApi56rou0qz5yolIu
 bjIcom/6QkQsww0B8AtvPr9UCUEITh3MIAHrLAaZh/K2TuNDg9IT87NInPe3nx02FwbyR+EKq0+
 /wqyhIsGeHf6iAqHezEFAmhIV45zEej8N+iNYUtUBZmL7CZovsitvMD2lscn0WyMfci6OFS/VYX
 A5pOhHgPKbalTe51QRF24zDQ4/aW5eXmb0aTSSqSP+2womUsW7irZN4/wakzjH0oHkdrqPnUsdH
 jIlK1kcVLe+sdKTsBjKmmKYsbk8hBRFpN81qEfPKnL8Drjj7hx4l7MyvppY854ZHjmazAS5GUdL
 6BHELPbeV3S6NXPql2bI/knuRDDE8N21gt6vY/4tMDZU10TZYJ0vV0mCUAwtvcKMYysnJVtEm0l
 YD+gczF3tpaOBIaQe7ctEQ+GSISQ+hZsXsaQL+XdwoQQwpevYN55CzTEf8jqaRLD8qMZVYZlw2g
 fLysGguGSwhLkAQ==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196

Add support for the Ethernet-related clocks of the MT8196 SoC, used by
the Ethernet MAC as well as both HSGMII PHYs.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
Arnaud Ferraris (2):
      dt-bindings: clock: Add IDs for MediaTek MT8196 Ethernet clocks
      clk: mediatek: mt8196: Add clocks needed for Ethernet

 drivers/clk/mediatek/clk-mt8196-topckgen.c        | 102 ++++++++++++++++++++++
 drivers/clk/mediatek/clk-mt8196-vlpckgen.c        |   2 +
 include/dt-bindings/clock/mediatek,mt8196-clock.h |  14 +++
 3 files changed, 118 insertions(+)
---
base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
change-id: 20261203-mt8196-net-clocks-9e5fcbc3292c

Best regards,
--  
Arnaud Ferraris <arnaud.ferraris@collabora.com>

