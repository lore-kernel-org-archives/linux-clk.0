Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969672;
	b=S9Es9PYBz3cEN2oWfqsOxXlHYGbceaPEmbfaL52TerEHttCe/3jpBh394FL/cGdPcHZE
	 NdQyMNjnXlP+JwFqzd2dlX1wsTiObC0YtD2puTP7E3InmWo9hSwmN0od5qgpRwTcRyizS
	 MOX44HcbcORiZyrGmS4y7tSHlC4nUt7ju5Wpq/HbWqwYyXGOhcPFHvmS1oOmRdC6BTMlP
	 0W6QLzXeAvQvWZfFDITFF24fDxV4yF/GDKXKlIhgFb589SGvGHiGERsgflaKSXiqR/c0L
	 fyjvCpUJy07XOZ/HD8br3FYnh2cOGoVnQGOlRVNpwoncoDGQ7HnR2S+F7Bbk7KgHc8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969672;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=WIcpIgyZp8q/3pISi/a97OguTvmPjO2A5hH0pvSwdJI=;
	b=RT2WVI6bJ8ftWR+fZL27kdh+QZQ/UMQJHZmc2vnM4iWDiBXrP6f94FR0xjOHYBLpjY/e
	 uHpruEPtIirAYeQluKMDZcqozq9Q21NqwajSvJUquXaSY/15JN3Ulh9fwyZ7+4/+wr4c1
	 PTeoOq24LaV8DjfUH7MaMfn+Odjdec5EihwHxd87gRrld4YR45MJMddAQIoQ7rPOGrWPy
	 3y/tIjPQXrViy9+YSGdJKVizL+0fYMkn1l0I5si7mpNtzTQQo46A+E+PQjPD5HQeve+OK
	 +b9SJOv58zRlfAKeBBEaq/Ky/1WMTx2C+8FPXBocPPRETYOavaoxCJpNdgq+Isrfa5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Z5QEH7fn;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D66606A31C
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 16:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28D66606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Z5QEH7fn
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56645604f;
	Mon, 30 Nov 2026 00:27:47 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	sugaya.taichi@socionext.com,
	orito.takao@socionext.com
Cc: linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] clk: milbeaut: Register M10V clocks on the early controller mapping
Date: Mon, 30 Nov 2026 00:27:46 +0800
Message-ID: <20261130-7242f82796-u11-0@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa228224fe403a1kunm4b9254aa4a2bae
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGkxMVktCTU8ZTR0YSUMdTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Z5QEH7fnFcWUsN/MMQlWvR/peVb6suPwuvrqNcITltaSSN4AKpNmVOQffAj3KPplrUs2nLqJE/EnnbX+aSHawb+G2YwxJDyjpjiw6ACkrx0sa9PfhBDXETBJfwGhiNc43ARKbJ2ZL7vaowrlV8yfqEIUvS+cgJqgRcjtqNX1wfM=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=WIcpIgyZp8q/3pISi/a97OguTvmPjO2A5hH0pvSwdJI=;
	h=date:mime-version:subject:message-id:from;

The M10V muxes and dividers use a platform-managed mapping, but are
published on the permanent timer clock provider. Unbinding the platform
driver unmaps registers that the clock operations still access.

Register all clocks from the existing early controller initializer. They
use the same register block and only require the parent clock name. The
provider and the mapping then share the lifetime of the timer clock.

This issue was found by our static analysis tool under development.

Fixes: 6a6ba5b55a72 ("clock: milbeaut: Add Milbeaut M10V clock controller")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/clk/clk-milbeaut.c | 81 +++++++++++---------------------------
 1 file changed, 22 insertions(+), 59 deletions(-)

diff --git a/drivers/clk/clk-milbeaut.c b/drivers/clk/clk-milbeaut.c
index 29c1e5f68c7a..0f0fb3b7ae87 100644
--- a/drivers/clk/clk-milbeaut.c
+++ b/drivers/clk/clk-milbeaut.c
@@ -9,7 +9,6 @@
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/of_address.h>
-#include <linux/platform_device.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
 
@@ -62,8 +61,6 @@
 
 #define to_m10v_div(_hw)        container_of(_hw, struct m10v_clk_divider, hw)
 
-static struct clk_hw_onecell_data *m10v_clk_data;
-
 static DEFINE_SPINLOCK(m10v_crglock);
 
 struct m10v_clk_div_factors {
@@ -558,56 +555,9 @@ static void m10v_reg_mux_pre(const struct m10v_clk_mux_factors *factors,
 		clk_data->hws[factors->onecell_idx] = hw;
 }
 
-static int m10v_clk_probe(struct platform_device *pdev)
-{
-	int id;
-	struct device *dev = &pdev->dev;
-	struct device_node *np = dev->of_node;
-	void __iomem *base;
-	const char *parent_name;
-
-	base = devm_platform_get_and_ioremap_resource(pdev, 0, NULL);
-	if (IS_ERR(base))
-		return PTR_ERR(base);
-
-	parent_name = of_clk_get_parent_name(np, 0);
-
-	for (id = 0; id < ARRAY_SIZE(m10v_div_factor_data); ++id)
-		m10v_reg_div_pre(&m10v_div_factor_data[id],
-				 m10v_clk_data, base);
-
-	for (id = 0; id < ARRAY_SIZE(m10v_div_fixed_data); ++id)
-		m10v_reg_fixed_pre(&m10v_div_fixed_data[id],
-				   m10v_clk_data, parent_name);
-
-	for (id = 0; id < ARRAY_SIZE(m10v_mux_factor_data); ++id)
-		m10v_reg_mux_pre(&m10v_mux_factor_data[id],
-				 m10v_clk_data, base);
-
-	for (id = 0; id < M10V_NUM_CLKS; id++) {
-		if (IS_ERR(m10v_clk_data->hws[id]))
-			return PTR_ERR(m10v_clk_data->hws[id]);
-	}
-
-	return 0;
-}
-
-static const struct of_device_id m10v_clk_dt_ids[] = {
-	{ .compatible = "socionext,milbeaut-m10v-ccu", },
-	{ }
-};
-
-static struct platform_driver m10v_clk_driver = {
-	.probe  = m10v_clk_probe,
-	.driver = {
-		.name = "m10v-ccu",
-		.of_match_table = m10v_clk_dt_ids,
-	},
-};
-builtin_platform_driver(m10v_clk_driver);
-
 static void __init m10v_cc_init(struct device_node *np)
 {
+	struct clk_hw_onecell_data *m10v_clk_data;
 	int id;
 	void __iomem *base;
 	const char *parent_name;
@@ -632,13 +582,6 @@ static void __init m10v_cc_init(struct device_node *np)
 		return;
 	}
 
-	/*
-	 * This way all clocks fetched before the platform device probes,
-	 * except those we assign here for early use, will be deferred.
-	 */
-	for (id = 0; id < M10V_NUM_CLKS; id++)
-		m10v_clk_data->hws[id] = ERR_PTR(-EPROBE_DEFER);
-
 	/*
 	 * PLLs are set by bootloader so this driver registers them as the
 	 * fixed factor.
@@ -654,6 +597,26 @@ static void __init m10v_cc_init(struct device_node *np)
 					base + CLKSEL(1), 0, 3, 0, rclk_table,
 					&m10v_crglock, NULL);
 	m10v_clk_data->hws[M10V_RCLK_ID] = hw;
+
+	for (id = 0; id < ARRAY_SIZE(m10v_div_factor_data); ++id)
+		m10v_reg_div_pre(&m10v_div_factor_data[id],
+				 m10v_clk_data, base);
+
+	for (id = 0; id < ARRAY_SIZE(m10v_div_fixed_data); ++id)
+		m10v_reg_fixed_pre(&m10v_div_fixed_data[id],
+				   m10v_clk_data, parent_name);
+
+	for (id = 0; id < ARRAY_SIZE(m10v_mux_factor_data); ++id)
+		m10v_reg_mux_pre(&m10v_mux_factor_data[id],
+				 m10v_clk_data, base);
+
+	for (id = 0; id < M10V_NUM_CLKS; id++) {
+		if (IS_ERR(m10v_clk_data->hws[id]))
+			pr_err("%pOF: failed to register clock %d: %pe\n",
+			       np, id, m10v_clk_data->hws[id]);
+	}
+
 	of_clk_add_hw_provider(np, of_clk_hw_onecell_get, m10v_clk_data);
 }
-CLK_OF_DECLARE_DRIVER(m10v_cc, "socionext,milbeaut-m10v-ccu", m10v_cc_init);
+
+CLK_OF_DECLARE(m10v_cc, "socionext,milbeaut-m10v-ccu", m10v_cc_init);

base-commit: d8f05ec001e838cdb94fc14efa7c411e676f9ab9
-- 
2.43.0

