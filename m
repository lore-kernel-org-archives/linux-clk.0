Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506121;
	b=OxZVlr+B9MwQjeSMlMLPiqihGD973swQWD3K2ecyBd7igMos0OBgDWksskGE2nlZexBB
	 u8jk0UVOM1S3/4kqowuJK1xWNVFbAgss8E3uAScy2CwU+6eBUN851wAuspDtnT9/udHWc
	 5uNN60bwlPwy09jMFO8WsdgDWZ+b4B0rO8S+EkQx1A+DUFa/DFVKguVhI2Y+nnPi/MRnW
	 ++aUifEXOmoX3vI1LYY5DWTrAQJx6VfU8mzfnPG19absdjB0GZvG2QK0a6+GUsq5L64+C
	 KjgWb/PP+9+ZJFkh+grETqZmgaaqd0bRjVZWvUT8CgOccYQvhRJsotX60ZvI3ueIT+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZRDqAn4GK0a00ayZbHEr5f4e683O/BDz7/qbjicWq58=;
	b=2bDYuQ5nImt9vJzFkqTGLStSAdOQQh2YPJhFsUUtjTxCAgkOgewGP58TmCRo90GT4L59
	 hTY2rTQ+fkWtnBWQWM0nrNttQnEYm6gyeWQP/Jr/19A2bkhN+b4FNX1cPP8+DaK7QxHaz
	 MZlPfklDy21zyYhXrku9Muv1pHzHUP6szC1tkQYDii5SjmZPaEFJrpvrIDsOJh7ou6MMA
	 3JEBA8Zre6B0cihemgJ6pB4GID7Bq2jylFHpPi0PHhAOCpo7KktlTUn7Gywbdxc4vLW0X
	 bap1uuiumcb/PolLEm8s+Zoa8MSyQXob1+vdXObcUNgk+b2plYE9rMUZgGFN3rPEiJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHrl4Cn+;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9239960A260E
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9239960A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHrl4Cn+
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-70059e4dab6so2928626eaf.3
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 17:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506119; x=1799110919; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZRDqAn4GK0a00ayZbHEr5f4e683O/BDz7/qbjicWq58=;
        b=pHrl4Cn+bkXCA2CPf75trXNvJAjZj5F2jHkfqnm+H7fu/dA6jssOzaLsOEnjQ+JpFj
         xcJ3igwPjsrcYgpc2C/udCI0InKEveH4mhR8/gihvX4U4XC7SXQrgzAejq2qP4kHBsV5
         /R3P3qRlpXeQ+rCJBtXAdA8peaxAde49CuFzHjvQAFT0ir/oFhHKy2bQXh21MxJtynFG
         2CxtbkI8yofJAONmD4UIXxdfuuHgP+anaO13jDjCVDI5vmWOT9dDN0tIatOA1+Si8mS+
         VJUN6IPGi/eGQRp2o8NyCqQAFzWGG3tshxvdojAZaxgiCj5fJoONoxWLbuv7cr+mIu1n
         l42A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506119; x=1799110919;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZRDqAn4GK0a00ayZbHEr5f4e683O/BDz7/qbjicWq58=;
        b=yQLDaL+OvTNRIenZa6p4OZfsapVXaC2DmtVoxFFpmyg8RVDAwtKA5mGpV+YmD1u5tf
         P2fIkLGGrwNUtqwyIdR92KL4m0+nJPUgsw60ALgpN2FHAU8ZyOoTkNXGiHsLM7XepVjb
         LcgATWidhmFAGhMQ6rQpnG+tpNnthThp2HXoJKhzFqUYODIIcMb8WF+RcO5aPvzwxOyg
         owqd7VRp56F9Cs6/i+IQvEH+F98QckbqGRyOht1y4NmPBFaQ1hatOjeU5bmWpGhOqnei
         4TqV4dPM2n+gUA9hTircXlz6vm/QGteEOQFn8KzqyCTVElJ6v9ZqEy0WSiJ+oOnYOkmI
         4L9Q==
X-Gm-Message-State: AB4q+uHcEpBTdPyyCzhbb1NVlxfrDiLKM62/R30S/djDWEUjf6+y5KDy
	JUwGE/Q3gGj2DPlncyTUNSXZt77EaTPszzKoN32ngGikS60yv7dtB+Z2
X-Gm-Gg: AZFdTZfjZGu2TuzYJi8bPyeK1eeJ1dXD6cy7SHGwRUAHdzSwH/1u/u1zGybktqcprDQ
	AePKJh/zeKnrnSaMQhhb2wb04yfN1tGFv6muOv9hwxggkP54irzxckxeyrhnRoCwpn5tUsG2Jqh
	+YbIBmGqdUHN2p6QRtTFnlpjN/uLLbGA1awD9qTEtjDaQU5NXqv+a6dPqD66ALYqn2Nmtoo53f2
	lwuErj0h3sy4wfXc71sjNqSe0Yay1vt5K2dB7R4EDNdRHvC5YChslTFhnnw5PhIvYAcPM5PMsqm
	lJQQonMj3iqO9YIuZpNVuNe8qiQyTL0xlk2jdMDbRIupJHwlUAFssQ+OVPFKBS4rQmR/vpuDLPN
	E3+gjWFI4n2XhNPFy2L0IYsIgA/wz5jX8kqxb9bG5D1hYUJqIRiL/H82CwHTG3HfaNqPBTb13EL
	IyHaEVX3vl7KRceFBHq1O+9H3McB9bn2G4dh+GG80VGhW3ZVQ5Bb/vj2pfGGuA0D4Jckv6Zm302
	CUBMNDRV87CbINiriPYc/tM0+nQIHcZ5RWEBEHfLR4+JHJ+WPP6YoYLZDnDjjq6PwMzihSBRQSX
	kynQuAA+TzVkTb1Q1D6yMYO7pgz4XKY4cfdsYpFO8p6VCm/sMpjbDOtboUY9RTWtBPOV4obhDxS
	ld8+/nCzsYJsQoe2ws6W7L8IrV4VPHjef1hnvtPWwkzuUQKvNOl5OIzbyTHHqSDH38daPE6laPd
	X1ah4DP6Mf5bmARle/6rZhH+uSFfuODuBLq6IfIM8Eq9a2B/jPQpts6e9sGOiHH7pEBkBdhXPXe
	I4Y
X-Received: by 2002:a05:6820:c746:b0:724:59ff:1d4d with SMTP id 006d021491bc7-73ac79c2603mr13342287eaf.69.1798506119475;
        Mon, 28 Dec 2026 17:01:59 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:58 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:28 -0700
Subject: [PATCH v6 21/25] clk: Propagate runtime PM errors when predicting
 clock rates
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-21-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
X-Mailer: b4 0.17-dev

If a divider cannot resume while clk_set_rate() calculates new rates,
the clock core can change its input without notifying its consumers.
For example, halving the input of a divide-by-two clock makes the new
input equal to its old output. Using the input as the proposed output
makes the PRE walk skip the divider and its descendants. A parent
switch can likewise send PRE with the wrong rate.

Report the resume error separately from the predicted rate. Carry it
down the proposed tree and reject the request if a notifier needs that
prediction. Complete any earlier preparations with ABORT. Preserve
best-effort behavior for idle, unmonitored subtrees, cache refreshes
and CLK_RECALC_NEW_RATES after hardware has already changed.

Do not calculate a child's subtree after its parent calculation fails.
Keep speculative rates and parent/child links in request-owned records.
A nested request can otherwise leave a failed reparent attached to the
enclosing plan or overwrite its rates. Restore each clock's previous
record pointer when the request ends. Keep eight records on the stack
and grow larger plans in fixed-size blocks so their pointers stay valid
without adding permanent error and ownership fields to every clock.

Unregistration cannot leave children pointing at a freed parent if
prediction or a notifier prevents their normal detach. Force the
remaining child onto the orphan list under the enable lock and release
its inherited enable, prepare and protection references. Detach children
before replacing the parent's operations and terminating its provider,
so those references can still be released. Refresh orphan rates through
the non-vetoable completion path.

Fixes: 9a34b45397e5 ("clk: Add support for runtime PM")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Marek Szyprowski <m.szyprowski@samsung.com>
---
 drivers/clk/clk.c | 341 ++++++++++++++++++++++++++++++++++++++++--------------
 1 file changed, 254 insertions(+), 87 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index c7c557152083..7dee2e7c7711 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -87,17 +87,12 @@ struct clk_notifier_change {
  * @parent:            Pointer to the current parent in the clock tree.
  * @parents:           Array of possible parents (for muxes/selectable parents).
  * @num_parents:       Number of possible parents.
- * @new_parent_index:  Index of the new parent during parent change operations.
  * @rate:              Current cached clock rate (Hz).
  * @req_rate:          The last rate requested by a call to clk_set_rate(). It's
  *                     initialized to clk_core->rate. It's also updated to
  *                     clk_core->rate every time the clock is reparented, and
  *                     when we're doing the orphan -> !orphan transition.
- * @new_rate:          New rate to be set during a rate change operation.
- * @new_parent:        Pointer to new parent during parent change. This is also
- *                     used when a clk's rate is changed.
- * @new_child:         Pointer to new child during reparenting. This is also
- *                     used when a clk's rate is changed.
+ * @rate_change:       Innermost request's temporary rate and topology proposal.
  * @flags:             Clock property and capability flags. See
  *                     `clk framework flags`.
  * @orphan:            True if this clk is currently orphaned.
@@ -137,12 +132,9 @@ struct clk_core {
 	struct clk_core		*parent;
 	struct clk_parent_map	*parents;
 	u8			num_parents;
-	u8			new_parent_index;
 	unsigned long		rate;
 	unsigned long		req_rate;
-	unsigned long		new_rate;
-	struct clk_core		*new_parent;
-	struct clk_core		*new_child;
+	struct clk_rate_change	*rate_change;
 	unsigned long		flags;
 	bool			orphan;
 	bool			rpm_enabled;
@@ -1891,6 +1883,30 @@ long clk_round_rate(struct clk *clk, unsigned long rate)
 EXPORT_SYMBOL_GPL(clk_round_rate);
 
 #define CLK_RATE_PM_INLINE_REFS 8
+#define CLK_RATE_INLINE_CHANGES 8
+
+struct clk_rate_change {
+	struct clk_core *core;
+	struct clk_core *parent;
+	struct clk_core *child;
+	const struct clk_notifier_context *context;
+	struct clk_rate_change *previous;
+	unsigned long rate;
+	int error;
+	u8 parent_index;
+};
+
+/* Fixed-size blocks keep pointers stable as a larger plan grows. */
+struct clk_rate_change_block {
+	struct clk_rate_change_block *previous;
+	unsigned int count;
+	struct clk_rate_change changes[CLK_RATE_INLINE_CHANGES];
+};
+
+struct clk_rate_context {
+	struct clk_rate_change_block inline_changes;
+	struct clk_rate_change_block *changes;
+};
 
 struct clk_rate_pm_context {
 	struct clk_core *inline_refs[CLK_RATE_PM_INLINE_REFS];
@@ -1905,6 +1921,7 @@ struct clk_notifier_context {
 	struct clk_notifier_context *parent;
 	struct list_head pending;
 	struct clk_rate_pm_context *rpm;
+	struct clk_rate_context *rates;
 	struct clk_core *direct_pm_core;
 	unsigned int pending_count;
 	u64 cookie;
@@ -1918,6 +1935,7 @@ static void clk_notifier_begin_change(struct clk_notifier_context *ctx)
 	lockdep_assert_held(&prepare_lock);
 	INIT_LIST_HEAD(&ctx->pending);
 	ctx->rpm = NULL;
+	ctx->rates = NULL;
 	ctx->direct_pm_core = NULL;
 	ctx->pending_count = 0;
 	ctx->parent = clk_active_change;
@@ -2135,16 +2153,23 @@ long clk_get_accuracy(struct clk *clk)
 }
 EXPORT_SYMBOL_GPL(clk_get_accuracy);
 
-static unsigned long clk_recalc(struct clk_core *core,
-				unsigned long parent_rate)
+static int clk_recalc(struct clk_core *core, unsigned long parent_rate,
+		      unsigned long *rate)
 {
-	unsigned long rate = parent_rate;
+	/* Keep the parent rate as a fallback for best-effort refreshes. */
+	unsigned long new_rate = parent_rate;
+	int ret = 0;
 
-	if (core->ops->recalc_rate && !clk_pm_runtime_get(core)) {
-		rate = core->ops->recalc_rate(core->hw, parent_rate);
-		clk_pm_runtime_put(core);
+	if (core->ops->recalc_rate) {
+		ret = clk_pm_runtime_get(core);
+		if (!ret) {
+			new_rate = core->ops->recalc_rate(core->hw, parent_rate);
+			clk_pm_runtime_put(core);
+		}
 	}
-	return rate;
+
+	*rate = new_rate;
+	return ret;
 }
 
 /**
@@ -2174,7 +2199,7 @@ static void __clk_recalc_rates(struct clk_core *core, bool update_req,
 	if (core->parent)
 		parent_rate = core->parent->rate;
 
-	core->rate = clk_recalc(core, parent_rate);
+	clk_recalc(core, parent_rate, &core->rate);
 	if (update_req)
 		core->req_rate = core->rate;
 
@@ -2301,10 +2326,6 @@ static void clk_reparent(struct clk_core *core, struct clk_core *new_parent)
 	if (new_parent) {
 		bool becomes_orphan = new_parent->orphan;
 
-		/* avoid duplicate POST_RATE_CHANGE notifications */
-		if (new_parent->new_child == core)
-			new_parent->new_child = NULL;
-
 		hlist_add_head(&core->child_node, &new_parent->children);
 
 		if (was_orphan != becomes_orphan)
@@ -2416,7 +2437,8 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
 	return 0;
 }
 
-static int clk_notify_parent_change(struct clk_core *core, unsigned long parent_rate)
+static int clk_notify_parent_change(struct clk_core *core, unsigned long parent_rate,
+				    int error)
 {
 	struct clk_core *child;
 	unsigned long new_rate;
@@ -2424,16 +2446,20 @@ static int clk_notify_parent_change(struct clk_core *core, unsigned long parent_
 
 	lockdep_assert_held(&prepare_lock);
 
-	new_rate = clk_recalc(core, parent_rate);
+	ret = clk_recalc(core, parent_rate, &new_rate);
+	if (ret)
+		error = ret;
 
 	if (core->notifier_count) {
+		if (error)
+			return error;
 		ret = clk_notify_pre(core, new_rate);
 		if (ret)
 			return ret;
 	}
 
 	hlist_for_each_entry(child, &core->children, child_node) {
-		ret = clk_notify_parent_change(child, new_rate);
+		ret = clk_notify_parent_change(child, new_rate, error);
 		if (ret)
 			return ret;
 	}
@@ -2441,31 +2467,108 @@ static int clk_notify_parent_change(struct clk_core *core, unsigned long parent_
 	return 0;
 }
 
+static struct clk_rate_change *clk_rate_change_for(struct clk_core *core)
+{
+	struct clk_rate_change *change = core->rate_change;
+
+	return change && change->context == clk_active_change ? change : NULL;
+}
+
+/* Stage each clock once without modifying an enclosing request's proposal. */
+static int clk_rate_save(struct clk_core *core)
+{
+	struct clk_rate_context *rates = clk_active_change->rates;
+	struct clk_rate_change_block *block = rates->changes;
+	struct clk_rate_change *change;
+
+	if (clk_rate_change_for(core))
+		return 0;
+
+	if (block->count == CLK_RATE_INLINE_CHANGES) {
+		block = kmalloc_obj(*block, GFP_NOWAIT);
+		if (!block)
+			return -ENOMEM;
+		block->previous = rates->changes;
+		block->count = 0;
+		rates->changes = block;
+	}
+
+	change = &block->changes[block->count++];
+	*change = (struct clk_rate_change) {
+		.core = core,
+		.context = clk_active_change,
+		.previous = core->rate_change,
+		.rate = core->rate,
+	};
+	core->rate_change = change;
+	return 0;
+}
+
+static void clk_rate_restore(struct clk_rate_context *rates)
+{
+	struct clk_rate_change_block *block = rates->changes;
+	struct clk_rate_change *change;
+
+	for (;;) {
+		while (block->count) {
+			change = &block->changes[--block->count];
+			change->core->rate_change = change->previous;
+		}
+		if (block == &rates->inline_changes)
+			break;
+		rates->changes = block->previous;
+		kfree(block);
+		block = rates->changes;
+	}
+}
+
 static void clk_calc_subtree(struct clk_core *core, unsigned long new_rate,
-			     struct clk_core *new_parent, u8 p_index)
+			     struct clk_core *new_parent, u8 p_index,
+			     int rate_error, int *error)
 {
+	struct clk_rate_change *change;
 	struct clk_core *child;
+	unsigned long rate;
+	int ret;
 
-	core->new_rate = new_rate;
-	core->new_parent = new_parent;
-	core->new_parent_index = p_index;
+	ret = clk_rate_save(core);
+	if (ret) {
+		*error = ret;
+		return;
+	}
+	if (new_parent && new_parent != core->parent) {
+		ret = clk_rate_save(new_parent);
+		if (ret) {
+			*error = ret;
+			return;
+		}
+	}
+
+	change = core->rate_change;
+	change->rate = new_rate;
+	change->error = rate_error;
+	change->parent = new_parent;
+	change->parent_index = p_index;
 	/* include clk in new parent's PRE_RATE_CHANGE notifications */
-	core->new_child = NULL;
+	change->child = NULL;
 	if (new_parent && new_parent != core->parent)
-		new_parent->new_child = core;
+		new_parent->rate_change->child = core;
 
 	hlist_for_each_entry(child, &core->children, child_node) {
-		child->new_rate = clk_recalc(child, new_rate);
-		clk_calc_subtree(child, child->new_rate, NULL, 0);
+		ret = clk_recalc(child, new_rate, &rate);
+		clk_calc_subtree(child, rate, NULL, 0, ret, error);
+		if (*error)
+			return;
 	}
 }
 
 /*
  * calculate the new rates returning the topmost clock that has to be
- * changed.
+ * changed. Prediction errors stay with the proposal; allocation errors
+ * stop planning before a caller consumes an incomplete parent proposal.
  */
 static struct clk_core *clk_calc_new_rates(struct clk_core *core,
-					   unsigned long rate)
+					   unsigned long rate, int *error)
 {
 	struct clk_core *top = core;
 	struct clk_core *old_parent, *parent;
@@ -2509,12 +2612,13 @@ static struct clk_core *clk_calc_new_rates(struct clk_core *core,
 			return NULL;
 	} else if (!parent || !(core->flags & CLK_SET_RATE_PARENT)) {
 		/* pass-through clock without adjustable parent */
-		core->new_rate = core->rate;
 		return NULL;
 	} else {
 		/* pass-through clock with adjustable parent */
-		top = clk_calc_new_rates(parent, rate);
-		new_rate = parent->new_rate;
+		top = clk_calc_new_rates(parent, rate, error);
+		if (!top || *error)
+			return NULL;
+		new_rate = parent->rate_change->rate;
 		goto out;
 	}
 
@@ -2538,10 +2642,11 @@ static struct clk_core *clk_calc_new_rates(struct clk_core *core,
 
 	if ((core->flags & CLK_SET_RATE_PARENT) && parent &&
 	    best_parent_rate != parent->rate)
-		top = clk_calc_new_rates(parent, best_parent_rate);
+		top = clk_calc_new_rates(parent, best_parent_rate, error);
 
 out:
-	clk_calc_subtree(core, new_rate, parent, p_index);
+	if (top && !*error)
+		clk_calc_subtree(core, new_rate, parent, p_index, 0, error);
 
 	return top;
 }
@@ -2619,17 +2724,23 @@ static void clk_rate_pm_put(struct clk_rate_pm_context *rpm)
 }
 
 /* Keep notifying the rest of the subtree even if one clock vetoes. */
-static int clk_pre_rate_change(struct clk_core *core, struct clk_rate_pm_context *rpm)
+static int clk_pre_rate_change(struct clk_core *core, struct clk_rate_pm_context *rpm,
+			       int error)
 {
+	struct clk_rate_change *change = clk_rate_change_for(core);
 	unsigned int pending = clk_active_change->pending_count;
 	struct clk_core *child;
 	int err = 0, ret;
 
-	if (core->rate == core->new_rate)
+	if (!change)
 		return 0;
 
-	if (core->notifier_count) {
-		err = clk_notify_pre(core, core->new_rate);
+	error = error ?: change->error;
+	/* An unchanged ancestor can still have a reparented or unreadable child. */
+	if (core->notifier_count && (error || core->rate != change->rate)) {
+		if (error)
+			return error;
+		err = clk_notify_pre(core, change->rate);
 		if (err == -ENOMEM)
 			return err;
 		if (err)
@@ -2638,9 +2749,11 @@ static int clk_pre_rate_change(struct clk_core *core, struct clk_rate_pm_context
 
 	hlist_for_each_entry(child, &core->children, child_node) {
 		/* Skip children who will be reparented to another clock */
-		if (child->new_parent && child->new_parent != core)
+		struct clk_rate_change *next = clk_rate_change_for(child);
+
+		if (next && next->parent && next->parent != core)
 			continue;
-		ret = clk_pre_rate_change(child, rpm);
+		ret = clk_pre_rate_change(child, rpm, error);
 		if (ret && ret != -EBUSY)
 			return ret;
 		if (ret)
@@ -2648,8 +2761,8 @@ static int clk_pre_rate_change(struct clk_core *core, struct clk_rate_pm_context
 	}
 
 	/* handle the new child who might not be in core->children yet */
-	if (core->new_child) {
-		ret = clk_pre_rate_change(core->new_child, rpm);
+	if (change->child && change->child->parent != core) {
+		ret = clk_pre_rate_change(change->child, rpm, error);
 		if (ret)
 			err = ret;
 	}
@@ -2692,6 +2805,7 @@ static void clk_post_rate_change(struct clk_core *core, unsigned long old_rate,
  */
 static void clk_change_rate(struct clk_core *core)
 {
+	struct clk_rate_change *change = clk_rate_change_for(core);
 	struct clk_core *child;
 	struct hlist_node *tmp;
 	unsigned long old_rate;
@@ -2700,12 +2814,16 @@ static void clk_change_rate(struct clk_core *core)
 	bool pm_held = core->rpm_enabled && clk_rate_pm_held(core);
 	struct clk_core *old_parent;
 	struct clk_core *parent = NULL;
+	int error = 0;
+
+	if (!change)
+		return;
 
 	old_rate = core->rate;
 
-	if (core->new_parent) {
-		parent = core->new_parent;
-		best_parent_rate = core->new_parent->rate;
+	if (change->parent) {
+		parent = change->parent;
+		best_parent_rate = change->parent->rate;
 	} else if (core->parent) {
 		parent = core->parent;
 		best_parent_rate = core->parent->rate;
@@ -2719,34 +2837,34 @@ static void clk_change_rate(struct clk_core *core)
 		clk_core_enable_lock(core);
 	}
 
-	if (core->new_parent && core->new_parent != core->parent) {
-		old_parent = __clk_set_parent_before(core, core->new_parent);
-		trace_clk_set_parent(core, core->new_parent);
+	if (change->parent && change->parent != core->parent) {
+		old_parent = __clk_set_parent_before(core, change->parent);
+		trace_clk_set_parent(core, change->parent);
 
 		if (core->ops->set_rate_and_parent) {
 			skip_set_rate = true;
-			core->ops->set_rate_and_parent(core->hw, core->new_rate,
+			core->ops->set_rate_and_parent(core->hw, change->rate,
 					best_parent_rate,
-					core->new_parent_index);
+					change->parent_index);
 		} else if (core->ops->set_parent) {
-			core->ops->set_parent(core->hw, core->new_parent_index);
+			core->ops->set_parent(core->hw, change->parent_index);
 		}
 
-		trace_clk_set_parent_complete(core, core->new_parent);
-		__clk_set_parent_after(core, core->new_parent, old_parent);
+		trace_clk_set_parent_complete(core, change->parent);
+		__clk_set_parent_after(core, change->parent, old_parent);
 	}
 
 	if (core->flags & CLK_OPS_PARENT_ENABLE)
 		clk_core_prepare_enable(parent);
 
-	trace_clk_set_rate(core, core->new_rate);
+	trace_clk_set_rate(core, change->rate);
 
 	if (!skip_set_rate && core->ops->set_rate)
-		core->ops->set_rate(core->hw, core->new_rate, best_parent_rate);
+		core->ops->set_rate(core->hw, change->rate, best_parent_rate);
 
-	trace_clk_set_rate_complete(core, core->new_rate);
+	trace_clk_set_rate_complete(core, change->rate);
 
-	core->rate = clk_recalc(core, best_parent_rate);
+	clk_recalc(core, best_parent_rate, &core->rate);
 
 	if (core->flags & CLK_SET_RATE_UNGATE) {
 		clk_core_disable_lock(core);
@@ -2760,7 +2878,7 @@ static void clk_change_rate(struct clk_core *core)
 		clk_post_rate_change(core, old_rate, best_parent_rate);
 
 	if (core->flags & CLK_RECALC_NEW_RATES)
-		(void)clk_calc_new_rates(core, core->new_rate);
+		(void)clk_calc_new_rates(core, change->rate, &error);
 
 	/*
 	 * Use safe iteration, as change_rate can actually swap parents
@@ -2768,14 +2886,16 @@ static void clk_change_rate(struct clk_core *core)
 	 */
 	hlist_for_each_entry_safe(child, tmp, &core->children, child_node) {
 		/* Skip children who will be reparented to another clock */
-		if (child->new_parent && child->new_parent != core)
+		struct clk_rate_change *next = clk_rate_change_for(child);
+
+		if (next && next->parent && next->parent != core)
 			continue;
 		clk_change_rate(child);
 	}
 
 	/* handle the new child who might not be in core->children yet */
-	if (core->new_child)
-		clk_change_rate(core->new_child);
+	if (change->child && change->child->parent != core)
+		clk_change_rate(change->child);
 
 	if (!pm_held)
 		clk_pm_runtime_put(core);
@@ -2820,6 +2940,9 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 		.capacity = CLK_RATE_PM_INLINE_REFS,
 		.first_acquired = UINT_MAX,
 	};
+	struct clk_rate_context rates = {
+		.changes = &rates.inline_changes,
+	};
 	struct clk_core *top;
 	unsigned long rate;
 	int ret;
@@ -2838,19 +2961,25 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 		return -EBUSY;
 
 	/* calculate new rates and get the topmost changed clock */
-	top = clk_calc_new_rates(core, req_rate);
-	if (!top)
-		return -EINVAL;
+	clk_notifier_begin_change(&ctx);
+	ctx.rates = &rates;
+	ret = 0;
+	top = clk_calc_new_rates(core, req_rate, &ret);
+	if (ret)
+		goto restore;
+	if (!top) {
+		ret = -EINVAL;
+		goto restore;
+	}
 
 	ret = clk_pm_runtime_get(core);
 	if (ret)
-		return ret;
+		goto restore;
 
 	/* notify that we are about to change rates */
-	clk_notifier_begin_change(&ctx);
 	ctx.rpm = &rpm;
 	ctx.direct_pm_core = core;
-	ret = clk_pre_rate_change(top, &rpm);
+	ret = clk_pre_rate_change(top, &rpm, 0);
 	if (ret)
 		goto err;
 	ret = clk_rate_pm_get(&rpm);
@@ -2863,11 +2992,17 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 	core->req_rate = req_rate;
 err:
 	clk_notifier_end_change(&ctx);
+	clk_rate_restore(&rates);
 	/* The provider may have changed the tree, so use the saved list. */
 	clk_rate_pm_put(&rpm);
 	clk_pm_runtime_put(core);
 
 	return ret;
+
+restore:
+	clk_notifier_end_change(&ctx);
+	clk_rate_restore(&rates);
+	return ret;
 }
 
 /**
@@ -3166,12 +3301,10 @@ static struct clk_core *__clk_init_parent(struct clk_core *core)
 	return clk_core_get_parent_by_index(core, index);
 }
 
-static void clk_core_reparent(struct clk_core *core,
-				  struct clk_core *new_parent)
+static void clk_core_recalc_reparent(struct clk_core *core)
 {
 	struct clk_notifier_context ctx;
 
-	clk_reparent(core, new_parent);
 	__clk_recalc_accuracies(core);
 	/* This standalone POST does not complete an enclosing PRE. */
 	clk_notifier_begin_change(&ctx);
@@ -3179,6 +3312,13 @@ static void clk_core_reparent(struct clk_core *core,
 	clk_notifier_end_change(&ctx);
 }
 
+static void clk_core_reparent(struct clk_core *core,
+				  struct clk_core *new_parent)
+{
+	clk_reparent(core, new_parent);
+	clk_core_recalc_reparent(core);
+}
+
 void clk_hw_reparent(struct clk_hw *hw, struct clk_hw *new_parent)
 {
 	if (!hw)
@@ -3250,7 +3390,7 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
 		return ret;
 
 	clk_notifier_begin_change(&ctx);
-	ret = clk_notify_parent_change(core, p_rate);
+	ret = clk_notify_parent_change(core, p_rate, 0);
 	if (ret)
 		goto end_change;
 
@@ -4903,6 +5043,31 @@ static void clk_core_evict_parent_cache(struct clk_core *core)
 
 }
 
+/*
+ * The old provider is going away even if a notifier or runtime PM vetoes
+ * the normal reparent. No hardware parent switch is needed for an orphan.
+ */
+static void clk_core_orphan(struct clk_core *core)
+{
+	struct clk_core *parent = core->parent;
+	unsigned long flags;
+
+	lockdep_assert_held(&prepare_lock);
+
+	/* Migrate the enabled reference atomically with the topology change. */
+	flags = clk_enable_lock();
+	clk_reparent(core, NULL);
+	if (core->enable_count)
+		clk_core_disable(parent);
+	clk_enable_unlock(flags);
+
+	if (core->protect_count)
+		clk_core_rate_unprotect(parent);
+	if (core->prepare_count)
+		clk_core_unprepare(parent);
+	clk_core_recalc_reparent(core);
+}
+
 /**
  * clk_unregister - unregister a currently registered clock
  * @clk: clock to unregister
@@ -4926,6 +5091,18 @@ void clk_unregister(struct clk *clk)
 		clk_prepare_unlock();
 		return;
 	}
+	if (!hlist_empty(&clk->core->children)) {
+		struct clk_core *child;
+		struct hlist_node *t;
+
+		/* Drop inherited references while the old provider is usable. */
+		hlist_for_each_entry_safe(child, t, &clk->core->children,
+					  child_node) {
+			if (clk_core_set_parent_nolock(child, NULL))
+				clk_core_orphan(child);
+		}
+	}
+
 	/*
 	 * Assign empty clock ops for consumers that might still hold
 	 * a reference to this clock.
@@ -4937,16 +5114,6 @@ void clk_unregister(struct clk *clk)
 	if (ops->terminate)
 		ops->terminate(clk->core->hw);
 
-	if (!hlist_empty(&clk->core->children)) {
-		struct clk_core *child;
-		struct hlist_node *t;
-
-		/* Reparent all children to the orphan list. */
-		hlist_for_each_entry_safe(child, t, &clk->core->children,
-					  child_node)
-			clk_core_set_parent_nolock(child, NULL);
-	}
-
 	clk_core_evict_parent_cache(clk->core);
 
 	hash_del(&clk->core->hashtable_node);

-- 
2.53.0

