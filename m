Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383581;
	b=NVNxbMdxOsA6ou3m+Ssob6CPV4XH2CmJaYMR7KEgcEq1Na7KlUI8btLeQSuJ968k0jHj
	 2Mxj8BI0lll7S8dFPVgrIStM1OCklwQ20mLip7bzbUO22TyUc9cwEiuuuPtyeFqJhoQhq
	 bJqIObQvvNSYWq4OGG7xRhsLuOsIkwsdf+VZtHHUY+QOUheREMKzbjyiXoa5BTWY6Q8zL
	 CW3owg3SIqGpozdrtexNFJbTaWI1CB9fApMS9Bygz+6zBjTqco78YYCW/pEaalLzezBe2
	 OiVAg9ITUw5UniRIKQRqhA+7Ff6SadU2Y3C5CLL8JM5W9/oM1DC11dgrNCGAlQGA2Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=q5e2tOzQd4b28yna0R3IOm5B367G8CNYO6UB1u9+6rw=;
	b=tIw5q7/JINOmDEAslQ+fOPyPihb8pOFvXfz7XOYWcNYTqpWRNZFMD/34/3H4eS3mACsb
	 zZjQRqf3LG77/V53cz4TcsRjFAq983qO8hCTFbZZpQNbKHCwL95ev/9qGC89XLmcbZKwa
	 C5Hpc3bMIXePF9dzQgxq8mZcMfzPvAcZRBi2llvsOKipagfuSvNGCL59XdZ4kYpwNYxEg
	 u+syTYflyKZjei2OnS78neW+yeyVt8Js2Q/fGys3KZWEr3KsE+D5n/mdqzzbcSgkmoLR8
	 BwizLvQTSuKr89hiURFYebS+qnwMjxMb0H8Wwu9gjZff2e66GOcbVO9wfyG6guy+CfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nNLN4lo4;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E30D606A68A
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E30D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nNLN4lo4
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-490d838b425so835312fac.3
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383580; x=1797988380; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q5e2tOzQd4b28yna0R3IOm5B367G8CNYO6UB1u9+6rw=;
        b=nNLN4lo4SlKeYpuwpFd7/S1LIUz1jqMH+mOkXPikIlxAz2e97CxZ4BXY9ZHICmgQCj
         lci6N8m2ZCxeZuy9FKoWpuO2DHkc+n9A3RKI643OlBJTQ0jom/KFKtDvJgXvuVEyrBbi
         x+KrQ5t2y/0jL3rRmq3FBSVtFNkKksrWEHgijlhUSHIsQ2DZHi/qlPNK4C8qiHOPDQpC
         M60alTNY/kMTMZmXb4Wiu0vSi90t2uXG05vD23nY8nbFCSlqoQkIrDDpjEyMvCnxgth1
         Ql3fLflbDJL47QS7CPvTWGUS8se7TUf0TKaBJ1o5aYq7qnKk2OPgWpZ7c1yZe2/ScBbm
         fIgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383580; x=1797988380;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q5e2tOzQd4b28yna0R3IOm5B367G8CNYO6UB1u9+6rw=;
        b=qQSNgnGIllvALnWgRU1/oWqlEutpWKLA1gHcyagkKU+F690B7kolcx3KIz4S40DC2j
         VQ0RxUFIXxnYW6eGqX6yPVcOYnI7N4/kDLoOW9ra5L+MBCHt0CSTNkdtc6qx8aAPPATB
         dzWPmYr/5gJDY4NS6yFUQ+7CaDDNLDK7UhXrFDLLyEfJb0XTEGS/a4ANtVZSf/3tuASq
         nf56hr6yDVixSgt18F8KCfgLaiXH8Z9aIb8bMenWmR4647/ItS2KCgAzByl6C0WVbyfJ
         cCUVOylbIm45FSht5FsX7nPYlNS1b2hnAjwBPPB6BOrfTZlSFDZsUSXZ1gfcFCWvwAWv
         guOg==
X-Gm-Message-State: AB4q+uF02TVYbDqf53PU5QLCBSFs+Rd1s3VPvvJDLIUSHKtYgTw8MjW5
	8gfAPQaqUpNLbNhOtTaWmQatHVTiBqAG1KeLJouYxGHcbceLsJ23oCEZ
X-Gm-Gg: AZFdTZf+Yei5a2OgXfeTwdNOCKtL5nNaMY+LXPkfkpJ2+JdnaQTpscGPJoNenNBWNuC
	YvwJYu2OHDUBBvJ6x1tgxai1dy897nJDcxIidX2dS60kLyk622H3KX3/IGIFMGN0sXUrCoIECMt
	pWcpDWRi9ry3Rbn7ljQWwcwwMkC0BDtMn4BUGGuZEQAsFP6oC9zzll7rJ1c64AnDKysYgSDlvS/
	cf708eTT7tlOZHZ6prvAUORMKX2yIOIEc6AJ0GOwHDHPZ0iCwST1FdONuf1Dte1MfVxmM9BjcdC
	8LJihHAudh1E432LaYALc2vs1MSM56P+u6LOaDbDQNFXMJP/+1z5x8idjSThtx8Nq3R2zRwFopB
	E8POEnFoxjpRvsQxuTuA+O9ZlkIhSgQ4bvpl/adKyh6nYhFqKRvr9xwWjiOpb85+cmkcQtNWyRv
	ge8mu5KNu4YNn98eF6KMPxuf+rbPnlSRbIMb48n50S51T7giLARPd06B0ptR4z7syNf43VOlJtM
	aXTIFLrzYDHvZvKpktK00ztcvLxlvy7iqE7hlRf5nUZyAWmWIOOZf74AgLzHxqps26GUGaK87Ei
	aARg9DstlU/n1CDKerlZ0l/rZH9pL2/9cBzymJLMu/F2xtP1yPWaY1r3PuKdnEh/9FYNcpujzRm
	RUUaYxpB5e37zE+zU20tnE02P2ORJR4VaICBbUOk09gZx+uQawWAih81zc0VHKP4JfB7qJjvZwG
	NwhcHMzBSC7JMSa7Pgnd1nGdeRvUQSkb02RJcECGM+5LnVfC6cdKgtFl4RrraCESdynsC1GcwD2
	xU=
X-Received: by 2002:a05:6870:4e8f:b0:507:c7:6ef0 with SMTP id 586e51a60fabf-5091d35897fmr1019842fac.5.1797383579987;
        Tue, 15 Dec 2026 17:12:59 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:29 -0700
Subject: [PATCH v4 18/20] clk: Finish pending notifications when a rate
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-18-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thomas Gleixner <tglx@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
 Russell King <linux@armlinux.org.uk>
X-Mailer: b4 0.17-dev

If a provider leaves the clock rate unchanged, clk_change_rate()
skips POST. A runtime resume failure can skip an entire subtree.
Notifiers that ran PRE can then be left holding a lock or using a
temporary divider. Reusing their guard on the next change cannot
undo that preparation.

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

Reject a new reservation until the notifier releases the old one.
This keeps an incomplete preparation from being silently overwritten.

Fixes: b2476490ef11 ("clk: introduce the common clock framework")
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Russell King <linux@armlinux.org.uk>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/clk.c   | 65 ++++++++++++++++++++++++++++-------------------------
 include/linux/clk.h |  4 +++-
 2 files changed, 37 insertions(+), 32 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 6088c14eac5a..1cbc5c0d63c7 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1929,7 +1929,8 @@ EXPORT_SYMBOL_GPL(clk_notifier_is_prepared);
 bool clk_notifier_prepare(struct clk_notifier_guard *guard,
 			  const struct clk_notifier_data *data)
 {
-	if (!data->context || clk_notifier_is_prepared(guard, data))
+	lockdep_assert_held(&prepare_lock);
+	if (!data->context || guard->cookie)
 		return false;
 
 	guard->cookie = data->context->cookie;
@@ -2046,7 +2047,7 @@ static void clk_notifier_end_change(struct clk_notifier_context *ctx)
 {
 	struct clk_notifier_change *change, *tmp;
 
-	/* Vetoed parent changes have no provider completion. */
+	/* A veto, failed runtime resume or unchanged rate can skip POST. */
 	list_for_each_entry_safe(change, tmp, &ctx->pending, node)
 		clk_notify_complete(change->core, ABORT_RATE_CHANGE,
 				    change->old_rate, change->new_rate);
@@ -2529,43 +2530,42 @@ static struct clk_core *clk_calc_new_rates(struct clk_core *core,
 	return top;
 }
 
-/*
- * Notify about rate changes in a subtree. Always walk down the whole tree
- * so that in case of an error we can walk down the whole tree again and
- * abort the change.
- */
-static struct clk_core *clk_propagate_rate_change(struct clk_core *core,
-						  unsigned long event)
+/* Keep notifying the rest of the subtree even if one clock vetoes. */
+static int clk_pre_rate_change(struct clk_core *core)
 {
-	struct clk_core *child, *tmp_clk, *fail_clk = NULL;
-	int ret = NOTIFY_DONE;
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
+		ret = clk_pre_rate_change(child);
+		if (ret == -ENOMEM)
+			return ret;
+		if (ret)
+			err = ret;
 	}
 
 	/* handle the new child who might not be in core->children yet */
 	if (core->new_child) {
-		tmp_clk = clk_propagate_rate_change(core->new_child, event);
-		if (tmp_clk)
-			fail_clk = tmp_clk;
+		ret = clk_pre_rate_change(core->new_child);
+		if (ret)
+			err = ret;
 	}
 
-	return fail_clk;
+	return err;
 }
 
 /*
@@ -2583,6 +2583,14 @@ static void clk_change_rate(struct clk_core *core)
 	struct clk_core *parent = NULL;
 
 	old_rate = core->rate;
+	/*
+	 * A provider may reparent and refresh this core in its set_rate().
+	 * Compare against the rate saved for this change's PRE, not a rate
+	 * already refreshed by an independent nested notification.
+	 */
+	if (core->notifier_count &&
+	    core->notifier_change->context == clk_active_change)
+		old_rate = core->notifier_change->old_rate;
 
 	if (core->new_parent) {
 		parent = core->new_parent;
@@ -2638,7 +2646,7 @@ static void clk_change_rate(struct clk_core *core)
 		clk_core_disable_unprepare(parent);
 
 	if (core->notifier_count && old_rate != core->rate)
-		__clk_notify(core, POST_RATE_CHANGE, old_rate, core->rate);
+		clk_notify_complete(core, POST_RATE_CHANGE, old_rate, core->rate);
 
 	if (core->flags & CLK_RECALC_NEW_RATES)
 		(void)clk_calc_new_rates(core, core->new_rate);
@@ -2695,7 +2703,7 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 				    unsigned long req_rate)
 {
 	struct clk_notifier_context ctx;
-	struct clk_core *top, *fail_clk;
+	struct clk_core *top;
 	unsigned long rate;
 	int ret;
 
@@ -2723,14 +2731,9 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 
 	/* notify that we are about to change rates */
 	clk_notifier_begin_change(&ctx);
-	fail_clk = clk_propagate_rate_change(top, PRE_RATE_CHANGE);
-	if (fail_clk) {
-		pr_debug("%s: failed to set %s rate\n", __func__,
-				fail_clk->name);
-		clk_propagate_rate_change(top, ABORT_RATE_CHANGE);
-		ret = -EBUSY;
+	ret = clk_pre_rate_change(top);
+	if (ret)
 		goto err;
-	}
 
 	/* change the rates */
 	clk_change_rate(top);
diff --git a/include/linux/clk.h b/include/linux/clk.h
index e3f422246992..b1c103e5af73 100644
--- a/include/linux/clk.h
+++ b/include/linux/clk.h
@@ -115,7 +115,9 @@ bool clk_notifier_is_prepared(const struct clk_notifier_guard *guard,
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

