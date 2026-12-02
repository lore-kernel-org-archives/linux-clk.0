Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223351;
	b=jRJKSIKUhFOyr9cCqsObGd1LtkrJMBhdkg9RERzO7sXAK/CH34SyD/VQldRiqnEOFr7a
	 TspdVyTm0dkx6layW+oO7XnDQsPVSIYkW3tLzDW3dNW9o4IvOXW09Fk2boeDblxWdAw+7
	 z4rVUZ0pYrhUi8rmJVDgDmJLR5rxr936Lsw2TTUGI+QvDX2ShCaD439+3vDpYXP+jIsaT
	 M4iT9g/A/CuzT2tUphtaQkpyAp1pey4PanZFsbXWjukNewSyFdhkuSMubqsDWv3jG1qzu
	 QYB6oQ1flGSbCdvibjh8i/3/KezB00k4+0wy63nwJrRkEWnGp0fpRlGcWDUUEyuPIuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223351;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7+XJqfCf1+Jr3f4FUwJ8SwzTpOVg8L3DGrJKlqw3T2c=;
	b=OaUlKpVI/NYRN2TBUcD1V5AKSFoCukLXK/8l2XJQ3zc8kOZssAUYW0xZUZ+TxaM+W0/f
	 m103mmttpZq94A2vktJZ7Z3MgNF0WAz3B15/jtf+OHiWuCXL8FcoHp142xUJruSmcBDA9
	 Jqnq4/HfFfiiUgk7K3FSlKw4k8IGyZSNNOK51AndkyyZL+fgK4iZGif5XfiOn/z/IBJJl
	 mjgwvrOWobPyEEZxEn6t86wgLssyeu6UTiuAQuHSiaXZhWZdvw7A8Q3gdctOXjGlrN59r
	 6nSriw6emxgQ9Z/D8XJwQ06V3JG/c4z1xLN9Y59LoDEpBE1JRbGbzGg8tlU0xYvEdSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DR8vPF0F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B261606A334;
	Wed,  2 Dec 2026 14:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DR8vPF0F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE4D51F000C1;
	Wed,  2 Dec 2026 14:55:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223350;
	bh=7+XJqfCf1+Jr3f4FUwJ8SwzTpOVg8L3DGrJKlqw3T2c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DR8vPF0F1VpV6pncAyGkMscQiD2VxAQDRe2zg7oMIO27J50smy5QURkvMcnkTQ+rj
	 ePoWU4zGCV+98iv6yZldgwaNo+LqvnWLdKW078IMPHJscs3nQTGtGOWktzzqYnbQjq
	 Rco1HFtIVoL3lWCT5jWbf8CQDbY7wZ+ryR//4EltYjUi6eDqFSTOXwxPMpFElQnuKk
	 j05m5fzbKR6rpGn4/9MJQsMu6LutYQXQD7/yJx8xbKw/b4Om6FLouRXHKfIFcKLfDh
	 HABdXMvAg4Pnj2typamwxvGViEzpvjfefeosLB62rsbyBY1+m0UU+4NbRCmVepQ9Nm
	 nA52f1xB33pcA==
From: Geert Uytterhoeven <geert@kernel.org>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [PATCH v2 04/10] dt-bindings: clock: renesas,r8a78000-cpg: Add all HSCN clocks
Date: Wed,  2 Dec 2026 15:55:20 +0100
Message-ID: <81fc0d44c5d1549ea80e66a28f39e95ce9549221.1796221861.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796221861.git.geert+renesas@glider.be>
References: <cover.1796221861.git.geert+renesas@glider.be>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Geert Uytterhoeven <geert+renesas@glider.be>

Add all clocks in the HSCN Hierarchy, as listed in "Clock List (HSCN)"
of attachment RCarX5H_TS_015_Clock_Controller_supplement.xlsx in the
R-Car X5H 1.0 Series User’s Manual: Hardware Rev.0.72.

Some of these are consumed by the GPIO modules.

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
---
v2:
  - Add all HSCN clocks, instead of just the one we need for GPIO.
---
 .../dt-bindings/clock/renesas,r8a78000-cpg.h  | 98 +++++++++++++++++++
 1 file changed, 98 insertions(+)

diff --git a/include/dt-bindings/clock/renesas,r8a78000-cpg.h b/include/dt-bindings/clock/renesas,r8a78000-cpg.h
index 9855630495609f3d..708a8fbc2bd2001d 100644
--- a/include/dt-bindings/clock/renesas,r8a78000-cpg.h
+++ b/include/dt-bindings/clock/renesas,r8a78000-cpg.h
@@ -237,4 +237,102 @@
 #define R8A78000_CPG_CL16M_PERE_MAIN		194
 #define R8A78000_CPG_SASYNCCK_UFS_PERE_MAIN	195
 
+/* HSCN Hierarchy */
+#define R8A78000_CPG_S0D1_HSCN_OTHER		196
+#define R8A78000_CPG_S0D2_HSCN_OTHER		197
+#define R8A78000_CPG_S0D4_HSCN_OTHER		198
+#define R8A78000_CPG_S0D8_HSCN_OTHER		199
+#define R8A78000_CPG_S0D12_HSCN_OTHER		200
+#define R8A78000_CPG_S0D16_HSCN_OTHER		201
+#define R8A78000_CPG_S0D24_HSCN_OTHER		202
+#define R8A78000_CPG_ZS_HSCN_OTHER		203
+#define R8A78000_CPG_ZT_HSCN_OTHER		204
+#define R8A78000_CPG_ZTR_HSCN_OTHER		205
+#define R8A78000_CPG_POSTCK_HSCN_OTHER		206
+#define R8A78000_CPG_CLK_IOSC0_HSCN		207
+#define R8A78000_CPG_RCLK_HSCN_OTHER		208
+#define R8A78000_CPG_CBFUSA_HSCN_OTHER		209
+#define R8A78000_CPG_CL16M_HSCN_OTHER		210
+#define R8A78000_CPG_HOCO_DIV20_HSCN		211
+
+#define R8A78000_CPG_S0D1_HSCN_PCI4		212
+#define R8A78000_CPG_S0D2_HSCN_PCI4		213
+#define R8A78000_CPG_S0D4_HSCN_PCI4		214
+#define R8A78000_CPG_S0D8_HSCN_PCI4		215
+#define R8A78000_CPG_S0D12_HSCN_PCI4		216
+#define R8A78000_CPG_S0D16_HSCN_PCI4		217
+#define R8A78000_CPG_S0D24_HSCN_PCI4		218
+#define R8A78000_CPG_ZS_HSCN_PCI4		219
+#define R8A78000_CPG_ZT_HSCN_PCI4		220
+#define R8A78000_CPG_ZTR_HSCN_PCI4		221
+#define R8A78000_CPG_POSTCK_HSCN_PCI4		222
+#define R8A78000_CPG_RCLK_HSCN_PCI4		223
+#define R8A78000_CPG_CBFUSA_HSCN_PCI4		224
+#define R8A78000_CPG_CL16M_HSCN_PCI4		225
+#define R8A78000_CPG_USBSSPCLK_HSCN_PCI4	226
+
+#define R8A78000_CPG_S0D1_HSCN_USB		227
+#define R8A78000_CPG_S0D2_HSCN_USB		228
+#define R8A78000_CPG_S0D4_HSCN_USB		229
+#define R8A78000_CPG_S0D8_HSCN_USB		230
+#define R8A78000_CPG_S0D12_HSCN_USB		231
+#define R8A78000_CPG_S0D16_HSCN_USB		232
+#define R8A78000_CPG_S0D24_HSCN_USB		233
+#define R8A78000_CPG_ZS_HSCN_USB		234
+#define R8A78000_CPG_ZT_HSCN_USB		235
+#define R8A78000_CPG_ZTR_HSCN_USB		236
+#define R8A78000_CPG_POSTCK_HSCN_USB		237
+#define R8A78000_CPG_RCLK_HSCN_USB		238
+#define R8A78000_CPG_CBFUSA_HSCN_USB		239
+#define R8A78000_CPG_CL16M_HSCN_USB		240
+#define R8A78000_CPG_USBSSPCLK_HSCN_USB		241
+
+#define R8A78000_CPG_S0D1_HSCN_RSW3_MFWD	242
+#define R8A78000_CPG_S0D2_HSCN_RSW3_MFWD	243
+#define R8A78000_CPG_S0D4_HSCN_RSW3_MFWD	244
+#define R8A78000_CPG_S0D8_HSCN_RSW3_MFWD	245
+#define R8A78000_CPG_S0D12_HSCN_RSW3_MFWD	246
+#define R8A78000_CPG_S0D16_HSCN_RSW3_MFWD	247
+#define R8A78000_CPG_S0D24_HSCN_RSW3_MFWD	248
+#define R8A78000_CPG_POSTCK_HSCN_RSW3_MFWD	249
+#define R8A78000_CPG_RSWSUBD1CK_HSCN_RSW3_MFWD	250
+#define R8A78000_CPG_RSWSUBD2CK_HSCN_RSW3_MFWD	251
+#define R8A78000_CPG_RSWCORECK_HSCN_RSW3_MFWD	252
+
+#define R8A78000_CPG_S0D1_HSCN_RSW3_MAIN	253
+#define R8A78000_CPG_S0D2_HSCN_RSW3_MAIN	254
+#define R8A78000_CPG_S0D4_HSCN_RSW3_MAIN	255
+#define R8A78000_CPG_S0D8_HSCN_RSW3_MAIN	256
+#define R8A78000_CPG_S0D12_HSCN_RSW3_MAIN	257
+#define R8A78000_CPG_S0D16_HSCN_RSW3_MAIN	258
+#define R8A78000_CPG_S0D24_HSCN_RSW3_MAIN	259
+#define R8A78000_CPG_POSTCK_HSCN_RSW3_MAIN	260
+#define R8A78000_CPG_RSWSUBD1CK_HSCN_RSW3_MAIN	261
+#define R8A78000_CPG_RSWSUBD2CK_HSCN_RSW3_MAIN	262
+#define R8A78000_CPG_RSWCORECK_HSCN_RSW3_MAIN	263
+
+#define R8A78000_CPG_S0D1_HSCN_RSW3_AES		264
+#define R8A78000_CPG_S0D2_HSCN_RSW3_AES		265
+#define R8A78000_CPG_S0D4_HSCN_RSW3_AES		266
+#define R8A78000_CPG_S0D8_HSCN_RSW3_AES		267
+#define R8A78000_CPG_S0D12_HSCN_RSW3_AES	268
+#define R8A78000_CPG_S0D16_HSCN_RSW3_AES	269
+#define R8A78000_CPG_S0D24_HSCN_RSW3_AES	270
+#define R8A78000_CPG_POSTCK_HSCN_RSW3_AES	271
+#define R8A78000_CPG_RSWSUBD1CK_HSCN_RSW3_AES	272
+#define R8A78000_CPG_RSWSUBD2CK_HSCN_RSW3_AES	273
+#define R8A78000_CPG_RSWCORECK_HSCN_RSW3_AES	274
+
+#define R8A78000_CPG_S0D1_HSCN_RSW3_TSN		275
+#define R8A78000_CPG_S0D2_HSCN_RSW3_TSN		276
+#define R8A78000_CPG_S0D4_HSCN_RSW3_TSN		277
+#define R8A78000_CPG_S0D8_HSCN_RSW3_TSN		278
+#define R8A78000_CPG_S0D12_HSCN_RSW3_TSN	279
+#define R8A78000_CPG_S0D16_HSCN_RSW3_TSN	280
+#define R8A78000_CPG_S0D24_HSCN_RSW3_TSN	281
+#define R8A78000_CPG_POSTCK_HSCN_RSW3_TSN	282
+#define R8A78000_CPG_RSWSUBD1CK_HSCN_RSW3_TSN	283
+#define R8A78000_CPG_RSWSUBD2CK_HSCN_RSW3_TSN	284
+#define R8A78000_CPG_RSWCORECK_HSCN_RSW3_TSN	285
+
 #endif /* __DT_BINDINGS_CLOCK_RENESAS_R8A78000_CPG_H__ */
-- 
2.43.0

