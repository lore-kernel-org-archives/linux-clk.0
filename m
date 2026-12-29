Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506119;
	b=rnsTJ/9NaHcDMLhlzqdqMsfxOsYM/W1e6yELLUy/8wMUQYODz9lzk2GkVRKwqwCCirSj
	 OFpl+hIMwW0xLiqASBsRQ6LhgYYRakWsKGnebdSqZK2Sg1ch/hU+5bRX01GdpzQ3ltzUS
	 0gpChb1j/xKaW90UOWBeXis+hIsce0U1y77N57o4wdisCwiFAPVpcPDBUj9jAnzyPTcy6
	 zcd50kBo7GBcfViDywsvQGWwnALkqAwIsMAq9IN0jWLaWiA2EpHPgzmQ/C1GNhtpqoD+j
	 3YYU8VD0qzNdTBhgKGzeSK0+h2n7D3Rn2bNJWYh2+M0tVGKOmCZ9ajpvYuGLU4L/HVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=pW0jYOWPJxjM4AJxOHBxQnA84FmgKwVb1CASzWHLmrg=;
	b=tlfqAyTf1XXIu/v+HiUBTNHfw6kWf46w8e5CXHAAAQJK9rtkEKIA0ks3FeAbknIERaeV
	 WA2Fv2PfglrFapsljO25OI7I2/Wm2iMnEsT9oeVaV82z0IzYOoDNPA2t5p1w82g5To2zW
	 dVv69yrLfWwAg5kA5/NccWEFF5sU6x4Ys41ZTx5lgFbGkttrTWsJY91Z0yO65t2OupgE2
	 ZB+wKpC7kTZqeyMpJ9MQkwgbkmVCDm4sLAa0+b/Qx/J9rY1Eu4iaiTSeErT9lGBwE7Jg/
	 eqEtIvNuyaQnZUQGqqqYCao9LfLZR1VdAJQ1GSiAMIBTxQfRktlnGc3UmKvgixUJPQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wC7vTU29;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0644160A381F
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0644160A381F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wC7vTU29
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-721201be263so2720664eaf.3
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 17:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506118; x=1799110918; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pW0jYOWPJxjM4AJxOHBxQnA84FmgKwVb1CASzWHLmrg=;
        b=wC7vTU29lZLZP9FRHyrTh0tinKGCG8XkaS6U1cBDm7YBFBNi25eQfHzuTNMexWYADV
         9vIbFdR/fWKBQtVG2yrNE3blUeL00dzsTq1phugkcrnrseJoXOifkJIJR0jSc+uKUDUV
         oLrtq/67A6mNhtMxXXPmcavewbY7fIvq7r+bJUcs4yVISsiSt5xuYMR6I04zHbBaP6gt
         odyRLboF2g00Rim8YetHOw+c4dyiqJW/knEEVc3CkaN0iglAvBKxFxgn+32CP1+VRh/v
         yi2YofKU+WoVWqN2G7xUOzp8p5pOsxIhkmxJWJhlhWO6OmMl3MqT7okWKV4ziHKVmYmS
         G3gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506118; x=1799110918;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pW0jYOWPJxjM4AJxOHBxQnA84FmgKwVb1CASzWHLmrg=;
        b=t+J/45Sx2C02Dls6S0Oxetjf3zUxJkaptvkshuwiZ7WwlR8fmsw5XVtY8BnQW7x+ZY
         Gtq3mCM3Jgk4Hf6oBxPyKr3j0uTzbBr3WAYMWMLpoFqhBUYuzc74TADYe0xcSvR91+tC
         v6FHoJuR9TGDPoMcX66IlHLDQqcFOZfkn0huWbvss/8Eddd0DLKWh3zCVKzZXQFH94iN
         cPT4BrharZ20SyREJqeIHZffGKre93l7BPwFHvqj+rBZFxJMYDNcQ7t/qPx6shhms4pq
         FBmGwf7V0QC579PGh6K+lJbzyUCKBPlbuM99Ya16aCn3gfBhaCf7/nJ17Cgzu4+rBKie
         lKMA==
X-Gm-Message-State: AB4q+uEZA1DAThlkADJpuOS7GJVaXfJ6oIQuPWfsWBqFbFC8HaURdGci
	GhOCVOnjmPqWjd8fuyjIckdpbMLdZE+9pQE0RRifbCuwDVLhUDWzFJ95
X-Gm-Gg: AZFdTZfG0Zsdy06qJbdU6pKPTXJYeJ36ddSxKc5LphwuGCIS7KujVFCG4tXHL3D5g76
	CLs3eQ4yY3g/CBemSzM7J4bavSu1cE8x3//Yu5dUPGQ0pWzuIAaJGMkM2EyRlKQP+xVrOutfVAY
	GZSUhwCCSvOgd6EsCJ6CBz7F7LWP+hsYo0eNFz5Ot5eVjbhaACaHx3hPSKXIK7rL5rKuscf8Mlj
	2vdSokiiMotHw9uNYIkAsaeeAG5u8lSk8iumS0BPxkH5KZv9GbGoBfw20fk0Pii3KyJT5gQ6sfj
	WIwWQLqYxASRFWc96ko9KQaZlOl6jRjqVj+E/fRdmKP7iKFhzacDvSIcNJwjmit9OU5dzp0xTSp
	K3//M9xsLBf/kTna+/EhVRofLsAGY02bT6CcCIoyiliXFCwbl+ZVASgfo/pkhyftpR9fLVWFDVm
	aPBW9ZTV9pgcnzIU0934lWN7FXGZc9PMvJVQunBpP3qT4cPnw7WU7rCqgKMsmSfva5fZNQzroCG
	7rSjbP7D2PbTvSjUQOwW9boyWeX9apkT81qdDm76gmpdFQuSQ0yEmYMx6RTi1V7kZK1kainkDi6
	N+F/DpvOkFoqz2S++PANr7UZ3SijJljQqL2rBRWTkRb2Zs1EbIc/K9mgLSa5tdkn9rxxxYvKfkX
	/7b7hvNI2GCEU7Mb++mTfpsbwqYMK1931miebW4PPSUym3ewE6uUOizioghPbZ79RPth36dAedp
	ovTIaiiXVxnjycGb3+vsGiwnq5STwSwKw6nkvwxiEEDyphjco+HtqMAbo+udwYcTCpecD01klKq
	2ZiMlNTJU9C1wcemZQLIK63NfE=
X-Received: by 2002:a05:6820:6ae5:b0:71c:6895:4aa7 with SMTP id 006d021491bc7-73abcd62b1bmr15242615eaf.9.1798506117949;
        Mon, 28 Dec 2026 17:01:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:27 -0700
Subject: [PATCH v6 20/25] clk: Finish pending notifications when a rate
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-20-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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
instead of walking a potentially changed tree a second time. Keep
visiting the rest of the subtree after a rate veto as before.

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
stack, without adding storage to every clock.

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
 drivers/clk/clk.c   | 198 +++++++++++++++++++++++++++++++++++++++++++---------
 include/linux/clk.h |   9 ++-
 2 files changed, 170 insertions(+), 37 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 6b976a6a86b6..c7c557152083 100644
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
@@ -1889,10 +1890,23 @@ long clk_round_rate(struct clk *clk, unsigned long rate)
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
+	struct clk_rate_pm_context *rpm;
+	struct clk_core *direct_pm_core;
+	unsigned int pending_count;
 	u64 cookie;
 };
 
@@ -1903,6 +1917,9 @@ static void clk_notifier_begin_change(struct clk_notifier_context *ctx)
 {
 	lockdep_assert_held(&prepare_lock);
 	INIT_LIST_HEAD(&ctx->pending);
+	ctx->rpm = NULL;
+	ctx->direct_pm_core = NULL;
+	ctx->pending_count = 0;
 	ctx->parent = clk_active_change;
 	ctx->cookie = ++clk_change_cookie;
 	if (!ctx->cookie)
@@ -1929,7 +1946,8 @@ EXPORT_SYMBOL_GPL(clk_notifier_is_prepared);
 bool clk_notifier_prepare(struct clk_notifier_guard *guard,
 			  const struct clk_notifier_data *data)
 {
-	if (!data->context || clk_notifier_is_prepared(guard, data))
+	lockdep_assert_held(&prepare_lock);
+	if (!data->context || guard->cookie)
 		return false;
 
 	guard->cookie = data->context->cookie;
@@ -2012,9 +2030,11 @@ static int clk_notify_pre(struct clk_core *core, unsigned long new_rate)
 
 	change->core = core;
 	change->context = clk_active_change;
+	change->old_parent_rate = core->parent ? core->parent->rate : 0;
 	change->old_rate = core->rate;
 	change->new_rate = new_rate;
 	list_add_tail(&change->node, &clk_active_change->pending);
+	clk_active_change->pending_count++;
 
 	if (__clk_notify(core, PRE_RATE_CHANGE, change->old_rate,
 			 change->new_rate) & NOTIFY_STOP_MASK)
@@ -2046,7 +2066,7 @@ static void clk_notifier_end_change(struct clk_notifier_context *ctx)
 {
 	struct clk_notifier_change *change, *tmp;
 
-	/* Vetoed parent changes have no provider completion. */
+	/* A veto, failed runtime resume or ignored request can skip POST. */
 	list_for_each_entry_safe(change, tmp, &ctx->pending, node)
 		clk_notify_complete(change->core, ABORT_RATE_CHANGE,
 				    change->old_rate, change->new_rate);
@@ -2526,43 +2546,144 @@ static struct clk_core *clk_calc_new_rates(struct clk_core *core,
 	return top;
 }
 
-/*
- * Notify about rate changes in a subtree. Always walk down the whole tree
- * so that in case of an error we can walk down the whole tree again and
- * abort the change.
- */
-static struct clk_core *clk_propagate_rate_change(struct clk_core *core,
-						  unsigned long event)
+static bool clk_rate_pm_held(struct clk_core *core)
 {
-	struct clk_core *child, *tmp_clk, *fail_clk = NULL;
-	int ret = NOTIFY_DONE;
+	struct clk_notifier_context *ctx;
+	unsigned int i;
+
+	for (ctx = clk_active_change; ctx; ctx = ctx->parent) {
+		if (ctx->direct_pm_core == core)
+			return true;
+		if (!ctx->rpm || ctx->rpm->first_acquired == UINT_MAX)
+			continue;
+		for (i = ctx->rpm->first_acquired; i < ctx->rpm->count; i++)
+			if (ctx->rpm->refs[i] == core)
+				return true;
+	}
+
+	return false;
+}
+
+static int clk_rate_pm_add(struct clk_core *core, struct clk_rate_pm_context *rpm)
+{
+	struct clk_core **refs;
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
+		if (clk_rate_pm_held(core)) {
+			rpm->refs[i - 1] = NULL;
+		} else {
+			ret = clk_pm_runtime_get(core);
+			if (ret)
+				return ret;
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
+	for (i = rpm->first_acquired; i < rpm->count; i++)
+		if (rpm->refs[i])
+			clk_pm_runtime_put(rpm->refs[i]);
+	if (rpm->refs != rpm->inline_refs)
+		kfree(rpm->refs);
+}
+
+/* Keep notifying the rest of the subtree even if one clock vetoes. */
+static int clk_pre_rate_change(struct clk_core *core, struct clk_rate_pm_context *rpm)
+{
+	unsigned int pending = clk_active_change->pending_count;
+	struct clk_core *child;
+	int err = 0, ret;
 
 	if (core->rate == core->new_rate)
-		return NULL;
+		return 0;
 
 	if (core->notifier_count) {
-		ret = __clk_notify(core, event, core->rate, core->new_rate);
-		if (ret & NOTIFY_STOP_MASK)
-			fail_clk = core;
+		err = clk_notify_pre(core, core->new_rate);
+		if (err == -ENOMEM)
+			return err;
+		if (err)
+			pr_debug("%s: failed to set %s rate\n", __func__, core->name);
 	}
 
 	hlist_for_each_entry(child, &core->children, child_node) {
 		/* Skip children who will be reparented to another clock */
 		if (child->new_parent && child->new_parent != core)
 			continue;
-		tmp_clk = clk_propagate_rate_change(child, event);
-		if (tmp_clk)
-			fail_clk = tmp_clk;
+		ret = clk_pre_rate_change(child, rpm);
+		if (ret && ret != -EBUSY)
+			return ret;
+		if (ret)
+			err = ret;
 	}
 
 	/* handle the new child who might not be in core->children yet */
 	if (core->new_child) {
-		tmp_clk = clk_propagate_rate_change(core->new_child, event);
-		if (tmp_clk)
-			fail_clk = tmp_clk;
+		ret = clk_pre_rate_change(core->new_child, rpm);
+		if (ret)
+			err = ret;
 	}
 
-	return fail_clk;
+	/*
+	 * A failed resume here would cut off POST to every notified clock
+	 * below us. Collect this path so it can be powered before any rates
+	 * change. Nested changes can borrow an enclosing reference.
+	 */
+	if (!err && core->rpm_enabled &&
+	    pending != clk_active_change->pending_count)
+		return clk_rate_pm_add(core, rpm);
+
+	return err;
+}
+
+static void clk_post_rate_change(struct clk_core *core, unsigned long old_rate,
+				 unsigned long parent_rate)
+{
+	struct clk_notifier_change *change = core->notifier_change;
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
@@ -2576,6 +2697,7 @@ static void clk_change_rate(struct clk_core *core)
 	unsigned long old_rate;
 	unsigned long best_parent_rate = 0;
 	bool skip_set_rate = false;
+	bool pm_held = core->rpm_enabled && clk_rate_pm_held(core);
 	struct clk_core *old_parent;
 	struct clk_core *parent = NULL;
 
@@ -2589,7 +2711,7 @@ static void clk_change_rate(struct clk_core *core)
 		best_parent_rate = core->parent->rate;
 	}
 
-	if (clk_pm_runtime_get(core))
+	if (!pm_held && clk_pm_runtime_get(core))
 		return;
 
 	if (core->flags & CLK_SET_RATE_UNGATE) {
@@ -2634,8 +2756,8 @@ static void clk_change_rate(struct clk_core *core)
 	if (core->flags & CLK_OPS_PARENT_ENABLE)
 		clk_core_disable_unprepare(parent);
 
-	if (core->notifier_count && old_rate != core->rate)
-		__clk_notify(core, POST_RATE_CHANGE, old_rate, core->rate);
+	if (core->notifier_count)
+		clk_post_rate_change(core, old_rate, best_parent_rate);
 
 	if (core->flags & CLK_RECALC_NEW_RATES)
 		(void)clk_calc_new_rates(core, core->new_rate);
@@ -2655,7 +2777,8 @@ static void clk_change_rate(struct clk_core *core)
 	if (core->new_child)
 		clk_change_rate(core->new_child);
 
-	clk_pm_runtime_put(core);
+	if (!pm_held)
+		clk_pm_runtime_put(core);
 }
 
 static unsigned long clk_core_req_round_rate_nolock(struct clk_core *core,
@@ -2692,7 +2815,12 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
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
 	int ret;
 
@@ -2720,14 +2848,14 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 
 	/* notify that we are about to change rates */
 	clk_notifier_begin_change(&ctx);
-	fail_clk = clk_propagate_rate_change(top, PRE_RATE_CHANGE);
-	if (fail_clk) {
-		pr_debug("%s: failed to set %s rate\n", __func__,
-				fail_clk->name);
-		clk_propagate_rate_change(top, ABORT_RATE_CHANGE);
-		ret = -EBUSY;
+	ctx.rpm = &rpm;
+	ctx.direct_pm_core = core;
+	ret = clk_pre_rate_change(top, &rpm);
+	if (ret)
+		goto err;
+	ret = clk_rate_pm_get(&rpm);
+	if (ret)
 		goto err;
-	}
 
 	/* change the rates */
 	clk_change_rate(top);
@@ -2735,6 +2863,8 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 	core->req_rate = req_rate;
 err:
 	clk_notifier_end_change(&ctx);
+	/* The provider may have changed the tree, so use the saved list. */
+	clk_rate_pm_put(&rpm);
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

