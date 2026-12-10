Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884458;
	b=RWhslpVPwM7w4FvqOQtryYpLNajOb2t0NFgQU/YJ/GQOBdJ+k/FRp3WRZOj8+3cnPDxZ
	 yMVRUXJBwYQ7FwJoM43fmKJXO/akbZcv5d1lBy9IujxZ+WSwxRSWhEg097A3BdmucY3h1
	 5QXWJFaOFKPoIKGHkZVd9YnQxIfVCtuN4+WR+2la0cPItitSdtXcPmYvK5FvXkl2h+2yb
	 34o8CnUu2JkQb0gpyU6H1V7206yO6DC6uGNGPLnJBIVWCJV1B4zR+TiTPrMHj+BvtAbBa
	 zMF2qH98ALGkKsQbqotvR7tztl2bOJT/HteFKDToBLhxY1/cB2wfncraqSibuNdX/iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884458;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:
	 cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=GNQ6XtPsO6SVO9d/VcjyZsvHIIz7cbcsCjx6KEpx87c=;
	b=zj5oJ048g8kDHPcEC61rbktyZ4ew8yAa7aqD7Vi4hHj5X1wQi+N4UmZJTWx1hNtnrCsr
	 ymu2n33a9rNHvpKoIt2e8TePfkjC/6wJPwzBxNad3HI/K+KOQqFBRU8kIoJ+SVp46Wqlw
	 XaHsKw6RQFSam/wyU9yv37xn+z5pzKVDxUfAY3wCu5pDBqfTl1kW4RAn+vJsCSzcOVUHP
	 hrPM0fwskD/FRyXKhwiHrixEwzwefyQRw0q5T623Lrr6F6I/osJivajUT8F2gfqg4wlo3
	 5SciLgtpn7qabUyYIun4I/Ub3nbHyguitQnPmTQ/ViTrPT4RpmL4vjrfT/QU//qKdIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=uZSmyLzZ;
	arc=none smtp.remote-ip=203.254.224.33
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A84606A681
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 06:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02A84606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=uZSmyLzZ
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261210063415epoutp03561ab61bc169814850e66362c097c690~v0ORR29UG3160731607epoutp03u
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 06:34:15 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261210063415epoutp03561ab61bc169814850e66362c097c690~v0ORR29UG3160731607epoutp03u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796884455;
	bh=GNQ6XtPsO6SVO9d/VcjyZsvHIIz7cbcsCjx6KEpx87c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=uZSmyLzZ4iO6fgwtFl8SDYmRlp7V6AB9S/rdOsq6aFkmWWn6BtqldtCea+Bw4Lzrd
	 nyhTy3uYYHgiVnDAvCui4cgHdDUlK0vuKk5Kw6wvgjHSWmnKUT8xA8vilqNN02zhhi
	 no4O+SlfFV1y6Y0LTFIO1Y3ad1+9DQ6C0LatPd9Q=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261210063414epcas5p1a971b8b0137bf4c3252795e7e48624ea~v0OQreqj12357123571epcas5p1C;
	Thu, 10 Dec 2026 06:34:14 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.86]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jlNGF4tfKz3hhTJ; Thu, 10 Dec
	2026 06:34:13 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261210063312epcas5p42c38489349d8732cbcb1c2058a6decf3~v0NXAvjOk0367903679epcas5p4d;
	Thu, 10 Dec 2026 06:33:12 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261210063310epsmtip1bc042f00da53625c67bedcabfe663add~v0NUfQTDs2267822678epsmtip1s;
	Thu, 10 Dec 2026 06:33:09 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com
Subject: [PATCH v5 09/14] clk: samsung: exynos8855: add block hsi clock
 support
Date: Thu, 10 Dec 2026 12:20:18 +0530
Message-Id: <20261210065023.3056582-10-raghav.s@samsung.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210065023.3056582-1-raghav.s@samsung.com>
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
X-CMS-MailID: 20261210063312epcas5p42c38489349d8732cbcb1c2058a6decf3
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261210063312epcas5p42c38489349d8732cbcb1c2058a6decf3
References: <20261210065023.3056582-1-raghav.s@samsung.com>
	<CGME20261210063312epcas5p42c38489349d8732cbcb1c2058a6decf3@epcas5p4.samsung.com>

Register compatible and cmu_info data to support clocks.
CMU_HSI, this provides clocks for HSI

Co-developed-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 drivers/clk/samsung/clk-exynos8855.c | 175 +++++++++++++++++++++++++++
 1 file changed, 175 insertions(+)

diff --git a/drivers/clk/samsung/clk-exynos8855.c b/drivers/clk/samsung/clk-exynos8855.c
index a264cd6ddaa8..1524969b27ba 100644
--- a/drivers/clk/samsung/clk-exynos8855.c
+++ b/drivers/clk/samsung/clk-exynos8855.c
@@ -16,10 +16,12 @@
 #include "clk-exynos-arm64.h"
 
 /* NOTE: Must be equal to the last clock ID increased by one */
+#define CLKS_NR_HSI	(CLK_GOUT_HSI_UFS_EMBD_UNIPRO_HSI + 1)
 #define CLKS_NR_PERIC	(CLK_GOUT_PERIC_USI05_I2C_IPCLK + 1)
 #define CLKS_NR_PERIS	(CLK_GOUT_PERIS_TMU_PCLK + 1)
 #define CLKS_NR_TOP	(CLK_GOUT_CLKCMU_G3D_HTU + 1)
 
+#define EXYNOS8855_HSI_GATE_DBG_OFFSET		0x2000
 #define EXYNOS8855_PERIS_GATE_DBG_OFFSET	0x2004
 #define EXYNOS8855_PERIC_GATE_DBG_OFFSET	0x2024
 #define EXYNOS8855_TOP_GATE_DBG_OFFSET		0x20A0
@@ -2194,6 +2196,176 @@ static const struct samsung_cmu_info peris_cmu_info __initconst = {
 	.drcg_offset            = EXYNOS8855_DRCG_EN_OFFSET,
 };
 
+/* ---- CMU_HSI --------------------------------------------------------- */
+
+/* Register Offset definitions for CMU_HSI (0x17000000) */
+#define PLL_CON0_MUX_CLKCMU_HSI_NOC_USER	0x0600
+#define PLL_CON1_MUX_CLKCMU_HSI_NOC_USER	0x0604
+#define PLL_CON0_MUX_CLKCMU_HSI_UFS_EMBD_USER	0x0610
+#define PLL_CON1_MUX_CLKCMU_HSI_UFS_EMBD_USER	0x0614
+#define CMU_HSI_CONTROLLER_OPTION0_CMU_CTRL	0x0800
+#define CLKOUT_CON_CMU_HSI_CLKOUT0		0x0810
+#define CLK_CON_GAT_BLK_HSI_UID_CMU_HSI_IPCLKPORT_PCLK		0x2000
+#define CLK_CON_GAT_BLK_HSI_UID_D_TZPC_HSI_IPCLKPORT_PCLK	0x2004
+#define CLK_CON_GAT_BLK_HSI_UID_ECU_HSI_IPCLKPORT_PCLK		0x2008
+#define CLK_CON_GAT_BLK_HSI_UID_GPIO_HSI_UFS_IPCLKPORT_PCLK	0x200c
+#define CLK_CON_GAT_BLK_HSI_UID_PPMU_D_HSI_IPCLKPORT_ACLK	0x2014
+#define CLK_CON_GAT_BLK_HSI_UID_PPMU_D_HSI_IPCLKPORT_PCLK	0x2018
+#define CLK_CON_GAT_BLK_HSI_UID_S2MPU_S0_HSI_IPCLKPORT_CLK	0x2024
+#define CLK_CON_GAT_BLK_HSI_UID_S2MPU_S0_PMMU0_HSI_IPCLKPORT_CLK	0x2028
+#define CLK_CON_GAT_BLK_HSI_UID_S2PC_HSI_IPCLKPORT_PCLK		0x202c
+#define CLK_CON_GAT_BLK_HSI_UID_SPC_HSI_IPCLKPORT_PCLK		0x2034
+#define CLK_CON_GAT_BLK_HSI_UID_SYSREG_HSI_IPCLKPORT_PCLK	0x2038
+#define CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_ACLK	0x203c
+#define CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_FMP_CLK	0x2040
+#define CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_CLK_UNIPRO	0x2058
+#define QCH_CON_CMU_HSI_QCH		0x3000
+#define QCH_CON_D_TZPC_HSI_QCH		0x3004
+#define QCH_CON_ECU_HSI_QCH		0x3008
+#define QCH_CON_GPIO_HSI_UFS_QCH	0x300c
+#define QCH_CON_PPMU_D_HSI_QCH		0x3018
+#define QCH_CON_S2MPU_S0_HSI_QCH_S0	0x3020
+#define QCH_CON_S2MPU_S0_PMMU0_HSI_QCH_S0	0x3024
+#define QCH_CON_S2PC_HSI_QCH		0x3028
+#define QCH_CON_SPC_HSI_QCH		0x3034
+#define QCH_CON_SYSREG_HSI_QCH		0x3038
+#define QCH_CON_UFS_EMBD_QCH		0x3040
+#define QCH_CON_UFS_EMBD_QCH_FMP	0x3044
+#define QCH_CON_UFS_EMBD_QCH_FPC	0x3050
+#define QCH_CON_UFS_EMBD_QCH_PCS	0x3054
+
+static const unsigned long hsi_clk_regs[] __initconst = {
+	PLL_CON0_MUX_CLKCMU_HSI_NOC_USER,
+	PLL_CON1_MUX_CLKCMU_HSI_NOC_USER,
+	PLL_CON0_MUX_CLKCMU_HSI_UFS_EMBD_USER,
+	PLL_CON1_MUX_CLKCMU_HSI_UFS_EMBD_USER,
+	CMU_HSI_CONTROLLER_OPTION0_CMU_CTRL,
+	CLKOUT_CON_CMU_HSI_CLKOUT0,
+	CLK_CON_GAT_BLK_HSI_UID_CMU_HSI_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_HSI_UID_D_TZPC_HSI_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_HSI_UID_ECU_HSI_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_HSI_UID_GPIO_HSI_UFS_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_HSI_UID_PPMU_D_HSI_IPCLKPORT_ACLK,
+	CLK_CON_GAT_BLK_HSI_UID_PPMU_D_HSI_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_HSI_UID_S2MPU_S0_HSI_IPCLKPORT_CLK,
+	CLK_CON_GAT_BLK_HSI_UID_S2MPU_S0_PMMU0_HSI_IPCLKPORT_CLK,
+	CLK_CON_GAT_BLK_HSI_UID_S2PC_HSI_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_HSI_UID_SPC_HSI_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_HSI_UID_SYSREG_HSI_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_ACLK,
+	CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_FMP_CLK,
+	CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_CLK_UNIPRO,
+	QCH_CON_CMU_HSI_QCH,
+	QCH_CON_D_TZPC_HSI_QCH,
+	QCH_CON_ECU_HSI_QCH,
+	QCH_CON_GPIO_HSI_UFS_QCH,
+	QCH_CON_PPMU_D_HSI_QCH,
+	QCH_CON_S2MPU_S0_HSI_QCH_S0,
+	QCH_CON_S2MPU_S0_PMMU0_HSI_QCH_S0,
+	QCH_CON_S2PC_HSI_QCH,
+	QCH_CON_SPC_HSI_QCH,
+	QCH_CON_SYSREG_HSI_QCH,
+	QCH_CON_UFS_EMBD_QCH,
+	QCH_CON_UFS_EMBD_QCH_FMP,
+	QCH_CON_UFS_EMBD_QCH_FPC,
+	QCH_CON_UFS_EMBD_QCH_PCS,
+};
+
+/* List of parent clocks for Muxes in CMU_HSI */
+PNAME(mout_clkcmu_hsi_noc_user_p) = { "oscclk", "dout_clkcmu_hsi_noc" };
+PNAME(mout_clkcmu_hsi_ufs_embd_user_p) = { "oscclk", "dout_clkcmu_hsi_ufs_embd" };
+
+static const struct samsung_mux_clock hsi_mux_clks[] __initconst = {
+	MUX(CLK_MOUT_HSI_NOC_USER, "mout_clkcmu_hsi_noc_user",
+	    mout_clkcmu_hsi_noc_user_p, PLL_CON0_MUX_CLKCMU_HSI_NOC_USER, 4, 1),
+	MUX(CLK_MOUT_HSI_UFS_EMBD_USER, "mout_clkcmu_hsi_ufs_embd_user",
+	    mout_clkcmu_hsi_ufs_embd_user_p, PLL_CON0_MUX_CLKCMU_HSI_UFS_EMBD_USER, 4, 1),
+};
+
+static const struct samsung_gate_clock hsi_gate_clks[] __initconst = {
+	GATE(CLK_GOUT_HSI_CMU_HSI_PCLK, "gout_hsi_cmu_hsi_pclk",
+	     "mout_clkcmu_hsi_noc_user",
+	     CLK_CON_GAT_BLK_HSI_UID_CMU_HSI_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_HSI_SYSREG_HSI_PCLK, "gout_hsi_sysreg_hsi_pclk",
+	     "mout_clkcmu_hsi_noc_user",
+	     CLK_CON_GAT_BLK_HSI_UID_SYSREG_HSI_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_HSI_UFS_EMBD_ACLK_HSI, "gout_hsi_ufs_embd_aclk_hsi",
+	     "mout_clkcmu_hsi_noc_user",
+	     CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_HSI_D_TZPC_HSI_PCLK,
+	     "gout_hsi_d_tzpc_hsi_pclk",
+	     "mout_clkcmu_hsi_noc_user",
+	     CLK_CON_GAT_BLK_HSI_UID_D_TZPC_HSI_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_HSI_ECU_HSI_PCLK, "gout_hsi_ecu_hsi_pclk",
+	     "mout_clkcmu_hsi_noc_user",
+	     CLK_CON_GAT_BLK_HSI_UID_ECU_HSI_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_HSI_GPIO_HSI_UFS_PCLK,
+	     "gout_hsi_gpio_hsi_ufs_pclk",
+	     "mout_clkcmu_hsi_noc_user",
+	     CLK_CON_GAT_BLK_HSI_UID_GPIO_HSI_UFS_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_HSI_PPMU_D_HSI_ACLK,
+	     "gout_hsi_ppmu_d_hsi_aclk",
+	     "mout_clkcmu_hsi_noc_user",
+	     CLK_CON_GAT_BLK_HSI_UID_PPMU_D_HSI_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_HSI_PPMU_D_HSI_PCLK,
+	     "gout_hsi_ppmu_d_hsi_pclk",
+	     "mout_clkcmu_hsi_noc_user",
+	     CLK_CON_GAT_BLK_HSI_UID_PPMU_D_HSI_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_HSI_S2MPU_S0_HSI_CLK,
+	     "gout_hsi_s2mpu_s0_hsi_clk",
+	     "mout_clkcmu_hsi_noc_user",
+	     CLK_CON_GAT_BLK_HSI_UID_S2MPU_S0_HSI_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_HSI_S2MPU_S0_PMMU0_HSI_CLK,
+	     "gout_hsi_s2mpu_s0_pmmu0_hsi_clk",
+	     "mout_clkcmu_hsi_noc_user",
+	     CLK_CON_GAT_BLK_HSI_UID_S2MPU_S0_PMMU0_HSI_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_HSI_S2PC_HSI_PCLK, "gout_hsi_s2pc_hsi_pclk",
+	     "mout_clkcmu_hsi_noc_user",
+	     CLK_CON_GAT_BLK_HSI_UID_S2PC_HSI_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_HSI_SPC_HSI_PCLK, "gout_hsi_spc_hsi_pclk",
+	     "mout_clkcmu_hsi_noc_user",
+	     CLK_CON_GAT_BLK_HSI_UID_SPC_HSI_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_HSI_UFS_EMBD_I_FMP_CLK,
+	     "gout_hsi_ufs_embd_i_fmp_clk",
+	     "mout_clkcmu_hsi_noc_user",
+	     CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_FMP_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_HSI_UFS_EMBD_UNIPRO_HSI, "gout_hsi_ufs_embd_unipro_hsi",
+	     "mout_clkcmu_hsi_ufs_embd_user",
+	     CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_CLK_UNIPRO,
+	     21, 0, 0),
+};
+
+static const struct samsung_cmu_info hsi_cmu_info __initconst = {
+	.mux_clks               = hsi_mux_clks,
+	.nr_mux_clks            = ARRAY_SIZE(hsi_mux_clks),
+	.gate_clks              = hsi_gate_clks,
+	.nr_gate_clks           = ARRAY_SIZE(hsi_gate_clks),
+	.nr_clk_ids             = CLKS_NR_HSI,
+	.clk_regs               = hsi_clk_regs,
+	.nr_clk_regs            = ARRAY_SIZE(hsi_clk_regs),
+	.sysreg_clk_regs	= dcrg_memclk_sysreg,
+	.nr_sysreg_clk_regs	= ARRAY_SIZE(dcrg_memclk_sysreg),
+	.clk_name               = "bus",
+	.auto_clock_gate        = true,
+	.gate_dbg_offset        = EXYNOS8855_HSI_GATE_DBG_OFFSET,
+	.option_offset          = CMU_HSI_CONTROLLER_OPTION0_CMU_CTRL,
+	.drcg_offset            = EXYNOS8855_DRCG_EN_OFFSET,
+	.memclk_offset          = EXYNOS8855_MEMCLK_OFFSET,
+};
+
 static int __init exynos8855_cmu_probe(struct platform_device *pdev)
 {
 	const struct samsung_cmu_info *info;
@@ -2207,6 +2379,9 @@ static int __init exynos8855_cmu_probe(struct platform_device *pdev)
 
 static const struct of_device_id exynos8855_cmu_of_match[] = {
 	{
+		.compatible = "samsung,exynos8855-cmu-hsi",
+		.data = &hsi_cmu_info,
+	}, {
 		.compatible = "samsung,exynos8855-cmu-peric",
 		.data = &peric_cmu_info
 	}, {
-- 
2.34.1

