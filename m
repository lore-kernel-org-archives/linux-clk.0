Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916937;
	b=yaKhx+fsdVNDrLlQRXAdORTNq34mT2PO7/FzwGaUIVYzPYdvH+DzefUEcBjXcLTzzpWW
	 i0PhYPMmBhMgI7t+7zc0PEtvWpU4JiPmnTmB2cj9jD5lD9AQ4XHyruY6NNkj0sIzoaESb
	 lpPx+nLiaaTfhn0s+qAfR0vUzPS1OwhmeSmFBEAolXmPHeu2tgx/nPckVb2FudEg3P1WZ
	 aJKys/WhE2qb5sOz2XZdRliJ9YrBh1lgwV07sfk6bamTPOEiZp1Zw8NPxNyZulGyolHMb
	 8iboQn8SyLStQDghYz5mS2+cK5XF+OftOzbBMVQU+Wx5axbPjY93dW8p92UnzflolGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sNOtzdPKGfmbohlz+ZJXg77FFplqTjzsmG+kFFyDD1c=;
	b=ye+4oYJ5461B6ocQuzaKY4JSYJlHMdDvAIX5MePvfiNowjd2exI2uHuJsn9I8HUFtvaH
	 nV7z0AKLVyJUX6tc7/Gms+aZBAvg6ou+OBMB+Fpe+dmLv01UYpjfO70Q6dmnm9KK9ztnD
	 Q2tBYzBFudqp6mzk7+J6LsyUKBRhEc16e/CVfGHIx/WQJlwzw/N61Wdi58DSkGXPPrFRk
	 +w1cJh+dxknTLe0Ki9tyfWy40tBx/kXsg7qr1m0w6FpOH4eMWPWYffJ43V3D8p6/gzDXZ
	 o4kcRyT4beASpjo9V5PXDSExhGTaqaTSiS8qwaGOQS9GWzQOl2vzl3TL1EJJA3WJGHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N10YR+Ei;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8303A606A68D
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8303A606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N10YR+Ei
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b589050416so2900244c88.0
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916937; x=1796521737; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNOtzdPKGfmbohlz+ZJXg77FFplqTjzsmG+kFFyDD1c=;
        b=N10YR+EiMu5G3gzAMXYEnZnyp/Boc6HPRibfyWpBe44ySlLpwt6wxFtq0nRL6tbHaf
         tLy85FAVT7au1ztfpWOUE+60wSY/rzFb/gaG5Cdi769jOD3JTyMxwZHJy/duAiN7B2Ph
         lxzwx7CYdHQ4gaIQDysYwlKSSqcvm1AXLd1DTsCXgeIlpsBt77iBGiaqjc+lmdZsP0tU
         otWhXR/trlnziUzoHyD3IwZ08boKFTJrSyWNW7ZVhZebWJfC7GHIv7NJtQUP28kvOnmB
         C4evrGFvXSM98nY17NTBnkCfhaKr1TcV4ZlCb6hyBZpRgkIfS/FnbEWh8yh9mqYElxNt
         enCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916937; x=1796521737;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sNOtzdPKGfmbohlz+ZJXg77FFplqTjzsmG+kFFyDD1c=;
        b=jffVDWI+0wR+XRLUI8zQN/wq/0jpP4Sy/qW8NBRpFgT/eQzcRe3erjl/o6r8Bb36Wt
         eU6K5dud6MIsSCtKHtkSbsOcbGt6eMqEr63N26sAE4PWxqG6hn44kFLkIfJ1HFJaYc3+
         E/H2NbkBSaPclho1KTUDiQl3UDq8A4f6nRblxnDpfgTpLopbNlciDyp2CPwWvEcJvomg
         uJw8PJzzugYRlAYiOPC2eaw1njxWz5DCSI3Zgz+yGxyUtapBWZBQYq8yFaea+osHoT+V
         2BxSqzM3SYEg+r2jjUeWF8j4NfFWHchNKpClhDgV2Tr0IB79V9Rj9tunIgBk9+eWfFxr
         R65g==
X-Forwarded-Encrypted: i=1; AL+hErHCWyB/SonqQngA92T7Rs3oaOKl2TV9BOmq618BZeL1AbXA+K6Jurx41uXa1lAROlOCEPD8Di98g+U=@vger.kernel.org
X-Gm-Message-State: APuU4Z89MBgLsRkOcaR2IUu3m4GC12ldmjxaA/AUP7eDED/ZYI03bWZ+
	o8sX9ymrA169j6ilb4HBfnJlHwUBBqX1ob/WPe07Qa1xnn19otFASuKZ
X-Gm-Gg: AZFdTZfsyep8iMgZVXFWJSJMczX6bA+7U6e+HI+rJ9Qi3OWv+Djb4SOZ3dASjJwUr2K
	fk/vDZgsadW01aLwbNFPsOZX0PDwbQIexQHTPZFwjZAbtF8syAZY2P1AODb9fR4/24tOLgchilt
	VsQbdLbESgFkSRfR6H6k66yKQsY49mg4rnPkmAQ8+oiHNIOzEreEWWwU4o5Ph78KKiBAq8zoATz
	8GTuxiZk2oh9P6ZKrAnhkAaQ9EQr+aHt/GPp0wXAq2Ht71KmbtSpf/IpSIJujTSGP/mOdWUojGq
	75Phw3fKmuuQjUfMIa0j+N4u+Grxqq1m0mOd9KSqFya41oIe8ZkMmk8XFP4u5y/AS2Q6rCjGZE1
	QnddgPCNB8bnJ3qdyd9z8QnplmgEtQ9JzzU19QnQMt5d8ULqA0+MhE6svxYLRMOoo4OJRfRtwbR
	VZ0uMigjI2HEGz3I1Qeevb0RvAPYcUSQiG9UGnxlSyBCd0UxmaF3V/MkdsWk7EWqVe3jLCEYYVU
	zhClVaMsQ/JOppe3Ff7TRVxtKjD8rut+UN6zidzDwWl//0EbjKOM9kt9XeLeQ8jsAHj/DzNdWpQ
	H7H3og50z8SaUL4zYshfrrvuMoQCyJ6oyNZxzApyXA==
X-Received: by 2002:a05:7300:d083:b0:380:f112:3cc9 with SMTP id 5a478bee46e88-3857093f06cmr27703073eec.38.1795916936682;
        Sat, 28 Nov 2026 17:48:56 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:56 -0800 (PST)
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
Subject: [PATCH linux-next 28/33] dt-bindings: clock: mt8186: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:40 +0900
Message-ID: <20261129014745.3375923-29-akkun11.open@gmail.com>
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
- CLK_MCU_NR_CLK
- CLK_TOP_NR_CLK
- CLK_INFRA_AO_NR_CLK
- CLK_IMP_IIC_WRAP_NR_CLK
- CLK_MFG_NR_CLK
- CLK_MM_NR_CLK
- CLK_WPE_NR_CLK
- CLK_IMG1_NR_CLK
- CLK_IMG2_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VENC_NR_CLK
- CLK_CAM_NR_CLK
- CLK_CAM_RAWA_NR_CLK
- CLK_CAM_RAWB_NR_CLK
- CLK_MDP_NR_CLK
- CLK_IPE_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8186-clk.h | 16 ----------------
 1 file changed, 16 deletions(-)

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
-- 
2.56.0

