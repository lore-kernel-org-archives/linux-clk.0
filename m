Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916941;
	b=Rm99YIwsABO25yjfDca3GYWaihYE1z0IaMOOeK/GrfE6WdG6AFKUvS17ak/njrcL+Kyz
	 cd7G4u76B+7VWkcVTsVg9ELpgbh76Ptg7xz2dAn5b2QX6zKsZXRL5Pz8wBc23Mi5ocj6Q
	 zkSeZNNR15kRjqKV5X5WlRT9YYGf/4rbQuIZmM37WVa/1PRZ5Pgt1uVGPAOzDKj9tIVIp
	 rAbToWoUzPjCHY2m4M5xk/jGP5Ms3i8ExYASRXUgDt9R6vi7G3hUSBWJW2Q2SzJ4ONYAd
	 GP6sPzJAw1J/TaI/AxlXnCp0P7GmTpiwes21+XOJc9I7hnYLqXZQEfF3Nrg5Jl7Wozw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xuF0mIPSCAuMh6W2zKIJt2rN/Ug4rBN2+oK1jQ2rYxw=;
	b=NP6uQajfnvydPsbjc7wtLw25261P6ZMqS+mHsAMcpMPZCTgJcJSEDPxBCFCiQ4uViNim
	 JjXWKtIlRw35neEhigVJzuqKhTLQuuQyxZlCaKlVxp3q9JM6FlFwSI91IArJSCZ3he2Gi
	 pTPd/AdBTE3wX6d6bGhZ016+ybcNshTK0NWCVsZuLPGCoVDWy6K16EdaIul5/SSGqkH/g
	 RH7fLEa0HjV6H61IfoBsXBZdXoeB03iSy/4Q3QvDMsYUaHxoxY/u9o2QB40R3QHZ12wze
	 D6e37BRQX9CXj6ifjdMTevFCx3wdRRD2+GvU/+B7RFvYgaamByelmPrB2EuZxLE/miQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoGld1zZ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35825606A334
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:49:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35825606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoGld1zZ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386ab9ab619so13393734eec.1
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:49:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916939; x=1796521739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xuF0mIPSCAuMh6W2zKIJt2rN/Ug4rBN2+oK1jQ2rYxw=;
        b=qoGld1zZTndjZt4F3rqUN1wBc3m2NUyXdS3vcjq+qq4mT/QZqI5iw7BRHAehl5Z2Kj
         eioNKtCtepsBa+Pf+XiY+6PqWnnAXFNKPSTbId8Kw7UM2KDQ7Fcvekda3h5CHGhXcmJP
         Ua8GoRQpM6bmaaVnA6yfvMgVd9yvXqhB/fip63BZXi5PlNKuheaQ75AiRR2vaaY+5Fiu
         BLCIDEYK7RrUge3EWY7Xvc/VICkL9vaKTSeltMAHPJ4anLP1X5StBWEf0dS+zZUTVFPM
         P4gHVQnuKlL4OAJeAVCH/hP/NH8zsDNcd/bwSyJfjdR0AyyrVsHoRsyd55PSo6cg6sdP
         ZajQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916939; x=1796521739;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xuF0mIPSCAuMh6W2zKIJt2rN/Ug4rBN2+oK1jQ2rYxw=;
        b=lUsFcq3jzf7Up1ZiuTyNfxA8WHK/hNc5VyFIsjqHxk3Vau9ieA2mdVP3FaDMfFcDhL
         tKRMxpnL7yQAZ9lMrE1WYWRnax3KPx39+CCR71t2+XWdDTA/BUQPxHoEMayO2fu4OSoT
         qHt4fsGjOdEqG8l+M6CWqG7W7s3W+9wM5K0lqMqNcmYOygak9oGbZp/7Zr+Uq8k2Ait8
         OFViQ27MMDYCGJRXuNWqxHpoCrtWwytgCtAcHLAV7+A/994IovzczJU69YnL+M7Qv/VM
         ipyZ0zqnB+b99frIs2bhzyKeskJ3V8UuQviPUHFX2Jh7VvYKrXHtwxAfE+nh8gvXNKdA
         VFkQ==
X-Forwarded-Encrypted: i=1; AL+hErF0g/QMasyzzQ57/pzgl+NMGuy3IzxHPCR5xy2VJaDf2zkaeVlV9OktYNG/VBtbrD5Ls2l/VXIZAk4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8J1GHeRF2l6YvkwukrhcWW+CEiTp9GW2VkKRhYaRlaJR+aGy9h
	qYn1/Y9uSsr8M0jJGBd1RrzkyuV4tyA+JosD7KM9MklCqxhJ2RcOy/oB
X-Gm-Gg: AZFdTZeSr0gZK1cjGtvN1J8G0vCRF2bHIbbIeatOAWc6lOYVYUt0Yaf607PhpiAI0px
	MWIC6BRq9vXxJmDntg25eifCLktQlBLRw6GQasPf3Htsr2MKHlLgRLcVg4HHBRTsmQHfCSJOJFv
	Lgy6Fs2wK6NAV+w6LGcxY5fAtE5zjFKmXIqA2bqTDAYfTZB3GkTGSR4ajHQ1tCTGs23Y1DAD14B
	aLzPoGnHCmPv/Wqx8lgbTrJFJQlo37yZizxwn4uV8HosH4G1LsBazygyS09s7oficRMeqSi25CH
	L2nOyyI35Qu2RQpRvfqFFb7Qa4LvxCJcB997zi9wRrglMT4rC8WyN59er0ShnahMxjnRmsO6psl
	EyQ3bVGw72sFLsKeYRmcZ5J6363CQ8HU6xCcWav6PJsvfzI7q7yTXw6i6Y3dBXBiLOE4WLpdpQ6
	X+n3ydjqB+rz6hXY2Ui0lUkQX/gK9CdJiHQ77GM+QCnS7pYRqGDapU2UoF7wUj2CS//qRwbrfYX
	NCehxhfqgD5qulayWYAjAuavrXTX1wHWyg6GAVfBu2PZ4nDLg4DG43dXd2jcVDSpePADGPbg5yH
	rWiek4kVT8oN94zFcVpmFUP9zhdKkSbKaYWyufun9A==
X-Received: by 2002:a05:693c:6010:b0:385:849b:7899 with SMTP id 5a478bee46e88-385849b7adamr33592887eec.4.1795916939463;
        Sat, 28 Nov 2026 17:48:59 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:59 -0800 (PST)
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
Subject: [PATCH linux-next 29/33] dt-bindings: clock: mt8188: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:41 +0900
Message-ID: <20261129014745.3375923-30-akkun11.open@gmail.com>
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
- CLK_INFRA_AO_NR_CLK
- CLK_APMIXED_NR_CLK
- CLK_AUDIODSP_NR_CLK
- CLK_PERI_AO_NR_CLK
- CLK_IMP_IIC_WRAP_C_NR_CLK
- CLK_IMP_IIC_WRAP_W_NR_CLK
- CLK_IMP_IIC_WRAP_EN_NR_CLK
- CLK_MFGCFG_NR_CLK
- CLK_VPP0_NR_CLK
- CLK_WPE_TOP_NR_CLK
- CLK_WPE_VPP0_NR_CLK
- CLK_VPP1_NR_CLK
- CLK_IMGSYS_MAIN_NR_CLK
- CLK_IMGSYS1_DIP_TOP_NR_CLK
- CLK_IMGSYS1_DIP_NR_NR_CLK
- CLK_IMGSYS_WPE1_NR_CLK
- CLK_IPE_NR_CLK
- CLK_IMGSYS_WPE2_NR_CLK
- CLK_IMGSYS_WPE3_NR_CLK
- CLK_CAM_MAIN_NR_CLK
- CLK_CAM_RAWA_NR_CLK
- CLK_CAM_YUVA_NR_CLK
- CLK_CAM_RAWB_NR_CLK
- CLK_CAM_YUVB_NR_CLK
- CLK_CCU_NR_CLK
- CLK_VDEC1_NR_CLK
- CLK_VDEC2_NR_CLK
- CLK_VENC1_NR_CLK
- CLK_VDO0_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 .../dt-bindings/clock/mediatek,mt8188-clk.h   | 29 -------------------
 1 file changed, 29 deletions(-)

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
-- 
2.56.0

