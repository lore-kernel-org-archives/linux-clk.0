Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383580;
	b=ohbYLVTBUhzEMq99i9IYfHuHDN4oHKh5F9SngOhed/C9rpT5ushLlnlRDxXjlbeVQnvL
	 iV3e3Z9kcWknRZQbwnSAvgwPKFUnPi4SaLyFoP9HAC4HhhIXDKY5lsSxM1sVYvuaf0sBT
	 ZrOsGyXH66yjXZSV7s3KmPj1ONGpYLADLyM4ViEl+1QBzN8r4mMjs6FRWpjfi/Sry/IAu
	 HYiyxJn5ggQH7joLbdOMXqaSzg/ZgwGYJmyMrY+qn4sRb9KFHBkrwI3Rbvl8axu0xXewg
	 9AipxoH4Ehr6w5M9by2yivmlE1Mwarxnw0IC7mpIbftsp+ssCCIJkELCwQwaWe1VrNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=U27lUYAG8XDeq3nF+J66x0N1tBPFBTooG777ZOTC7t8=;
	b=fyTbu6bm6Q/OOOfuLjIq5fPFMDLsKmEpjD96s5uwPeRRof8jyK/frv+J6Lzm9D3lqcRD
	 9kY0Ic1GWQSowc41QfHMeRQiQWdk6Ibjk41Zo/mc6uGnn9XPxOX8SwAmegsfbRE4H6qif
	 1P90iCpVyH1FTQl+Eev1iUwQTNdXWU68LFHOxxF6xdAU9uDgFe2pBjyXPuDvfo9ipkOq+
	 a0ugVcaLwOKHRjjZzAHV56VE4e/WMD7s7WTyyCatT6ywT3yhvjooBaE4IaoMxg892MDeA
	 3GimNRMK/26C7Nf56/aJV6ZY48hIil2gg5G++3F1pJoVMysfHIIadT2/nYlnl8AaEWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKCKcUdg;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC23606A32D
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC23606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKCKcUdg
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-502576c8b06so618865fac.3
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:12:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383579; x=1797988379; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U27lUYAG8XDeq3nF+J66x0N1tBPFBTooG777ZOTC7t8=;
        b=bKCKcUdgaVwdG2P2SVZ8jEj+E1uxyk1g1EOY0cPCZbcP7Liw5B/kQKnubdN4GgWsSR
         S5mTs5zVyuIj/e0UYumuOtZ9xt+olG/ZNkBuqdnV3yPSJsV/mB38JGzuu7uexZXeHW3C
         60LC8szrAPO/besge23WjMf3MVAChmkg3RHEx5/O9USdEZ1D4xZ3rYFJpmh1HNr4XyXH
         w4kWXXt3AaWK/lTBE1Wkb3AmWveVeIhGGjJW2E9YrFS9vVzJuVlOfm4aD9hH9iS+cW+z
         WKa+yvNOAKsr1kI2qfT3eDudQglvd+q++wT9ab+enz1YGwZNzcEGfVJILlmyr3fornm8
         3ajw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383579; x=1797988379;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U27lUYAG8XDeq3nF+J66x0N1tBPFBTooG777ZOTC7t8=;
        b=k+uua2NwRwB5JDmQvPeOgFhlq7khk5sXt1btlaKRKTVB5cKCPWfDCtEvSf93UDcJdG
         fkv1Gn8QIv3riXWLfHEUq4XwyDYk8PdExC2BKDAyB2qpIfUhCoT+TYCnMu89hsbMYrbY
         MHigpljMcZDW9HVQMZQYhLJntZPvKGTEfDGLhkRPoTKhrKN0a0bGRsv/H1xPM4ULE/88
         KN0czEe0Q0s0PbQhjhr4BeOySwqFzGk/2gkMns1CrPauep0dlIA8EkOUSU/mT4s3vy/A
         0dmAeXv1cCtzw4UAHohrSfEGjIsC+xoXc/ssk3+qEFL0eGbtJl2uxmRnaiOVendYF9bJ
         MhUw==
X-Gm-Message-State: AB4q+uE1Z6T7iuVRAkHYTpx50NyTYKoaXOTOnuCEvIvIQwsC3orpKSof
	hlCxh6Rp0z0wsnkFVYT6SM1O3buUvhIFtTYD8axGNAQIRa1+k4km1lYK
X-Gm-Gg: AZFdTZe7zgdLyaZBzDxwx8h4HQOp88MNI9pb1tZ5nRL4VrDuON36ZTQOWQqJSDTiQPR
	3YEpIl5yI4g9ZVlUvvy0eGQagkrJJU9KZBgbSsBdzpMQPjX+UxA9aBMYXDPyoR1/XCn2Egvy86F
	p2pqf8vaL80l4LWnIVfvK7wGOFM+U4J6fC9Cvz5p/beE3E1Nx1Y5D3gg4jHOfYzC27a+8jeoBEG
	RmrEC46nBT0OKGlqZSuOF+9aYZ98KjdR14vcqNEwYhrt0xpEFnPFwMB5khwTQYR3zL1s+251zUf
	zycjsjiZzI/CjxCoBKmcLMXWMNmE/I/Y142pjC3Zr9fm2z56k56ii1IhZM0LHLz7xXMJ3Iqm0cs
	D7W2l5GN49uCQtzP2sXcz1qBxL+nnhSuBln9NWdMYNPfkiG4Fg6oQ2dOkeB9M1GG2rlAcRMEtVJ
	qMifxuuIDjVudkJPgqAQQ6T/f+qxvlwNovxayPr8osUHz6SuASuvxM0JaYB/D4D1KKFN4NSBoA2
	r+pfvROBoLDTf/tjAemxZ3Z1d3u59FNY9UF9rVQJhUAHvjcjr+UgF8dNkaGC9xvW6Z4lHi8RHsp
	aEVKstP4M/VS6zCi3xvxsbaEMQ2RgrIXMElP7w9os5RgU3ISnyjUFIKATPlBvVFfQy1dz2J4sYL
	WVkr7by3c/2D4V9zohehGC0EHkdRx9Cmomvd5n187uURO5N7p0pKxvb0G7JaOYmV0JNVs7O1jBy
	kFuKz284vP/AWa+YeGw9YJDCN8mRYkXZsoytcl5lX+xFHwm8dg6QmlfnKUobsRjAnv1EnTeOC90
	3k=
X-Received: by 2002:a05:6870:e90:b0:455:adbc:2154 with SMTP id 586e51a60fabf-5091b2cbcd3mr850353fac.0.1797383578659;
        Tue, 15 Dec 2026 17:12:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:28 -0700
Subject: [PATCH v4 17/20] clk: send abort notifications when a parent
 change is vetoed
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-17-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thomas Gleixner <tglx@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
 Russell King <linux@armlinux.org.uk>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

When a notifier vetoes clk_set_parent(), notifiers that prepared for the
new rate never learn that the parent stayed the same. For example, the
Cadence I2C notifier programs its dividers before a rate increase and
uses ABORT_RATE_CHANGE to restore them. The caller also gets a positive
notifier result instead of a negative errno.

Record each notified clock and its current and proposed rates before
calling PRE. A notifier can select a temporary divider, so recalculating
the proposed rate on abort could turn an increase into an apparent
decrease. Keep these records separate from the rates staged by
clk_set_rate().

Keep stopping PRE at the first veto. Remove each record when the
provider change completes. On a veto, unwind the pending records in
PRE order, including the vetoing clock, then return -EBUSY without
changing cached or requested rates. As on the rate-change path,
each ABORT chain starts at its head, so a callback after the veto
on the same clock can receive ABORT without having seen PRE.

Reserve the first change record under the prepare lock alongside
the notifier chain. Ordinary parent changes, including orphaning
children, then need no allocation. A nested change gets a separate
GFP_NOWAIT record if the first one is busy. If allocation fails,
unwind only the notifications already made for that change and
return -ENOMEM.

Fixes: b2476490ef11 ("clk: introduce the common clock framework")
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Russell King <linux@armlinux.org.uk>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/clk.c   | 142 ++++++++++++++++++++++++++++++++++++----------------
 include/linux/clk.h |   5 +-
 2 files changed, 102 insertions(+), 45 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 69872f2f9bf3..6088c14eac5a 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -64,6 +64,15 @@ struct clk_parent_map {
 	int			index;
 };
 
+struct clk_notifier_change {
+	struct list_head node;
+	struct clk_notifier_change *outer;
+	const struct clk_notifier_context *context;
+	struct clk_core *core;
+	unsigned long old_rate;
+	unsigned long new_rate;
+};
+
 /**
  * struct clk_core - The internal state of a clk in the clk tree.
  * @name:              Unique name of the clk for identification.
@@ -104,6 +113,7 @@ struct clk_parent_map {
  * @child_node:        Node for linking as a child in the parent's list.
  * @hashtable_node:    Node for hash table that allows fast clk lookup by name.
  * @clks:              All of the clk consumers registered.
+ * @notifier_change:   Saved rates for the innermost PRE notification.
  * @notifier_count:    Number of notifiers registered for this clk.
  * @dentry:            DebugFS entry for this clk.
  * @debug_node:        DebugFS node for this clk.
@@ -147,6 +157,7 @@ struct clk_core {
 	struct hlist_node	child_node;
 	struct hlist_node	hashtable_node;
 	struct hlist_head	clks;
+	struct clk_notifier_change *notifier_change;
 	unsigned int		notifier_count;
 #ifdef CONFIG_DEBUG_FS
 	struct dentry		*dentry;
@@ -1880,16 +1891,18 @@ EXPORT_SYMBOL_GPL(clk_round_rate);
 
 /* The prepare lock serializes changes, but permits nesting by its owner. */
 struct clk_notifier_context {
-	const struct clk_notifier_context *parent;
+	struct clk_notifier_context *parent;
+	struct list_head pending;
 	u64 cookie;
 };
 
-static const struct clk_notifier_context *clk_active_change;
+static struct clk_notifier_context *clk_active_change;
 static u64 clk_change_cookie;
 
 static void clk_notifier_begin_change(struct clk_notifier_context *ctx)
 {
 	lockdep_assert_held(&prepare_lock);
+	INIT_LIST_HEAD(&ctx->pending);
 	ctx->parent = clk_active_change;
 	ctx->cookie = ++clk_change_cookie;
 	if (!ctx->cookie)
@@ -1897,11 +1910,6 @@ static void clk_notifier_begin_change(struct clk_notifier_context *ctx)
 	clk_active_change = ctx;
 }
 
-static void clk_notifier_end_change(const struct clk_notifier_context *ctx)
-{
-	clk_active_change = ctx->parent;
-}
-
 bool clk_notifier_is_prepared(const struct clk_notifier_guard *guard,
 			      const struct clk_notifier_data *data)
 {
@@ -1985,6 +1993,67 @@ static int __clk_notify(struct clk_core *core, unsigned long msg,
 	return ret;
 }
 
+/* Save the proposal before PRE callbacks can change dividers or parents. */
+static int clk_notify_pre(struct clk_core *core, unsigned long new_rate)
+{
+	struct clk_notifier_change *change = core->notifier_change;
+
+	if (change->context == clk_active_change)
+		return -EBUSY;
+
+	if (change->context) {
+		/* A nested change must leave the enclosing proposal intact. */
+		change = kmalloc_obj(*change, GFP_NOWAIT);
+		if (!change)
+			return -ENOMEM;
+		change->outer = core->notifier_change;
+		core->notifier_change = change;
+	}
+
+	change->core = core;
+	change->context = clk_active_change;
+	change->old_rate = core->rate;
+	change->new_rate = new_rate;
+	list_add_tail(&change->node, &clk_active_change->pending);
+
+	if (__clk_notify(core, PRE_RATE_CHANGE, change->old_rate,
+			 change->new_rate) & NOTIFY_STOP_MASK)
+		return -EBUSY;
+
+	return 0;
+}
+
+static void clk_notify_complete(struct clk_core *core, unsigned long msg,
+				unsigned long old_rate, unsigned long new_rate)
+{
+	struct clk_notifier_change *change = core->notifier_change;
+
+	/* A standalone reparent POST cannot complete an enclosing change. */
+	if (change->context == clk_active_change) {
+		list_del(&change->node);
+		if (change->outer) {
+			core->notifier_change = change->outer;
+			kfree(change);
+		} else {
+			change->context = NULL;
+		}
+	}
+
+	__clk_notify(core, msg, old_rate, new_rate);
+}
+
+static void clk_notifier_end_change(struct clk_notifier_context *ctx)
+{
+	struct clk_notifier_change *change, *tmp;
+
+	/* Vetoed parent changes have no provider completion. */
+	list_for_each_entry_safe(change, tmp, &ctx->pending, node)
+		clk_notify_complete(change->core, ABORT_RATE_CHANGE,
+				    change->old_rate, change->new_rate);
+
+	clk_active_change = ctx->parent;
+}
+
 /**
  * __clk_recalc_accuracies - recalculate all accuracies in the clk subtree
  * @core: first clk in the subtree
@@ -2094,7 +2163,7 @@ static void __clk_recalc_rates(struct clk_core *core, bool update_req,
 	 * & ABORT_RATE_CHANGE notifiers
 	 */
 	if (core->notifier_count && msg)
-		__clk_notify(core, msg, old_rate, core->rate);
+		clk_notify_complete(core, msg, old_rate, core->rate);
 
 	hlist_for_each_entry(child, &core->children, child_node)
 		__clk_recalc_rates(child, update_req, msg);
@@ -2330,49 +2399,29 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
 	return 0;
 }
 
-/**
- * __clk_speculate_rates - speculate all rates in the clk subtree
- * @core: first clk in the subtree
- * @parent_rate: the "future" rate of clk's parent
- *
- * Walks the subtree of clks starting with @core, speculating rates as it
- * goes and firing off PRE_RATE_CHANGE notifications as necessary.
- *
- * Unlike __clk_recalc_rates, __clk_speculate_rates exists only for sending
- * pre-rate change notifications and returns early if no clks in the
- * subtree have subscribed to the notifications.  Note that if a clk does not
- * implement the .recalc_rate callback then it is assumed that the clock will
- * take on the rate of its parent.
- */
-static int __clk_speculate_rates(struct clk_core *core,
-				 unsigned long parent_rate)
+static int clk_notify_parent_change(struct clk_core *core, unsigned long parent_rate)
 {
 	struct clk_core *child;
 	unsigned long new_rate;
-	int ret = NOTIFY_DONE;
+	int ret;
 
 	lockdep_assert_held(&prepare_lock);
 
 	new_rate = clk_recalc(core, parent_rate);
 
-	/* abort rate change if a driver returns NOTIFY_BAD or NOTIFY_STOP */
-	if (core->notifier_count)
-		ret = __clk_notify(core, PRE_RATE_CHANGE, core->rate, new_rate);
-
-	if (ret & NOTIFY_STOP_MASK) {
-		pr_debug("%s: clk notifier callback for clock %s aborted with error %d\n",
-				__func__, core->name, ret);
-		goto out;
+	if (core->notifier_count) {
+		ret = clk_notify_pre(core, new_rate);
+		if (ret)
+			return ret;
 	}
 
 	hlist_for_each_entry(child, &core->children, child_node) {
-		ret = __clk_speculate_rates(child, new_rate);
-		if (ret & NOTIFY_STOP_MASK)
-			break;
+		ret = clk_notify_parent_change(child, new_rate);
+		if (ret)
+			return ret;
 	}
 
-out:
-	return ret;
+	return 0;
 }
 
 static void clk_calc_subtree(struct clk_core *core, unsigned long new_rate,
@@ -3073,12 +3122,9 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
 	if (ret)
 		return ret;
 
-	/* propagate PRE_RATE_CHANGE notifications */
 	clk_notifier_begin_change(&ctx);
-	ret = __clk_speculate_rates(core, p_rate);
-
-	/* abort if a driver objects */
-	if (ret & NOTIFY_STOP_MASK)
+	ret = clk_notify_parent_change(core, p_rate);
+	if (ret)
 		goto runtime_put;
 
 	/* do the re-parent */
@@ -4483,6 +4529,7 @@ static void __clk_release(struct kref *ref)
 	}
 
 	clk_core_free_parent_map(core);
+	kfree(core->notifier_change);
 	kfree_const(core->name);
 	kfree(core);
 }
@@ -4992,6 +5039,15 @@ int clk_notifier_register(struct clk *clk, struct notifier_block *nb)
 	if (!cn)
 		goto out;
 
+	/* Ordinary changes, including orphaning, must not allocate. */
+	if (!clk->core->notifier_change) {
+		clk->core->notifier_change = kzalloc_obj(*clk->core->notifier_change);
+		if (!clk->core->notifier_change) {
+			kfree(cn);
+			goto out;
+		}
+	}
+
 	cn->clk = clk;
 	srcu_init_notifier_head(&cn->notifier_head);
 
diff --git a/include/linux/clk.h b/include/linux/clk.h
index 46cd175c8bfa..e3f422246992 100644
--- a/include/linux/clk.h
+++ b/include/linux/clk.h
@@ -30,8 +30,9 @@ struct of_phandle_args;
  *
  * ABORT_RATE_CHANGE: called if the rate change failed for some reason
  *     after PRE_RATE_CHANGE.  In this case, all registered notifiers on
- *     the clk will be called with ABORT_RATE_CHANGE. Callbacks must
- *     always return NOTIFY_DONE or NOTIFY_OK.
+ *     the clk will be called with ABORT_RATE_CHANGE, even if an earlier
+ *     notifier stopped PRE_RATE_CHANGE before their turn. Callbacks must
+ *     undo only preparations they made and return NOTIFY_DONE or NOTIFY_OK.
  *
  * POST_RATE_CHANGE - called after the clk rate change has successfully
  *     completed.  Callbacks must always return NOTIFY_DONE or NOTIFY_OK.

-- 
2.53.0

