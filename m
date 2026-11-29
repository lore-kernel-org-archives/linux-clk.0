Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916946;
	b=3gFYJrRK/PV+mqd445rjMW//lg6JGgnSMigx7TMFhvBZzSYG2m6tyGudOBNyRLnaksIu
	 l2anayzHw1i+EYRVFWQYm4Gt+InOa/DsWW7ZOChehvmyvdukIwgtZ5cG/YVsdsI8LG0sb
	 23L/1hsGSJL4/vSXt+wxUunWYf4xsRSAFM4LoLJlPxbAG5KJJzCutPkRvF/zYuQoYIPAd
	 LJnsarChkfetNc2FE12pjLaa5xWjD9Rf6wVwzSNUkT/5FeVbum5NcrfBO8xLi681Nub4v
	 oFrjycSyPIS3kudV2FblWrDEWLkWPr+aBrSdITs+DLm2NI6Vy11LrQU4oAg9/II9+Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PVVLWqgeCdi9HnvJvhsK6glXcKVvy55Jq+eZ/tYkkl0=;
	b=h+YpasuHsB5XH468fs3he97lkjq2e8zxvSJxSgDEWOuExKjSWjY+Y49qk7qX/41xb/tG
	 UMHpYh3gP9ibfwgDBH33fhT5wq2jDdVBvmIcDm5xxIDNHZ2hDhrNZgaMDNrCgjA1JwV+4
	 prcAKfl1FDhXlXINXo8RfbHVzONlIDy/TQ9McfV6nfO81BvG01uilbrNiU7hs0uvp21EJ
	 DJmv+cTI80HEoa+D03rZ2r63vqD/gLOzxhYZFzafYvp1dgZ6e2EvlueVQynSJTy8F4DR/
	 WjszL9zC+/WMH7T+W7WArxujnY6GHdm6stXqCRGuMvL1pDQ6IurnFC9hCFZju41vWkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddu0PJvX;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF97606A6A4
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBF97606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddu0PJvX
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3282db206d3so8728351eec.0
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916945; x=1796521745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PVVLWqgeCdi9HnvJvhsK6glXcKVvy55Jq+eZ/tYkkl0=;
        b=ddu0PJvXfLPd3IwZBBKX6LhfC9bVdjj9a4sPpHT/JDyriMybUcNrPSL5OODVmD2//w
         ohjU4Cd0Y1Izwca6bbXL7F8KsGjUiRpHeisHtVRluwi3YOwuJlERW7lUfD/jnH6DDPyE
         GbrwC5ekgSFOJyPtliwuU/C13wvtWsb45UfeeAwIxvVlQVoeJW1hF0yOriluPF4hskV0
         QBtElYv7JwQOq/Yq9TqnqH6ORnEfo3UzHM90ZELJkfWRpi8MDrooMV2i6hfnXDm3kj1+
         sd23XBPt0dMqnzBZM5eQE4BGeyY4J5oVNn740qZ7ce00XoOGT3fPvfZRlExXIfl1Ns+G
         jR9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916945; x=1796521745;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PVVLWqgeCdi9HnvJvhsK6glXcKVvy55Jq+eZ/tYkkl0=;
        b=OT9LIwXW20Xj9xf6i5eiQAC94NBU3+aU4OipJZFmR+Gx5qXP8UjL7dnWLUk6zDS3fb
         yZ4ooTrwOdUKVm7JWwXdPnNZi+L1LwglgPgphaQJ1guPFF+uFKnXE+mGRyDzZANbzxFC
         vPBJTh19gxFOUI8I8AK1edrgyIbyuj76SQP7YxYbrVt59lOQUtM1iD7Lmklc+l5uJ9Ko
         IxyHqrSxm64FAu5m+k7fbaISQvy+Qx8JOUWnlxiLFWIkae+RP1sgmIJObY3lFWUutIUN
         y3MRs5s+E3WzFCrCTnRrGeWv4BSRsMheYGSc+6Ac1Lq0YRWIiYgCx1hkfSmj3AoQy7if
         e0xQ==
X-Forwarded-Encrypted: i=1; AL+hErE6u22WFxIGCFFoR4HTiqgVRkOpBrMpVYUD2FD0FjjifkK/1SF2XUvtFO4jBnr2MtXcB/OPJTK+vFA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nqpCpisxgV3JDkhGAaE6co8cABxvTv0jwzG71oxIQYJBW8tlA
	Ro5sGDpkXAVvAP4t2LOruDvrqezERtXHtcRNO8xVLYxNm0OPSH1CXh2Y
X-Gm-Gg: AZFdTZcuZYywoQeHFfImYan29oEoZaIsH8WfqGwXXxU/OXmvL6aT+WxwzZKn3zeQpUO
	dLmKn0GhsAVNBW8O8TTDRQjqD4AWTtTA76z2QHB7S5Nmyf5EholtdBpzcxYMIpZ1dv5kO6japxG
	yGTJnaApnRaLhkGqKY2qsOOfm3/4QCRltmSHBZAM+WPlSfsPP3hKCi/Lbf1JkSAJGxQykObKUf7
	b+gzDtoOW65aWu4qQyQXi5NDD60zHjJjh67ACDgYh2yB08nr2aqyNYGk1sjHrkdI7eZ9jqPMYoc
	oRi9eTT3w1O4hippURGgj8zgwCYdXnaJ/wpG9dvN4s8DMjTVgKbK9r7xvWSJ2g9Af8BiH4vuoWj
	bOR+NR994nW3btW5Gn+t2KHF2U24cTP7ollZ2Rff6b6xkHNtb3VNe9KlcuuMn521SFFst3S5D66
	GyPckUoAedAv4oigQEI5Bej+JBi7fRV7yJUORcOQoJnbve9CSWqXnPjc4b6PQ2xQ7+ZPByFqSM9
	gtsPMT0VYN+79zC5DRyCLyWsznCYB59SRCZoVze9YJgB2UjzSz6bUEuxZzAlHRZCjcsEgLvIySq
	OibqBrNKD2bsM0QsPCdaYNYzYhqiJz3F6/cI/DndxQ==
X-Received: by 2002:a05:7300:2290:b0:379:24d9:cb98 with SMTP id 5a478bee46e88-3856925c033mr31543646eec.0.1795916944933;
        Sat, 28 Nov 2026 17:49:04 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.49.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:49:04 -0800 (PST)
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
Subject: [PATCH linux-next 31/33] dt-bindings: clock: mt8195: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:43 +0900
Message-ID: <20261129014745.3375923-32-akkun11.open@gmail.com>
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
- CLK_SCP_ADSP_NR_CLK
- CLK_PERI_AO_NR_CLK
- CLK_IMP_IIC_WRAP_S_NR_CLK
- CLK_IMP_IIC_WRAP_W_NR_CLK
- CLK_MFG_NR_CLK
- CLK_VPP0_NR_CLK
- CLK_WPE_NR_CLK
- CLK_WPE_VPP0_NR_CLK
- CLK_WPE_VPP1_NR_CLK
- CLK_VPP1_NR_CLK
- CLK_IMG_NR_CLK
- CLK_IMG1_DIP_TOP_NR_CLK
- CLK_IMG1_DIP_NR_NR_CLK
- CLK_IMG1_WPE_NR_CLK
- CLK_IPE_NR_CLK
- CLK_CAM_NR_CLK
- CLK_CAM_RAWA_NR_CLK
- CLK_CAM_YUVA_NR_CLK
- CLK_CAM_RAWB_NR_CLK
- CLK_CAM_YUVB_NR_CLK
- CLK_CAM_MRAW_NR_CLK
- CLK_CCU_NR_CLK
- CLK_VDEC_SOC_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VDEC_CORE1_NR_CLK
- CLK_VENC_NR_CLK
- CLK_VENC_CORE1_NR_CLK
- CLK_VDO0_NR_CLK
- CLK_VDO1_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8195-clk.h | 30 --------------------------
 1 file changed, 30 deletions(-)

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
-- 
2.56.0

