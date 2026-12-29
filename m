Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506118;
	b=E3m8PnTP+Qt7dN4KANlxJoGEx21vnKm2f5AzZ8VIudP4U4lNSdd4s+troxQsebP4ZmcC
	 F4iPC93YQr4+pKUc3JOKiJfS69eJrBKvvvdbqOm07sdzKwfnpnlL1OqbBsBa+fccY/ATu
	 yMj4wlHSqOqHam80344WJQX5X18HRu6M0lmu+YdR5/TjOutHKdjcky/epThSwZGFy4bVD
	 2TnaAG48xHrtm+jOI2eqL5ZHP9nMLRCQdyCNTuWyUkJOhreCkwQQa4GrfFoI04ZNVjFs7
	 mC2VTcT9ydju2XzYV5eZxNaVXSHTY56DF6u+rg3XhankpyJxBMwnD/5t5Z5L/+cLXQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=QSAd8AIuB7HDKFi7wCcRdcTxElPUxv5mZOQBYpY3C1k=;
	b=f88iV/FOk8BG7ieu3s7cSX87EYS4N5YjRnlSUoMyLw4S5ZuPvwBMQiLBklZSavvQKAmO
	 wr9kFmHAkAin8jxAy7ApGytxX8VDYItq4mx6Yy7YKo0dm+tDR4EGS1E9vWXJurX+bcjMY
	 NnJPgrQpqS40QlBpXB4BUclHE+IfoRN/YzY4+4O+xLcBTM2FYsbow9AM0YX5+D6UdkYFW
	 OzFk8Fz+JwDA/JDPuAtXwCzGApn2iMAYRU1Ki+xuhQDI7o14nsZFmylhCecADGvV3d7y6
	 TloSWMDkIdm8ZvVDnI8oC0I1d3esZOjOEc45kzXQcG6tQIDkg6OrS9GxBMIRkjX2Qag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kU38O8Lt;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A4C606A6A8
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A4C606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kU38O8Lt
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-73d0b393271so3263810eaf.1
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 17:01:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506117; x=1799110917; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QSAd8AIuB7HDKFi7wCcRdcTxElPUxv5mZOQBYpY3C1k=;
        b=kU38O8Ltbk32zE+j0/W279Z33wEMyj++tNLBqByjZocz743h3dfxtyB8t5My8KfqPG
         gteI+PXrsEbZv2VZxNOXGvhSNqv/5XgGmJH9qGgAICdPKRz6/6dOQwACaf6uzrW7XALq
         xMv0r2hHYL/TvsF7GiXXw776kBBxXCnAH8AWynq9tKKOEID6M89+AaKANEMJmPJALnFZ
         amspbtXzsp3agZQQ6RqWDaQ634vhlToXZcnIqI8h8mWmAd9QUbXYl/ftNO7VASTjJ1vZ
         nEO8zo5ihtDf+O0ERj5XA9AYWJcha0Heb3zBNWCEkR/XZ7+jaZCW8pQgH0v0qzo8eKCW
         G79A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506117; x=1799110917;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QSAd8AIuB7HDKFi7wCcRdcTxElPUxv5mZOQBYpY3C1k=;
        b=Vy+sRxEfht5IdGKq7upKGu1zqxPc86SFEH6mRSybUiEzmznxNK4QfWnO4a8wDFk3oN
         DbjOy0jUpE8sEy2akM8R7EKCC2R9rUH2shlBKC29crebEzq1EzQ+bYbWsE7Z4Cz8sTst
         VCaupp4CH5VZGmqVVe2iTIrL2UlYvtBWIqTpgyI6zTfpEvPV6Ct6cb/Uzo0YhleMa5k+
         kNkZ2uU6OHv1tsDKSOnRKSeJ2FG7C2ueDsGsTZi0h1JaHjMRVUM737Omi3GpceIsGX2Y
         iDbjU4nT/grbOAICDc0OUJP9a4AptG6eLMaYlVyGRT0Hv3OMR+7N8RNK2UBnkzVKZd6s
         Cy/w==
X-Gm-Message-State: AB4q+uF81F9UUQvIqqrv+C6msSjiqnKqR8IyKyTs1i1Ydh+81AJOxXaQ
	RjaxdpiitFXHo+GhA7x/d37/k0mBrH15k0UhcYseOVd5bQ1Eey5PscYO
X-Gm-Gg: AZFdTZfqAeh8c5NIaahlDH3TGzfiUsD10c5nCXGQ+H0hBE3F3ynxgkCMr0SGlmFCUbA
	cCDUTMmXIVTeGSR0j+7U68e6yaIbqUuZmfs87JM32mPbB0rTeMWJYKhUydH7QodIKxGBdPREmgy
	DNxQcAPgzPxMWam8queCmcPyltQi2HULkz9lhesKc/sR+7gG2vjeVWooMMymgIzTh1g2Omfx1F9
	3FUBdrotIhg/2/rVMfA/uyEvU+7U6WgDqF3Gy1Q3BYbIPJDVj2BnB1prCPfyCAPFX5NhXfAGCaO
	PskGpoJYReUgUF1O3+2BgOvkV7mWSf10BRyFaTT5cEqsnxTLrQxat2/PEAnDNPdhzpb7y6XzaO7
	FUqJ2G5up+zmxHac+LlhrUVCcDxDcuv3mFZxZIM9iEh0kFxaqHIUiDIDgkpGqmBaz+QMYh8kZzQ
	ERLD2+TLM+8/LApVE6IgkIsIk1VLKXoqE3hWgIfigD4KTg4O9p24Fhei8LAs1v/wWE2HfShGXub
	wGCQuEcqjgMP1edWOzcIdTyZ307ZHLnNMoCN7TFZps8XAq+c8EK4d9HtkVvAXqZMdw0ZId4prwX
	d8U4QVALwaJbZJvtsT+RdfETUikI6Cc0utrY4O7bDfL5AMJ6OC2bygwRhl86fxsb60mtg3+bL9D
	PBlm8eFdB1i0TQtpzxSUaQkql/RBlT32FJxCj7gqLDyl3eXPza7Nmt4TTCdqsEU69vNW6FW4sdf
	lf6KAL6IFLuYRBCsMqVGYydeNFPg1Z96639dt/+9f2KWk7wEM59LAgtXHYVDD7ICxJQgKZPhlWM
	fksG11TJVSlcnTCVFev3hhvFA==
X-Received: by 2002:a05:6820:221c:b0:71b:df4:1b35 with SMTP id 006d021491bc7-74229d337a4mr12609181eaf.49.1798506116963;
        Mon, 28 Dec 2026 17:01:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:26 -0700
Subject: [PATCH v6 19/25] clk: send abort notifications when a parent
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-19-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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

When the provider's set_parent() fails after PRE, recalculating rates
before ABORT uses any temporary dividers installed by the notifiers.
The callbacks then receive incorrect rate pairs and the core caches a
rate that can remain wrong after the callbacks restore their dividers.
The recalculation also overwrites each clock's last requested rate
with its current rate. If a child is running at a temporary maximum,
lifting the limit then leaves it at that maximum instead of restoring
the rate its consumer requested.

Record each notified clock and its current and proposed rates before
calling PRE. A notifier can select a temporary divider, so recalculating
the proposed rate on abort could turn an increase into an apparent
decrease. Keep these records separate from the rates staged by
clk_set_rate().

Keep stopping PRE at the first veto. Remove each record when the
provider change completes. On a veto, unwind the pending records in
PRE order, including the vetoing clock, then return -EBUSY without
changing cached or requested rates. If the provider fails, use the
same saved rates for ABORT, then recalculate the restored subtree
without sending another notification or replacing the requested
rates. Only a successful switch should update those requests.

As on the rate-change path, each ABORT chain starts at its head, so
a callback after the veto on the same clock can receive ABORT without
having seen PRE.

Reserve the first change record under the prepare lock alongside
the notifier chain. Ordinary parent changes, including orphaning
children, then need no allocation. A nested change gets a separate
GFP_NOWAIT record if the first one is busy. If allocation fails,
unwind only the notifications already made for that change and
return -ENOMEM.

Fixes: b2476490ef11 ("clk: introduce the common clock framework")
Fixes: cb1b1dd96241 ("clk: Set req_rate on reparenting")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Russell King <linux@armlinux.org.uk>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/clk/clk.c   | 167 +++++++++++++++++++++++++++++++++++-----------------
 include/linux/clk.h |   8 ++-
 2 files changed, 118 insertions(+), 57 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 69872f2f9bf3..6b976a6a86b6 100644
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
@@ -2089,12 +2158,9 @@ static void __clk_recalc_rates(struct clk_core *core, bool update_req,
 	if (update_req)
 		core->req_rate = core->rate;
 
-	/*
-	 * ignore NOTIFY_STOP and NOTIFY_BAD return values for POST_RATE_CHANGE
-	 * & ABORT_RATE_CHANGE notifiers
-	 */
+	/* ignore NOTIFY_STOP and NOTIFY_BAD for POST_RATE_CHANGE */
 	if (core->notifier_count && msg)
-		__clk_notify(core, msg, old_rate, core->rate);
+		clk_notify_complete(core, msg, old_rate, core->rate);
 
 	hlist_for_each_entry(child, &core->children, child_node)
 		__clk_recalc_rates(child, update_req, msg);
@@ -2330,49 +2396,29 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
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
@@ -3073,27 +3119,30 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
 	if (ret)
 		return ret;
 
-	/* propagate PRE_RATE_CHANGE notifications */
 	clk_notifier_begin_change(&ctx);
-	ret = __clk_speculate_rates(core, p_rate);
-
-	/* abort if a driver objects */
-	if (ret & NOTIFY_STOP_MASK)
-		goto runtime_put;
+	ret = clk_notify_parent_change(core, p_rate);
+	if (ret)
+		goto end_change;
 
 	/* do the re-parent */
 	ret = __clk_set_parent(core, parent, p_index);
 
-	/* propagate rate an accuracy recalculation accordingly */
 	if (ret) {
-		__clk_recalc_rates(core, true, ABORT_RATE_CHANGE);
-	} else {
-		__clk_recalc_rates(core, true, POST_RATE_CHANGE);
-		__clk_recalc_accuracies(core);
+		/*
+		 * Let ABORT restore temporary dividers before refreshing the
+		 * rate cache. The parent didn't change, so keep the requests.
+		 */
+		clk_notifier_end_change(&ctx);
+		__clk_recalc_rates(core, false, 0);
+		goto runtime_put;
 	}
 
-runtime_put:
+	__clk_recalc_rates(core, true, POST_RATE_CHANGE);
+	__clk_recalc_accuracies(core);
+
+end_change:
 	clk_notifier_end_change(&ctx);
+runtime_put:
 	clk_pm_runtime_put(core);
 
 	return ret;
@@ -4483,6 +4532,7 @@ static void __clk_release(struct kref *ref)
 	}
 
 	clk_core_free_parent_map(core);
+	kfree(core->notifier_change);
 	kfree_const(core->name);
 	kfree(core);
 }
@@ -4992,6 +5042,15 @@ int clk_notifier_register(struct clk *clk, struct notifier_block *nb)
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
index 46cd175c8bfa..30c3d2d60f74 100644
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
@@ -67,7 +68,8 @@ struct clk_notifier {
  *
  * For PRE_RATE_CHANGE, @old_rate is the current rate and @new_rate is
  * the proposed rate. For POST_RATE_CHANGE, @old_rate is the previous
- * rate and @new_rate is the resulting rate.
+ * rate and @new_rate is the resulting rate. For ABORT_RATE_CHANGE, both
+ * rates are the same as in PRE_RATE_CHANGE.
  */
 struct clk_notifier_data {
 	struct clk		*clk;

-- 
2.53.0

