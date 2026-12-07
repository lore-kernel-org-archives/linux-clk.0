Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654522;
	b=YgvnthGl21pkk/OLf5hjVWJjR3sYG0awCTmAUMCebJlDv9vBjUUbVgxqtZdRNEqeEd6a
	 d0Gsmjpf041u31H154aWr6PyUaONYux+gc+R8uqEjBg90N5vPXq8hURrQio2xYGimj/Ro
	 F1962as6IUq/f5IegHLQ2+ankFGDZbHnN7j7337MQ3sgl0hYEIH3Z9fmOlJNSuNiNUR2b
	 l5L2bm5U7SLqBB94KLiCEgA7o7YTIvm0IPIjyLvZwn7s1CTz9YspJ65PhARD3hJn5mWAg
	 gjJ1LpARlQdZa9eiaXkiMZ3pVgAl7LI30G5sJs2mxUSvN1JKdDKHloLy3QoHfLwAThg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654522;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=Mm7r+NRkf81PCJj/5Xv5uekIjzsiQoTe3KnJShKoJPY=;
	b=IAgLVCqimw6IabtePD3aC5QgWUzFzVyMXh1j34dDD3FX6AHIFrW7CwbSjfPl7QSY63us
	 W2tWifTgB04TB1ZGywI4MH9Bnfxb9QUU4Eb9tZSd/yc31MB4WCDc2h/RahXFmfAK8Xlyz
	 UwCjsoVnOwX6H3fE846xwILa4QYGpCzZsscxhJPE7WM5/QAb4GQo26hkFLalBNc4I8R2C
	 /tlKa8b3NFIWcGeYpqGksUA9bnp2beYNm4x4ZvKhxiM/ZUoPbg6aD08rK1UD0+tcy+wXH
	 GsqhEg4eQ4zWCN6twc7IhxzBrgN3AvvAFAd1FxckLVqeaeP42qAFmvamFFvFoXGHlDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82124606A31D
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 14:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82124606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xaYJa-000000007sE-2nOr;
	Mon, 07 Dec 2026 14:41:50 +0000
Date: Mon, 7 Dec 2026 14:41:41 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Rahul Tanwar <rtanwar@maxlinear.com>,
	Yi xin Zhu <yzhu@maxlinear.com>, linux-clk@vger.kernel.org
Subject: [PATCH v2] clk: mxl: Look up the CGU regmap by device node
Message-ID: <5f5e0a86b98ba0100f44e61fc9c950e1578ff6f8.1796650756.git.daniel@makrotopia.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The CGU binding defines "intel,cgu-lgm" as the only compatible of the
clock controller node. syscon_node_to_regmap() creates a regmap only for
nodes which also carry the "syscon" compatible and fails for all others,
with -EPROBE_DEFER since commit b73d5593bfde ("mfd: syscon: Return
-EPROBE_DEFER if the syscon is not found"). The driver hence never
probes with a device tree which follows the binding, and the consumers
of its clocks, the console UART included, never probe either.

Use device_node_to_regmap(), which creates the regmap for the node of
the clock controller itself.

Fixes: 036177310bac ("clk: mxl: Switch from direct readl/writel based IO to regmap based IO")
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
v2: split out of the Lightning Mountain series, no changes
v1: https://lore.kernel.org/all/6bc254adf8f54ce8976f14f24847e4f65a8dabf8.1796234065.git.daniel@makrotopia.org/


 drivers/clk/x86/clk-lgm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/x86/clk-lgm.c b/drivers/clk/x86/clk-lgm.c
index e3cad72431c3d..7d3c59437d963 100644
--- a/drivers/clk/x86/clk-lgm.c
+++ b/drivers/clk/x86/clk-lgm.c
@@ -434,7 +434,7 @@ static int lgm_cgu_probe(struct platform_device *pdev)
 
 	ctx->clk_data.num = CLK_NR_CLKS;
 
-	ctx->membase = syscon_node_to_regmap(np);
+	ctx->membase = device_node_to_regmap(np);
 	if (IS_ERR(ctx->membase)) {
 		dev_err(dev, "Failed to get clk CGU iomem\n");
 		return PTR_ERR(ctx->membase);

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.1
