Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884474;
	b=iIgkH02Q4Kqr5LVHo0lewbIN/9cWjpRVuN2qI+Eut/WXCiuI9HRkz5eU3c5fY0UOZklr
	 8TB97kf/R4vwwyTuxo1M3ke98/IwQNbrIb6PZExZBR3ZWc78x8XfZMm64ONIZfYSNtJn0
	 dsG3YV85qPX4e5M63RA+xAjESpS5Jcqxl99BroOHnChYBDEfvhlAFNL3+D342ez8mtl2H
	 I6GZpWPvJZlBQLI39Az3vVKG2GphfCDwYG4q6MSndSr7xgF9wzLpBc3iBQuCSCy6vq1yJ
	 VAETN+41R69hM2ZapK+U1S+4O8Pa40ZL8jSDRlxn+rjsj0oh6ua9v3IsHiD/OwCqUdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884474;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:
	 cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=UCEvb1yxzFF/42NnD2IXEF7mfTa0xPKK5t42UL/iJRo=;
	b=AL1OXvNUAdWkykH9Z1FWmChuCvZoc/VT02fE0sSgzqHtADvMQAl/3Zu3cuoikvllvb5b
	 WVrZE8uAeU5V7Tzd1LLo2V6B874dN/lMIhTo1M6u++Re8Nqdbaw6+Uc2F+ZP+3E9VQGlA
	 lTuCtHmFEr+9fujLkWM0gI09Fm1H5PWGoyj+xM3w5yViYV3+8eLSH+ZZgDXz0wJ9SXtq4
	 9Peecu1Z45nsERMLT0RRjTMf1r3oYwB1l726Th2k9rE7ckeTwOloaMLReVgiRQ9bAAq9F
	 lgKY7qW6s1SZS2eJXSoo5VM0DGzt4tov3NbmqPHtFuPywqQn5SETpWSGvDP7UHdvA7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=pwe4uC52;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56FEA606A325
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 06:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56FEA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=pwe4uC52
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261210063431epoutp0116d4ed7f4102e5c1a3bda6e11d921694~v0OgeOhlg0222302223epoutp017
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 06:34:31 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261210063431epoutp0116d4ed7f4102e5c1a3bda6e11d921694~v0OgeOhlg0222302223epoutp017
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796884471;
	bh=UCEvb1yxzFF/42NnD2IXEF7mfTa0xPKK5t42UL/iJRo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pwe4uC52D10jffQS1k/Ts/+MyGYxsWTRdOQ3g/ddWAPsE+FqC4qaB+h552bADk9LD
	 SddsZcsPPi8t1EJry4dNppmxL9jijVei+/2eNZL62WPpTkH/Yr8y1LqsvsyF5oFgMQ
	 nw9Mdgbx6hj+s03NMqeTdIAQjdMv2rgqEXdHnRrc=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261210063430epcas5p1f739255a88a699bad8b764ff5a43ea04~v0OfydO4e2266522665epcas5p1a;
	Thu, 10 Dec 2026 06:34:30 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.91]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jlNGY6nwFz6B9m5; Thu, 10 Dec
	2026 06:34:29 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261210063318epcas5p24732b31b662151bce609286db970ac64~v0NcWN7lA1013210132epcas5p2x;
	Thu, 10 Dec 2026 06:33:18 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261210063315epsmtip1db9f1b72a03bf2bdef1f791e28271a91~v0NZ62WJn2259522595epsmtip1V;
	Thu, 10 Dec 2026 06:33:15 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com
Subject: [PATCH v5 11/14] arm64: dts: exynos8855: add cmu_top & cmu_peric
 clock DT nodes
Date: Thu, 10 Dec 2026 12:20:20 +0530
Message-Id: <20261210065023.3056582-12-raghav.s@samsung.com>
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
X-CMS-MailID: 20261210063318epcas5p24732b31b662151bce609286db970ac64
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261210063318epcas5p24732b31b662151bce609286db970ac64
References: <20261210065023.3056582-1-raghav.s@samsung.com>
	<CGME20261210063318epcas5p24732b31b662151bce609286db970ac64@epcas5p2.samsung.com>

Add required dt node for cmu_top & cmu_peric block.
This also add sysreg_peric node. sysreg_peric contains
DRCG and MEMCLK SFRs bits which are used in clock driver.

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 arch/arm64/boot/dts/exynos/exynos8855.dtsi | 32 ++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/exynos8855.dtsi b/arch/arm64/boot/dts/exynos/exynos8855.dtsi
index 0333b80eba84..a8c3ae72a2fb 100644
--- a/arch/arm64/boot/dts/exynos/exynos8855.dtsi
+++ b/arch/arm64/boot/dts/exynos/exynos8855.dtsi
@@ -10,6 +10,7 @@
  */
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/clock/samsung,exynos8855.h>
 
 / {
 	compatible = "samsung,exynos8855";
@@ -170,12 +171,43 @@ pinctrl_cmgp: pinctrl@12030000 {
 			interrupts = <GIC_SPI 114 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
+		cmu_top: clock-controller@13900000 {
+			compatible = "samsung,exynos8855-cmu-top";
+			reg = <0x13900000 0x10000>;
+			#clock-cells = <1>;
+			clocks = <&oscclk>;
+			clock-names = "oscclk";
+		};
+
 		pinctrl_usi: pinctrl@15030000 {
 			compatible = "samsung,exynos8855-pinctrl";
 			reg = <0x15030000 0x1000>;
 			interrupts = <GIC_SPI 440 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
+		cmu_peric: clock-controller@15400000 {
+			compatible = "samsung,exynos8855-cmu-peric";
+			reg = <0x15400000 0x10000>;
+			#clock-cells = <1>;
+
+			clocks = <&oscclk>,
+				 <&cmu_top CLKCMU_DOUT_PERIC_NOC>,
+				 <&cmu_top CLKCMU_DOUT_PERIC_MMC_CARD>,
+				 <&cmu_top CLKCMU_DOUT_PERIC_IP>;
+			clock-names = "oscclk",
+				      "bus",
+				      "mmc_card",
+				      "ip";
+			samsung,sysreg = <&sysreg_peric>;
+		};
+
+		sysreg_peric: syscon@15420000 {
+			compatible = "samsung,exynos8855-peric-sysreg",
+				      "syscon";
+			reg = <0x15420000 0x10000>;
+			clocks = <&cmu_peric CLK_GOUT_PERIC_SYSREG_PERIC_PCLK>;
+		};
+
 		pinctrl_peric: pinctrl@15440000 {
 			compatible = "samsung,exynos8855-pinctrl";
 			reg = <0x15440000 0x1000>;
-- 
2.34.1

