Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383585;
	b=aZuP26tDBVCKM6Nxvp/V8B6CabvB2IXyBWuyVtWXK6S3WlX19mV8u0mksqZ9O/u/B0Xl
	 d3hBtq6AI94WV8rbG2kGBDfPHPtIL2GkRepjzA1CqWswLxtgGgPdMyP4GkaxNfcGQ3/FO
	 qXKK+AwefgjySQPL9a9psPqqyOFbCucDFNtbCabBaErOgdrQHLXYh9q9Ugtrx2YIbX5Sr
	 z9HFYEvEx9gpgZ6q8tCjHTCFv5nf3e1304DFYjc/iFPBZmDxptjRlsw+RbMeofs8Xm17Y
	 E/2gSxDSJQ9AK0uOp6U8uNAvBdMTf4Mm/FNUuuFx185AmvGLx8iK+3HuI0HRQOMj5bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=iLBhOSxHWlPCRNlCMgpEH6YtTRxoop6UPe8VNFd2PHU=;
	b=nD2sNbAKi5B32+fklmQxrOeO4VCpGsK0aJ587k5PJ7jEsXhhXyL5Da70T408D6/nNulA
	 xGqAkBBu7ttgEVGMhJLn6MRJVN+qn+isjx+u3MIbrPVMSZAtCqteCBybDz0ou104dsn5f
	 InFvlk6CUmDqoVbpDSCHLDNWHmg7A8cHI1BG+a+Bk/r/hQfKDgFY7m6Ds1oVwWDIWXEVx
	 FDugpDbGA/Hx1nW6BGiqvgkOF9FEH1MEnTChvyRH+3qT6qtOUwiVthj4v14JUi9y4THKT
	 YpMYf77P5rtjWh1uUwQRFWdf10pHQW1Msj0LVeyZ23tS00oPhfbZ70t3fDogsHtqfug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LC+PyDNn;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886D5606A6A5
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 886D5606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LC+PyDNn
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-48e94879f02so539983fac.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383583; x=1797988383; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iLBhOSxHWlPCRNlCMgpEH6YtTRxoop6UPe8VNFd2PHU=;
        b=LC+PyDNnFxRmhWJ7d50s6ttKeko7kHxfWpHp/ZmhzJ2jEONsBLlRJ6aZYRfaTWE+Cv
         /srgFw98OB3WFvp+51iwGRpYdwlW5JA4/R7d8ZfEq3zb6jkviMfwp9ZoY+Z2OVl8jCaz
         4RlOjIRwA30FCoPV8c/REX1vGBDdk7horm/ylq0RFWUDP5FNI9XX69dYKWeh3yn2ZKXz
         FV0h9MytA4pa9DojguBlibGwEfpsPGy2Tro7RImGwdB+f2pM/kxkQs3Trwyhq1WRMrOb
         LxvDLxB7h9lW/N+hnA4xZxV9dy7gOJ61NAFefObk9ktqU9Ao9j+/MwWtHSeJYVzUyDMt
         y7Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383583; x=1797988383;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLBhOSxHWlPCRNlCMgpEH6YtTRxoop6UPe8VNFd2PHU=;
        b=vPH8niqGe5zHw2xFemdskSffvZ6eH0o9z9vfVeoHtOphz09OEIEG7MYLg3t2S3Pzd3
         MSTsaCQsRSOB5XQ3xeKg+XRF6mvNnJvjG2J/rdzVs4YgSSf+/Lhndj2JM/ACRYPTjtRe
         Ct242iqA2VR+OveVjygHnHgPeagGpbqhVSvkHg5dl4qmhQwp2fjZP91lRAI3oeHiaZ8P
         CvT12MGUDgdj9NpsB67YRANqmiJxvTKqsVXrc2A9NkFiOqGTNonz7ED8U/AW0Z6q1WX4
         oG4K+eRJnrBXx/PlbMcXiFxPbXzmt2aJgWlW2A08Q2BG3ghN2W6zKdyHjmwBvGt4qACv
         Jbxg==
X-Gm-Message-State: AB4q+uHtsqn1oC3kte6E2iqRM0vFOPgNbeYOWJRzBkFEtYC22F8unnkn
	EMhnsWeopQBeb7K2TwZ5C4gpgCqj1xs0kxgXdxSV+xTUj/80hIp0m3h0
X-Gm-Gg: AZFdTZejsWLUzlO265FfHsUB2lXilTJUWBiMZgO4Qwe9rzWYewrGXhxy0fL/9YTI8aM
	vCEO5p6UqxxUAhlWhk5EWjLSq1wPDWidMdJz3bAiJ+zrot/oy8b6plKwEftFh8hykboZDvt7PpM
	DPYgT9hwQBWpnUW23iGSG4PHRKW/jEE1Nn7dJfHUgDfc5eW47mV68upgsgGePZgnfkr+Nn5JyR1
	5FERsPBF1J7M7BuN7tZj4W0Rv4uROxqnQP73oKSDG0eYtE7Z3LrOzlsKumr5eVYYe1EQs1p9GAU
	D3L16zBNEbvd4zaveyxG42f0MIWrhC3WMv+g8BM2nPd0s0szjg6TYclbds2m6xIDR9wCXdndMHx
	YyHcpNYvgSE+Dl+6fZsKpEZVm57KEa/L2V177zrQh3lTKAnyTl2QCEPjo+j4hbuVuFEUK0XFa5z
	IrugFQ46CaGbOKl9gLHrC+JkWynurQQWiSJk9jMHAGGNZGlQue/rx8ujnHiCaHudIen9O7jl5Q1
	aV1oVsGLs0Q/lma18gJ+YwhN1nTwV3d0jk4DuukNcq3R6x+r+tEYAMpqbne3K/ef5PrcRZm5HOl
	8LxtFa0FD+M20yKeIn2EExAs0peh1yfnlheq/PMnMthFg0IQSEdYeMRuwKTw8ZYg8zm8cposNCw
	FbTZADYoqYa6mqZw0XZF1PQaKNVvMZYtWgTFQtPsB2nPvgfB6oNmgQOasZSifcdSGxMIMZds4bE
	7r4alxRxX+lVp9It+1G7xugS+Y8Z/MK056jQQ9MyvLsWKBVDakIvJ40RNG2wQBXbRyVK2xU5ry0
	pk=
X-Received: by 2002:a05:6871:c1c8:b0:4e5:6555:bd3c with SMTP id 586e51a60fabf-50926d437ecmr788288fac.25.1797383583352;
        Tue, 15 Dec 2026 17:13:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.13.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:13:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:31 -0700
Subject: [PATCH v4 20/20] clk: tests: Check notifier rollback on parent and
 rate changes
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-20-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

Check that clk_set_parent() returns -EBUSY and leaves the mux on its
old parent. A veto at the mux must leave an unvisited child alone; a
veto at the child must restore its temporary divider with the rates
proposed before PRE. Neither veto should deliver POST to the child.
On the same clock, check for matching rollback after a late veto, and
no rollback after a self-veto or a skipped PRE.

Move the veto between the same two notifiers for parent and rate
changes. Have the parent accept a rate request but keep its old rate.
Check that the mux gets ABORT and can prepare again on a successful
retry. Simulate errors from a completion callback and check delivery
to the next callback on the same handle and on a different handle.

Exercise nested proposals with different and identical rates through
the provider API, as well as a provider-only POST. Check a successful
rate change whose parent callback reparents and refreshes the mux
before the outer walk reaches it: the mux must receive its outer POST,
not an ABORT. Allow a nested allocation failure to return -ENOMEM
before the inner PRE, with only the outer ABORT, while retaining the
inner veto assertions when allocation succeeds.

Keep separate consumer handles for registration and a successful
parent switch. Check that each chain receives its own handle during
a nested change. Use KUnit-managed lifetimes to put consumers before
their providers are released, including on assertion failures.

Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/clk.c      |   1 +
 drivers/clk/clk_test.c | 539 +++++++++++++++++++++++++++++++++++++++++++------
 2 files changed, 477 insertions(+), 63 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 3d4bf3448753..284d7b75b3ba 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -3060,6 +3060,7 @@ void clk_hw_reparent(struct clk_hw *hw, struct clk_hw *new_parent)
 
 	clk_core_reparent(hw->core, !new_parent ? NULL : new_parent->core);
 }
+EXPORT_SYMBOL_IF_KUNIT(clk_hw_reparent);
 
 /**
  * clk_has_parent - check if a clock is a possible parent for another
diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 0505ed357b20..287136466680 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -30,6 +30,7 @@ struct clk_dummy_context {
 	struct clk_hw hw;
 	unsigned long rate;
 	struct clk_spread_spectrum sscs;
+	bool ignore_set_rate;
 };
 
 static unsigned long clk_dummy_recalc_rate(struct clk_hw *hw,
@@ -81,7 +82,8 @@ static int clk_dummy_set_rate(struct clk_hw *hw,
 	struct clk_dummy_context *ctx =
 		container_of(hw, struct clk_dummy_context, hw);
 
-	ctx->rate = rate;
+	if (!ctx->ignore_set_rate)
+		ctx->rate = rate;
 	return 0;
 }
 
@@ -2352,45 +2354,77 @@ static struct kunit_suite clk_leaf_mux_set_rate_parent_test_suite = {
 };
 
 struct clk_mux_notifier_rate_change {
-	bool done;
+	unsigned int count;
 	unsigned long old_rate;
 	unsigned long new_rate;
-	wait_queue_head_t wq;
+};
+
+struct clk_mux_notifier {
+	struct notifier_block nb;
+	struct kunit *test;
+	struct clk_notifier_guard guard;
+	struct clk_mux_notifier_rate_change pre;
+	struct clk_mux_notifier_rate_change post;
+	struct clk_mux_notifier_rate_change abort;
+	unsigned int commits;
+	unsigned int rollbacks;
+	bool veto;
+	bool stop_completion;
 };
 
 struct clk_mux_notifier_ctx {
 	struct clk_multiple_parent_ctx mux_ctx;
 	struct clk *clk;
-	struct notifier_block clk_nb;
-	struct clk_mux_notifier_rate_change pre_rate_change;
-	struct clk_mux_notifier_rate_change post_rate_change;
+	struct clk *new_parent;
+	struct clk_mux_notifier notifier;
+	struct notifier_block parent_nb;
 };
 
-#define NOTIFIER_TIMEOUT_MS 100
+static void clk_mux_notifier_record(struct clk_mux_notifier_rate_change *change,
+				    const struct clk_notifier_data *data)
+{
+	change->count++;
+	change->old_rate = data->old_rate;
+	change->new_rate = data->new_rate;
+}
 
 static int clk_mux_notifier_callback(struct notifier_block *nb,
 				     unsigned long action, void *data)
 {
-	struct clk_notifier_data *clk_data = data;
-	struct clk_mux_notifier_ctx *ctx = container_of(nb,
-							struct clk_mux_notifier_ctx,
-							clk_nb);
-
-	if (action & PRE_RATE_CHANGE) {
-		ctx->pre_rate_change.old_rate = clk_data->old_rate;
-		ctx->pre_rate_change.new_rate = clk_data->new_rate;
-		ctx->pre_rate_change.done = true;
-		wake_up_interruptible(&ctx->pre_rate_change.wq);
+	struct clk_mux_notifier *n = container_of(nb, struct clk_mux_notifier, nb);
+	struct clk_mux_notifier_ctx *ctx = n->test->priv;
+	struct clk_notifier_data *cnd = data;
+
+	KUNIT_EXPECT_PTR_EQ(n->test, cnd->clk, ctx->clk);
+	switch (action) {
+	case PRE_RATE_CHANGE:
+		clk_mux_notifier_record(&n->pre, data);
+		if (n->veto || !clk_notifier_prepare(&n->guard, data))
+			return NOTIFY_BAD;
+		break;
+	case POST_RATE_CHANGE:
+		clk_mux_notifier_record(&n->post, data);
+		if (clk_notifier_complete(&n->guard, data))
+			n->commits++;
+		break;
+	case ABORT_RATE_CHANGE:
+		clk_mux_notifier_record(&n->abort, data);
+		if (clk_notifier_complete(&n->guard, data))
+			n->rollbacks++;
+		break;
 	}
 
-	if (action & POST_RATE_CHANGE) {
-		ctx->post_rate_change.old_rate = clk_data->old_rate;
-		ctx->post_rate_change.new_rate = clk_data->new_rate;
-		ctx->post_rate_change.done = true;
-		wake_up_interruptible(&ctx->post_rate_change.wq);
-	}
+	if (n->stop_completion && action != PRE_RATE_CHANGE)
+		return NOTIFY_BAD;
 
-	return 0;
+	return NOTIFY_OK;
+}
+
+static void clk_mux_notifier_unregister(void *data)
+{
+	struct clk_mux_notifier_ctx *ctx = data;
+
+	clk_notifier_unregister(ctx->clk, &ctx->notifier.nb);
 }
 
 static int clk_mux_notifier_test_init(struct kunit *test)
@@ -2403,15 +2437,14 @@ static int clk_mux_notifier_test_init(struct kunit *test)
 	if (!ctx)
 		return -ENOMEM;
 	test->priv = ctx;
-	ctx->clk_nb.notifier_call = clk_mux_notifier_callback;
-	init_waitqueue_head(&ctx->pre_rate_change.wq);
-	init_waitqueue_head(&ctx->post_rate_change.wq);
+	ctx->notifier.nb.notifier_call = clk_mux_notifier_callback;
+	ctx->notifier.test = test;
 
 	ctx->mux_ctx.parents_ctx[0].hw.init = CLK_HW_INIT_NO_PARENT("parent-0",
 								    &clk_dummy_rate_ops,
 								    0);
 	ctx->mux_ctx.parents_ctx[0].rate = DUMMY_CLOCK_RATE_1;
-	ret = clk_hw_register(NULL, &ctx->mux_ctx.parents_ctx[0].hw);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->mux_ctx.parents_ctx[0].hw);
 	if (ret)
 		return ret;
 
@@ -2419,7 +2452,7 @@ static int clk_mux_notifier_test_init(struct kunit *test)
 								    &clk_dummy_rate_ops,
 								    0);
 	ctx->mux_ctx.parents_ctx[1].rate = DUMMY_CLOCK_RATE_2;
-	ret = clk_hw_register(NULL, &ctx->mux_ctx.parents_ctx[1].hw);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->mux_ctx.parents_ctx[1].hw);
 	if (ret)
 		return ret;
 
@@ -2427,69 +2460,450 @@ static int clk_mux_notifier_test_init(struct kunit *test)
 	ctx->mux_ctx.hw.init = CLK_HW_INIT_PARENTS("test-mux", top_parents,
 						   &clk_multiple_parents_mux_ops,
 						   0);
-	ret = clk_hw_register(NULL, &ctx->mux_ctx.hw);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->mux_ctx.hw);
 	if (ret)
 		return ret;
 
-	ctx->clk = clk_hw_get_clk(&ctx->mux_ctx.hw, NULL);
-	ret = clk_notifier_register(ctx->clk, &ctx->clk_nb);
+	ctx->clk = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.hw, NULL);
+	if (IS_ERR(ctx->clk))
+		return PTR_ERR(ctx->clk);
+
+	ctx->new_parent = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[1].hw, NULL);
+	if (IS_ERR(ctx->new_parent))
+		return PTR_ERR(ctx->new_parent);
+
+	ret = clk_notifier_register(ctx->clk, &ctx->notifier.nb);
 	if (ret)
 		return ret;
 
-	return 0;
+	return kunit_add_action_or_reset(test, clk_mux_notifier_unregister, ctx);
+}
+
+static void clk_mux_notifier_expect_change(struct kunit *test,
+					   const struct clk_mux_notifier_rate_change *change,
+					   unsigned int count)
+{
+	KUNIT_EXPECT_EQ(test, change->count, count);
+	KUNIT_EXPECT_EQ(test, change->old_rate, DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, change->new_rate, DUMMY_CLOCK_RATE_2);
 }
 
-static void clk_mux_notifier_test_exit(struct kunit *test)
+/* A second consumer can switch the mux and notify the first one. */
+static void clk_mux_notifier_set_parent_test(struct kunit *test)
 {
 	struct clk_mux_notifier_ctx *ctx = test->priv;
-	struct clk *clk = ctx->clk;
+	struct clk *clk;
 
-	clk_notifier_unregister(clk, &ctx->clk_nb);
-	clk_put(clk);
+	clk = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+	KUNIT_ASSERT_PTR_NE(test, clk, ctx->clk);
+	KUNIT_ASSERT_EQ(test, clk_set_parent(clk, ctx->new_parent), 0);
 
-	clk_hw_unregister(&ctx->mux_ctx.hw);
-	clk_hw_unregister(&ctx->mux_ctx.parents_ctx[0].hw);
-	clk_hw_unregister(&ctx->mux_ctx.parents_ctx[1].hw);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.pre, 1);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.post, 1);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.abort.count, 0);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.commits, 1);
+}
+
+static void clk_mux_notifier_expect_vetoed(struct kunit *test, int ret, unsigned int count)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+
+	KUNIT_EXPECT_EQ(test, ret, -EBUSY);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.pre, count);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.abort, count);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.post.count, 0);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(ctx->clk), DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, ctx->mux_ctx.current_parent, 0);
 }
 
 /*
- * Test that if the we have a notifier registered on a mux, the core
- * will notify us when we switch to another parent, and with the proper
- * old and new rates.
+ * Move the veto between two notifiers on the same clock. ABORT always
+ * starts at the head, but only a notifier which prepared may roll back.
  */
-static void clk_mux_notifier_set_parent_test(struct kunit *test)
+static void clk_mux_notifier_peer_veto_test(struct kunit *test)
 {
 	struct clk_mux_notifier_ctx *ctx = test->priv;
-	struct clk_hw *hw = &ctx->mux_ctx.hw;
-	struct clk *clk = clk_hw_get_clk(hw, NULL);
-	struct clk *new_parent = clk_hw_get_clk(&ctx->mux_ctx.parents_ctx[1].hw, NULL);
+	struct clk_mux_notifier peer = {
+		.nb.notifier_call = clk_mux_notifier_callback,
+		.test = test,
+	};
+	struct clk *parent;
 	int ret;
 
-	ret = clk_set_parent(clk, new_parent);
+	parent = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[0].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+
+	/* Equal priorities put the new notifier after the fixture's. */
+	ret = clk_notifier_register(ctx->clk, &peer.nb);
 	KUNIT_ASSERT_EQ(test, ret, 0);
 
-	ret = wait_event_interruptible_timeout(ctx->pre_rate_change.wq,
-					       ctx->pre_rate_change.done,
-					       msecs_to_jiffies(NOTIFIER_TIMEOUT_MS));
-	KUNIT_ASSERT_GT(test, ret, 0);
+	ctx->notifier.veto = true;
+	ret = clk_set_parent(ctx->clk, ctx->new_parent);
+	clk_mux_notifier_expect_vetoed(test, ret, 1);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.rollbacks, 0);
+	KUNIT_EXPECT_EQ(test, peer.pre.count, 0);
+	clk_mux_notifier_expect_change(test, &peer.abort, 1);
+	KUNIT_EXPECT_EQ(test, peer.rollbacks, 0);
+
+	ctx->notifier.veto = false;
+	peer.veto = true;
+	ret = clk_set_parent(ctx->clk, ctx->new_parent);
+	clk_mux_notifier_expect_vetoed(test, ret, 2);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.rollbacks, 1);
+	clk_mux_notifier_expect_change(test, &peer.pre, 1);
+	clk_mux_notifier_expect_change(test, &peer.abort, 2);
+	KUNIT_EXPECT_EQ(test, peer.rollbacks, 0);
+
+	/* The same peer can veto an in-place change of the parent's rate. */
+	ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_2);
+	clk_mux_notifier_expect_vetoed(test, ret, 3);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.rollbacks, 2);
+	clk_mux_notifier_expect_change(test, &peer.pre, 2);
+	clk_mux_notifier_expect_change(test, &peer.abort, 3);
+	KUNIT_EXPECT_EQ(test, peer.rollbacks, 0);
+
+	/* Even a broken completion callback must not block its peer. */
+	ctx->notifier.veto = true;
+	ctx->notifier.stop_completion = true;
+	peer.veto = false;
+	ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_2);
+	clk_mux_notifier_expect_vetoed(test, ret, 4);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.rollbacks, 2);
+	clk_mux_notifier_expect_change(test, &peer.pre, 2);
+	clk_mux_notifier_expect_change(test, &peer.abort, 4);
+	KUNIT_EXPECT_EQ(test, peer.rollbacks, 0);
+	KUNIT_EXPECT_EQ(test, peer.post.count, 0);
+
+	/* PRE succeeded, but the parent kept its old rate. */
+	ctx->notifier.veto = false;
+	ctx->mux_ctx.parents_ctx[0].ignore_set_rate = true;
+	KUNIT_EXPECT_EQ(test, clk_set_rate(parent, DUMMY_CLOCK_RATE_2), 0);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.pre, 5);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.abort, 5);
+	clk_mux_notifier_expect_change(test, &peer.pre, 3);
+	clk_mux_notifier_expect_change(test, &peer.abort, 5);
+	KUNIT_EXPECT_EQ(test, peer.rollbacks, 1);
+	KUNIT_EXPECT_EQ(test, peer.post.count, 0);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.post.count, 0);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.rollbacks, 3);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(ctx->clk), DUMMY_CLOCK_RATE_1);
+
+	/* The previous preparation must be released before a retry. */
+	ctx->mux_ctx.parents_ctx[0].ignore_set_rate = false;
+	ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_2);
+	clk_notifier_unregister(ctx->clk, &peer.nb);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	clk_mux_notifier_expect_change(test, &peer.pre, 4);
+	clk_mux_notifier_expect_change(test, &peer.post, 1);
+	KUNIT_EXPECT_EQ(test, peer.commits, 1);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.pre, 6);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.post, 1);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.abort.count, 5);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.commits, 1);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(ctx->clk), DUMMY_CLOCK_RATE_2);
+}
+
+struct clk_mux_notifier_child_ctx {
+	struct clk_hw hw;
+	struct notifier_block nb;
+	unsigned int div;
+	struct clk_mux_notifier_rate_change pre_rate_change;
+	struct clk_mux_notifier_rate_change post_rate_change;
+	struct clk_mux_notifier_rate_change abort_rate_change;
+};
+
+static unsigned long clk_mux_notifier_child_recalc_rate(struct clk_hw *hw,
+							unsigned long parent_rate)
+{
+	struct clk_mux_notifier_child_ctx *child =
+		container_of(hw, struct clk_mux_notifier_child_ctx, hw);
+
+	return parent_rate / child->div;
+}
 
-	KUNIT_EXPECT_EQ(test, ctx->pre_rate_change.old_rate, DUMMY_CLOCK_RATE_1);
-	KUNIT_EXPECT_EQ(test, ctx->pre_rate_change.new_rate, DUMMY_CLOCK_RATE_2);
+static const struct clk_ops clk_mux_notifier_child_ops = {
+	.recalc_rate = clk_mux_notifier_child_recalc_rate,
+};
 
-	ret = wait_event_interruptible_timeout(ctx->post_rate_change.wq,
-					       ctx->post_rate_change.done,
-					       msecs_to_jiffies(NOTIFIER_TIMEOUT_MS));
-	KUNIT_ASSERT_GT(test, ret, 0);
+static int clk_mux_notifier_child_callback(struct notifier_block *nb,
+					   unsigned long action, void *data)
+{
+	struct clk_mux_notifier_child_ctx *child =
+		container_of(nb, struct clk_mux_notifier_child_ctx, nb);
+	struct clk_notifier_data *clk_data = data;
+	struct clk_mux_notifier_rate_change *change;
+
+	if (action == PRE_RATE_CHANGE) {
+		/* Use a safe divider while the input is changing. */
+		child->div = 4;
+		change = &child->pre_rate_change;
+	} else if (action == POST_RATE_CHANGE) {
+		change = &child->post_rate_change;
+	} else if (action == ABORT_RATE_CHANGE) {
+		child->div = 1;
+		change = &child->abort_rate_change;
+	} else {
+		return NOTIFY_DONE;
+	}
 
-	KUNIT_EXPECT_EQ(test, ctx->post_rate_change.old_rate, DUMMY_CLOCK_RATE_1);
-	KUNIT_EXPECT_EQ(test, ctx->post_rate_change.new_rate, DUMMY_CLOCK_RATE_2);
+	clk_mux_notifier_record(change, clk_data);
 
-	clk_put(new_parent);
-	clk_put(clk);
+	return action == PRE_RATE_CHANGE ? NOTIFY_BAD : NOTIFY_OK;
+}
+
+/*
+ * A veto at the mux leaves its child untouched. A veto at the child
+ * must undo its temporary divider using the rates seen before PRE.
+ */
+static void clk_mux_notifier_set_parent_veto_child_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_mux_notifier_child_ctx *child;
+	struct clk *child_clk;
+	int ret;
+
+	child = kunit_kzalloc(test, sizeof(*child), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, child);
+
+	child->div = 1;
+	child->hw.init = CLK_HW_INIT_HW("test-mux-child", &ctx->mux_ctx.hw,
+					&clk_mux_notifier_child_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &child->hw);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	child_clk = clk_hw_get_clk_kunit(test, &child->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child_clk);
+
+	child->nb.notifier_call = clk_mux_notifier_child_callback;
+	ret = clk_notifier_register(child_clk, &child->nb);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	ctx->notifier.veto = true;
+	ret = clk_set_parent(ctx->clk, ctx->new_parent);
+	clk_mux_notifier_expect_vetoed(test, ret, 1);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.rollbacks, 0);
+	KUNIT_EXPECT_EQ(test, child->pre_rate_change.count, 0);
+	KUNIT_EXPECT_EQ(test, child->post_rate_change.count, 0);
+	KUNIT_EXPECT_EQ(test, child->abort_rate_change.count, 0);
+	KUNIT_EXPECT_EQ(test, child->div, 1);
+
+	ctx->notifier.veto = false;
+	ret = clk_set_parent(ctx->clk, ctx->new_parent);
+	clk_notifier_unregister(child_clk, &child->nb);
+
+	clk_mux_notifier_expect_vetoed(test, ret, 2);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.rollbacks, 1);
+
+	clk_mux_notifier_expect_change(test, &child->pre_rate_change, 1);
+	KUNIT_EXPECT_EQ(test, child->post_rate_change.count, 0);
+	clk_mux_notifier_expect_change(test, &child->abort_rate_change, 1);
+	KUNIT_EXPECT_EQ(test, child->div, 1);
+}
+
+static int clk_mux_refresh_child(struct notifier_block *nb, unsigned long action, void *data)
+{
+	struct clk_mux_notifier_ctx *ctx = container_of(nb, struct clk_mux_notifier_ctx, parent_nb);
+	struct clk_mux_notifier *n = &ctx->notifier;
+
+	/* Refresh the mux rate before the outer walk reaches it. */
+	if (action == POST_RATE_CHANGE) {
+		clk_hw_reparent(&ctx->mux_ctx.hw, &ctx->mux_ctx.parents_ctx[0].hw);
+
+		/* The nested POST must leave the preparation for the outer POST. */
+		clk_mux_notifier_expect_change(n->test, &n->post, 1);
+		KUNIT_EXPECT_EQ(n->test, n->commits, 0);
+	}
+
+	return NOTIFY_OK;
+}
+
+static void clk_mux_notifier_nested_post_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk *parent;
+	int ret;
+
+	parent = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[0].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	ctx->parent_nb.notifier_call = clk_mux_refresh_child;
+	ret = clk_notifier_register(parent, &ctx->parent_nb);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_2);
+	clk_notifier_unregister(parent, &ctx->parent_nb);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* Only the outer POST should complete the mux's preparation. */
+	KUNIT_EXPECT_EQ(test, clk_get_rate(ctx->clk), DUMMY_CLOCK_RATE_2);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.pre, 1);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.post, 2);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.commits, 1);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.abort.count, 0);
+}
+
+struct clk_nested_parent_ctx {
+	struct clk_multiple_parent_ctx mux;
+	struct clk_hw *parent;
+	struct notifier_block nb;
+	struct kunit *test;
+	bool nested;
+	int nested_ret;
+	unsigned int aborts;
+};
+
+static int clk_nested_parent_callback(struct notifier_block *nb,
+				      unsigned long action, void *data)
+{
+	struct clk_nested_parent_ctx *ctx = container_of(nb, struct clk_nested_parent_ctx, nb);
+	struct clk_notifier_data *cnd = data;
+	unsigned long new_rate = ctx->nested ? DUMMY_CLOCK_RATE_1 : DUMMY_CLOCK_RATE_2;
+
+	KUNIT_EXPECT_EQ(ctx->test, cnd->old_rate, DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(ctx->test, cnd->new_rate, new_rate);
+	if (action == ABORT_RATE_CHANGE) {
+		ctx->aborts++;
+		return NOTIFY_OK;
+	}
+
+	KUNIT_EXPECT_EQ(ctx->test, action, PRE_RATE_CHANGE);
+	if (!ctx->nested) {
+		ctx->nested = true;
+		ctx->nested_ret = clk_hw_set_parent(&ctx->mux.hw, ctx->parent);
+		ctx->nested = false;
+	}
+
+	return NOTIFY_BAD;
+}
+
+/* Veto two overlapping changes to the same clock with different proposals. */
+static void clk_mux_notifier_nested_parent_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	static const char * const parents[] = { "test-mux", "parent-0" };
+	struct clk_nested_parent_ctx *child;
+	struct clk *clk;
+	int ret;
+
+	child = kunit_kzalloc(test, sizeof(*child), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, child);
+	child->test = test;
+	child->parent = &ctx->mux_ctx.parents_ctx[0].hw;
+	child->nb.notifier_call = clk_nested_parent_callback;
+	child->mux.hw.init = CLK_HW_INIT_PARENTS("nested-mux", parents,
+						 &clk_multiple_parents_mux_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &child->mux.hw);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	clk = clk_hw_get_clk_kunit(test, &child->mux.hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+
+	ret = clk_notifier_register(clk, &child->nb);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	ret = clk_set_parent(ctx->clk, ctx->new_parent);
+	clk_notifier_unregister(clk, &child->nb);
+
+	clk_mux_notifier_expect_vetoed(test, ret, 1);
+	KUNIT_EXPECT_EQ(test, child->mux.current_parent, 0);
+	/* A failed nested allocation stops before the inner PRE. */
+	if (child->nested_ret == -ENOMEM) {
+		KUNIT_EXPECT_EQ(test, child->aborts, 1);
+		return;
+	}
+
+	KUNIT_EXPECT_EQ(test, child->nested_ret, -EBUSY);
+	KUNIT_EXPECT_EQ(test, child->aborts, 2);
+}
+
+struct clk_guard_test_ctx {
+	struct notifier_block nb;
+	struct clk_notifier_guard guard;
+	struct clk *clk;
+	struct kunit *test;
+	int nested_ret;
+	unsigned int vetoes;
+	unsigned int ignored_aborts;
+	unsigned int ignored_posts;
+	unsigned int rollbacks;
+};
+
+static int clk_guard_nested_callback(struct notifier_block *nb, unsigned long action, void *data)
+{
+	struct clk_guard_test_ctx *state = container_of(nb, struct clk_guard_test_ctx, nb);
+	struct clk_mux_notifier_ctx *ctx = state->test->priv;
+	struct clk_notifier_data *cnd = data;
+
+	KUNIT_EXPECT_PTR_EQ(state->test, cnd->clk, state->clk);
+	switch (action) {
+	case PRE_RATE_CHANGE:
+		if (!clk_notifier_prepare(&state->guard, data)) {
+			state->vetoes++;
+			return NOTIFY_BAD;
+		}
+
+		/* A provider POST and an identical inner proposal are both independent. */
+		clk_hw_reparent(&ctx->mux_ctx.hw, &ctx->mux_ctx.parents_ctx[0].hw);
+		state->nested_ret = clk_hw_set_parent(&ctx->mux_ctx.hw,
+						      &ctx->mux_ctx.parents_ctx[1].hw);
+		KUNIT_EXPECT_TRUE(state->test, clk_notifier_is_prepared(&state->guard, data));
+		break;
+	case POST_RATE_CHANGE:
+		if (!clk_notifier_complete(&state->guard, data))
+			state->ignored_posts++;
+		break;
+	case ABORT_RATE_CHANGE:
+		if (clk_notifier_complete(&state->guard, data))
+			state->rollbacks++;
+		else
+			state->ignored_aborts++;
+		break;
+	}
+
+	/* Completion must continue on the other handle despite this error. */
+	return action == PRE_RATE_CHANGE ? NOTIFY_OK : NOTIFY_BAD;
+}
+
+static void clk_mux_notifier_guard_nested_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_guard_test_ctx state = {
+		.nb.notifier_call = clk_guard_nested_callback,
+		.test = test,
+	};
+	int ret;
+
+	ctx->notifier.veto = true;
+	/* The most recently registered handle sees PRE before the veto. */
+	state.clk = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, state.clk);
+	KUNIT_ASSERT_PTR_NE(test, state.clk, ctx->clk);
+	ret = clk_notifier_register(state.clk, &state.nb);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	ret = clk_set_parent(ctx->clk, ctx->new_parent);
+	clk_notifier_unregister(state.clk, &state.nb);
+
+	KUNIT_EXPECT_EQ(test, ret, -EBUSY);
+	KUNIT_EXPECT_EQ(test, state.ignored_posts, 1);
+	KUNIT_EXPECT_EQ(test, state.rollbacks, 1);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.post.count, 1);
+	if (state.nested_ret == -ENOMEM) {
+		KUNIT_EXPECT_EQ(test, state.vetoes, 0);
+		KUNIT_EXPECT_EQ(test, state.ignored_aborts, 0);
+		KUNIT_EXPECT_EQ(test, ctx->notifier.abort.count, 1);
+		return;
+	}
+
+	KUNIT_EXPECT_EQ(test, state.nested_ret, -EBUSY);
+	KUNIT_EXPECT_EQ(test, state.vetoes, 1);
+	KUNIT_EXPECT_EQ(test, state.ignored_aborts, 1);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.abort.count, 2);
 }
 
 static struct kunit_case clk_mux_notifier_test_cases[] = {
 	KUNIT_CASE(clk_mux_notifier_set_parent_test),
+	KUNIT_CASE(clk_mux_notifier_peer_veto_test),
+	KUNIT_CASE(clk_mux_notifier_set_parent_veto_child_test),
+	KUNIT_CASE(clk_mux_notifier_nested_post_test),
+	KUNIT_CASE(clk_mux_notifier_nested_parent_test),
+	KUNIT_CASE(clk_mux_notifier_guard_nested_test),
 	{}
 };
 
@@ -2502,7 +2916,6 @@ static struct kunit_case clk_mux_notifier_test_cases[] = {
 static struct kunit_suite clk_mux_notifier_test_suite = {
 	.name = "clk-mux-notifier",
 	.init = clk_mux_notifier_test_init,
-	.exit = clk_mux_notifier_test_exit,
 	.test_cases = clk_mux_notifier_test_cases,
 };
 

-- 
2.53.0

