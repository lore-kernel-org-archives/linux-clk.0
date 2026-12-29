Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798587641;
	b=AFZ6c9EVbZgvw+Q17RldEoiOi9K8zBiTT0kNFujMAzLjGFtvgRIo7mniHvgOrKOAIxcC
	 Na1IcoR2U6gc2sqsDNQwGh1qgIXPeXehvbjyJlDPwggHXRYNWIZmde2IBF6Nhq0TLnaEN
	 Dv2Nob7trbg/SJzALz4wb++Rju0OLc2AP65uzBAiTq+WUjl/NEiBDZFLQl76uYONhlRvt
	 V/Gfdzo/Vzb7iGUa1qpDgWA6RsbRrMH8eUEO+67QiA9OwNWPvSaABO7936uquVN8pm7xO
	 /O+BIWUNEl1FDIDzDb1zWRHAtesZ50gVv/wxXXnZ7+F/9MvX8Fr7g0QPvGnmDJ46OOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798587641;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=hDyxL7mJSjvZ3J+1yLhLzL8JXi5LSmfwn6Ujz6vaQs8=;
	b=RXsga2s1SK4r0JQmBFWBOz+vrF0aqArlkDSuQDkMIVN6DDT27NUhhFTjIhWfPUkcfNNI
	 Qa+9OVJdKp2NmVlcfqI5OSJdEWeqciA6Xmn/Gl4VrnTRgVVRzYUoZsnJiGMI0XdVrKAeY
	 wdgefdKGqUngje8TWgq+nWMKCqEQ42p/abBAOz9agntIREvQY0dtAfejHVknneMgnjkJU
	 DB3pXLDo2uTnZuM3rIE8b7wT6u3h0199gkToqNYwy116cPOO13Am2jYAiM2EJKCa4mceR
	 +0s4FJcmvSBtMkQJLybvhfFt7Zg2ByHofAIQONbECJGG2Vn4RpAMpoGFX2PhGFIWDOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bydra.dev;
	spf=pass smtp.mailfrom=bydra.dev;
	dkim=pass header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=QfsYaCW0;
	arc=none smtp.remote-ip=136.175.108.44
Received: from mail-108-mta44.mxroute.com (mail-108-mta44.mxroute.com [136.175.108.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94AAD606A335
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 23:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94AAD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bydra.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bydra.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=QfsYaCW0
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta44.mxroute.com (ZoneMTA) with ESMTPSA id 1a2c42d4a8d000b42b.005
 for <linux-clk@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 29 Dec 2026 23:40:32 +0000
X-Zone-Loop: c6f5e543bd68ef46ddaafc7bbf5252275dbe5f2e192e
Received: by filter007.mxroute.com (Postfix) id 4jzV7g3LhPzWZpJ;
	Tue, 29 Dec 2026 23:40:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bydra.dev;
	s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=hDyxL7mJSjvZ3J+1yLhLzL8JXi5LSmfwn6Ujz6vaQs8=; b=QfsYaC
	W0ShsuicrJ34c5dkV2HpuY/mnG/oYO3SCkB/0NZoQP3c43gRzJixNTiM+TRa/TprjnIGkrh87KZnz
	mKzLSp66W5nqHzjufX5YmZXKRiWRjZHLq656GE8YOerIy5qyw+0Xpb05UzMiFOSNt+RE7T6hIhEiV
	kcDz3WjlFqFBAIc0PW7314Z0AgvrriMd7ujUYTSQzqzsadvmjgpXDdiNl6M9EwEQ/pnQWe+P1QFZ1
	MnbGlO1pbNWtypGYcTKANIgYNFxnTTiUNEd2QH3XAxred7PsH6g+l5EeYCFmBzMdFSkr14Oxhg0nI
	qNeZ0Vk73U/tjnMx/sJgiH6vuqMw==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <oss@bydra.dev>)
	id 1xignt-0000000GRRR-3oNO;
	Wed, 30 Dec 2026 00:40:30 +0100
From: Dra <oss@bydra.dev>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: linux@roeck-us.net,
	linux-clk@vger.kernel.org
Subject: [PATCH 2/2] clk: tests: Add tests for critical clks that fail to enable
Date: Wed, 30 Dec 2026 10:40:05 +1100
Message-ID: <20261229234005.41505-3-oss@bydra.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261229234005.41505-1-oss@bydra.dev>
References: <20261229234005.41505-1-oss@bydra.dev>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authenticated-Id: oss@bydra.dev

Test that nothing stays behind when a clk with CLK_IS_CRITICAL can't be
registered because its enable callback fails:

 - Every .prepare() call is undone.
 - The parent is unprepared, unless another consumer still uses it.
 - The rate of the parent is no longer protected by CLK_SET_RATE_GATE.
 - The providers of the clk and of its parent can runtime suspend.

All five tests fail without commit "clk: Unprepare critical clks that fail
to enable".

Critical clks that do get registered aren't tested here. Nothing can drop
their references, so a test that unregisters one always warns about
unregistering a prepared clock.

The tests were written with Claude Code.

Signed-off-by: Dra <oss@bydra.dev>
---
 drivers/clk/clk_test.c | 183 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 183 insertions(+)

diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 0505ed357b20..f22f0114a714 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -7,12 +7,14 @@
 #include <linux/clk/clk-conf.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
 #include <linux/units.h>
 
 /* Needed for clk_hw_get_clk() */
 #include "clk.h"
 
 #include <kunit/clk.h>
+#include <kunit/device.h>
 #include <kunit/of.h>
 #include <kunit/platform_device.h>
 #include <kunit/test.h>
@@ -3876,9 +3878,190 @@ static struct kunit_suite clk_parse_clkspec_test_suite = {
 	.test_cases = clk_parse_clkspec_test_cases,
 };
 
+/**
+ * struct clk_critical_enable_fails_ctx - Context for critical clk failure tests
+ * @hw: critical clk that prepares but fails to enable
+ * @prepared: number of prepare calls on @hw that weren't undone
+ * @dev: provider of @hw
+ * @parent: clk that can be used as the parent of @hw
+ * @parent_dev: provider of @parent
+ */
+struct clk_critical_enable_fails_ctx {
+	struct clk_hw hw;
+	int prepared;
+	struct device *dev;
+	struct clk_dummy_context parent;
+	struct device *parent_dev;
+};
+
+static int clk_critical_enable_fails_prepare(struct clk_hw *hw)
+{
+	struct clk_critical_enable_fails_ctx *ctx =
+		container_of(hw, struct clk_critical_enable_fails_ctx, hw);
+
+	ctx->prepared++;
+	return 0;
+}
+
+static void clk_critical_enable_fails_unprepare(struct clk_hw *hw)
+{
+	struct clk_critical_enable_fails_ctx *ctx =
+		container_of(hw, struct clk_critical_enable_fails_ctx, hw);
+
+	ctx->prepared--;
+}
+
+static int clk_critical_enable_fails_enable(struct clk_hw *hw)
+{
+	return -EIO;
+}
+
+static const struct clk_ops clk_critical_enable_fails_ops = {
+	.prepare = clk_critical_enable_fails_prepare,
+	.unprepare = clk_critical_enable_fails_unprepare,
+	.enable = clk_critical_enable_fails_enable,
+};
+
+/* Fail to register the clk three times, because leaked references add up */
+static void clk_critical_enable_fails_register(struct kunit *test,
+					       const struct clk_hw *parent,
+					       unsigned long flags)
+{
+	struct clk_critical_enable_fails_ctx *ctx = test->priv;
+	const struct clk_init_data init = {
+		.name = "critical-test-clk",
+		.ops = &clk_critical_enable_fails_ops,
+		.parent_hws = &parent,
+		.num_parents = parent ? 1 : 0,
+		.flags = CLK_IS_CRITICAL | flags,
+	};
+	int i;
+
+	for (i = 0; i < 3; i++) {
+		ctx->hw.init = &init;
+		KUNIT_ASSERT_EQ_MSG(test,
+				    clk_hw_register_kunit(test, ctx->dev, &ctx->hw),
+				    -EIO, "attempt %d", i);
+	}
+}
+
+/* Test that every prepare is undone */
+static void clk_critical_enable_fails_unprepares_clk(struct kunit *test)
+{
+	struct clk_critical_enable_fails_ctx *ctx = test->priv;
+
+	clk_critical_enable_fails_register(test, NULL, 0);
+
+	KUNIT_EXPECT_EQ(test, ctx->prepared, 0);
+}
+
+/* Test that a parent without other consumers is unprepared */
+static void clk_critical_enable_fails_unprepares_parent(struct kunit *test)
+{
+	struct clk_critical_enable_fails_ctx *ctx = test->priv;
+
+	clk_critical_enable_fails_register(test, &ctx->parent.hw, 0);
+
+	KUNIT_EXPECT_FALSE(test, clk_hw_is_prepared(&ctx->parent.hw));
+}
+
+/* Test that a parent stays on until its other consumer is done with it */
+static void clk_critical_enable_fails_keeps_used_parent(struct kunit *test)
+{
+	struct clk_critical_enable_fails_ctx *ctx = test->priv;
+	struct clk *user;
+
+	user = clk_hw_get_clk_kunit(test, &ctx->parent.hw, "user");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, user);
+	KUNIT_ASSERT_EQ(test, clk_prepare_enable(user), 0);
+
+	clk_critical_enable_fails_register(test, &ctx->parent.hw, 0);
+
+	KUNIT_EXPECT_TRUE(test, clk_hw_is_prepared(&ctx->parent.hw));
+	KUNIT_EXPECT_TRUE(test, clk_hw_is_enabled(&ctx->parent.hw));
+
+	clk_disable_unprepare(user);
+
+	KUNIT_EXPECT_FALSE(test, clk_hw_is_enabled(&ctx->parent.hw));
+	KUNIT_EXPECT_FALSE(test, clk_hw_is_prepared(&ctx->parent.hw));
+}
+
+/* Test that a parent rate that CLK_SET_RATE_GATE protected can change again */
+static void clk_critical_enable_fails_unprotects_parent_rate(struct kunit *test)
+{
+	struct clk_critical_enable_fails_ctx *ctx = test->priv;
+	struct clk *user;
+
+	clk_critical_enable_fails_register(test, &ctx->parent.hw, CLK_SET_RATE_GATE);
+
+	user = clk_hw_get_clk_kunit(test, &ctx->parent.hw, "user");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, user);
+	KUNIT_EXPECT_EQ(test, clk_set_rate(user, DUMMY_CLOCK_RATE_1), 0);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(user), DUMMY_CLOCK_RATE_1);
+}
+
+/* Test that the providers of the clk and of its parent can runtime suspend */
+static void clk_critical_enable_fails_suspends_providers(struct kunit *test)
+{
+	struct clk_critical_enable_fails_ctx *ctx = test->priv;
+
+	if (!IS_ENABLED(CONFIG_PM))
+		kunit_skip(test, "requires CONFIG_PM");
+
+	clk_critical_enable_fails_register(test, &ctx->parent.hw, 0);
+
+	KUNIT_EXPECT_TRUE(test, pm_runtime_suspended(ctx->dev));
+	KUNIT_EXPECT_TRUE(test, pm_runtime_suspended(ctx->parent_dev));
+}
+
+static struct kunit_case clk_critical_enable_fails_test_cases[] = {
+	KUNIT_CASE(clk_critical_enable_fails_unprepares_clk),
+	KUNIT_CASE(clk_critical_enable_fails_unprepares_parent),
+	KUNIT_CASE(clk_critical_enable_fails_keeps_used_parent),
+	KUNIT_CASE(clk_critical_enable_fails_unprotects_parent_rate),
+	KUNIT_CASE(clk_critical_enable_fails_suspends_providers),
+	{}
+};
+
+static int clk_critical_enable_fails_test_init(struct kunit *test)
+{
+	struct clk_critical_enable_fails_ctx *ctx;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+	test->priv = ctx;
+
+	ctx->dev = kunit_device_register(test, "critical-test-dev");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, ctx->dev);
+
+	ctx->parent_dev = kunit_device_register(test, "critical-test-parent-dev");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, ctx->parent_dev);
+
+	/* Only clks that are registered after this use runtime PM */
+	KUNIT_ASSERT_EQ(test, devm_pm_runtime_enable(ctx->dev), 0);
+	KUNIT_ASSERT_EQ(test, devm_pm_runtime_enable(ctx->parent_dev), 0);
+
+	ctx->parent.rate = DUMMY_CLOCK_INIT_RATE;
+	ctx->parent.hw.init = CLK_HW_INIT_NO_PARENT("critical-test-parent",
+						    &clk_dummy_rate_ops, 0);
+
+	return clk_hw_register_kunit(test, ctx->parent_dev, &ctx->parent.hw);
+}
+
+/*
+ * Test suite to verify that nothing stays prepared, active or protected when a
+ * CLK_IS_CRITICAL clk can't be registered because it fails to enable.
+ */
+static struct kunit_suite clk_critical_enable_fails_test_suite = {
+	.name = "clk_critical_enable_fails",
+	.init = clk_critical_enable_fails_test_init,
+	.test_cases = clk_critical_enable_fails_test_cases,
+};
+
 kunit_test_suites(
 	&clk_assigned_rates_suite,
 	&clk_assigned_sscs_suite,
+	&clk_critical_enable_fails_test_suite,
 	&clk_hw_get_dev_of_node_test_suite,
 	&clk_parse_clkspec_test_suite,
 	&clk_leaf_mux_set_rate_parent_test_suite,
