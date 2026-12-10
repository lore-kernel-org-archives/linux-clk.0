Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884426;
	b=RjaAnIs6DvOKasGtjFZykg85A4vCHyzgkQ221Z32+WZG9XHr3TPykm539dcRGt1syA+J
	 je8r0lpW/9Zd6sRLs9WA1Fr+eC+XnOIzyorkv1fRrmRrykaRqBD/t2iLG8BlP+8pxbqPp
	 9qkY69U1iyH7dczySne4S0IoDEyJTiCytU966VoXTe0f3hldBFNQUHp3pwpRm428sek2D
	 bh5fQT/oL2jkSxwdie98jbUGN12N2VyPHZkcVvYdn+2AlJWn6CLdIHqrB5TyewHDNgekS
	 oFvz9C6WW8Wjsl0+mMlj8Ztc1KFXw5LnqFLZeopYT0tjiI0Z74qA7sV/IQPiSSMXB6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884426;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:
	 Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=Bevl3ptabgFcrdvcPCY/g4bInXkQmSEFUOyUVk/ep3o=;
	b=0aI62V2zCiYTjK1LA0RYXWacKe08rdZpTQBnao26BTIcgamUkp8/5zMQhhhw89Q8cmRK
	 YDbhibmPAGH/qhoY4ZH0y9RJ587cqPMEczBZsZdcnrg1D3kehbvVHd1SX4qoe0THQpd23
	 7rN+qkds9EOrTlF8G+vJ2alSKFaWDqAid4RTwvm78bZzwCQkiRqYJHL87LponnmXs4Dzu
	 16G6dE3iwVgD8pKB4eqdZozXN7VOY2v0jdzamTK+sFV35A/ptpCSorFE9h4YpRmS0mRT0
	 UtDBbgL4P9HtwUaFkbSnqizWk1Bde1dOcC8QCVoArgpXZHliXW9vTG+19R+R3sRLHeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=GwoSsrek;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A5FB606A31D
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 06:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A5FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=GwoSsrek
Received: from epcas5p3.samsung.com (unknown [182.195.41.41])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261210063336epoutp018df59b2c3c425704670df2a040d9be04~v0Ns6dIIH0175801758epoutp01V
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 06:33:36 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261210063336epoutp018df59b2c3c425704670df2a040d9be04~v0Ns6dIIH0175801758epoutp01V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796884416;
	bh=Bevl3ptabgFcrdvcPCY/g4bInXkQmSEFUOyUVk/ep3o=;
	h=From:To:Cc:Subject:Date:References:From;
	b=GwoSsrekBuC5Y21C5CpGinWCmX6UynEUgiJ1CSYkBV5xLmZOZSbhES/z6nXbThU56
	 QhVoKrEhIf3xEIMgG8CVjN7jtYWlQMSkOy0VuZcZgir2qkyCYsItf1+XOT8YYQzs9F
	 mxYPnw8bheRhr1JjPl3XlHOB575OVNGqVSGU61Ts=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPS id
	20261210063335epcas5p45b8de7aa2d1e8f35b2476b04f62de57c~v0NsVpJnk1004110041epcas5p4y;
	Thu, 10 Dec 2026 06:33:35 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.95]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jlNFW01q6z2SSKd; Thu, 10 Dec
	2026 06:33:35 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPA id
	20261210063244epcas5p1a09d48a4b8e62999cf0ada41d80489fc~v0M86nMC00201902019epcas5p1l;
	Thu, 10 Dec 2026 06:32:44 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261210063242epsmtip17ffddfbc0dea05d3e4b9b68d3ff24f1a~v0M6e4QLW1538815388epsmtip1g;
	Thu, 10 Dec 2026 06:32:42 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com
Subject: [PATCH v5 00/14] Add clock support for Exynos8855 SoC
Date: Thu, 10 Dec 2026 12:20:09 +0530
Message-Id: <20261210065023.3056582-1-raghav.s@samsung.com>
X-Mailer: git-send-email 2.34.1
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
X-CMS-MailID: 20261210063244epcas5p1a09d48a4b8e62999cf0ada41d80489fc
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261210063244epcas5p1a09d48a4b8e62999cf0ada41d80489fc
References: <CGME20261210063244epcas5p1a09d48a4b8e62999cf0ada41d80489fc@epcas5p1.samsung.com>

This patch series adds clock support for below blocks
found in Exynos8855 SoC
TOP & PERIC
PERIS
HSI
USB
There are many other blocks, for which the support will be
added in a forthcoming patch series.
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
Changes in v5:
- Addressed Peter comments about name mangling 
- Addressed Sashiko review comments
- collected Rb tag on patch-5
Changes in V4:
- Addressed Peter Griffin comments about adding QCH clocks etc
- splited CMU_PERIC to a seperate patch
- collected Reviewed-by tags
- no change in dt-binding, only .h in include/dt-binding is
  updated with new clock defination, so kept all earlier Rb tags
Chanegs in v3:
 - Addressed Sashiko review comments
 - Collected Reviewed-by tags
 - In patch#2, added samsung,sysreg property to the binding,
   somehow this was not cought by dt_binding_check
   Have kept reviewed-by of Krzysztof on this patch  
Changes in v2:
- Removed name duplicates login, as pointed by Krzysztof Kozlowski
-Corrected the sequence of binding, driver and DT entries
- Removed <linux/mod_devicetable.h>, as pointed by Uwe
- Added all the TOP clocks in single patch
- Organised the patches in the order: dt-bindings → clk-driver → dtsi
- Added Automatic Clock Gating, as suggested by Peter Griffin
-Since we are adding ACG, we need to add SYSREG, hence, added that
- Followed the name mangling strategy as mentioned in clk-gs101

link to v4: https://lore.kernel.org/all/20261203151046.1562399-1-raghav.s@samsung.com/
Link to v3: https://lore.kernel.org/all/20261113110612.3265841-1-raghav.s@samsung.com/
Link to v2: https://lore.kernel.org/all/20261009120137.2801911-1-raghav.s@samsung.com/
Link to v1: https://lore.kernel.org/all/20260728121111.2077860-1-raghav.s@samsung.com/

Alim Akhtar (2):
  clk: samsung: clk-pll: Add support for pll_4313
  clk: samsung: exynos8855: add block peric clock

Raghav Sharma (12):
  dt-bindings: clock: exynos8855: add top & peric clock definitions
  dt-bindings: clock: exynos8855: add peris clock definitions
  dt-bindings: clock: exynos8855: add hsi clock definitions
  dt-bindings: clock: exynos8855: add usb clock definitions
  clk: samsung: exynos8855: add block top clock support
  clk: samsung: exynos8855: add block peris clock support
  clk: samsung: exynos8855: add block hsi clock support
  clk: samsung: exynos8855: add block usb clock support
  arm64: dts: exynos8855: add cmu_top & cmu_peric clock DT nodes
  arm64: dts: exynos8855: add cmu_peris clock DT nodes
  arm64: dts: exynos8855: add cmu_hsi clock DT nodes
  arm64: dts: exynos8855: add cmu_usb clock DT nodes

 .../clock/samsung,exynos8855-clock.yaml       |  196 ++
 arch/arm64/boot/dts/exynos/exynos8855.dtsi    |   95 +
 drivers/clk/samsung/Makefile                  |    1 +
 drivers/clk/samsung/clk-exynos8855.c          | 2612 +++++++++++++++++
 drivers/clk/samsung/clk-pll.c                 |   11 +-
 drivers/clk/samsung/clk-pll.h                 |    1 +
 .../dt-bindings/clock/samsung,exynos8855.h    |  377 +++
 7 files changed, 3292 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
 create mode 100644 drivers/clk/samsung/clk-exynos8855.c
 create mode 100644 include/dt-bindings/clock/samsung,exynos8855.h


base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
-- 
2.34.1

