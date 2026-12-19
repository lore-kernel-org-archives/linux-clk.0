Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720138;
	b=0ecX9kTDNz8OMdo6JWUvFfXDOTnNP4UP5eTA2m8sU7G/g9Hi145PbOe3kxJBjwZ8Cn68
	 cXvjHs4XNB5QyoyNmdNQvWeNtQprUlTJbI2hBhvZau6THmg39NA2BDp9kCzQ7HpiqZaK6
	 +fzg9unLddX2TGN1F1+Q/wsS6lFpzWr/DbySq+qoWT3i8nKwt1MKdWsvuprB1ZNXL4gZ4
	 Ue8yDlGT/OalT4ps9TYgG+YxIApSkM11d2Fl83svRWBqk7A8OdjArv55856LazGJRlyJD
	 2KNYumFJrqtLSpX/bfR95liUVQG9gWL2K3aTaGloIlD1eASaKY0WSxnevmzFfjDJdyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Y8OkTz3mklubquDu/n9q5Pkfn/VRELB0UDE3NigZkt8=;
	b=SQd48rcLVwQ4j6Xh8RrZRR5VxVPXqekkHHUCfSfuf1b6hugJkyu3d8JnX+3uqkLdZ2/R
	 XKND025dcMVgs/U1kaXUUl8IoZJM4OiDfaczN2Ym8nrK4UYby8/isr9okCu+Dn7fp5K7j
	 fS/1qzneo/NOCKmk7pwMgt/IhGKgxFFZ7fdqNkyNYciQn3ATxQp7v2HL0kDhHYmfK97EA
	 MMvX6Wf36NA7TzXm98tEOGs9Rj5O4j1JQkn7h/6gyrRVS32YtrzP3jo+40tCuU3ffNPMW
	 dlDtIJ9YqYQU3y5MSvJJVNaEl7HlfMuBKl/BH87TkPwBVgN52YL/3kOAv7PtZvO2PWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BJhVi/vc";
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA89460A260C
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA89460A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJhVi/vc
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-499f20c7054so1757229fac.0
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 14:42:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720137; x=1798324937; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y8OkTz3mklubquDu/n9q5Pkfn/VRELB0UDE3NigZkt8=;
        b=BJhVi/vcTu2boba6jkhBDOvGjWmVZ5i1GVu6krnmEGSICy1UL0h9a/qSilAtGGcUQ1
         ZMyh+L1Hzat+tzD89J8I6vpThuvwh8WFeMnuVQHp8ZZg/vUE3LVK3EjTXhb6nNbVEyAB
         b/0/A/RILD4+cqA1SMbPj8BsdLgO7+F0J5PAn/gH/JPlqyE3U0eLraCN/b5/FLcsAKVt
         355a3Jnp0M92wOa9h16nXc+2FVXB3XBb6on/GR/3S5JdkRiiJGE6g3X9HSHTybUvyHd9
         hqHDvSjE/HZZBPL4s85SNlnk5vwdVwxXkOOqmZPVuOKnulo0jbhsczDX+o2aYAVwT2fp
         sYhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720137; x=1798324937;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y8OkTz3mklubquDu/n9q5Pkfn/VRELB0UDE3NigZkt8=;
        b=ssJlXJOL52NKCASxh0YrVLMOWKSqkMBFFjTRULthzqmOXiDE8BRhKqEL0VXOUBcXsa
         AixlL+Xz2E3IuGqmlqTh26cuKImq81NIZtd59nCU10eNyKgOft6mRimaFtSPloAHAkz4
         f/Taf0i+tCYnWeX0a0X4UdLu+w0JsE09lqEwKW8KyEKeHIOCKVtWTx02BGdBtdHPO4nX
         wcczVDMLWZv0sknU7v6FY6YJswwamYfa2cwevUouqplpAUMyi71bpl1ekD17n2Z5BfWh
         QTbFQTbDHDbIoCWZUK3yzjknDQOTGsUo74SaHx4488QAZFleu9tGGKtaTQt1/LG2Nz9B
         kDiQ==
X-Gm-Message-State: AB4q+uF3peGsDKti4DjIjUKbd1BV7dajTLz+StTTv7dvdrt5zomqHS7q
	knBYcoHBnVD8VNjJ0Nq3FmCvzP12R9OqgZAHXDeeRizjThcVlUYeluUc
X-Gm-Gg: AZFdTZeJ6VAH2NjNvftWaE4TjhY+a4ky484jDnfBV+tB4BUPINvn0gHfyu8vx+HRrrs
	8oPNlf8I8jreV04RjzigDhRq+2sHRSECx/QAmVsCHPUs5wnsckkuYrtEN7ckx0CtjM3H/iEx7ga
	XdfByYtxgA1qdQgH9zcevv63EmBxwEZmB55zagnF/JO26iLCD9CU40+XA++NeC8e8QEClBcowAm
	ZfqQ35eef5yuV05yk+7IFDK+XvNV59oq7pEQ0S6ELdvkbSqwUrp4FuEI52q2Hkm1kPW+70nJtDV
	GGbEFpsKRIKg/aUDkYHl1hjfQyp0myAGI5HhA3gNL+648LIIgG6uVbGx54okf8XuiceSN6Cw8S0
	UhNtVHnMMOAcXyOxhqrK7zqgCV+IQAjDiLMAG5JF9C3wMU6yhwNpHHo+3koFUUg06yhFNXEWNQ4
	2m+6ykCN/buXSiQKRA3t7AbcTNWV3A0uimskvECuU8hNe10J+ADivNYCWesH4W1n3sBQtFgPw/s
	dYS8fss7lSO0C9OgAWpzCMVsQbIOPNozRDB2P3ap7ttZLpUBxOod5bKiwEzS2QTdL7Z1qO3ycB7
	Wx7tAjDZO7AqBceY+xXrHi7LnRSKm811BI8VIjxZwI5mPiJTDGRIfszw7DAvjHpDfG6blLL/LTj
	NaYRsqfZDBZO+f9fSBHYMkGbqFJq6u+GloRC94PiBXauxGd7a0PzmOFlmCQgYjiWmrU2HAJ04u6
	3rNoFiEiRhzGBuAo33GNXJygLHXaH2w48LZzOr00FVFiNu2anWUQVVlsKnr1CGOpgsVQmWBLlnQ
	caVuQ==
X-Received: by 2002:a05:6870:9d94:b0:48f:e107:3183 with SMTP id 586e51a60fabf-5126ebfd911mr2016215fac.54.1797720136733;
        Sat, 19 Dec 2026 14:42:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:56 -0700
Subject: [PATCH v5 25/25] clk: tests: Check rate change completion and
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-25-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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
as its new input. Check that the rate request fails before PRE and a
parent switch unwinds the mux's PRE without notifying the divider.
Retry both changes with the provider available and verify the rates
seen by the divider's notifier.

Put a notified divider behind two runtime-PM-backed pass-through
clocks. Make the lower provider unable to resume after the upper one
has acquired a reference. The rate request must return -EACCES before
the parent changes, ABORT must restore the divider, and the upper
provider must suspend again. Re-enable the lower one and check that a
retry completes without a stale preparation or a leaked reference.

Refresh the mux rate from the parent callback before the outer rate
change reaches it. The mux must receive its outer POST, not an ABORT.

Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/clk_test.c | 328 ++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 327 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 0e6fea042f15..9f3e16662737 100644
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
@@ -2643,6 +2740,190 @@ static void clk_mux_notifier_set_parent_abort_child_test(struct kunit *test)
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
+	KUNIT_EXPECT_EQ(test, ctx->notifier.pre.count, 0);
+	KUNIT_EXPECT_EQ(test, n.pre.count, 0);
+
+	/* During reparenting the mux has already received PRE. */
+	ret = clk_set_parent(ctx->clk, ctx->new_parent);
+	pm_runtime_enable(dev);
+	KUNIT_EXPECT_EQ(test, ret, -EACCES);
+	KUNIT_EXPECT_EQ(test, ctx->mux_ctx.current_parent, 0);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.rollbacks, 1);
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
@@ -2700,6 +2981,46 @@ static void clk_mux_notifier_switch_updates_request_test(struct kunit *test)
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
@@ -2858,10 +3179,15 @@ static void clk_mux_notifier_guard_nested_test(struct kunit *test)
 
 static struct kunit_case clk_mux_notifier_test_cases[] = {
 	KUNIT_CASE(clk_mux_notifier_set_parent_test),
+	KUNIT_CASE(clk_mux_notifier_peer_veto_test),
 	KUNIT_CASE(clk_mux_notifier_set_parent_abort_child_test),
+	KUNIT_CASE(clk_mux_notifier_compensated_rate_test),
+	KUNIT_CASE(clk_mux_notifier_recalc_failure_test),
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

