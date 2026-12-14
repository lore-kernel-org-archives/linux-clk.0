Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214669;
	b=F+nOlruxa9qGEfVSpAnWFNNy2oiq/PoGKaTf0SWkQra9Q9W57tp1DwsrS4oKV7bAKydH
	 W1+uJyKQs2fYlRxmq407KKXbZRI8o8ROR00UIURO8FWJ+bivjldr55jvdvKFOVMWWXcLb
	 0HeLUsY4CNqtQU6Obyb881Pl4r4lMIDk19itJpsma0ZEGPUPv/DO4HChsPTI3DfU7thv1
	 ILffeWi+McVwYL1/zFTzaq5bYvS3UEHnCw9pQs1v1swMBQJkbPHq/qJ4uhhFzoT5ywZUw
	 a1DFiLGxkUn9cBvEDgYWGOaHjC6V9GXXwqzuGdVvskoVQiTFBQvyRqO5MmksnnCP52g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=2YqslNzvmzpQS0Z6O/A79YwY4r3Fil0ysn0XmwJ8iMg=;
	b=lfjAMEdbZeiEiE9sJbML6P2aGA7aIYFee9J8s+k82oMFMA/i0+qPD0Fi5YzGT6xOG6i0
	 buZ5Osp9eaei3C9zvHMF/7R5V5lXqOCX6838bqXiFjFApPrCfddRdf7K+xVzwLw7Ev2sY
	 5M8ijwB7rtnJat8ecLttGhwOl0HkhX/3+iyom4hCFvnfrcY15wijMOzpDfACIRTSz1kWS
	 vHTOiy5kGXjeA+BnRwSFcZXI87A2KD3uw5tqSEX6TtMyjEnqrCtaXj+aRl+llTQVPO/cG
	 m/bwN5HYejAut70MmMHXwUcdlnAmF0aekDSQ5CY7Hgkj6tjU2TEY0GT5UWJsxQVVs+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2QfNXyR;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F730606B401
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 02:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F730606B401
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2QfNXyR
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4ada9579947so1716255fac.1
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 18:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214667; x=1797819467; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2YqslNzvmzpQS0Z6O/A79YwY4r3Fil0ysn0XmwJ8iMg=;
        b=V2QfNXyRCtQQ8CPnrSk8c3zcb1gshPlPIIJoCHi2gsncGKqvIrjADTC7u9cqlfLNPU
         sd8aRR4VWdWJyiNTFhb9B8fBAfUe44EqrZQAjVnzW50vAOd/WhpoCblmKu7sM9cQwt8G
         Cz/GukKQP+v9r1+iZpVGUf9SbdZllmtE/F3BOV5cuCqDPW94fYI+iYelyhjMUxIyu0M9
         AtL2zZjC/gPIR+GTs+khvAyatwJO49NCGkYp68Y6KC84StWMViKLcfxq4P4lJyrVKzlS
         hmCmn8rLlH/qdoeslS8nErgV/oxuF02lHP/0/lIKgeHsaTvQcKoHF801ES/y/P+0zbSg
         +zXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214667; x=1797819467;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2YqslNzvmzpQS0Z6O/A79YwY4r3Fil0ysn0XmwJ8iMg=;
        b=FjDQBqzXkpAWTQS7DTAbtnoc+4F3K5anBsLDzqYi7U8hzqsdrYdhqVSuvSha3VtvKg
         g/4Ng/9KCg39sn/FD99YwtRkjvAARSmucMyYfq+K6qF3lvxITuEMguCSjfXGULv0Tj7w
         cjfbJbeqcEqUV/5HvpXeQy4GQ5ZTVn3W4OVkVYByeXbNbf9iTwhgrrfsmPNo0Z/S4XQa
         v+1ejvxFkE4sFvz6y+pbURjBP1TMBXE7p5sQibHGrP1f20FsjN7rO5cTyBH36lJxa8Ar
         AmyUk1eDfAahdU9b0a0oG2erd9D+u+0VVLSH7ZNDo2W7u6HR3us2JgKMDSB2IxcFk017
         CzpQ==
X-Gm-Message-State: AB4q+uHbnyB6Jt1GgMWjsfR4CwTn4dqRSOLrx5DFDUnYdzPaAD2NNAZv
	sOiotWC+iC+0wP8/mfZ7k5eels0vEL1CkWoH3L3PsxhdHJxBKaiEU7agFYFUUoQB
X-Gm-Gg: AZFdTZcP15m8dyW+Rvu+bU7nrSabUvv+2TEx8nO4gNZL6C8OCNXgW2qtNC5pw2puVHX
	nK3ON0w6NiQg9dadL8L3ESPDQJOuMZLHEJbXBIprHHtxWb/oEMS9xDpdl8Ofj81r7JvFAIaYNTb
	3TExRFMqsYUXF68iXULRql4wmZCLB00zg4vrcQHI63rhXPMwuG9rkOWedpGuK2jA25vk6Y8sD0h
	TPp0hilAWVgPSsMjHcmSbmHhDBrkMaVeXQ/7tRjBD3L6vh1tjls3ordgrKaD/DO2VBb1/Zwcao4
	Q7qvChOjVBdrh0FgVPlBG11P+kaPdFHgHIJbKgenxvPmxoGAE7Ir7wr123tLB9pVwYVjQM8O/s9
	mbadr6JC7kLX2vMjjbC8gz1bwWoB7i/jZ7FpyDx5wWMo8BvcUwUhos9CbYBTJ1gi+Xx5ryQHava
	EtKiZtNKYyRShNPIjOH1GY+xIHn0dhrKtM1bzXKL+HcKKhqds9cZe8YSnT9Gmi27mEJaVywNgAe
	ajzVhVe1tesPHC3Q1sI06CugbruR/sM8GZqFF3y5qKjPCpUNRAcFWXNdVjvrqBhvdMvFnT1oHs3
	Z1+huP7rjySGflEOUy+kouzOHyuMRxnigE88eq40VWA9r4drTE9Mv++7E5Rm9FlXre7jS9107oG
	VIuhM5Okd4ArnN5gbYZG7cpT7fWCqPmmntHVvwOI+cH0BSaJNgj3HahNs2id1K0EUfwZYXQMnaB
	+/ydA7o9qQSKu+miAMOFwM6BULcwMheBRs0Pym9uQkb39IP9D2LEqRogmHNv1tfva6Pm5/79ENG
	dlgyZKRWnbmr89LR1dEquTh
X-Received: by 2002:a05:6870:c0d:b0:4e1:965d:867a with SMTP id 586e51a60fabf-4fef38312c4mr5403876fac.12.1797214667121;
        Sun, 13 Dec 2026 18:17:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:15 -0700
Subject: [PATCH v3 16/19] clk: send abort notifications when a parent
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-16-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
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

Reserve the first record at notifier registration so an ordinary parent
change does not allocate, including when orphaning children. Allocate
it without holding the prepare lock on an outermost registration, then
recheck the slot under the lock in case another registrant filled it.
A registration nested under the lock uses GFP_NOWAIT. A nested change
gets a separate GFP_NOWAIT record if needed. If allocation fails,
unwind only the notifications already made for that change and return
-ENOMEM.

Fixes: b2476490ef11 ("clk: introduce the common clock framework")
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Russell King <linux@armlinux.org.uk>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/clk.c   | 156 +++++++++++++++++++++++++++++++++++++---------------
 include/linux/clk.h |   5 +-
 2 files changed, 116 insertions(+), 45 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 69872f2f9bf3..fd6f05c38af4 100644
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
@@ -4974,6 +5021,7 @@ void __clk_put(struct clk *clk)
  */
 int clk_notifier_register(struct clk *clk, struct notifier_block *nb)
 {
+	struct clk_notifier_change *change = NULL;
 	struct clk_notifier *cn;
 	int ret = -ENOMEM;
 
@@ -4982,6 +5030,21 @@ int clk_notifier_register(struct clk *clk, struct notifier_block *nb)
 
 	clk_prepare_lock();
 
+	/*
+	 * Allocate the first change record without holding the prepare lock
+	 * unless the caller already owns it. A nested caller cannot sleep.
+	 * Recheck below in case another registrant filled the slot.
+	 */
+	if (!clk->core->notifier_change) {
+		gfp_t gfp = prepare_refcnt > 1 ? GFP_NOWAIT : GFP_KERNEL;
+
+		clk_prepare_unlock();
+		change = kzalloc_obj(*change, gfp);
+		if (!change)
+			return -ENOMEM;
+		clk_prepare_lock();
+	}
+
 	/* search the list of notifiers for this clk */
 	list_for_each_entry(cn, &clk_notifier_list, node)
 		if (cn->clk == clk)
@@ -4992,6 +5055,12 @@ int clk_notifier_register(struct clk *clk, struct notifier_block *nb)
 	if (!cn)
 		goto out;
 
+	/* Ordinary changes, including orphaning, must not allocate. */
+	if (!clk->core->notifier_change) {
+		clk->core->notifier_change = change;
+		change = NULL;
+	}
+
 	cn->clk = clk;
 	srcu_init_notifier_head(&cn->notifier_head);
 
@@ -5004,6 +5073,7 @@ int clk_notifier_register(struct clk *clk, struct notifier_block *nb)
 
 out:
 	clk_prepare_unlock();
+	kfree(change);
 
 	return ret;
 }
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

