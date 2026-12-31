Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678467;
	b=jLuIGH5Mjb139M9NQ/QFK4W6mwNrUOgl+O7KPY9GBtqyAI0VurXe9koMVafsqa/st1XC
	 MuC+Z1CW6JL4bjftFEMScvPrlI+17z10uE1nYILW4Igps6MRx19vx/Q6LhFaS7XCLvoN/
	 1CKUxXpf2EAoth+bcGx5XL7BcaYA3+BMJdDgOZ3uwe5IuIfAP424A3WtKcjhDdN7mrdA+
	 pSpKiNJzi9HPcW75igHsBmutPM/EC9+TdAbSYUML8X85xsfkxPjUtr0wtt+h7auM6BfNq
	 Kwt6fwBVHzJi47SXF4CLs2qd3r9nVg7XmbOgBeN5rieMOgLf1AOyGJ3cNex8auizEfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ySUgB6r6+c2Fs24xG82S7ZKV2uxc+m9opwPWOrf6mt0=;
	b=O2emajKODBzJTbnXcRd0Ga1vlYE9wowKtapEKMSa/oYdTBEB9/KYjOSJqVV8ufX1OyCn
	 vVZgf98dhmHc5ONR4lA+0nniVkCOf6FUy5d44xfGpBua51lj1t9RKtRfVGYToaNOj88gr
	 pjcG7Jh18++E8fgMG6/EjQbX0NwfNr2WqKlBzVKzm/F3rzdq6f7UMh84Lwysp8kapr+ZL
	 /ksbsENYfwMhk+HKDMBdBAPSW9MCX49XjuSUg8L/bZQMVaqSr5EH2Bz78O/+buJE2wmna
	 cUv3ZWfCtcAwI2A6Du9zQ0u+cQoZO0GYjzol8iIOJPkgzaveVnSW8YfnSmkrGYIVqFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k5KRisgS;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87642606A6A8
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 00:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87642606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k5KRisgS
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-58e8424db08so1493848b6e.3
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 16:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678465; x=1799283265; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ySUgB6r6+c2Fs24xG82S7ZKV2uxc+m9opwPWOrf6mt0=;
        b=k5KRisgSqguNZCFPgOlGW3SSVkMwwUTqOhj8/c9ueMg5iTGd48nRBKqXy8w/f0OIug
         Z8uqeYuMQja+VJq3pIxFJSfuYam8vIonIJ5Xgt4y3gLKapi+b6r/OJrOXaBhsZzAgJFK
         FebZYCxvBC8Enfq/4XF+N2FENjKZsLKxzDKWz63bLKjC2LyAG6eRxFZroVMpZ0ucB/bo
         +SfTqLGIp5CstEwb/yYIIiJqY2T4PtA1IHoh32/PofC8l3DUUexRcOK1xHoh1SSsV9O+
         0z+W8oypSooqOMf7fCXS6VdlfRkZl1lNgILFR4pttlCweTDx+KcKgjw5g8lw0FkKBOvC
         fy7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678465; x=1799283265;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ySUgB6r6+c2Fs24xG82S7ZKV2uxc+m9opwPWOrf6mt0=;
        b=pP/EUsYsvbifOfcwKa/elB2Mp9iieCemH5PR9DkN+hs3ZAIJ8hEAJ8C7B5Nmsa8yzK
         69KP0bdM2RuiCzTtTgYtWEuJbx67sdJZ1s7FMoMx5djqowE4BV8i8SSvrY5ech5wNz6v
         Gk308GvcVSeROtxtE9RMj7QAGWMF2tzfq4O2Jtbqevpj88ZQTYuPkO+SxkKzkn2rM9CO
         bRx7aHZ9u98D0wb2QNeofGYCCEo13Pjbxd2p70wvK3Wz86Qsw2cv4azcwcA+PuZT4u7i
         6prQMFHxCA89jdCJzSU3vIdL/mGAd8XJaIPhOEHgkU8X4i6dDBQ4mqOHV0hZEXYMfjA7
         0r4w==
X-Gm-Message-State: AB4q+uHMNjMJXJND8oaAnGZKJs/tF7MksexikuilMM/mmsZamsNGTd23
	qmyWNg2VRf9NV0WzE60BD7YPjfn3Qm4NaxYGK3Ih7eSIO0413f9H5Exk
X-Gm-Gg: AZFdTZdRsMqjNtO7RHHADM+yGotM94AhOViGSMz0SMlBmkpeAMQ1Bf6ISU4uCd/BAiX
	9PnTpRAIWXaSkybtvDw+B+fhBflQcFebXbGrLVR4Mr1WKf0wTtzXvnyXPMXIJgWWaGCTUtlkKLz
	f9zT6a98rPX1klYuVrbH6oTCdmeWB0hLvmLUEIUHz56TKC2GMw5edhLgMguqxunyt5RviGUKN41
	DnjEzG7oia6BI9Nuq3VtD4IVTENRx53vJ9DKIVS9QnSKY1XF84dkmECS3Q8ucDxmOqx0D1uqIPr
	KfyY3gogp0xjrOYrIQHwmhqhUsEbDedbek30xFlLbPTjRdEUqoQytKoeapp38w1olWjeDnDocyb
	x7jpvmgQvggp954phZanbr30KvrIMGBbC7KZLi4hsF+08Gl7lB7xdQoeSbFvEGDp+olisLKS9cq
	A+hHxXWL9Kj+LpwOVtfI8xPClt3Sz0q7Bq/bRyN24CkgvAJcFdvxfzkYj74t+sTrmqig47XpbSp
	LJe8QynYidRBSAH48/3HU8qXD1hb7l/DyQ0QMvvTebfv7rMZQQZOQ0T++FgcS+RgHMDS3qHsvyn
	QtKY3mhuHZ3Kc1ZDQNLJonhvqnzKQx9LYFnT8igia6ELJgOZoczq6YM9yIHbTePD6eMzORu13LV
	9emQ7QLTefde8ldER6GgJobndzxoA9lB7ig2VfJslpDsiBJgWyqd+VuoI6QClxnCMJHcdzhX1dc
	idFsd8aPp8eN1oL9WSKUpPiOKPhAOO+zzD9hYscmA6SWOli6EOxEo9guUbrbXhU+j5jATmlwAu5
	5c=
X-Received: by 2002:a05:6808:e86:b0:595:8589:aae4 with SMTP id 5614622812f47-5958589adf5mr7393566b6e.41.1798678465533;
        Wed, 30 Dec 2026 16:54:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:47 -0700
Subject: [PATCH v7 20/25] clk: Finish pending notifications when a rate
 change skips POST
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-20-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Thomas Gleixner <tglx@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
 Russell King <linux@armlinux.org.uk>
X-Mailer: b4 0.17-dev

If a provider ignores a rate request, clk_change_rate() skips POST.
A notifier that ran PRE can then keep a lock or temporary divider
across the next change. If an intermediate provider fails to resume
after its parent changed rate, the remaining subtree also skips POST.
Draining its PRE as ABORT restores a divider for the old input even
though the parent has changed, and clk_set_rate() returns success.

Save the proposed rates as for a parent change. Retire a record when
its clock gets POST and send ABORT to the remaining clocks before
leaving the change. This also pairs a veto with the original PRE walk
instead of walking a potentially changed tree a second time. Stop PRE
at the first veto, as for a parent change. Later callbacks cannot make
the failed request succeed; asking them to drain active transfers only
adds further waits under the global prepare lock. Complete every
preparation already reached with ABORT.

A provider can reparent and refresh a descendant's cached rate before
the outer rate-change walk reaches it. Comparing against that already
refreshed rate would suppress the outer POST and then drain a successful
PRE as ABORT. For a clock prepared in this change, compare the final
rate against the old rate saved by its PRE. A standalone nested POST
cannot complete the enclosing preparation.

Save the parent rate at PRE as well. A notifier can increase a divider
to compensate for a faster input, leaving the output rate unchanged.
Send POST with the actual output rate in that case. ABORT would
restore the old divider under the faster input and leave the cached
rate out of sync with the hardware.

Before changing rates, hold runtime-PM references on the providers
between the changed ancestor and clocks that ran PRE. Return a resume
error while the parent still has its old rate, and release references
already acquired on the failed path. Keep the references through POST
or ABORT; nested changes borrow them. Reuse the requested clock's
existing reference and keep the usual small set of providers on the
stack. Mark held references on each core under the prepare lock so
nested requests borrow them in constant time rather than scanning
the enclosing reference lists. Save and restore the requested clock's
prior marker around its direct reference. Skip already-held references
before growing the collection vector, so a borrowed reference cannot
force an allocation or fail an otherwise inline plan. Only write the
direct-request marker on runtime-PM providers; clocks without runtime
PM have no reference to lend to a nested request.

Reject a new reservation until the notifier releases the old one.
This keeps an incomplete preparation from being silently overwritten.

Fixes: b2476490ef11 ("clk: introduce the common clock framework")
Fixes: 588fb54b0cc5 ("clk: Manage proper runtime PM state in clk_change_rate()")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Russell King <linux@armlinux.org.uk>
---
 drivers/clk/clk.c   | 188 ++++++++++++++++++++++++++++++++++++++++++----------
 include/linux/clk.h |   9 ++-
 2 files changed, 160 insertions(+), 37 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 74f8cf167913..76281ada4ee5 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -69,6 +69,7 @@ struct clk_notifier_change {
 	struct clk_notifier_change *outer;
 	const struct clk_notifier_context *context;
 	struct clk_core *core;
+	unsigned long old_parent_rate;
 	unsigned long old_rate;
 	unsigned long new_rate;
 };
@@ -101,6 +102,7 @@ struct clk_notifier_change {
  *                     `clk framework flags`.
  * @orphan:            True if this clk is currently orphaned.
  * @rpm_enabled:       True if runtime power management is enabled for this clk.
+ * @rate_pm_held:      Runtime PM reference held by a rate change.
  * @enable_count:      Reference count of enables.
  * @prepare_count:     Reference count of prepares.
  * @protect_count:     Protection reference count against disable.
@@ -145,6 +147,7 @@ struct clk_core {
 	unsigned long		flags;
 	bool			orphan;
 	bool			rpm_enabled;
+	bool			rate_pm_held;
 	unsigned int		enable_count;
 	unsigned int		prepare_count;
 	unsigned int		protect_count;
@@ -1889,10 +1892,21 @@ long clk_round_rate(struct clk *clk, unsigned long rate)
 }
 EXPORT_SYMBOL_GPL(clk_round_rate);
 
+#define CLK_RATE_PM_INLINE_REFS 8
+
+struct clk_rate_pm_context {
+	struct clk_core *inline_refs[CLK_RATE_PM_INLINE_REFS];
+	struct clk_core **refs;
+	unsigned int count;
+	unsigned int capacity;
+	unsigned int first_acquired;
+};
+
 /* The prepare lock serializes changes, but permits nesting by its owner. */
 struct clk_notifier_context {
 	struct clk_notifier_context *parent;
 	struct list_head pending;
+	unsigned int pending_count;
 	u64 cookie;
 };
 
@@ -1903,6 +1917,7 @@ static void clk_notifier_begin_change(struct clk_notifier_context *ctx)
 {
 	lockdep_assert_held(&prepare_lock);
 	INIT_LIST_HEAD(&ctx->pending);
+	ctx->pending_count = 0;
 	ctx->parent = clk_active_change;
 	ctx->cookie = ++clk_change_cookie;
 	if (!ctx->cookie)
@@ -1931,7 +1946,8 @@ bool clk_notifier_prepare(struct clk_notifier_guard *guard,
 			  const struct clk_notifier_data *data)
 	__must_hold(&prepare_lock)
 {
-	if (!data->context || clk_notifier_is_prepared(guard, data))
+	lockdep_assert_held(&prepare_lock);
+	if (!data->context || guard->cookie)
 		return false;
 
 	guard->cookie = data->context->cookie;
@@ -2015,9 +2031,11 @@ static int clk_notify_pre(struct clk_core *core, unsigned long new_rate)
 
 	change->core = core;
 	change->context = clk_active_change;
+	change->old_parent_rate = core->parent ? core->parent->rate : 0;
 	change->old_rate = core->rate;
 	change->new_rate = new_rate;
 	list_add_tail(&change->node, &clk_active_change->pending);
+	clk_active_change->pending_count++;
 
 	if (__clk_notify(core, PRE_RATE_CHANGE, change->old_rate,
 			 change->new_rate) & NOTIFY_STOP_MASK)
@@ -2049,7 +2067,7 @@ static void clk_notifier_end_change(struct clk_notifier_context *ctx)
 {
 	struct clk_notifier_change *change, *tmp;
 
-	/* Vetoed parent changes have no provider completion. */
+	/* A veto, failed runtime resume or ignored request can skip POST. */
 	list_for_each_entry_safe(change, tmp, &ctx->pending, node)
 		clk_notify_complete(change->core, ABORT_RATE_CHANGE,
 				    change->old_rate, change->new_rate);
@@ -2528,43 +2546,132 @@ static struct clk_core *clk_calc_new_rates(struct clk_core *core,
 	return top;
 }
 
-/*
- * Notify about rate changes in a subtree. Always walk down the whole tree
- * so that in case of an error we can walk down the whole tree again and
- * abort the change.
- */
-static struct clk_core *clk_propagate_rate_change(struct clk_core *core,
-						  unsigned long event)
+static int clk_rate_pm_add(struct clk_core *core, struct clk_rate_pm_context *rpm)
 {
-	struct clk_core *child, *tmp_clk, *fail_clk = NULL;
-	int ret = NOTIFY_DONE;
+	struct clk_core **refs;
+
+	/* The requester or an enclosing change keeps this provider active. */
+	if (core->rate_pm_held)
+		return 0;
+
+	if (rpm->count == rpm->capacity) {
+		refs = kmalloc_array(rpm->capacity * 2, sizeof(*refs), GFP_NOWAIT);
+		if (!refs)
+			return -ENOMEM;
+		memcpy(refs, rpm->refs, rpm->count * sizeof(*refs));
+		if (rpm->refs != rpm->inline_refs)
+			kfree(rpm->refs);
+		rpm->refs = refs;
+		rpm->capacity *= 2;
+	}
+
+	rpm->refs[rpm->count++] = core;
+	return 0;
+}
+
+/* The PRE walk collects paths from descendants to ancestors. */
+static int clk_rate_pm_get(struct clk_rate_pm_context *rpm)
+{
+	struct clk_core *core;
+	unsigned int i;
+	int ret;
+
+	/* Acquire from ancestors to descendants before any rates change. */
+	for (i = rpm->count; i; i--) {
+		core = rpm->refs[i - 1];
+		if (core->rate_pm_held) {
+			rpm->refs[i - 1] = NULL;
+		} else {
+			ret = clk_pm_runtime_get(core);
+			if (ret)
+				return ret;
+			core->rate_pm_held = true;
+		}
+		rpm->first_acquired = i - 1;
+	}
+
+	return 0;
+}
+
+static void clk_rate_pm_put(struct clk_rate_pm_context *rpm)
+{
+	unsigned int i;
+
+	/* Release descendants before ancestors, including after an error. */
+	for (i = rpm->first_acquired; i < rpm->count; i++) {
+		if (rpm->refs[i]) {
+			rpm->refs[i]->rate_pm_held = false;
+			clk_pm_runtime_put(rpm->refs[i]);
+		}
+	}
+	if (rpm->refs != rpm->inline_refs)
+		kfree(rpm->refs);
+}
+
+/* Once a veto prevents the change, only its pending ABORTs remain. */
+static int clk_pre_rate_change(struct clk_core *core, struct clk_rate_pm_context *rpm)
+{
+	unsigned int pending = clk_active_change->pending_count;
+	struct clk_core *child;
+	int ret;
 
 	if (core->rate == core->new_rate)
-		return NULL;
+		return 0;
 
 	if (core->notifier_count) {
-		ret = __clk_notify(core, event, core->rate, core->new_rate);
-		if (ret & NOTIFY_STOP_MASK)
-			fail_clk = core;
+		ret = clk_notify_pre(core, core->new_rate);
+		if (ret) {
+			pr_debug("%s: failed to set %s rate\n", __func__, core->name);
+			return ret;
+		}
 	}
 
 	hlist_for_each_entry(child, &core->children, child_node) {
 		/* Skip children who will be reparented to another clock */
 		if (child->new_parent && child->new_parent != core)
 			continue;
-		tmp_clk = clk_propagate_rate_change(child, event);
-		if (tmp_clk)
-			fail_clk = tmp_clk;
+		ret = clk_pre_rate_change(child, rpm);
+		if (ret)
+			return ret;
 	}
 
 	/* handle the new child who might not be in core->children yet */
 	if (core->new_child) {
-		tmp_clk = clk_propagate_rate_change(core->new_child, event);
-		if (tmp_clk)
-			fail_clk = tmp_clk;
+		ret = clk_pre_rate_change(core->new_child, rpm);
+		if (ret)
+			return ret;
 	}
 
-	return fail_clk;
+	/*
+	 * A failed resume here would cut off POST to every notified clock
+	 * below us. Collect this path so it can be powered before any rates
+	 * change. Nested changes can borrow an enclosing reference.
+	 */
+	if (core->rpm_enabled &&
+	    pending != clk_active_change->pending_count)
+		return clk_rate_pm_add(core, rpm);
+
+	return 0;
+}
+
+static void clk_post_rate_change(struct clk_core *core, unsigned long old_rate)
+{
+	struct clk_notifier_change *change = core->notifier_change;
+	unsigned long parent_rate = core->parent ? core->parent->rate : 0;
+	bool input_changed = false;
+
+	/*
+	 * A nested reparent can refresh the cached rate before this walk.
+	 * PRE can also adjust a divider to keep the output rate unchanged
+	 * despite a new input rate. ABORT would undo that compensation.
+	 */
+	if (change->context == clk_active_change) {
+		old_rate = change->old_rate;
+		input_changed = change->old_parent_rate != parent_rate;
+	}
+
+	if (old_rate != core->rate || input_changed)
+		clk_notify_complete(core, POST_RATE_CHANGE, old_rate, core->rate);
 }
 
 /*
@@ -2578,6 +2685,7 @@ static void clk_change_rate(struct clk_core *core)
 	unsigned long old_rate;
 	unsigned long best_parent_rate = 0;
 	bool skip_set_rate = false;
+	bool pm_held = core->rate_pm_held;
 	struct clk_core *old_parent;
 	struct clk_core *parent = NULL;
 
@@ -2591,7 +2699,7 @@ static void clk_change_rate(struct clk_core *core)
 		best_parent_rate = core->parent->rate;
 	}
 
-	if (clk_pm_runtime_get(core))
+	if (!pm_held && clk_pm_runtime_get(core))
 		return;
 
 	if (core->flags & CLK_SET_RATE_UNGATE) {
@@ -2636,8 +2744,8 @@ static void clk_change_rate(struct clk_core *core)
 	if (core->flags & CLK_OPS_PARENT_ENABLE)
 		clk_core_disable_unprepare(parent);
 
-	if (core->notifier_count && old_rate != core->rate)
-		__clk_notify(core, POST_RATE_CHANGE, old_rate, core->rate);
+	if (core->notifier_count)
+		clk_post_rate_change(core, old_rate);
 
 	if (core->flags & CLK_RECALC_NEW_RATES)
 		(void)clk_calc_new_rates(core, core->new_rate);
@@ -2657,7 +2765,8 @@ static void clk_change_rate(struct clk_core *core)
 	if (core->new_child)
 		clk_change_rate(core->new_child);
 
-	clk_pm_runtime_put(core);
+	if (!pm_held)
+		clk_pm_runtime_put(core);
 }
 
 static unsigned long clk_core_req_round_rate_nolock(struct clk_core *core,
@@ -2694,8 +2803,14 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 				    unsigned long req_rate)
 {
 	struct clk_notifier_context ctx;
-	struct clk_core *top, *fail_clk;
+	struct clk_rate_pm_context rpm = {
+		.refs = rpm.inline_refs,
+		.capacity = CLK_RATE_PM_INLINE_REFS,
+		.first_acquired = UINT_MAX,
+	};
+	struct clk_core *top;
 	unsigned long rate;
+	bool pm_held;
 	int ret;
 
 	if (!core)
@@ -2716,20 +2831,21 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 	if (!top)
 		return -EINVAL;
 
+	pm_held = core->rate_pm_held;
 	ret = clk_pm_runtime_get(core);
 	if (ret)
 		return ret;
+	if (core->rpm_enabled)
+		core->rate_pm_held = true;
 
 	/* notify that we are about to change rates */
 	clk_notifier_begin_change(&ctx);
-	fail_clk = clk_propagate_rate_change(top, PRE_RATE_CHANGE);
-	if (fail_clk) {
-		pr_debug("%s: failed to set %s rate\n", __func__,
-				fail_clk->name);
-		clk_propagate_rate_change(top, ABORT_RATE_CHANGE);
-		ret = -EBUSY;
+	ret = clk_pre_rate_change(top, &rpm);
+	if (ret)
+		goto err;
+	ret = clk_rate_pm_get(&rpm);
+	if (ret)
 		goto err;
-	}
 
 	/* change the rates */
 	clk_change_rate(top);
@@ -2737,6 +2853,10 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 	core->req_rate = req_rate;
 err:
 	clk_notifier_end_change(&ctx);
+	/* The provider may have changed the tree, so use the saved list. */
+	clk_rate_pm_put(&rpm);
+	if (core->rpm_enabled)
+		core->rate_pm_held = pm_held;
 	clk_pm_runtime_put(core);
 
 	return ret;
diff --git a/include/linux/clk.h b/include/linux/clk.h
index 30c3d2d60f74..8f62204a5a58 100644
--- a/include/linux/clk.h
+++ b/include/linux/clk.h
@@ -68,8 +68,9 @@ struct clk_notifier {
  *
  * For PRE_RATE_CHANGE, @old_rate is the current rate and @new_rate is
  * the proposed rate. For POST_RATE_CHANGE, @old_rate is the previous
- * rate and @new_rate is the resulting rate. For ABORT_RATE_CHANGE, both
- * rates are the same as in PRE_RATE_CHANGE.
+ * rate and @new_rate is the resulting rate. These can be equal if a
+ * divider compensates for a parent rate change. For ABORT_RATE_CHANGE,
+ * both rates are the same as in PRE_RATE_CHANGE.
  */
 struct clk_notifier_data {
 	struct clk		*clk;
@@ -116,7 +117,9 @@ bool clk_notifier_is_prepared(const struct clk_notifier_guard *guard,
  * @guard: the notifier's guard
  * @data: PRE_RATE_CHANGE callback data
  *
- * Call after validation and before changing state.
+ * Call after validation and before changing state. Only a matching
+ * clk_notifier_complete() releases the reservation; a later PRE cannot
+ * take over an outstanding preparation.
  *
  * Return: true on success, false if a change is already being handled.
  */

-- 
2.53.0

