Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043892;
	b=n43HrD4wcy8zbUrWhJBk6/K/A326ajWUkYvCFsF3ML8U7Jm9yxGDZ90Iax1Qm485SWIO
	 rp6P4sK/WWO+vxAjTqm/klCtoe6M1x3mKP7gmWv68JZ+FG7EaKTeGE3yhnKrtVinQ+4TY
	 qIbBZejYl25sRE8WjsFr5XdKcigy/X+X0368hr5m3+N8s4EpC5KOMiNvbvC/5kvG47MxW
	 uVy8/rQQ3yAs7F6LeKA9uj3E0+ciCdLGHkiM7stIaR5LDU+oaLRl2B/nhocU5oGnEJNXN
	 lJ+ai6Os14aM4fC7cldgpqJwSJNwEuNyCoIrS56IltoH0UyMYt+NcHEo2quvvv5fynQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043892;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=sKf2VODE2WsgYEdx7N9wBFqJbO23GUb99pMrUO3fuL4=;
	b=oP9PKeos2jIM2YEJ6I4bbkBfSIfEXyJz3bzvDF4XZg1he6ORaSNpwc8qEE1loibum6Le
	 ERI3l9fYGCGvAGVopuxCsWLQtvscnygpxvj3P3F5m6kC/KZu8Nw8trfanmNsWrft6Udzd
	 6tF4sYO0B53+OmGHOrxWJ2532sVxFi9UVZWbydxIBFb1zZbf2OFUm18Vw5/Z1/iOePyNY
	 nmEDbVjoF92HXkIQLygvTQFImj+NU1GDnEoXAh+mdcCmiwtKvGm5Weo+RYnQIuhwd2031
	 LMSFoJtjpW96RFbpKpTto3jGxPTddnB9yhRuU+sq6q/V1mg+6HhbbTogGmRaJxfpauA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RIbNG4dx;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4351B606A31C;
	Mon, 30 Nov 2026 13:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4351B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RIbNG4dx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=sK
	f2VODE2WsgYEdx7N9wBFqJbO23GUb99pMrUO3fuL4=; b=RIbNG4dxwBwhgRLCKq
	ZyAlDlS/6pAZ8wSupZM92Q2L9TDSjYbdwEfyCpTDTfxiX/c3gzU8uqTBIXsu3q2Z
	HdIMKv29cEi5Tl2w+zd+uJVrRouKrqw34uL6bgjQFlM1A8gPRt7DsKoVp/z8zVWs
	63aWYO3gibbyRimdvGdMQdNfs=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3_xs2dA1rAW5oLQ--.55436S2;
	Mon, 30 Nov 2026 21:03:51 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: abelvesa@kernel.org
Cc: peng.fan@nxp.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] clk: imx8ulp: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:03:48 +0800
Message-ID: <20261130130348.78719-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wD3_xs2dA1rAW5oLQ--.55436S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKw4DJF4kGF4rJr1kCw4fAFb_yoWkArc_W3
	Wvqry7AanY9rZrCF1Dur1fZryFvan5urn7XFs093s3X347Z3Z7Krs09Fn5Xr17G3y8WFyD
	Xw4IkrWUCr13KjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRiveH7UUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hdIEWsNdDctigAA3i

clk-imx8ulp-sim-lpav.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but CLK_IMX8ULP does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: fdc1dc7dd53b ("clk: imx: add driver for imx8ulp's sim lpav")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/clk/imx/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/imx/Kconfig b/drivers/clk/imx/Kconfig
index b292e7c..c27e0cb 100644
--- a/drivers/clk/imx/Kconfig
+++ b/drivers/clk/imx/Kconfig
@@ -106,6 +106,7 @@ config CLK_IMX8ULP
 	depends on ARCH_MXC || COMPILE_TEST
 	select MXC_CLK
 	select AUXILIARY_BUS
+	select REGMAP_MMIO
 	help
 	    Build the driver for i.MX8ULP CCM Clock Driver
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

