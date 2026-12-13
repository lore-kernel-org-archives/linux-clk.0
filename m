Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797124428;
	b=muo13HlWCSuT39ADZiXqNuXZAuZPoWjSFn4s3dGiC7bOUHWddhy9TSckdjj4zVQwkchY
	 DQmn6Sv/D/4+3OlFzYwjvINXkDaWCutSF4cdHBXPciZmWSLlB1IsLW6iCiy2Ff2QuE95a
	 1oApSCd7CeKvqacJ5crGcFM6KGfm3Hk2DgxL2pW6wO8Bw2vlwEOPF4VyFBtoLIzWJCxeS
	 G09WBBn3SH9/ZMHmZXpOsrpLS/wOc0u1WJiqqGqs/Z7Zf1hnS2ol78xdQydDjJ0zbstEf
	 mRHYdbg9ofbvE65xeGqFzlmQcpxSM30+V3yKMBMCtSZLAHd+ifamp+5BpyokkAutj3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124428;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9nS1fegqxYpDxlRvUgf7Vyu7agRayz5ZuK9nCQPwSv4=;
	b=ZdNp7t4uVT32vLnjwbDndq5c2bP0J02KGkTUIw5kyuzVpSBfYsB/Yn/G6JFYsO0gsARY
	 oF0ITlGQ6uojBsVcV1+pBTSt3ImwqOyxgE7EgY8yTHu0Q6Q7OnWf3Z7XZi+cJpG0Dm3Ij
	 ErMdo/Lodj5Zbj/fQKzwg650Sv1RwrVDdjhTiii20Zfllwi+XdGhJ2wxrREgxQBf2N5LW
	 8UdG7fASX864bK7dKNYwsueI+zZul32JdAKeCMbjfE1TkoQS0epd41YiHsjGhkhShwxA3
	 ezyPe2OywS58yHdwJWklAm6NJ70AQLCGOhO9s3Ec+pDC/gcj11A2lxU2yQqVzdpW7jA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzvJybGc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E76606A325
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 01:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzvJybGc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797124428;
	b=BlIL4N1sVJh7gpPzrkMmtb0dt23DGJDBVRMTrwN2JlHkqihrKzDnHb/R6BVa8qkBy9Ql
	 S9iHATvmAQK4C2NFRf91oECR7+MNlJYz34PILhsWyodWSaHS7pb8GLEDKaA+QD9B2jscr
	 d0gnq8V21Y+KuEZPff/EEFxKPGhberWWI1jgJYU1Hm8dt/rkWHWUe0nTh0j0RJBYGXWqY
	 3+0J3aqifr5y+zP8Gee/UIDl2OmYcaNrJAnh9/SifWc9lBh7LlhK10soEYk0HDnE1F4Wu
	 dPQF0yCViMnRmK7qtLX5fMjzPSpFNE0A3Izv+5hLK+LG8dqZ9ILWKmnlRpCHew5IaUw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797124428;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9nS1fegqxYpDxlRvUgf7Vyu7agRayz5ZuK9nCQPwSv4=;
	b=TL69myUy+gBlRaxxXLMfUXgfEY1dwXW5Cu+iehlQxl2b3ueC+owPhBQF6cyngaLFZCqC
	 ino8C4Al9Uup3SkRyXAoqFyqwRoXwckAyVo/xgdnD9ON8mVzPEqvGo0W5eyTiRUvX6WE8
	 Sxz1x1YngJZW5nH66uxuzlebpPw6rgb7At+PddnlFXKEFa/1QSPog1QMSoK4Lmjc+9+ub
	 9dH53k9wvAl1+rGZ2JJoJXPKqM/ra/uyoM48IRAOlAnewUTOgoFdT74SXRn0juXAe2FWk
	 1eIS0WYAHsqlh10v6IivJoTnuPOs4igguXCD9Kr0UmFoYXR93drO1BjmgqpcVGz341w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5AA851F01563;
	Sun, 13 Dec 2026 01:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124428;
	bh=9nS1fegqxYpDxlRvUgf7Vyu7agRayz5ZuK9nCQPwSv4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AzvJybGctseXZNmw8q6QnlXkhB7YOAVeDuHirx3/UxRpEFMAXRKNvE/xjoWzsjZ0I
	 jw5eIGp+e5Jg/HqCx4lZ9OIdv0wlVjLWMvfRMlhirQVtPr0qblkWTNQvwbW5WgLf98
	 hp5fpBqVuFyfHSDI6aBHERRjXbuHK42UmBBXTlpK/7d1HDwX2yDjbppHdFAUgEsN7o
	 xivQ+LQSFbnPG79jWZTifB9WZBRSzYgS9Ez6IAbxHd/CE0ldk5CjX4hO0CWnqB5CKr
	 T3ksjiF85FM20aGpjdAyCeDa21z0HRmbww2XhF5nHMBUGK715GTcdRNOMAFbNWxzUX
	 5YSvW5rjtQFOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DABB153181;
	Sun, 13 Dec 2026 01:13:46 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 02:13:47 +0100
Subject: [PATCH v4 2/2] clk: tests: Add orphan reparenting tests for
 CLK_OPS_PARENT_ENABLE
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
Message-Id: <20261213-clk-orphan-reparent-unprepared-v4-2-da71f7f604e7@gmail.com>
References: <20261213-clk-orphan-reparent-unprepared-v4-0-da71f7f604e7@gmail.com>
In-Reply-To: <20261213-clk-orphan-reparent-unprepared-v4-0-da71f7f604e7@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Brian Masney <masneyb@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>, 
 linux-clk@vger.kernel.org, Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797124425; l=9850;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=KcyJ/RuTnN/mp4V855N9xlKyf2EjVdR0WKZraFD83qk=;
 b=NWGFialxav/+S3d9HJVUN43gmbqTDJhQNjDS7tbfubGmApBZW7LqWy9pBkAMfyoeqU0MceaZO
 hTR1TlXPcwqC3Fc8Pwp7x7QiC1CEFkEyRYTobQsIeoKVlZpoKOAwSGG
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com
Content-Transfer-Encoding: 7bit

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Add a KUnit suite covering CLK_OPS_PARENT_ENABLE orphan clocks whose
parent registers after the child:

- Unprepared: updates parent and rate without preparing or enabling the
  parent.
- Prepared only: migrates prepare count without enabling the parent, and
  balances on clk_unprepare().
- Prepared and enabled: migrates prepare and enable counts and balances
  on clk_disable_unprepare().

Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
 drivers/clk/clk_test.c | 242 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 242 insertions(+)

diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 0505ed357..f4328bb4d 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -1443,6 +1443,247 @@ clk_orphan_two_level_root_last_test_suite = {
 	.test_cases = clk_orphan_two_level_root_last_test_cases,
 };
 
+struct clk_orphan_parent_enable_parent_ctx {
+	struct clk_hw hw;
+	unsigned int prepare_calls;
+	unsigned int unprepare_calls;
+	unsigned int enable_calls;
+	unsigned int disable_calls;
+};
+
+struct clk_orphan_parent_enable_ctx {
+	struct clk_orphan_parent_enable_parent_ctx parent_ctx;
+	struct clk_hw orphan_hw;
+	bool orphan_registered;
+	bool parent_registered;
+};
+
+/* Unregister the child before the parent. */
+static void clk_orphan_parent_enable_unregister(void *data)
+{
+	struct clk_orphan_parent_enable_ctx *ctx = data;
+
+	if (ctx->orphan_registered)
+		clk_hw_unregister(&ctx->orphan_hw);
+	if (ctx->parent_registered)
+		clk_hw_unregister(&ctx->parent_ctx.hw);
+}
+
+static int clk_orphan_parent_enable_prepare(struct clk_hw *hw)
+{
+	struct clk_orphan_parent_enable_parent_ctx *ctx =
+		container_of(hw, struct clk_orphan_parent_enable_parent_ctx, hw);
+
+	ctx->prepare_calls++;
+	return 0;
+}
+
+static void clk_orphan_parent_enable_unprepare(struct clk_hw *hw)
+{
+	struct clk_orphan_parent_enable_parent_ctx *ctx =
+		container_of(hw, struct clk_orphan_parent_enable_parent_ctx, hw);
+
+	ctx->unprepare_calls++;
+}
+
+static int clk_orphan_parent_enable_enable(struct clk_hw *hw)
+{
+	struct clk_orphan_parent_enable_parent_ctx *ctx =
+		container_of(hw, struct clk_orphan_parent_enable_parent_ctx, hw);
+
+	ctx->enable_calls++;
+	return 0;
+}
+
+static void clk_orphan_parent_enable_disable(struct clk_hw *hw)
+{
+	struct clk_orphan_parent_enable_parent_ctx *ctx =
+		container_of(hw, struct clk_orphan_parent_enable_parent_ctx, hw);
+
+	ctx->disable_calls++;
+}
+
+static unsigned long clk_orphan_parent_enable_recalc_rate(struct clk_hw *hw,
+							  unsigned long parent_rate)
+{
+	return DUMMY_CLOCK_INIT_RATE;
+}
+
+static const struct clk_ops clk_orphan_parent_enable_parent_ops = {
+	.prepare = clk_orphan_parent_enable_prepare,
+	.unprepare = clk_orphan_parent_enable_unprepare,
+	.enable = clk_orphan_parent_enable_enable,
+	.disable = clk_orphan_parent_enable_disable,
+	.recalc_rate = clk_orphan_parent_enable_recalc_rate,
+};
+
+static struct clk_orphan_parent_enable_ctx *
+clk_orphan_parent_enable_register_orphan(struct kunit *test)
+{
+	struct clk_orphan_parent_enable_ctx *ctx;
+	int ret;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, ctx);
+	KUNIT_ASSERT_EQ(test,
+			kunit_add_action_or_reset(test,
+						  clk_orphan_parent_enable_unregister,
+						  ctx),
+			0);
+
+	ctx->orphan_hw.init = CLK_HW_INIT("test-orphan-parent-enable-child",
+					  "test-orphan-parent-enable-parent",
+					  &clk_dummy_single_parent_ops,
+					  CLK_OPS_PARENT_ENABLE);
+	ret = clk_hw_register(NULL, &ctx->orphan_hw);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	ctx->orphan_registered = true;
+	KUNIT_ASSERT_NULL(test, clk_hw_get_parent(&ctx->orphan_hw));
+
+	return ctx;
+}
+
+static int
+clk_orphan_parent_enable_register_parent(struct clk_orphan_parent_enable_ctx *ctx)
+{
+	int ret;
+
+	ctx->parent_ctx.hw.init =
+		CLK_HW_INIT_NO_PARENT("test-orphan-parent-enable-parent",
+				      &clk_orphan_parent_enable_parent_ops,
+				      0);
+
+	ret = clk_hw_register(NULL, &ctx->parent_ctx.hw);
+	if (!ret)
+		ctx->parent_registered = true;
+
+	return ret;
+}
+
+/*
+ * Reparenting an unprepared CLK_OPS_PARENT_ENABLE orphan updates its
+ * parent and rate without preparing or enabling the parent.
+ */
+static void clk_test_orphan_parent_enable_unprepared(struct kunit *test)
+{
+	struct clk_orphan_parent_enable_ctx *ctx;
+	struct clk *orphan_clk;
+	int ret;
+
+	ctx = clk_orphan_parent_enable_register_orphan(test);
+	orphan_clk = clk_hw_get_clk_kunit(test, &ctx->orphan_hw, __func__);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, orphan_clk);
+	KUNIT_ASSERT_EQ(test, clk_get_rate(orphan_clk), 0);
+
+	ret = clk_orphan_parent_enable_register_parent(ctx);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	KUNIT_EXPECT_PTR_EQ(test, clk_hw_get_parent(&ctx->orphan_hw),
+			    &ctx->parent_ctx.hw);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(orphan_clk), DUMMY_CLOCK_INIT_RATE);
+	KUNIT_EXPECT_FALSE(test, clk_hw_is_prepared(&ctx->parent_ctx.hw));
+	KUNIT_EXPECT_FALSE(test, clk_hw_is_enabled(&ctx->parent_ctx.hw));
+	KUNIT_EXPECT_EQ(test, ctx->parent_ctx.prepare_calls, 0);
+	KUNIT_EXPECT_EQ(test, ctx->parent_ctx.unprepare_calls, 0);
+	KUNIT_EXPECT_EQ(test, ctx->parent_ctx.enable_calls, 0);
+	KUNIT_EXPECT_EQ(test, ctx->parent_ctx.disable_calls, 0);
+}
+
+KUNIT_DEFINE_ACTION_WRAPPER(clk_unprepare_wrapper, clk_unprepare, struct clk *);
+KUNIT_DEFINE_ACTION_WRAPPER(clk_disable_unprepare_wrapper,
+			    clk_disable_unprepare, struct clk *);
+
+/*
+ * Reparenting a prepared CLK_OPS_PARENT_ENABLE orphan migrates its
+ * prepare count without enabling the parent.
+ */
+static void clk_test_orphan_parent_enable_prepared(struct kunit *test)
+{
+	struct clk_orphan_parent_enable_ctx *ctx;
+	struct clk *orphan_clk;
+	int ret;
+
+	ctx = clk_orphan_parent_enable_register_orphan(test);
+	orphan_clk = clk_hw_get_clk_kunit(test, &ctx->orphan_hw, __func__);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, orphan_clk);
+	KUNIT_ASSERT_EQ(test, clk_prepare(orphan_clk), 0);
+	ret = kunit_add_action_or_reset(test, clk_unprepare_wrapper, orphan_clk);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	ret = clk_orphan_parent_enable_register_parent(ctx);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	KUNIT_EXPECT_PTR_EQ(test, clk_hw_get_parent(&ctx->orphan_hw),
+			    &ctx->parent_ctx.hw);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(orphan_clk), DUMMY_CLOCK_INIT_RATE);
+	KUNIT_EXPECT_TRUE(test, clk_hw_is_prepared(&ctx->parent_ctx.hw));
+	KUNIT_EXPECT_FALSE(test, clk_hw_is_enabled(&ctx->parent_ctx.hw));
+	KUNIT_EXPECT_EQ(test, ctx->parent_ctx.prepare_calls, 1);
+	KUNIT_EXPECT_EQ(test, ctx->parent_ctx.unprepare_calls, 0);
+	KUNIT_EXPECT_EQ(test, ctx->parent_ctx.enable_calls, 0);
+	KUNIT_EXPECT_EQ(test, ctx->parent_ctx.disable_calls, 0);
+
+	kunit_release_action(test, clk_unprepare_wrapper, orphan_clk);
+
+	KUNIT_EXPECT_FALSE(test, clk_hw_is_prepared(&ctx->parent_ctx.hw));
+	KUNIT_EXPECT_EQ(test, ctx->parent_ctx.unprepare_calls, 1);
+}
+
+/*
+ * Reparenting a prepared and enabled CLK_OPS_PARENT_ENABLE orphan
+ * migrates both prepare and enable counts to the parent.
+ */
+static void clk_test_orphan_parent_enable_prepared_enabled(struct kunit *test)
+{
+	struct clk_orphan_parent_enable_ctx *ctx;
+	struct clk *orphan_clk;
+	int ret;
+
+	ctx = clk_orphan_parent_enable_register_orphan(test);
+	orphan_clk = clk_hw_get_clk_kunit(test, &ctx->orphan_hw, __func__);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, orphan_clk);
+	KUNIT_ASSERT_EQ(test, clk_prepare_enable(orphan_clk), 0);
+	ret = kunit_add_action_or_reset(test, clk_disable_unprepare_wrapper,
+					orphan_clk);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	ret = clk_orphan_parent_enable_register_parent(ctx);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	KUNIT_EXPECT_PTR_EQ(test, clk_hw_get_parent(&ctx->orphan_hw),
+			    &ctx->parent_ctx.hw);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(orphan_clk), DUMMY_CLOCK_INIT_RATE);
+	KUNIT_EXPECT_TRUE(test, clk_hw_is_prepared(&ctx->parent_ctx.hw));
+	KUNIT_EXPECT_TRUE(test, clk_hw_is_enabled(&ctx->parent_ctx.hw));
+	KUNIT_EXPECT_EQ(test, ctx->parent_ctx.prepare_calls, 1);
+	KUNIT_EXPECT_EQ(test, ctx->parent_ctx.unprepare_calls, 0);
+	KUNIT_EXPECT_EQ(test, ctx->parent_ctx.enable_calls, 1);
+	KUNIT_EXPECT_EQ(test, ctx->parent_ctx.disable_calls, 0);
+
+	kunit_release_action(test, clk_disable_unprepare_wrapper, orphan_clk);
+
+	KUNIT_EXPECT_FALSE(test, clk_hw_is_enabled(&ctx->parent_ctx.hw));
+	KUNIT_EXPECT_FALSE(test, clk_hw_is_prepared(&ctx->parent_ctx.hw));
+	KUNIT_EXPECT_EQ(test, ctx->parent_ctx.disable_calls, 1);
+	KUNIT_EXPECT_EQ(test, ctx->parent_ctx.unprepare_calls, 1);
+}
+
+static struct kunit_case clk_orphan_parent_enable_test_cases[] = {
+	KUNIT_CASE(clk_test_orphan_parent_enable_unprepared),
+	KUNIT_CASE(clk_test_orphan_parent_enable_prepared),
+	KUNIT_CASE(clk_test_orphan_parent_enable_prepared_enabled),
+	{}
+};
+
+/*
+ * Test suite for CLK_OPS_PARENT_ENABLE orphan clocks whose parent registers
+ * after the child.
+ */
+static struct kunit_suite clk_orphan_parent_enable_test_suite = {
+	.name = "clk-orphan-parent-enable-test",
+	.test_cases = clk_orphan_parent_enable_test_cases,
+};
+
 /*
  * Test that clk_set_rate_range won't return an error for a valid range
  * and that it will make sure the rate of the clock is within the
@@ -3886,6 +4127,7 @@ kunit_test_suites(
 	&clk_multiple_parents_mux_test_suite,
 	&clk_mux_no_reparent_test_suite,
 	&clk_mux_notifier_test_suite,
+	&clk_orphan_parent_enable_test_suite,
 	&clk_orphan_transparent_multiple_parent_mux_test_suite,
 	&clk_orphan_transparent_single_parent_test_suite,
 	&clk_orphan_two_level_root_last_test_suite,

-- 
2.56.1


