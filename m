Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214672;
	b=l6dwsstV+8sYZEY8eQNH7RIXlp394lHLVcLVP4jREZUiggtiRlvWKI7c448y1MFZZyTi
	 p7BRq6vk+mHxfpwAfPmMZvvG3oBndvRf+Uht+K8v/rUDZwrxx2jNZshFLGSd5RrQXYqQ6
	 VX4ENUp+mjSF3qyxJNd7jkxjbnBcY+2qUg+XeMltdZjZUjWp+nEVSNvmfsyYBScfp+Oz3
	 2fK1IcQJzF3Qku1N7cehujfvWVpN6KTrTbJrgwos+InHq/hvVLHzc53rB9msgdOEUWkE+
	 /sWLcJH0FLoKxGINzRaYh+2pN7Mm/+lcAKAgd/ft847eIIfvKK4L2R7Qy+bFd0yO93g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=aHW8Kr7ZzfZrSUwziFqBQ7LcmBdciAI2yyGRuLWLLXc=;
	b=IRlEA1A0A7j5OzNfuE8e2gWHejaIniDfSWIMV4ZtE52MffcMvYiQiXv09ZRdzj0nIkU6
	 WY557DfvyxzkfOGzgAPwAYbB/ZEgseM5kYkP+U5u/t+t620aXhjhf53A1e/qRl1QjeyFi
	 aTcBxEXDUJes3ehlfXkGVDa2vpv+y4faHwd/zn+5RgYMbbnSl9oMjsQhlZo6yS52I7183
	 WsU3e05CIF3wxFUbb/Hoe127YTiCAw8sPIVpvcx2ExxOMkETg1VEEJHY9og2GoAZJXLE1
	 PpFoiUxJR+szHADgI3sKeB9Mk5mu6S0LH38FBpYZ6dhvQQ57F2N+Pk9oTjdV7IDk0fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqjHt1Hd;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C55606B431
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 02:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1C55606B431
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqjHt1Hd
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-483c607ccb4so1515961fac.0
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 18:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214671; x=1797819471; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aHW8Kr7ZzfZrSUwziFqBQ7LcmBdciAI2yyGRuLWLLXc=;
        b=lqjHt1HdHHZ5ToUlvoLIp3YIhLE5yFxupNAKqcUP+kuINVm4eQ793En2kz/TUUH1XU
         4paJd9Dxlxu2t4h3hxsXomnT5vOFqzYNyBxSwDcvFTVgczxqsTeqPWnx7FpVcw4YooGS
         2bBD/OJb7HgGsCkmLbtYPxlFVn4c8rG5zySF/KcaiQXp6RBNYABPub5+Qpt/weEp8JNE
         2Ki0sUF4HZb1Jf3+nYMkbtKy0OjdFlQstypSFSHZ6VVK5b0kYQq+Cg6VV//ZcXl2RXHA
         6osM8AxcE3zgLA02A1gv0aqQZ3tEVQCYzKPrclBvVnRnU5hN4dIfFU3VfIdAfX+sKnlY
         ipGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214671; x=1797819471;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aHW8Kr7ZzfZrSUwziFqBQ7LcmBdciAI2yyGRuLWLLXc=;
        b=wkBgmhLqMW9zJWnMbuUfDoJwQixrJnihM3j1pLhAop5FCqby5+HpOO9L3FDNxotsju
         hM15WAuN5rtBSqpcSvX7vGAJIE25Rn8CzqpsYolfq965tgi2mffe3OUkQ4/d0RZRSX47
         kZqLDA1w3a+eMgM9Ke6wrqZ0lxuem9I2hVFBwybmfRNsj2dpj3Ma8OuiRmXF1O3iXqVd
         WDV+eJbm0ZJ8quyy/novNaIbdifmfbaLUBg9kGxNRC50tLq5uEMpyOBXwzvr2IAZ/jlO
         dF1msanKczFL867xNm4UQ/xrK9im6vR6cyaq4p5cuJ/0cce0r7KVhUtk1pVaPKmD67U3
         Dajw==
X-Gm-Message-State: APuU4Z+6TbBJXzPHD6pg/F7aF4rvZZJFMl8VcJrlLQJqy+04T6mybaj1
	4TCU1Rxwrr/sCtJUaaTZQeYvZRXnHHXVB9RFIR5wFymvtCJJaqABGYeh
X-Gm-Gg: AZFdTZfajVHydfbH3k594yZ/9oVjRSFevm4IF2XdXWO5nxwE/CzY+srdQyrkpOwg7c3
	u+sxQOHSSDny44/CqsswS93hSwEEjBGaD1GctjyeyhE4PqTCgOPQ+gKlt+AwnM0TdwoaPwmhLAz
	GDDVEWWPPNqgkrfs90W5JOJ3Uc53a1iiv1j9/w0vKJ29MlIyAsSJne19OnfRAQzrUG+yZGXnGIH
	HGNsQMe4ZrgwpaLRkatfxip2P6kBY1Iu2159d2wFJ+vtC6SrcvuyyIc5t0bjpBHizLm2nxeYPTx
	gv4xZXJOK4nRX14DKaZaSd+bWJ8NZyI00GZu91zj5rvWwkHePvefCtGN3E15spoqcQenwUP2UXy
	qpWJjEkRjyWfW1iDO5axRYEOUHe1Off411DMxH1zs+e9D6k+Og7zFfpk7bW5pn0icAGmaO8ZRRI
	NzEke3kJpuYK7Ui+SceVw4NWJ2Ede8kZAM4rH//6KnhBzxWGc8RxaeI1nGdRh2bMW3UnIC+GgWF
	oQFcztIG9s2qhSocbk8wog2rh18W9v2mDlkUC4CZbOmEZcRDlj8Nh9VmMM/F3SamR5WEsJRs1g+
	0lrHDkwrwEQ9AUq8jyFphleo6wayuf79qACFlriz2E4VnFMK0p4TVX8doqkm0sJpRn2ptF/sFbP
	iuTo+kBZtWQWem3Z4HrMgk5oD+ESFCudu3swozrNr7IGe7TllXxJkUEi3vIJumNW0diUsNToA/B
	Ovcf7WbgQjzH08Q6IPP02/ROdi4LzzX0XbikWyF1B/PPHi2jQaqZ4HoStgtCPnnlwvmChRMw/Zr
	5s=
X-Received: by 2002:a05:6871:8915:b0:4b5:cd11:41bf with SMTP id 586e51a60fabf-4feee65c84dmr5026874fac.8.1797214670958;
        Sun, 13 Dec 2026 18:17:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:18 -0700
Subject: [PATCH v3 19/19] clk: tests: Check notifier rollback on parent and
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-19-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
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
index 58d8da73ad97..42a465e3b591 100644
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

