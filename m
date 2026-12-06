Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796521363;
	b=HhNlfWkpDjXW1/yo2dXZKPjfUn2o0lYMNpOfGQmN8Oq4tbwuCLSktj/uWCr77pKsdwTL
	 FoDD0PfAKdlZZa3hBTx2iUXpGrNy2xWhs/Y8ILfSwzSlV3oKqXzrEQl1iPl5xm/z7NxvJ
	 7y5n8H1kPQDbnyJ4IR1w8Y4YV25QsJHcMSdvbZJ6udhL81b0v0YgQ2QPwB6utmXuMxNVZ
	 JByAgP6cYPlh8HddpNw8sCgdUba+PWwQ8GryUXDMrsc09MQorm8L7bfGNFYVCRmg9R92l
	 ibOBa5H52jbr5zfS+KYkh5Aos9OD1JNgsUwLBP+Yrw7UKF0nWf1GFypvJof09lUV7hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796521363;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=afWkyjsL3ixNr55Ezqjd/bxLHAnokP4ozXpQYL47dfc=;
	b=ymH9Ceqkw4wP9MRinpUIvN8jE1IIEn+aGaQo7uQkxLjcjNTImMvyHluVfj3vCCareKWm
	 mBVn27j8uGF5/CZgglehQ7HG7/smZ2Pn9LLvwW/s2fpAaAh/tqLptwu/o7F1Eqd6Ruv8w
	 /U7/3RDGmvsQDJmxh/nHkSopiu0tIPAHZDeb4dsdSZaVYA9TvhZ5BhTJDawKcKJ/lUaVq
	 aLg0ifzCBLa3+g3/pVNsToez7WUlFkDKooBnt/FzdvJ0Ln17MQDpdtrf4oUhiNiR3bIHq
	 9sGjLhisIGajYeU8n3zZibZdHL33Kotj7zHVj8BoK1ag89mwU4K45ZalPdbvRBFhv/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=fbf3wUvW;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B208C606A321;
	Sun,  6 Dec 2026 01:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B208C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=fbf3wUvW
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fdb36f3e;
	Sun, 6 Dec 2026 09:42:38 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	andriy.shevchenko@linux.intel.com,
	lee@kernel.org,
	mika.westerberg@linux.intel.com,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH] mfd: intel-lpss: Fix potential clock provider leaks
Date: Sun,  6 Dec 2026 09:42:38 +0800
Message-Id: <20261206014238.3413239-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa24904759603a2kunm2fb0104798abf
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSE9LVkIfGk8fQk8ZHRgaT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=fbf3wUvWwXl5pQqY3SohUmt8n4QoDmyH/DTCmWxNYUUj8lNOvgX1+WYCzOZQRe4/FaPSlY+Oz4gjubg5l9aW6AOZFWI7uTBRWRPXofM6TvWtvRg2gg24pOWql1zQAbc4/TjwKRFbWXgieOhNVdAVF288ozXRWcJa90fsz2r9Ytw=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=afWkyjsL3ixNr55Ezqjd/bxLHAnokP4ozXpQYL47dfc=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Clock cleanup walks the parent chain with clk_unregister(), which
does not free the separately allocated providers. It also misses the
enable gate when divider registration fails before updating the chain
head.

Track each successful registration and use its matching destructor in
reverse order. Export the fractional-divider destructor for modular
LPSS users.

This issue was found by our static analysis tool under development.

Fixes: 4b45efe85263 ("mfd: Add support for Intel Sunrisepoint LPSS devices")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/clk/clk-fractional-divider.c |  1 +
 drivers/mfd/intel-lpss.c             | 29 ++++++++++++++++++----------
 2 files changed, 20 insertions(+), 10 deletions(-)

diff --git a/drivers/clk/clk-fractional-divider.c b/drivers/clk/clk-fractional-divider.c
index 1c5fdcb..eea7ca7 100644
--- a/drivers/clk/clk-fractional-divider.c
+++ b/drivers/clk/clk-fractional-divider.c
@@ -330,3 +330,4 @@ void clk_hw_unregister_fractional_divider(struct clk_hw *hw)
 	clk_hw_unregister(hw);
 	kfree(fd);
 }
+EXPORT_SYMBOL_GPL(clk_hw_unregister_fractional_divider);
diff --git a/drivers/mfd/intel-lpss.c b/drivers/mfd/intel-lpss.c
index 63d6694..d4edb14 100644
--- a/drivers/mfd/intel-lpss.c
+++ b/drivers/mfd/intel-lpss.c
@@ -81,6 +81,10 @@ struct intel_lpss {
 	const struct intel_lpss_platform_info *info;
 	enum intel_lpss_dev_type type;
 	struct clk *clk;
+	struct clk *clk_root;
+	struct clk *clk_enable;
+	struct clk *clk_divider;
+	struct clk *clk_update;
 	struct clk_lookup *clock;
 	struct mfd_cell *cell;
 	struct device *dev;
@@ -283,15 +287,16 @@ static void intel_lpss_init_dev(const struct intel_lpss *lpss)
 		writel(value, lpss->priv + LPSS_PRIV_SSP_REG);
 }
 
-static void intel_lpss_unregister_clock_tree(struct clk *clk)
+static void intel_lpss_unregister_clock_tree(struct intel_lpss *lpss)
 {
-	struct clk *parent;
-
-	while (clk) {
-		parent = clk_get_parent(clk);
-		clk_unregister(clk);
-		clk = parent;
-	}
+	if (lpss->clk_update)
+		clk_unregister_gate(lpss->clk_update);
+	if (lpss->clk_divider)
+		clk_hw_unregister_fractional_divider(__clk_get_hw(lpss->clk_divider));
+	if (lpss->clk_enable)
+		clk_unregister_gate(lpss->clk_enable);
+	if (lpss->clk_root)
+		clk_unregister_fixed_rate(lpss->clk_root);
 }
 
 static int intel_lpss_register_clock_divider(struct intel_lpss *lpss,
@@ -307,6 +312,7 @@ static int intel_lpss_register_clock_divider(struct intel_lpss *lpss,
 				lpss->priv, 0, 0, NULL);
 	if (IS_ERR(tmp))
 		return PTR_ERR(tmp);
+	lpss->clk_enable = tmp;
 
 	snprintf(name, sizeof(name), "%s-div", devname);
 	tmp = clk_register_fractional_divider(NULL, name, __clk_get_name(tmp),
@@ -316,6 +322,7 @@ static int intel_lpss_register_clock_divider(struct intel_lpss *lpss,
 	if (IS_ERR(tmp))
 		return PTR_ERR(tmp);
 	*clk = tmp;
+	lpss->clk_divider = tmp;
 
 	if (lpss->info->quirks & QUIRK_CLOCK_DIVIDER_UNITY) {
 		ret = clk_set_rate(tmp, lpss->info->clk_rate);
@@ -329,6 +336,7 @@ static int intel_lpss_register_clock_divider(struct intel_lpss *lpss,
 	if (IS_ERR(tmp))
 		return PTR_ERR(tmp);
 	*clk = tmp;
+	lpss->clk_update = tmp;
 
 	return 0;
 }
@@ -348,6 +356,7 @@ static int intel_lpss_register_clock(struct intel_lpss *lpss)
 				      lpss->info->clk_rate);
 	if (IS_ERR(clk))
 		return PTR_ERR(clk);
+	lpss->clk_root = clk;
 
 	snprintf(devname, sizeof(devname), "%s.%d", cell->name, lpss->devid);
 
@@ -373,7 +382,7 @@ static int intel_lpss_register_clock(struct intel_lpss *lpss)
 	return 0;
 
 err_clk_register:
-	intel_lpss_unregister_clock_tree(clk);
+	intel_lpss_unregister_clock_tree(lpss);
 
 	return ret;
 }
@@ -384,7 +393,7 @@ static void intel_lpss_unregister_clock(struct intel_lpss *lpss)
 		return;
 
 	clkdev_drop(lpss->clock);
-	intel_lpss_unregister_clock_tree(lpss->clk);
+	intel_lpss_unregister_clock_tree(lpss);
 }
 
 int intel_lpss_probe(struct device *dev,

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
-- 
2.53.0

