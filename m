Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662622;
	b=phBgN+Zmsz0cj55c94JAwZGqFvY1eiZh3qdk2J83pwluq83+P6O5Ohsjtqe9hTbmdtkO
	 4TmjpAG1MS8HhFUAws07UHjVdsumjMFKhpFQmmsKzd0gCg4YqYCpgyGLNtO3AFdTZSlSA
	 pOxgC4V+S6ZE7kFZijMwvK2G08WKd1z3jjdwdTiE/grhRp4JRZXcUPVO4pa9rg7qlMxHa
	 u1vaGeTA5jC+nBY5XKbGL0gWIvO9V88BfpvGynSt0uRa/Tay/NQ+RinSY7vTfliCutNKM
	 UHLJmKlynUWzvsJJ7d49dPiIvLsUdcvu8vGHF4osgPgH3+nhfa/ap9oNAdNgQom65lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=stTxWrpq7w7htsOWzAvKkc9/SJRdWQNh7BpyigBLMe8=;
	b=LWNvjBc1O7bYBRYRc95FWD5sPKNAnvQxGeRMi3Op87CAjiVWRRnNGNpPaK5A5XJms8VX
	 WxcdHNocoPrliHhIdjfzygu8le6DaEoPwTINaEHhw3O82+x5Xexu4ssl8GEzjPCR3KJEC
	 0p03wFcR49MioqOrKRo0UpJqKeDoXnjuvAist9e6NcWW32XwoL+bDRBaR+zDXE9hCsSx/
	 C0eQsdU9jQvpejOcQ+R+y8oKtCqw7+dF17P7izzKFObb94SlR4J3dAp+9uhnYxkOTLA8c
	 jahoHi1xKxW+YjI8nc/KytrP+CIvnXI49icidJtoGOI9TV7OTTBIaq6qVojzIwaXHaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AGfBsdTW;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C5E1606A68F
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 16:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C5E1606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AGfBsdTW
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo29053f8f.0
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 08:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662620; x=1797267420; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=stTxWrpq7w7htsOWzAvKkc9/SJRdWQNh7BpyigBLMe8=;
        b=AGfBsdTWPyR5tCYzEFGLY6IxCzoUKaK2oQcZO1G43Hr1rJtPED7kAVGh2BRRQyRCgY
         L/rAvn38bDWDdZqnogDvlHBdFSY8GNR7GjmVYvl9Y00oPAo6AD3hjHHwCebI5N1cnnC3
         lfMm+k3LIkdo7HU8ZsD8w6AC6NyHQ7s7AcuCTisGqQk2LKg2nsZsVkN5q3oktnfbYLMF
         REUcS6kmq8P+rhhemOCc1008VRaMr65NeHfR24ZK/waUkrqBAxBD+uY97uuzxQ5PSzm/
         9ooY7WG+8wXlXcrAec8DUMwhUozmIB6uKoyLNCb60gR4Pfne4fv2YDSmYXrrunYA3TG9
         58Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662620; x=1797267420;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=stTxWrpq7w7htsOWzAvKkc9/SJRdWQNh7BpyigBLMe8=;
        b=M3abEH2zBAOJKirzVDzAYDFG8FEcUWNCPZvTcV+MKzMbaLykfLJopElgbLqBv1WH8Y
         cuLHXSQ4XU6x3U2yDf7TnM3+AmhIxaxZK2a9A4z02pf1pyp48aT77M7q14airPsCoX5W
         cF1qwBid+d22wrbgz7DwFDFvX/Rro9tXt3QIXR8zIXFGCDmoDjV5+rPREq0Y4BdI9/tm
         dd4eONPklvSIgdfZ5O3LmX2oyM+TubqaIK2dJ6yVDGv8MHxuMfLohl2OBCzQLKWeZ5hY
         lOvANXVzs5iZ36rNV8RBtoasSbpmOoLZf7MU9E89T1hwvnqd1l46ln3WKu6nlyLBU0b4
         /9fw==
X-Gm-Message-State: AB4q+uF7I4WMFDg2jZhqAdDVt8KgTrg9p+OZMOHX7x5dTsZ+/0makYJn
	qGQ0GyYk0HISam7tUG0Fq3nn9/Dya6QNRSgD6tOkXOiS0aOLiUdV6DNK
X-Gm-Gg: AZFdTZfZyBsxNykDDx1NHWk2g12CGkr5lVmPUGfNya09KxPjlWNr8x+FP4tFNEmehmN
	lRQwmIsj2RZhSyzZ1Yasd48anHSRbeR38DZEcQK8G1L/KxK/j5Dgjs3zcF6ME+m6ErS8FUMrNRI
	aqrfsyz+oZG/JsboPOUJyYP7VwFf1X40aQEBzyZTg/JnSnG5OZrLIM/n5fm92BLt4FEGhtnOwnC
	35G8wo7h63mgWpgJmY1JFmztH4RaLnYJGw5s+tyXQ/UCnQYw7z1bNhFmlvVHVVVwJIZ7bMXnh51
	Ol82EDZGC8O1yGJ5Riz5YLrzbMa0WDa2NO5bI7HSYf6r1b/lqHqbMHXzDJ5OXfyGv0E1BFwBfjr
	DOEg7qeogj6yFEHz+PMJQh74pXa9MsCbWj41o26twdbVZPN5xkOyY0QXPt/1ifKQ2NFbMIvgLXl
	uHpsJz0gI/iEDckpH7y1C4ImgjwqIbxdE5PksT9EHaKDIihR43VdOui+xAumU+A9B36uu9BBLq4
	mCCJkWsVjaCvTqcLjku8rgolHplgzXTw7JhLEJZBlySKKggjbUgJTmGz3SmZhZHgO1MN0FYpTtW
	tg/jVz3EE35jlgcjR9na4ZzTtBoNaKqTfjXnUWsFCHHY7cr7h3mi0qtI6cYJnTtJw91mciSz
X-Received: by 2002:adf:e004:0:10b0:4a7:5eea:fd1a with SMTP id ffacd0b85a97d-4dd7a06fb47mr132473f8f.1.1796662620358;
        Mon, 07 Dec 2026 08:57:00 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:57:00 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:04 +0300
Subject: [PATCH 16/19] clk: mediatek: Add MT6895 camsys clock support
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
Message-Id: <20261207-clk-mt6895-v1-16-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

Add support for the clock gates of the MT6895 camera blocks:
camsys_main, the raw and yuv blocks of the three camera pipelines, and
camsys_mraw.

The gate registers can only be accessed while the camera power domain
of the block is on. SCPSYS needs the larb, GALS and sub-block gates of
camsys_main and the larb gates of the raw, yuv and mraw blocks as
subsys clocks to switch the camera domains, as the vendor driver does:
the sub-blocks are not even clocked without them. So these controllers
can not depend on those domains and do not use runtime PM. Mark the
gates CLK_OPS_PARENT_ENABLE, as on MT8196, so that their state is not
read while the block mux is off.

The vendor driver also registers a second clock for some of the gate
bits, only to check the power domain state; leave them out.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig          |   7 ++
 drivers/clk/mediatek/Makefile         |   1 +
 drivers/clk/mediatek/clk-mt6895-cam.c | 192 ++++++++++++++++++++++++++++++++++
 3 files changed, 200 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index 8821fe6a3e8b..86a9b5d6253d 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -383,6 +383,13 @@ config COMMON_CLK_MT6895
 	help
 	  This driver supports MediaTek MT6895 basic clocks.
 
+config COMMON_CLK_MT6895_CAMSYS
+	tristate "Clock driver for MediaTek MT6895 camsys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 camsys clocks.
+
 config COMMON_CLK_MT6895_IMP_IIC_WRAP
 	tristate "Clock driver for MediaTek MT6895 imp_iic_wrap"
 	depends on COMMON_CLK_MT6895
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 27a1834dcb4e..1acc505fe9ff 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -37,6 +37,7 @@ obj-$(CONFIG_COMMON_CLK_MT6797_VENCSYS) += clk-mt6797-venc.o
 obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o \
 				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o \
 				   clk-mt6895-vlpckgen.o
+obj-$(CONFIG_COMMON_CLK_MT6895_CAMSYS) += clk-mt6895-cam.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMGSYS) += clk-mt6895-img.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MDPSYS) += clk-mt6895-mdpsys.o
diff --git a/drivers/clk/mediatek/clk-mt6895-cam.c b/drivers/clk/mediatek/clk-mt6895-cam.c
new file mode 100644
index 000000000000..b4548b1aaa26
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-cam.c
@@ -0,0 +1,192 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+
+#include <linux/clk-provider.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-gate.h"
+#include "clk-mtk.h"
+
+static const struct mtk_gate_regs cam_cg_regs = {
+	.set_ofs = 0x4,
+	.clr_ofs = 0x8,
+	.sta_ofs = 0x0,
+};
+
+#define GATE_CAM(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &cam_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate camsys_main_clks[] = {
+	GATE_CAM(CLK_CAM_MAIN_LARB13_CON, "cam_m_larb13_con", "cam_sel", 0),
+	GATE_CAM(CLK_CAM_MAIN_LARB14_CON, "cam_m_larb14_con", "cam_sel", 1),
+	GATE_CAM(CLK_CAM_MAIN_CAM_CON, "cam_m_cam_con", "cam_sel", 2),
+	GATE_CAM(CLK_CAM_MAIN_CAM_SUBA_CON, "cam_m_cam_suba_con", "cam_sel", 3),
+	GATE_CAM(CLK_CAM_MAIN_CAM_SUBB_CON, "cam_m_cam_subb_con", "cam_sel", 4),
+	GATE_CAM(CLK_CAM_MAIN_CAM_SUBC_CON, "cam_m_cam_subc_con", "cam_sel", 5),
+	GATE_CAM(CLK_CAM_MAIN_CAM_MRAW_CON, "cam_m_cam_mraw_con", "cam_sel", 6),
+	GATE_CAM(CLK_CAM_MAIN_CAMTG_CON, "cam_m_camtg_con", "camtm_sel", 7),
+	GATE_CAM(CLK_CAM_MAIN_SENINF_CON, "cam_m_seninf_con", "cam_sel", 8),
+	GATE_CAM(CLK_CAM_MAIN_GCAMSVA_CON, "cam_m_gcamsva_con", "cam_sel", 9),
+	GATE_CAM(CLK_CAM_MAIN_GCAMSVB_CON, "cam_m_gcamsvb_con", "cam_sel", 10),
+	GATE_CAM(CLK_CAM_MAIN_GCAMSVC_CON, "cam_m_gcamsvc_con", "cam_sel", 11),
+	GATE_CAM(CLK_CAM_MAIN_GCAMSVD_CON, "cam_m_gcamsvd_con", "cam_sel", 12),
+	GATE_CAM(CLK_CAM_MAIN_GCAMSVE_CON, "cam_m_gcamsve_con", "cam_sel", 13),
+	GATE_CAM(CLK_CAM_MAIN_GCAMSVF_CON, "cam_m_gcamsvf_con", "cam_sel", 14),
+	GATE_CAM(CLK_CAM_MAIN_GCAMSVG_CON, "cam_m_gcamsvg_con", "cam_sel", 15),
+	GATE_CAM(CLK_CAM_MAIN_GCAMSVH_CON, "cam_m_gcamsvh_con", "cam_sel", 16),
+	GATE_CAM(CLK_CAM_MAIN_GCAMSVI_CON, "cam_m_gcamsvi_con", "cam_sel", 17),
+	GATE_CAM(CLK_CAM_MAIN_GCAMSVJ_CON, "cam_m_gcamsvj_con", "cam_sel", 18),
+	GATE_CAM(CLK_CAM_MAIN_CAMSV_TOP_CON, "cam_m_camsv_con", "cam_sel", 19),
+	GATE_CAM(CLK_CAM_MAIN_CAMSV_CQ_A_CON, "cam_m_camsv_cq_a_con",
+		 "cam_sel", 20),
+	GATE_CAM(CLK_CAM_MAIN_CAMSV_CQ_B_CON, "cam_m_camsv_cq_b_con",
+		 "cam_sel", 21),
+	GATE_CAM(CLK_CAM_MAIN_CAMSV_CQ_C_CON, "cam_m_camsv_cq_c_con",
+		 "cam_sel", 22),
+	GATE_CAM(CLK_CAM_MAIN_ADL_CON, "cam_m_adl_con", "cam_sel", 23),
+	GATE_CAM(CLK_CAM_MAIN_ASG_CON, "cam_m_asg_con", "cam_sel", 24),
+	GATE_CAM(CLK_CAM_MAIN_PDA0_CON, "cam_m_pda0_con", "cam_sel", 25),
+	GATE_CAM(CLK_CAM_MAIN_PDA1_CON, "cam_m_pda1_con", "cam_sel", 26),
+	GATE_CAM(CLK_CAM_MAIN_PDA2_CON, "cam_m_pda2_con", "cam_sel", 27),
+	GATE_CAM(CLK_CAM_MAIN_FAKE_ENG_CON, "cam_m_fake_eng_con",
+		 "cam_sel", 28),
+	GATE_CAM(CLK_CAM_MAIN_CAM2MM0_GALS_CON, "cam_m_cam2mm0_gcon",
+		 "cam_sel", 29),
+	GATE_CAM(CLK_CAM_MAIN_CAM2MM1_GALS_CON, "cam_m_cam2mm1_gcon",
+		 "cam_sel", 30),
+	GATE_CAM(CLK_CAM_MAIN_CAM2SYS_GALS_CON, "cam_m_cam2sys_gcon",
+		 "cam_sel", 31),
+};
+
+static const struct mtk_gate camsys_rawa_clks[] = {
+	GATE_CAM(CLK_CAM_RA_LARBX, "cam_ra_larbx", "cam_sel", 0),
+	GATE_CAM(CLK_CAM_RA_CAM, "cam_ra_cam", "cam_sel", 1),
+	GATE_CAM(CLK_CAM_RA_CAMTG, "cam_ra_camtg", "camtm_sel", 2),
+};
+
+static const struct mtk_gate camsys_yuva_clks[] = {
+	GATE_CAM(CLK_CAM_YA_LARBX, "cam_ya_larbx", "cam_sel", 0),
+	GATE_CAM(CLK_CAM_YA_CAM, "cam_ya_cam", "cam_sel", 1),
+	GATE_CAM(CLK_CAM_YA_CAMTG, "cam_ya_camtg", "camtm_sel", 2),
+};
+
+static const struct mtk_gate camsys_rawb_clks[] = {
+	GATE_CAM(CLK_CAM_RB_LARBX, "cam_rb_larbx", "cam_sel", 0),
+	GATE_CAM(CLK_CAM_RB_CAM, "cam_rb_cam", "cam_sel", 1),
+	GATE_CAM(CLK_CAM_RB_CAMTG, "cam_rb_camtg", "camtm_sel", 2),
+};
+
+static const struct mtk_gate camsys_yuvb_clks[] = {
+	GATE_CAM(CLK_CAM_YB_LARBX, "cam_yb_larbx", "cam_sel", 0),
+	GATE_CAM(CLK_CAM_YB_CAM, "cam_yb_cam", "cam_sel", 1),
+	GATE_CAM(CLK_CAM_YB_CAMTG, "cam_yb_camtg", "camtm_sel", 2),
+};
+
+static const struct mtk_gate camsys_rawc_clks[] = {
+	GATE_CAM(CLK_CAM_RC_LARBX, "cam_rc_larbx", "cam_sel", 0),
+	GATE_CAM(CLK_CAM_RC_CAM, "cam_rc_cam", "cam_sel", 1),
+	GATE_CAM(CLK_CAM_RC_CAMTG, "cam_rc_camtg", "camtm_sel", 2),
+};
+
+static const struct mtk_gate camsys_yuvc_clks[] = {
+	GATE_CAM(CLK_CAM_YC_LARBX, "cam_yc_larbx", "cam_sel", 0),
+	GATE_CAM(CLK_CAM_YC_CAM, "cam_yc_cam", "cam_sel", 1),
+	GATE_CAM(CLK_CAM_YC_CAMTG, "cam_yc_camtg", "camtm_sel", 2),
+};
+
+static const struct mtk_gate camsys_mraw_clks[] = {
+	GATE_CAM(CLK_CAM_MR_LARBX, "cam_mr_larbx", "cam_sel", 0),
+	GATE_CAM(CLK_CAM_MR_CAMTG, "cam_mr_camtg", "camtm_sel", 2),
+	GATE_CAM(CLK_CAM_MR_MRAW0, "cam_mr_mraw0", "cam_sel", 3),
+	GATE_CAM(CLK_CAM_MR_MRAW1, "cam_mr_mraw1", "cam_sel", 4),
+	GATE_CAM(CLK_CAM_MR_MRAW2, "cam_mr_mraw2", "cam_sel", 5),
+	GATE_CAM(CLK_CAM_MR_MRAW3, "cam_mr_mraw3", "cam_sel", 6),
+	GATE_CAM(CLK_CAM_MR_PDA0, "cam_mr_pda0", "cam_sel", 7),
+	GATE_CAM(CLK_CAM_MR_PDA1, "cam_mr_pda1", "cam_sel", 8),
+};
+
+/*
+ * SCPSYS needs the larb, GALS and sub-block gates of camsys_main and the
+ * larb gates of the raw, yuv and mraw blocks to switch the camera power
+ * domains, so these controllers must not depend on those domains.
+ */
+static const struct mtk_clk_desc camsys_main_desc = {
+	.clks = camsys_main_clks,
+	.num_clks = ARRAY_SIZE(camsys_main_clks),
+};
+
+static const struct mtk_clk_desc camsys_rawa_desc = {
+	.clks = camsys_rawa_clks,
+	.num_clks = ARRAY_SIZE(camsys_rawa_clks),
+};
+
+static const struct mtk_clk_desc camsys_yuva_desc = {
+	.clks = camsys_yuva_clks,
+	.num_clks = ARRAY_SIZE(camsys_yuva_clks),
+};
+
+static const struct mtk_clk_desc camsys_rawb_desc = {
+	.clks = camsys_rawb_clks,
+	.num_clks = ARRAY_SIZE(camsys_rawb_clks),
+};
+
+static const struct mtk_clk_desc camsys_yuvb_desc = {
+	.clks = camsys_yuvb_clks,
+	.num_clks = ARRAY_SIZE(camsys_yuvb_clks),
+};
+
+static const struct mtk_clk_desc camsys_rawc_desc = {
+	.clks = camsys_rawc_clks,
+	.num_clks = ARRAY_SIZE(camsys_rawc_clks),
+};
+
+static const struct mtk_clk_desc camsys_yuvc_desc = {
+	.clks = camsys_yuvc_clks,
+	.num_clks = ARRAY_SIZE(camsys_yuvc_clks),
+};
+
+static const struct mtk_clk_desc camsys_mraw_desc = {
+	.clks = camsys_mraw_clks,
+	.num_clks = ARRAY_SIZE(camsys_mraw_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_cam[] = {
+	{ .compatible = "mediatek,mt6895-camsys-main",
+	  .data = &camsys_main_desc },
+	{ .compatible = "mediatek,mt6895-camsys-rawa",
+	  .data = &camsys_rawa_desc },
+	{ .compatible = "mediatek,mt6895-camsys-yuva",
+	  .data = &camsys_yuva_desc },
+	{ .compatible = "mediatek,mt6895-camsys-rawb",
+	  .data = &camsys_rawb_desc },
+	{ .compatible = "mediatek,mt6895-camsys-yuvb",
+	  .data = &camsys_yuvb_desc },
+	{ .compatible = "mediatek,mt6895-camsys-rawc",
+	  .data = &camsys_rawc_desc },
+	{ .compatible = "mediatek,mt6895-camsys-yuvc",
+	  .data = &camsys_yuvc_desc },
+	{ .compatible = "mediatek,mt6895-camsys-mraw",
+	  .data = &camsys_mraw_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_cam);
+
+static struct platform_driver clk_mt6895_cam_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-cam",
+		.of_match_table = of_match_clk_mt6895_cam,
+	},
+};
+module_platform_driver(clk_mt6895_cam_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 camsys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

