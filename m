Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797242635;
	b=gAchyOtl0s/Tam3NKmbMlUvdIOvW/rgUnMP7LiL456I6exOaG7GAtrmz+/SEJ03WenPy
	 cnPu6/UZk953amHQFkowQVq3rY97XKYW+mn4tc/60qCsKDmBgBsEeFEMyC+/wl+EqENFK
	 xkh4eVdJFGWNWM5SQ7LbKlJAy7cYCy4zSlrDOeJvlj1E86r+IU9LBh6ojFcSr6UPuWYep
	 cFHBtC86HZbUU4AwEXEjIiKRtNu4Ho3jk/a5cZqznrW/n599uwa+C9fnMPlSDtHnyZQBn
	 nNnZgqxBp0fCH3o1LWNXTP2+ze60fv18w+2JIFTl1MJj6rj4XRryij7rEEMB6iNR1/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242635;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2R4LfFxxKGV44yz+ogu0aQ05ZDOK9bLJD5uX2SFkNAk=;
	b=18392O6X5CMpVdZF7GpIwV21t2M6PnVSI/WJsr1KEQFjaRSxrl8xvO0n/GcE7XebsINM
	 1WnppS7gyGKZMcyRKHRBdtEQvfZJX0Z1YicqgGKfTzaF37/ECj97r5O58u17vEIwQdf+h
	 o3dh7pmdAgUP0Rxj7RMlJFqHy0H4epS3c5SyOXXE468W3k3xcjY+ZOUAQs8zmOgTYmvKL
	 9WxdGhERPlVpGlNjMdBWzEheHOWnrwwDGaOB8YlmkrBGoeZhoVlLn62MaQC3PBCLL10nD
	 OpsO1LZ7hzT+RI+/VhZPudJ0ZjBNzHHjdquL3Yp7AsWSyX9PmznCzL1/VHzcpbOgnzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kz96thjD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CBC606A32C
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 10:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kz96thjD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797242634;
	b=NNpLH62JmTTp44EnbtU4SpZggsbeV0/hj9TgmRznZKmOA6f80R2TlzA22KedbRjOCxtN
	 Pj/YJIyEQ9YOAQX/fJCCrq2/sN4q2Ga4jwsha3UBnnV0EnFQquQlpFj5+eIllVGZKSaE6
	 nh7dacviAXFl5Y5U/3W/WzZUWlYl21VhCpQupHeJLBm5cqpVXOg0wG2qT8Qc4p6KUmwoB
	 uDk16jwW3SQ8n29QBqCy5DyyRUPu93z18a9T8bTauVbhXSgZWmvCK2ZJuXdfnkhQbkicR
	 j2j9LeGQwi92p/1IrapPrEWUJ4aFDsIS5fnFCs509pfqSRCxEAx097l2HoMoBK4ob3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797242634;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2R4LfFxxKGV44yz+ogu0aQ05ZDOK9bLJD5uX2SFkNAk=;
	b=3Mt7pSS9U4DyFa9Lnq7taYt0SuosLT5Jq5R/0WOv9tm9vBLzvkOyuv8u+LiKXBQRaqsX
	 OSb7EBWwi5MJSjw0Vf8h/gb1M8YaSMYueOo+8ducwO9cp3Nf56rAndJcYdDHsQWU0XMfX
	 0xMKTQGeWvX2way2rsd/4sAu7COLg1zjyUbEG5zWH5SKbZuNJXJWNBxphl6EE1b8Am5aP
	 V2+nxtm3zUNH6ikFYAkJcH+8wpeTaTSWVeOTz7HlYjY7MuKtZmDxRJ/e18IFOzK8RDWjE
	 wHLUQscKRXfxNm8nZx1gZgMGXGMhCEW6DJ1Gl8sSxpt3tPpl7NXGsNRh8S9GzU08YAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A8D0B1F01566;
	Mon, 14 Dec 2026 10:03:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242634;
	bh=2R4LfFxxKGV44yz+ogu0aQ05ZDOK9bLJD5uX2SFkNAk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kz96thjD9QNSde3Rf5KbgqO10WWq0tGUwCuJMKoZ9GqOLguW43f6ZZ+gBhksid6rf
	 mQE5aEV9FnWK1+BItm9Jd5DuSCKXFOSxA8bKXiWbT76c7FBqQw6xUKawAQ87bTpYlF
	 8CHB5rsnVkAjeCErce8lVQzEldtbD88HMrV/Bfdi9q9QbTxOtMiCB0wZYZZieAg5aY
	 knmLlXI8/j42nbVPLrB0mWee8iSMzQ5PEPpUPLHxFAaj+ycvJf8DqSYXEU4ewjtQNd
	 lapcFUXTHERgRWyWZVp8DbjV3N8dWvtNjve8j8FK5nh8U3l0inczh0iTG+4tktBDlz
	 4/LSh6WU/DtFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 34C4753AE7;
	Mon, 14 Dec 2026 10:03:53 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 18:03:51 +0800
Subject: [PATCH v3 2/2] clk: qcom: clk-rcg2: quiet the init-time
 force-enable timeout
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
Message-Id: <20261214-b4-rcg-v3-v3-2-0266a86b4df6@163.com>
References: <20261214-b4-rcg-v3-v3-0-0266a86b4df6@163.com>
In-Reply-To: <20261214-b4-rcg-v3-v3-0-0266a86b4df6@163.com>
To: sboyd@kernel.org, andersson@kernel.org
Cc: linux-clk@vger.kernel.org, Yong Zhang <zy349931@163.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797242631; l=3454;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=+MpI2gLnI0E03o5l7hecdc0MamEeWh4ScsaoXLhMZwE=;
 b=7nKrowa22TDLntW9blvHK9johyYLXAxNVKNw7A0ROlctGfenJ4fkJ28UeiCUcQZCqP1Z6eyW0
 Vg7ImRi+SLYCXgFkhlSTiUn2c3tYv7yqQd+jHFOg5NBotsOlWWxecd1
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com
Content-Transfer-Encoding: 7bit

From: Yong Zhang <zy349931@163.com>

clk_rcg2_shared_init() parks a shared RCG on the always-on safe source.
The force-enable is set before the RCG is switched away from its previous
parent, so if that parent is not running at registration, the force-enable
times out and logs "RCG did not turn on" even though parking succeeds.

Only the init path is expected to hit this; runtime enable/disable and
rate changes keep the error.  Pass a quiet flag to the force-enable
helper and log the init timeout at debug level.

Fixes: 01a0a6cc8cfd ("clk: qcom: Park shared RCGs upon registration")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/clk/qcom/clk-rcg2.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/clk/qcom/clk-rcg2.c b/drivers/clk/qcom/clk-rcg2.c
index c44c51d86..d0231bdb9 100644
--- a/drivers/clk/qcom/clk-rcg2.c
+++ b/drivers/clk/qcom/clk-rcg2.c
@@ -1319,7 +1319,7 @@ const struct clk_ops clk_gfx3d_ops = {
 };
 EXPORT_SYMBOL_GPL(clk_gfx3d_ops);
 
-static int clk_rcg2_set_force_enable(struct clk_hw *hw)
+static int clk_rcg2_set_force_enable(struct clk_hw *hw, bool quiet)
 {
 	struct clk_rcg2 *rcg = to_clk_rcg2(hw);
 	const char *name = clk_hw_get_name(hw);
@@ -1341,7 +1341,10 @@ static int clk_rcg2_set_force_enable(struct clk_hw *hw)
 		udelay(1);
 	}
 
-	pr_err("%s: RCG did not turn on\n", name);
+	if (quiet)
+		pr_debug("%s: RCG did not turn on at init\n", name);
+	else
+		pr_err("%s: RCG did not turn on\n", name);
 	return -ETIMEDOUT;
 }
 
@@ -1359,7 +1362,7 @@ clk_rcg2_shared_force_enable_clear(struct clk_hw *hw, const struct freq_tbl *f)
 	struct clk_rcg2 *rcg = to_clk_rcg2(hw);
 	int ret;
 
-	ret = clk_rcg2_set_force_enable(hw);
+	ret = clk_rcg2_set_force_enable(hw, false);
 	if (ret)
 		return ret;
 
@@ -1434,7 +1437,7 @@ static int clk_rcg2_shared_enable(struct clk_hw *hw)
 	 * Set the update bit because required configuration has already
 	 * been written in clk_rcg2_shared_set_rate()
 	 */
-	ret = clk_rcg2_set_force_enable(hw);
+	ret = clk_rcg2_set_force_enable(hw, false);
 	if (ret)
 		return ret;
 
@@ -1450,7 +1453,7 @@ static int clk_rcg2_shared_enable(struct clk_hw *hw)
 	return clk_rcg2_clear_force_enable(hw);
 }
 
-static void clk_rcg2_shared_disable(struct clk_hw *hw)
+static void clk_rcg2_shared_disable_common(struct clk_hw *hw, bool quiet)
 {
 	struct clk_rcg2 *rcg = to_clk_rcg2(hw);
 
@@ -1468,7 +1471,7 @@ static void clk_rcg2_shared_disable(struct clk_hw *hw)
 	 * the safe source is always on while application processor subsystem
 	 * is online. Therefore, the RCG can safely switch its parent.
 	 */
-	clk_rcg2_set_force_enable(hw);
+	clk_rcg2_set_force_enable(hw, quiet);
 
 	regmap_write(rcg->clkr.regmap, rcg->cmd_rcgr + CFG_REG,
 		     rcg->safe_src_index << CFG_SRC_SEL_SHIFT);
@@ -1516,6 +1519,11 @@ clk_rcg2_shared_recalc_rate(struct clk_hw *hw, unsigned long parent_rate)
 	return clk_rcg2_recalc_rate(hw, parent_rate);
 }
 
+static void clk_rcg2_shared_disable(struct clk_hw *hw)
+{
+	clk_rcg2_shared_disable_common(hw, false);
+}
+
 static int clk_rcg2_shared_init(struct clk_hw *hw)
 {
 	/*
@@ -1542,7 +1550,7 @@ static int clk_rcg2_shared_init(struct clk_hw *hw)
 	 * can never get stuck on or off. This ensures the GDSC can't get
 	 * wedged.
 	 */
-	clk_rcg2_shared_disable(hw);
+	clk_rcg2_shared_disable_common(hw, true);
 
 	return 0;
 }

-- 
2.56.1


