Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506125;
	b=mEny5o9+zvujb8FOa64BKR6Mt5mWK2xtln/+VrLBxNDdZ8qxMAoeML02Qm0REVgIgu5H
	 eefCZ37tn+cx2jU/B3gLwdjjvUdAt4inbej232TXe3GRxzDuhrdITwjwXaAUaWDvIF1r6
	 19X6Q9VXWaIhGJQciMcvpKBj0ZYX5wIHvLec1/tY1ctOgiTtKwhRpgfaa2Eh5ktUhivLq
	 /VwwvzECSGbirMnSnktbutgWARv/JLJVHAAD5jSCAFsTiMNEoqJ9wKE0NJ12RVuPLFoNr
	 PqfClxc/lcHtTka54tpFuqwDjLHocYrwIBu+Y9F5qkgGO26NRwpASItxQtsjQNnSyrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=hmH/IQcMc2TLo65Pl6it0zOa0zZzS1L9b7InqXWr/Ys=;
	b=N/cE3KTHaXT0A+2/WT6b0Xwmg5+Yoahmbv8pDvvPsU3+zWRx/+ZxLbsK2nvyKUWQsyC5
	 X7TiqJ8VRQZHKHADdX7rK41IwtbWpy0bjIKGsnFXCKnIMvZ92peVkmadR2QlGsnPe7dqW
	 F3PeF1FmEhH8iLsJAtJj/yjXysbYkYgdgwhh6WhiExf+RtPWh3nCH/FnVL1Jo7EST8N2Q
	 7W+Wdx6vZ9PfvepEpynY/B30eUv9Vs1bRphx+qZfV/Y0983P854Nuw1eLhqr8aRRzGJMW
	 tZcXR2INP6fQSOKFBgj+dNiFwrvWjWLwrLniSp4ANSJZM4YempdlDlV1OA60P827IDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kP5fb3pk;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 273FF60A2614
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 273FF60A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kP5fb3pk
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-6df5e315bd1so6961906eaf.2
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 17:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506124; x=1799110924; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hmH/IQcMc2TLo65Pl6it0zOa0zZzS1L9b7InqXWr/Ys=;
        b=kP5fb3pkBclbuw2zFnJfdhe6ceRklN/BffXKcxH1+5IjsnMVTa6TdJ2Hc7Hz2hxnPC
         APFcBSXBSCodPH+xp9mT/EqDbz4Taln1wqIFtkb+SUeeUSu4/Ja2ZTccWUss5a988rkx
         hABJj4XSNHM9vh0uYYr8ZpAKsoZfkVcTKkkJk3xplmifHK6D/JbiZwtNFVaaWNwf7EmU
         BcHuxv/3KmidlOII6+lVwN2jVHKwrzNI6H82QHnWK33PQsh8nXlVaSMsN2xU+8uSpM3N
         VyZxwg4aqs5AWULOTsmb6s8Na8P+5yiAmeYEEGQ+drDDWr4gC6oh5Q9LbCZju8ZZqSnB
         8wIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506124; x=1799110924;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hmH/IQcMc2TLo65Pl6it0zOa0zZzS1L9b7InqXWr/Ys=;
        b=SlmCx/xuWn/fB3gkbQ7Qo+1DU+jbRpUfntC8AjHXdnddCuqgBbTKqz5O0f5w9IT/Ii
         bO7z+hzOSefHZ+8I6f7tsofKoMpQwb14m8Dfr/V+j3WCBhZYqs8GBfPxCwrZ6PuGDyff
         AZfN1VmYmLnJ2hpI08ZJIUTvVNlJL3GfNleHpd6KMJmcgjkBTPFJhnslX0moAD2gEdj3
         XnZbdBW1P+j4xZPk7oogTUg6Sp+hOFsvijUaHD7y5D5bwavVeUkbq/C3UyR8zc45dOja
         izXYIacwGEmKMClwLklM5II/Y5bXPCl3C4fmva+vUdCpXd7mmsbpyF2zMY1cmKfvpFoj
         u+BA==
X-Gm-Message-State: AB4q+uF5Cu60Q9gtY4PYd/uu0jjhuzLUXxCk9s9IRP9O8iwcSap3YWuk
	6PWynxsm9tt8H2iZbVnt8Nc9fQbSMFi0rv+i0iwtNCpR+HqxJ1C+Mmfm
X-Gm-Gg: AZFdTZdgt9HE9XobNrq4uFGl5DyL9hVL3039BoZ8p46QeyWzzjO5LjcnWsqxLfGHUh6
	z0o/5yKhozyBFx8SSPQ+3zgdEgk+FmtPfImO5Sv0wzWkdwdn1ZP3LdJTRgqb6AaHayvlQ5vI5hZ
	3NXVA2IUKO1ghaQLHYqOIXv3Xjsxw73n1CnhXz4a1EIeQQSlHJrBWe5GX5z2BqsehokPZppxuQk
	rngGg2EdaVefrh1rPWSM7NfZWQKHDs8gk5nTWTxIlQzL9NyK4aVQmiJ3L4AtUqz6PlwA5f0FqbC
	nA66fpM61Myd70nMXhRh/6h+qUa7+EXgkhqB4TF+CjbCx9a+MD9oP3Y3FWXYl76yl9jdn7oOoBA
	NuLHP3+VjmYalE5s8g8ipg7proNvB6M+Q+Et7MqZSpXqrcbJ8bVgIA/FlAvsy+77hlP4+4iJH8t
	emlPDIe0oORoH+BKhIlg44S0s3ophOl2dbwu73HAb/0MtBiz0UX7J7k9xK1SmmK24DZX4lf3xaD
	z4tzGJbOOYSMtcTqbFUsKOkA0Q4+nYWI39gnQtU9aDWRD3fcUI2GEaisNxNEw5GYumdjhDhpNSV
	nj8VvOptUMAipPiEjRyaki52jNVF+ee0ppI1GQx0xb7lVJ7LaoKHyWF5K/o/YnKTAnJh/PH1Emo
	gIbnjIR+6vHUSRg++UBjgg46s9VhBV7zeg1eC9bPSOouCvAyuRiDE0sogsrwpc8UUVwGf8eybdT
	c2oTR+8og6+hj6l+ncLjfrzU42eIjDTuCwm7eKZT1XxHzAm8Tsjwolq05bMccqr3skubM0L0ZYs
	z1kVRpLS66TYGPdZ9hsuWi79Q==
X-Received: by 2002:a05:6820:1614:b0:756:4092:bbfe with SMTP id 006d021491bc7-7564092bd41mr2169215eaf.35.1798506123763;
        Mon, 28 Dec 2026 17:02:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.02.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:02:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:32 -0700
Subject: [PATCH v6 25/25] clk: tests: Check rate change completion and
 runtime PM errors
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-25-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

Move a veto between two notifiers on the same handle for parent and
rate changes. Check that only the notifier that prepared rolls back
and that a completion error does not block its peer. Have the parent
accept a rate request but keep its old rate. The mux must get ABORT
and prepare again on a successful retry.

Quadruple the mux input while a child divides by four in PRE. Check
that the divider stays in place and the cached rate matches the
simulated hardware. A second consumer must see the proposed increase
in PRE and complete that change at the original output rate in POST.

Make a divide-by-two clock unavailable while proposing its old output
as its new input. Check that rate and parent changes unwind earlier
preparations without notifying the divider or changing the parent.
Retry both with the provider available and verify the reported rates.
An unmonitored, idle divider must not block either change. Removing
its parent must also detach an unavailable, monitored subtree. Exercise
unprepared, prepared and enabled children, parent-enable and parent-gate
flags, rate gating and exclusive users. Check that the old provider's
disable and unprepare operations run before termination, its runtime-PM
reference drops, and the orphan keeps its own prepare and enable state.

Fail a nested rate request and a nested reparent during an enclosing
PRE. Check that the outer change keeps its proposal and does not
apply the failed reparent. A failed recursive parent calculation must
not invoke descendant recalculation, on either recursive path. Change
a larger subtree twice to exercise growth and reuse of the saved plan.

Put a notified divider behind two runtime-PM-backed pass-through
clocks. Make the lower provider unable to resume after the upper one
has acquired a reference. The rate request must return -EACCES before
the parent changes, ABORT must restore the divider, and the upper
provider must suspend again. Re-enable the lower one and check that a
retry completes without a stale preparation or a leaked reference.

Refresh the mux rate from the parent callback before the outer rate
change reaches it. The mux must receive its outer POST, not an ABORT.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/clk/clk_test.c | 750 ++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 749 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 0e6fea042f15..ca5eb8a404a5 100644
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
@@ -30,6 +32,7 @@ struct clk_dummy_context {
 	struct clk_hw hw;
 	unsigned long rate;
 	struct clk_spread_spectrum sscs;
+	bool ignore_set_rate;
 };
 
 static unsigned long clk_dummy_recalc_rate(struct clk_hw *hw,
@@ -81,7 +84,8 @@ static int clk_dummy_set_rate(struct clk_hw *hw,
 	struct clk_dummy_context *ctx =
 		container_of(hw, struct clk_dummy_context, hw);
 
-	ctx->rate = rate;
+	if (!ctx->ignore_set_rate)
+		ctx->rate = rate;
 	return 0;
 }
 
@@ -2372,6 +2376,7 @@ struct clk_mux_notifier {
 	unsigned int commits;
 	unsigned int rollbacks;
 	bool veto;
+	bool stop_completion;
 };
 
 struct clk_mux_notifier_ctx {
@@ -2379,6 +2384,7 @@ struct clk_mux_notifier_ctx {
 	struct clk *clk;
 	struct clk *new_parent;
 	struct clk_mux_notifier notifier;
+	struct notifier_block parent_nb;
 };
 
 static void clk_mux_notifier_record(struct clk_mux_notifier_rate_change *change,
@@ -2414,6 +2420,9 @@ static int clk_mux_notifier_callback(struct notifier_block *nb,
 		break;
 	}
 
+	if (n->stop_completion && action != PRE_RATE_CHANGE)
+		return NOTIFY_BAD;
+
 	return NOTIFY_OK;
 }
 
@@ -2515,6 +2524,94 @@ static void clk_mux_notifier_expect_vetoed(struct kunit *test, int ret, unsigned
 	KUNIT_EXPECT_EQ(test, ctx->mux_ctx.current_parent, 0);
 }
 
+/*
+ * Move the veto between two notifiers on the same clock. ABORT always
+ * starts at the head, but only a notifier which prepared may roll back.
+ */
+static void clk_mux_notifier_peer_veto_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_mux_notifier peer = {
+		.nb.notifier_call = clk_mux_notifier_callback,
+		.test = test,
+		.clk = ctx->clk,
+	};
+	struct clk *parent;
+	int ret;
+
+	parent = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[0].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+
+	/* Equal priorities put the new notifier after the fixture's. */
+	ret = clk_notifier_register(ctx->clk, &peer.nb);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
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
 struct clk_mux_notifier_child_ctx {
 	struct clk_hw hw;
 	struct clk *clk;
@@ -2643,6 +2740,605 @@ static void clk_mux_notifier_set_parent_abort_child_test(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, clk_get_rate(child->clk), DUMMY_CLOCK_RATE_2);
 }
 
+/*
+ * PRE divides by four, exactly compensating for the faster input. A
+ * second consumer must see the resulting rate, not the proposed one.
+ */
+static void clk_mux_notifier_compensated_rate_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_mux_notifier peer = {
+		.nb.notifier_call = clk_mux_notifier_callback,
+		.test = test,
+	};
+	struct clk_mux_notifier_child_ctx *child;
+	unsigned long rate = 4 * DUMMY_CLOCK_RATE_1;
+	struct clk *parent;
+	int ret;
+
+	parent = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[0].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	child = clk_mux_notifier_create_child(test, &ctx->mux_ctx.hw);
+	peer.clk = clk_hw_get_clk_kunit(test, &child->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, peer.clk);
+	KUNIT_ASSERT_EQ(test, clk_notifier_register(child->clk, &child->nb), 0);
+	ret = clk_notifier_register(peer.clk, &peer.nb);
+	if (!ret) {
+		ret = clk_set_rate(parent, rate);
+		clk_notifier_unregister(peer.clk, &peer.nb);
+	}
+	clk_notifier_unregister(child->clk, &child->nb);
+
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(ctx->clk), rate);
+	KUNIT_EXPECT_EQ(test, child->pre_rate_change.count, 1);
+	KUNIT_EXPECT_EQ(test, child->pre_rate_change.old_rate, DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, child->pre_rate_change.new_rate, rate);
+	KUNIT_EXPECT_EQ(test, child->post_rate_change.count, 1);
+	KUNIT_EXPECT_EQ(test, child->post_rate_change.old_rate, DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, child->post_rate_change.new_rate, DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, child->abort_rate_change.count, 0);
+	KUNIT_EXPECT_EQ(test, child->div, 4);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(child->clk), rate / child->div);
+	KUNIT_EXPECT_EQ(test, peer.pre.count, 1);
+	KUNIT_EXPECT_EQ(test, peer.pre.new_rate, rate);
+	KUNIT_EXPECT_EQ(test, peer.post.count, 1);
+	KUNIT_EXPECT_EQ(test, peer.post.new_rate, DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, peer.commits, 1);
+	KUNIT_EXPECT_EQ(test, peer.abort.count, 0);
+}
+
+/* Guessing the input rate for a suspended divider can hide a rate change. */
+static void clk_mux_notifier_recalc_failure_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_mux_notifier n = {
+		.nb.notifier_call = clk_mux_notifier_callback,
+		.test = test,
+	};
+	struct clk_fixed_factor *div;
+	struct clk *parent;
+	struct device *dev;
+	int ret;
+
+	if (!IS_ENABLED(CONFIG_PM)) {
+		kunit_skip(test, "requires runtime PM");
+		return;
+	}
+
+	parent = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[0].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	dev = kunit_device_register(test, "clk-notifier-divider-pm");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, dev);
+	KUNIT_ASSERT_EQ(test, devm_pm_runtime_enable(dev), 0);
+	div = kunit_kzalloc(test, sizeof(*div), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, div);
+	div->mult = 1;
+	div->div = 2;
+	div->hw.init = CLK_HW_INIT_HW("test-mux-divider", &ctx->mux_ctx.hw,
+				       &clk_fixed_factor_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, dev, &div->hw), 0);
+	n.clk = clk_hw_get_clk_kunit(test, &div->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, n.clk);
+	KUNIT_ASSERT_EQ(test, clk_get_rate(n.clk), DUMMY_CLOCK_RATE_1 / 2);
+	KUNIT_ASSERT_TRUE(test, pm_runtime_suspended(dev));
+	KUNIT_ASSERT_EQ(test, clk_notifier_register(n.clk, &n.nb), 0);
+
+	/* The proposed input equals the divider's old output. */
+	pm_runtime_disable(dev);
+	ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_1 / 2);
+	KUNIT_EXPECT_EQ(test, ret, -EACCES);
+	KUNIT_EXPECT_EQ(test, ctx->mux_ctx.parents_ctx[0].rate, DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.pre.count, 1);
+	KUNIT_EXPECT_EQ(test, n.pre.count, 0);
+
+	/* During reparenting the mux has already received PRE. */
+	ret = clk_set_parent(ctx->clk, ctx->new_parent);
+	pm_runtime_enable(dev);
+	KUNIT_EXPECT_EQ(test, ret, -EACCES);
+	KUNIT_EXPECT_EQ(test, ctx->mux_ctx.current_parent, 0);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.rollbacks, 2);
+	KUNIT_EXPECT_EQ(test, n.pre.count, 0);
+	KUNIT_EXPECT_EQ(test, n.post.count, 0);
+	KUNIT_EXPECT_EQ(test, n.abort.count, 0);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(n.clk), DUMMY_CLOCK_RATE_1 / 2);
+
+	ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_1 / 2);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, n.pre.count, 1);
+	KUNIT_EXPECT_EQ(test, n.pre.new_rate, DUMMY_CLOCK_RATE_1 / 4);
+	KUNIT_EXPECT_EQ(test, n.commits, 1);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(n.clk), DUMMY_CLOCK_RATE_1 / 4);
+
+	ret = clk_set_parent(ctx->clk, ctx->new_parent);
+	clk_notifier_unregister(n.clk, &n.nb);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, n.pre.count, 2);
+	KUNIT_EXPECT_EQ(test, n.pre.new_rate, DUMMY_CLOCK_RATE_2 / 2);
+	KUNIT_EXPECT_EQ(test, n.commits, 2);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(n.clk), DUMMY_CLOCK_RATE_2 / 2);
+	KUNIT_EXPECT_TRUE(test, pm_runtime_suspended(dev));
+}
+
+/* An idle, unmonitored subtree must not prevent changing a shared input. */
+static void clk_mux_notifier_idle_pm_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_fixed_factor *div;
+	struct device *dev;
+	struct clk *parent;
+	int rate_ret, parent_ret;
+
+	if (!IS_ENABLED(CONFIG_PM)) {
+		kunit_skip(test, "requires runtime PM");
+		return;
+	}
+
+	dev = kunit_device_register(test, "clk-idle-divider-pm");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, dev);
+	KUNIT_ASSERT_EQ(test, devm_pm_runtime_enable(dev), 0);
+	div = kunit_kzalloc(test, sizeof(*div), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, div);
+	div->mult = 1;
+	div->div = 2;
+	div->hw.init = CLK_HW_INIT_HW("test-idle-divider", &ctx->mux_ctx.hw,
+				       &clk_fixed_factor_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, dev, &div->hw), 0);
+	parent = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[0].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+
+	pm_runtime_disable(dev);
+	rate_ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_1 / 2);
+	parent_ret = clk_set_parent(ctx->clk, ctx->new_parent);
+	pm_runtime_enable(dev);
+	KUNIT_EXPECT_EQ(test, rate_ret, 0);
+	KUNIT_EXPECT_EQ(test, parent_ret, 0);
+	KUNIT_EXPECT_EQ(test, ctx->mux_ctx.current_parent, 1);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.commits, 2);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.rollbacks, 0);
+}
+
+static void clk_test_unregister_hw(void *data)
+{
+	clk_hw_unregister(data);
+}
+
+struct clk_unregister_parent {
+	struct clk_dummy_context clock;
+	struct kunit *test;
+	unsigned int prepares;
+	unsigned int enables;
+	bool terminated;
+};
+
+static int clk_unregister_parent_prepare(struct clk_hw *hw)
+{
+	struct clk_unregister_parent *parent = container_of(hw, typeof(*parent), clock.hw);
+
+	KUNIT_EXPECT_FALSE(parent->test, parent->terminated);
+	parent->prepares++;
+	return 0;
+}
+
+static void clk_unregister_parent_unprepare(struct clk_hw *hw)
+{
+	struct clk_unregister_parent *parent = container_of(hw, typeof(*parent), clock.hw);
+
+	KUNIT_EXPECT_FALSE(parent->test, parent->terminated);
+	parent->prepares--;
+}
+
+static int clk_unregister_parent_enable(struct clk_hw *hw)
+{
+	struct clk_unregister_parent *parent = container_of(hw, typeof(*parent), clock.hw);
+
+	KUNIT_EXPECT_FALSE(parent->test, parent->terminated);
+	parent->enables++;
+	return 0;
+}
+
+static void clk_unregister_parent_disable(struct clk_hw *hw)
+{
+	struct clk_unregister_parent *parent = container_of(hw, typeof(*parent), clock.hw);
+
+	KUNIT_EXPECT_FALSE(parent->test, parent->terminated);
+	parent->enables--;
+}
+
+static void clk_unregister_parent_terminate(struct clk_hw *hw)
+{
+	struct clk_unregister_parent *parent = container_of(hw, typeof(*parent), clock.hw);
+
+	KUNIT_EXPECT_EQ(parent->test, parent->prepares, 0);
+	KUNIT_EXPECT_EQ(parent->test, parent->enables, 0);
+	parent->terminated = true;
+}
+
+static const struct clk_ops clk_unregister_parent_ops = {
+	.recalc_rate = clk_dummy_recalc_rate,
+	.prepare = clk_unregister_parent_prepare,
+	.unprepare = clk_unregister_parent_unprepare,
+	.enable = clk_unregister_parent_enable,
+	.disable = clk_unregister_parent_disable,
+	.terminate = clk_unregister_parent_terminate,
+};
+
+static const struct clk_unregister_test_param {
+	const char *desc;
+	unsigned long flags;
+	bool prepared;
+	bool enabled;
+	bool exclusive;
+} clk_unregister_test_params[] = {
+	{ .desc = "idle" },
+	{ .desc = "prepared", .prepared = true },
+	{ .desc = "enabled", .prepared = true, .enabled = true },
+	{ .desc = "prepared parent enable", .flags = CLK_OPS_PARENT_ENABLE, .prepared = true },
+	{ .desc = "enabled parent enable", .flags = CLK_OPS_PARENT_ENABLE,
+	  .prepared = true, .enabled = true },
+	{ .desc = "parent gated", .flags = CLK_SET_PARENT_GATE, .prepared = true },
+	{ .desc = "rate gated", .flags = CLK_SET_RATE_GATE, .prepared = true, .enabled = true },
+	{ .desc = "exclusive", .prepared = true, .enabled = true, .exclusive = true },
+};
+KUNIT_ARRAY_PARAM_DESC(clk_unregister, clk_unregister_test_params, desc)
+
+/* A failed detach must release the old parent's inherited references. */
+static void clk_mux_notifier_unregister_pm_test(struct kunit *test)
+{
+	const struct clk_unregister_test_param *param = test->param_value;
+	struct clk_unregister_parent *provider;
+	struct clk_dummy_context *parent;
+	struct clk_fixed_factor *div;
+	struct clk_hw *gate;
+	struct clk_mux_notifier n = {
+		.nb.notifier_call = clk_mux_notifier_callback,
+		.test = test,
+	};
+	struct device *dev, *parent_dev;
+	struct clk *clk, *gate_clk, *parent_clk;
+
+	if (!IS_ENABLED(CONFIG_PM)) {
+		kunit_skip(test, "requires runtime PM");
+		return;
+	}
+	provider = kunit_kzalloc(test, sizeof(*provider), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, provider);
+	provider->test = test;
+	parent = &provider->clock;
+	parent_dev = kunit_device_register(test, "clk-removed-parent-pm");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent_dev);
+	KUNIT_ASSERT_EQ(test, devm_pm_runtime_enable(parent_dev), 0);
+	parent->rate = DUMMY_CLOCK_RATE_1;
+	parent->hw.init = CLK_HW_INIT_NO_PARENT("test-removed-parent",
+					    &clk_unregister_parent_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register(parent_dev, &parent->hw), 0);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, clk_test_unregister_hw,
+						      &parent->hw), 0);
+	parent_clk = clk_hw_get_clk_kunit(test, &parent->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent_clk);
+	gate = kunit_kzalloc(test, sizeof(*gate), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, gate);
+	gate->init = CLK_HW_INIT_HW("test-removed-gate", &parent->hw, &empty_clk_ops, param->flags);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, gate), 0);
+	gate_clk = clk_hw_get_clk_kunit(test, gate, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, gate_clk);
+
+	dev = kunit_device_register(test, "clk-removed-divider-pm");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, dev);
+	KUNIT_ASSERT_EQ(test, devm_pm_runtime_enable(dev), 0);
+	div = kunit_kzalloc(test, sizeof(*div), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, div);
+	div->mult = 1;
+	div->div = 2;
+	div->hw.init = CLK_HW_INIT_HW("test-removed-divider", gate,
+				       &clk_fixed_factor_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, dev, &div->hw), 0);
+	clk = clk_hw_get_clk_kunit(test, &div->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+	n.clk = clk;
+	KUNIT_ASSERT_EQ(test, clk_notifier_register(clk, &n.nb), 0);
+
+	if (param->prepared)
+		KUNIT_EXPECT_EQ(test, clk_prepare(gate_clk), 0);
+	if (param->enabled)
+		KUNIT_EXPECT_EQ(test, clk_enable(gate_clk), 0);
+	if (param->exclusive)
+		KUNIT_EXPECT_EQ(test, clk_rate_exclusive_get(gate_clk), 0);
+	KUNIT_EXPECT_EQ(test, clk_hw_is_prepared(&parent->hw), param->prepared);
+	KUNIT_EXPECT_EQ(test, clk_hw_is_enabled(&parent->hw), param->enabled);
+
+	pm_runtime_disable(dev);
+	kunit_remove_action(test, clk_test_unregister_hw, &parent->hw);
+	clk_hw_unregister(&parent->hw);
+	pm_runtime_enable(dev);
+	KUNIT_EXPECT_NULL(test, clk_hw_get_parent(gate));
+	KUNIT_EXPECT_EQ(test, n.pre.count, 0);
+	KUNIT_EXPECT_EQ(test, n.post.count, 1);
+	KUNIT_EXPECT_EQ(test, n.guard.cookie, 0);
+	KUNIT_EXPECT_FALSE(test, clk_hw_is_prepared(&parent->hw));
+	KUNIT_EXPECT_FALSE(test, clk_hw_is_enabled(&parent->hw));
+	KUNIT_EXPECT_TRUE(test, provider->terminated);
+	KUNIT_EXPECT_EQ(test, atomic_read(&parent_dev->power.usage_count), 0);
+	KUNIT_EXPECT_TRUE(test, pm_runtime_suspended(parent_dev));
+	KUNIT_EXPECT_EQ(test, clk_hw_is_prepared(gate), param->prepared);
+	KUNIT_EXPECT_EQ(test, clk_hw_is_enabled(gate), param->enabled);
+	if (param->exclusive)
+		clk_rate_exclusive_put(gate_clk);
+	if (param->enabled)
+		clk_disable(gate_clk);
+	if (param->prepared)
+		clk_unprepare(gate_clk);
+	clk_notifier_unregister(clk, &n.nb);
+}
+
+struct clk_nested_rate_test_ctx {
+	struct notifier_block nb;
+	struct device *dev;
+	struct clk *clk;
+	unsigned long rate;
+	int ret;
+	bool active;
+};
+
+static int clk_nested_rate_test_callback(struct notifier_block *nb,
+					 unsigned long action, void *data)
+{
+	struct clk_nested_rate_test_ctx *ctx = container_of(nb, typeof(*ctx), nb);
+
+	if (action != PRE_RATE_CHANGE || ctx->active)
+		return NOTIFY_OK;
+	ctx->active = true;
+	pm_runtime_disable(ctx->dev);
+	ctx->ret = clk_set_rate(ctx->clk, ctx->rate);
+	pm_runtime_enable(ctx->dev);
+	ctx->active = false;
+	return NOTIFY_OK;
+}
+
+static int clk_nested_mux_determine_rate(struct clk_hw *hw, struct clk_rate_request *req)
+{
+	req->best_parent_hw = clk_hw_get_parent_by_index(hw, 1);
+	req->best_parent_rate = clk_hw_get_rate(req->best_parent_hw);
+	req->rate = req->best_parent_rate;
+	return 0;
+}
+
+static const struct clk_ops clk_nested_mux_ops = {
+	.get_parent = clk_multiple_parents_mux_get_parent,
+	.set_parent = clk_multiple_parents_mux_set_parent,
+	.determine_rate = clk_nested_mux_determine_rate,
+};
+
+static void clk_mux_notifier_nested_rate_check(struct kunit *test, bool overlap)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_nested_rate_test_ctx nested = {
+		.nb.notifier_call = clk_nested_rate_test_callback,
+		.rate = DUMMY_CLOCK_RATE_1 / 2,
+	};
+	static const char * const parents[] = { "parent-1", "test-mux" };
+	struct clk_multiple_parent_ctx *mux;
+	struct clk_fixed_factor *div;
+	struct clk_mux_notifier n = {
+		.nb.notifier_call = clk_mux_notifier_callback,
+		.test = test,
+	};
+	struct clk *parent;
+	struct clk_hw *div_parent;
+	int ret;
+
+	if (!IS_ENABLED(CONFIG_PM)) {
+		kunit_skip(test, "requires runtime PM");
+		return;
+	}
+	parent = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[0].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	mux = kunit_kzalloc(test, sizeof(*mux), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, mux);
+	mux->hw.init = CLK_HW_INIT_PARENTS("test-nested-rate-mux", parents,
+					   &clk_nested_mux_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &mux->hw), 0);
+	nested.clk = clk_hw_get_clk_kunit(test, &mux->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, nested.clk);
+	div_parent = &mux->hw;
+	if (overlap) {
+		nested.clk = parent;
+		div_parent = &ctx->mux_ctx.hw;
+	}
+
+	nested.dev = kunit_device_register(test, "clk-nested-divider-pm");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, nested.dev);
+	KUNIT_ASSERT_EQ(test, devm_pm_runtime_enable(nested.dev), 0);
+	div = kunit_kzalloc(test, sizeof(*div), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, div);
+	div->mult = 1;
+	div->div = 2;
+	div->hw.init = CLK_HW_INIT_HW("test-nested-rate-divider", div_parent,
+				       &clk_fixed_factor_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, nested.dev, &div->hw), 0);
+	n.clk = clk_hw_get_clk_kunit(test, &div->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, n.clk);
+	KUNIT_ASSERT_EQ(test, clk_notifier_register(n.clk, &n.nb), 0);
+	ret = clk_notifier_register(parent, &nested.nb);
+	if (!ret) {
+		ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_2);
+		clk_notifier_unregister(parent, &nested.nb);
+	}
+	clk_notifier_unregister(n.clk, &n.nb);
+	KUNIT_EXPECT_EQ(test, nested.ret, -EACCES);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, ctx->mux_ctx.parents_ctx[0].rate, DUMMY_CLOCK_RATE_2);
+	KUNIT_EXPECT_EQ(test, mux->current_parent, 0);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.commits, 1);
+	KUNIT_EXPECT_EQ(test, n.commits, overlap ? 1 : 0);
+}
+
+static void clk_mux_notifier_nested_failed_reparent_test(struct kunit *test)
+{
+	clk_mux_notifier_nested_rate_check(test, false);
+}
+
+static void clk_mux_notifier_nested_failed_rate_test(struct kunit *test)
+{
+	clk_mux_notifier_nested_rate_check(test, true);
+}
+
+struct clk_count_recalc_ctx {
+	struct clk_hw hw;
+	unsigned int count;
+};
+
+static unsigned long clk_count_recalc(struct clk_hw *hw, unsigned long parent_rate)
+{
+	struct clk_count_recalc_ctx *ctx = container_of(hw, typeof(*ctx), hw);
+
+	ctx->count++;
+	return parent_rate;
+}
+
+static const struct clk_ops clk_count_recalc_ops = {
+	.recalc_rate = clk_count_recalc,
+};
+
+static const struct clk_ops clk_forward_rate_ops = {
+	.determine_rate = clk_hw_determine_rate_no_reparent,
+};
+
+/* A failed parent calculation must not pass stale rates down to providers. */
+static void clk_mux_notifier_failed_parent_check(struct kunit *test, const struct clk_ops *ops)
+{
+	static const char * const parents[] = { "parent-0", "parent-1" };
+	struct clk_multiple_parent_ctx *mux;
+	struct clk_count_recalc_ctx *child;
+	struct clk_hw *leaf;
+	struct clk *clk;
+	int ret;
+
+	mux = kunit_kzalloc(test, sizeof(*mux), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, mux);
+	mux->hw.init = CLK_HW_INIT_PARENTS("test-gated-mux", parents,
+					   &clk_multiple_parents_mux_ops, CLK_SET_PARENT_GATE);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &mux->hw), 0);
+	clk = clk_hw_get_clk_prepared_enabled_kunit(test, &mux->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+	leaf = kunit_kzalloc(test, sizeof(*leaf), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, leaf);
+	leaf->init = CLK_HW_INIT_HW("test-gated-leaf", &mux->hw, ops, CLK_SET_RATE_PARENT);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, leaf), 0);
+	child = kunit_kzalloc(test, sizeof(*child), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, child);
+	child->hw.init = CLK_HW_INIT_HW("test-gated-child", leaf, &clk_count_recalc_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &child->hw), 0);
+	clk = clk_hw_get_clk_kunit(test, leaf, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+	child->count = 0;
+	ret = clk_set_rate(clk, DUMMY_CLOCK_RATE_2);
+	KUNIT_EXPECT_EQ(test, ret, -EINVAL);
+	KUNIT_EXPECT_EQ(test, child->count, 0);
+	KUNIT_EXPECT_EQ(test, mux->current_parent, 0);
+}
+
+static void clk_mux_notifier_failed_passthrough_parent_test(struct kunit *test)
+{
+	clk_mux_notifier_failed_parent_check(test, &empty_clk_ops);
+}
+
+static void clk_mux_notifier_failed_adjustable_parent_test(struct kunit *test)
+{
+	clk_mux_notifier_failed_parent_check(test, &clk_forward_rate_ops);
+}
+
+/* Exercise rate-state storage beyond the inline capacity and its reuse. */
+static void clk_mux_notifier_large_subtree_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_hw *parent = &ctx->mux_ctx.hw;
+	struct clk_hw *child;
+	struct clk *clk;
+	char name[32];
+	int i;
+
+	for (i = 0; i < 12; i++) {
+		child = kunit_kzalloc(test, sizeof(*child), GFP_KERNEL);
+		KUNIT_ASSERT_NOT_NULL(test, child);
+		snprintf(name, sizeof(name), "test-rate-child-%d", i);
+		child->init = CLK_HW_INIT_HW(name, parent, &empty_clk_ops, 0);
+		KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, child), 0);
+		parent = child;
+	}
+	clk = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[0].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+	KUNIT_ASSERT_EQ(test, clk_set_rate(clk, DUMMY_CLOCK_RATE_2), 0);
+	KUNIT_EXPECT_EQ(test, clk_hw_get_rate(parent), DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, clk_set_rate(clk, DUMMY_CLOCK_RATE_1), 0);
+	KUNIT_EXPECT_EQ(test, clk_hw_get_rate(parent), DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.commits, 2);
+}
+
+/* An unmonitored provider can block POST to a divider below it. */
+static void clk_mux_notifier_resume_failure_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_mux_notifier_child_ctx *child;
+	struct clk *parent;
+	struct clk_hw *gate, *leaf_gate;
+	struct device *dev, *leaf_dev;
+	int ret;
+
+	if (!IS_ENABLED(CONFIG_PM)) {
+		kunit_skip(test, "requires runtime PM");
+		return;
+	}
+
+	parent = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[0].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+
+	dev = kunit_device_register(test, "clk-notifier-pm");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, dev);
+	KUNIT_ASSERT_EQ(test, devm_pm_runtime_enable(dev), 0);
+	gate = kunit_kzalloc(test, sizeof(*gate), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, gate);
+	gate->init = CLK_HW_INIT_HW("test-mux-gate", &ctx->mux_ctx.hw, &empty_clk_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, dev, gate), 0);
+
+	leaf_dev = kunit_device_register(test, "clk-notifier-leaf-pm");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, leaf_dev);
+	KUNIT_ASSERT_EQ(test, devm_pm_runtime_enable(leaf_dev), 0);
+	leaf_gate = kunit_kzalloc(test, sizeof(*leaf_gate), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, leaf_gate);
+	leaf_gate->init = CLK_HW_INIT_HW("test-mux-leaf-gate", gate, &empty_clk_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, leaf_dev, leaf_gate), 0);
+
+	child = clk_mux_notifier_create_child(test, leaf_gate);
+	KUNIT_ASSERT_TRUE(test, pm_runtime_suspended(dev));
+	KUNIT_ASSERT_TRUE(test, pm_runtime_suspended(leaf_dev));
+	KUNIT_ASSERT_EQ(test, clk_notifier_register(child->clk, &child->nb), 0);
+
+	/* The upper provider resumes first; the lower one fails. */
+	pm_runtime_disable(leaf_dev);
+	ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_2);
+	pm_runtime_enable(leaf_dev);
+	KUNIT_EXPECT_EQ(test, ret, -EACCES);
+	KUNIT_EXPECT_EQ(test, ctx->mux_ctx.parents_ctx[0].rate, DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(ctx->clk), DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.rollbacks, 1);
+	clk_mux_notifier_expect_change(test, &child->pre_rate_change, 1);
+	clk_mux_notifier_expect_change(test, &child->abort_rate_change, 1);
+	KUNIT_EXPECT_EQ(test, child->div, 1);
+	KUNIT_EXPECT_EQ(test, child->post_rate_change.count, 0);
+	KUNIT_EXPECT_TRUE(test, pm_runtime_suspended(dev));
+	KUNIT_EXPECT_TRUE(test, pm_runtime_suspended(leaf_dev));
+
+	ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_2);
+	clk_notifier_unregister(child->clk, &child->nb);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.commits, 1);
+	KUNIT_EXPECT_EQ(test, child->post_rate_change.count, 1);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(child->clk), DUMMY_CLOCK_RATE_2 / 4);
+	KUNIT_EXPECT_TRUE(test, pm_runtime_suspended(dev));
+	KUNIT_EXPECT_TRUE(test, pm_runtime_suspended(leaf_dev));
+}
+
 /*
  * A child can run below its requested rate while a limit is in effect.
  * Dropping the limit exposes which rate the core saved across reparenting.
@@ -2700,6 +3396,46 @@ static void clk_mux_notifier_switch_updates_request_test(struct kunit *test)
 	clk_mux_notifier_check_request(test, 0);
 }
 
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
 struct clk_nested_parent_ctx {
 	struct clk_multiple_parent_ctx mux;
 	struct clk_hw *parent;
@@ -2858,10 +3594,22 @@ static void clk_mux_notifier_guard_nested_test(struct kunit *test)
 
 static struct kunit_case clk_mux_notifier_test_cases[] = {
 	KUNIT_CASE(clk_mux_notifier_set_parent_test),
+	KUNIT_CASE(clk_mux_notifier_peer_veto_test),
 	KUNIT_CASE(clk_mux_notifier_set_parent_abort_child_test),
+	KUNIT_CASE(clk_mux_notifier_compensated_rate_test),
+	KUNIT_CASE(clk_mux_notifier_recalc_failure_test),
+	KUNIT_CASE(clk_mux_notifier_idle_pm_test),
+	KUNIT_CASE_PARAM(clk_mux_notifier_unregister_pm_test, clk_unregister_gen_params),
+	KUNIT_CASE(clk_mux_notifier_nested_failed_reparent_test),
+	KUNIT_CASE(clk_mux_notifier_nested_failed_rate_test),
+	KUNIT_CASE(clk_mux_notifier_failed_passthrough_parent_test),
+	KUNIT_CASE(clk_mux_notifier_failed_adjustable_parent_test),
+	KUNIT_CASE(clk_mux_notifier_large_subtree_test),
+	KUNIT_CASE(clk_mux_notifier_resume_failure_test),
 	KUNIT_CASE(clk_mux_notifier_veto_keeps_request_test),
 	KUNIT_CASE(clk_mux_notifier_error_keeps_request_test),
 	KUNIT_CASE(clk_mux_notifier_switch_updates_request_test),
+	KUNIT_CASE(clk_mux_notifier_nested_post_test),
 	KUNIT_CASE(clk_mux_notifier_nested_parent_test),
 	KUNIT_CASE(clk_mux_notifier_guard_nested_test),
 	{}

-- 
2.53.0

