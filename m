Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720132;
	b=iP9t9vMl1rmzJVyNEv3AB9wkRTBYphhBNpNPsmNtv0LT7KVtsjm32yYAHZp962ME5gNi
	 NW++fuZQDZnvoYljSKrRl5ePvamuyhdfqCn2lj8pOnqnQRrknYLrW6Sg0rxARwBCkN7g5
	 2UkaTdZHmtrPvu5JKYqJze1kkc+EQw/VH6LOBvkyTYVHKSsDdAEgqaV2qj+qCd4Uiw0dJ
	 4oXQ2g9kGjzK/UYrWGLt7ZD5cEmGup+9CHpQOlb99YDMIIjrS/oCZ6xtMVsUHZV33jdgd
	 dwGOS/vZcfAVaOQ83yOsezNk6ISeeqku2KW4Mqu+40bz5MH7S1hA0+b6wzfKtxLiN7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=3AEwmR3F+SfN2zCz9Wd3miRzGFkXlcsrWZe60om+bzA=;
	b=opXyzNgwGy2E7fjYjPdBNS6JY5xUgGMgF9m+/R02dWfVBL8eJgjdUKLB/Udnfmv/XKCZ
	 gM6vicUQUfzICtYx+w8YHvy5yHEWedA/hlfq+NUBH5MaBDENM+zjfA+QYvANTPjywnWhX
	 96sYjiT+nrjA7GqUGV9Sp4NAyLFqTOx7kfrSjBipOA5r6tIOPHvkDBMIgSl7C6BCH6Rqt
	 ZYY1UPZxfMGJN58SDGtJMGD7QlaMZYqhwqzlUoZbCfPM+pOPHnmiMtQYC074k4/2zony2
	 yWhbYInn56XpKZKcugl354SpTFh1yRC2Q9f7ESY+kkR5h5OmNmV1/mlYloIWjMYUvnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c3sj6TjE;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B31A560A262C
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B31A560A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c3sj6TjE
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-4d3796f9f13so1928628fac.2
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 14:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720131; x=1798324931; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3AEwmR3F+SfN2zCz9Wd3miRzGFkXlcsrWZe60om+bzA=;
        b=c3sj6TjENEaD7R6tJlcNg/UdmY/TyPORoffpChk3rPNDd4GOfmO+xpuITa/gWcX2jP
         uJjUBQEm2J4wXzQhT23lzEvWVUKC/j4v/aRTI41dFqlsX5a+93DXphF81Q6+ct3mJk9m
         SwUey5+mK+bXPv7B3uHsvyBE9/GY4msLy+cVFw4rqsjqmYfcFCen8pf+S/flAKx9VxsD
         y3ixqfUWzbEOkKMAIyW9lVfQ31orzbETWR3AxlllWCVoeP4a9RR6UoiPJ7QTE3aqvqyd
         F4J8SZnu3+cxtUK79e096tVRYzsoowGH7ooDopB/NHYm8ubZqQBm2e80U4Ou+GE0Xo7j
         Kshg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720131; x=1798324931;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3AEwmR3F+SfN2zCz9Wd3miRzGFkXlcsrWZe60om+bzA=;
        b=V5dDeeeqCyQcBCak13XNGSJluJaILiKa9Om1U+/dtNizpQ2fkgz5jphRAragBOs+cO
         zQf+xUMd/VxJ4ArkGUFC6muRcA94e+uJp3LeXDvtsnIkg43bBmfrG0yBawo2CFlPRMSI
         Lj1lAxLqSpd+2uJIP97HYpkA5CgTYbjLjuoORHZEEX/uQmVIgiAcu5DdcfDE73SfNo/8
         PwmUv/B9qgMKeHamLmzLMK6CGh1u79jsJ7PJIfkCmZjzlrRyUsyafwTfdsUZRK6k3i2g
         P/kKcqzxInTTFLdmAe8Vxni8WjbJeTA3KOt5/Wyu69oGVB9k2AtxK/Hbe74JDgGUyUf9
         75Sg==
X-Gm-Message-State: AB4q+uETUfemMJPmn9FySVr/c/YefWKDsXpWtxE8GguXNBMvxq3wQaFn
	OMJOI7/W8XmvH1ImftrWdQD5qsAMdrA7FXmFj9QsC7TJCRnGkjfcuGHq
X-Gm-Gg: AZFdTZekiOE5uZ14gfYumi2i0tRSbB4V8EqDztou7K+Kqq3MlDxrU19j0Qp1WTcTgQ8
	wxe5xu9kOUVyVuKxlml4O0Nr1I8eCQU7CNcqS9SJJ72Cige8usvi+1XmvkYHcFQGl6bBsndhVRW
	EPsTBIFQzJEaqFSs1DUFgQ3F4rt2sNpjnC6aghWNUVowNvQqqWaSLgzVCnDoMeRpojPHoou4q/A
	8CfaKfMVSt+SqzHD2If7KJYiE7obYpW4LPs0zyfYNdWKI4xWu+IkAzmk8OjLMGOtURtxzeypSaH
	dknedR4XOQ7ouucGiS2KiRoi1dydHwEZmP3p+cLJSSQvGjufK3zm1ie1eIC0z4qoOO0h/zTzKVg
	rHKpbVoIUbR1gMsgew1Xt/Af30azsAOv554/ITA5tVP9W95x932LDXBvayinjN306CQXOf2VFBL
	PX1UfMUVATI6Q3bVf26G0/Gj53+ySL/runbrO1j9VK1Gfaauyw6CplS8b+sGqsoMbHcUeLjLoon
	uV6LNU8fPA+v+lAN7wv3Yd5pHIM4dJEe6PEFMgjnua95586ovaA7H9H3YTIhk22EpUlOyoVZr/i
	Y4tt2xLSDwVrn8/rm7Isg5B3MWg9KtZAXnnNvr/MA210trmWnYiYA1jJBw3+FOaS0oo5mNYHN/7
	mlJ4sJ/Xqxz5A4GdJ1NY4PBrAIgxzDJshZIy8lE81LMsmtfzYQAu76Y+vC3+f25ammVnXk7Ao0Y
	z71iOmuqfRoI+qwfhRk2Hy4IYa9BP9VdBs0+9R2EZPCy59iqcHprj/h3fpBMfa2sXjpLDSOA5pv
	RFR
X-Received: by 2002:a05:6870:ab18:b0:4a7:c737:5a13 with SMTP id 586e51a60fabf-51268c5d856mr1617707fac.4.1797720130658;
        Sat, 19 Dec 2026 14:42:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:51 -0700
Subject: [PATCH v5 20/25] clk: Finish pending notifications when a rate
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-20-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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
Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Russell King <linux@armlinux.org.uk>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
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

