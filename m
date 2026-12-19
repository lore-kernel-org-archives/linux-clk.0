Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720137;
	b=2O4q3upzfcmV8h8RZBcQiyBGTbXiKa0+1KaFyQjBLO0ZYHjbiPyjq8linynvpeSVjdWY
	 3vqLuHq9mClbwzKSHTWbZdnucfLpPfvKlIe3+e4pDZ41evjN7QLepNXdmjiRXIFEAaDao
	 ZIsNNJRbPNRgcNZa8y4P2eRcFnktgZFd/pOZRMmEqpelGdlYQ+dA/sW5rCVDfb/EVAwQb
	 6LrkneTC/OXsQVSn95MDa/MDz+lWrhZsqpmHIQK1J4yGlgh07hdL+iGJs1a0aIJ+hBA6k
	 LNyJx1y4c9jsQ2QmFjIhHYAoKc/KDt3hNswmkRulIc8iXddwMzHXY47fBNfxqnOAKMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=HOlHigSIT8ApLIr1Dxy6GPl2txc8iKDbWooH1/cxB2k=;
	b=nTjMvv7KS6AeJ5987LrGLBSIRimX7QAjhL8DGcGhoKzB/5h9Bp14srE0TwTWUX3ZuY4O
	 LnFLLgA+NH3sIBOgjSSr2r9M1KOExTQAqaLYx5cfrmO4/3c8JjlEjUbWqlln6aBnZcx+M
	 egPuqwo7Jt+FFqfdKMNIOc9qXrcjGUEdL4dwHsRRnCeyfcp2nno9aW5OoMuDrSEobRdiX
	 JmR+g4npokySc+YxHNGtte/NIoECmkQfxn5NBte+Lz4jMBjZ02qmhqVTfZccG/KuCMLsB
	 +CRkLqLVWqMDb1PQMnBQ+GJHnJ1vjT0FRC8HE0XhxoVEpgXowZVY+IJZbn3Cm9ESOrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBo3TW1Z;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C04C960A3812
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C04C960A3812
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBo3TW1Z
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-46556b9e02cso1490274fac.1
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 14:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720136; x=1798324936; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HOlHigSIT8ApLIr1Dxy6GPl2txc8iKDbWooH1/cxB2k=;
        b=yBo3TW1ZmhZZ9LyQI4sc97Vq7LvsKQZ9j91qxC1FHJLcDM7lXIu/BeNcuBVSEGP4pb
         WzlQLXli/B0L6c9u+ImaHbt4v/jHJQJ5N5WZUALGyUYN9C2FeR0WB6u+798t+bT7Mr1F
         GAwqJs7VTU3MK/9YlnPa2jno6LVWCsRdV87ytwazkIH1QS6d4nGAz3/NfPjJu7l+Yh1D
         iNIbq1g5mkWRWeZdGhjrCVTQoxeWLw8FfbM6jME6EbCunyiZMW6aPMwaBbSQsUwCSmd1
         iq6r/AnoiuyTqUbZ137UKRtLG9xw42L5L9ym4mJaLMzTnccy8kz2l5Hd16u0jwDaz+Bh
         VOVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720136; x=1798324936;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HOlHigSIT8ApLIr1Dxy6GPl2txc8iKDbWooH1/cxB2k=;
        b=OFRNEsv0eznj8mmt+RjO79yRk1kheusJ7EuBEtNUzGWJ32QIqC34Xfe6s2HVKdHNER
         GU4afG2aUAQb/EGsIa28Ru5OYaBW9/qj44m76oD2XyGRq2K0YbY7asm2zceGNG0tU2yU
         YB/HD6SzUwdgWPZgZljAzYdrqHL8Yt16MLiB58tKso7wi+lged8FMV4klj9rrgJWK9bk
         vxRRmoV0OjyhM0YvcumLUlkoqmSSzF8uwYW4Z+vzEGi+MnqT2JFA1e4pzlLmUssWACA4
         HSqFwv24vR0y9hTEBlMDiYfZsrjEhrZx44uhlF9Sl8xK7Yp3Oxy63J2SHaJZ1a9B5mKy
         SI7g==
X-Gm-Message-State: AB4q+uHVMxfvgRi2wc2Hawg1oN2PAQFDl8wpsJwoAu1ja/fIirvBqkAm
	jIoVZC7XtWtv6s1ioIWesZCVLq7IVYOvNov3KFterNK/esUKfOFcfKmvhhXmReq56xY=
X-Gm-Gg: AZFdTZeoBPym9pLhwV9CEcD37Q6Cv+/tChMCOz8I3ome9NgYEX56H7bHNcArSMcRnL4
	2SZz2NrkOR9EdOhxVQKdIfmeMnBZWNGSOv0EyPNr1ppOC75L11fZaC6AApDkzJZOwc0GjsM7To0
	Mn+beS1faGccwcaL28cuyBhWckaw2FYh6LCOEuokJAWVAAcy0qyJn6i44n1p/VHISa5KOzWauvQ
	H61BngGEI8VtJXtvSFUMCG/Xo761zccbbp7MoSfzndJsmbEfokLSRpwUbmS6rwivePy65vxoIOV
	c4Tv+AO3g5JLEluu21Heo+Uebq/0p82Bg42q0scr+E00DmoOIpfVLDZ5HXz4PIKQWQrChYbwJ1a
	T2SfNUV4JjiiiiHpzA63W/yYlYqkSdLxWggLV3QeqhXIiEyXhas+3ntIXoL4fiZNtIypA+FUIwR
	m4rIL7Vx04/8WthcT+ztfNXIOEdcfeW3p+fb8tkHw8AqJMtbSZrTK6ZACFLs6Sr/6pNyg4AQ68i
	xc9qL9aspJJgnrtRPABd7xaOmTlClOF/CkvxNYWCURlILBu0PIxLsaKZo6sSgOdTzWxvUGWcvj6
	3ONF3BufdPkz5I2LJ2rxxohaKE7xEGwjHrFai7wi9XFvB2hd2QfkFEbcnW5CMpFn7mZVDlmpWJp
	JfSfzcvAMrjT+eJGLoNbVK25JRY/a9tP+QGjYW1/cjYZe/xpPa2mKwqNH4dJ8GsIA6uvCsg416T
	ZIWhVF95phfX5SZevxp1igZtxnMNUlYzpJhx16DiN9xPBX9l3qP9faMmeCyTSsAzO1fSrFyjpUc
	5qM
X-Received: by 2002:a05:6870:ac0e:b0:4a7:232c:2b67 with SMTP id 586e51a60fabf-511161967a7mr2972195fac.22.1797720135790;
        Sat, 19 Dec 2026 14:42:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:55 -0700
Subject: [PATCH v5 24/25] clk: tests: Check notifier rollback on parent
 changes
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-24-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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

Have the mux provider reject a change after both the mux and child
notifiers have prepared. Check that ABORT reports their original PRE
rates, the child divider and cached rate are restored, the provider's
error reaches the caller, and a retry can switch parents.

Request a child rate above a temporary maximum. Drop the limit after
a notifier veto, a provider error and a successful parent switch.
Both failures must preserve the original request. A successful
switch must make the child's actual rate its new requested rate.

Exercise nested proposals with different and identical rates. Make
clk_hw_reparent() available to KUnit to check that a provider-only
POST cannot complete an outer preparation. An inner veto must leave
the outer rollback intact. If allocation fails before the inner PRE,
only the outer ABORT is expected.

Use separate consumer handles to switch parents and receive
notifications. Check that a completion error on one handle does not
prevent delivery to another.

Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/clk.c      |   1 +
 drivers/clk/clk_test.c | 497 +++++++++++++++++++++++++++++++++++++++++++------
 2 files changed, 436 insertions(+), 62 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 6df360d99436..c085ec13e383 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -3206,6 +3206,7 @@ void clk_hw_reparent(struct clk_hw *hw, struct clk_hw *new_parent)
 
 	clk_core_reparent(hw->core, !new_parent ? NULL : new_parent->core);
 }
+EXPORT_SYMBOL_IF_KUNIT(clk_hw_reparent);
 
 /**
  * clk_has_parent - check if a clock is a possible parent for another
diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 0505ed357b20..0e6fea042f15 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -156,6 +156,7 @@ struct clk_multiple_parent_ctx {
 	struct clk_dummy_context parents_ctx[2];
 	struct clk_hw hw;
 	u8 current_parent;
+	bool fail_set_parent;
 };
 
 static int clk_multiple_parents_mux_set_parent(struct clk_hw *hw, u8 index)
@@ -166,6 +167,9 @@ static int clk_multiple_parents_mux_set_parent(struct clk_hw *hw, u8 index)
 	if (index >= clk_hw_get_num_parents(hw))
 		return -EINVAL;
 
+	if (ctx->fail_set_parent)
+		return -EIO;
+
 	ctx->current_parent = index;
 
 	return 0;
@@ -2352,45 +2356,72 @@ static struct kunit_suite clk_leaf_mux_set_rate_parent_test_suite = {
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
+	struct clk *clk;
+	struct clk_notifier_guard guard;
+	struct clk_mux_notifier_rate_change pre;
+	struct clk_mux_notifier_rate_change post;
+	struct clk_mux_notifier_rate_change abort;
+	unsigned int commits;
+	unsigned int rollbacks;
+	bool veto;
 };
 
 struct clk_mux_notifier_ctx {
 	struct clk_multiple_parent_ctx mux_ctx;
 	struct clk *clk;
-	struct notifier_block clk_nb;
-	struct clk_mux_notifier_rate_change pre_rate_change;
-	struct clk_mux_notifier_rate_change post_rate_change;
+	struct clk *new_parent;
+	struct clk_mux_notifier notifier;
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
+	struct clk_notifier_data *cnd = data;
+
+	KUNIT_EXPECT_PTR_EQ(n->test, cnd->clk, n->clk);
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
+	return NOTIFY_OK;
+}
 
-	return 0;
+static void clk_mux_notifier_unregister(void *data)
+{
+	struct clk_mux_notifier_ctx *ctx = data;
+
+	clk_notifier_unregister(ctx->clk, &ctx->notifier.nb);
 }
 
 static int clk_mux_notifier_test_init(struct kunit *test)
@@ -2403,15 +2434,14 @@ static int clk_mux_notifier_test_init(struct kunit *test)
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
 
@@ -2419,7 +2449,7 @@ static int clk_mux_notifier_test_init(struct kunit *test)
 								    &clk_dummy_rate_ops,
 								    0);
 	ctx->mux_ctx.parents_ctx[1].rate = DUMMY_CLOCK_RATE_2;
-	ret = clk_hw_register(NULL, &ctx->mux_ctx.parents_ctx[1].hw);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->mux_ctx.parents_ctx[1].hw);
 	if (ret)
 		return ret;
 
@@ -2427,69 +2457,413 @@ static int clk_mux_notifier_test_init(struct kunit *test)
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
+	ctx->notifier.clk = ctx->clk;
+	ret = clk_notifier_register(ctx->clk, &ctx->notifier.nb);
 	if (ret)
 		return ret;
 
-	return 0;
+	return kunit_add_action_or_reset(test, clk_mux_notifier_unregister, ctx);
 }
 
-static void clk_mux_notifier_test_exit(struct kunit *test)
+static void clk_mux_notifier_expect_change(struct kunit *test,
+					   const struct clk_mux_notifier_rate_change *change,
+					   unsigned int count)
+{
+	KUNIT_EXPECT_EQ(test, change->count, count);
+	KUNIT_EXPECT_EQ(test, change->old_rate, DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, change->new_rate, DUMMY_CLOCK_RATE_2);
+}
+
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
+}
+
+struct clk_mux_notifier_child_ctx {
+	struct clk_hw hw;
+	struct clk *clk;
+	struct notifier_block nb;
+	unsigned int div;
+	bool veto;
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
+
+static const struct clk_ops clk_mux_notifier_child_ops = {
+	.recalc_rate = clk_mux_notifier_child_recalc_rate,
+};
+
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
+
+	clk_mux_notifier_record(change, clk_data);
+
+	return action == PRE_RATE_CHANGE && child->veto ? NOTIFY_BAD : NOTIFY_OK;
+}
+
+static struct clk_mux_notifier_child_ctx *
+clk_mux_notifier_create_child(struct kunit *test, struct clk_hw *parent)
+{
+	struct clk_mux_notifier_child_ctx *child;
+
+	child = kunit_kzalloc(test, sizeof(*child), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, child);
+
+	child->div = 1;
+	child->hw.init = CLK_HW_INIT_HW("test-mux-child", parent,
+					&clk_mux_notifier_child_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &child->hw), 0);
+	child->clk = clk_hw_get_clk_kunit(test, &child->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child->clk);
+	child->nb.notifier_call = clk_mux_notifier_child_callback;
+
+	return child;
 }
 
 /*
- * Test that if the we have a notifier registered on a mux, the core
- * will notify us when we switch to another parent, and with the proper
- * old and new rates.
+ * A veto at the mux leaves its child untouched. A veto at the child or
+ * a provider error must undo its temporary divider using the PRE rates.
  */
-static void clk_mux_notifier_set_parent_test(struct kunit *test)
+static void clk_mux_notifier_set_parent_abort_child_test(struct kunit *test)
 {
 	struct clk_mux_notifier_ctx *ctx = test->priv;
-	struct clk_hw *hw = &ctx->mux_ctx.hw;
-	struct clk *clk = clk_hw_get_clk(hw, NULL);
-	struct clk *new_parent = clk_hw_get_clk(&ctx->mux_ctx.parents_ctx[1].hw, NULL);
+	struct clk_mux_notifier_child_ctx *child;
 	int ret;
 
-	ret = clk_set_parent(clk, new_parent);
+	child = clk_mux_notifier_create_child(test, &ctx->mux_ctx.hw);
+	KUNIT_ASSERT_EQ(test, clk_notifier_register(child->clk, &child->nb), 0);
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
+	child->veto = true;
+	ret = clk_set_parent(ctx->clk, ctx->new_parent);
+	clk_mux_notifier_expect_vetoed(test, ret, 2);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.rollbacks, 1);
+
+	clk_mux_notifier_expect_change(test, &child->pre_rate_change, 1);
+	KUNIT_EXPECT_EQ(test, child->post_rate_change.count, 0);
+	clk_mux_notifier_expect_change(test, &child->abort_rate_change, 1);
+	KUNIT_EXPECT_EQ(test, child->div, 1);
+
+	/* Both notifiers accept the change, but the mux fails to switch. */
+	child->veto = false;
+	ctx->mux_ctx.fail_set_parent = true;
+	ret = clk_set_parent(ctx->clk, ctx->new_parent);
+	clk_notifier_unregister(child->clk, &child->nb);
+
+	KUNIT_EXPECT_EQ(test, ret, -EIO);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.pre, 3);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.abort, 3);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.post.count, 0);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.rollbacks, 2);
+	KUNIT_EXPECT_EQ(test, ctx->mux_ctx.current_parent, 0);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(ctx->clk), DUMMY_CLOCK_RATE_1);
+	clk_mux_notifier_expect_change(test, &child->pre_rate_change, 2);
+	clk_mux_notifier_expect_change(test, &child->abort_rate_change, 2);
+	KUNIT_EXPECT_EQ(test, child->post_rate_change.count, 0);
+	KUNIT_EXPECT_EQ(test, child->div, 1);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(child->clk), DUMMY_CLOCK_RATE_1);
+
+	ctx->mux_ctx.fail_set_parent = false;
+	KUNIT_ASSERT_EQ(test, clk_set_parent(ctx->clk, ctx->new_parent), 0);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.post, 1);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.commits, 1);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(child->clk), DUMMY_CLOCK_RATE_2);
+}
+
+/*
+ * A child can run below its requested rate while a limit is in effect.
+ * Dropping the limit exposes which rate the core saved across reparenting.
+ */
+static void clk_mux_notifier_check_request(struct kunit *test, int expected_ret)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	const unsigned long request = 120 * HZ_PER_MHZ;
+	const unsigned long limit = 100 * HZ_PER_MHZ;
+	struct clk_dummy_context *child;
+	struct clk *clk;
+	int ret;
+
+	child = kunit_kzalloc(test, sizeof(*child), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, child);
+	child->rate = DUMMY_CLOCK_INIT_RATE;
+	child->hw.init = CLK_HW_INIT_HW("test-mux-child", &ctx->mux_ctx.hw,
+					&clk_dummy_rate_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &child->hw);
 	KUNIT_ASSERT_EQ(test, ret, 0);
 
-	ret = wait_event_interruptible_timeout(ctx->pre_rate_change.wq,
-					       ctx->pre_rate_change.done,
-					       msecs_to_jiffies(NOTIFIER_TIMEOUT_MS));
-	KUNIT_ASSERT_GT(test, ret, 0);
+	clk = clk_hw_get_clk_kunit(test, &child->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+	KUNIT_ASSERT_EQ(test, clk_set_max_rate(clk, limit), 0);
+	KUNIT_ASSERT_EQ(test, clk_set_rate(clk, request), 0);
+	KUNIT_ASSERT_EQ(test, clk_get_rate(clk), limit);
+
+	ret = clk_set_parent(ctx->clk, ctx->new_parent);
+	KUNIT_ASSERT_EQ(test, ret, expected_ret);
+	KUNIT_EXPECT_EQ(test, ctx->mux_ctx.current_parent, expected_ret ? 0 : 1);
+	KUNIT_ASSERT_EQ(test, clk_get_rate(clk), limit);
 
-	KUNIT_EXPECT_EQ(test, ctx->pre_rate_change.old_rate, DUMMY_CLOCK_RATE_1);
-	KUNIT_EXPECT_EQ(test, ctx->pre_rate_change.new_rate, DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, clk_drop_range(clk), 0);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), expected_ret ? request : limit);
+}
 
-	ret = wait_event_interruptible_timeout(ctx->post_rate_change.wq,
-					       ctx->post_rate_change.done,
-					       msecs_to_jiffies(NOTIFIER_TIMEOUT_MS));
-	KUNIT_ASSERT_GT(test, ret, 0);
+static void clk_mux_notifier_veto_keeps_request_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
 
-	KUNIT_EXPECT_EQ(test, ctx->post_rate_change.old_rate, DUMMY_CLOCK_RATE_1);
-	KUNIT_EXPECT_EQ(test, ctx->post_rate_change.new_rate, DUMMY_CLOCK_RATE_2);
+	ctx->notifier.veto = true;
+	clk_mux_notifier_check_request(test, -EBUSY);
+}
 
-	clk_put(new_parent);
-	clk_put(clk);
+static void clk_mux_notifier_error_keeps_request_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+
+	ctx->mux_ctx.fail_set_parent = true;
+	clk_mux_notifier_check_request(test, -EIO);
+}
+
+static void clk_mux_notifier_switch_updates_request_test(struct kunit *test)
+{
+	clk_mux_notifier_check_request(test, 0);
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
+	KUNIT_CASE(clk_mux_notifier_set_parent_abort_child_test),
+	KUNIT_CASE(clk_mux_notifier_veto_keeps_request_test),
+	KUNIT_CASE(clk_mux_notifier_error_keeps_request_test),
+	KUNIT_CASE(clk_mux_notifier_switch_updates_request_test),
+	KUNIT_CASE(clk_mux_notifier_nested_parent_test),
+	KUNIT_CASE(clk_mux_notifier_guard_nested_test),
 	{}
 };
 
@@ -2502,7 +2876,6 @@ static struct kunit_case clk_mux_notifier_test_cases[] = {
 static struct kunit_suite clk_mux_notifier_test_suite = {
 	.name = "clk-mux-notifier",
 	.init = clk_mux_notifier_test_init,
-	.exit = clk_mux_notifier_test_exit,
 	.test_cases = clk_mux_notifier_test_cases,
 };
 

-- 
2.53.0

