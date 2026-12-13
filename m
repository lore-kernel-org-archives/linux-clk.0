Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142074;
	b=dsGaxMJEeZlu4fHb8ImEMm7jAhx7pwj8st88TKlGk0u/8Xd5b6f1VbltTq+DHdFa1Zjq
	 JXoikmxchs/iZ0jqX5t/GA4QKJDoIwEdh1g7Q6J8D9MxFzgsqSzhcZUjpnCE6WDe74yDy
	 d2GYjjEPymO3TyWnw1oOhxPiTaX+EEhTc2SHbBhncsAehinEQtnv4Y+731Ckhb474AQ88
	 fqs0r1XsE74ITaQQ0kDIKyaj4V9nHHdEq/Bk8hIj7ABMgVjV69azAG3ZUoNfhtT/cFG6K
	 cB0maysa7p7km9F32+2s39RDWo0Xa7bw5Tf7mea9e38fOlGc/dnlpzevZ0yk4p17vSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142074;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=3dcixRUCYCcrSeqwgnxTDr/R5nhoywSeMweSsmvxK1g=;
	b=tJMqPMgyyzgzaMqmIfst4ItV6TuCscxMvTHjCzxwNnydp8ftNa2n38ZEsBx+fHoYjPpH
	 Mc3tvteYAOiIAYZ9Ln1cKQO/9SZN/bK6scY39UMay6xd4x5HjepjtBamNpNZKS15qCpXn
	 YLUJTbaUpuqp5Vz7IIoTE/R+lrS+7aouDFfjp1d3XIYiTvvUX66+ltslS7Y+hXPsM38ra
	 pnztKTC+WYLqnotQ1KAgPCL2JbVPhiDOWrpJTI1lB51M0meLvAU+npPYiEUZvR+9Qxkun
	 aRqtkVs5uDz9eAcV53Jt0flM/7aAlPJRC0V2RHdrV5oM93iuhLKVrvZhzPlE0AFiDmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VbmoFtVY;
	arc=none smtp.remote-ip=95.215.58.135
Received: from mta1.migadu.com (out-135.mta1.migadu.com [95.215.58.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFD5606A327
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 06:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFFD5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VbmoFtVY
X-Envelope-To: linux-clk@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QC5aPXJqZ5s6OdSnu1lE3nlvJXxOMbxsdAkoUVXntCU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797142071; v=1; x=1797746871;
 b=VbmoFtVYxPdJxccLFM5bvwqJ6ZGQmQ4KzKLnDIiCVhSw0VzqWKf5DlVNwjoJeA7iL6miXUa7
 CUjd4bKLjFYfIcxpg55n69jIRz+o2NLE00vin85W7ln0fD9EIZJWtivmWx/j1iVC7oJrsUTjYc7
 wc1jC9V41eAeA16Jq2PCaifI=
X-Envelope-To: linux-clk@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b493d03ed0873ac2;
	Sun, 13 Dec 2026 06:07:51 +0000
X-Mizu-Trace-ID: b493d03ed0873ac2
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Sun, 13 Dec 2026 14:07:37 +0800
Subject: [PATCH 1/2] clk: Use guards for prepare and enable locking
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
Message-Id: <20261213-clk-guard-v1-1-acd60d1ce09f@nxp.com>
References: <20261213-clk-guard-v1-0-acd60d1ce09f@nxp.com>
In-Reply-To: <20261213-clk-guard-v1-0-acd60d1ce09f@nxp.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.14.3

From: Peng Fan <peng.fan@nxp.com>

Introduce private guards for the prepare and enable locks to simplify
locking and error handling in the clock core while preserving recursive
locking semantics.

Store IRQ flags per enable guard instance and preserve lockdep
annotations. Use scoped_guard() where early unlocking is required.
Keep explicit locking in __clk_core_init() and __clk_register() for
complex error unwinding.

No functional changes.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/clk/clk.c | 390 +++++++++++++++++++++---------------------------------
 1 file changed, 153 insertions(+), 237 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4f6396725057..c724e01ee5e9 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -6,6 +6,7 @@
  * Standard functionality for the common clock API.  See Documentation/driver-api/clk.rst
  */
 
+#include <linux/cleanup.h>
 #include <linux/clk/clk-conf.h>
 #include <linux/clkdev.h>
 #include <linux/clk.h>
@@ -296,6 +297,8 @@ static void clk_prepare_unlock(void)
 	mutex_unlock(&prepare_lock);
 }
 
+DEFINE_LOCK_GUARD_0(clk_prepare_lock, clk_prepare_lock(), clk_prepare_unlock())
+
 static unsigned long clk_enable_lock(void)
 	__acquires(enable_lock)
 {
@@ -338,6 +341,13 @@ static void clk_enable_unlock(unsigned long flags)
 	spin_unlock_irqrestore(&enable_lock, flags);
 }
 
+DEFINE_LOCK_GUARD_0(clk_enable_lock,
+		    _T->flags = clk_enable_lock(),
+		    clk_enable_unlock(_T->flags),
+		    unsigned long flags)
+DECLARE_LOCK_GUARD_0_ATTRS(clk_enable_lock,
+			   __acquires(enable_lock), __releases(enable_lock))
+
 static bool clk_core_rate_is_protected(struct clk_core *core)
 {
 	return core->protect_count;
@@ -1013,19 +1023,17 @@ void clk_rate_exclusive_put(struct clk *clk)
 	if (!clk)
 		return;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 
 	/*
 	 * if there is something wrong with this consumer protect count, stop
 	 * here before messing with the provider
 	 */
 	if (WARN_ON(clk->exclusive_count <= 0))
-		goto out;
+		return;
 
 	clk_core_rate_unprotect(clk->core);
 	clk->exclusive_count--;
-out:
-	clk_prepare_unlock();
 }
 EXPORT_SYMBOL_GPL(clk_rate_exclusive_put);
 
@@ -1079,10 +1087,9 @@ int clk_rate_exclusive_get(struct clk *clk)
 	if (!clk)
 		return 0;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 	clk_core_rate_protect(clk->core);
 	clk->exclusive_count++;
-	clk_prepare_unlock();
 
 	return 0;
 }
@@ -1142,9 +1149,8 @@ static void clk_core_unprepare(struct clk_core *core)
 
 static void clk_core_unprepare_lock(struct clk_core *core)
 {
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 	clk_core_unprepare(core);
-	clk_prepare_unlock();
 }
 
 /**
@@ -1218,13 +1224,9 @@ static int clk_core_prepare(struct clk_core *core)
 
 static int clk_core_prepare_lock(struct clk_core *core)
 {
-	int ret;
-
-	clk_prepare_lock();
-	ret = clk_core_prepare(core);
-	clk_prepare_unlock();
+	guard(clk_prepare_lock)();
 
-	return ret;
+	return clk_core_prepare(core);
 }
 
 /**
@@ -1277,11 +1279,8 @@ static void clk_core_disable(struct clk_core *core)
 
 static void clk_core_disable_lock(struct clk_core *core)
 {
-	unsigned long flags;
-
-	flags = clk_enable_lock();
+	guard(clk_enable_lock)();
 	clk_core_disable(core);
-	clk_enable_unlock(flags);
 }
 
 /**
@@ -1343,14 +1342,9 @@ static int clk_core_enable(struct clk_core *core)
 
 static int clk_core_enable_lock(struct clk_core *core)
 {
-	unsigned long flags;
-	int ret;
+	guard(clk_enable_lock)();
 
-	flags = clk_enable_lock();
-	ret = clk_core_enable(core);
-	clk_enable_unlock(flags);
-
-	return ret;
+	return clk_core_enable(core);
 }
 
 /**
@@ -1540,7 +1534,6 @@ static void __init clk_unprepare_unused_subtree(struct clk_core *core)
 static void __init clk_disable_unused_subtree(struct clk_core *core)
 {
 	struct clk_core *child;
-	unsigned long flags;
 
 	lockdep_assert_held(&prepare_lock);
 
@@ -1550,30 +1543,23 @@ static void __init clk_disable_unused_subtree(struct clk_core *core)
 	if (core->flags & CLK_OPS_PARENT_ENABLE)
 		clk_core_prepare_enable(core->parent);
 
-	flags = clk_enable_lock();
-
-	if (core->enable_count)
-		goto unlock_out;
-
-	if (core->flags & CLK_IGNORE_UNUSED)
-		goto unlock_out;
-
-	/*
-	 * some gate clocks have special needs during the disable-unused
-	 * sequence.  call .disable_unused if available, otherwise fall
-	 * back to .disable
-	 */
-	if (clk_core_is_enabled(core)) {
-		trace_clk_disable(core);
-		if (core->ops->disable_unused)
-			core->ops->disable_unused(core->hw);
-		else if (core->ops->disable)
-			core->ops->disable(core->hw);
-		trace_clk_disable_complete(core);
+	scoped_guard(clk_enable_lock) {
+		/*
+		 * some gate clocks have special needs during the disable-unused
+		 * sequence.  call .disable_unused if available, otherwise fall
+		 * back to .disable
+		 */
+		if (!core->enable_count && !(core->flags & CLK_IGNORE_UNUSED) &&
+		    clk_core_is_enabled(core)) {
+			trace_clk_disable(core);
+			if (core->ops->disable_unused)
+				core->ops->disable_unused(core->hw);
+			else if (core->ops->disable)
+				core->ops->disable(core->hw);
+			trace_clk_disable_complete(core);
+		}
 	}
 
-unlock_out:
-	clk_enable_unlock(flags);
 	if (core->flags & CLK_OPS_PARENT_ENABLE)
 		clk_core_disable_unprepare(core->parent);
 }
@@ -1605,21 +1591,19 @@ static int __init clk_disable_unused(void)
 	 * Grab the prepare lock to keep the clk topology stable while iterating
 	 * over clks.
 	 */
-	clk_prepare_lock();
-
-	hlist_for_each_entry(core, &clk_root_list, child_node)
-		clk_disable_unused_subtree(core);
+	scoped_guard(clk_prepare_lock) {
+		hlist_for_each_entry(core, &clk_root_list, child_node)
+			clk_disable_unused_subtree(core);
 
-	hlist_for_each_entry(core, &clk_orphan_list, child_node)
-		clk_disable_unused_subtree(core);
+		hlist_for_each_entry(core, &clk_orphan_list, child_node)
+			clk_disable_unused_subtree(core);
 
-	hlist_for_each_entry(core, &clk_root_list, child_node)
-		clk_unprepare_unused_subtree(core);
-
-	hlist_for_each_entry(core, &clk_orphan_list, child_node)
-		clk_unprepare_unused_subtree(core);
+		hlist_for_each_entry(core, &clk_root_list, child_node)
+			clk_unprepare_unused_subtree(core);
 
-	clk_prepare_unlock();
+		hlist_for_each_entry(core, &clk_orphan_list, child_node)
+			clk_unprepare_unused_subtree(core);
+	}
 
 	clk_pm_runtime_put_all();
 
@@ -1853,7 +1837,7 @@ long clk_round_rate(struct clk *clk, unsigned long rate)
 	if (!clk)
 		return 0;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 
 	if (clk->exclusive_count)
 		clk_core_rate_unprotect(clk->core);
@@ -1869,8 +1853,6 @@ long clk_round_rate(struct clk *clk, unsigned long rate)
 	if (clk->exclusive_count)
 		clk_core_rate_protect(clk->core);
 
-	clk_prepare_unlock();
-
 	if (ret)
 		return ret;
 
@@ -1963,16 +1945,12 @@ static long clk_core_get_accuracy_recalc(struct clk_core *core)
  */
 long clk_get_accuracy(struct clk *clk)
 {
-	long accuracy;
-
 	if (!clk)
 		return 0;
 
-	clk_prepare_lock();
-	accuracy = clk_core_get_accuracy_recalc(clk->core);
-	clk_prepare_unlock();
+	guard(clk_prepare_lock)();
 
-	return accuracy;
+	return clk_core_get_accuracy_recalc(clk->core);
 }
 EXPORT_SYMBOL_GPL(clk_get_accuracy);
 
@@ -2049,16 +2027,12 @@ static unsigned long clk_core_get_rate_recalc(struct clk_core *core)
  */
 unsigned long clk_get_rate(struct clk *clk)
 {
-	unsigned long rate;
-
 	if (!clk)
 		return 0;
 
-	clk_prepare_lock();
-	rate = clk_core_get_rate_recalc(clk->core);
-	clk_prepare_unlock();
+	guard(clk_prepare_lock)();
 
-	return rate;
+	return clk_core_get_rate_recalc(clk->core);
 }
 EXPORT_SYMBOL_GPL(clk_get_rate);
 
@@ -2165,7 +2139,6 @@ static void clk_reparent(struct clk_core *core, struct clk_core *new_parent)
 static struct clk_core *__clk_set_parent_before(struct clk_core *core,
 					   struct clk_core *parent)
 {
-	unsigned long flags;
 	struct clk_core *old_parent = core->parent;
 
 	/*
@@ -2201,9 +2174,8 @@ static struct clk_core *__clk_set_parent_before(struct clk_core *core,
 	}
 
 	/* update the clk tree topology */
-	flags = clk_enable_lock();
+	guard(clk_enable_lock)();
 	clk_reparent(core, parent);
-	clk_enable_unlock(flags);
 
 	return old_parent;
 }
@@ -2231,7 +2203,6 @@ static void __clk_set_parent_after(struct clk_core *core,
 static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
 			    u8 p_index)
 {
-	unsigned long flags;
 	int ret = 0;
 	struct clk_core *old_parent;
 
@@ -2246,9 +2217,8 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
 	trace_clk_set_parent_complete(core, parent);
 
 	if (ret) {
-		flags = clk_enable_lock();
-		clk_reparent(core, old_parent);
-		clk_enable_unlock(flags);
+		scoped_guard(clk_enable_lock)
+			clk_reparent(core, old_parent);
 
 		__clk_set_parent_after(core, old_parent, parent);
 
@@ -2651,7 +2621,7 @@ int clk_set_rate(struct clk *clk, unsigned long rate)
 		return 0;
 
 	/* prevent racing with updates to the clock topology */
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 
 	if (clk->exclusive_count)
 		clk_core_rate_unprotect(clk->core);
@@ -2661,8 +2631,6 @@ int clk_set_rate(struct clk *clk, unsigned long rate)
 	if (clk->exclusive_count)
 		clk_core_rate_protect(clk->core);
 
-	clk_prepare_unlock();
-
 	return ret;
 }
 EXPORT_SYMBOL_GPL(clk_set_rate);
@@ -2694,7 +2662,7 @@ int clk_set_rate_exclusive(struct clk *clk, unsigned long rate)
 		return 0;
 
 	/* prevent racing with updates to the clock topology */
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 
 	/*
 	 * The temporary protection removal is not here, on purpose
@@ -2708,8 +2676,6 @@ int clk_set_rate_exclusive(struct clk *clk, unsigned long rate)
 		clk->exclusive_count++;
 	}
 
-	clk_prepare_unlock();
-
 	return ret;
 }
 EXPORT_SYMBOL_GPL(clk_set_rate_exclusive);
@@ -2793,18 +2759,12 @@ static int clk_set_rate_range_nolock(struct clk *clk,
  */
 int clk_set_rate_range(struct clk *clk, unsigned long min, unsigned long max)
 {
-	int ret;
-
 	if (!clk)
 		return 0;
 
-	clk_prepare_lock();
-
-	ret = clk_set_rate_range_nolock(clk, min, max);
+	guard(clk_prepare_lock)();
 
-	clk_prepare_unlock();
-
-	return ret;
+	return clk_set_rate_range_nolock(clk, min, max);
 }
 EXPORT_SYMBOL_GPL(clk_set_rate_range);
 
@@ -2868,19 +2828,17 @@ int clk_hw_set_spread_spectrum(struct clk_hw *hw, const struct clk_spread_spectr
 
 	core = hw->core;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 
 	ret = clk_pm_runtime_get(core);
 	if (ret)
-		goto fail;
+		return ret;
 
 	if (core->ops->set_spread_spectrum)
 		ret = core->ops->set_spread_spectrum(hw, ss_conf);
 
 	clk_pm_runtime_put(core);
 
-fail:
-	clk_prepare_unlock();
 	return ret;
 }
 EXPORT_SYMBOL_GPL(clk_hw_set_spread_spectrum);
@@ -2893,17 +2851,12 @@ EXPORT_SYMBOL_GPL(clk_hw_set_spread_spectrum);
  */
 struct clk *clk_get_parent(struct clk *clk)
 {
-	struct clk *parent;
-
 	if (!clk)
 		return NULL;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 	/* TODO: Create a per-user clk and change callers to call clk_put */
-	parent = !clk->core->parent ? NULL : clk->core->parent->hw->clk;
-	clk_prepare_unlock();
-
-	return parent;
+	return !clk->core->parent ? NULL : clk->core->parent->hw->clk;
 }
 EXPORT_SYMBOL_GPL(clk_get_parent);
 
@@ -3048,7 +3001,7 @@ int clk_set_parent(struct clk *clk, struct clk *parent)
 	if (!clk)
 		return 0;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 
 	if (clk->exclusive_count)
 		clk_core_rate_unprotect(clk->core);
@@ -3059,8 +3012,6 @@ int clk_set_parent(struct clk *clk, struct clk *parent)
 	if (clk->exclusive_count)
 		clk_core_rate_protect(clk->core);
 
-	clk_prepare_unlock();
-
 	return ret;
 }
 EXPORT_SYMBOL_GPL(clk_set_parent);
@@ -3122,7 +3073,7 @@ int clk_set_phase(struct clk *clk, int degrees)
 	if (degrees < 0)
 		degrees += 360;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 
 	if (clk->exclusive_count)
 		clk_core_rate_unprotect(clk->core);
@@ -3132,8 +3083,6 @@ int clk_set_phase(struct clk *clk, int degrees)
 	if (clk->exclusive_count)
 		clk_core_rate_protect(clk->core);
 
-	clk_prepare_unlock();
-
 	return ret;
 }
 EXPORT_SYMBOL_GPL(clk_set_phase);
@@ -3163,16 +3112,12 @@ static int clk_core_get_phase(struct clk_core *core)
  */
 int clk_get_phase(struct clk *clk)
 {
-	int ret;
-
 	if (!clk)
 		return 0;
 
-	clk_prepare_lock();
-	ret = clk_core_get_phase(clk->core);
-	clk_prepare_unlock();
+	guard(clk_prepare_lock)();
 
-	return ret;
+	return clk_core_get_phase(clk->core);
 }
 EXPORT_SYMBOL_GPL(clk_get_phase);
 
@@ -3292,7 +3237,7 @@ int clk_set_duty_cycle(struct clk *clk, unsigned int num, unsigned int den)
 	duty.num = num;
 	duty.den = den;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 
 	if (clk->exclusive_count)
 		clk_core_rate_unprotect(clk->core);
@@ -3302,8 +3247,6 @@ int clk_set_duty_cycle(struct clk *clk, unsigned int num, unsigned int den)
 	if (clk->exclusive_count)
 		clk_core_rate_protect(clk->core);
 
-	clk_prepare_unlock();
-
 	return ret;
 }
 EXPORT_SYMBOL_GPL(clk_set_duty_cycle);
@@ -3314,14 +3257,12 @@ static int clk_core_get_scaled_duty_cycle(struct clk_core *core,
 	struct clk_duty *duty = &core->duty;
 	int ret;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 
 	ret = clk_core_update_duty_cycle_nolock(core);
 	if (!ret)
 		ret = mult_frac(scale, duty->num, duty->den);
 
-	clk_prepare_unlock();
-
 	return ret;
 }
 
@@ -3448,13 +3389,12 @@ static int clk_summary_show(struct seq_file *s, void *data)
 	if (ret)
 		return ret;
 
-	clk_prepare_lock();
-
-	for (; *lists; lists++)
-		hlist_for_each_entry(c, *lists, child_node)
-			clk_summary_show_subtree(s, c, 0);
+	scoped_guard(clk_prepare_lock) {
+		for (; *lists; lists++)
+			hlist_for_each_entry(c, *lists, child_node)
+				clk_summary_show_subtree(s, c, 0);
+	}
 
-	clk_prepare_unlock();
 	clk_pm_runtime_put_all();
 
 	return 0;
@@ -3511,18 +3451,17 @@ static int clk_dump_show(struct seq_file *s, void *data)
 
 	seq_putc(s, '{');
 
-	clk_prepare_lock();
-
-	for (; *lists; lists++) {
-		hlist_for_each_entry(c, *lists, child_node) {
-			if (!first_node)
-				seq_putc(s, ',');
-			first_node = false;
-			clk_dump_subtree(s, c, 0);
+	scoped_guard(clk_prepare_lock) {
+		for (; *lists; lists++) {
+			hlist_for_each_entry(c, *lists, child_node) {
+				if (!first_node)
+					seq_putc(s, ',');
+				first_node = false;
+				clk_dump_subtree(s, c, 0);
+			}
 		}
 	}
 
-	clk_prepare_unlock();
 	clk_pm_runtime_put_all();
 
 	seq_puts(s, "}\n");
@@ -3540,13 +3479,10 @@ DEFINE_SHOW_ATTRIBUTE(clk_dump);
 static int clk_rate_set(void *data, u64 val)
 {
 	struct clk_core *core = data;
-	int ret;
 
-	clk_prepare_lock();
-	ret = clk_core_set_rate_nolock(core, val);
-	clk_prepare_unlock();
+	guard(clk_prepare_lock)();
 
-	return ret;
+	return clk_core_set_rate_nolock(core, val);
 }
 
 #define clk_rate_mode	0644
@@ -3555,13 +3491,10 @@ static int clk_phase_set(void *data, u64 val)
 {
 	struct clk_core *core = data;
 	int degrees = do_div(val, 360);
-	int ret;
 
-	clk_prepare_lock();
-	ret = clk_core_set_phase_nolock(core, degrees);
-	clk_prepare_unlock();
+	guard(clk_prepare_lock)();
 
-	return ret;
+	return clk_core_set_phase_nolock(core, degrees);
 }
 
 #define clk_phase_mode	0644
@@ -3602,9 +3535,8 @@ static int clk_rate_get(void *data, u64 *val)
 {
 	struct clk_core *core = data;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 	*val = clk_core_get_rate_recalc(core);
-	clk_prepare_unlock();
 
 	return 0;
 }
@@ -3742,9 +3674,8 @@ static ssize_t current_parent_write(struct file *file, const char __user *ubuf,
 	if (!parent)
 		return -ENOENT;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 	err = clk_core_set_parent_nolock(core, parent);
-	clk_prepare_unlock();
 	if (err)
 		return err;
 
@@ -3776,9 +3707,8 @@ static int clk_min_rate_show(struct seq_file *s, void *data)
 	struct clk_core *core = s->private;
 	unsigned long min_rate, max_rate;
 
-	clk_prepare_lock();
-	clk_core_get_boundaries(core, &min_rate, &max_rate);
-	clk_prepare_unlock();
+	scoped_guard(clk_prepare_lock)
+		clk_core_get_boundaries(core, &min_rate, &max_rate);
 	seq_printf(s, "%lu\n", min_rate);
 
 	return 0;
@@ -3790,9 +3720,8 @@ static int clk_max_rate_show(struct seq_file *s, void *data)
 	struct clk_core *core = s->private;
 	unsigned long min_rate, max_rate;
 
-	clk_prepare_lock();
-	clk_core_get_boundaries(core, &min_rate, &max_rate);
-	clk_prepare_unlock();
+	scoped_guard(clk_prepare_lock)
+		clk_core_get_boundaries(core, &min_rate, &max_rate);
 	seq_printf(s, "%lu\n", max_rate);
 
 	return 0;
@@ -4192,9 +4121,8 @@ static int __clk_core_init(struct clk_core *core)
  */
 static void clk_core_link_consumer(struct clk_core *core, struct clk *clk)
 {
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 	hlist_add_head(&clk->clks_node, &core->clks);
-	clk_prepare_unlock();
 }
 
 /**
@@ -4648,57 +4576,52 @@ static void clk_core_evict_parent_cache(struct clk_core *core)
  */
 void clk_unregister(struct clk *clk)
 {
-	unsigned long flags;
-	const struct clk_ops *ops;
-
 	if (!clk || WARN_ON_ONCE(IS_ERR(clk)))
 		return;
 
 	clk_debug_unregister(clk->core);
 
-	clk_prepare_lock();
+	scoped_guard(clk_prepare_lock) {
+		const struct clk_ops *ops = clk->core->ops;
 
-	ops = clk->core->ops;
-	if (ops == &clk_nodrv_ops) {
-		pr_err("%s: unregistered clock: %s\n", __func__,
-		       clk->core->name);
-		clk_prepare_unlock();
-		return;
-	}
-	/*
-	 * Assign empty clock ops for consumers that might still hold
-	 * a reference to this clock.
-	 */
-	flags = clk_enable_lock();
-	clk->core->ops = &clk_nodrv_ops;
-	clk_enable_unlock(flags);
+		if (ops == &clk_nodrv_ops) {
+			pr_err("%s: unregistered clock: %s\n", __func__,
+			       clk->core->name);
+			return;
+		}
+		/*
+		 * Assign empty clock ops for consumers that might still hold
+		 * a reference to this clock.
+		 */
+		scoped_guard(clk_enable_lock)
+			clk->core->ops = &clk_nodrv_ops;
 
-	if (ops->terminate)
-		ops->terminate(clk->core->hw);
+		if (ops->terminate)
+			ops->terminate(clk->core->hw);
 
-	if (!hlist_empty(&clk->core->children)) {
-		struct clk_core *child;
-		struct hlist_node *t;
+		if (!hlist_empty(&clk->core->children)) {
+			struct clk_core *child;
+			struct hlist_node *t;
 
-		/* Reparent all children to the orphan list. */
-		hlist_for_each_entry_safe(child, t, &clk->core->children,
-					  child_node)
-			clk_core_set_parent_nolock(child, NULL);
-	}
+			/* Reparent all children to the orphan list. */
+			hlist_for_each_entry_safe(child, t, &clk->core->children,
+						  child_node)
+				clk_core_set_parent_nolock(child, NULL);
+		}
 
-	clk_core_evict_parent_cache(clk->core);
+		clk_core_evict_parent_cache(clk->core);
 
-	hash_del(&clk->core->hashtable_node);
-	hlist_del_init(&clk->core->child_node);
+		hash_del(&clk->core->hashtable_node);
+		hlist_del_init(&clk->core->child_node);
 
-	if (clk->core->prepare_count)
-		pr_warn("%s: unregistering prepared clock: %s\n",
-					__func__, clk->core->name);
+		if (clk->core->prepare_count)
+			pr_warn("%s: unregistering prepared clock: %s\n",
+				__func__, clk->core->name);
 
-	if (clk->core->protect_count)
-		pr_warn("%s: unregistering protected clock: %s\n",
-					__func__, clk->core->name);
-	clk_prepare_unlock();
+		if (clk->core->protect_count)
+			pr_warn("%s: unregistering protected clock: %s\n",
+				__func__, clk->core->name);
+	}
 
 	kref_put(&clk->core->ref, __clk_release);
 	free_clk(clk);
@@ -4840,27 +4763,25 @@ void __clk_put(struct clk *clk)
 	if (!clk || WARN_ON_ONCE(IS_ERR(clk)))
 		return;
 
-	clk_prepare_lock();
-
-	/*
-	 * Before calling clk_put, all calls to clk_rate_exclusive_get() from a
-	 * given user should be balanced with calls to clk_rate_exclusive_put()
-	 * and by that same consumer
-	 */
-	if (WARN_ON(clk->exclusive_count)) {
-		/* We voiced our concern, let's sanitize the situation */
-		clk->core->protect_count -= (clk->exclusive_count - 1);
-		clk_core_rate_unprotect(clk->core);
-		clk->exclusive_count = 0;
-	}
-
-	clk_core_unlink_consumer(clk);
+	scoped_guard(clk_prepare_lock) {
+		/*
+		 * Before calling clk_put, all calls to clk_rate_exclusive_get() from a
+		 * given user should be balanced with calls to clk_rate_exclusive_put()
+		 * and by that same consumer
+		 */
+		if (WARN_ON(clk->exclusive_count)) {
+			/* We voiced our concern, let's sanitize the situation */
+			clk->core->protect_count -= (clk->exclusive_count - 1);
+			clk_core_rate_unprotect(clk->core);
+			clk->exclusive_count = 0;
+		}
 
-	/* If we had any boundaries on that clock, let's drop them. */
-	if (clk->min_rate > 0 || clk->max_rate < ULONG_MAX)
-		clk_set_rate_range_nolock(clk, 0, ULONG_MAX);
+		clk_core_unlink_consumer(clk);
 
-	clk_prepare_unlock();
+		/* If we had any boundaries on that clock, let's drop them. */
+		if (clk->min_rate > 0 || clk->max_rate < ULONG_MAX)
+			clk_set_rate_range_nolock(clk, 0, ULONG_MAX);
+	}
 
 	owner = clk->core->owner;
 	kref_put(&clk->core->ref, __clk_release);
@@ -4894,36 +4815,34 @@ void __clk_put(struct clk *clk)
 int clk_notifier_register(struct clk *clk, struct notifier_block *nb)
 {
 	struct clk_notifier *cn;
-	int ret = -ENOMEM;
+	int ret;
 
 	if (!clk || !nb)
 		return -EINVAL;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 
 	/* search the list of notifiers for this clk */
 	list_for_each_entry(cn, &clk_notifier_list, node)
 		if (cn->clk == clk)
-			goto found;
+			break;
 
 	/* if clk wasn't in the notifier list, allocate new clk_notifier */
-	cn = kzalloc_obj(*cn);
-	if (!cn)
-		goto out;
+	if (list_entry_is_head(cn, &clk_notifier_list, node)) {
+		cn = kzalloc_obj(*cn);
+		if (!cn)
+			return -ENOMEM;
 
-	cn->clk = clk;
-	srcu_init_notifier_head(&cn->notifier_head);
+		cn->clk = clk;
+		srcu_init_notifier_head(&cn->notifier_head);
 
-	list_add(&cn->node, &clk_notifier_list);
+		list_add(&cn->node, &clk_notifier_list);
+	}
 
-found:
 	ret = srcu_notifier_chain_register(&cn->notifier_head, nb);
 
 	clk->core->notifier_count++;
 
-out:
-	clk_prepare_unlock();
-
 	return ret;
 }
 EXPORT_SYMBOL_GPL(clk_notifier_register);
@@ -4947,7 +4866,7 @@ int clk_notifier_unregister(struct clk *clk, struct notifier_block *nb)
 	if (!clk || !nb)
 		return -EINVAL;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 
 	list_for_each_entry(cn, &clk_notifier_list, node) {
 		if (cn->clk == clk) {
@@ -4965,8 +4884,6 @@ int clk_notifier_unregister(struct clk *clk, struct notifier_block *nb)
 		}
 	}
 
-	clk_prepare_unlock();
-
 	return ret;
 }
 EXPORT_SYMBOL_GPL(clk_notifier_unregister);
@@ -5011,9 +4928,8 @@ EXPORT_SYMBOL_GPL(devm_clk_notifier_register);
 #ifdef CONFIG_OF
 static void clk_core_reparent_orphans(void)
 {
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 	clk_core_reparent_orphans_nolock();
-	clk_prepare_unlock();
 }
 
 /**

-- 
2.56.0

