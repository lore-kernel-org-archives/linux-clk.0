Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796915711;
	b=NJmjYxY/kfc+5mLJSQwTIVOFCJ2Jhe+P1owISeqWaKS7azv8mG5RbX+pYExgruddQLnr
	 yTT+qyXabZniuz6gsdySc5mEQzdDdyJM1o0Ek3RY1lkG9wnTLzTTNLiG78fRXIcy3htTx
	 2ug7IRCae+8LtfGBbKNPKKeu5lgKfZ7PKa3pha6VeD4aqVeQEOrCwAoRfOBtOpT88BBpM
	 TbcOW9F9J/mNUeWSp0WjoeBDv7ik/TV6MzEC2Ed/Qch7jg+BF7IbUl6bt5q5cgQxS0u4X
	 TGCAOx0pMRXW1VdxvE3rC/7jjUyN+phMKlcXd5jqAKY1whDwL/1NrkYhOrOxTEvuG9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915711;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sHGWEqzSuYinAdNIZOAuhGmFfciIRmNw0qTrEX4GB0E=;
	b=zT8dkB+7r0+2qfLiauCg6JT7FBt0kfxxyMXestM1+pm3tOpGuOs/YcRrMDYAOmUQ00kR
	 oXkqQRK/dF/7pt6MeNmxxHdDIf3IQrnbqeoIDTcIGOQpcROwNEzYZg3uDFkQ9v9vvCKFh
	 +6wIa3x3cH6z+L0FLQHeRWh6++/RvTuNfJxTYC4/Uo97GU2qJEsgBWjbplcYfl5oMjAft
	 VBAexTsBr5rqzcwmjqhLeIBgCpEBZHNdJeQBg2BqMeJ44GSJVtQPPIWLTrdxdRGEMpeiQ
	 IUwIuD5iA3RTJpDam/qNf6HX+2mXLUlBAXvfIqYtxB1m3J6FBpWvCBBoZ5dRrarOFZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hv1nwRhD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEDC7606A31A
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 15:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hv1nwRhD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796915711;
	b=WSKVroxco3t3ifhgAW6jnZGKmk2Sb7HHx+R//55/3eJUmThzq7catZGqfpCDlurQSjzN
	 jItMQsnaUdrIBtSTOWLCXngLmuDf3FCMIEH7YoXAEnuSrDNvlBjdbUnvU7gEAuLuLhM9s
	 7nqiuM3aDkR4WZ1WGHO5goF1//y9M8VqggK1QaBKg3tBdCIC2Uacqv54AzyV2GZVAeVSs
	 Ks+VoYEn3/LS/6uFCAHPiZ63MYcKAwn82EE9Qk97Xrpovs+XAyUrVJmokPxgrfjdzo+k6
	 pw8SaFYBuMI1NzYrMboeqfOITTLyuCpHqms09JwMrsllpWpjNmIe82r/r6lTxvucUGw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796915711;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sHGWEqzSuYinAdNIZOAuhGmFfciIRmNw0qTrEX4GB0E=;
	b=Eb+o/R3QaFU9ZYA+/pH9PJ1yZAiu+csNM++tMaavFa9CEM4huoJOZOxN46GmFSLZ49wu
	 7J4rgCIWxXfh/SVpc3WPdVtJHO1l6HH9f3GdVQxTHBa3K+Burq+E4kUIVmaHJhGDqysNG
	 wzDBCqumJ3a7mb1mB9KlWsCv74eWoQbU5xHc9WNBzOc5vvP+GdlvhZ5FbHqDxnHck6oBg
	 M4H7kDceMohR5KJDNZWqYEQMFAzfLAIhp8DfSVLlR0S8hTx/m5K4fDorWnn/X+8GlT++S
	 IAj0EafHl6c2ACMINWn09qCzJbh0T62RITx1Lo0DWpsLPJVxjdf9RW1lbEwo3RSiIXg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C88941F00A13;
	Thu, 10 Dec 2026 15:15:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915711;
	bh=sHGWEqzSuYinAdNIZOAuhGmFfciIRmNw0qTrEX4GB0E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Hv1nwRhDGWR9XzZKuy37pvlJtP519iswGRAdTAronrQjaJru1ZjSLh46ZWuPhKBhM
	 LMT9Vx2v/7BUFiWCujgWgXGCVQBgxsR2jQwl946CwCb+WgoBZWiEzQwS915YdD8+nX
	 8QCepDHB20RrXSTYqaONhI3TrFko1C21lTF/bLSQKncssejvhdeZG+p+20ygGIs2Lr
	 tUj/UdFqH+ygHlWo9hywjRvjx8xRX7EbeeSMFnL96ITFjJrrXNZ2SmmYlv35OHqQ4t
	 /7MKEybdaSf0wBmhCTFhQSHpK0TWygp6cFuOkj7i2gVazBbzw9avoFBkqW2hiezA+5
	 U9myDOYi+Veug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 549A85212D;
	Thu, 10 Dec 2026 15:15:10 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 16:14:58 +0100
Subject: [PATCH v3 2/2] clk: tests: Add orphan reparenting tests for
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
Message-Id: <20261210-clk-orphan-reparent-unprepared-v3-2-2dc7eb023221@gmail.com>
References: <20261210-clk-orphan-reparent-unprepared-v3-0-2dc7eb023221@gmail.com>
In-Reply-To: <20261210-clk-orphan-reparent-unprepared-v3-0-2dc7eb023221@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Brian Masney <masneyb@kernel.org>, linux-clk@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796915709; l=9645;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=fCU2B5r/oLxeVIKN53PF2jwyE6sh6Ph7AQJdUpYvKno=;
 b=B6GuLGdbqyDk/s6J+MYUT0kjy/WgL7SO1FStoHz/Cg6CpvBVxi0kTqZMirwHiKLmGah6ynHyD
 Va3R2/nA+SRBLpKFLbNiT2lnbrs2YJDO3E/xv7MHxCwWIlE88pfbSpc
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
- Prepared only: migrates prepare count, leaves the parent disabled, and
  balances on clk_unprepare().
- Prepared and enabled: migrates prepare and enable counts and balances
  on clk_disable_unprepare().

Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
 drivers/clk/clk_test.c | 240 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 240 insertions(+)

diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 0505ed357..93d0ad431 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -1443,6 +1443,245 @@ clk_orphan_two_level_root_last_test_suite = {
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
+
+/*
+ * Reparenting a prepared CLK_OPS_PARENT_ENABLE orphan migrates its
+ * prepare count while leaving the parent disabled.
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
+	KUNIT_EXPECT_EQ(test, ctx->parent_ctx.enable_calls, 1);
+	KUNIT_EXPECT_EQ(test, ctx->parent_ctx.disable_calls, 1);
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
+
+	ret = clk_orphan_parent_enable_register_parent(ctx);
+	if (ret) {
+		clk_disable_unprepare(orphan_clk);
+		KUNIT_ASSERT_EQ(test, ret, 0);
+	}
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
+	clk_disable_unprepare(orphan_clk);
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
@@ -3886,6 +4125,7 @@ kunit_test_suites(
 	&clk_multiple_parents_mux_test_suite,
 	&clk_mux_no_reparent_test_suite,
 	&clk_mux_notifier_test_suite,
+	&clk_orphan_parent_enable_test_suite,
 	&clk_orphan_transparent_multiple_parent_mux_test_suite,
 	&clk_orphan_transparent_single_parent_test_suite,
 	&clk_orphan_two_level_root_last_test_suite,

-- 
2.56.1


