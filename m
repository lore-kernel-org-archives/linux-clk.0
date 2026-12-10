Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908109;
	b=K00wQCaASAWxsMgjeODCZzLHu3LCI+L/6M/aqBiEvEmOGZlRpZZwQRtDFN4IwKVuVu48
	 Oa2Tit34aTZsE9lx+aDZnSPAKFIoKN1nhwb/1yite6O7kfcCQAOeWc2gfksKUHlnJT4lH
	 iDt27FOXG+EWbdyG1ZokImR8Tgo2h+hRpXEbgQdas4EUcVVh4jSvc1T5KlUXjSCwVKHFF
	 10QCz2xfw4bvLnuA3tFRA0oDi0OF1QR9lvtHLAPHYWCGxuq9vEoXci49cYHzrCY/8yo0w
	 k91XYDM5shHi0GEuiy0mhSICuZWdfxhdWy302JpZCDMysNu4gdKUL5q9IUtgznlEB7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908109;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=oVgsVTZ4nLUvzg2aZCj1grq67aw3hi5Cf6rGfTlgkeU=;
	b=ToP05p4fKwszCupKwQpnbovi2j6MReDlBjUxZ0Z2Gu46FPLtuXCe3bdB394/6eSOAF0y
	 c9OefWDBYVPCPcHsxpWp9BS2PAMU/KaUISDJn978mAI7DV1TWD+YgOgU0oGALZmFb1glT
	 LGUozkUfueK+NdCPHNo0mNvislkD9ivEKW8m7JhJqKpS8H1nh+d/nNftNw82GYTXlKagJ
	 2uJFAy+fsf4hJnaQTCz7IcnXGBxe6GJBQ2yHH/31ZdL9MXj9cV4OWsM6Q21AJhH+YCmyG
	 X6ogZkLKJyEjGkCGkEc0WvFafUO19pkR/DSAI6KZEsAZekuV6+Pssqh3Hk4Uga+alNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Yd1VNORr;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFE6606A33A
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 13:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DFE6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Yd1VNORr
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 707723592;
	Thu, 10 Dec 2026 21:08:23 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: ryan_chen@aspeedtech.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	joel@jms.id.au,
	andrew@codeconstruct.com.au
Cc: billy_tsai@aspeedtech.com,
	linux-clk@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	masneyb@kernel.org
Subject: [PATCH v2 2/2] clk: aspeed: Manage AST2700 gate and divider clocks
Date: Thu, 10 Dec 2026 21:08:20 +0800
Message-ID: <20261210130820.210112-3-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210130820.210112-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210130820.210112-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa26011b92b03a1kunm81d65da99477b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGRgaVk0ZGB5PSRhJTEkfQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Yd1VNORrUJDEdrwCaOCHkCeogG6qIlUe9iXmFyhQzhkiEsYZm+tqc2FXYZ+rEFCut1XPycUn0jE672TqPb70vorOC9SJ1Tj7YmUz2DjdeVM+DXDqmQTMdKyFRqmMB9bwYBtDcT2/bV48OtkotYyhmP7a5HmeqqU7oe6RZ33Fhfg=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=oVgsVTZ4nLUvzg2aZCj1grq67aw3hi5Cf6rGfTlgkeU=;
	h=date:mime-version:subject:message-id:from;

The AST2700 driver registers the custom gates and table dividers without
arranging cleanup. They can outlive the register mapping and lock that
they use on probe failure or unbind.

Use managed registration for both clock types and allocate the gate
alongside its registration.

This issue was found by our static analysis tool under development.

Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/clk/aspeed/clk-ast2700.c | 30 +++++++++++++-----------------
 1 file changed, 13 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/aspeed/clk-ast2700.c b/drivers/clk/aspeed/clk-ast2700.c
index 62f490d9e188..963cc271ebd8 100644
--- a/drivers/clk/aspeed/clk-ast2700.c
+++ b/drivers/clk/aspeed/clk-ast2700.c
@@ -826,10 +826,9 @@ static struct clk_hw *ast2700_clk_hw_register_gate(struct device *dev, const cha
 {
 	struct clk_init_data init = {};
 	struct clk_gate *gate;
-	struct clk_hw *hw;
-	int ret = -EINVAL;
+	int ret;
 
-	gate = kzalloc_obj(*gate);
+	gate = devm_kzalloc_obj(dev, *gate);
 	if (!gate)
 		return ERR_PTR(-ENOMEM);
 
@@ -847,14 +846,11 @@ static struct clk_hw *ast2700_clk_hw_register_gate(struct device *dev, const cha
 	gate->lock = lock;
 	gate->hw.init = &init;
 
-	hw = &gate->hw;
-	ret = clk_hw_register(dev, hw);
-	if (ret) {
-		kfree(gate);
-		hw = ERR_PTR(ret);
-	}
+	ret = devm_clk_hw_register(dev, &gate->hw);
+	if (ret)
+		return ERR_PTR(ret);
 
-	return hw;
+	return &gate->hw;
 }
 
 static void ast2700_soc1_configure_i3c_clk(struct ast2700_clk_ctrl *clk_ctrl)
@@ -994,13 +990,13 @@ static int ast2700_soc_clk_probe(struct platform_device *pdev)
 
 			reg = clk_ctrl->base + divider->reg;
 			phw = hws[divider->parent_id];
-			hws[id] = clk_hw_register_divider_table_parent_hw(dev, clk->name,
-									  phw,
-									  0, reg,
-									  divider->bit_shift,
-									  divider->bit_width, 0,
-									  divider->div_table,
-									  &clk_ctrl->lock);
+			hws[id] = devm_clk_hw_register_divider_table_parent_hw(dev, clk->name, phw,
+									       0, reg,
+									       divider->bit_shift,
+									       divider->bit_width,
+									       0,
+									       divider->div_table,
+									       &clk_ctrl->lock);
 		} else if (clk->type == CLK_GATE_ASPEED) {
 			const struct ast2700_clk_gate_data *gate = &clk->data.gate;
 
