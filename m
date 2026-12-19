Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720111;
	b=QZIPKFT/cP3XnOHyLVr6D0mWC67oy/+ccFw3UBcJPN7hVPqUYKYHOnDLmLmKDIhBEAtn
	 g5NLm4IM2O2b89R4idy98r2qMhWQdeXPuVrzF0ooxlI5VVgZ4pj4v9Sd3NTt5zjOIDaMV
	 3Rg5h6e6bHkyp1vl8f6GG4e39nP0YTGcmL24AmvM1lE/8KGY0UowDEbjij/TSilqop6xt
	 u+OTlki595b0JcaQOnCysB5LNywl8KYiccIH0rFYeRliR3bj9CG10SJgCldd6X9ohdVPQ
	 7ddjd/pTY3t1y4oS2nylvrhDeM4lyyqkHFIxBAojt/BWByIskUQj+7YJW26VLLfwJoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=iVQM4x+kBt78s6tInipVRY5O/JpagQr9ae/M6g2V+vs=;
	b=vUVaki2iVpvMXgv1KYwrYwenmZ7/v1qnBrz0flzys7pdMRdrnOu9wPOsY0LQJYy2xR7B
	 k1lPgoGsyQgpE7+iyl/UlE1v9Rf4flf5onYeVAChAEiuA0f4Y5c1NATGJEWf7JAcFJNBR
	 vxuTBa+mxAhExItboK9v7iNlvJHhte0wl4MKzI2yZqn4ON6OjCG4w8WFGFm7tLxi7zi4l
	 ye6CgGsacLKeOzxIOqnROvzeWkcf18II9c+miceavboTV/aZrjMNbuw10TlSt1KSqAZnU
	 16btVEkbp4IWX2nzJ49EdQX+5p1LYxCxAHjcxgTDB6bCoe+arfPPfpzq4F4eQ7kU4Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfdvvhGS;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC4A606A336
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC4A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfdvvhGS
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-48eee44b908so1930835fac.1
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 14:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720110; x=1798324910; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iVQM4x+kBt78s6tInipVRY5O/JpagQr9ae/M6g2V+vs=;
        b=dfdvvhGSHVphNAdFPii6OVQOM5BK1o2k/cCHzJf+zeUFCmlQZrUawmmeGC3fsHbO8X
         LUxEk7ZNMAo7pzBT5IP626As5HqfEKQqiz4P2rXTlkCimEGnt86qe7vjM32yqnMq58Zg
         SAVH3XvY6nmdF7d2wU9iZLWPofBDXiM/AlJteJd/fmCqK1xPibDfI64jzkdUJRnVVr6z
         5y+7Z40F+kAiY3/wQv3y3dH5jr+FgMFXd+xunXs4Xv/McZBsEj+BBQj0MypiTTwfHsP2
         b2GpEYpfVo3DcVKY8JUSxIOHaVT8h38a8j/QXF43FVQZZD144na6XaaICDr5RwjDVnpn
         SeMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720110; x=1798324910;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iVQM4x+kBt78s6tInipVRY5O/JpagQr9ae/M6g2V+vs=;
        b=nxncomDhTqYoXydQyE+y9oleFIdovKFU5ABMVQ2f/6Sk9ZewmITDQlO0cybmI2GT0y
         HoJ1OuCtdSHgErwDn9drdhuAVGNy6mdcaqwyCH3Armf0JFD4lZmdHL9JAAzGKpYQSx35
         E/D/nYKgOi5AZPlW7wZyk1TkiQcEgdI0yNtiVL92NVOnfHGVKC08eL1CwKHWredbAuCX
         +awRPyh0/fAd9T9gyAnTK0hnZ7SGNkCvRlvG+bfuGzTKVZ759m70ASQ7uRoJ/SNKCVIZ
         6BvxxPNAo79XsaFDtMDR8Q5AmTzwPuI4wMLa1XZzecyaiyE7CNFHRq9dSMAAK8UMx6Ud
         UacQ==
X-Gm-Message-State: AB4q+uFMyB17Nq3iAb9yoiOwAthp6ljpdqIxrREp9s3xt+4fuGN1uXXC
	ZrI7Rr5Cor4wlqV+b+RUiTa2MrzOlwbWTm1ZGYi0OE7ghQ4ai/l5dcJk
X-Gm-Gg: AZFdTZcJgFp5CZxmbxIPF/zeu6K8+f9q4ihfsgRw0LNqRsnvRLlAchGfXuwuzoC2IKC
	CbMnltzGAwXQVd6s/Yl65oq2OcTVUOO+BeLNy9j7m0UbnzYrl2W3p4Vd6LZmG1KF1770ln/wRbO
	qW9vCKHzpuoWoVAfS3s+0iMQKqViEYsLzy5Fk5FZMIzPtPhXO14aHbGKxWLPbyQEgSVSc5Hjvuu
	HxvZmosQ7x4RqRG4ByzT8UKOF/kHbM+Z5U0sH2y80wh97w27T+zwa+JIZNsAo8dLzJJ21+oOJtO
	hAFD7EiX6iiOxnBqvzC4q56iGlYfnbo5V0JAP8tU2McBpbYUHi/InFw9krO9wdYqKbSjsD9j9s6
	DhnBYPdDnBFc0BwKizl1hGXkPgu/hyifTeAsTRAcznM9Ip7jnJJ+Cbln5FVBtQWFd7MzTMAqIe2
	3XmS9QmZ+QtWhCsZx8FDy2MOGfBFbk/71uWZDc82f7BUOhTpmmegY9K6qFs29zYXMlg9UjvjCjw
	lYoAkSHny7wowTTa2V/p9zG5OJRnxvQSUowmQok50hc/qv5bYulDG+WclxI1SEAnNFTxd5GsLOS
	Z8i4OpQS4YYKGJiLG7CNi7ksCdA96YuJd4s7CNvF+bo59Tvnj+J54l0g6Usz9FxMFKlVZzsRg84
	WJwT/FQ1C/d46B63w/3liRz+nzdFtB/ClSgOLnmtCLJ4QKbMm/1ib04Skg8gZ+cgZDMj6om94QB
	HKbPYFZs8o/gHYfumSmKNuTMxFDdJkGInjcsa81yXsjwEsZcSdKrjAqj8mDyxMhknhxUxF+iKrY
	a0j
X-Received: by 2002:a05:6870:80c7:b0:4af:e128:18dc with SMTP id 586e51a60fabf-5121c650c04mr2215221fac.42.1797720109919;
        Sat, 19 Dec 2026 14:41:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:34 -0700
Subject: [PATCH v5 03/25] clk: let notifiers match completion to their
 preparation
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-3-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
X-Mailer: b4 0.17-dev

A PRE notifier may veto before its peers have run, but ABORT starts
again at the head of the chain. A driver which has to save hardware
state or hold a lock across the change cannot infer from ABORT alone
whether it prepared. A per-driver boolean is also ambiguous: a
nested change may be aborted while the outer preparation is live.

Identify each synchronous clock change under the prepare lock. Let
interested callbacks reserve a zero-initialized guard after validation
and release it only on completion of that same change. Reject a second
reservation while its owner is on the active call stack, including
nested requests for identical rates. Give an unsolicited reparent POST
its own context. Document the previous and resulting rates passed to
POST. Notifier ordering and return values are unchanged.

Cc: Russell King <linux@armlinux.org.uk>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/clk.c   | 75 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 include/linux/clk.h | 68 +++++++++++++++++++++++++++++++++++++++++++++---
 2 files changed, 139 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4f6396725057..305119655933 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1878,6 +1878,69 @@ long clk_round_rate(struct clk *clk, unsigned long rate)
 }
 EXPORT_SYMBOL_GPL(clk_round_rate);
 
+/* The prepare lock serializes changes, but permits nesting by its owner. */
+struct clk_notifier_context {
+	const struct clk_notifier_context *parent;
+	u64 cookie;
+};
+
+static const struct clk_notifier_context *clk_active_change;
+static u64 clk_change_cookie;
+
+static void clk_notifier_begin_change(struct clk_notifier_context *ctx)
+{
+	lockdep_assert_held(&prepare_lock);
+	ctx->parent = clk_active_change;
+	ctx->cookie = ++clk_change_cookie;
+	if (!ctx->cookie)
+		ctx->cookie = ++clk_change_cookie;
+	clk_active_change = ctx;
+}
+
+static void clk_notifier_end_change(const struct clk_notifier_context *ctx)
+{
+	clk_active_change = ctx->parent;
+}
+
+bool clk_notifier_is_prepared(const struct clk_notifier_guard *guard,
+			      const struct clk_notifier_data *data)
+{
+	const struct clk_notifier_context *ctx;
+
+	lockdep_assert_held(&prepare_lock);
+	if (guard->cookie) {
+		for (ctx = data->context; ctx; ctx = ctx->parent)
+			if (ctx->cookie == guard->cookie)
+				return true;
+	}
+
+	return false;
+}
+EXPORT_SYMBOL_GPL(clk_notifier_is_prepared);
+
+bool clk_notifier_prepare(struct clk_notifier_guard *guard,
+			  const struct clk_notifier_data *data)
+{
+	if (!data->context || clk_notifier_is_prepared(guard, data))
+		return false;
+
+	guard->cookie = data->context->cookie;
+	return true;
+}
+EXPORT_SYMBOL_GPL(clk_notifier_prepare);
+
+bool clk_notifier_complete(struct clk_notifier_guard *guard,
+			   const struct clk_notifier_data *data)
+{
+	lockdep_assert_held(&prepare_lock);
+	if (!data->context || guard->cookie != data->context->cookie)
+		return false;
+
+	guard->cookie = 0;
+	return true;
+}
+EXPORT_SYMBOL_GPL(clk_notifier_complete);
+
 /**
  * __clk_notify - call clk notifier chain
  * @core: clk that is changing rate
@@ -1901,6 +1964,7 @@ static int __clk_notify(struct clk_core *core, unsigned long msg,
 
 	cnd.old_rate = old_rate;
 	cnd.new_rate = new_rate;
+	cnd.context = clk_active_change;
 
 	list_for_each_entry(cn, &clk_notifier_list, node) {
 		if (cn->clk->core == core) {
@@ -2575,6 +2639,7 @@ static unsigned long clk_core_req_round_rate_nolock(struct clk_core *core,
 static int clk_core_set_rate_nolock(struct clk_core *core,
 				    unsigned long req_rate)
 {
+	struct clk_notifier_context ctx;
 	struct clk_core *top, *fail_clk;
 	unsigned long rate;
 	int ret;
@@ -2602,6 +2667,7 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 		return ret;
 
 	/* notify that we are about to change rates */
+	clk_notifier_begin_change(&ctx);
 	fail_clk = clk_propagate_rate_change(top, PRE_RATE_CHANGE);
 	if (fail_clk) {
 		pr_debug("%s: failed to set %s rate\n", __func__,
@@ -2616,6 +2682,7 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 
 	core->req_rate = req_rate;
 err:
+	clk_notifier_end_change(&ctx);
 	clk_pm_runtime_put(core);
 
 	return ret;
@@ -2920,9 +2987,14 @@ static struct clk_core *__clk_init_parent(struct clk_core *core)
 static void clk_core_reparent(struct clk_core *core,
 				  struct clk_core *new_parent)
 {
+	struct clk_notifier_context ctx;
+
 	clk_reparent(core, new_parent);
 	__clk_recalc_accuracies(core);
+	/* This standalone POST does not complete an enclosing PRE. */
+	clk_notifier_begin_change(&ctx);
 	__clk_recalc_rates(core, true, POST_RATE_CHANGE);
+	clk_notifier_end_change(&ctx);
 }
 
 void clk_hw_reparent(struct clk_hw *hw, struct clk_hw *new_parent)
@@ -2956,6 +3028,7 @@ EXPORT_SYMBOL_GPL(clk_has_parent);
 static int clk_core_set_parent_nolock(struct clk_core *core,
 				      struct clk_core *parent)
 {
+	struct clk_notifier_context ctx;
 	int ret = 0;
 	int p_index = 0;
 	unsigned long p_rate = 0;
@@ -2995,6 +3068,7 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
 		return ret;
 
 	/* propagate PRE_RATE_CHANGE notifications */
+	clk_notifier_begin_change(&ctx);
 	ret = __clk_speculate_rates(core, p_rate);
 
 	/* abort if a driver objects */
@@ -3013,6 +3087,7 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
 	}
 
 runtime_put:
+	clk_notifier_end_change(&ctx);
 	clk_pm_runtime_put(core);
 
 	return ret;
diff --git a/include/linux/clk.h b/include/linux/clk.h
index c4c55c91cb83..46cd175c8bfa 100644
--- a/include/linux/clk.h
+++ b/include/linux/clk.h
@@ -15,6 +15,7 @@
 
 struct device;
 struct clk;
+struct clk_notifier_context;
 struct device_node;
 struct of_phandle_args;
 
@@ -62,16 +63,22 @@ struct clk_notifier {
  * @clk: struct clk * being changed
  * @old_rate: previous rate of this clk
  * @new_rate: new rate of this clk
+ * @context: private to the clock framework
  *
- * For a pre-notifier, old_rate is the clk's rate before this rate
- * change, and new_rate is what the rate will be in the future.  For a
- * post-notifier, old_rate and new_rate are both set to the clk's
- * current rate (this was done to optimize the implementation).
+ * For PRE_RATE_CHANGE, @old_rate is the current rate and @new_rate is
+ * the proposed rate. For POST_RATE_CHANGE, @old_rate is the previous
+ * rate and @new_rate is the resulting rate.
  */
 struct clk_notifier_data {
 	struct clk		*clk;
 	unsigned long		old_rate;
 	unsigned long		new_rate;
+	const struct clk_notifier_context *context;
+};
+
+/* Zero-initialize one guard per notifier that holds state across a change. */
+struct clk_notifier_guard {
+	u64 cookie;
 };
 
 /**
@@ -91,6 +98,41 @@ struct clk_bulk_data {
 
 #ifdef CONFIG_COMMON_CLK
 
+/**
+ * clk_notifier_is_prepared - check for an outstanding preparation
+ * @guard: the notifier's guard
+ * @data: current callback data
+ *
+ * Return: true if this notifier owns state for the current change or one
+ * of its enclosing changes. Only use the guard helpers from the callback.
+ */
+bool clk_notifier_is_prepared(const struct clk_notifier_guard *guard,
+			      const struct clk_notifier_data *data);
+
+/**
+ * clk_notifier_prepare - reserve a notifier's state for this change
+ * @guard: the notifier's guard
+ * @data: PRE_RATE_CHANGE callback data
+ *
+ * Call after validation and before changing state.
+ *
+ * Return: true on success, false if a change is already being handled.
+ */
+bool clk_notifier_prepare(struct clk_notifier_guard *guard,
+			  const struct clk_notifier_data *data);
+
+/**
+ * clk_notifier_complete - release a matching PRE_RATE_CHANGE reservation
+ * @guard: the notifier's guard
+ * @data: current callback data
+ *
+ * Call on POST or ABORT, or before vetoing a failed preparation.
+ *
+ * Return: true only for the change for which this notifier prepared.
+ */
+bool clk_notifier_complete(struct clk_notifier_guard *guard,
+			   const struct clk_notifier_data *data);
+
 /**
  * clk_notifier_register - register a clock rate-change notifier callback
  * @clk: clock whose rate we are interested in
@@ -247,6 +289,24 @@ void clk_restore_context(void);
 
 #else /* !CONFIG_COMMON_CLK */
 
+static inline bool clk_notifier_is_prepared(const struct clk_notifier_guard *guard,
+					    const struct clk_notifier_data *data)
+{
+	return false;
+}
+
+static inline bool clk_notifier_prepare(struct clk_notifier_guard *guard,
+					const struct clk_notifier_data *data)
+{
+	return false;
+}
+
+static inline bool clk_notifier_complete(struct clk_notifier_guard *guard,
+					 const struct clk_notifier_data *data)
+{
+	return false;
+}
+
 static inline int clk_notifier_register(struct clk *clk,
 					struct notifier_block *nb)
 {

-- 
2.53.0

