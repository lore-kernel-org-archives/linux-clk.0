Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942345;
	b=Fjq30S5VxCC+3wft9OBCVIntzS9LlndltIQJNnp41zamD0b2jhbyPnqmUF3aj1wuJ5x/
	 aFw2/oG+1gXOjVgAdPWCYsgjaYeH8AbH/07JZaHm4lnjli2ccXN2B71M7683faNhD6e0z
	 BxUN9grCMdYvgCkYlS9Y6MUj7rk8i5rF036YzcepjDLhpzeQO5YOcnSjFia3+frlYakmi
	 I8HSu1eIbwfmUu+1TYw0TI0Eker8TStPRZB32IvhTeBRzcCGitmfh2xFqGurua0zS7S0j
	 ewLkFb3X9KC+iiZnGMRC/TMEzBxIHdZSXze2AJWI4qxRK4v1zeVBcu5Xsz3H01YYXdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942345;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=EumHyl5p9109EHmlFaUwrua8em/WXV8ASBVj2n0UwGA=;
	b=JmoFnZedD5qXd7S2CGVCROpEvDo6rodsQMBalpMepeuVGyGVbo+ZpouiFSCEgJ0Mkqxo
	 Eok8jA6mpM3bGH7rWJQVdw1qHc6wAtXY3VuWxg0WRe+aaCqEgka+KoTzngaU6UXkDhlPy
	 hRmBTEc5+9hs0eaE+YdGrju/WXsq7ioH8ru+vys9QjQiS/hwiIMC/p8Ox9vi+KJlXtD57
	 EaWhg/5sFJ+3ns2ZZkOUcVF010QG9IJW5RrZvF51VFTRAfwz/yCvu2vWm8lucDXKyAO8M
	 CuUExILcxszmeOiFjuyPtG5t2i8WDkjT0t3V55PuTBVl9wmCWWAtPaBAb/xa2Xe9T1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=BUEpwSGP;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC79606A336;
	Tue, 22 Dec 2026 12:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC79606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=BUEpwSGP
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71d932238;
	Tue, 22 Dec 2026 20:25:39 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: ychuang3@nuvoton.com,
	schung@nuvoton.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2] clk: nuvoton: Manage MA35D1 fixed and mux clocks with the controller
Date: Tue, 22 Dec 2026 20:25:38 +0800
Message-ID: <20261222122538.1097248-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa29db6e83f03a1kunm55591ab91410dc
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHRoYVkodH0oZHkhPTkpNSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=BUEpwSGPca4KZqcxVCyOmsDcbtyczVUj4Dzwrt0oBjnIvdshyIfxCjIa5yqTLf4VTcQ/2P1qI9EArEYLzwuJJ7stAbcIwMusdAqi2MPyK/QFO/Bj4z8y5unVs/pZ1/3FDeN8XFMuZ3GAyvzriC6on5vbhUmITpXtkrIdcF1aXcI=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=EumHyl5p9109EHmlFaUwrua8em/WXV8ASBVj2n0UwGA=;
	h=date:mime-version:subject:message-id:from;

ma35d1_clocks_probe() manages its register mapping, clock table, PLLs,
dividers, gates, fixed-factor clocks, and OF clock provider via devres,
but ma35d1_clk_fixed(), ma35d1_clk_mux_parent(), and ma35d1_clk_mux()
still use unmanaged registration helpers. If probe fails or the platform
device is unbound, those fixed-rate and mux clocks remain registered in
the clock framework, with the muxes retaining pointers to unmapped
controller registers.

Switch ma35d1_clk_fixed() to devm_clk_hw_register_fixed_rate() and both
mux helpers to devm_clk_hw_register_mux_parent_data_table() so all
controller clocks share the platform device's lifetime.

Fixes: 691521a367cf ("clk: nuvoton: Add clock driver for ma35d1 clock controller")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v2:
- Rebase onto current mainline on top of the merged clk-nuvoton updates.
- Also convert ma35d1_clk_fixed() to devm_clk_hw_register_fixed_rate()
  so no unmanaged clocks remain in ma35d1_clocks_probe().

 drivers/clk/nuvoton/clk-ma35d1.c | 35 ++++++++++++++++++--------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/drivers/clk/nuvoton/clk-ma35d1.c b/drivers/clk/nuvoton/clk-ma35d1.c
index e95f72bb8103..e0d3e288cb62 100644
--- a/drivers/clk/nuvoton/clk-ma35d1.c
+++ b/drivers/clk/nuvoton/clk-ma35d1.c
@@ -370,9 +370,10 @@ static const struct clk_div_table eadc_div_table[] = {
 	{13, 28}, {14, 30}, {15, 32}, {0, 0},
 };
 
-static struct clk_hw *ma35d1_clk_fixed(const char *name, int rate)
+static struct clk_hw *ma35d1_clk_fixed(struct device *dev, const char *name,
+				       unsigned long rate)
 {
-	return clk_hw_register_fixed_rate(NULL, name, NULL, 0, rate);
+	return devm_clk_hw_register_fixed_rate(dev, name, NULL, 0, rate);
 }
 
 static struct clk_hw *ma35d1_clk_mux_parent(struct device *dev, const char *name,
@@ -380,9 +381,11 @@ static struct clk_hw *ma35d1_clk_mux_parent(struct device *dev, const char *name
 					    const struct clk_parent_data *pdata,
 					    int num_pdata)
 {
-	return clk_hw_register_mux_parent_data(dev, name, pdata, num_pdata,
-					       CLK_SET_RATE_NO_REPARENT, reg, shift,
-					       width, 0, &ma35d1_lock);
+	return devm_clk_hw_register_mux_parent_data_table(dev, name, pdata,
+							  num_pdata,
+							  CLK_SET_RATE_NO_REPARENT,
+							  reg, shift, width, 0,
+							  NULL, &ma35d1_lock);
 }
 
 static struct clk_hw *ma35d1_clk_mux(struct device *dev, const char *name,
@@ -390,9 +393,11 @@ static struct clk_hw *ma35d1_clk_mux(struct device *dev, const char *name,
 				     const struct clk_parent_data *pdata,
 				     int num_pdata)
 {
-	return clk_hw_register_mux_parent_data(dev, name, pdata, num_pdata,
-					       CLK_SET_RATE_NO_REPARENT, reg, shift,
-					       width, 0, &ma35d1_lock);
+	return devm_clk_hw_register_mux_parent_data_table(dev, name, pdata,
+							  num_pdata,
+							  CLK_SET_RATE_NO_REPARENT,
+							  reg, shift, width, 0,
+							  NULL, &ma35d1_lock);
 }
 
 static struct clk_hw *ma35d1_clk_divider(struct device *dev, const char *name,
@@ -485,22 +490,22 @@ static int ma35d1_clocks_probe(struct platform_device *pdev)
 		return -EINVAL;
 	}
 
-	hws[HXT] = ma35d1_clk_fixed("hxt", 24000000);
+	hws[HXT] = ma35d1_clk_fixed(dev, "hxt", 24000000);
 	hws[HXT_GATE] = ma35d1_clk_gate(dev, "hxt_gate", "hxt",
 					clk_base + REG_CLK_PWRCTL, 0);
-	hws[LXT] = ma35d1_clk_fixed("lxt", 32768);
+	hws[LXT] = ma35d1_clk_fixed(dev, "lxt", 32768);
 	hws[LXT_GATE] = ma35d1_clk_gate(dev, "lxt_gate", "lxt",
 					clk_base + REG_CLK_PWRCTL, 1);
-	hws[HIRC] = ma35d1_clk_fixed("hirc", 12000000);
+	hws[HIRC] = ma35d1_clk_fixed(dev, "hirc", 12000000);
 	hws[HIRC_GATE] = ma35d1_clk_gate(dev, "hirc_gate", "hirc",
 					 clk_base + REG_CLK_PWRCTL, 2);
-	hws[LIRC] = ma35d1_clk_fixed("lirc", 32000);
+	hws[LIRC] = ma35d1_clk_fixed(dev, "lirc", 32000);
 	hws[LIRC_GATE] = ma35d1_clk_gate(dev, "lirc_gate", "lirc",
 					 clk_base + REG_CLK_PWRCTL, 3);
 
 	hws[CAPLL] = ma35d1_reg_clk_pll(dev, CAPLL, pllmode[0], "capll",
 					hws[HXT], clk_base + REG_CLK_PLL0CTL0);
-	hws[SYSPLL] = ma35d1_clk_fixed("syspll", 180000000);
+	hws[SYSPLL] = ma35d1_clk_fixed(dev, "syspll", 180000000);
 	hws[DDRPLL] = ma35d1_reg_clk_pll(dev, DDRPLL, pllmode[1], "ddrpll",
 					hws[HXT], clk_base + REG_CLK_PLL2CTL0);
 	hws[APLL] = ma35d1_reg_clk_pll(dev, APLL, pllmode[2], "apll",
@@ -546,8 +551,8 @@ static int ma35d1_clocks_probe(struct platform_device *pdev)
 	hws[PCLK3_DIV4096] = ma35d1_clk_fixed_factor(dev, "pclk3_div4096", "pclk3", 1, 4096);
 	hws[PCLK4_DIV4096] = ma35d1_clk_fixed_factor(dev, "pclk4_div4096", "pclk4", 1, 4096);
 
-	hws[USBPHY0] = ma35d1_clk_fixed("usbphy0", 480000000);
-	hws[USBPHY1] = ma35d1_clk_fixed("usbphy1", 480000000);
+	hws[USBPHY0] = ma35d1_clk_fixed(dev, "usbphy0", 480000000);
+	hws[USBPHY1] = ma35d1_clk_fixed(dev, "usbphy1", 480000000);
 
 	/* DDR */
 	hws[DDR0_GATE] = ma35d1_clk_gate(dev, "ddr0_gate", "ddrpll",

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

