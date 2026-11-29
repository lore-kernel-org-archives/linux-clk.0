Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916904;
	b=5U2D/bUl71uygwCjLaD7O3p4YQPgCbUIk9HUdYO6WMqpr3n6V/Dzgl+87fT8IWK3elOt
	 XhzTekzu5jN654eRXVM0zqwLLbFE8VRRornnKGaexeGJdRWXMLSJvplbiJ7LXHIG+/iq1
	 45WX6oDip60X8VtLmKEx2oLchqp/TtB4nxZ2IjQ63ikzhUCUxEo5mE9fB+HBxtRn7kCoR
	 ufWr5jxSyvl6gRD76zMiGhxk8GGXbYdt7OY+UvJBAhU5ejVGmz0RFCuxeKKN0Qqv8b0qe
	 6ddPFDyzdtCtncI9DurxYU8B8Z1rditHlYKTQdN/AttbP9vdUAMC7jZtRGLc7rvGw2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2Qo1rOKxnM8uwZw5TGPZx4wu6Dys9JfYx4fU18MWcwg=;
	b=n/7Cc76p7LM40t537Wtzb/xqR4Qxjmeacf1VvecbzjiGXR27mllYnBvvDUF0jIyJtvPT
	 T68j4n6mwlgMaalxVG2m/oEsnetht+z4p4FefpFZGJ4AUX0dgk2aLH3lp3gJhI29Hho5W
	 yKk81jl8um9HYo5ZnvWxfJOTunzgVEz2joH3V1BDcZsMV7nN8YDqiuXBu3jzAuXp1Izev
	 n6Yvez8c+v37Ho+/4s9yyEgBwWVReG62R9N9Z0qd0Sgef+YRxiLgr5AUbMWckfVJIXnSB
	 xM26hypJKj9Du6CHh2g2hX6Cv+UUegwMOu/x2tXIhnFH6Moo6/WirwIdJz2/Ah+j7Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PndnOLCp;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E552606A327
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E552606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PndnOLCp
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so7708525eec.1
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:48:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916904; x=1796521704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Qo1rOKxnM8uwZw5TGPZx4wu6Dys9JfYx4fU18MWcwg=;
        b=PndnOLCpYweTwH/YhjH31olJJxjR4+nCiLZrXRLXtR4ELM2ZVqf1C3zruk7ddOKFxO
         ZAYQHsJTUNtpfpqioH4MmQBexwE14vVMcHMMNJ49JGxwLF7GqwX6E3/XdEako/Ubza9m
         oL7VACft7uo1F2mHAuyaILF54RGw0PumS48h1CwszwyD53UMIgA8Zs8khe1jQJprn2fW
         FE/8sX86KVcwxAzEp1Ef3x5uvzSZ6q+gKvTA+UUPSZHyVoFb2kzLWiprRKRYaPY5Gdpc
         58EnrNx9nYbB/7A9kpaNfupHfyRAr+pM4mt3iAnXRv5l+EHBD4mRUvUGbo50iA6xZcwW
         pjVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916904; x=1796521704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Qo1rOKxnM8uwZw5TGPZx4wu6Dys9JfYx4fU18MWcwg=;
        b=VT10q94+yHZmdrdv+wXmzosLgRF/jrRbxZ0KkcuzZe+KxIgNHVFRGv0JvrQH/LB86q
         EOzJXVIEMI7c69Ka9xnJRVM/prUH6J7dQ85RJinnJ77ZWCVe+uN+oPCnLAn8GQrDHEiB
         22eoQnV9ONJ8MzT1TOtgEePVdK8RJSUGSmFavbmiz6tmNYTE/xI9bgKtawpS5fIXEjF5
         zFMoMDs4S1VXBF9wZErLJ1mOFy8g/2uylQtAl0ifnXXeem336VW/9Kf5FMf4W0NdBKx+
         tkmOOPKbU2maAk7/oJyKVLaR+jwqBrjJc2AnVrfpfBcAK5DeJTgnZILv4kWtsjvQLeki
         ndJA==
X-Forwarded-Encrypted: i=1; AL+hErGCRpiuR0teuwsgl+3yHapyXFPlhP689yocv+dL+CF2BbIlh6oZyt5RCNyREZJ25KlbKQbIIeIRlN4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tjCSHMtKonQA5k0KERZMBBYvXN094gBwOvVLxlHtK8IroQpRW
	HNKIQ1vXGBRTKeK1Q3484VaopVsf+ek4xic42I5fpqFKPYLs91UX7rFG
X-Gm-Gg: AZFdTZfXaz8L3hTnMgK1wVAtfCVZ+VeVXbjTchX4122zE0f27wINJz5uAxrTKhQJzpR
	UF6OJIMwTh8TcuaU/wearkxlNF6kaH56rZySgH051nCIqxawZvaOTIJxDzMMxyyjm7Qh2owGRrY
	IdzYCLKkAwP/WXvbaRXpH4pmfbSp33Y7lMuquJz5eSNfhhmFhbd75oYfgLtofW/PHFJ05d1xQMI
	uE7RvgudUal8P9hb5pfogakOyzkxXGCkPWZwHz9XEYnru8oOZ2omgJmbHEdS+zPb6jrhmiKowJt
	yGOMyznRSfX5EeOaI1Q5SvEUM/5936e58TfymMiKzGw2ncWvaRx38b7d7SZjJQC2Vuaj70ejrbe
	43Kia8d8Z6E15Tj9WGbWLRClmBlEjK3nsshmr3GX3Ax7WhLgZqms4nqE+Ib+/T7Ptq2GRdcNfvm
	lwGH5ulPf2CsXYiWmHukTDqQxZhEq/u2FYiT6p7Hb77q8Ve/hnsmXKjK7JykSMKw8X+eiWVXWmK
	tThRvXk64AHGBh8LVGrRnEPAH1Akjzc+c2FUOju8MZLBaSsTlmpMtKeK3tsqYd+7ZPD+MzREyKU
	1Uw8yyMUVX68Kx0jfRS8mqjcfC9Zt8OeSkkZ3z9ccX0r2lbsx7eL89AXc6K92O4=
X-Received: by 2002:a05:693c:41d4:20b0:386:cedf:5e51 with SMTP id 5a478bee46e88-386cedf61efmr13535235eec.26.1795916903581;
        Sat, 28 Nov 2026 17:48:23 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:23 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 16/33] dt-bindings: clock: mt2712: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:28 +0900
Message-ID: <20261129014745.3375923-17-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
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

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_APMIXED_NR_CLK
- CLK_TOP_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_PERI_NR_CLK
- CLK_MCU_NR_CLK
- CLK_MFG_NR_CLK
- CLK_MM_NR_CLK
- CLK_IMG_NR_CLK
- CLK_BDP_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VENC_NR_CLK
- CLK_JPGDEC_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt2712-clk.h | 12 ------------
 1 file changed, 12 deletions(-)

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
-- 
2.56.0

