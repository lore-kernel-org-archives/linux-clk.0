Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199722;
	b=omBSRl4q7cJXKoFHAoOLrfQuxuZYNiqduO+0JCDs/VFcyhRs8U6zHDhazv+AiKwCnZLU
	 jSjivZcCIxxc7O4E/9hFVvPraYubcvMrxIfXfMb+TyO+GTLY3SRQoc7ui6dgk+skGUC23
	 7VjN0SXzSunXZN+9m6dUsCJbQLZfGqDRiCRzd85cWOFN5dZDMY95RFarbo5IabTbSWuEH
	 TRZaKqsDBXJwQAxMGwe0aILldXs3J8g/fJJrYHDjffGa4v1CxbNavB22fxqraUi47cfcZ
	 xmlAB/g3b06nxDdEReJj1CBMb+9j61lXYxDqhtaeiPUFzFTExMivuEVtuzA3MJdSx5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199722;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=XdMHuvF67oYhfYHimE6r6DDOniYAdiTCr1ZxEim649k=;
	b=lHvqvNTz14QKHvVmzAJS9Js/WUwEPKlzg9rp98ur6Zz4OSahLMvh5E4SHZxHvXx+rRxc
	 w5smQMjkcpcAHQFpPzySKdFhMn8l9tgXgtgJkaWHWb5y2rQWcjB5/SLYbJlFrJWI6WEx0
	 10hhLDHQ3361Y4+6n3JpQkSBo6dRDS2jMj5iG7fqtFSAHMqHIoYYnRxydqCM7gbBTpVo2
	 qMeiAEWX6IW/pHwIA+v/tzH5qS/1wzPNF8I3i9vnViwXAT4UB6De38SwuvFdL+ssUtf9I
	 7+iLF1juvpWBSqZPrJ2kg2nO+tBR1PpY0GTmZo5vPi7HrK2RyHZhIZ2gWHns9/N+KKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="baE/YQwm";
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC07606A336;
	Sun, 13 Dec 2026 22:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAC07606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=baE/YQwm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Xd
	MHuvF67oYhfYHimE6r6DDOniYAdiTCr1ZxEim649k=; b=baE/YQwmT0Hq2IyuSd
	9PGv9PpJKr0CZ7Z/j/Zdu1ndyk6svfNs8sLc1bDfToQZhsX51mRSbyHg5LbhhECq
	GF6vwH75HDL0tz4Guc8Bsy8+U0i9IuqHLAfN+hE5NjGJEw4JfWRxhVyN1bZLDWrC
	6bLgYcBHJgoOKiWIgakh1tuSQ=
Received: from localhost (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCX1pBTFx9rvdq6Lg--.39254S2;
	Mon, 14 Dec 2026 06:08:20 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH] clk: skip used clocks before enabling their parents
Date: Mon, 14 Dec 2026 06:08:18 +0800
Message-ID: <20261213220818.13944-1-zy349931@163.com>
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
X-CM-TRANSID:PygvCgCX1pBTFx9rvdq6Lg--.39254S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF1DJFWfXw43tF4fGw15urg_yoW5Wr1fpr
	s7t3yrtr47Xa9a9FnxZ3WUtr1Fqw40gFyrWFn3ua4rZ3W3Jr97Ga1xAa40qFyDWrs2y3ya
	vF1ay3W7CryUJrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piVT5PUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6hR9gmsfF1QvTQAA3U

clk_disable_unused_subtree() enables the parent of every clock with
CLK_OPS_PARENT_ENABLE before it looks at the clock itself.  That wakes up
parents of clocks that are still in use or that are explicitly ignored,
which is not needed: those clocks are not touched at all.

Move the software checks before the parent handling, so that only clocks
that will really be looked at bring their parents up.  Clocks that are
off in hardware are still handled as before.

This matters for platforms whose unused clocks have parents that cannot
be prepared at late_init, such as a DSI PHY PLL that has not been
powered yet.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/clk/clk.c | 43 ++++++++++++++++++++++++++++---------------
 1 file changed, 28 insertions(+), 15 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4d2cc86bf..9c4acee62 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1542,29 +1542,42 @@ static void __init clk_disable_unused_subtree(struct clk_core *core)
 {
 	struct clk_core *child;
 	unsigned long flags;
+	bool parent_on = false;
 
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
+	 * clock that is still in use, or that is explicitly ignored, must
+	 * not wake them up.
 	 */
-	if (clk_core_is_enabled(core)) {
+	if (core->enable_count || (core->flags & CLK_IGNORE_UNUSED)) {
+		clk_enable_unlock(flags);
+		return;
+	}
+
+	clk_enable_unlock(flags);
+
+	if (core->flags & CLK_OPS_PARENT_ENABLE) {
+		if (clk_core_prepare_enable(core->parent))
+			return;
+
+		parent_on = true;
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
@@ -1573,9 +1586,9 @@ static void __init clk_disable_unused_subtree(struct clk_core *core)
 		trace_clk_disable_complete(core);
 	}
 
-unlock_out:
 	clk_enable_unlock(flags);
-	if (core->flags & CLK_OPS_PARENT_ENABLE)
+
+	if (parent_on)
 		clk_core_disable_unprepare(core->parent);
 }
 
-- 
2.56.1

