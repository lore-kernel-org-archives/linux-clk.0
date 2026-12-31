Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678466;
	b=w8wc4NmNOFsfWBlPa+iqPlDWiHCU4652RywjPZGpTITDTYG11nffq211s8o+zbpoKNfD
	 e5u/xXJCnS4o5I+hR456DP3k/8pgfh+eRifJquXXSNZbAuhQ+29SZV0vZ4aCfSfM+MsRj
	 YAqLKze7L4m79MbNQRszoEegN5uZtvx5GM/DesaArov1l2E80ACbGTJtTl/tzvD6j5SbU
	 YpDBHf4XDo2sOSvxA0iZHhFnZlbygx0jPPVTGIGFv8EXhexQW8nWnchDmofLyhzMzxm/U
	 Hxhz6dyWqyxmTbFMZnxcn5bUAjxelhYolFlNefCc6fnfvz7lYkvsDjryDKK5blmMVUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=n+2UUaGwwrk1FGM/1jkLkWrnW+An+e3HynbaBCwc5X4=;
	b=gkUtYbMBV+949T9m8H+APQjCAb8hyLH9n83x8cfhk4z8x/QNp9tugGPJUGq9DcungG62
	 BsYsoivPkjnGAVWsI/n/8IJK4+IwU5CPOuW9g/JlBcbcjOLzFPShEHiGMcjQWdhhZ8ipa
	 y6gc0WNPQB9Zeb+FuM3o5+dKQ6RMx1oPaTXZ3TXboZ5VaDwdVkpLi1I8ZNyBNZCAo/YUV
	 6lFCMSY/bZ/9OW4N+BgZutqLIBCfoYOsGCwLC+5qssjoZNWr25PAn0lIKY66IqTFE79Pv
	 D5uGEJEJbqeNF7dk77Aj9Q10RpHyQmpNgiRoHDp2siq8knF5kOdQil3mXXbv8E1adJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4nOU+Md;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F74560A2612
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 00:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F74560A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4nOU+Md
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86882c3d721so1102913a34.0
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 16:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678464; x=1799283264; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n+2UUaGwwrk1FGM/1jkLkWrnW+An+e3HynbaBCwc5X4=;
        b=w4nOU+MdnRFcS2PpsAM77tFsSZJjCU6BvlmqyWXS51ocdwtvzls855+V0QAwIDju6A
         aifkXUsN3UrpkeQqyxhmPy86GFhKx6R3TJSGmvfQ7DB5HAmVw0UiKKbguQEY2sveCPra
         0mYJ1XSuIEFGCg8+gcyI8UXq6bPUUPCloP5OnRgSk28CaP20tFpYek2xGDBtYKztnALi
         mUHQkdNTZmQeHjbdAjPH8KTY6C+joluyR2rsKyF5rC/EYFyYMyjNr6Gff0yMCfZhSeJI
         A48cAF6uB3r0yr+0WnGAFtc/+rF/dF+d/YeaNnwJ3waVtK/lRmqgRA80/f7jmZwJE7ch
         bW/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678464; x=1799283264;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n+2UUaGwwrk1FGM/1jkLkWrnW+An+e3HynbaBCwc5X4=;
        b=C5UDW2P4ib64VdU8n52bpTvdAwMGjdl8kGbUn26cg7gKqFbL2f8gm0t4qT0EMiNdpy
         q4YMNMSxmH4OGDgq+HkmqPFFy35/d/cRWWhnEku9mWwZnWPY4gy8QBczj3aBXaXBjJs7
         Os4UnvZJM7kkullKXs5FyAUvTTXBk/+KhaauhW/L6xrqDyn+QpYhMIcWoxAWmeglk/dq
         A9t2pVw1pUeeFqOdNbmsPGlE4zhs277x5FV1KmTypJlQ5TOUqfQ+Pnw7sPVA6Mu17bxl
         XWU8oIKo8UX6/LiEiA1M6n8RCWt8qReUa8/7oibUyZeG48Z9yG5/ZVoLyeKYxWpC7wy4
         iOeg==
X-Gm-Message-State: AB4q+uHQKnwv/wl0tm8gb7RzIhhyXZatKvftmVpzkSI05Hg6e9XaRft4
	Wx7e9mNEReZSrbeImFncQztiATttE8YfctIC00kYJFQaQXDxgWEQ0Kmd
X-Gm-Gg: AZFdTZdIMRzXs6yoLYuia0E2B7cejIyaYpCeEutWMOidC7L0l3clQVTgzp/uVl6/LBb
	5y5ysTbp/m/vEWq8D8iJBxJZAoEDhNZJiLFSk7erzozTn1mSktWhhEdmuyayJySxsGVVHutJ+Qj
	lJM6O1Fe3fnd+K9+S7ndgoyMe0Ovw+Y8Jg950DmlXvyRL3vLI2YRpSGnn6H7WA4rbESXwPZmzz3
	yY57GvdnWzJ4eyH1IXMtlOhgyTxlWkw/Ry0RYSMVng8iL9JF0XEkh9Bk04SdgxFL8gqHNjcxWeO
	OCnLLrKk3eldCAhxe83pr4kvNyxHwzu+D14GWIiiueEovtFHr817/Qw8n/8KnAuWXNRZI6DU3g+
	PLLKEavYItUYjjFC2eFI2fU3LhLnOhZb9aLCmAVL+H88JmB3QxxcgkXGOsxsin4TQj05WGROfBC
	j4kM+OfRX0TTjmRt09fkO6cqeap8AiHO3g9FHN58Yk1x3uIODnyOUijCO7YJS/1MRGlgW0yQ4w3
	kGhfoDKMlCMBkeuI3npKRuMzv/zJmh3CRCC6ypHHZOlj5Cx4OWCg3nlHHWl2h332K5iUfQX8phN
	cgpo8FTHrhhCSDTaKxz4w/8BduyPz6zhikDXY8br7UqUHJxnmoqkjdOk/gCMoG8mNOETtNGT45j
	5S9rtCQ263enDHLg86z+4HhXTgB2j+lbS5G+mpK7lCtfl9vtFjF2KuoYjwkITaTfxtgRxd2uXIB
	K2iHtjdVWKYvjWbguwhpgzz/35IOtd2mco6a04pQBjfwxQX8BJNo4fVDaKyziuBLrDXcxoAL/+M
	G0=
X-Received: by 2002:a05:6808:508c:b0:572:86c8:6b4c with SMTP id 5614622812f47-5899a08c5f8mr25690797b6e.6.1798678464531;
        Wed, 30 Dec 2026 16:54:24 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:46 -0700
Subject: [PATCH v7 19/25] clk: send abort notifications when a parent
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-19-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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
 drivers/clk/clk.c   | 170 +++++++++++++++++++++++++++++++++++-----------------
 include/linux/clk.h |   8 ++-
 2 files changed, 119 insertions(+), 59 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 274bb76b76fc..74f8cf167913 100644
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
 	__must_hold(&prepare_lock)
@@ -1988,6 +1996,67 @@ static int __clk_notify(struct clk_core *core, unsigned long msg,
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
@@ -2092,12 +2161,9 @@ static void __clk_recalc_rates(struct clk_core *core, bool update_req,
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
@@ -2333,49 +2399,28 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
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
+	__must_hold(&prepare_lock)
 {
 	struct clk_core *child;
 	unsigned long new_rate;
-	int ret = NOTIFY_DONE;
-
-	lockdep_assert_held(&prepare_lock);
+	int ret;
 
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
@@ -3076,27 +3121,30 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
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
@@ -4486,6 +4534,7 @@ static void __clk_release(struct kref *ref)
 	}
 
 	clk_core_free_parent_map(core);
+	kfree(core->notifier_change);
 	kfree_const(core->name);
 	kfree(core);
 }
@@ -4995,6 +5044,15 @@ int clk_notifier_register(struct clk *clk, struct notifier_block *nb)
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

