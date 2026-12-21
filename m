Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860734;
	b=pbfNKn1ekS4W0eiWC6Bp9WJP7r6Yke3smQ9v1u8sokNmUlUj25LRL8QWUNL9r8rpCHSm
	 bzQ5y4kUgWvXdCLuj2nH6w4//sRuAEKHozJjMPD7ktQIEkb9SgdQHunyqNz/a9aL39s4J
	 qB2kJ/IIBU+Q3OunAJWZqObLX+WczCNIPyoWt7JIjgCBxyybDIXp8XCMd24VB+zOjQcjT
	 6YBnoDgQ21S/7Jey397aDTtgUlxX4Wr3UGm5rW0JJp2ca9HGMdOOfeTDs4shjIIDHAnAr
	 lvQDbIJMpZgy/MrSXrdfL2ZUcDknhzSILe0gQ0ZNCrC55HBl9XEXRcNsC8W76V0mnyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PyNkgAm7LoK4vFDokRNomUflL8jxflnsc+DYh9T5dl8=;
	b=Kq8474J86No5EPEabbAR/OJ+gm0xU4fpR8UhKV4Xnj+HHwWCg7TpHbzcNAAjg6cpxJqg
	 7Uu9MuW58Lyfm3/M9+ti1RlwVLUG2eU5Ne/lQ1KYFBIe6FA9Rpqq8AU2356dw4iNU3/Lk
	 YEH5G9uGL1c1lf8uJcTK/qJTncq7FBps96T0Di8sUb9//eFHOFV7jIHkJ4oByxoHyxPFZ
	 WCr8TwWoF246MIEHEmT96KPQTlX7W+0gq2RBkC2vJSnwEWXPzmY74NRKhWxJfkOk447kK
	 Up/+8KeFIi4yPxw/WnOGz/o46q2kBOECUSz33Fe6bg7x+/OQpKJQt7DVOpn3XMjNGgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nrn+riep;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F899606A68E
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F899606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nrn+riep
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386bd881d39so8951587eec.1
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:45:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860733; x=1798465533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PyNkgAm7LoK4vFDokRNomUflL8jxflnsc+DYh9T5dl8=;
        b=Nrn+riepTOK6Ya46YoAaSg1y+n3nGhYyjGnSoLtnP6xUiqUIURx9gWHmIZ38CwfV1Z
         A6RD9D8WRxfOwcIxjM52A69RQzgDzeO2xgqJoaH3C5WGqjVLbNwEVMHw1b1E60NE8DwA
         WlKu3S8PRkomKV6+uX0pHuLiqLRLu1h3A3ADq8hFz3X8VVqwGegimhwFkkGdaz2AxVzy
         3EPTn/uJw8DS/I16wqWiXFiBf/xboasTU0kxfUHE4U7U74jyBS5ZHxPG1pr2KY6BC9us
         VU/ZSqp0Ib3C/Qj6oibaScU6+xVxWA3XbJMJYBQWgmLRBuGiLB088rrwroF7swBOVthI
         7Cow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860733; x=1798465533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PyNkgAm7LoK4vFDokRNomUflL8jxflnsc+DYh9T5dl8=;
        b=BG3bi3lJlMEWSrl2GfMW9SREJQ4VaCLEUCYuVArS64hRnnzZbK+6P262nFnjzPxLRd
         wpxYoBPxTwiZXVettPaUJUREmfSqluC+WSwWGMA3EXsGfj1kn+WNbK9dvhsAAd0slrU/
         LdtNhQVkReakvUvLuBWZCBaeEEgqW0W1VOkYl7ngJYbe6ptZWd9VGhNT3uV8hLDnl3VB
         80D6bJvq7JgoK4JSdRCyroGFd6z2kee1XFN2Xmr02zvWm10OaiL0PePn0n6aHfsDTkke
         KyTJ8jBkijEe4JEro5exjZTsV3VjyP8cRBhdoRjrzzsOyOk3KG+eZhX2WY79Q1bzJbxs
         CAVA==
X-Forwarded-Encrypted: i=1; AL+hErGntYvbcpSM533utd2dGz/kyonqMThlKpJO8Gn0y7L0bj+2FwYhHUM/cmz5w84wP3V6qJ6Mc7z47pw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXsdMJ3JYqb0kHy5tfNYkOyLgsd57+GmI3HBQrQLjcUDY4ETzX
	DKVSmlfhEYEo+A8DPfG2A2ZTRvqGM2J2+VywOG3ZMf66h2R90w/29Qur
X-Gm-Gg: AZFdTZfFMboVUztrEF2EGzLPkSINtDCz9sn5iIUQ8RsSR7tBgoDmpbd9QTrKysSp7cd
	CqzYJJwvwrpdOdHGcGCoctvdox5LalIx/L2p05K8TXkBrwSfKkPGCFialCzJAyUQQDUYWd8FDVB
	RffekrEzdH3emOz/xgy87FhJqTzAHwWqvk6OguFyTsdMktoIVd/Fz7PUOyPY91+jc26SqAemMIL
	FgyTE6j873/Vz/hb0chOp6AueAxpM0FdxKLVAETxIFKa5piivwRhyKQtUpLV0wXB96yWJvj3TTM
	KNUiUzDDIDiFD5YY5hf0Nk35/v9k50nBw7lB4sApLytIDzDN/Cx6cL3pEowEwpgV65qghalzibw
	U58mNRbn9jTei8bm/He8ZubjlHJ/dihPYsGfcmYH20yXsZ8tiMetci4kSYmUOncMKKP97EZOpJR
	AHGUJ69PgPQbAIWl9JoUMBDqKqufk5EyGl9cLwXMH/q2QKwGtuLW66koK0Imn1TuHaUV1JzZjtK
	utO4UujT2adr2GWH3fhF9FiuwwlYmVTNLjbEMoNBBMrt4GrsveutL5EwcN70RNyAPFqFwVICseC
	iRp2d/fMZIZC03Zg6HTnQN9vkbNXbVacdXD6ZtxgSpuYYT45BxlmC0uXJNRjyvg=
X-Received: by 2002:a05:7300:7c10:b0:38a:65f0:2bc with SMTP id 5a478bee46e88-38a9cfd8fd5mr11069283eec.30.1797860732378;
        Mon, 21 Dec 2026 05:45:32 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:32 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 18/18] dt-bindings: clock: Drop unused _NR macros from MediaTek headers
Date: Mon, 21 Dec 2026 22:44:02 +0900
Message-ID: <20261221134402.3672780-19-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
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

Remove obsolete clock count macros that are no longer referenced
anywhere.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 .../dt-bindings/clock/mediatek,mt6795-clk.h   |  7 -----
 .../dt-bindings/clock/mediatek,mt7988-clk.h   |  4 ---
 .../dt-bindings/clock/mediatek,mt8188-clk.h   | 29 ------------------
 .../dt-bindings/clock/mediatek,mt8365-clk.h   | 18 -----------
 include/dt-bindings/clock/mt2701-clk.h        | 13 --------
 include/dt-bindings/clock/mt2712-clk.h        | 12 --------
 include/dt-bindings/clock/mt6765-clk.h        |  6 ----
 include/dt-bindings/clock/mt6779-clk.h        | 11 -------
 include/dt-bindings/clock/mt6797-clk.h        |  7 -----
 include/dt-bindings/clock/mt7622-clk.h        |  8 -----
 include/dt-bindings/clock/mt7629-clk.h        |  2 --
 include/dt-bindings/clock/mt8135-clk.h        |  4 ---
 include/dt-bindings/clock/mt8167-clk.h        |  6 ----
 include/dt-bindings/clock/mt8173-clk.h        |  8 -----
 include/dt-bindings/clock/mt8183-clk.h        | 16 ----------
 include/dt-bindings/clock/mt8186-clk.h        | 16 ----------
 include/dt-bindings/clock/mt8192-clk.h        | 26 ----------------
 include/dt-bindings/clock/mt8195-clk.h        | 30 -------------------
 include/dt-bindings/clock/mt8516-clk.h        |  2 --
 19 files changed, 225 deletions(-)

diff --git a/include/dt-bindings/clock/mediatek,mt6795-clk.h b/include/dt-bindings/clock/mediatek,mt6795-clk.h
index 9902906ac902..b35ae3c27d61 100644
--- a/include/dt-bindings/clock/mediatek,mt6795-clk.h
+++ b/include/dt-bindings/clock/mediatek,mt6795-clk.h
@@ -135,7 +135,6 @@
 #define CLK_TOP_APLL2_DIV3		124
 #define CLK_TOP_APLL2_DIV4		125
 #define CLK_TOP_APLL2_DIV5		126
-#define CLK_TOP_NR_CLK			127
 
 /* APMIXED_SYS */
 #define CLK_APMIXED_ARMCA53PLL		0
@@ -169,7 +168,6 @@
 #define CLK_INFRA_KP			13
 #define CLK_INFRA_CA53_C0_SEL		14
 #define CLK_INFRA_CA53_C1_SEL		15
-#define CLK_INFRA_NR_CLK		16
 
 /* PERI_SYS */
 #define CLK_PERI_NFI			0
@@ -206,14 +204,12 @@
 #define CLK_PERI_UART1_SEL		31
 #define CLK_PERI_UART2_SEL		32
 #define CLK_PERI_UART3_SEL		33
-#define CLK_PERI_NR_CLK			34
 
 /* MFG */
 #define CLK_MFG_BAXI			0
 #define CLK_MFG_BMEM			1
 #define CLK_MFG_BG3D			2
 #define CLK_MFG_B26M			3
-#define CLK_MFG_NR_CLK			4
 
 /* MM_SYS */
 #define CLK_MM_SMI_COMMON		0
@@ -258,18 +254,15 @@
 #define CLK_MM_DSI1_DIGITAL		39
 #define CLK_MM_DPI_PIXEL		40
 #define CLK_MM_DPI_ENGINE		41
-#define CLK_MM_NR_CLK			42
 
 /* VDEC_SYS */
 #define CLK_VDEC_CKEN			0
 #define CLK_VDEC_LARB_CKEN		1
-#define CLK_VDEC_NR_CLK			2
 
 /* VENC_SYS */
 #define CLK_VENC_LARB			0
 #define CLK_VENC_VENC			1
 #define CLK_VENC_JPGENC			2
 #define CLK_VENC_JPGDEC			3
-#define CLK_VENC_NR_CLK			4
 
 #endif /* _DT_BINDINGS_CLK_MT6795_H */
diff --git a/include/dt-bindings/clock/mediatek,mt7988-clk.h b/include/dt-bindings/clock/mediatek,mt7988-clk.h
index 63376e40f14d..5016070a39ba 100644
--- a/include/dt-bindings/clock/mediatek,mt7988-clk.h
+++ b/include/dt-bindings/clock/mediatek,mt7988-clk.h
@@ -252,26 +252,22 @@
 #define CLK_ETHDMA_GP3_EN			6
 #define CLK_ETHDMA_ESW_EN			7
 #define CLK_ETHDMA_CRYPT0_EN			8
-#define CLK_ETHDMA_NR_CLK			9
 
 /* SGMIISYS_0 */
 
 #define CLK_SGM0_TX_EN				0
 #define CLK_SGM0_RX_EN				1
-#define CLK_SGMII0_NR_CLK			2
 
 /* SGMIISYS_1 */
 
 #define CLK_SGM1_TX_EN				0
 #define CLK_SGM1_RX_EN				1
-#define CLK_SGMII1_NR_CLK			2
 
 /* ETHWARP */
 
 #define CLK_ETHWARP_WOCPU2_EN			0
 #define CLK_ETHWARP_WOCPU1_EN			1
 #define CLK_ETHWARP_WOCPU0_EN			2
-#define CLK_ETHWARP_NR_CLK			3
 
 /* XFIPLL */
 #define CLK_XFIPLL_PLL				0
diff --git a/include/dt-bindings/clock/mediatek,mt8188-clk.h b/include/dt-bindings/clock/mediatek,mt8188-clk.h
index 0e87f61c90f4..0ea5f9ec51d2 100644
--- a/include/dt-bindings/clock/mediatek,mt8188-clk.h
+++ b/include/dt-bindings/clock/mediatek,mt8188-clk.h
@@ -294,7 +294,6 @@
 #define CLK_INFRA_AO_66M_MCLK_CK		75
 #define CLK_INFRA_AO_PCIE_PL_P_250M_P0		76
 #define CLK_INFRA_AO_RG_AES_MSDCFDE_CK_0P	77
-#define CLK_INFRA_AO_NR_CLK			78
 
 /* APMIXEDSYS */
 #define CLK_APMIXED_ETHPLL			0
@@ -313,11 +312,9 @@
 #define CLK_APMIXED_APLL5			13
 #define CLK_APMIXED_MFGPLL			14
 #define CLK_APMIXED_PLL_SSUSB26M_EN		15
-#define CLK_APMIXED_NR_CLK			16
 
 /* AUDIODSP */
 #define CLK_AUDIODSP_AUDIO26M			0
-#define CLK_AUDIODSP_NR_CLK			1
 
 /* PERICFG_AO */
 #define CLK_PERI_AO_ETHERNET			0
@@ -333,27 +330,22 @@
 #define CLK_PERI_AO_SSUSB_XHCI			10
 #define CLK_PERI_AO_ETHERNET_MAC		11
 #define CLK_PERI_AO_PCIE_P0_FMEM		12
-#define CLK_PERI_AO_NR_CLK			13
 
 /* IMP_IIC_WRAP_C */
 #define CLK_IMP_IIC_WRAP_C_AP_CLOCK_I2C0	0
 #define CLK_IMP_IIC_WRAP_C_AP_CLOCK_I2C2	1
 #define CLK_IMP_IIC_WRAP_C_AP_CLOCK_I2C3	2
-#define CLK_IMP_IIC_WRAP_C_NR_CLK		3
 
 /* IMP_IIC_WRAP_W */
 #define CLK_IMP_IIC_WRAP_W_AP_CLOCK_I2C1	0
 #define CLK_IMP_IIC_WRAP_W_AP_CLOCK_I2C4	1
-#define CLK_IMP_IIC_WRAP_W_NR_CLK		2
 
 /* IMP_IIC_WRAP_EN */
 #define CLK_IMP_IIC_WRAP_EN_AP_CLOCK_I2C5	0
 #define CLK_IMP_IIC_WRAP_EN_AP_CLOCK_I2C6	1
-#define CLK_IMP_IIC_WRAP_EN_NR_CLK		2
 
 /* MFGCFG */
 #define CLK_MFGCFG_BG3D				0
-#define CLK_MFGCFG_NR_CLK			1
 
 /* VPPSYS0 */
 #define CLK_VPP0_MDP_FG				0
@@ -401,14 +393,12 @@
 #define CLK_VPP0_WARP0_ASYNC			42
 #define CLK_VPP0_WARP1_RELAY			43
 #define CLK_VPP0_WARP1_ASYNC			44
-#define CLK_VPP0_NR_CLK				45
 
 /* WPESYS */
 #define CLK_WPE_TOP_WPE_VPP0			0
 #define CLK_WPE_TOP_SMI_LARB7			1
 #define CLK_WPE_TOP_WPESYS_EVENT_TX		2
 #define CLK_WPE_TOP_SMI_LARB7_PCLK_EN		3
-#define CLK_WPE_TOP_NR_CLK			4
 
 /* WPESYS_VPP0 */
 #define CLK_WPE_VPP0_VECI			0
@@ -434,7 +424,6 @@
 #define CLK_WPE_VPP0_MDP_CROP			20
 #define CLK_WPE_VPP0_ISP_CROP			21
 #define CLK_WPE_VPP0_TOP			22
-#define CLK_WPE_VPP0_NR_CLK			23
 
 /* VPPSYS1 */
 #define CLK_VPP1_SVPP1_MDP_OVL			0
@@ -489,7 +478,6 @@
 #define CLK_VPP1_VPP_SPLIT_DGI			49
 #define CLK_VPP1_DL_CON_OCC			50
 #define CLK_VPP1_VPP_SPLIT_26M			51
-#define CLK_VPP1_NR_CLK				52
 
 /* IMGSYS */
 #define CLK_IMGSYS_MAIN_LARB9			0
@@ -502,22 +490,18 @@
 #define CLK_IMGSYS_MAIN_WPE1			7
 #define CLK_IMGSYS_MAIN_WPE2			8
 #define CLK_IMGSYS_MAIN_GALS			9
-#define CLK_IMGSYS_MAIN_NR_CLK			10
 
 /* IMGSYS1_DIP_TOP */
 #define CLK_IMGSYS1_DIP_TOP_LARB10		0
 #define CLK_IMGSYS1_DIP_TOP_DIP_TOP		1
-#define CLK_IMGSYS1_DIP_TOP_NR_CLK		2
 
 /* IMGSYS1_DIP_NR */
 #define CLK_IMGSYS1_DIP_NR_LARB15		0
 #define CLK_IMGSYS1_DIP_NR_DIP_NR		1
-#define CLK_IMGSYS1_DIP_NR_NR_CLK		2
 
 /* IMGSYS_WPE1 */
 #define CLK_IMGSYS_WPE1_LARB11			0
 #define CLK_IMGSYS_WPE1				1
-#define CLK_IMGSYS_WPE1_NR_CLK			2
 
 /* IPESYS */
 #define CLK_IPE_DPE				0
@@ -525,17 +509,14 @@
 #define CLK_IPE_ME				2
 #define CLK_IPESYS_TOP				3
 #define CLK_IPE_SMI_LARB12			4
-#define CLK_IPE_NR_CLK				5
 
 /* IMGSYS_WPE2 */
 #define CLK_IMGSYS_WPE2_LARB11			0
 #define CLK_IMGSYS_WPE2				1
-#define CLK_IMGSYS_WPE2_NR_CLK			2
 
 /* IMGSYS_WPE3 */
 #define CLK_IMGSYS_WPE3_LARB11			0
 #define CLK_IMGSYS_WPE3				1
-#define CLK_IMGSYS_WPE3_NR_CLK			2
 
 /* CAMSYS */
 #define CLK_CAM_MAIN_LARB13			0
@@ -563,37 +544,31 @@
 #define CLK_CAM_MAIN_CAM2MM0_GALS		22
 #define CLK_CAM_MAIN_CAM2MM1_GALS		23
 #define CLK_CAM_MAIN_CAM2SYS_GALS		24
-#define CLK_CAM_MAIN_NR_CLK			25
 
 /* CAMSYS_RAWA */
 #define CLK_CAM_RAWA_LARBX			0
 #define CLK_CAM_RAWA_CAM			1
 #define CLK_CAM_RAWA_CAMTG			2
-#define CLK_CAM_RAWA_NR_CLK			3
 
 /* CAMSYS_YUVA */
 #define CLK_CAM_YUVA_LARBX			0
 #define CLK_CAM_YUVA_CAM			1
 #define CLK_CAM_YUVA_CAMTG			2
-#define CLK_CAM_YUVA_NR_CLK			3
 
 /* CAMSYS_RAWB */
 #define CLK_CAM_RAWB_LARBX			0
 #define CLK_CAM_RAWB_CAM			1
 #define CLK_CAM_RAWB_CAMTG			2
-#define CLK_CAM_RAWB_NR_CLK			3
 
 /* CAMSYS_YUVB */
 #define CLK_CAM_YUVB_LARBX			0
 #define CLK_CAM_YUVB_CAM			1
 #define CLK_CAM_YUVB_CAMTG			2
-#define CLK_CAM_YUVB_NR_CLK			3
 
 /* CCUSYS */
 #define CLK_CCU_LARB27				0
 #define CLK_CCU_AHB				1
 #define CLK_CCU_CCU0				2
-#define CLK_CCU_NR_CLK				3
 
 /* VDECSYS_SOC */
 #define CLK_VDEC1_SOC_LARB1			0
@@ -603,7 +578,6 @@
 #define CLK_VDEC1_SOC_VDEC			4
 #define CLK_VDEC1_SOC_VDEC_ACTIVE		5
 #define CLK_VDEC1_SOC_VDEC_ENG			6
-#define CLK_VDEC1_NR_CLK				7
 
 /* VDECSYS */
 #define CLK_VDEC2_LARB1				0
@@ -611,7 +585,6 @@
 #define CLK_VDEC2_VDEC				2
 #define CLK_VDEC2_VDEC_ACTIVE			3
 #define CLK_VDEC2_VDEC_ENG			4
-#define CLK_VDEC2_NR_CLK				5
 
 /* VENCSYS */
 #define CLK_VENC1_LARB			0
@@ -621,7 +594,6 @@
 #define CLK_VENC1_JPGDEC_C1			4
 #define CLK_VENC1_GALS			5
 #define CLK_VENC1_GALS_SRAM			6
-#define CLK_VENC1_NR_CLK				7
 
 /* VDOSYS0 */
 #define CLK_VDO0_DISP_OVL0			0
@@ -657,7 +629,6 @@
 #define CLK_VDO0_DSI0_DSI			30
 #define CLK_VDO0_DSI1_DSI			31
 #define CLK_VDO0_DP_INTF0_DP_INTF		32
-#define CLK_VDO0_NR_CLK				33
 
 /* VDOSYS1 */
 #define CLK_VDO1_SMI_LARB2			0
diff --git a/include/dt-bindings/clock/mediatek,mt8365-clk.h b/include/dt-bindings/clock/mediatek,mt8365-clk.h
index f9aff1775810..0a1f02a7d0d2 100644
--- a/include/dt-bindings/clock/mediatek,mt8365-clk.h
+++ b/include/dt-bindings/clock/mediatek,mt8365-clk.h
@@ -147,7 +147,6 @@
 #define CLK_TOP_CONN_26M		137
 #define CLK_TOP_DSP_32K			138
 #define CLK_TOP_DSP_26M			139
-#define CLK_TOP_NR_CLK			140
 
 /* INFRACFG */
 #define CLK_IFR_PMIC_TMR		0
@@ -221,11 +220,9 @@
 #define CLK_IFR_SSUSB_SYS		68
 #define CLK_IFR_SSUSB_REF		69
 #define CLK_IFR_SSUSB_XHCI		70
-#define CLK_IFR_NR_CLK			71
 
 /* PERICFG */
 #define CLK_PERIAXI			0
-#define CLK_PERI_NR_CLK			1
 
 /* APMIXEDSYS */
 #define CLK_APMIXED_ARMPLL		0
@@ -245,7 +242,6 @@
 
 /* GCE */
 #define CLK_GCE_FAXI			0
-#define CLK_GCE_NR_CLK			1
 
 /* AUDIOTOP */
 #define CLK_AUD_AFE			0
@@ -266,40 +262,31 @@
 #define CLK_AUD_I2S2_BK			15
 #define CLK_AUD_I2S3_BK			16
 #define CLK_AUD_I2S4_BK			17
-#define CLK_AUD_NR_CLK			18
 
 /* MIPI_CSI0A */
 #define CLK_MIPI0A_CSR_CSI_EN_0A	0
-#define CLK_MIPI_RX_ANA_CSI0A_NR_CLK	1
 
 /* MIPI_CSI0B */
 #define CLK_MIPI0B_CSR_CSI_EN_0B	0
-#define CLK_MIPI_RX_ANA_CSI0B_NR_CLK	1
 
 /* MIPI_CSI1A */
 #define CLK_MIPI1A_CSR_CSI_EN_1A	0
-#define CLK_MIPI_RX_ANA_CSI1A_NR_CLK	1
 
 /* MIPI_CSI1B */
 #define CLK_MIPI1B_CSR_CSI_EN_1B	0
-#define CLK_MIPI_RX_ANA_CSI1B_NR_CLK	1
 
 /* MIPI_CSI2A */
 #define CLK_MIPI2A_CSR_CSI_EN_2A	0
-#define CLK_MIPI_RX_ANA_CSI2A_NR_CLK	1
 
 /* MIPI_CSI2B */
 #define CLK_MIPI2B_CSR_CSI_EN_2B	0
-#define CLK_MIPI_RX_ANA_CSI2B_NR_CLK	1
 
 /* MCUCFG */
 #define CLK_MCU_BUS_SEL			0
-#define CLK_MCU_NR_CLK			1
 
 /* MFGCFG */
 #define CLK_MFG_BG3D			0
 #define CLK_MFG_MBIST_DIAG		1
-#define CLK_MFG_NR_CLK			2
 
 /* MMSYS */
 #define CLK_MM_MM_MDP_RDMA0		0
@@ -338,7 +325,6 @@
 #define CLK_MM_MM_DPI0			33
 #define CLK_MM_LVDSTX_PXL		34
 #define CLK_MM_LVDSTX_CTS		35
-#define CLK_MM_NR_CLK			36
 
 /* IMGSYS */
 #define CLK_CAM_LARB2			0
@@ -349,17 +335,14 @@
 #define CLK_CAMSV1			5
 #define CLK_CAM_FDVT			6
 #define CLK_CAM_WPE			7
-#define CLK_CAM_NR_CLK			8
 
 /* VDECSYS */
 #define CLK_VDEC_VDEC			0
 #define CLK_VDEC_LARB1			1
-#define CLK_VDEC_NR_CLK			2
 
 /* VENCSYS */
 #define CLK_VENC			0
 #define CLK_VENC_JPGENC			1
-#define CLK_VENC_NR_CLK			2
 
 /* APUSYS */
 #define CLK_APU_IPU_CK			0
@@ -368,6 +351,5 @@
 #define CLK_APU_IF_CK			3
 #define CLK_APU_EDMA			4
 #define CLK_APU_AHB			5
-#define CLK_APU_NR_CLK			6
 
 #endif /* _DT_BINDINGS_CLK_MT8365_H */
diff --git a/include/dt-bindings/clock/mt2701-clk.h b/include/dt-bindings/clock/mt2701-clk.h
index 6d531d5ae065..df501373f2ad 100644
--- a/include/dt-bindings/clock/mt2701-clk.h
+++ b/include/dt-bindings/clock/mt2701-clk.h
@@ -168,7 +168,6 @@
 #define CLK_TOP_AUD_EXT2			156
 #define CLK_TOP_NFI1X_PAD			157
 #define CLK_TOP_AXISEL_D4			158
-#define CLK_TOP_NR				159
 
 /* APMIXEDSYS */
 
@@ -186,12 +185,10 @@
 #define CLK_APMIXED_AUD2PLL			12
 #define CLK_APMIXED_TVD2PLL			13
 #define CLK_APMIXED_HDMI_REF			14
-#define CLK_APMIXED_NR				15
 
 /* DDRPHY */
 
 #define CLK_DDRPHY_VENCPLL			1
-#define CLK_DDRPHY_NR				2
 
 /* INFRACFG */
 
@@ -215,7 +212,6 @@
 #define CLK_INFRA_DDCCI				18
 #define CLK_INFRA_CLK_13M			19
 #define CLK_INFRA_CPUSEL                        20
-#define CLK_INFRA_NR				21
 
 /* PERICFG */
 
@@ -269,7 +265,6 @@
 #define CLK_PERI_UART1_SEL			46
 #define CLK_PERI_UART2_SEL			47
 #define CLK_PERI_UART3_SEL			48
-#define CLK_PERI_NR				49
 
 /* AUDIO */
 
@@ -346,7 +341,6 @@
 #define CLK_AUD_MEM_ASRC5			68
 #define CLK_AUD_DSD_ENC				69
 #define CLK_AUD_ASRC_BRG			70
-#define CLK_AUD_NR				71
 
 /* MMSYS */
 
@@ -385,7 +379,6 @@
 #define CLK_MM_HDMI_AUDIO			32
 #define CLK_MM_HDMI_SPDIF			33
 #define CLK_MM_TVE_FMM				34
-#define CLK_MM_NR				35
 
 /* IMGSYS */
 
@@ -395,13 +388,11 @@
 #define CLK_IMG_JPGDEC				4
 #define CLK_IMG_VENC_LT				5
 #define CLK_IMG_VENC				6
-#define CLK_IMG_NR				7
 
 /* VDEC */
 
 #define CLK_VDEC_CKGEN				1
 #define CLK_VDEC_LARB				2
-#define CLK_VDEC_NR				3
 
 /* HIFSYS */
 
@@ -410,7 +401,6 @@
 #define CLK_HIFSYS_PCIE0			3
 #define CLK_HIFSYS_PCIE1			4
 #define CLK_HIFSYS_PCIE2			5
-#define CLK_HIFSYS_NR				6
 
 /* ETHSYS */
 #define CLK_ETHSYS_HSDMA			1
@@ -421,11 +411,9 @@
 #define CLK_ETHSYS_GDMA				6
 #define CLK_ETHSYS_I2S				7
 #define CLK_ETHSYS_CRYPTO			8
-#define CLK_ETHSYS_NR				9
 
 /* G3DSYS */
 #define CLK_G3DSYS_CORE				1
-#define CLK_G3DSYS_NR				2
 
 /* BDP */
 
@@ -479,6 +467,5 @@
 #define CLK_BDP_LARBRT_DRAM			47
 #define CLK_BDP_TMDS_SYN			48
 #define CLK_BDP_HDMI_MON			49
-#define CLK_BDP_NR				50
 
 #endif /* _DT_BINDINGS_CLK_MT2701_H */
diff --git a/include/dt-bindings/clock/mt2712-clk.h b/include/dt-bindings/clock/mt2712-clk.h
index 0800d9ce7c6a..b46eb1a38f2d 100644
--- a/include/dt-bindings/clock/mt2712-clk.h
+++ b/include/dt-bindings/clock/mt2712-clk.h
@@ -24,7 +24,6 @@
 #define CLK_APMIXED_ARMCA35PLL		12
 #define CLK_APMIXED_ARMCA72PLL		13
 #define CLK_APMIXED_ETHERPLL		14
-#define CLK_APMIXED_NR_CLK		15
 
 /* TOPCKGEN */
 
@@ -221,7 +220,6 @@
 #define CLK_TOP_NFIECC_EN		190
 #define CLK_TOP_NFI1X_CK_EN		191
 #define CLK_TOP_APLL2_D3		192
-#define CLK_TOP_NR_CLK			193
 
 /* INFRACFG */
 
@@ -232,7 +230,6 @@
 #define CLK_INFRA_AO_SPI0		4
 #define CLK_INFRA_AO_SPI1		5
 #define CLK_INFRA_AO_UART5		6
-#define CLK_INFRA_NR_CLK		7
 
 /* PERICFG */
 
@@ -282,19 +279,16 @@
 #define CLK_PERI_MSDC50_3_HCLK_EN	43
 #define CLK_PERI_MSDC30_0_QTR_EN	44
 #define CLK_PERI_MSDC30_3_QTR_EN	45
-#define CLK_PERI_NR_CLK			46
 
 /* MCUCFG */
 
 #define CLK_MCU_MP0_SEL			0
 #define CLK_MCU_MP2_SEL			1
 #define CLK_MCU_BUS_SEL			2
-#define CLK_MCU_NR_CLK			3
 
 /* MFGCFG */
 
 #define CLK_MFG_BG3D			0
-#define CLK_MFG_NR_CLK			1
 
 /* MMSYS */
 
@@ -361,7 +355,6 @@
 #define CLK_MM_DSI2_DIGITAL		60
 #define CLK_MM_DSI3			61
 #define CLK_MM_DSI3_DIGITAL		62
-#define CLK_MM_NR_CLK			63
 
 /* IMGSYS */
 
@@ -371,7 +364,6 @@
 #define CLK_IMG_CAM_SV_EN		3
 #define CLK_IMG_CAM_SV1_EN		4
 #define CLK_IMG_CAM_SV2_EN		5
-#define CLK_IMG_NR_CLK			6
 
 /* BDPSYS */
 
@@ -403,26 +395,22 @@
 #define CLK_BDP_TVD_TDC			25
 #define CLK_BDP_TVD_54			26
 #define CLK_BDP_TVD_CBUS		27
-#define CLK_BDP_NR_CLK			28
 
 /* VDECSYS */
 
 #define CLK_VDEC_CKEN			0
 #define CLK_VDEC_LARB1_CKEN		1
 #define CLK_VDEC_IMGRZ_CKEN		2
-#define CLK_VDEC_NR_CLK			3
 
 /* VENCSYS */
 
 #define CLK_VENC_SMI_COMMON_CON		0
 #define CLK_VENC_VENC			1
 #define CLK_VENC_SMI_LARB6		2
-#define CLK_VENC_NR_CLK			3
 
 /* JPGDECSYS */
 
 #define CLK_JPGDEC_JPGDEC1		0
 #define CLK_JPGDEC_JPGDEC		1
-#define CLK_JPGDEC_NR_CLK		2
 
 #endif /* _DT_BINDINGS_CLK_MT2712_H */
diff --git a/include/dt-bindings/clock/mt6765-clk.h b/include/dt-bindings/clock/mt6765-clk.h
index eb97e568518e..22b46efb4000 100644
--- a/include/dt-bindings/clock/mt6765-clk.h
+++ b/include/dt-bindings/clock/mt6765-clk.h
@@ -239,12 +239,10 @@
 #define CLK_AUDIO_I2S2_BCLK		8
 #define CLK_AUDIO_I2S3_BCLK		9
 #define CLK_AUDIO_I2S4_BCLK		10
-#define CLK_AUDIO_NR_CLK		11
 
 /* MIPI_RX_ANA_CSI0A */
 
 #define CLK_MIPI0A_CSR_CSI_EN_0A	0
-#define CLK_MIPI0A_NR_CLK		1
 
 /* MMSYS_CONFIG */
 
@@ -278,7 +276,6 @@
 #define CLK_MM_IMG_DL_ASYNC_TOP		27
 #define CLK_MM_DIG_DSI			28
 #define CLK_MM_F26M_HRTWT		29
-#define CLK_MM_NR_CLK			30
 
 /* IMGSYS */
 
@@ -287,7 +284,6 @@
 #define CLK_IMG_FDVT			2
 #define CLK_IMG_DPE			3
 #define CLK_IMG_RSC			4
-#define CLK_IMG_NR_CLK			5
 
 /* VENCSYS */
 
@@ -295,7 +291,6 @@
 #define CLK_VENC_SET1_VENC		1
 #define CLK_VENC_SET2_JPGENC		2
 #define CLK_VENC_SET3_VDEC		3
-#define CLK_VENC_NR_CLK			4
 
 /* CAMSYS */
 
@@ -308,6 +303,5 @@
 #define CLK_CAMSV1			6
 #define CLK_CAMSV2			7
 #define CLK_CAM_CCU			8
-#define CLK_CAM_NR_CLK			9
 
 #endif /* _DT_BINDINGS_CLK_MT6765_H */
diff --git a/include/dt-bindings/clock/mt6779-clk.h b/include/dt-bindings/clock/mt6779-clk.h
index b083139afbd2..f8a4475fbc1b 100644
--- a/include/dt-bindings/clock/mt6779-clk.h
+++ b/include/dt-bindings/clock/mt6779-clk.h
@@ -160,7 +160,6 @@
 #define CLK_TOP_ADSPPLL_D6		150
 #define CLK_TOP_OSC_D10			151
 #define CLK_TOP_UNIVPLL_D3_D16		152
-#define CLK_TOP_NR_CLK			153
 
 /* APMIXED */
 #define CLK_APMIXED_ARMPLL_LL		1
@@ -187,7 +186,6 @@
 #define CLK_APMIXED_CLKSQ_LVPLL_26M	22
 #define CLK_APMIXED_MIPID0_26M		23
 #define CLK_APMIXED_MIPID1_26M		24
-#define CLK_APMIXED_NR_CLK		25
 
 /* CAMSYS */
 #define CLK_CAM_LARB10			1
@@ -203,7 +201,6 @@
 #define CLK_CAM_CAMSV3			11
 #define CLK_CAM_CCU			12
 #define CLK_CAM_FAKE_ENG		13
-#define CLK_CAM_NR_CLK			14
 
 /* INFRA */
 #define CLK_INFRA_PMIC_TMR		1
@@ -313,11 +310,9 @@
 #define CLK_INFRA_SSUSB_XHCI		105
 #define CLK_INFRA_SPI6			106
 #define CLK_INFRA_SPI7			107
-#define CLK_INFRA_NR_CLK		108
 
 /* MFGCFG */
 #define CLK_MFGCFG_BG3D			1
-#define CLK_MFGCFG_NR_CLK		2
 
 /* IMG */
 #define CLK_IMG_WPE_A			1
@@ -325,7 +320,6 @@
 #define CLK_IMG_DIP			3
 #define CLK_IMG_LARB6			4
 #define CLK_IMG_LARB5			5
-#define CLK_IMG_NR_CLK			6
 
 /* IPE */
 #define CLK_IPE_LARB7			1
@@ -335,7 +329,6 @@
 #define CLK_IPE_FE			5
 #define CLK_IPE_RSC			6
 #define CLK_IPE_DPE			7
-#define CLK_IPE_NR_CLK			8
 
 /* MM_CONFIG */
 #define CLK_MM_SMI_COMMON		1
@@ -388,19 +381,16 @@
 #define CLK_MM_DISP_POSTMASK0		48
 #define CLK_MM_DISP_HRT_BW		49
 #define CLK_MM_DISP_OVL_FBDC		50
-#define CLK_MM_NR_CLK			51
 
 /* VDEC_GCON */
 #define CLK_VDEC_VDEC			1
 #define CLK_VDEC_LARB1			2
-#define CLK_VDEC_GCON_NR_CLK		3
 
 /* VENC_GCON */
 #define CLK_VENC_GCON_LARB		1
 #define CLK_VENC_GCON_VENC		2
 #define CLK_VENC_GCON_JPGENC		3
 #define CLK_VENC_GCON_GALS		4
-#define CLK_VENC_GCON_NR_CLK		5
 
 /* AUD */
 #define CLK_AUD_AFE			1
@@ -431,6 +421,5 @@
 #define CLK_AUD_3RD_DAC_PREDIS		26
 #define CLK_AUD_3RD_DAC_TML		27
 #define CLK_AUD_3RD_DAC_HIRES		28
-#define CLK_AUD_NR_CLK			29
 
 #endif /* _DT_BINDINGS_CLK_MT6779_H */
diff --git a/include/dt-bindings/clock/mt6797-clk.h b/include/dt-bindings/clock/mt6797-clk.h
index dc23ddb754b1..195456c132c0 100644
--- a/include/dt-bindings/clock/mt6797-clk.h
+++ b/include/dt-bindings/clock/mt6797-clk.h
@@ -102,7 +102,6 @@
 #define	CLK_TOP_MSDCPLL_D2			92
 #define	CLK_TOP_MSDCPLL_D4			93
 #define	CLK_TOP_MSDCPLL_D8			94
-#define	CLK_TOP_NR				95
 
 /* APMIXED_SYS */
 #define CLK_APMIXED_MAINPLL			1
@@ -115,7 +114,6 @@
 #define CLK_APMIXED_VDECPLL			8
 #define CLK_APMIXED_APLL1			9
 #define CLK_APMIXED_APLL2			10
-#define CLK_APMIXED_NR				11
 
 /* INFRA_SYS */
 #define	CLK_INFRA_PMIC_TMR			1
@@ -202,14 +200,12 @@
 #define	CLK_INFRA_DRAMC_B_CONF			82
 #define	CLK_INFRA_MFG_VCG			83
 #define	CLK_INFRA_13M				84
-#define	CLK_INFRA_NR				85
 
 /* IMG_SYS */
 #define	CLK_IMG_FDVT				1
 #define	CLK_IMG_DPE				2
 #define	CLK_IMG_DIP				3
 #define	CLK_IMG_LARB6				4
-#define	CLK_IMG_NR				5
 
 /* MM_SYS */
 #define	CLK_MM_SMI_COMMON			1
@@ -254,20 +250,17 @@
 #define	CLK_MM_FAKE_ENG2			40
 #define	CLK_MM_DSI0_INTERFACE_CLOCK		41
 #define	CLK_MM_DSI1_INTERFACE_CLOCK		42
-#define	CLK_MM_NR				43
 
 /* VDEC_SYS */
 #define	CLK_VDEC_CKEN_ENG			1
 #define	CLK_VDEC_ACTIVE				2
 #define	CLK_VDEC_CKEN				3
 #define	CLK_VDEC_LARB1_CKEN			4
-#define	CLK_VDEC_NR				5
 
 /* VENC_SYS */
 #define	CLK_VENC_0				1
 #define	CLK_VENC_1				2
 #define	CLK_VENC_2				3
 #define	CLK_VENC_3				4
-#define	CLK_VENC_NR				5
 
 #endif /* _DT_BINDINGS_CLK_MT6797_H */
diff --git a/include/dt-bindings/clock/mt7622-clk.h b/include/dt-bindings/clock/mt7622-clk.h
index a173eb132892..4756cb752a09 100644
--- a/include/dt-bindings/clock/mt7622-clk.h
+++ b/include/dt-bindings/clock/mt7622-clk.h
@@ -118,7 +118,6 @@
 #define CLK_TOP_I2S3_MCK_DIV_PD		106
 #define CLK_TOP_A1SYS_HP_DIV_PD		107
 #define CLK_TOP_A2SYS_HP_DIV_PD		108
-#define CLK_TOP_NR_CLK			109
 
 /* INFRACFG */
 
@@ -129,7 +128,6 @@
 #define CLK_INFRA_APXGPT_PD		4
 #define CLK_INFRA_PMIC_PD		5
 #define CLK_INFRA_TRNG			6
-#define CLK_INFRA_NR_CLK		7
 
 /* PERICFG */
 
@@ -163,7 +161,6 @@
 #define CLK_PERI_NFIECC_PD		27
 #define CLK_PERI_FLASH_PD		28
 #define CLK_PERI_IRTX_PD		29
-#define CLK_PERI_NR_CLK			30
 
 /* APMIXEDSYS */
 
@@ -177,7 +174,6 @@
 #define CLK_APMIXED_TRGPLL		7
 #define CLK_APMIXED_SGMIPLL		8
 #define CLK_APMIXED_MAIN_CORE_EN	9
-#define CLK_APMIXED_NR_CLK		10
 
 /* AUDIOSYS */
 
@@ -238,7 +234,6 @@
 #define CLK_SSUSB_SYS_EN		3
 #define CLK_SSUSB_MCU_EN		4
 #define CLK_SSUSB_DMA_EN		5
-#define CLK_SSUSB_NR_CLK		6
 
 /* PCIESYS */
 
@@ -259,7 +254,6 @@
 #define CLK_SATA_ASIC_EN		14
 #define CLK_SATA_RBC_EN			15
 #define CLK_SATA_PM_EN			16
-#define CLK_PCIE_NR_CLK			17
 
 /* ETHSYS */
 
@@ -268,7 +262,6 @@
 #define CLK_ETH_GP2_EN			2
 #define CLK_ETH_GP1_EN			3
 #define CLK_ETH_GP0_EN			4
-#define CLK_ETH_NR_CLK			5
 
 /* SGMIISYS */
 
@@ -276,7 +269,6 @@
 #define CLK_SGMII_RX250M_EN		1
 #define CLK_SGMII_CDR_REF		2
 #define CLK_SGMII_CDR_FB		3
-#define CLK_SGMII_NR_CLK		4
 
 #endif /* _DT_BINDINGS_CLK_MT7622_H */
 
diff --git a/include/dt-bindings/clock/mt7629-clk.h b/include/dt-bindings/clock/mt7629-clk.h
index ad8e6d7f0154..6c7acebda6e1 100644
--- a/include/dt-bindings/clock/mt7629-clk.h
+++ b/include/dt-bindings/clock/mt7629-clk.h
@@ -168,7 +168,6 @@
 #define CLK_SSUSB_SYS_EN		3
 #define CLK_SSUSB_MCU_EN		4
 #define CLK_SSUSB_DMA_EN		5
-#define CLK_SSUSB_NR_CLK		6
 
 /* PCIESYS */
 #define CLK_PCIE_P1_AUX_EN		0
@@ -183,7 +182,6 @@
 #define CLK_PCIE_P0_AXI_EN		9
 #define CLK_PCIE_P0_MAC_EN		10
 #define CLK_PCIE_P0_PIPE_EN		11
-#define CLK_PCIE_NR_CLK			12
 
 /* ETHSYS */
 #define CLK_ETH_FE_EN			0
diff --git a/include/dt-bindings/clock/mt8135-clk.h b/include/dt-bindings/clock/mt8135-clk.h
index dad8365a4da3..0693bd0a56d0 100644
--- a/include/dt-bindings/clock/mt8135-clk.h
+++ b/include/dt-bindings/clock/mt8135-clk.h
@@ -101,7 +101,6 @@
 #define CLK_TOP_CCI_SEL			90
 #define CLK_TOP_APLL_SEL		91
 #define CLK_TOP_HDMIPLL_SEL		92
-#define CLK_TOP_NR_CLK			93
 
 /* APMIXED_SYS */
 
@@ -115,7 +114,6 @@
 #define CLK_APMIXED_LVDSPLL		8
 #define CLK_APMIXED_AUDPLL		9
 #define CLK_APMIXED_VDECPLL		10
-#define CLK_APMIXED_NR_CLK		11
 
 /* INFRA_SYS */
 
@@ -132,7 +130,6 @@
 #define CLK_INFRA_MFG_BUS		11
 #define CLK_INFRA_SMI			12
 #define CLK_INFRA_DBGCLK		13
-#define CLK_INFRA_NR_CLK		14
 
 /* PERI_SYS */
 
@@ -181,6 +178,5 @@
 #define CLK_PERI_UART1_SEL		43
 #define CLK_PERI_UART2_SEL		44
 #define CLK_PERI_UART3_SEL		45
-#define CLK_PERI_NR_CLK			46
 
 #endif /* _DT_BINDINGS_CLK_MT8135_H */
diff --git a/include/dt-bindings/clock/mt8167-clk.h b/include/dt-bindings/clock/mt8167-clk.h
index a96158edd817..527186fc592b 100644
--- a/include/dt-bindings/clock/mt8167-clk.h
+++ b/include/dt-bindings/clock/mt8167-clk.h
@@ -17,7 +17,6 @@
 #define CLK_APMIXED_TVDPLL		(CLK_APMIXED_NR_CLK + 0)
 #define CLK_APMIXED_LVDSPLL		(CLK_APMIXED_NR_CLK + 1)
 #define CLK_APMIXED_HDMI_REF		(CLK_APMIXED_NR_CLK + 2)
-#define MT8167_CLK_APMIXED_NR_CLK	(CLK_APMIXED_NR_CLK + 3)
 
 /* TOPCKGEN */
 
@@ -64,7 +63,6 @@
 #define CLK_TOP_DPI1_MM_SEL		(CLK_TOP_NR_CLK + 40)
 #define CLK_TOP_AXI_MFG_IN_SEL		(CLK_TOP_NR_CLK + 41)
 #define CLK_TOP_SLOW_MFG_SEL		(CLK_TOP_NR_CLK + 42)
-#define MT8167_CLK_TOP_NR_CLK		(CLK_TOP_NR_CLK + 43)
 
 /* MFGCFG */
 
@@ -72,7 +70,6 @@
 #define CLK_MFG_BMEM			1
 #define CLK_MFG_BG3D			2
 #define CLK_MFG_B26M			3
-#define CLK_MFG_NR_CLK			4
 
 /* MMSYS */
 
@@ -110,7 +107,6 @@
 #define CLK_MM_HDMI_SPDIF		31
 #define CLK_MM_HDMI_ADSP_BCK		32
 #define CLK_MM_HDMI_PLL			33
-#define CLK_MM_NR_CLK			34
 
 /* IMGSYS */
 
@@ -120,12 +116,10 @@
 #define CLK_IMG_SEN_TG			3
 #define CLK_IMG_SEN_CAM			4
 #define CLK_IMG_VENC			5
-#define CLK_IMG_NR_CLK			6
 
 /* VDECSYS */
 
 #define CLK_VDEC_CKEN			0
 #define CLK_VDEC_LARB1_CKEN		1
-#define CLK_VDEC_NR_CLK			2
 
 #endif /* _DT_BINDINGS_CLK_MT8167_H */
diff --git a/include/dt-bindings/clock/mt8173-clk.h b/include/dt-bindings/clock/mt8173-clk.h
index 89e982f771db..4fd3181122dc 100644
--- a/include/dt-bindings/clock/mt8173-clk.h
+++ b/include/dt-bindings/clock/mt8173-clk.h
@@ -149,7 +149,6 @@
 #define CLK_TOP_DSI1_DIG		139
 #define CLK_TOP_LVDS_PXL		140
 #define CLK_TOP_LVDS_CTS		141
-#define CLK_TOP_NR_CLK			142
 
 /* APMIXED_SYS */
 
@@ -187,7 +186,6 @@
 #define CLK_INFRA_CLK_13M		12
 #define CLK_INFRA_CA53SEL               13
 #define CLK_INFRA_CA72SEL               14
-#define CLK_INFRA_NR_CLK                15
 
 /* PERI_SYS */
 
@@ -230,7 +228,6 @@
 #define CLK_PERI_UART1_SEL		37
 #define CLK_PERI_UART2_SEL		38
 #define CLK_PERI_UART3_SEL		39
-#define CLK_PERI_NR_CLK			40
 
 /* IMG_SYS */
 
@@ -241,7 +238,6 @@
 #define CLK_IMG_SEN_CAM			5
 #define CLK_IMG_CAM_SV			6
 #define CLK_IMG_FD			7
-#define CLK_IMG_NR_CLK			8
 
 /* MFG_SYS */
 
@@ -304,13 +300,11 @@
 #define CLK_MM_SMI_LARB4		50
 #define CLK_MM_HDMI_HDCP		51
 #define CLK_MM_HDMI_HDCP24M		52
-#define CLK_MM_NR_CLK			53
 
 /* VDEC_SYS */
 
 #define CLK_VDEC_CKEN			1
 #define CLK_VDEC_LARB_CKEN		2
-#define CLK_VDEC_NR_CLK			3
 
 /* VENC_SYS */
 
@@ -318,12 +312,10 @@
 #define CLK_VENC_CKE1			2
 #define CLK_VENC_CKE2			3
 #define CLK_VENC_CKE3			4
-#define CLK_VENC_NR_CLK			5
 
 /* VENCLT_SYS */
 
 #define CLK_VENCLT_CKE0			1
 #define CLK_VENCLT_CKE1			2
-#define CLK_VENCLT_NR_CLK		3
 
 #endif /* _DT_BINDINGS_CLK_MT8173_H */
diff --git a/include/dt-bindings/clock/mt8183-clk.h b/include/dt-bindings/clock/mt8183-clk.h
index a7b470b0ec8a..e5813611bc12 100644
--- a/include/dt-bindings/clock/mt8183-clk.h
+++ b/include/dt-bindings/clock/mt8183-clk.h
@@ -30,7 +30,6 @@
 #define CLK_APMIXED_CLKSQ_LVPLL_26M	19
 #define CLK_APMIXED_MIPID0_26M		20
 #define CLK_APMIXED_MIPID1_26M		21
-#define CLK_APMIXED_NR_CLK		22
 
 /* TOPCKGEN */
 #define CLK_TOP_MUX_AXI			0
@@ -165,7 +164,6 @@
 #define CLK_TOP_ARMPLL_DIV_PLL1		129
 #define CLK_TOP_ARMPLL_DIV_PLL2		130
 #define CLK_TOP_UNIVPLL_D3_D16		131
-#define CLK_TOP_NR_CLK			132
 
 /* CAMSYS */
 #define CLK_CAM_LARB6			0
@@ -178,7 +176,6 @@
 #define CLK_CAM_CAMSV2			7
 #define CLK_CAM_CCU			8
 #define CLK_CAM_LARB3			9
-#define CLK_CAM_NR_CLK			10
 
 /* INFRACFG_AO */
 #define CLK_INFRA_PMIC_TMR		0
@@ -282,15 +279,12 @@
 #define CLK_INFRA_I2C7			98
 #define CLK_INFRA_I2C8			99
 #define CLK_INFRA_FBIST2FPC		100
-#define CLK_INFRA_NR_CLK		101
 
 /* PERICFG */
 #define CLK_PERI_AXI			0
-#define CLK_PERI_NR_CLK			1
 
 /* MFGCFG */
 #define CLK_MFG_BG3D			0
-#define CLK_MFG_NR_CLK			1
 
 /* IMG */
 #define CLK_IMG_OWE			0
@@ -303,7 +297,6 @@
 #define CLK_IMG_DIP			7
 #define CLK_IMG_LARB2			8
 #define CLK_IMG_LARB5			9
-#define CLK_IMG_NR_CLK			10
 
 /* MMSYS_CONFIG */
 #define CLK_MM_SMI_COMMON		0
@@ -352,18 +345,15 @@
 #define CLK_MM_MDP_CCORR		43
 #define CLK_MM_DBI_MM			44
 #define CLK_MM_DBI_IF			45
-#define CLK_MM_NR_CLK			46
 
 /* VDEC_GCON */
 #define CLK_VDEC_VDEC			0
 #define CLK_VDEC_LARB1			1
-#define CLK_VDEC_NR_CLK			2
 
 /* VENC_GCON */
 #define CLK_VENC_LARB			0
 #define CLK_VENC_VENC			1
 #define CLK_VENC_JPGENC			2
-#define CLK_VENC_NR_CLK			3
 
 /* AUDIO */
 #define CLK_AUDIO_TML			0
@@ -381,7 +371,6 @@
 #define CLK_AUDIO_I2S1			12
 #define CLK_AUDIO_PDN_ADDA6_ADC		13
 #define CLK_AUDIO_TDM			14
-#define CLK_AUDIO_NR_CLK		15
 
 /* IPU_CONN */
 #define CLK_IPU_CONN_IPU		0
@@ -399,28 +388,23 @@
 #define CLK_IPU_CONN_CAB3TO3		12
 #define CLK_IPU_CONN_CAB2TO1		13
 #define CLK_IPU_CONN_CAB3TO1_SLICE	14
-#define CLK_IPU_CONN_NR_CLK		15
 
 /* IPU_ADL */
 #define CLK_IPU_ADL_CABGEN		0
-#define CLK_IPU_ADL_NR_CLK		1
 
 /* IPU_CORE0 */
 #define CLK_IPU_CORE0_JTAG		0
 #define CLK_IPU_CORE0_AXI		1
 #define CLK_IPU_CORE0_IPU		2
-#define CLK_IPU_CORE0_NR_CLK		3
 
 /* IPU_CORE1 */
 #define CLK_IPU_CORE1_JTAG		0
 #define CLK_IPU_CORE1_AXI		1
 #define CLK_IPU_CORE1_IPU		2
-#define CLK_IPU_CORE1_NR_CLK		3
 
 /* MCUCFG */
 #define CLK_MCU_MP0_SEL			0
 #define CLK_MCU_MP2_SEL			1
 #define CLK_MCU_BUS_SEL			2
-#define CLK_MCU_NR_CLK			3
 
 #endif /* _DT_BINDINGS_CLK_MT8183_H */
diff --git a/include/dt-bindings/clock/mt8186-clk.h b/include/dt-bindings/clock/mt8186-clk.h
index a70bf67af47d..b2f650653d0c 100644
--- a/include/dt-bindings/clock/mt8186-clk.h
+++ b/include/dt-bindings/clock/mt8186-clk.h
@@ -12,7 +12,6 @@
 #define CLK_MCU_ARMPLL_LL_SEL		0
 #define CLK_MCU_ARMPLL_BL_SEL		1
 #define CLK_MCU_ARMPLL_BUS_SEL		2
-#define CLK_MCU_NR_CLK			3
 
 /* TOPCKGEN */
 
@@ -152,7 +151,6 @@
 #define CLK_TOP_APLL12_CK_DIV2		133
 #define CLK_TOP_APLL12_CK_DIV4		134
 #define CLK_TOP_APLL12_CK_DIV_TDMOUT_M	135
-#define CLK_TOP_NR_CLK			136
 
 /* INFRACFG_AO */
 
@@ -257,7 +255,6 @@
 #define CLK_INFRA_AO_FADSP		98
 #define CLK_INFRA_AO_FLASHIF_133M	99
 #define CLK_INFRA_AO_FLASHIF_66M	100
-#define CLK_INFRA_AO_NR_CLK		101
 
 /* APMIXEDSYS */
 
@@ -289,12 +286,10 @@
 #define CLK_IMP_IIC_WRAP_AP_CLOCK_I2C7	7
 #define CLK_IMP_IIC_WRAP_AP_CLOCK_I2C8	8
 #define CLK_IMP_IIC_WRAP_AP_CLOCK_I2C9	9
-#define CLK_IMP_IIC_WRAP_NR_CLK		10
 
 /* MFGCFG */
 
 #define CLK_MFG_BG3D			0
-#define CLK_MFG_NR_CLK			1
 
 /* MMSYS */
 
@@ -323,7 +318,6 @@
 #define CLK_MM_DISP_DPI			22
 #define CLK_MM_DSI0_DSI_CK_DOMAIN	23
 #define CLK_MM_DISP_26M			24
-#define CLK_MM_NR_CLK			25
 
 /* WPESYS */
 
@@ -331,7 +325,6 @@
 #define CLK_WPE_SMI_LARB8_CK_EN		1
 #define CLK_WPE_SYS_EVENT_TX_CK_EN	2
 #define CLK_WPE_SMI_LARB8_PCLK_EN	3
-#define CLK_WPE_NR_CLK			4
 
 /* IMGSYS1 */
 
@@ -339,7 +332,6 @@
 #define CLK_IMG1_LARB10_IMG1		1
 #define CLK_IMG1_DIP			2
 #define CLK_IMG1_GALS_IMG1		3
-#define CLK_IMG1_NR_CLK			4
 
 /* IMGSYS2 */
 
@@ -349,7 +341,6 @@
 #define CLK_IMG2_WPE			3
 #define CLK_IMG2_MSS			4
 #define CLK_IMG2_GALS_IMG2		5
-#define CLK_IMG2_NR_CLK			6
 
 /* VDECSYS */
 
@@ -361,7 +352,6 @@
 #define CLK_VDEC_CKEN			5
 #define CLK_VDEC_ACTIVE			6
 #define CLK_VDEC_CKEN_ENG		7
-#define CLK_VDEC_NR_CLK			8
 
 /* VENCSYS */
 
@@ -369,7 +359,6 @@
 #define CLK_VENC_CKE1_VENC		1
 #define CLK_VENC_CKE2_JPGENC		2
 #define CLK_VENC_CKE5_GALS		3
-#define CLK_VENC_NR_CLK			4
 
 /* CAMSYS */
 
@@ -388,21 +377,18 @@
 #define CLK_CAM_FAKE_ENG		12
 #define CLK_CAM_CCU_GALS		13
 #define CLK_CAM2MM_GALS			14
-#define CLK_CAM_NR_CLK			15
 
 /* CAMSYS_RAWA */
 
 #define CLK_CAM_RAWA_LARBX_RAWA		0
 #define CLK_CAM_RAWA			1
 #define CLK_CAM_RAWA_CAMTG_RAWA		2
-#define CLK_CAM_RAWA_NR_CLK		3
 
 /* CAMSYS_RAWB */
 
 #define CLK_CAM_RAWB_LARBX_RAWB		0
 #define CLK_CAM_RAWB			1
 #define CLK_CAM_RAWB_CAMTG_RAWB		2
-#define CLK_CAM_RAWB_NR_CLK		3
 
 /* MDPSYS */
 
@@ -428,7 +414,6 @@
 #define CLK_MDP_IMG_DL_RELAY0_ASYNC0	19
 #define CLK_MDP_IMG_DL_RELAY1_ASYNC1	20
 #define CLK_MDP_IMG_DL_RELAY2_ASYNC2	21
-#define CLK_MDP_NR_CLK			22
 
 /* IPESYS */
 
@@ -440,6 +425,5 @@
 #define CLK_IPE_RSC			5
 #define CLK_IPE_DPE			6
 #define CLK_IPE_GALS_IPE		7
-#define CLK_IPE_NR_CLK			8
 
 #endif /* _DT_BINDINGS_CLK_MT8186_H */
diff --git a/include/dt-bindings/clock/mt8192-clk.h b/include/dt-bindings/clock/mt8192-clk.h
index 5ab68f15a256..e9d4711f37c7 100644
--- a/include/dt-bindings/clock/mt8192-clk.h
+++ b/include/dt-bindings/clock/mt8192-clk.h
@@ -164,7 +164,6 @@
 #define CLK_TOP_APLL12_DIV9		152
 #define CLK_TOP_SSUSB_TOP_REF		153
 #define CLK_TOP_SSUSB_PHY_REF		154
-#define CLK_TOP_NR_CLK			155
 
 /* INFRACFG */
 
@@ -289,12 +288,10 @@
 #define CLK_INFRA_FLASHIF_PERI_26M	118
 #define CLK_INFRA_FLASHIF_SFLASH	119
 #define CLK_INFRA_AP_DMA		120
-#define CLK_INFRA_NR_CLK		121
 
 /* PERICFG */
 
 #define CLK_PERI_PERIAXI		0
-#define CLK_PERI_NR_CLK			1
 
 /* APMIXEDSYS */
 
@@ -314,7 +311,6 @@
 /* SCP_ADSP */
 
 #define CLK_SCP_ADSP_AUDIODSP		0
-#define CLK_SCP_ADSP_NR_CLK		1
 
 /* IMP_IIC_WRAP_C */
 
@@ -322,7 +318,6 @@
 #define CLK_IMP_IIC_WRAP_C_I2C11	1
 #define CLK_IMP_IIC_WRAP_C_I2C12	2
 #define CLK_IMP_IIC_WRAP_C_I2C13	3
-#define CLK_IMP_IIC_WRAP_C_NR_CLK	4
 
 /* AUDSYS */
 
@@ -358,37 +353,31 @@
 #define CLK_AUD_I2S7_B			29
 #define CLK_AUD_I2S8_B			30
 #define CLK_AUD_I2S9_B			31
-#define CLK_AUD_NR_CLK			32
 
 /* IMP_IIC_WRAP_E */
 
 #define CLK_IMP_IIC_WRAP_E_I2C3		0
-#define CLK_IMP_IIC_WRAP_E_NR_CLK	1
 
 /* IMP_IIC_WRAP_S */
 
 #define CLK_IMP_IIC_WRAP_S_I2C7		0
 #define CLK_IMP_IIC_WRAP_S_I2C8		1
 #define CLK_IMP_IIC_WRAP_S_I2C9		2
-#define CLK_IMP_IIC_WRAP_S_NR_CLK	3
 
 /* IMP_IIC_WRAP_WS */
 
 #define CLK_IMP_IIC_WRAP_WS_I2C1	0
 #define CLK_IMP_IIC_WRAP_WS_I2C2	1
 #define CLK_IMP_IIC_WRAP_WS_I2C4	2
-#define CLK_IMP_IIC_WRAP_WS_NR_CLK	3
 
 /* IMP_IIC_WRAP_W */
 
 #define CLK_IMP_IIC_WRAP_W_I2C5		0
-#define CLK_IMP_IIC_WRAP_W_NR_CLK	1
 
 /* IMP_IIC_WRAP_N */
 
 #define CLK_IMP_IIC_WRAP_N_I2C0		0
 #define CLK_IMP_IIC_WRAP_N_I2C6		1
-#define CLK_IMP_IIC_WRAP_N_NR_CLK	2
 
 /* MSDC_TOP */
 
@@ -407,17 +396,14 @@
 #define CLK_MSDC_TOP_MEM_OFF_DLY_26M	12
 #define CLK_MSDC_TOP_32K		13
 #define CLK_MSDC_TOP_AHB2AXI_BRG_AXI	14
-#define CLK_MSDC_TOP_NR_CLK		15
 
 /* MSDC */
 
 #define CLK_MSDC_AXI_WRAP		0
-#define CLK_MSDC_NR_CLK			1
 
 /* MFGCFG */
 
 #define CLK_MFG_BG3D			0
-#define CLK_MFG_NR_CLK			1
 
 /* MMSYS */
 
@@ -457,7 +443,6 @@
 #define CLK_MM_DPI_DPI0			33
 #define CLK_MM_26MHZ			34
 #define CLK_MM_32KHZ			35
-#define CLK_MM_NR_CLK			36
 
 /* IMGSYS */
 
@@ -465,7 +450,6 @@
 #define CLK_IMG_LARB10			1
 #define CLK_IMG_DIP			2
 #define CLK_IMG_GALS			3
-#define CLK_IMG_NR_CLK			4
 
 /* IMGSYS2 */
 
@@ -475,7 +459,6 @@
 #define CLK_IMG2_WPE			3
 #define CLK_IMG2_MSS			4
 #define CLK_IMG2_GALS			5
-#define CLK_IMG2_NR_CLK			6
 
 /* VDECSYS_SOC */
 
@@ -484,7 +467,6 @@
 #define CLK_VDEC_SOC_LAT_ACTIVE		2
 #define CLK_VDEC_SOC_VDEC		3
 #define CLK_VDEC_SOC_VDEC_ACTIVE	4
-#define CLK_VDEC_SOC_NR_CLK		5
 
 /* VDECSYS */
 
@@ -493,7 +475,6 @@
 #define CLK_VDEC_LAT_ACTIVE		2
 #define CLK_VDEC_VDEC			3
 #define CLK_VDEC_ACTIVE			4
-#define CLK_VDEC_NR_CLK			5
 
 /* VENCSYS */
 
@@ -501,7 +482,6 @@
 #define CLK_VENC_SET1_VENC		1
 #define CLK_VENC_SET2_JPGENC		2
 #define CLK_VENC_SET5_GALS		3
-#define CLK_VENC_NR_CLK			4
 
 /* CAMSYS */
 
@@ -521,28 +501,24 @@
 #define CLK_CAM_FAKE_ENG		13
 #define CLK_CAM_CCU_GALS		14
 #define CLK_CAM_CAM2MM_GALS		15
-#define CLK_CAM_NR_CLK			16
 
 /* CAMSYS_RAWA */
 
 #define CLK_CAM_RAWA_LARBX		0
 #define CLK_CAM_RAWA_CAM		1
 #define CLK_CAM_RAWA_CAMTG		2
-#define CLK_CAM_RAWA_NR_CLK		3
 
 /* CAMSYS_RAWB */
 
 #define CLK_CAM_RAWB_LARBX		0
 #define CLK_CAM_RAWB_CAM		1
 #define CLK_CAM_RAWB_CAMTG		2
-#define CLK_CAM_RAWB_NR_CLK		3
 
 /* CAMSYS_RAWC */
 
 #define CLK_CAM_RAWC_LARBX		0
 #define CLK_CAM_RAWC_CAM		1
 #define CLK_CAM_RAWC_CAMTG		2
-#define CLK_CAM_RAWC_NR_CLK		3
 
 /* IPESYS */
 
@@ -554,7 +530,6 @@
 #define CLK_IPE_RSC			5
 #define CLK_IPE_DPE			6
 #define CLK_IPE_GALS			7
-#define CLK_IPE_NR_CLK			8
 
 /* MDPSYS */
 
@@ -580,6 +555,5 @@
 #define CLK_MDP_COLOR1			19
 #define CLK_MDP_IMG_DL_RELAY0_ASYNC0	20
 #define CLK_MDP_IMG_DL_RELAY1_ASYNC1	21
-#define CLK_MDP_NR_CLK			22
 
 #endif /* _DT_BINDINGS_CLK_MT8192_H */
diff --git a/include/dt-bindings/clock/mt8195-clk.h b/include/dt-bindings/clock/mt8195-clk.h
index d70d017ad69c..01a511625ae3 100644
--- a/include/dt-bindings/clock/mt8195-clk.h
+++ b/include/dt-bindings/clock/mt8195-clk.h
@@ -352,7 +352,6 @@
 #define CLK_INFRA_AO_UFS_RX_SYMBOL	91
 #define CLK_INFRA_AO_UFS_RX_SYMBOL1	92
 #define CLK_INFRA_AO_PERI_UFS_MEM_SUB	93
-#define CLK_INFRA_AO_NR_CLK		94
 
 /* APMIXEDSYS */
 
@@ -385,7 +384,6 @@
 /* SCP_ADSP */
 
 #define CLK_SCP_ADSP_AUDIODSP		0
-#define CLK_SCP_ADSP_NR_CLK		1
 
 /* PERICFG_AO */
 
@@ -405,14 +403,12 @@
 #define CLK_PERI_AO_FNFI1X		13
 #define CLK_PERI_AO_PCIE_P0_MEM		14
 #define CLK_PERI_AO_PCIE_P1_MEM		15
-#define CLK_PERI_AO_NR_CLK		16
 
 /* IMP_IIC_WRAP_S */
 
 #define CLK_IMP_IIC_WRAP_S_I2C5		0
 #define CLK_IMP_IIC_WRAP_S_I2C6		1
 #define CLK_IMP_IIC_WRAP_S_I2C7		2
-#define CLK_IMP_IIC_WRAP_S_NR_CLK	3
 
 /* IMP_IIC_WRAP_W */
 
@@ -421,12 +417,10 @@
 #define CLK_IMP_IIC_WRAP_W_I2C2		2
 #define CLK_IMP_IIC_WRAP_W_I2C3		3
 #define CLK_IMP_IIC_WRAP_W_I2C4		4
-#define CLK_IMP_IIC_WRAP_W_NR_CLK	5
 
 /* MFGCFG */
 
 #define CLK_MFG_BG3D			0
-#define CLK_MFG_NR_CLK			1
 
 /* VPPSYS0 */
 
@@ -472,7 +466,6 @@
 #define CLK_VPP0_WARP0_MDP_DL_ASYNC		39
 #define CLK_VPP0_WARP1_RELAY			40
 #define CLK_VPP0_WARP1_MDP_DL_ASYNC		41
-#define CLK_VPP0_NR_CLK				42
 
 /* WPESYS */
 
@@ -483,7 +476,6 @@
 #define CLK_WPE_EVENT_TX		4
 #define CLK_WPE_SMI_LARB7_P		5
 #define CLK_WPE_SMI_LARB8_P		6
-#define CLK_WPE_NR_CLK			7
 
 /* WPESYS_VPP0 */
 
@@ -510,7 +502,6 @@
 #define CLK_WPE_VPP0_MDP_CROP		20
 #define CLK_WPE_VPP0_ISP_CROP		21
 #define CLK_WPE_VPP0_TOP		22
-#define CLK_WPE_VPP0_NR_CLK		23
 
 /* WPESYS_VPP1 */
 
@@ -537,7 +528,6 @@
 #define CLK_WPE_VPP1_MDP_CROP		20
 #define CLK_WPE_VPP1_ISP_CROP		21
 #define CLK_WPE_VPP1_TOP		22
-#define CLK_WPE_VPP1_NR_CLK		23
 
 /* VPPSYS1 */
 
@@ -592,7 +582,6 @@
 #define CLK_VPP1_VPP0_DL_ASYNC		48
 #define CLK_VPP1_VPP0_DL_RELAY		49
 #define CLK_VPP1_VPP_SPLIT_26M		50
-#define CLK_VPP1_NR_CLK			51
 
 /* IMGSYS */
 
@@ -607,25 +596,21 @@
 #define CLK_IMG_DIP1			8
 #define CLK_IMG_WPE1			9
 #define CLK_IMG_GALS			10
-#define CLK_IMG_NR_CLK			11
 
 /* IMGSYS1_DIP_TOP */
 
 #define CLK_IMG1_DIP_TOP_LARB10		0
 #define CLK_IMG1_DIP_TOP_DIP_TOP	1
-#define CLK_IMG1_DIP_TOP_NR_CLK		2
 
 /* IMGSYS1_DIP_NR */
 
 #define CLK_IMG1_DIP_NR_RESERVE		0
 #define CLK_IMG1_DIP_NR_DIP_NR		1
-#define CLK_IMG1_DIP_NR_NR_CLK		2
 
 /* IMGSYS1_WPE */
 
 #define CLK_IMG1_WPE_LARB11		0
 #define CLK_IMG1_WPE_WPE		1
-#define CLK_IMG1_WPE_NR_CLK		2
 
 /* IPESYS */
 
@@ -634,7 +619,6 @@
 #define CLK_IPE_ME			2
 #define CLK_IPE_TOP			3
 #define CLK_IPE_SMI_LARB12		4
-#define CLK_IPE_NR_CLK			5
 
 /* CAMSYS */
 
@@ -661,35 +645,30 @@
 #define CLK_CAM_CAM2MM0_GALS		20
 #define CLK_CAM_CAM2MM1_GALS		21
 #define CLK_CAM_CAM2SYS_GALS		22
-#define CLK_CAM_NR_CLK			23
 
 /* CAMSYS_RAWA */
 
 #define CLK_CAM_RAWA_LARBX		0
 #define CLK_CAM_RAWA_CAM		1
 #define CLK_CAM_RAWA_CAMTG		2
-#define CLK_CAM_RAWA_NR_CLK		3
 
 /* CAMSYS_YUVA */
 
 #define CLK_CAM_YUVA_LARBX		0
 #define CLK_CAM_YUVA_CAM		1
 #define CLK_CAM_YUVA_CAMTG		2
-#define CLK_CAM_YUVA_NR_CLK		3
 
 /* CAMSYS_RAWB */
 
 #define CLK_CAM_RAWB_LARBX		0
 #define CLK_CAM_RAWB_CAM		1
 #define CLK_CAM_RAWB_CAMTG		2
-#define CLK_CAM_RAWB_NR_CLK		3
 
 /* CAMSYS_YUVB */
 
 #define CLK_CAM_YUVB_LARBX		0
 #define CLK_CAM_YUVB_CAM		1
 #define CLK_CAM_YUVB_CAMTG		2
-#define CLK_CAM_YUVB_NR_CLK		3
 
 /* CAMSYS_MRAW */
 
@@ -699,7 +678,6 @@
 #define CLK_CAM_MRAW_MRAW1		3
 #define CLK_CAM_MRAW_MRAW2		4
 #define CLK_CAM_MRAW_MRAW3		5
-#define CLK_CAM_MRAW_NR_CLK		6
 
 /* CCUSYS */
 
@@ -707,28 +685,24 @@
 #define CLK_CCU_AHB			1
 #define CLK_CCU_CCU0			2
 #define CLK_CCU_CCU1			3
-#define CLK_CCU_NR_CLK			4
 
 /* VDECSYS_SOC */
 
 #define CLK_VDEC_SOC_LARB1		0
 #define CLK_VDEC_SOC_LAT		1
 #define CLK_VDEC_SOC_VDEC		2
-#define CLK_VDEC_SOC_NR_CLK		3
 
 /* VDECSYS */
 
 #define CLK_VDEC_LARB1			0
 #define CLK_VDEC_LAT			1
 #define CLK_VDEC_VDEC			2
-#define CLK_VDEC_NR_CLK			3
 
 /* VDECSYS_CORE1 */
 
 #define CLK_VDEC_CORE1_LARB1		0
 #define CLK_VDEC_CORE1_LAT		1
 #define CLK_VDEC_CORE1_VDEC		2
-#define CLK_VDEC_CORE1_NR_CLK		3
 
 /* APUSYS_PLL */
 
@@ -746,7 +720,6 @@
 #define CLK_VENC_JPGDEC			3
 #define CLK_VENC_JPGDEC_C1		4
 #define CLK_VENC_GALS			5
-#define CLK_VENC_NR_CLK			6
 
 /* VENCSYS_CORE1 */
 
@@ -756,7 +729,6 @@
 #define CLK_VENC_CORE1_JPGDEC		3
 #define CLK_VENC_CORE1_JPGDEC_C1	4
 #define CLK_VENC_CORE1_GALS		5
-#define CLK_VENC_CORE1_NR_CLK		6
 
 /* VDOSYS0 */
 
@@ -805,7 +777,6 @@
 #define CLK_VDO0_DSI0_DSI		42
 #define CLK_VDO0_DSI1_DSI		43
 #define CLK_VDO0_DP_INTF0_DP_INTF	44
-#define CLK_VDO0_NR_CLK			45
 
 /* VDOSYS1 */
 
@@ -860,7 +831,6 @@
 #define CLK_VDO1_DISP_MONITOR_DPINTF		48
 #define CLK_VDO1_26M_SLOW			49
 #define CLK_VDO1_DPI1_HDMI			50
-#define CLK_VDO1_NR_CLK				51
 
 
 #endif /* _DT_BINDINGS_CLK_MT8195_H */
diff --git a/include/dt-bindings/clock/mt8516-clk.h b/include/dt-bindings/clock/mt8516-clk.h
index 816447b98edd..4f8a35cf987e 100644
--- a/include/dt-bindings/clock/mt8516-clk.h
+++ b/include/dt-bindings/clock/mt8516-clk.h
@@ -25,7 +25,6 @@
 #define CLK_IFR_I2C0_SEL		2
 #define CLK_IFR_I2C1_SEL		3
 #define CLK_IFR_I2C2_SEL		4
-#define CLK_IFR_NR_CLK			5
 
 /* TOPCKGEN */
 
@@ -223,6 +222,5 @@
 #define CLK_AUD_DAC			10
 #define CLK_AUD_DAC_PREDIS		11
 #define CLK_AUD_TML			12
-#define CLK_AUD_NR_CLK			13
 
 #endif /* _DT_BINDINGS_CLK_MT8516_H */
-- 
2.56.1

