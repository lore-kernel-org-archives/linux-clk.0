Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394550;
	b=K4+sh02nkBppL1fnWKV1OhJ/Ps7LsM93ridXqd03KENcwIA18NWbvvXgK9GOD4zqxsg9
	 QFXXop8hTQWQG4ruC5qw06/DNRtkJCfhajgPfOHKwDvgkDPVKvLi6kwW0f/lsUgZQOAIJ
	 3YTBMOC7W2iKzzCxBMMH+fe+sf3j+4G4NRACVzoN5Y2WGsQkHBz/LeE0jWn3c/eDArI3z
	 B9xuiH2jB9huk04BzNnbbYRdAJmE6S65qMWG+Tz+LmLDnbMHLiwxS6um6IHY+VxiLIpFo
	 5bkSMHYXmX2c5ComU2J/biM9yViUwh9N38n3RfdFbAj4VEPuoMRa4nT6rgLir8JyORg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394550;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bu8GPmpCAkcoaJxsFEUiAyGP51RQcGFILDv8clR+O0k=;
	b=llWWbI16x3M8ep1CxjmBxq7UsKxRa+AEbXV5STDlxdJ//vu96+dwFqE8StwIfs7W/Fnt
	 eoplyzWNTBMCw2i2EtcxOfKACx52TPYu9W2F2HBgJzhkONprgZOtC7tH/Dc66JRzBBcOn
	 mRhoC1y05/sVXGepg/4mb2OwEFOSJxrVmeeBu4iBS4Ivx7woZAvwml+45guzHiZIfEzS1
	 phkdjjvS8s3DwDAd/eLPKjztnT30GJoX5pWHCH2ao0p/GXz1xYdlpiFXOXV83ulbAxz91
	 37e6bu48qjV7Pbj1hg6JLIGVna38Pbl9c+GUyv7eAFEItcdUrMHRzmmOvGLd87c+s5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5HsfLOr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D68606A330;
	Fri,  4 Dec 2026 14:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5HsfLOr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B1EB1F0092C;
	Fri,  4 Dec 2026 14:29:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394550;
	bh=bu8GPmpCAkcoaJxsFEUiAyGP51RQcGFILDv8clR+O0k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q5HsfLOrGMQ2+9kYtU4UZM/pGTz0rZfK3YPT3vmcXDznYDVqwb+68DwxV+3vV2c9d
	 SxutVb9j08wXQj4wokCPMs8MmI6kzXW0wHvO0hxARDP+JIhyR2ZfkmRkwgq+Ex1WnB
	 SPsPLddJe552WoppXK3TKEj7K8ybYm/XkeT5PhZZgYZOR/P1YtOB3v7F1AIJpZw2C6
	 RCCn637tXCJmaiY/0uKO774yyVptBMfM5Xqy9vypqeDbkUQGyCsYnzokWJTvzL+Su7
	 Td9zPYiLfTRWbJIJERgQZyVis0SwXk7GJ4pbId5i/Ysnc/q5fGZNmN2Ri22HHobXlw
	 M9Ye+oG2URMLQ==
From: Jisheng Zhang <jszhang@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Lee Jones <lee@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	mfd@lists.linux.dev,
	Richard GENOUD <richard.genoud@posteo.net>
Subject: [PATCH v4 11/13] dt-bindings: arm: berlin: add Synaptics SL2610 SoCs and RDK boards
Date: Fri,  4 Dec 2026 22:07:24 +0800
Message-ID: <20261204140732.31223-12-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204140732.31223-1-jszhang@kernel.org>
References: <20261204140732.31223-1-jszhang@kernel.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add devicetree binding for the Synaptics SL2610 SoCs and corresponding
RDK boards.

The SL2610 family includes five pin-to-pin compatible SoCs: SL2611,
SL2613, SL2615, SL2617, and SL2619.

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../bindings/arm/marvell,berlin.yaml          | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/marvell,berlin.yaml b/Documentation/devicetree/bindings/arm/marvell,berlin.yaml
index 4e8442980dcb..30d94059e2f2 100644
--- a/Documentation/devicetree/bindings/arm/marvell,berlin.yaml
+++ b/Documentation/devicetree/bindings/arm/marvell,berlin.yaml
@@ -41,5 +41,25 @@ properties:
               - marvell,berlin4ct-stb
           - const: marvell,berlin4ct
           - const: marvell,berlin
+      - items:
+          - enum:
+              - syna,sl2611-rdk
+          - const: syna,sl2611
+      - items:
+          - enum:
+              - syna,sl2613-rdk
+          - const: syna,sl2613
+      - items:
+          - enum:
+              - syna,sl2615-rdk
+          - const: syna,sl2615
+      - items:
+          - enum:
+              - syna,sl2617-rdk
+          - const: syna,sl2617
+      - items:
+          - enum:
+              - syna,sl2619-rdk
+          - const: syna,sl2619
 
 additionalProperties: true
-- 
2.55.0

