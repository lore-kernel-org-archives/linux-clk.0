Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678469;
	b=lkGG8XVFYjO2Bpo7ZrIycN4TQHUo6uLisPsGwmnqt6gZlL3uP+AnjpIdP4o1bnJy5nsG
	 MPe5VGBtyGaxOez8wVEKlArR7QCcmCdU1ooo5pNwAXI2II1/J7T2zqV5e+WPKpQF68+2k
	 8dB8kexmEa1px9QVTgtLrsq26t/sICxQZ+YEssRFhDXyqqwDBsJ6cGas9TdNGcnISqX2n
	 /Tf6JNbmmmsMaBfvOt6r6/K7aV4HRPeVXbu2dDY728i7Wj2ihHV/xl3ZU4NhoOChbHKMi
	 iPzOajgk35s95o6YzqzhqL2Laykhj2rTx2iUEZsuZPPWPiDZDQBGboKSkZ1PGbPVUkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=S3ubBKyQYFLGsWvBL9iPraQzIq4ea2hFkR2OXoZ23lA=;
	b=DSPU7bce2D8x/VwdAz5ltN1pkVfinjKhpid6hYO67OuyK66dcnsEXT57QHKKZ1mQzUM7
	 BriXtvVHtvzBG08jU62ywopNR7/uFOcxaaTXrnBdhqmHFcH5uPlfs2hI29xNXogRBISYm
	 jA8TeUJDkHXtu7og858tgWIlZt8g5sz+1ew7BhNfDT5bP8EzED/84/5iL5DhJlL6IwHuW
	 pg/7ue8y5/tIK9zeT1ug5tg97N/x767h8j5QMAh8enq2iFFe2Q0QsUv5ZjIQ9FMO9PJ07
	 u+EYC5ONiKBpZWuY2e407rgMDEQHZdbw4fP8QLfRCDZTDcamjQOEwNcbBfRmd/rOfEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kiLnr9ZX;
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0646C606A6A0
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 00:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0646C606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kiLnr9ZX
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so4611604b6e.0
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 16:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678467; x=1799283267; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S3ubBKyQYFLGsWvBL9iPraQzIq4ea2hFkR2OXoZ23lA=;
        b=kiLnr9ZXJFXhN1oFly+GmTqY4pyV91J8k0zSe4swjS3VpsI/LhH1NJDEs/h50HQsbq
         GSMQ/VTdiQdB5QlqRk0lOXFtICLwWo9c7jb3Ct31CG68Q9Czh1AQZTn2jZJpOg/8aAMT
         baD/6o5NWNQ+cNbnXu916F4cpx3JSWm+XYi68NVFREMXWcNETxz4JGeze+hcacmrQ9eE
         gQCrGor0eMTqRQGz/YOnr3MHNAYJLAgd06ibXZYtRpux/pQTebEyCh55ArOlywYlUlOo
         zNrNNVoVR+fCCwQU6VvEqTuyeSomskXprQblPVeTHuq1PFnQUILus+U/SlHLzk8lUZ7h
         dwvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678467; x=1799283267;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S3ubBKyQYFLGsWvBL9iPraQzIq4ea2hFkR2OXoZ23lA=;
        b=s73xqAeJPBe4lg4YYKhj8I5Rdssx7sHj1D95hu/JiKXbQBKIuIHMPLzlnEeTaVJZHb
         dQ4/ehqMZnr9PWIatOx3TwIKfORrnAjIzHifPc8SnsOl1k4FvSzEx6BwL9tyKJxfk8Ti
         JuNOEZkaIlPPPrKBZpU/4iSFa7OgURe8WFVYHY5ApHrM+Ze+vBGYOuNSX5ceSv5XJYCq
         3GYPbDowbVG9mELQwLPAsyybJzX45adz4jnZsTnlqiSfrG+XMJ58TVf6gJ09do69LLTf
         JBEoS1+qYYbzW9BP1cIXjgSNim9qnlDkrqn12pZIIqDWO/ysJYveObXi0BaGfwEq6RI0
         zN8Q==
X-Gm-Message-State: AB4q+uGANc0ZKuT/xUMAvct1s2/zwV4BS9GwZ2IEzHhHow8svokhQBLd
	xJqONKCnsxoZf9UMyzW8bz1N8iylPFyaTlBOsmBizWgKc6lyI1s+mZq4
X-Gm-Gg: AZFdTZfuv7yKUipORq7q5NXxmoOL0KoqEB1QgvNvdNQ+iozYFiEnTBv5Mfcs2sEydKs
	1BE3KCgMCQj3OvTTU86GZ2P+c0Rd/e+zuMAL9461oPWnTo6VPdYAfTpFQ2yLN4h5gTrutuv6CTT
	Iee/ZxO+6i5ujPrYKztywoMOZwxHJxBRHNi65t5WsikPHC43j/hM1d7/Y/RdK4FDeVr/SkVE4rD
	vXdfNwLNBWXBU/zlwuxT6S5PZwbHq9FH82xMs6ZEVTC0wajiQ3aw1uk7ijLQcsENj+dayXk/Qvq
	GWeI5Yr4poqbW22b+kEEP6a/fVp0Fm1vFLwQbJQV7SuZYrx66+oVg8RLF58o16vvZABFoW4a381
	32vd7jzow3av1rw6Mri8OrGGA49VeHUEmf40Fua0lPrFA1vy4xika3Qrukujp5gbDCeD9LiiNFp
	2ljwKMJ3JDChemta1TnoSH+xHRcLXnFQjHK+sOAo8nuDOtLEey12JcB2YgdAuTvY1QwJQSLYzUo
	j8HJPsDhYFYqYBYP2h2XoOJGe+D8DMr0zkSkKh753QPSuom3O+/bbSIhXeHsIogc6fsFzxbRUN2
	vdhIJxeCMirOy7j9l8dAoKwlbVNTwhp4j8PIdW0PnR+mXZdnHGzEpWrPlO0vaQaqKfNe+51Ckem
	B3DlsNmpL3YIQV9SrIRCQChuPLmZkyD8yV+JS/1hHSPK0vuD9jIQv2yWygHsRFpCr8E9YMIKBdB
	XiQaEDhaPgMK+O2ag3a7DZC6ZP95DqF2cixWQnR4u298+xsHXfzzqCZ0PPilO08O5P0nlUJbAlJ
	bk=
X-Received: by 2002:a05:6808:4fc8:b0:564:5fe0:dd80 with SMTP id 5614622812f47-5899d0adc66mr23562571b6e.49.1798678466712;
        Wed, 30 Dec 2026 16:54:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:48 -0700
Subject: [PATCH v7 21/25] clk: Propagate runtime PM errors when predicting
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-21-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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
record pointer when the request ends. Provide a reusable proposal at
clock registration so ordinary plans need no proposal allocation,
even for large subtrees. Overlapping nested requests need temporary
records, and the separate runtime-PM reference array can grow beyond
its inline entries. Track each proposal's PRE and application visits
independently of the live child list, which callbacks can change.
Read the next child link after callbacks return. If the current child
has moved away, restart from the live head and skip completed visits.
Saving a successor across a callback can follow it onto another list
and miss the remaining children's vetoes. Reject a PRE attachment that
has no outer proposal or moved under a different planned parent within
the active plan: its nested change validated a different input, not the
pending branch rate. Mark enclosing plans when the topology changes and
validate the affected tree after acquiring runtime-PM references. This
also catches insertion behind the PRE cursor, cross-branch moves, and
attachment by a resume callback. Abort outer preparations before
changing hardware; the completed nested parent switch remains in place.

An attachment during POST has already refreshed its subtree. Reuse
the normal completion check so an unchanged clock does not receive a
duplicate POST, while still applying planned descendants through their
own request records.

With CONFIG_DEBUG_FS enabled on 64-bit builds, struct clk_core is
already 280 bytes and uses a 512-byte slab object, so embed the
reusable 64-byte proposal inline to avoid an extra allocation and slab
object. On 32-bit builds, the 36-byte proposal also fits within the
existing 192-byte slab object (176 bytes without debugfs, 188 bytes
with debugfs), so embed it there too. On 64-bit builds without debugfs,
the 248-byte core and 64-byte proposal fit separate 256- and 64-byte
slab objects rather than a 512-byte object; keep them separate only in
that configuration.

Unregistration cannot leave children pointing at a freed parent if
prediction or a notifier prevents their normal detach. Force the
remaining child onto the orphan list under the enable lock and release
its inherited enable, prepare and protection references. Detach children
before replacing the parent's operations and terminating its provider,
so those references can still be released. Recheck the live child list
after callbacks and leave a child on a surviving parent if it moved
during PRE. Propagate a protected orphan's vote when adopting it,
including after a parent replacement. Refresh orphan rates through
the non-vetoable completion path.

Migrate prepare and enable state only after acquiring all required
references. On failure, unwind the temporary references without
changing the topology and return the error to the parent or rate
request. If the old and proposed parents share an adjustable ancestor
whose rate already changed, refresh the surviving subtree from the old
parent's live rate and deliver POST without programming dividers planned
for the failed parent. Collect runtime-PM references for a migrating
clock's surviving ancestor path under a shared changing root so a
failed resume on that branch aborts before the root changes rate. When
the proposed parent is visited before the old parent, defer that refresh
until the old parent updates its rate (with a post-walk pass if
callbacks move the old parent). Leave clocks on an unchanged parent for
ABORT so temporary PRE dividers unwind. A prepared orphan must stay
orphaned if its parent cannot resume or enable, rather than later
releasing references that its failed adoption never acquired. Suppress
repeated automatic attempts after an acquisition failure: every
unrelated registration otherwise repeats failing hardware polling under
the global prepare lock. A consumer can retry explicitly. Record the
failed parent's identity so evicting an unused alternate input cannot
restart the failing attempt. Keep that identity through a failed
provisional switch and rollback. A successful adoption or removal of
that failed source clears it, so a replacement provider can adopt the
orphan normally.

Share orphan attachment between the automatic scan and an explicit
retry of the hardware-selected parent. Prepared parent-gated or
rate-protected orphans cannot use an ordinary parent switch, and a
critical clock cannot drop its last preparation to remove that
restriction. Permit repairing their failed adoption without programming
a new hardware source while keeping the normal rate-prediction,
runtime-PM error propagation, PRE/POST/ABORT notification, and
post-PRE topology validation path. Keep normal protection checks for a
different source, and read the selected parent with the orphan's
runtime-PM reference held.

Fixes: 9a34b45397e5 ("clk: Add support for runtime PM")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Marek Szyprowski <m.szyprowski@samsung.com>
---
 drivers/clk/clk.c | 793 +++++++++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 643 insertions(+), 150 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 76281ada4ee5..e2e2873df229 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -74,6 +74,29 @@ struct clk_notifier_change {
 	unsigned long new_rate;
 };
 
+struct clk_rate_change {
+	struct clk_core *core;
+	struct clk_core *parent;
+	struct clk_core *child;
+	const struct clk_notifier_context *context;
+	struct clk_rate_change *previous;
+	struct clk_rate_change *next;
+	unsigned long rate;
+	int error;
+	u8 parent_index;
+	bool pre_visited:1;
+	bool validation_visited:1;
+	bool applied:1;
+	bool reparent:1;
+	bool pm_collected:1;
+	bool refresh_only:1;
+	bool rate_changed:1;
+};
+
+#if defined(CONFIG_DEBUG_FS) || !defined(CONFIG_64BIT)
+#define CLK_CORE_EMBED_RATE_CHANGE
+#endif
+
 /**
  * struct clk_core - The internal state of a clk in the clk tree.
  * @name:              Unique name of the clk for identification.
@@ -87,22 +110,18 @@ struct clk_notifier_change {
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
+ * @rate_change:       Reusable rate proposal, shadowed by overlapping requests.
  * @flags:             Clock property and capability flags. See
  *                     `clk framework flags`.
  * @orphan:            True if this clk is currently orphaned.
  * @rpm_enabled:       True if runtime power management is enabled for this clk.
  * @rate_pm_held:      Runtime PM reference held by a rate change.
+ * @failed_parent:     Parent whose automatic adoption failed.
  * @enable_count:      Reference count of enables.
  * @prepare_count:     Reference count of prepares.
  * @protect_count:     Protection reference count against disable.
@@ -119,6 +138,7 @@ struct clk_notifier_change {
  * @notifier_count:    Number of notifiers registered for this clk.
  * @dentry:            DebugFS entry for this clk.
  * @debug_node:        DebugFS node for this clk.
+ * @base_rate_change:  Reusable rate proposal embedded when it fits the slab bucket.
  * @ref:               Reference count for structure lifetime management.
  *
  * Managed by the clk framework. Clk providers and consumers do not interact
@@ -136,14 +156,12 @@ struct clk_core {
 	struct hlist_node	rpm_node;
 	struct device_node	*of_node;
 	struct clk_core		*parent;
+	struct clk_core		*failed_parent;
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
@@ -165,6 +183,9 @@ struct clk_core {
 #ifdef CONFIG_DEBUG_FS
 	struct dentry		*dentry;
 	struct hlist_node	debug_node;
+#endif
+#ifdef CLK_CORE_EMBED_RATE_CHANGE
+	struct clk_rate_change	base_rate_change;
 #endif
 	struct kref		ref;
 };
@@ -1894,6 +1915,12 @@ EXPORT_SYMBOL_GPL(clk_round_rate);
 
 #define CLK_RATE_PM_INLINE_REFS 8
 
+struct clk_rate_context {
+	struct clk_rate_change *changes;
+	bool topology_changed;
+	bool deferred_refresh;
+};
+
 struct clk_rate_pm_context {
 	struct clk_core *inline_refs[CLK_RATE_PM_INLINE_REFS];
 	struct clk_core **refs;
@@ -1906,6 +1933,7 @@ struct clk_rate_pm_context {
 struct clk_notifier_context {
 	struct clk_notifier_context *parent;
 	struct list_head pending;
+	struct clk_rate_context *rates;
 	unsigned int pending_count;
 	u64 cookie;
 };
@@ -1917,6 +1945,7 @@ static void clk_notifier_begin_change(struct clk_notifier_context *ctx)
 {
 	lockdep_assert_held(&prepare_lock);
 	INIT_LIST_HEAD(&ctx->pending);
+	ctx->rates = NULL;
 	ctx->pending_count = 0;
 	ctx->parent = clk_active_change;
 	ctx->cookie = ++clk_change_cookie;
@@ -2136,16 +2165,23 @@ long clk_get_accuracy(struct clk *clk)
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
@@ -2175,7 +2211,7 @@ static void __clk_recalc_rates(struct clk_core *core, bool update_req,
 	if (core->parent)
 		parent_rate = core->parent->rate;
 
-	core->rate = clk_recalc(core, parent_rate);
+	clk_recalc(core, parent_rate, &core->rate);
 	if (update_req)
 		core->req_rate = core->rate;
 
@@ -2295,6 +2331,7 @@ static void clk_core_update_orphan_status(struct clk_core *core, bool is_orphan)
 
 static void clk_reparent(struct clk_core *core, struct clk_core *new_parent)
 {
+	struct clk_notifier_context *ctx;
 	bool was_orphan = core->orphan;
 
 	hlist_del(&core->child_node);
@@ -2302,10 +2339,6 @@ static void clk_reparent(struct clk_core *core, struct clk_core *new_parent)
 	if (new_parent) {
 		bool becomes_orphan = new_parent->orphan;
 
-		/* avoid duplicate POST_RATE_CHANGE notifications */
-		if (new_parent->new_child == core)
-			new_parent->new_child = NULL;
-
 		hlist_add_head(&core->child_node, &new_parent->children);
 
 		if (was_orphan != becomes_orphan)
@@ -2317,13 +2350,17 @@ static void clk_reparent(struct clk_core *core, struct clk_core *new_parent)
 	}
 
 	core->parent = new_parent;
+	for (ctx = clk_active_change; ctx; ctx = ctx->parent)
+		if (ctx->rates)
+			ctx->rates->topology_changed = true;
 }
 
-static struct clk_core *__clk_set_parent_before(struct clk_core *core,
-					   struct clk_core *parent)
+static int __clk_set_parent_before(struct clk_core *core,
+				   struct clk_core *parent)
 {
 	unsigned long flags;
 	struct clk_core *old_parent = core->parent;
+	int ret;
 
 	/*
 	 * 1. enable parents for CLK_OPS_PARENT_ENABLE clock
@@ -2347,14 +2384,24 @@ static struct clk_core *__clk_set_parent_before(struct clk_core *core,
 
 	/* enable old_parent & parent if CLK_OPS_PARENT_ENABLE is set */
 	if (core->flags & CLK_OPS_PARENT_ENABLE) {
-		clk_core_prepare_enable(old_parent);
-		clk_core_prepare_enable(parent);
+		ret = clk_core_prepare_enable(old_parent);
+		if (ret)
+			return ret;
+		ret = clk_core_prepare_enable(parent);
+		if (ret)
+			goto disable_old_parent;
 	}
 
 	/* migrate prepare count if > 0 */
 	if (core->prepare_count) {
-		clk_core_prepare_enable(parent);
-		clk_core_enable_lock(core);
+		ret = clk_core_prepare_enable(parent);
+		if (ret)
+			goto disable_parents;
+		ret = clk_core_enable_lock(core);
+		if (ret) {
+			clk_core_disable_unprepare(parent);
+			goto disable_parents;
+		}
 	}
 
 	/* update the clk tree topology */
@@ -2362,13 +2409,25 @@ static struct clk_core *__clk_set_parent_before(struct clk_core *core,
 	clk_reparent(core, parent);
 	clk_enable_unlock(flags);
 
-	return old_parent;
+	return 0;
+
+disable_parents:
+	if (core->flags & CLK_OPS_PARENT_ENABLE)
+		clk_core_disable_unprepare(parent);
+disable_old_parent:
+	if (core->flags & CLK_OPS_PARENT_ENABLE)
+		clk_core_disable_unprepare(old_parent);
+	return ret;
 }
 
 static void __clk_set_parent_after(struct clk_core *core,
 				   struct clk_core *parent,
 				   struct clk_core *old_parent)
 {
+	/* A rollback to an orphan must retain its failed-adoption identity. */
+	if (parent)
+		core->failed_parent = NULL;
+
 	/*
 	 * Finish the migration of prepare state and undo the changes done
 	 * for preventing a race with clk_enable().
@@ -2392,7 +2451,10 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
 	int ret = 0;
 	struct clk_core *old_parent;
 
-	old_parent = __clk_set_parent_before(core, parent);
+	old_parent = core->parent;
+	ret = __clk_set_parent_before(core, parent);
+	if (ret)
+		return ret;
 
 	trace_clk_set_parent(core, parent);
 
@@ -2417,23 +2479,28 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
 	return 0;
 }
 
-static int clk_notify_parent_change(struct clk_core *core, unsigned long parent_rate)
+static int clk_notify_parent_change(struct clk_core *core, unsigned long parent_rate,
+				    int error)
 	__must_hold(&prepare_lock)
 {
 	struct clk_core *child;
 	unsigned long new_rate;
 	int ret;
 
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
@@ -2441,31 +2508,107 @@ static int clk_notify_parent_change(struct clk_core *core, unsigned long parent_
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
+	struct clk_rate_change *change = core->rate_change;
+	struct clk_rate_change *previous = NULL;
+
+	if (clk_rate_change_for(core))
+		return 0;
+
+	/* Only overlap with an enclosing request needs temporary storage. */
+	if (change->context) {
+		previous = change;
+		change = kmalloc_obj(*change, GFP_NOWAIT);
+		if (!change)
+			return -ENOMEM;
+	}
+
+	*change = (struct clk_rate_change) {
+		.core = core,
+		.context = clk_active_change,
+		.previous = previous,
+		.next = rates->changes,
+		.rate = core->rate,
+	};
+	rates->changes = change;
+	core->rate_change = change;
+	return 0;
+}
+
+static void clk_rate_restore(struct clk_rate_context *rates)
+{
+	struct clk_rate_change *change;
+
+	while ((change = rates->changes)) {
+		rates->changes = change->next;
+		if (change->previous) {
+			change->core->rate_change = change->previous;
+			kfree(change);
+		} else {
+			change->context = NULL;
+		}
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
+	bool reparent = new_parent && new_parent != core->parent;
+	int ret;
+
+	ret = clk_rate_save(core);
+	if (ret) {
+		*error = ret;
+		return;
+	}
+	if (reparent) {
+		ret = clk_rate_save(new_parent);
+		if (ret) {
+			*error = ret;
+			return;
+		}
+	}
 
-	core->new_rate = new_rate;
-	core->new_parent = new_parent;
-	core->new_parent_index = p_index;
+	change = core->rate_change;
+	change->rate = new_rate;
+	change->error = rate_error;
+	change->parent = new_parent ?: core->parent;
+	change->parent_index = p_index;
+	change->reparent = reparent;
 	/* include clk in new parent's PRE_RATE_CHANGE notifications */
-	core->new_child = NULL;
-	if (new_parent && new_parent != core->parent)
-		new_parent->new_child = core;
+	change->child = NULL;
+	if (reparent)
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
@@ -2509,13 +2652,13 @@ static struct clk_core *clk_calc_new_rates(struct clk_core *core,
 			return NULL;
 	} else if (!parent || !(core->flags & CLK_SET_RATE_PARENT)) {
 		/* pass-through clock without adjustable parent */
-		core->new_rate = core->rate;
 		return NULL;
 	} else {
 		/* pass-through clock with adjustable parent */
-		top = clk_calc_new_rates(parent, rate);
-		new_rate = parent->new_rate;
-		goto out;
+		top = clk_calc_new_rates(parent, rate, error);
+		if (!top || *error)
+			return NULL;
+		return top;
 	}
 
 	/* some clocks must be gated to change parent */
@@ -2538,10 +2681,10 @@ static struct clk_core *clk_calc_new_rates(struct clk_core *core,
 
 	if ((core->flags & CLK_SET_RATE_PARENT) && parent &&
 	    best_parent_rate != parent->rate)
-		top = clk_calc_new_rates(parent, best_parent_rate);
+		top = clk_calc_new_rates(parent, best_parent_rate, error);
 
-out:
-	clk_calc_subtree(core, new_rate, parent, p_index);
+	if (top && !*error)
+		clk_calc_subtree(core, new_rate, parent, p_index, 0, error);
 
 	return top;
 }
@@ -2608,49 +2751,132 @@ static void clk_rate_pm_put(struct clk_rate_pm_context *rpm)
 		kfree(rpm->refs);
 }
 
-/* Once a veto prevents the change, only its pending ABORTs remain. */
-static int clk_pre_rate_change(struct clk_core *core, struct clk_rate_pm_context *rpm)
+/* A callback may move the current child or its successor to another list. */
+static struct clk_core *clk_rate_next_child(struct clk_core *core,
+					   struct clk_core *child)
 {
+	struct hlist_node *node;
+
+	if (!child || child->parent != core)
+		node = core->children.first;
+	else
+		node = child->child_node.next;
+	return hlist_entry_safe(node, struct clk_core, child_node);
+}
+
+static int clk_pre_rate_change(struct clk_core *core, struct clk_core *parent,
+			       struct clk_rate_pm_context *rpm, int error)
+{
+	struct clk_rate_change *change = clk_rate_change_for(core);
 	unsigned int pending = clk_active_change->pending_count;
 	struct clk_core *child;
 	int ret;
 
-	if (core->rate == core->new_rate)
+	/* Reject unplanned attachments and cross-branch moves within the plan. */
+	if (!change || (parent && change->parent != parent))
+		return -EBUSY;
+	if (change->pre_visited)
 		return 0;
-
-	if (core->notifier_count) {
-		ret = clk_notify_pre(core, core->new_rate);
+	change->pre_visited = true;
+
+	error = error ?: change->error;
+	/* An unchanged ancestor can still have a reparented or unreadable child. */
+	if (core->notifier_count && (error || core->rate != change->rate)) {
+		if (error)
+			return error;
+		ret = clk_notify_pre(core, change->rate);
 		if (ret) {
 			pr_debug("%s: failed to set %s rate\n", __func__, core->name);
 			return ret;
 		}
 	}
 
-	hlist_for_each_entry(child, &core->children, child_node) {
+	for (child = clk_rate_next_child(core, NULL); child;
+	     child = clk_rate_next_child(core, child)) {
 		/* Skip children who will be reparented to another clock */
-		if (child->new_parent && child->new_parent != core)
+		struct clk_rate_change *next = clk_rate_change_for(child);
+
+		if (next && next->reparent && next->parent != core)
 			continue;
-		ret = clk_pre_rate_change(child, rpm);
+		ret = clk_pre_rate_change(child, core, rpm, error);
 		if (ret)
 			return ret;
 	}
 
 	/* handle the new child who might not be in core->children yet */
-	if (core->new_child) {
-		ret = clk_pre_rate_change(core->new_child, rpm);
+	if (change->child) {
+		ret = clk_pre_rate_change(change->child, core, rpm, error);
 		if (ret)
 			return ret;
 	}
 
 	/*
 	 * A failed resume here would cut off POST to every notified clock
-	 * below us. Collect this path so it can be powered before any rates
-	 * change. Nested changes can borrow an enclosing reference.
+	 * below us. Collect this path, and any migrating clock's surviving
+	 * ancestor path under a shared changing root, so every required
+	 * provider is powered before any rates change. Nested changes can
+	 * borrow an enclosing reference.
 	 */
-	if (core->rpm_enabled &&
-	    pending != clk_active_change->pending_count)
-		return clk_rate_pm_add(core, rpm);
+	if (pending != clk_active_change->pending_count) {
+		change->pm_collected = true;
+		if (core->rpm_enabled) {
+			ret = clk_rate_pm_add(core, rpm);
+			if (ret)
+				return ret;
+		}
+		if (change->reparent) {
+			struct clk_core *p;
+
+			for (p = core->parent; p && clk_rate_change_for(p);
+			     p = p->parent) {
+				if (p->rpm_enabled) {
+					ret = clk_rate_pm_add(p, rpm);
+					if (ret)
+						return ret;
+				}
+			}
+		}
+	}
+
+	return 0;
+}
+
+/* A PRE or resume callback can attach or move children behind the cursor. */
+static int clk_validate_rate_change(struct clk_core *core,
+				    struct clk_core *parent)
+{
+	struct clk_rate_change *change = clk_rate_change_for(core);
+	struct clk_core *child;
+	int ret;
+
+	if (!change || !change->pre_visited ||
+	    (parent && change->parent != parent))
+		return -EBUSY;
+	if (change->validation_visited)
+		return 0;
+	change->validation_visited = true;
+
+	if (change->reparent && change->pm_collected) {
+		struct clk_core *p;
+
+		for (p = core->parent; p && clk_rate_change_for(p);
+		     p = p->parent) {
+			if (p->rpm_enabled && !p->rate_pm_held)
+				return -EBUSY;
+		}
+	}
 
+	hlist_for_each_entry(child, &core->children, child_node) {
+		struct clk_rate_change *next = clk_rate_change_for(child);
+
+		if (next && next->reparent && next->parent != core)
+			continue;
+		ret = clk_validate_rate_change(child, core);
+		if (ret)
+			return ret;
+	}
+	if (change->child && change->child->parent != core)
+		return clk_validate_rate_change(change->child, core);
 	return 0;
 }
 
@@ -2674,67 +2900,167 @@ static void clk_post_rate_change(struct clk_core *core, unsigned long old_rate)
 		clk_notify_complete(core, POST_RATE_CHANGE, old_rate, core->rate);
 }
 
+/* Detach every planned migration below a clock whose migration failed. */
+static void clk_abort_planned_migrations(struct clk_core *core)
+{
+	struct clk_rate_change *change = clk_rate_change_for(core);
+	struct clk_core *child, *new_child;
+
+	if (!change)
+		return;
+
+	new_child = change->child;
+	if (new_child) {
+		change->child = NULL;
+		if (new_child->parent != core) {
+			struct clk_rate_change *next = clk_rate_change_for(new_child);
+
+			if (next && !next->applied) {
+				next->reparent = false;
+				next->parent = NULL;
+				next->refresh_only = true;
+				clk_active_change->rates->deferred_refresh = true;
+				clk_abort_planned_migrations(new_child);
+			}
+		}
+	}
+
+	hlist_for_each_entry(child, &core->children, child_node) {
+		struct clk_rate_change *next = clk_rate_change_for(child);
+
+		if (!next || next->applied ||
+		    (next->reparent && next->parent != core))
+			continue;
+		clk_abort_planned_migrations(child);
+	}
+}
+
 /*
  * walk down a subtree and set the new rates notifying the rate
  * change on the way
  */
-static void clk_change_rate(struct clk_core *core)
+static int clk_change_rate_subtree(struct clk_core *core, bool refresh_only)
 {
+	struct clk_rate_change *change = clk_rate_change_for(core);
+	struct clk_rate_change *old_change;
 	struct clk_core *child;
-	struct hlist_node *tmp;
 	unsigned long old_rate;
 	unsigned long best_parent_rate = 0;
 	bool skip_set_rate = false;
 	bool pm_held = core->rate_pm_held;
 	struct clk_core *old_parent;
 	struct clk_core *parent = NULL;
+	int ret = 0, error = 0;
+
+	if (!change) {
+		/* POST may attach a subtree after the validated plan was applied. */
+		old_rate = core->rate;
+		if (core->parent)
+			best_parent_rate = core->parent->rate;
+		clk_recalc(core, best_parent_rate, &core->rate);
+		core->req_rate = core->rate;
+		goto notify;
+	}
+	if (change->applied)
+		return 0;
+	change->applied = true;
+
+	if (!refresh_only && change->refresh_only) {
+		/*
+		 * Deferred refresh after a failed migration: only refresh if
+		 * the surviving parent's rate changed, so a clock whose input
+		 * stayed unchanged still receives ABORT.
+		 */
+		old_change = core->parent ? clk_rate_change_for(core->parent) : NULL;
+		if (!old_change || !old_change->rate_changed)
+			return 0;
+		refresh_only = true;
+	}
 
 	old_rate = core->rate;
 
-	if (core->new_parent) {
-		parent = core->new_parent;
-		best_parent_rate = core->new_parent->rate;
+	if (refresh_only) {
+		if (core->parent) {
+			parent = core->parent;
+			best_parent_rate = core->parent->rate;
+		}
+	} else if (change->reparent) {
+		parent = change->parent;
+		best_parent_rate = change->parent->rate;
 	} else if (core->parent) {
 		parent = core->parent;
 		best_parent_rate = core->parent->rate;
 	}
 
 	if (!pm_held && clk_pm_runtime_get(core))
-		return;
+		return 0;
+
+	if (refresh_only) {
+		clk_recalc(core, best_parent_rate, &core->rate);
+		change->rate_changed = (old_rate != core->rate);
+		goto notify;
+	}
 
 	if (core->flags & CLK_SET_RATE_UNGATE) {
 		clk_core_prepare(core);
 		clk_core_enable_lock(core);
 	}
 
-	if (core->new_parent && core->new_parent != core->parent) {
-		old_parent = __clk_set_parent_before(core, core->new_parent);
-		trace_clk_set_parent(core, core->new_parent);
+	if (change->reparent && change->parent != core->parent) {
+		old_parent = core->parent;
+		ret = __clk_set_parent_before(core, change->parent);
+		if (ret) {
+			if (core->flags & CLK_SET_RATE_UNGATE) {
+				clk_core_disable_lock(core);
+				clk_core_unprepare(core);
+			}
+			change->reparent = false;
+			change->parent = NULL;
+			change->refresh_only = true;
+			clk_abort_planned_migrations(core);
+
+			old_change = old_parent ? clk_rate_change_for(old_parent) : NULL;
+			if (old_change && !old_change->applied) {
+				change->applied = false;
+				clk_active_change->rates->deferred_refresh = true;
+				goto runtime_put;
+			}
+			if (!old_change || !old_change->rate_changed)
+				goto runtime_put;
+
+			refresh_only = true;
+			best_parent_rate = old_parent->rate;
+			clk_recalc(core, best_parent_rate, &core->rate);
+			change->rate_changed = (old_rate != core->rate);
+			goto notify;
+		}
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
+	change->rate_changed = (old_rate != core->rate);
 
 	if (core->flags & CLK_SET_RATE_UNGATE) {
 		clk_core_disable_lock(core);
@@ -2744,29 +3070,65 @@ static void clk_change_rate(struct clk_core *core)
 	if (core->flags & CLK_OPS_PARENT_ENABLE)
 		clk_core_disable_unprepare(parent);
 
+notify:
 	if (core->notifier_count)
 		clk_post_rate_change(core, old_rate);
 
-	if (core->flags & CLK_RECALC_NEW_RATES)
-		(void)clk_calc_new_rates(core, core->new_rate);
+	if (!refresh_only && change && core->flags & CLK_RECALC_NEW_RATES)
+		(void)clk_calc_new_rates(core, change->rate, &error);
 
-	/*
-	 * Use safe iteration, as change_rate can actually swap parents
-	 * for certain clock types.
-	 */
-	hlist_for_each_entry_safe(child, tmp, &core->children, child_node) {
-		/* Skip children who will be reparented to another clock */
-		if (child->new_parent && child->new_parent != core)
-			continue;
-		clk_change_rate(child);
+	if (!refresh_only || !change || change->rate_changed) {
+		for (child = clk_rate_next_child(core, NULL); child;
+		     child = clk_rate_next_child(core, child)) {
+			/* Skip children who will be reparented to another clock */
+			struct clk_rate_change *next = clk_rate_change_for(child);
+
+			if (next && next->reparent && next->parent != core)
+				continue;
+			error = clk_change_rate_subtree(child, refresh_only);
+			if (error)
+				ret = error;
+		}
 	}
 
 	/* handle the new child who might not be in core->children yet */
-	if (core->new_child)
-		clk_change_rate(core->new_child);
+	if (!refresh_only && change && change->child) {
+		error = clk_change_rate_subtree(change->child, false);
+		if (error)
+			ret = error;
+	}
 
-	if (!pm_held)
+runtime_put:
+	if (change && !pm_held)
 		clk_pm_runtime_put(core);
+	return ret;
+}
+
+static int clk_change_rate(struct clk_core *core)
+{
+	return clk_change_rate_subtree(core, false);
+}
+
+static void clk_finish_deferred_refresh(struct clk_rate_context *rates)
+{
+	struct clk_rate_change *change;
+	bool progress;
+
+	do {
+		progress = false;
+		for (change = rates->changes; change; change = change->next) {
+			struct clk_rate_change *old_change;
+
+			if (!change->refresh_only || change->applied)
+				continue;
+			old_change = change->core->parent ?
+				clk_rate_change_for(change->core->parent) : NULL;
+			if (old_change && !old_change->applied)
+				continue;
+			clk_change_rate_subtree(change->core, false);
+			progress = true;
+		}
+	} while (progress);
 }
 
 static unsigned long clk_core_req_round_rate_nolock(struct clk_core *core,
@@ -2808,6 +3170,7 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 		.capacity = CLK_RATE_PM_INLINE_REFS,
 		.first_acquired = UINT_MAX,
 	};
+	struct clk_rate_context rates = {};
 	struct clk_core *top;
 	unsigned long rate;
 	bool pm_held;
@@ -2827,32 +3190,47 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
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
 
 	pm_held = core->rate_pm_held;
 	ret = clk_pm_runtime_get(core);
 	if (ret)
-		return ret;
+		goto restore;
 	if (core->rpm_enabled)
 		core->rate_pm_held = true;
 
 	/* notify that we are about to change rates */
-	clk_notifier_begin_change(&ctx);
-	ret = clk_pre_rate_change(top, &rpm);
+	ret = clk_pre_rate_change(top, NULL, &rpm, 0);
 	if (ret)
 		goto err;
 	ret = clk_rate_pm_get(&rpm);
 	if (ret)
 		goto err;
+	/* Runtime-resume callbacks can also change the prepared topology. */
+	if (rates.topology_changed) {
+		ret = clk_validate_rate_change(top, NULL);
+		if (ret)
+			goto err;
+	}
 
 	/* change the rates */
-	clk_change_rate(top);
-
-	core->req_rate = req_rate;
+	ret = clk_change_rate(top);
+	if (rates.deferred_refresh)
+		clk_finish_deferred_refresh(&rates);
+	if (!ret)
+		core->req_rate = req_rate;
 err:
 	clk_notifier_end_change(&ctx);
+	clk_rate_restore(&rates);
 	/* The provider may have changed the tree, so use the saved list. */
 	clk_rate_pm_put(&rpm);
 	if (core->rpm_enabled)
@@ -2860,6 +3238,11 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 	clk_pm_runtime_put(core);
 
 	return ret;
+
+restore:
+	clk_notifier_end_change(&ctx);
+	clk_rate_restore(&rates);
+	return ret;
 }
 
 /**
@@ -3158,12 +3541,40 @@ static struct clk_core *__clk_init_parent(struct clk_core *core)
 	return clk_core_get_parent_by_index(core, index);
 }
 
-static void clk_core_reparent(struct clk_core *core,
-				  struct clk_core *new_parent)
+/* Attach the hardware-selected parent without switching a running mux. */
+static int clk_core_attach_orphan(struct clk_core *core, struct clk_core *parent)
+{
+	int ret;
+
+	ret = __clk_set_parent_before(core, parent);
+	if (ret) {
+		core->failed_parent = parent;
+		return ret;
+	}
+	/* Only the first local protection vote propagates. */
+	if (core->protect_count)
+		clk_core_rate_protect(parent);
+	__clk_set_parent_after(core, parent, NULL);
+	return 0;
+}
+
+static int clk_core_adopt_orphan(struct clk_core *core, struct clk_core *parent)
+{
+	int ret;
+
+	ret = clk_core_attach_orphan(core, parent);
+	if (ret)
+		return ret;
+	__clk_recalc_accuracies(core);
+	__clk_recalc_rates(core, true, 0);
+	core->req_rate = core->rate;
+	return 0;
+}
+
+static void clk_core_recalc_reparent(struct clk_core *core)
 {
 	struct clk_notifier_context ctx;
 
-	clk_reparent(core, new_parent);
 	__clk_recalc_accuracies(core);
 	/* This standalone POST does not complete an enclosing PRE. */
 	clk_notifier_begin_change(&ctx);
@@ -3171,6 +3582,14 @@ static void clk_core_reparent(struct clk_core *core,
 	clk_notifier_end_change(&ctx);
 }
 
+static void clk_core_reparent(struct clk_core *core,
+				  struct clk_core *new_parent)
+{
+	clk_reparent(core, new_parent);
+	core->failed_parent = NULL;
+	clk_core_recalc_reparent(core);
+}
+
 void clk_hw_reparent(struct clk_hw *hw, struct clk_hw *new_parent)
 {
 	if (!hw)
@@ -3203,6 +3622,8 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
 				      struct clk_core *parent)
 {
 	struct clk_notifier_context ctx;
+	struct clk_core *old_parent;
+	bool adopt = false;
 	int ret = 0;
 	int p_index = 0;
 	unsigned long p_rate = 0;
@@ -3215,39 +3636,68 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
 	if (core->parent == parent)
 		return 0;
 
-	/* verify ops for multi-parent clks */
-	if (core->num_parents > 1 && !core->ops->set_parent)
-		return -EPERM;
+	/* Repair failed adoption even if a critical or gated orphan is in use. */
+	if (!core->parent && core->failed_parent && parent) {
+		ret = clk_pm_runtime_get(core);
+		if (ret)
+			return ret;
+		if (core->parent == parent) {
+			clk_pm_runtime_put(core);
+			return 0;
+		}
+		adopt = !core->parent && parent == __clk_init_parent(core);
+		if (!adopt)
+			clk_pm_runtime_put(core);
+	}
 
-	/* check that we are allowed to re-parent if the clock is in use */
-	if ((core->flags & CLK_SET_PARENT_GATE) && core->prepare_count)
-		return -EBUSY;
+	if (!adopt) {
+		/* verify ops for multi-parent clks */
+		if (core->num_parents > 1 && !core->ops->set_parent)
+			return -EPERM;
 
-	if (clk_core_rate_is_protected(core))
-		return -EBUSY;
+		/* check that we are allowed to re-parent if the clock is in use */
+		if ((core->flags & CLK_SET_PARENT_GATE) && core->prepare_count)
+			return -EBUSY;
 
-	/* try finding the new parent index */
-	if (parent) {
-		p_index = clk_fetch_parent_index(core, parent);
-		if (p_index < 0) {
-			pr_debug("%s: clk %s can not be parent of clk %s\n",
-					__func__, parent->name, core->name);
-			return p_index;
+		if (clk_core_rate_is_protected(core))
+			return -EBUSY;
+
+		/* try finding the new parent index */
+		if (parent) {
+			p_index = clk_fetch_parent_index(core, parent);
+			if (p_index < 0) {
+				pr_debug("%s: clk %s can not be parent of clk %s\n",
+					 __func__, parent->name, core->name);
+				return p_index;
+			}
+			p_rate = parent->rate;
 		}
+
+		ret = clk_pm_runtime_get(core);
+		if (ret)
+			return ret;
+	} else {
 		p_rate = parent->rate;
 	}
 
-	ret = clk_pm_runtime_get(core);
-	if (ret)
-		return ret;
-
+	old_parent = core->parent;
 	clk_notifier_begin_change(&ctx);
-	ret = clk_notify_parent_change(core, p_rate);
+	ret = clk_notify_parent_change(core, p_rate, 0);
 	if (ret)
 		goto end_change;
 
+	/* A nested change may already have moved this child or its parent. */
+	if ((!parent && core->parent != old_parent) ||
+	    (adopt && (core->parent || parent != __clk_init_parent(core)))) {
+		ret = -EBUSY;
+		goto end_change;
+	}
+
 	/* do the re-parent */
-	ret = __clk_set_parent(core, parent, p_index);
+	if (adopt)
+		ret = clk_core_attach_orphan(core, parent);
+	else
+		ret = __clk_set_parent(core, parent, p_index);
 
 	if (ret) {
 		/*
@@ -4199,7 +4649,11 @@ static void clk_core_reparent_orphans_nolock(void)
 	 * parent.
 	 */
 	hlist_for_each_entry_safe(orphan, tmp2, &clk_orphan_list, child_node) {
-		struct clk_core *parent = __clk_init_parent(orphan);
+		struct clk_core *parent;
+
+		if (orphan->failed_parent)
+			continue;
+		parent = __clk_init_parent(orphan);
 
 		/*
 		 * We need to use __clk_set_parent_before() and _after() to
@@ -4208,12 +4662,6 @@ static void clk_core_reparent_orphans_nolock(void)
 		 * are enabled during init but might not have a parent yet.
 		 */
 		if (parent) {
-			/* update the clk tree topology */
-			__clk_set_parent_before(orphan, parent);
-			__clk_set_parent_after(orphan, parent, NULL);
-			__clk_recalc_accuracies(orphan);
-			__clk_recalc_rates(orphan, true, 0);
-
 			/*
 			 * __clk_init_parent() will set the initial req_rate to
 			 * 0 if the clock doesn't have clk_ops::recalc_rate and
@@ -4225,7 +4673,7 @@ static void clk_core_reparent_orphans_nolock(void)
 			 * 'req_rate' is set to something non-zero so that
 			 * clk_set_rate_range() doesn't drop the frequency.
 			 */
-			orphan->req_rate = orphan->rate;
+			clk_core_adopt_orphan(orphan, parent);
 		}
 	}
 }
@@ -4654,6 +5102,9 @@ static void __clk_release(struct kref *ref)
 	}
 
 	clk_core_free_parent_map(core);
+#ifndef CLK_CORE_EMBED_RATE_CHANGE
+	kfree(core->rate_change);
+#endif
 	kfree(core->notifier_change);
 	kfree_const(core->name);
 	kfree(core);
@@ -4708,6 +5159,18 @@ __clk_register(struct device *dev, struct device_node *np, struct clk_hw *hw)
 	if (ret)
 		goto fail_parents;
 
+#ifdef CLK_CORE_EMBED_RATE_CHANGE
+	/* Inline storage fits the existing slab bucket on 32-bit and debugfs builds. */
+	core->rate_change = &core->base_rate_change;
+#else
+	/* Keep proposal storage from pushing 64-bit clk_core into a larger slab bucket. */
+	core->rate_change = kzalloc_obj(*core->rate_change);
+	if (!core->rate_change) {
+		ret = -ENOMEM;
+		goto fail_parents;
+	}
+#endif
+
 	INIT_HLIST_HEAD(&core->clks);
 
 	/*
@@ -4873,6 +5336,8 @@ static void clk_core_evict_parent_cache_subtree(struct clk_core *root,
 	int i;
 	struct clk_core *child;
 
+	if (root->failed_parent == target)
+		root->failed_parent = NULL;
 	for (i = 0; i < root->num_parents; i++)
 		if (root->parents[i].core == target)
 			root->parents[i].core = NULL;
@@ -4895,6 +5360,31 @@ static void clk_core_evict_parent_cache(struct clk_core *core)
 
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
@@ -4918,6 +5408,19 @@ void clk_unregister(struct clk *clk)
 		clk_prepare_unlock();
 		return;
 	}
+	/*
+	 * Drop inherited references while the old provider is usable.
+	 * Callbacks may move this child or any sibling, even on a veto.
+	 * Take a fresh head rather than carrying a cursor across them.
+	 */
+	while (!hlist_empty(&clk->core->children)) {
+		struct clk_core *child;
+
+		child = hlist_entry(clk->core->children.first, struct clk_core, child_node);
+		if (clk_core_set_parent_nolock(child, NULL) && child->parent == clk->core)
+			clk_core_orphan(child);
+	}
+
 	/*
 	 * Assign empty clock ops for consumers that might still hold
 	 * a reference to this clock.
@@ -4929,16 +5432,6 @@ void clk_unregister(struct clk *clk)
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

