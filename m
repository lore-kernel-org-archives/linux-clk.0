Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201243;
	b=peDkDC+C3tzAxK7z793IBn0md4Rx3tqGclTCC0VgfIccm6zUX3cAn0G/9mWO3I/o3qEA
	 XgP7RXXIA2jVTNNUrsAT6B9PuOSVIhjRhURMp9mzUtBLoJI1RDy/4XOBHWD7nGGvFl4eF
	 KUQZtr+Dz+FkGWfYjm31hhTDCyDybbWcWCI3ELxPU+q+vCe4k329+k3YcFaWus3/nH6Vd
	 z9XQ7amOWQ2SQkee7w/8eUsi2e46JUmLiZQZC1GIVBU334hFDgQpOJ08ZtsuiaTlBb2O+
	 6CF3l5zJS69PIPwZfEIzFUYqCKE2qs970cacUlHh0nNESqC1YsXJziAFT43vr3ZKW+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201243;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=OOzlUET5DPsiloNJaXcwBSPVaJ76B5L7Ins+O5WbrHE=;
	b=DwuuY7MyQBn81RD8xLot7DfkhLU/yAvxM16L8d5S7EiV8RdpV0pXDuhFBoGd4B7iu2Nu
	 Ck0Q+pzvXL9Tm5z39usOiPLgSwC59iPU0ZJluy5Ab+emkbp1ODmjUi3/UCirYOb8qeR7K
	 ASb6a2aP4IgEsIUBNJVZAbsTn9N1XJuwoOv8RgMcjqsty/FgH6btV/fbFr6hG0YyPe4Pa
	 hUsS9zb1wiyVUnrjD8izhL7fAod7hyXPhlk5OVWbaTrEbWxbZmkUg/2B1peBche+iwbZ3
	 +N7zQgOi3c1u6qDQ8GvcG2w2oPRqcXqtrWI8rpd068qL4wTsfjIYkNFAx2lBqAA73oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W279gVNG;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAAB606A31D;
	Sun, 13 Dec 2026 22:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BAAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W279gVNG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=OO
	zlUET5DPsiloNJaXcwBSPVaJ76B5L7Ins+O5WbrHE=; b=W279gVNGOjujgUk13h
	3fhAxU7phf0G5BL9JCU5msg86Syfr7prAvhpDLpfYt82Gy1JPpPyuvykVeTcWdkB
	7HYOqGxQdOsM+YbA7LHbsre+FGSXubpwLR2ljyov6kCDrXrQIZsN74z8tKQK8PZs
	q5q9dPSk5TRfrXmEBLNP2vLcU=
Received: from localhost (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgBn7+Y_HR9rIXnAKQ--.26946S2;
	Mon, 14 Dec 2026 06:33:36 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH v2] clk: skip used clocks before enabling their parents
Date: Mon, 14 Dec 2026 06:33:34 +0800
Message-ID: <20261213223335.10918-1-zy349931@163.com>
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
X-CM-TRANSID:PCgvCgBn7+Y_HR9rIXnAKQ--.26946S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF1fAr1rXF17ZFyxWFW7urg_yoW5ZF43pr
	s7trWrtr4UXFWS9FnxZ3WUtr1Fqw40gFy8WF93ua4rZw13JryxGw4xAa4jqFyDXrs2y34a
	qF1DtFnrCryUJFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pixwI3UUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6QD5-msfHUDcIAAA37

clk_disable_unused_subtree() enables the parent of every clock with
CLK_OPS_PARENT_ENABLE before it looks at the clock itself, and disables
it again afterwards.  That is wasted work for clocks that are in use, for
clocks marked CLK_IGNORE_UNUSED, and for clocks that cannot report their
state or cannot be gated at all, and it can fail for parents that are not
available yet: a DSI PHY PLL that has not been powered up cannot be
prepared, which leaves an unbalanced disable/unprepare behind.

Move the software checks before the parent handling so that only clocks
that are really looked at bring their parents up, and leave a clock alone
when its parent cannot be prepared.

Fixes: a4b3518d146f ("clk: core: support clocks which requires parents enable (part 1)")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/clk/clk.c | 48 ++++++++++++++++++++++++++++++++++-------------
 1 file changed, 35 insertions(+), 13 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4d2cc86bf..65b554882 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1542,29 +1542,51 @@ static void __init clk_disable_unused_subtree(struct clk_core *core)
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
+	/*
+	 * The parents are only needed for the gate operation below, so a
+	 * clock that is still in use, or that is explicitly ignored, must
+	 * not wake them up.
+	 */
+	if (core->enable_count || (core->flags & CLK_IGNORE_UNUSED)) {
+		clk_enable_unlock(flags);
+		return;
+	}
 
-	if (core->flags & CLK_IGNORE_UNUSED)
-		goto unlock_out;
+	clk_enable_unlock(flags);
 
 	/*
-	 * some gate clocks have special needs during the disable-unused
-	 * sequence.  call .disable_unused if available, otherwise fall
-	 * back to .disable
+	 * A clock that cannot report whether it is enabled, or that cannot be
+	 * gated at all, has nothing to do in this pass; do not wake its
+	 * parent up for it.
 	 */
-	if (clk_core_is_enabled(core)) {
+	if (!core->ops->is_enabled ||
+	    (!core->ops->disable_unused && !core->ops->disable))
+		return;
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
@@ -1573,9 +1595,9 @@ static void __init clk_disable_unused_subtree(struct clk_core *core)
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

