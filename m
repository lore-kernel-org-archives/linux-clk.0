Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189321;
	b=yfSwLlXVcGXL671BnxevhzGmpWJUdmUq4Y0vpCUGu1mpZJABbms4WW1UeSO8/BIRoh9c
	 7ZITuz+N4PoMEpCFoObQPL92JFxDexaLgF/K3t+CTt8fx9PUdULckriQ6TGAeTfrPlSSx
	 GmgZibTyYGlnUApKD4y+QVTwAqStVk+YT/rOd/mHi+q0x8Efg2lL9OSkNAgz5pOB9o0bD
	 gFNgWGake9jI/rs8mOzaPE/MCGdTtnlfVoXtsoscaS0Yfz4JXRsYn5MfGviAAq9Kd3sDk
	 0GPSCmkvUFOS+sCe/13BFC1vPdq0SUdz7yZqemgM+oli0Ek9AJ+Ro06LhveGeQjiilg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189321;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=6OGwqkvk/Ku1LEv4gFJcDY6w37DGFRZgVLcwSRMZgdQ=;
	b=Z6Sz5VzfvLqQA15np30L6VQyNL95BfzW8ari/k1HDx58SkUtP2EMjqR7zoTTAl19A3PW
	 eAn5XQBLrhB6xPxb0SRsZfvE7UGPb3W38JCwQQAht8Q0KEvWKqlDPOQq4UGDcBD3IFf0y
	 LwKzstj/4+4hVBBOwrYTMm2oHi8+SeOLZ/IIqIn5w13DIqSdaEAQcwuYFiBuxozavf2M7
	 TK/Ij7B/R/56K/q4CxvpscPbO/3IPIunGD2luMlMc+WBQR/KYe+y+f0gzR3LbBLWoYbeR
	 TiiMn7vDx1m3ilKwnDOcY5Grur6BwO4cbnzVfHC9Vp/tnAgYhhArfRWDWHN7VXjVZjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=deKyLn7I;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A8D8606A6A3;
	Sun, 13 Dec 2026 19:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A8D8606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=deKyLn7I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=6O
	Gwqkvk/Ku1LEv4gFJcDY6w37DGFRZgVLcwSRMZgdQ=; b=deKyLn7IML6xCyO2/5
	J79bHtGCW1hwOe5wUFRoHnabb7ik/vZEXI8LT8fLGh6O86PWwOheGnSCN/c3lYZY
	++OpI6meB38FWRtuEklUv+wGw3gFnCFXxGe5C/HejsieyXla7KGASDU554oezr0Q
	B5CCYgU/69EHLy8luhfxaduMU=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDHtjiy7h5rTLPQOg--.36165S2;
	Mon, 14 Dec 2026 03:14:58 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH v2] clk: don't power up the parents of unused, disabled clocks
Date: Mon, 14 Dec 2026 03:14:57 +0800
Message-ID: <20261213191457.29051-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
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
X-CM-TRANSID:_____wDHtjiy7h5rTLPQOg--.36165S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF13Jr4xGw1xXFWfAFWrXwb_yoW5ur15pr
	s7J3yrtF4UWayI9FnIqry7tr1rXw40gFW8XFn3Ca4xXw15Ar97Jr1kAa4jqFyDWrs7Aa4a
	vF1jyFnrCrW8ArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pi5rc3UUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6RNKT2se7rPpuQAA3H

clk_disable_unused_subtree() enables the parent of every clock with
CLK_OPS_PARENT_ENABLE before it looks at the clock itself and disables
the parent again afterwards.  If the parent is a PHY PLL that has not
been initialised yet, the prepare fails and the matching disable warns
about an unbalanced refcount:

  dsi0_phy_pll_out_dsiclk already disabled

The parents are only needed for the gate operation, so check whether the
clock is still enabled first and only bring the parents up when the
clock is actually going to be disabled.  Clocks that the bootloader left
enabled are still turned off; clocks that are already off no longer
force an uninitialised parent on.

If the parent cannot be enabled, the clock's registers are not
reachable; leave the clock alone instead of touching it without a
running parent.

Tested on the Xiaomi Pad 6S Pro (sm8550): no PLL prepare failure and no
"already disabled" warning at boot.

Fixes: a4b3518d146f ("clk: core: support clocks which requires parents enable (part 1)")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/clk/clk.c | 44 ++++++++++++++++++++++++++++++--------------
 1 file changed, 30 insertions(+), 14 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 59e18db96..a884c06bd 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1542,29 +1542,45 @@ static void __init clk_disable_unused_subtree(struct clk_core *core)
 {
 	struct clk_core *child;
 	unsigned long flags;
+	bool enabled;
 
 	lockdep_assert_held(&prepare_lock);
 
 	hlist_for_each_entry(child, &core->children, child_node)
 		clk_disable_unused_subtree(child);
 
-	if (core->flags & CLK_OPS_PARENT_ENABLE)
-		clk_core_prepare_enable(core->parent);
-
 	flags = clk_enable_lock();
 
-	if (core->enable_count)
-		goto unlock_out;
-
-	if (core->flags & CLK_IGNORE_UNUSED)
-		goto unlock_out;
-
 	/*
-	 * some gate clocks have special needs during the disable-unused
-	 * sequence.  call .disable_unused if available, otherwise fall
-	 * back to .disable
+	 * The parents are only needed for the gate operation below, so a
+	 * clock that is unused and already disabled must not wake them up.
 	 */
-	if (clk_core_is_enabled(core)) {
+	enabled = !core->enable_count &&
+		  !(core->flags & CLK_IGNORE_UNUSED) &&
+		  clk_core_is_enabled(core);
+
+	clk_enable_unlock(flags);
+
+	if (!enabled)
+		return;
+
+	if ((core->flags & CLK_OPS_PARENT_ENABLE) &&
+	    clk_core_prepare_enable(core->parent)) {
+		/*
+		 * Without a running parent the clock's registers cannot be
+		 * reached, so leave the clock as it is.
+		 */
+		return;
+	}
+
+	flags = clk_enable_lock();
+
+	if (!core->enable_count && clk_core_is_enabled(core)) {
+		/*
+		 * some gate clocks have special needs during the
+		 * disable-unused sequence.  call .disable_unused if
+		 * available, otherwise fall back to .disable
+		 */
 		trace_clk_disable(core);
 		if (core->ops->disable_unused)
 			core->ops->disable_unused(core->hw);
@@ -1573,8 +1589,8 @@ static void __init clk_disable_unused_subtree(struct clk_core *core)
 		trace_clk_disable_complete(core);
 	}
 
-unlock_out:
 	clk_enable_unlock(flags);
+
 	if (core->flags & CLK_OPS_PARENT_ENABLE)
 		clk_core_disable_unprepare(core->parent);
 }
-- 
2.56.1

