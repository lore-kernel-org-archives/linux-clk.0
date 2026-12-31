Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678474;
	b=r6HDhN5MdYK+z6VneTLPunMUbND2QnqUCU9iGgA4GZ9lw3nXSgxh5FiL2UsvH/BFQV+e
	 kfTkCX4nJs8giqHPyy33pNESsVvaCA+AigdSnbBxlEUxYJmLxw8XPffDFFcb40GKfnAYn
	 nufdqTkXfEmUsQobcv93Qxhbq4ifmUSDmSSeA0Pbq+DL/Rj0hv59qu5T7SzAVWBYnvzxi
	 vyNqgZFlDoAbb4s3+9RDwZxHXzmS1vZoNjBtqe8KVmNWSFAhpaDqMmtig/3D7dojnny7F
	 7EtfkzCe59PVxbG8Fm/nihlZ0fPgKPGDQQp//BzIh179xQvCRroqLuLzmNBKgm+a//Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=OJxnESKgyPnq7lKGjRoDHTOS8JmIi3CpviqfWdQnChY=;
	b=hvvMfwHUZWOOl1upqrxnzufuvSK2jUOcEuVzYU3sVQhc3H18wiX7ytpcMjzOscGZmRvV
	 9Z9UkxWlgKEgBSwm4r6qLVykii2QQ0e2ehZ3myuA/Y+7jpU5JYgMLyuJn37Y6MNP8sHyz
	 1zmu8+jD9jcDxrPR8m4qQQ9bXOwlZ9yqNSAMrKIPJ50aTJPRjRwQASGKayKYjTNpJSZlt
	 CQzGLEpXGklB2SmFR7dF9Ke+znNsnkWdAcxgHftGpiXHSqb0qD2JdWEo1szmstIGCZcmr
	 d47uhO+ce/WORWxjYRNLEhbpp+xbO2oBzXtM9q+d027V6PWWVpN31E+PijVqP8XRhLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRSMMPH3;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 463CC60A2621
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 00:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 463CC60A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRSMMPH3
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-580417d2c44so4451351b6e.1
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 16:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678472; x=1799283272; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OJxnESKgyPnq7lKGjRoDHTOS8JmIi3CpviqfWdQnChY=;
        b=SRSMMPH3XARWtDc4eLbD52XtZp+b3fkYD5nAWC5vzBWLygSPA7kmul+T92b07krtEO
         Jq1U6SwVUdSCEd3vcG7VH3FjQD8yvDjCODlN+4DKAqZWruBB0D8VdxvO7VLA1tKldnz9
         JcA9r98Hc7kIdwXVET508q3Ep0UP3OU/TyEUr+uu9HBZXwJ0dc+qkxVbKKuthDDr00Oz
         H195CLGJDh0E7mHWvBhf0o4RcsDNYSylriZvTWp638XptCDsm0LFrLFR3PlOHFIF2ygL
         oWfGdXaPmpj1/VVIoYaMngGQt+DKs/lMurEl6RyqzbJ9qVCS7o172sSkChvGzLmT3fqw
         yw0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678472; x=1799283272;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OJxnESKgyPnq7lKGjRoDHTOS8JmIi3CpviqfWdQnChY=;
        b=pNTcxpmcfoj4wSnodlMzvnxpuvVyiWXwpimBsXqwFYkpq5dyGqiSi9LhzLUR8VA8sE
         y5L4YNEsmsWTE2rOuVgAioRqRa4eGw4SwsylrKHx9XuXYpRQNsKRLueBO2dCAEsg8kIA
         rz4P0IeuO2qhRwUaJtjlSF+q5QWRyDH4KxJyPk4Lv3aP4CuHlztIY3WYVWA8VkiyAPnN
         63puuEzETNjAL2plMG7Gphc72JpEqsC5/rFAlbW5MvXkV/Ud1yjYzXZ9Q1W2znxwufvH
         lLZo0MyIxbV3qobitUy/TMew4k03t0pY/2SITNM1HKIy54yCMwCtZp3lYy1icqrzQZaY
         Aw8A==
X-Gm-Message-State: AB4q+uEdPDZBqVXw2a1Nvpwiz5qltfTiw+GujVv3ZKGU43S5aPLIrESM
	0ABfTnu7wtzv8iTkkVwpq7M/mq01WGw8AktWXdV8w1VsaLYu+XT9PA7LO8dXEQ==
X-Gm-Gg: AZFdTZe+FKNlsM7ZxTB3ixcC2QoyTeYjFLJgjzyandWavhIXBUcj7OuZ/e2ODqaF2qB
	zF76PNR+4aMFHN7JHlrkbcLsL3a8QhtDgyY3q2nUNDV+H4WXzWg1PMVGZqEs79DII62p/99kXoj
	sWfc/fVz/NUKJYQW4uOSorDFrOg/I1T5BG4AHaQ6PfMnPfNcGohQy+Dv6mwL/2WVNIyxyHxzHTP
	oWmsbGHKZkZ0OlFnOTkk+k4PcZPR9OqNIGpEN4wBe4Gox3Df6VmgeAyuyXWsMVpZz9+YBr78QKB
	zwltpjcaa7AjyjqLnrUXyPE5bSR0PEzxSgOqpBv05pd2vxgUKmN25PvQu1wxjAkqnfxw7Rz+yxp
	vw4gJV6jCSDWqq8N57QcabqEjKQ0cYo+VB6Ba+5E2ABPMBN0BIYaEeu3R1YypwEehJg0/S10QOw
	tSFA1u89PRriOu7BTlMQdJu6wvLChAYFF4IiqjRJHlZpGGmPZoklF7MItJ2TPP0lAJOEM/VsFg1
	X7WwHp610/SzUqMnqeS8B09uWF15Xpz5LxyUnN8LVV/47b7e7GYWoHtuydA0PVgqs7vFxxHtted
	yWIrW5Ybs3vEiAAxSustYb+LJvPO63SyABo+MJtIaA2aAlhHpDcNrxrfhYxZOMsXJhurMjDWwDP
	WOSiE15DxwGJtnLWJRSBvBFfgmhPIkn+ZuM1oJ3IdiJf2DCavxiVbHkeGktdR9n9m0kMbxhpa0q
	90Vch/UDQXbGQ5+hIt62g7CLL1vqvxEmd//QOv3dfx9uCsTURytT0TN07T51qqFJx403kUFo8aj
	no=
X-Received: by 2002:a05:6808:538a:b0:587:8a9:4662 with SMTP id 5614622812f47-589a2728064mr23159078b6e.12.1798678471257;
        Wed, 30 Dec 2026 16:54:31 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:30 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:52 -0700
Subject: [PATCH v7 25/25] clk: tests: Check rate change completion and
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-25-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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
Use provider counters instead of querying the unregistered clock. Keep
atomic callbacks allocation-free and check their recorded errors from
the test thread. The PM checks also compile with runtime PM disabled.

Fail parent preparation and enablement during orphan adoption, with
and without CLK_OPS_PARENT_ENABLE. Check that the orphan retains its
logical state without inheriting references from the failed parent,
and that unrelated registrations do not retry a failed provider.
Exercise both an explicit retry and replacement of that provider,
including prepared rate-gated and parent-gated orphans. Verify that the
explicit retry restores inherited references without calling
ops->set_parent() on a gated source, rejects switching a gated orphan to
another valid parent, and still predicts descendant rates, propagates
runtime-PM errors, honors PRE vetoes, and delivers PRE/POST/ABORT
notifications. Evict an unused cached input and fail a provisional
switch to another input; neither may clear the failed source's identity
or let unrelated registration retry its adoption. Release test
preparation, enable and exclusive votes only after their acquisitions
succeeded.

Exercise the same failures during explicit parent changes and
rate-driven reparenting. Both requests must report the acquisition
error, balance references, ABORT their PREs, and succeed after recovery.
Also cover shared-ancestor and chained failed migrations in both sibling
traversal orders, checking that surviving subtrees on changed ancestors
refresh without invoking set_rate for the failed parent while subtrees
on unchanged ancestors receive ABORT, and that a runtime-PM resume
failure on a migrating clock's surviving old-parent path aborts before
the shared ancestor changes rate.

Register a rate-protected orphan before its parent, then replace that
parent. Verify that multiple local votes still protect each adopted
parent until the last vote is dropped. Have an unregister callback move
both the current child and its next sibling to a surviving parent and
insert another child under the removed parent. Unregistration must
preserve the moved children and detach the newly inserted one.

Attach and park a proposed child from PRE and POST callbacks. Count
raw PRE notifications, provider set_rate invocations, and matched
completions independently to verify that the PRE and hardware-update
walks each visit it once despite the live parent changes. Move the
current child or its next sibling in PRE and POST, retaining the
remaining sibling's veto and completion. Attach a previously unrelated
subtree during PRE, including insertion behind the live cursor and
runtime resume after the PRE walk, and move a planned child across two
changing branches under a shared root. The outer request must abort
without changing its input; the nested attachment or move remains
committed. Retry with the attachment in the plan, first vetoing and
then accepting the rate. Attach during POST and check the leaf's final
rate without an unchanged duplicate POST. Use a final rate different
from both the initial and temporary attachment rates. After a sibling
vetoes a rate change, check that later siblings see neither PRE nor
ABORT and that the parent keeps its rate.

Fail a nested rate request and a nested reparent during an enclosing
PRE. Check that the outer change keeps its proposal and does not
apply the failed reparent. A failed recursive parent calculation must
not invoke descendant recalculation, on either recursive path. Change
a larger subtree twice to verify reuse of the saved plan.

Put a notified divider behind two runtime-PM-backed pass-through
clocks. Make the lower provider unable to resume after the upper one
has acquired a reference. The rate request must return -EACCES before
the parent changes, ABORT must restore the divider, and the upper
provider's acquired reference must be released. Restore the lower
provider and check that a retry completes without a stale preparation.

Activate task-local get/put stubs before registering clocks or taking
manually managed resources, never from a notifier callback. Inject PM
errors and count successful CCF acquisitions and releases in the test
task, checking the unregister and failed-lower-provider unwind paths.
Global clock debugfs walks may independently resume providers, which
must neither defeat injection nor fail due to it. Exercise injection
with a real PM reference already held and do not assert suspension
while other threads may hold references. Find the removable parent
by name and register another clock after its removal, before the
orphan is freed, to exercise fresh parent lookup.

Refresh the mux rate from the parent callback before the outer rate
change reaches it. The mux must receive its outer POST, not an ABORT.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/clk/clk.c      |   19 +-
 drivers/clk/clk.h      |    6 +
 drivers/clk/clk_test.c | 2376 +++++++++++++++++++++++++++++++++++++++++++++++-
 3 files changed, 2366 insertions(+), 35 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 112680cacc9b..f5a4acaf1f75 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -24,6 +24,7 @@
 #include <linux/spinlock.h>
 #include <linux/string.h>
 #include <linux/stringhash.h>
+#include <kunit/static_stub.h>
 #include <kunit/visibility.h>
 
 #include "clk.h"
@@ -206,12 +207,26 @@ struct clk {
 };
 
 /***           runtime pm          ***/
+VISIBLE_IF_KUNIT int clk_pm_runtime_resume_and_get(struct device *dev)
+{
+	KUNIT_STATIC_STUB_REDIRECT(clk_pm_runtime_resume_and_get, dev);
+	return pm_runtime_resume_and_get(dev);
+}
+EXPORT_SYMBOL_IF_KUNIT(clk_pm_runtime_resume_and_get);
+
+VISIBLE_IF_KUNIT void clk_pm_runtime_put_sync(struct device *dev)
+{
+	KUNIT_STATIC_STUB_REDIRECT(clk_pm_runtime_put_sync, dev);
+	pm_runtime_put_sync(dev);
+}
+EXPORT_SYMBOL_IF_KUNIT(clk_pm_runtime_put_sync);
+
 static int clk_pm_runtime_get(struct clk_core *core)
 {
 	if (!core->rpm_enabled)
 		return 0;
 
-	return pm_runtime_resume_and_get(core->dev);
+	return clk_pm_runtime_resume_and_get(core->dev);
 }
 
 static void clk_pm_runtime_put(struct clk_core *core)
@@ -219,7 +234,7 @@ static void clk_pm_runtime_put(struct clk_core *core)
 	if (!core->rpm_enabled)
 		return;
 
-	pm_runtime_put_sync(core->dev);
+	clk_pm_runtime_put_sync(core->dev);
 }
 
 /**
diff --git a/drivers/clk/clk.h b/drivers/clk/clk.h
index ba23700149de..c39f1a40ddb1 100644
--- a/drivers/clk/clk.h
+++ b/drivers/clk/clk.h
@@ -5,6 +5,12 @@
  */
 
 struct clk_hw;
+struct device;
+
+#if IS_ENABLED(CONFIG_KUNIT)
+int clk_pm_runtime_resume_and_get(struct device *dev);
+void clk_pm_runtime_put_sync(struct device *dev);
+#endif
 
 #if defined(CONFIG_OF) && defined(CONFIG_COMMON_CLK)
 struct clk_hw *of_clk_get_hw(struct device_node *np,
diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 0e6fea042f15..c3d529c8c2ba 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -7,14 +7,17 @@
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
+#include <kunit/static_stub.h>
 #include <kunit/test.h>
 
 #include "kunit_clk_assigned_rates.h"
@@ -30,6 +33,7 @@ struct clk_dummy_context {
 	struct clk_hw hw;
 	unsigned long rate;
 	struct clk_spread_spectrum sscs;
+	bool ignore_set_rate;
 };
 
 static unsigned long clk_dummy_recalc_rate(struct clk_hw *hw,
@@ -81,7 +85,8 @@ static int clk_dummy_set_rate(struct clk_hw *hw,
 	struct clk_dummy_context *ctx =
 		container_of(hw, struct clk_dummy_context, hw);
 
-	ctx->rate = rate;
+	if (!ctx->ignore_set_rate)
+		ctx->rate = rate;
 	return 0;
 }
 
@@ -2372,6 +2377,7 @@ struct clk_mux_notifier {
 	unsigned int commits;
 	unsigned int rollbacks;
 	bool veto;
+	bool stop_completion;
 };
 
 struct clk_mux_notifier_ctx {
@@ -2379,8 +2385,61 @@ struct clk_mux_notifier_ctx {
 	struct clk *clk;
 	struct clk *new_parent;
 	struct clk_mux_notifier notifier;
+	struct notifier_block parent_nb;
+	struct device *failed_pm_dev;
+	struct device *tracked_pm_dev;
+	struct device *move_pm_dev;
+	struct clk *pm_move_target;
+	struct clk *pm_move_parent;
+	int pm_move_ret;
+	int pm_refs;
+	int pm_refs_at_failure;
 };
 
+/* Count only the test task's references, not concurrent debugfs PM walks. */
+static int clk_test_pm_runtime_resume_and_get(struct device *dev)
+{
+	struct clk_mux_notifier_ctx *ctx = kunit_get_current_test()->priv;
+	int ret;
+
+	if (dev == ctx->failed_pm_dev) {
+		ctx->pm_refs_at_failure = ctx->pm_refs;
+		return -EACCES;
+	}
+	ret = pm_runtime_resume_and_get(dev);
+	if (!ret && dev == ctx->move_pm_dev && ctx->pm_move_target &&
+	    ctx->notifier.pre.count) {
+		struct clk *target = ctx->pm_move_target;
+
+		ctx->pm_move_target = NULL;
+		ctx->pm_move_ret = clk_set_parent(target, ctx->pm_move_parent);
+	}
+	if (!ret && dev == ctx->tracked_pm_dev)
+		ctx->pm_refs++;
+	return ret;
+}
+
+static void clk_test_pm_runtime_put_sync(struct device *dev)
+{
+	struct clk_mux_notifier_ctx *ctx = kunit_get_current_test()->priv;
+
+	if (dev == ctx->tracked_pm_dev)
+		ctx->pm_refs--;
+	pm_runtime_put_sync(dev);
+}
+
+static void clk_test_fail_pm(struct kunit *test, struct device *dev)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+
+	ctx->failed_pm_dev = dev;
+}
+
+static void clk_test_pm_put(void *data)
+{
+	pm_runtime_put_sync(data);
+}
+
 static void clk_mux_notifier_record(struct clk_mux_notifier_rate_change *change,
 				    const struct clk_notifier_data *data)
 {
@@ -2414,6 +2473,9 @@ static int clk_mux_notifier_callback(struct notifier_block *nb,
 		break;
 	}
 
+	if (n->stop_completion && action != PRE_RATE_CHANGE)
+		return NOTIFY_BAD;
+
 	return NOTIFY_OK;
 }
 
@@ -2434,6 +2496,13 @@ static int clk_mux_notifier_test_init(struct kunit *test)
 	if (!ctx)
 		return -ENOMEM;
 	test->priv = ctx;
+	/* Stub setup can abort the test; never do it from a notifier. */
+	if (IS_ENABLED(CONFIG_PM)) {
+		kunit_activate_static_stub(test, clk_pm_runtime_resume_and_get,
+					  clk_test_pm_runtime_resume_and_get);
+		kunit_activate_static_stub(test, clk_pm_runtime_put_sync,
+					  clk_test_pm_runtime_put_sync);
+	}
 	ctx->notifier.nb.notifier_call = clk_mux_notifier_callback;
 	ctx->notifier.test = test;
 
@@ -2515,6 +2584,94 @@ static void clk_mux_notifier_expect_vetoed(struct kunit *test, int ret, unsigned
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
@@ -2644,60 +2801,2179 @@ static void clk_mux_notifier_set_parent_abort_child_test(struct kunit *test)
 }
 
 /*
- * A child can run below its requested rate while a limit is in effect.
- * Dropping the limit exposes which rate the core saved across reparenting.
+ * PRE divides by four, exactly compensating for the faster input. A
+ * second consumer must see the resulting rate, not the proposed one.
  */
-static void clk_mux_notifier_check_request(struct kunit *test, int expected_ret)
+static void clk_mux_notifier_compensated_rate_test(struct kunit *test)
 {
 	struct clk_mux_notifier_ctx *ctx = test->priv;
-	const unsigned long request = 120 * HZ_PER_MHZ;
-	const unsigned long limit = 100 * HZ_PER_MHZ;
-	struct clk_dummy_context *child;
-	struct clk *clk;
+	struct clk_mux_notifier peer = {
+		.nb.notifier_call = clk_mux_notifier_callback,
+		.test = test,
+	};
+	struct clk_mux_notifier_child_ctx *child;
+	unsigned long rate = 4 * DUMMY_CLOCK_RATE_1;
+	struct clk *parent;
 	int ret;
 
-	child = kunit_kzalloc(test, sizeof(*child), GFP_KERNEL);
-	KUNIT_ASSERT_NOT_NULL(test, child);
-	child->rate = DUMMY_CLOCK_INIT_RATE;
-	child->hw.init = CLK_HW_INIT_HW("test-mux-child", &ctx->mux_ctx.hw,
-					&clk_dummy_rate_ops, 0);
-	ret = clk_hw_register_kunit(test, NULL, &child->hw);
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
 	KUNIT_ASSERT_EQ(test, ret, 0);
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
 
-	clk = clk_hw_get_clk_kunit(test, &child->hw, NULL);
-	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
-	KUNIT_ASSERT_EQ(test, clk_set_max_rate(clk, limit), 0);
-	KUNIT_ASSERT_EQ(test, clk_set_rate(clk, request), 0);
-	KUNIT_ASSERT_EQ(test, clk_get_rate(clk), limit);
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
+	/* A concurrent global PM walk is allowed to keep this provider active. */
+	KUNIT_ASSERT_EQ(test, pm_runtime_resume_and_get(dev), 0);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, clk_test_pm_put, dev), 0);
+	KUNIT_ASSERT_EQ(test, clk_notifier_register(n.clk, &n.nb), 0);
+
+	/* The proposed input equals the divider's old output. */
+	clk_test_fail_pm(test, dev);
+	ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_1 / 2);
+	KUNIT_EXPECT_EQ(test, ret, -EACCES);
+	KUNIT_EXPECT_EQ(test, ctx->mux_ctx.parents_ctx[0].rate, DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.pre.count, 1);
+	KUNIT_EXPECT_EQ(test, n.pre.count, 0);
+
+	/* During reparenting the mux has already received PRE. */
 	ret = clk_set_parent(ctx->clk, ctx->new_parent);
-	KUNIT_ASSERT_EQ(test, ret, expected_ret);
-	KUNIT_EXPECT_EQ(test, ctx->mux_ctx.current_parent, expected_ret ? 0 : 1);
-	KUNIT_ASSERT_EQ(test, clk_get_rate(clk), limit);
+	clk_test_fail_pm(test, NULL);
+	kunit_remove_action(test, clk_test_pm_put, dev);
+	pm_runtime_put_sync(dev);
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
 
-	KUNIT_ASSERT_EQ(test, clk_drop_range(clk), 0);
-	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), expected_ret ? request : limit);
+	ret = clk_set_parent(ctx->clk, ctx->new_parent);
+	clk_notifier_unregister(n.clk, &n.nb);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, n.pre.count, 2);
+	KUNIT_EXPECT_EQ(test, n.pre.new_rate, DUMMY_CLOCK_RATE_2 / 2);
+	KUNIT_EXPECT_EQ(test, n.commits, 2);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(n.clk), DUMMY_CLOCK_RATE_2 / 2);
 }
 
-static void clk_mux_notifier_veto_keeps_request_test(struct kunit *test)
+/* An idle, unmonitored subtree must not prevent changing a shared input. */
+static void clk_mux_notifier_idle_pm_test(struct kunit *test)
 {
 	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_fixed_factor *div;
+	struct device *dev;
+	struct clk *parent;
+	int rate_ret, parent_ret;
 
-	ctx->notifier.veto = true;
-	clk_mux_notifier_check_request(test, -EBUSY);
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
+	clk_test_fail_pm(test, dev);
+	rate_ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_1 / 2);
+	parent_ret = clk_set_parent(ctx->clk, ctx->new_parent);
+	clk_test_fail_pm(test, NULL);
+	KUNIT_EXPECT_EQ(test, rate_ret, 0);
+	KUNIT_EXPECT_EQ(test, parent_ret, 0);
+	KUNIT_EXPECT_EQ(test, ctx->mux_ctx.current_parent, 1);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.commits, 2);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.rollbacks, 0);
 }
 
-static void clk_mux_notifier_error_keeps_request_test(struct kunit *test)
+static void clk_test_unregister_hw(void *data)
 {
-	struct clk_mux_notifier_ctx *ctx = test->priv;
+	clk_hw_unregister(data);
+}
 
-	ctx->mux_ctx.fail_set_parent = true;
-	clk_mux_notifier_check_request(test, -EIO);
+static void clk_test_disable_unprepare(void *data)
+{
+	clk_disable_unprepare(data);
 }
 
-static void clk_mux_notifier_switch_updates_request_test(struct kunit *test)
+struct clk_unregister_parent {
+	struct clk_dummy_context clock;
+	unsigned int prepares;
+	unsigned int enables;
+	int prepare_error;
+	int enable_error;
+	bool terminated;
+	bool late_call;
+};
+
+static int clk_unregister_parent_prepare(struct clk_hw *hw)
 {
-	clk_mux_notifier_check_request(test, 0);
+	struct clk_unregister_parent *parent = container_of(hw, typeof(*parent), clock.hw);
+
+	parent->late_call |= parent->terminated;
+	if (parent->prepare_error)
+		return parent->prepare_error;
+	parent->prepares++;
+	return 0;
+}
+
+static void clk_unregister_parent_unprepare(struct clk_hw *hw)
+{
+	struct clk_unregister_parent *parent = container_of(hw, typeof(*parent), clock.hw);
+
+	parent->late_call |= parent->terminated;
+	parent->prepares--;
+}
+
+static int clk_unregister_parent_enable(struct clk_hw *hw)
+{
+	struct clk_unregister_parent *parent = container_of(hw, typeof(*parent), clock.hw);
+
+	parent->late_call |= parent->terminated;
+	if (parent->enable_error)
+		return parent->enable_error;
+	parent->enables++;
+	return 0;
+}
+
+static void clk_unregister_parent_disable(struct clk_hw *hw)
+{
+	struct clk_unregister_parent *parent = container_of(hw, typeof(*parent), clock.hw);
+
+	parent->late_call |= parent->terminated;
+	parent->enables--;
+}
+
+static void clk_unregister_parent_terminate(struct clk_hw *hw)
+{
+	struct clk_unregister_parent *parent = container_of(hw, typeof(*parent), clock.hw);
+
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
+static const struct clk_adoption_test_param {
+	const char *desc;
+	unsigned long flags;
+	bool fail_enable;
+} clk_adoption_test_params[] = {
+	{ .desc = "prepare failure" },
+	{ .desc = "enable failure", .fail_enable = true },
+	{ .desc = "rate-gated prepare failure", .flags = CLK_SET_RATE_GATE },
+	{ .desc = "rate-gated enable failure", .flags = CLK_SET_RATE_GATE,
+	  .fail_enable = true },
+	{ .desc = "parent-gated prepare failure", .flags = CLK_SET_PARENT_GATE },
+	{ .desc = "parent-gated enable failure", .flags = CLK_SET_PARENT_GATE,
+	  .fail_enable = true },
+	{ .desc = "parent-enabled prepare failure", .flags = CLK_OPS_PARENT_ENABLE },
+	{ .desc = "parent-enabled enable failure", .flags = CLK_OPS_PARENT_ENABLE,
+	  .fail_enable = true },
+};
+KUNIT_ARRAY_PARAM_DESC(clk_adoption, clk_adoption_test_params, desc)
+
+static const struct clk_adoption_test_param clk_migration_test_params[] = {
+	{ .desc = "prepare failure" },
+	{ .desc = "enable failure", .fail_enable = true },
+	{ .desc = "parent-enabled prepare failure", .flags = CLK_OPS_PARENT_ENABLE },
+	{ .desc = "parent-enabled enable failure", .flags = CLK_OPS_PARENT_ENABLE,
+	  .fail_enable = true },
+};
+KUNIT_ARRAY_PARAM_DESC(clk_migration, clk_migration_test_params, desc)
+
+static void clk_mux_notifier_failed_adoption_check(struct kunit *test, bool replace)
+{
+	const struct clk_adoption_test_param *param = test->param_value;
+	struct clk_unregister_parent *provider;
+	struct clk_hw *gate, *trigger;
+	struct clk *clk, *trigger_clk;
+
+	provider = kunit_kzalloc(test, sizeof(*provider), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, provider);
+	gate = kunit_kzalloc(test, sizeof(*gate), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, gate);
+	gate->init = CLK_HW_INIT("test-failed-adoption-gate", "test-failed-adoption-parent",
+				 &empty_clk_ops, param->flags);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, gate), 0);
+	clk = clk_hw_get_clk_kunit(test, gate, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+	KUNIT_ASSERT_EQ(test, clk_prepare_enable(clk), 0);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, clk_test_disable_unprepare, clk), 0);
+
+	if (param->fail_enable)
+		provider->enable_error = -EIO;
+	else
+		provider->prepare_error = -EIO;
+	provider->clock.rate = DUMMY_CLOCK_RATE_1;
+	provider->clock.hw.init = CLK_HW_INIT_NO_PARENT("test-failed-adoption-parent",
+						      &clk_unregister_parent_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register(NULL, &provider->clock.hw), 0);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, clk_test_unregister_hw,
+						      &provider->clock.hw), 0);
+	KUNIT_EXPECT_NULL(test, clk_hw_get_parent(gate));
+	KUNIT_EXPECT_EQ(test, provider->prepares, 0);
+	KUNIT_EXPECT_EQ(test, provider->enables, 0);
+	KUNIT_EXPECT_TRUE(test, clk_hw_is_prepared(gate));
+	KUNIT_EXPECT_TRUE(test, clk_hw_is_enabled(gate));
+
+	/* Unrelated registrations must not retry a known failing provider. */
+	provider->prepare_error = 0;
+	provider->enable_error = 0;
+	trigger = kunit_kzalloc(test, sizeof(*trigger), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, trigger);
+	trigger->init = CLK_HW_INIT_NO_PARENT("test-adoption-retry", &empty_clk_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, trigger), 0);
+	trigger_clk = clk_hw_get_clk_kunit(test, trigger, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, trigger_clk);
+	KUNIT_EXPECT_NULL(test, clk_hw_get_parent(gate));
+	if (param->flags & (CLK_SET_RATE_GATE | CLK_SET_PARENT_GATE)) {
+		/* Repair must not bypass protection for a different source. */
+		KUNIT_EXPECT_EQ(test, clk_set_parent(clk, trigger_clk), -EBUSY);
+		KUNIT_EXPECT_NULL(test, clk_hw_get_parent(gate));
+	}
+	if (replace) {
+		kunit_remove_action(test, clk_test_unregister_hw, &provider->clock.hw);
+		clk_hw_unregister(&provider->clock.hw);
+		provider->terminated = false;
+		provider->clock.hw.init = CLK_HW_INIT_NO_PARENT("test-failed-adoption-parent",
+							      &clk_unregister_parent_ops, 0);
+		KUNIT_ASSERT_EQ(test, clk_hw_register(NULL, &provider->clock.hw), 0);
+		KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, clk_test_unregister_hw,
+							      &provider->clock.hw), 0);
+	} else {
+		struct clk *provider_clk;
+		struct clk_mux_notifier n = {
+			.nb.notifier_call = clk_mux_notifier_callback,
+			.test = test,
+			.clk = clk,
+			.veto = true,
+		};
+
+		/* Explicit repair must predict rates and notify consumers. */
+		provider_clk = clk_hw_get_clk_kunit(test, &provider->clock.hw, NULL);
+		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, provider_clk);
+		KUNIT_ASSERT_EQ(test, clk_notifier_register(clk, &n.nb), 0);
+		KUNIT_EXPECT_EQ(test, clk_set_parent(clk, provider_clk), -EBUSY);
+		KUNIT_EXPECT_NULL(test, clk_hw_get_parent(gate));
+		KUNIT_EXPECT_EQ(test, provider->prepares, 0);
+		KUNIT_EXPECT_EQ(test, provider->enables, 0);
+		KUNIT_EXPECT_EQ(test, n.pre.count, 1);
+		KUNIT_EXPECT_EQ(test, n.pre.old_rate, 0);
+		KUNIT_EXPECT_EQ(test, n.pre.new_rate, DUMMY_CLOCK_RATE_1);
+		KUNIT_EXPECT_EQ(test, n.abort.count, 1);
+		KUNIT_EXPECT_EQ(test, n.post.count, 0);
+
+		n.veto = false;
+		KUNIT_EXPECT_EQ(test, clk_set_parent(clk, provider_clk), 0);
+		clk_notifier_unregister(clk, &n.nb);
+		KUNIT_EXPECT_EQ(test, n.pre.count, 2);
+		KUNIT_EXPECT_EQ(test, n.post.count, 1);
+		KUNIT_EXPECT_EQ(test, n.post.new_rate, DUMMY_CLOCK_RATE_1);
+		KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_1);
+	}
+	KUNIT_EXPECT_PTR_EQ(test, clk_hw_get_parent(gate), &provider->clock.hw);
+	KUNIT_EXPECT_EQ(test, provider->prepares, 1);
+	KUNIT_EXPECT_EQ(test, provider->enables, 1);
+
+	kunit_remove_action(test, clk_test_disable_unprepare, clk);
+	clk_disable_unprepare(clk);
+	KUNIT_EXPECT_EQ(test, provider->prepares, 0);
+	KUNIT_EXPECT_EQ(test, provider->enables, 0);
+}
+
+static void clk_mux_notifier_failed_adoption_test(struct kunit *test)
+{
+	clk_mux_notifier_failed_adoption_check(test, false);
+}
+
+static void clk_mux_notifier_failed_adoption_replacement_test(struct kunit *test)
+{
+	clk_mux_notifier_failed_adoption_check(test, true);
+}
+
+/* Explicit orphan adoption repair must propagate descendant runtime-PM errors. */
+static void clk_mux_notifier_explicit_adoption_pm_test(struct kunit *test)
+{
+	struct clk_unregister_parent *provider;
+	struct clk_mux_notifier gate_n = {
+		.nb.notifier_call = clk_mux_notifier_callback,
+		.test = test,
+	};
+	struct clk_mux_notifier div_n = {
+		.nb.notifier_call = clk_mux_notifier_callback,
+		.test = test,
+	};
+	struct clk_fixed_factor *div;
+	struct clk_hw *gate;
+	struct device *dev;
+	struct clk *clk, *div_clk, *provider_clk;
+	int ret;
+
+	if (!IS_ENABLED(CONFIG_PM)) {
+		kunit_skip(test, "requires runtime PM");
+		return;
+	}
+
+	provider = kunit_kzalloc(test, sizeof(*provider), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, provider);
+	gate = kunit_kzalloc(test, sizeof(*gate), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, gate);
+	gate->init = CLK_HW_INIT("test-explicit-adopt-gate", "test-explicit-adopt-parent",
+				 &empty_clk_ops, CLK_SET_PARENT_GATE);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, gate), 0);
+	clk = clk_hw_get_clk_kunit(test, gate, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+	KUNIT_ASSERT_EQ(test, clk_prepare_enable(clk), 0);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, clk_test_disable_unprepare, clk), 0);
+
+	dev = kunit_device_register(test, "clk-explicit-adopt-pm");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, dev);
+	KUNIT_ASSERT_EQ(test, devm_pm_runtime_enable(dev), 0);
+	div = kunit_kzalloc(test, sizeof(*div), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, div);
+	div->mult = 1;
+	div->div = 2;
+	div->hw.init = CLK_HW_INIT_HW("test-explicit-adopt-div", gate,
+				      &clk_fixed_factor_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, dev, &div->hw), 0);
+	div_clk = clk_hw_get_clk_kunit(test, &div->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, div_clk);
+
+	provider->prepare_error = -EIO;
+	provider->clock.rate = DUMMY_CLOCK_RATE_1;
+	provider->clock.hw.init = CLK_HW_INIT_NO_PARENT("test-explicit-adopt-parent",
+							&clk_unregister_parent_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register(NULL, &provider->clock.hw), 0);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, clk_test_unregister_hw,
+							&provider->clock.hw), 0);
+	provider_clk = clk_hw_get_clk_kunit(test, &provider->clock.hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, provider_clk);
+	KUNIT_EXPECT_NULL(test, clk_hw_get_parent(gate));
+	provider->prepare_error = 0;
+
+	gate_n.clk = clk;
+	div_n.clk = div_clk;
+	KUNIT_ASSERT_EQ(test, clk_notifier_register(clk, &gate_n.nb), 0);
+	ret = clk_notifier_register(div_clk, &div_n.nb);
+	if (!ret) {
+		clk_test_fail_pm(test, dev);
+		KUNIT_EXPECT_EQ(test, clk_set_parent(clk, provider_clk), -EACCES);
+		clk_test_fail_pm(test, NULL);
+		KUNIT_EXPECT_NULL(test, clk_hw_get_parent(gate));
+		KUNIT_EXPECT_EQ(test, provider->prepares, 0);
+		KUNIT_EXPECT_EQ(test, clk_get_rate(div_clk), 0);
+		KUNIT_EXPECT_EQ(test, gate_n.pre.count, 1);
+		KUNIT_EXPECT_EQ(test, gate_n.abort.count, 1);
+		KUNIT_EXPECT_EQ(test, div_n.pre.count, 0);
+
+		KUNIT_EXPECT_EQ(test, clk_set_parent(clk, provider_clk), 0);
+		KUNIT_EXPECT_PTR_EQ(test, clk_hw_get_parent(gate), &provider->clock.hw);
+		KUNIT_EXPECT_EQ(test, clk_get_rate(div_clk), DUMMY_CLOCK_RATE_1 / 2);
+		KUNIT_EXPECT_EQ(test, gate_n.post.count, 1);
+		KUNIT_EXPECT_EQ(test, div_n.post.count, 1);
+		KUNIT_EXPECT_EQ(test, div_n.post.new_rate, DUMMY_CLOCK_RATE_1 / 2);
+		clk_notifier_unregister(div_clk, &div_n.nb);
+	}
+	clk_notifier_unregister(clk, &gate_n.nb);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	kunit_remove_action(test, clk_test_disable_unprepare, clk);
+	clk_disable_unprepare(clk);
+	KUNIT_EXPECT_EQ(test, provider->prepares, 0);
+	KUNIT_EXPECT_EQ(test, provider->enables, 0);
+}
+
+/* Only replacing or adopting the failed source may clear suppression. */
+static void clk_mux_notifier_adoption_identity_check(struct kunit *test, bool evict)
+{
+	static const char * const parents[] = { "adoption-selected", "adoption-unused" };
+	struct clk_unregister_parent *provider;
+	struct clk_multiple_parent_ctx *mux;
+	struct clk_hw *unused, *trigger;
+	struct clk *clk, *unused_clk, *provider_clk;
+
+	unused = kunit_kzalloc(test, sizeof(*unused), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, unused);
+	unused->init = CLK_HW_INIT_NO_PARENT(parents[1], &empty_clk_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register(NULL, unused), 0);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, clk_test_unregister_hw, unused), 0);
+	mux = kunit_kzalloc(test, sizeof(*mux), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, mux);
+	mux->hw.init = CLK_HW_INIT_PARENTS("adoption-identity", parents,
+					 &clk_multiple_parents_mux_ops,
+					 evict ? CLK_SET_PARENT_GATE : 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &mux->hw), 0);
+	clk = clk_hw_get_clk_kunit(test, &mux->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+	KUNIT_ASSERT_EQ(test, clk_prepare_enable(clk), 0);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, clk_test_disable_unprepare, clk), 0);
+
+	provider = kunit_kzalloc(test, sizeof(*provider), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, provider);
+	provider->prepare_error = -EIO;
+	provider->clock.rate = DUMMY_CLOCK_RATE_1;
+	provider->clock.hw.init = CLK_HW_INIT_NO_PARENT(parents[0], &clk_unregister_parent_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &provider->clock.hw), 0);
+	provider_clk = clk_hw_get_clk_kunit(test, &provider->clock.hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, provider_clk);
+	KUNIT_EXPECT_NULL(test, clk_hw_get_parent(&mux->hw));
+	unused_clk = clk_hw_get_clk(unused, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, unused_clk);
+	KUNIT_EXPECT_TRUE(test, clk_has_parent(clk, unused_clk));
+	if (evict) {
+		/* Gated repair must not allow switching to another valid parent. */
+		KUNIT_EXPECT_EQ(test, clk_set_parent(clk, unused_clk), -EBUSY);
+		KUNIT_EXPECT_NULL(test, clk_hw_get_parent(&mux->hw));
+		clk_put(unused_clk);
+		kunit_remove_action(test, clk_test_unregister_hw, unused);
+		clk_hw_unregister(unused);
+	} else {
+		mux->fail_set_parent = true;
+		KUNIT_EXPECT_EQ(test, clk_set_parent(clk, unused_clk), -EIO);
+		KUNIT_EXPECT_NULL(test, clk_hw_get_parent(&mux->hw));
+		KUNIT_EXPECT_EQ(test, mux->current_parent, 0);
+		mux->fail_set_parent = false;
+		clk_put(unused_clk);
+	}
+
+	provider->prepare_error = 0;
+	trigger = kunit_kzalloc(test, sizeof(*trigger), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, trigger);
+	trigger->init = CLK_HW_INIT_NO_PARENT("adoption-unrelated", &empty_clk_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, trigger), 0);
+	KUNIT_EXPECT_NULL(test, clk_hw_get_parent(&mux->hw));
+	KUNIT_EXPECT_EQ(test, provider->prepares, 0);
+	/* Explicit repair must attach without invoking ops->set_parent(). */
+	mux->fail_set_parent = true;
+	KUNIT_EXPECT_EQ(test, clk_set_parent(clk, provider_clk), 0);
+	mux->fail_set_parent = false;
+	KUNIT_EXPECT_PTR_EQ(test, clk_hw_get_parent(&mux->hw), &provider->clock.hw);
+	KUNIT_EXPECT_EQ(test, provider->prepares, 1);
+	KUNIT_EXPECT_EQ(test, provider->enables, 1);
+	kunit_remove_action(test, clk_test_disable_unprepare, clk);
+	clk_disable_unprepare(clk);
+	KUNIT_EXPECT_EQ(test, provider->prepares, 0);
+	KUNIT_EXPECT_EQ(test, provider->enables, 0);
+}
+
+static void clk_mux_notifier_adoption_evict_unused_test(struct kunit *test)
+{
+	clk_mux_notifier_adoption_identity_check(test, true);
+}
+
+static void clk_mux_notifier_adoption_rollback_test(struct kunit *test)
+{
+	clk_mux_notifier_adoption_identity_check(test, false);
+}
+
+static void clk_mux_notifier_failed_migration_test(struct kunit *test)
+{
+	static const char * const parents[] = { "test-migration-old", "test-migration-new" };
+	const struct clk_adoption_test_param *param = test->param_value;
+	struct clk_unregister_parent *provider;
+	struct clk_multiple_parent_ctx *mux;
+	struct clk_mux_notifier n = {
+		.nb.notifier_call = clk_mux_notifier_callback,
+		.test = test,
+	};
+	struct clk *clk, *old_parent_clk, *parent_clk;
+	int i;
+
+	provider = kunit_kcalloc(test, 2, sizeof(*provider), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, provider);
+	for (i = 0; i < 2; i++) {
+		provider[i].clock.rate = i ? DUMMY_CLOCK_RATE_2 : DUMMY_CLOCK_RATE_1;
+		provider[i].clock.hw.init = CLK_HW_INIT_NO_PARENT(parents[i],
+							      &clk_unregister_parent_ops, 0);
+		KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &provider[i].clock.hw), 0);
+	}
+	mux = kunit_kzalloc(test, sizeof(*mux), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, mux);
+	mux->hw.init = CLK_HW_INIT_PARENTS("test-failed-migration", parents,
+					    &clk_multiple_parents_mux_ops, param->flags);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &mux->hw), 0);
+	clk = clk_hw_get_clk_kunit(test, &mux->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+	old_parent_clk = clk_hw_get_clk_kunit(test, &provider[0].clock.hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, old_parent_clk);
+	parent_clk = clk_hw_get_clk_kunit(test, &provider[1].clock.hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent_clk);
+	KUNIT_ASSERT_EQ(test, clk_prepare_enable(clk), 0);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, clk_test_disable_unprepare, clk), 0);
+	n.clk = clk;
+	KUNIT_ASSERT_EQ(test, clk_notifier_register(clk, &n.nb), 0);
+
+	if (param->fail_enable)
+		provider[1].enable_error = -EIO;
+	else
+		provider[1].prepare_error = -EIO;
+	KUNIT_EXPECT_EQ(test, clk_set_parent(clk, parent_clk), -EIO);
+	KUNIT_EXPECT_EQ(test, clk_set_rate(clk, DUMMY_CLOCK_RATE_2), -EIO);
+	KUNIT_EXPECT_EQ(test, mux->current_parent, 0);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, n.pre.count, 2);
+	KUNIT_EXPECT_EQ(test, n.abort.count, 2);
+	KUNIT_EXPECT_EQ(test, n.post.count, 0);
+	KUNIT_EXPECT_EQ(test, provider[0].prepares, 1);
+	KUNIT_EXPECT_EQ(test, provider[0].enables, 1);
+	KUNIT_EXPECT_EQ(test, provider[1].prepares, 0);
+	KUNIT_EXPECT_EQ(test, provider[1].enables, 0);
+	provider[1].prepare_error = 0;
+	provider[1].enable_error = 0;
+	KUNIT_EXPECT_EQ(test, clk_set_parent(clk, parent_clk), 0);
+	KUNIT_EXPECT_EQ(test, mux->current_parent, 1);
+	KUNIT_EXPECT_EQ(test, n.post.count, 1);
+	KUNIT_EXPECT_EQ(test, provider[0].prepares, 0);
+	KUNIT_EXPECT_EQ(test, provider[0].enables, 0);
+	KUNIT_EXPECT_EQ(test, provider[1].prepares, 1);
+	KUNIT_EXPECT_EQ(test, provider[1].enables, 1);
+	/* Repeat from the old parent to test rate-driven recovery independently. */
+	KUNIT_EXPECT_EQ(test, clk_set_parent(clk, old_parent_clk), 0);
+	if (param->fail_enable)
+		provider[1].enable_error = -EIO;
+	else
+		provider[1].prepare_error = -EIO;
+	KUNIT_EXPECT_EQ(test, clk_set_rate(clk, DUMMY_CLOCK_RATE_2), -EIO);
+	KUNIT_EXPECT_EQ(test, mux->current_parent, 0);
+	KUNIT_EXPECT_EQ(test, provider[0].prepares, 1);
+	KUNIT_EXPECT_EQ(test, provider[0].enables, 1);
+	KUNIT_EXPECT_EQ(test, provider[1].prepares, 0);
+	KUNIT_EXPECT_EQ(test, provider[1].enables, 0);
+	provider[1].prepare_error = 0;
+	provider[1].enable_error = 0;
+	KUNIT_EXPECT_EQ(test, clk_set_rate(clk, DUMMY_CLOCK_RATE_2), 0);
+	KUNIT_EXPECT_EQ(test, mux->current_parent, 1);
+	KUNIT_EXPECT_EQ(test, n.post.count, 3);
+	KUNIT_EXPECT_EQ(test, provider[0].prepares, 0);
+	KUNIT_EXPECT_EQ(test, provider[0].enables, 0);
+	KUNIT_EXPECT_EQ(test, provider[1].prepares, 1);
+	KUNIT_EXPECT_EQ(test, provider[1].enables, 1);
+	clk_notifier_unregister(clk, &n.nb);
+}
+
+struct clk_shared_migration_mux {
+	struct clk_multiple_parent_ctx mux;
+	unsigned int set_rate_calls;
+};
+
+struct clk_shared_migration_child {
+	struct clk_hw hw;
+	unsigned int set_rate_calls;
+};
+
+static int clk_shared_migration_determine_rate(struct clk_hw *hw,
+					       struct clk_rate_request *req)
+{
+	req->best_parent_hw = clk_hw_get_parent_by_index(hw, 1);
+	req->best_parent_rate = req->rate;
+	req->rate = req->rate / 2;
+	return 0;
+}
+
+static int clk_shared_migration_set_rate(struct clk_hw *hw, unsigned long rate,
+					 unsigned long parent_rate)
+{
+	struct clk_shared_migration_mux *ctx =
+		container_of(hw, typeof(*ctx), mux.hw);
+
+	ctx->set_rate_calls++;
+	return 0;
+}
+
+static const struct clk_ops clk_shared_migration_mux_ops = {
+	.get_parent = clk_multiple_parents_mux_get_parent,
+	.set_parent = clk_multiple_parents_mux_set_parent,
+	.determine_rate = clk_shared_migration_determine_rate,
+	.set_rate = clk_shared_migration_set_rate,
+};
+
+static int clk_shared_migration_child_set_rate(struct clk_hw *hw,
+					       unsigned long rate,
+					       unsigned long parent_rate)
+{
+	struct clk_shared_migration_child *child =
+		container_of(hw, typeof(*child), hw);
+
+	child->set_rate_calls++;
+	return 0;
+}
+
+static const struct clk_ops clk_shared_migration_child_ops = {
+	.set_rate = clk_shared_migration_child_set_rate,
+};
+
+static const struct clk_ops clk_unregister_passthrough_ops = {
+	.prepare = clk_unregister_parent_prepare,
+	.unprepare = clk_unregister_parent_unprepare,
+	.enable = clk_unregister_parent_enable,
+	.disable = clk_unregister_parent_disable,
+	.terminate = clk_unregister_parent_terminate,
+};
+
+static const struct clk_shared_migration_param {
+	const char *desc;
+	bool new_parent_first;
+	bool fail_enable;
+} clk_shared_migration_params[] = {
+	{ .desc = "old parent first, prepare failure" },
+	{ .desc = "new parent first, prepare failure", .new_parent_first = true },
+	{ .desc = "old parent first, enable failure", .fail_enable = true },
+	{ .desc = "new parent first, enable failure", .new_parent_first = true,
+	  .fail_enable = true },
+};
+KUNIT_ARRAY_PARAM_DESC(clk_shared_migration, clk_shared_migration_params, desc)
+
+/*
+ * When old and proposed parents share an adjustable ancestor and acquiring the
+ * proposed parent fails, the surviving subtree must refresh against the old
+ * parent's live rate in both sibling traversal orders without applying rates
+ * planned for the failed parent.
+ */
+static void clk_mux_notifier_shared_ancestor_failed_migration_test(struct kunit *test)
+{
+	static const char * const parents[] = {
+		"test-shared-mig-old", "test-shared-mig-new"
+	};
+	const struct clk_shared_migration_param *param = test->param_value;
+	struct clk_dummy_context *top;
+	struct clk_unregister_parent *branch;
+	struct clk_shared_migration_mux *mux;
+	struct clk_shared_migration_child *child;
+	struct clk_mux_notifier mux_n = {
+		.nb.notifier_call = clk_mux_notifier_callback,
+		.test = test,
+	};
+	struct clk_mux_notifier child_n = {
+		.nb.notifier_call = clk_mux_notifier_callback,
+		.test = test,
+	};
+	struct clk *top_clk, *mux_clk, *child_clk;
+	int first = param->new_parent_first ? 0 : 1;
+	int second = 1 - first;
+	int ret;
+
+	top = kunit_kzalloc(test, sizeof(*top), GFP_KERNEL);
+	branch = kunit_kcalloc(test, 2, sizeof(*branch), GFP_KERNEL);
+	mux = kunit_kzalloc(test, sizeof(*mux), GFP_KERNEL);
+	child = kunit_kzalloc(test, sizeof(*child), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, top);
+	KUNIT_ASSERT_NOT_NULL(test, branch);
+	KUNIT_ASSERT_NOT_NULL(test, mux);
+	KUNIT_ASSERT_NOT_NULL(test, child);
+
+	top->rate = DUMMY_CLOCK_RATE_1;
+	top->hw.init = CLK_HW_INIT_NO_PARENT("test-shared-mig-top",
+					     &clk_dummy_rate_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &top->hw), 0);
+
+	/* hlist_add_head visits the second-registered branch first. */
+	branch[first].clock.hw.init = CLK_HW_INIT_HW(parents[first], &top->hw,
+						     &clk_unregister_passthrough_ops,
+						     CLK_SET_RATE_PARENT);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &branch[first].clock.hw), 0);
+	branch[second].clock.hw.init = CLK_HW_INIT_HW(parents[second], &top->hw,
+						      &clk_unregister_passthrough_ops,
+						      CLK_SET_RATE_PARENT);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &branch[second].clock.hw), 0);
+
+	mux->mux.hw.init = CLK_HW_INIT_PARENTS("test-shared-mig-mux", parents,
+					       &clk_shared_migration_mux_ops,
+					       CLK_SET_RATE_PARENT);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &mux->mux.hw), 0);
+	child->hw.init = CLK_HW_INIT_HW("test-shared-mig-child", &mux->mux.hw,
+					&clk_shared_migration_child_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &child->hw), 0);
+
+	top_clk = clk_hw_get_clk_kunit(test, &top->hw, NULL);
+	mux_clk = clk_hw_get_clk_kunit(test, &mux->mux.hw, NULL);
+	child_clk = clk_hw_get_clk_kunit(test, &child->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, top_clk);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, mux_clk);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child_clk);
+	KUNIT_ASSERT_EQ(test, clk_prepare_enable(child_clk), 0);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, clk_test_disable_unprepare,
+							child_clk), 0);
+
+	mux_n.clk = mux_clk;
+	child_n.clk = child_clk;
+	KUNIT_ASSERT_EQ(test, clk_notifier_register(mux_clk, &mux_n.nb), 0);
+	ret = clk_notifier_register(child_clk, &child_n.nb);
+	if (!ret) {
+		if (param->fail_enable)
+			branch[1].enable_error = -EIO;
+		else
+			branch[1].prepare_error = -EIO;
+
+		KUNIT_EXPECT_EQ(test, clk_set_rate(mux_clk, DUMMY_CLOCK_RATE_2), -EIO);
+		KUNIT_EXPECT_EQ(test, mux->mux.current_parent, 0);
+		KUNIT_EXPECT_EQ(test, clk_get_rate(top_clk), DUMMY_CLOCK_RATE_2);
+		KUNIT_EXPECT_EQ(test, clk_get_rate(mux_clk), DUMMY_CLOCK_RATE_2);
+		KUNIT_EXPECT_EQ(test, clk_get_rate(child_clk), DUMMY_CLOCK_RATE_2);
+		KUNIT_EXPECT_EQ(test, mux->set_rate_calls, 0);
+		KUNIT_EXPECT_EQ(test, child->set_rate_calls, 0);
+		KUNIT_EXPECT_EQ(test, mux_n.pre.count, 1);
+		KUNIT_EXPECT_EQ(test, mux_n.post.count, 1);
+		KUNIT_EXPECT_EQ(test, mux_n.abort.count, 0);
+		KUNIT_EXPECT_EQ(test, child_n.pre.count, 1);
+		KUNIT_EXPECT_EQ(test, child_n.post.count, 1);
+		KUNIT_EXPECT_EQ(test, child_n.abort.count, 0);
+		KUNIT_EXPECT_EQ(test, branch[0].prepares, 1);
+		KUNIT_EXPECT_EQ(test, branch[0].enables, 1);
+		KUNIT_EXPECT_EQ(test, branch[1].prepares, 0);
+		KUNIT_EXPECT_EQ(test, branch[1].enables, 0);
+
+		clk_notifier_unregister(child_clk, &child_n.nb);
+	}
+	clk_notifier_unregister(mux_clk, &mux_n.nb);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+}
+
+/*
+ * A failing migration on an unchanged parent must still detach planned
+ * migrations deeper in its subtree so those clocks refresh against their own
+ * changing surviving parents instead of receiving stale ABORT notifications.
+ */
+static void clk_mux_notifier_chained_failed_migration_test(struct kunit *test)
+{
+	static const char * const mux1_parents[] = {
+		"test-chain-mig-root", "test-chain-mig-new"
+	};
+	static const char * const mux2_parents[] = {
+		"test-chain-mig-old2", "test-chain-mig-mid"
+	};
+	const struct clk_shared_migration_param *param = test->param_value;
+	struct clk_dummy_context *top, *root;
+	struct clk_unregister_parent *branch;
+	struct clk_shared_migration_mux *mux1, *mux2;
+	struct clk_hw *mid;
+	struct clk_mux_notifier mux1_n = {
+		.nb.notifier_call = clk_mux_notifier_callback,
+		.test = test,
+	};
+	struct clk_mux_notifier mux2_n = {
+		.nb.notifier_call = clk_mux_notifier_callback,
+		.test = test,
+	};
+	struct clk *top_clk, *mux1_clk, *mux2_clk;
+	int first = param->new_parent_first ? 0 : 1;
+	int second = 1 - first;
+	int ret;
+
+	top = kunit_kzalloc(test, sizeof(*top), GFP_KERNEL);
+	root = kunit_kzalloc(test, sizeof(*root), GFP_KERNEL);
+	branch = kunit_kcalloc(test, 2, sizeof(*branch), GFP_KERNEL);
+	mux1 = kunit_kzalloc(test, sizeof(*mux1), GFP_KERNEL);
+	mux2 = kunit_kzalloc(test, sizeof(*mux2), GFP_KERNEL);
+	mid = kunit_kzalloc(test, sizeof(*mid), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, top);
+	KUNIT_ASSERT_NOT_NULL(test, root);
+	KUNIT_ASSERT_NOT_NULL(test, branch);
+	KUNIT_ASSERT_NOT_NULL(test, mux1);
+	KUNIT_ASSERT_NOT_NULL(test, mux2);
+	KUNIT_ASSERT_NOT_NULL(test, mid);
+
+	top->rate = DUMMY_CLOCK_RATE_1;
+	top->hw.init = CLK_HW_INIT_NO_PARENT("test-chain-mig-top",
+					     &clk_dummy_rate_ops, 0);
+	root->rate = DUMMY_CLOCK_RATE_1;
+	root->hw.init = CLK_HW_INIT_NO_PARENT("test-chain-mig-root",
+					      &clk_dummy_rate_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &top->hw), 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &root->hw), 0);
+
+	/* branch[0] = old2 (mux2's old parent), branch[1] = new (mux1's target). */
+	branch[first].clock.hw.init = CLK_HW_INIT_HW(first ? "test-chain-mig-new" :
+							     "test-chain-mig-old2",
+						     &top->hw,
+						     &clk_unregister_passthrough_ops,
+						     CLK_SET_RATE_PARENT);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &branch[first].clock.hw), 0);
+	branch[second].clock.hw.init = CLK_HW_INIT_HW(second ? "test-chain-mig-new" :
+							       "test-chain-mig-old2",
+						      &top->hw,
+						      &clk_unregister_passthrough_ops,
+						      CLK_SET_RATE_PARENT);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &branch[second].clock.hw), 0);
+
+	mux1->mux.hw.init = CLK_HW_INIT_PARENTS("test-chain-mig-mux1", mux1_parents,
+						&clk_shared_migration_mux_ops,
+						CLK_SET_RATE_PARENT);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &mux1->mux.hw), 0);
+	mid->init = CLK_HW_INIT_HW("test-chain-mig-mid", &mux1->mux.hw,
+				   &empty_clk_ops, CLK_SET_RATE_PARENT);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, mid), 0);
+	mux2->mux.hw.init = CLK_HW_INIT_PARENTS("test-chain-mig-mux2", mux2_parents,
+						&clk_shared_migration_mux_ops,
+						CLK_SET_RATE_PARENT);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &mux2->mux.hw), 0);
+
+	top_clk = clk_hw_get_clk_kunit(test, &top->hw, NULL);
+	mux1_clk = clk_hw_get_clk_kunit(test, &mux1->mux.hw, NULL);
+	mux2_clk = clk_hw_get_clk_kunit(test, &mux2->mux.hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, top_clk);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, mux1_clk);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, mux2_clk);
+	KUNIT_ASSERT_EQ(test, clk_prepare_enable(mux1_clk), 0);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, clk_test_disable_unprepare,
+							mux1_clk), 0);
+	KUNIT_ASSERT_EQ(test, clk_prepare_enable(mux2_clk), 0);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, clk_test_disable_unprepare,
+							mux2_clk), 0);
+
+	mux1_n.clk = mux1_clk;
+	mux2_n.clk = mux2_clk;
+	KUNIT_ASSERT_EQ(test, clk_notifier_register(mux1_clk, &mux1_n.nb), 0);
+	ret = clk_notifier_register(mux2_clk, &mux2_n.nb);
+	if (!ret) {
+		if (param->fail_enable)
+			branch[1].enable_error = -EIO;
+		else
+			branch[1].prepare_error = -EIO;
+
+		KUNIT_EXPECT_EQ(test, clk_set_rate(mux2_clk, DUMMY_CLOCK_RATE_2), -EIO);
+		KUNIT_EXPECT_EQ(test, clk_get_rate(top_clk), DUMMY_CLOCK_RATE_2);
+		KUNIT_EXPECT_EQ(test, mux1->mux.current_parent, 0);
+		KUNIT_EXPECT_EQ(test, mux2->mux.current_parent, 0);
+		KUNIT_EXPECT_EQ(test, clk_get_rate(mux1_clk), DUMMY_CLOCK_RATE_1);
+		KUNIT_EXPECT_EQ(test, clk_get_rate(mux2_clk), DUMMY_CLOCK_RATE_2);
+		KUNIT_EXPECT_EQ(test, mux1->set_rate_calls, 0);
+		KUNIT_EXPECT_EQ(test, mux2->set_rate_calls, 0);
+		/* mux1 stayed on unchanged root -> ABORT; mux2 stayed on changed old2 -> POST. */
+		KUNIT_EXPECT_EQ(test, mux1_n.pre.count, 1);
+		KUNIT_EXPECT_EQ(test, mux1_n.post.count, 0);
+		KUNIT_EXPECT_EQ(test, mux1_n.abort.count, 1);
+		KUNIT_EXPECT_EQ(test, mux2_n.pre.count, 1);
+		KUNIT_EXPECT_EQ(test, mux2_n.post.count, 1);
+		KUNIT_EXPECT_EQ(test, mux2_n.abort.count, 0);
+
+		clk_notifier_unregister(mux2_clk, &mux2_n.nb);
+	}
+	clk_notifier_unregister(mux1_clk, &mux1_n.nb);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+}
+
+/* A failed detach must release the old parent's inherited references. */
+static void clk_mux_notifier_unregister_pm_test(struct kunit *test)
+{
+	const struct clk_unregister_test_param *param = test->param_value;
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_unregister_parent *provider;
+	struct clk_dummy_context *parent;
+	struct clk_fixed_factor *div;
+	struct clk_hw *gate, *trigger;
+	struct clk_mux_notifier n = {
+		.nb.notifier_call = clk_mux_notifier_callback,
+		.test = test,
+	};
+	struct device *dev, *parent_dev;
+	struct clk *clk, *gate_clk;
+	bool prepared = false, enabled = false, exclusive = false;
+	int ret;
+
+	if (!IS_ENABLED(CONFIG_PM)) {
+		kunit_skip(test, "requires runtime PM");
+		return;
+	}
+	provider = kunit_kzalloc(test, sizeof(*provider), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, provider);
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
+	gate = kunit_kzalloc(test, sizeof(*gate), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, gate);
+	gate->init = CLK_HW_INIT("test-removed-gate", "test-removed-parent",
+				 &empty_clk_ops, param->flags);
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
+	trigger = kunit_kzalloc(test, sizeof(*trigger), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, trigger);
+	trigger->init = CLK_HW_INIT_NO_PARENT("test-after-parent-removal", &empty_clk_ops, 0);
+	n.clk = clk;
+	KUNIT_ASSERT_EQ(test, clk_notifier_register(clk, &n.nb), 0);
+
+	ctx->tracked_pm_dev = parent_dev;
+	if (param->prepared) {
+		ret = clk_prepare(gate_clk);
+		KUNIT_EXPECT_EQ(test, ret, 0);
+		if (ret)
+			goto out;
+		prepared = true;
+	}
+	if (param->enabled) {
+		ret = clk_enable(gate_clk);
+		KUNIT_EXPECT_EQ(test, ret, 0);
+		if (ret)
+			goto out;
+		enabled = true;
+	}
+	if (param->exclusive) {
+		ret = clk_rate_exclusive_get(gate_clk);
+		KUNIT_EXPECT_EQ(test, ret, 0);
+		if (ret)
+			goto out;
+		exclusive = true;
+	}
+	KUNIT_EXPECT_EQ(test, clk_hw_is_prepared(&parent->hw), param->prepared);
+	KUNIT_EXPECT_EQ(test, clk_hw_is_enabled(&parent->hw), param->enabled);
+	KUNIT_EXPECT_EQ(test, ctx->pm_refs, param->prepared ? 1 : 0);
+
+	clk_test_fail_pm(test, dev);
+	kunit_remove_action(test, clk_test_unregister_hw, &parent->hw);
+	clk_hw_unregister(&parent->hw);
+	clk_test_fail_pm(test, NULL);
+	KUNIT_EXPECT_EQ(test, ctx->pm_refs, 0);
+	/* Force a fresh orphan lookup before the managed gate is removed. */
+	KUNIT_EXPECT_EQ(test, clk_hw_register_kunit(test, NULL, trigger), 0);
+	KUNIT_EXPECT_NULL(test, clk_hw_get_parent(gate));
+	KUNIT_EXPECT_EQ(test, n.pre.count, 0);
+	KUNIT_EXPECT_EQ(test, n.post.count, 1);
+	KUNIT_EXPECT_EQ(test, n.guard.cookie, 0);
+	KUNIT_EXPECT_TRUE(test, provider->terminated);
+	KUNIT_EXPECT_FALSE(test, provider->late_call);
+	KUNIT_EXPECT_EQ(test, provider->prepares, 0);
+	KUNIT_EXPECT_EQ(test, provider->enables, 0);
+	KUNIT_EXPECT_EQ(test, clk_hw_is_prepared(gate), param->prepared);
+	KUNIT_EXPECT_EQ(test, clk_hw_is_enabled(gate), param->enabled);
+out:
+	if (exclusive)
+		clk_rate_exclusive_put(gate_clk);
+	if (enabled)
+		clk_disable(gate_clk);
+	if (prepared)
+		clk_unprepare(gate_clk);
+	ctx->tracked_pm_dev = NULL;
+	clk_notifier_unregister(clk, &n.nb);
+}
+
+/* Two local votes propagate as one, including across a replacement. */
+static void clk_mux_notifier_protected_orphan_test(struct kunit *test)
+{
+	struct clk_dummy_context parent = { .rate = DUMMY_CLOCK_RATE_1 };
+	struct clk_hw *gate;
+	struct clk *clk;
+	int i, ret;
+
+	gate = kunit_kzalloc(test, sizeof(*gate), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, gate);
+	gate->init = CLK_HW_INIT("test-protected-gate", "test-late-parent",
+				 &empty_clk_ops, CLK_SET_RATE_GATE);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, gate), 0);
+	clk = clk_hw_get_clk_kunit(test, gate, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+	KUNIT_ASSERT_EQ(test, clk_prepare(clk), 0);
+	KUNIT_EXPECT_EQ(test, clk_rate_exclusive_get(clk), 0);
+	for (i = 0; i < 2; i++) {
+		struct clk *parent_clk;
+
+		parent.hw.init = CLK_HW_INIT_NO_PARENT("test-late-parent",
+						       &clk_dummy_rate_ops, 0);
+		ret = clk_hw_register(NULL, &parent.hw);
+		KUNIT_EXPECT_EQ(test, ret, 0);
+		if (ret)
+			break;
+		parent_clk = clk_hw_get_clk(&parent.hw, NULL);
+		KUNIT_EXPECT_FALSE(test, IS_ERR_OR_NULL(parent_clk));
+		KUNIT_EXPECT_PTR_EQ(test, clk_hw_get_parent(gate), &parent.hw);
+		if (!IS_ERR_OR_NULL(parent_clk)) {
+			KUNIT_EXPECT_EQ(test, clk_set_rate(parent_clk, DUMMY_CLOCK_RATE_2),
+					-EBUSY);
+			if (i) {
+				clk_rate_exclusive_put(clk);
+				KUNIT_EXPECT_EQ(test,
+						clk_set_rate(parent_clk, DUMMY_CLOCK_RATE_2),
+						-EBUSY);
+				clk_unprepare(clk);
+				KUNIT_EXPECT_EQ(test,
+						clk_set_rate(parent_clk, DUMMY_CLOCK_RATE_2), 0);
+			}
+			clk_put(parent_clk);
+		} else if (i) {
+			clk_rate_exclusive_put(clk);
+			clk_unprepare(clk);
+		}
+		clk_hw_unregister(&parent.hw);
+		KUNIT_EXPECT_NULL(test, clk_hw_get_parent(gate));
+	}
+	if (ret) {
+		clk_rate_exclusive_put(clk);
+		clk_unprepare(clk);
+	}
+}
+
+struct clk_detach_test_ctx {
+	struct notifier_block nb;
+	struct clk_hw *child;
+	struct clk_hw *sibling;
+	struct clk_hw *survivor;
+	struct clk_hw *incoming;
+	struct clk_hw *old_parent;
+	bool inserted;
+};
+
+static int clk_move_on_detach(struct notifier_block *nb, unsigned long action, void *data)
+{
+	struct clk_detach_test_ctx *ctx = container_of(nb, typeof(*ctx), nb);
+
+	if (action != PRE_RATE_CHANGE)
+		return NOTIFY_OK;
+
+	clk_hw_reparent(ctx->sibling, ctx->survivor);
+	clk_hw_reparent(ctx->child, ctx->survivor);
+	clk_hw_reparent(ctx->incoming, ctx->old_parent);
+	ctx->inserted = clk_hw_get_parent(ctx->incoming) == ctx->old_parent;
+	return NOTIFY_BAD;
+}
+
+/* Both the current and the next link can change during a vetoed detach. */
+static void clk_mux_notifier_move_on_detach_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_dummy_context parent = { .rate = DUMMY_CLOCK_RATE_1 };
+	struct clk_hw *unrelated;
+	struct clk_detach_test_ctx move = {
+		.nb.notifier_call = clk_move_on_detach,
+		.survivor = &ctx->mux_ctx.parents_ctx[1].hw,
+	};
+	struct clk *child_clk;
+	int ret;
+
+	move.child = kunit_kzalloc(test, sizeof(*move.child), GFP_KERNEL);
+	move.sibling = kunit_kzalloc(test, sizeof(*move.sibling), GFP_KERNEL);
+	move.incoming = kunit_kzalloc(test, sizeof(*move.incoming), GFP_KERNEL);
+	unrelated = kunit_kzalloc(test, sizeof(*unrelated), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, move.child);
+	KUNIT_ASSERT_NOT_NULL(test, move.sibling);
+	KUNIT_ASSERT_NOT_NULL(test, move.incoming);
+	KUNIT_ASSERT_NOT_NULL(test, unrelated);
+	move.child->init = CLK_HW_INIT("test-first", "test-detach", &empty_clk_ops, 0);
+	move.sibling->init = CLK_HW_INIT("test-next", "test-detach", &empty_clk_ops, 0);
+	/*
+	 * Start orphaned. Only the PRE callback attaches this clock, and
+	 * unrelated registrations cannot readopt it after detachment.
+	 */
+	move.incoming->init = CLK_HW_INIT("test-incoming", "test-detach-missing",
+					  &empty_clk_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, move.child), 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, move.sibling), 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, move.incoming), 0);
+	child_clk = clk_hw_get_clk_kunit(test, move.child, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child_clk);
+	parent.hw.init = CLK_HW_INIT_NO_PARENT("test-detach", &clk_dummy_rate_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register(NULL, &parent.hw), 0);
+	move.old_parent = &parent.hw;
+	ret = clk_notifier_register(child_clk, &move.nb);
+	clk_hw_unregister(&parent.hw);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	clk_notifier_unregister(child_clk, &move.nb);
+	unrelated->init = CLK_HW_INIT_NO_PARENT("test-detach-unrelated", &empty_clk_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, unrelated), 0);
+	KUNIT_EXPECT_PTR_EQ(test, clk_hw_get_parent(move.child), move.survivor);
+	KUNIT_EXPECT_PTR_EQ(test, clk_hw_get_parent(move.sibling), move.survivor);
+	KUNIT_EXPECT_TRUE(test, move.inserted);
+	KUNIT_EXPECT_NULL(test, clk_hw_get_parent(move.incoming));
+}
+
+struct clk_moving_mux {
+	struct clk_multiple_parent_ctx mux;
+	struct notifier_block parent_nb;
+	struct notifier_block nb;
+	struct clk_notifier_guard guard;
+	unsigned int pre_calls;
+	unsigned int set_rate_calls;
+	unsigned int completions;
+};
+
+static int clk_moving_mux_determine_rate(struct clk_hw *hw, struct clk_rate_request *req)
+{
+	req->best_parent_hw = clk_hw_get_parent_by_index(hw, 1);
+	req->best_parent_rate = req->rate;
+	return 0;
+}
+
+static int clk_moving_mux_set_rate(struct clk_hw *hw, unsigned long rate,
+				   unsigned long parent_rate)
+{
+	struct clk_moving_mux *ctx = container_of(hw, typeof(*ctx), mux.hw);
+
+	ctx->set_rate_calls++;
+	return 0;
+}
+
+static const struct clk_ops clk_moving_mux_ops = {
+	.get_parent = clk_multiple_parents_mux_get_parent,
+	.set_parent = clk_multiple_parents_mux_set_parent,
+	.set_rate = clk_moving_mux_set_rate,
+	.determine_rate = clk_moving_mux_determine_rate,
+};
+
+static int clk_attach_mux(struct notifier_block *nb, unsigned long action, void *data)
+{
+	struct clk_moving_mux *ctx = container_of(nb, typeof(*ctx), parent_nb);
+	struct clk_hw *hw = &ctx->mux.hw;
+
+	if (action != ABORT_RATE_CHANGE)
+		clk_hw_reparent(hw, clk_hw_get_parent_by_index(hw, 1));
+	return NOTIFY_OK;
+}
+
+static int clk_park_mux(struct notifier_block *nb, unsigned long action, void *data)
+{
+	struct clk_moving_mux *ctx = container_of(nb, typeof(*ctx), nb);
+	struct clk_hw *hw = &ctx->mux.hw;
+
+	if (action == PRE_RATE_CHANGE) {
+		ctx->pre_calls++;
+		if (!clk_notifier_prepare(&ctx->guard, data))
+			return NOTIFY_BAD;
+	} else {
+		if (!clk_notifier_complete(&ctx->guard, data) || action == ABORT_RATE_CHANGE)
+			return NOTIFY_OK;
+		ctx->completions++;
+	}
+	clk_hw_reparent(hw, clk_hw_get_parent_by_index(hw, 0));
+	return NOTIFY_OK;
+}
+
+/* Visit the proposed child once even if callbacks attach and park it. */
+static void clk_mux_notifier_moving_child_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	static const char * const names[] = { "parent-0", "parent-1" };
+	struct clk_moving_mux *move;
+	struct clk_hw *hw;
+	struct clk *clk;
+	int ret;
+
+	move = kunit_kzalloc(test, sizeof(*move), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, move);
+	hw = &move->mux.hw;
+	hw->init = CLK_HW_INIT_PARENTS("test-moving-mux", names, &clk_moving_mux_ops,
+				       CLK_SET_RATE_PARENT);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, hw), 0);
+	clk = clk_hw_get_clk_kunit(test, hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+	move->parent_nb.notifier_call = clk_attach_mux;
+	move->nb.notifier_call = clk_park_mux;
+	KUNIT_ASSERT_EQ(test, clk_notifier_register(clk, &move->nb), 0);
+	ret = clk_notifier_register(ctx->new_parent, &move->parent_nb);
+	if (!ret) {
+		ret = clk_set_rate(clk, DUMMY_CLOCK_INIT_RATE);
+		clk_notifier_unregister(ctx->new_parent, &move->parent_nb);
+	}
+	clk_notifier_unregister(clk, &move->nb);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, move->pre_calls, 1);
+	KUNIT_EXPECT_EQ(test, move->set_rate_calls, 1);
+	KUNIT_EXPECT_EQ(test, move->completions, 1);
+	KUNIT_EXPECT_PTR_EQ(test, clk_hw_get_parent(hw), &ctx->mux_ctx.parents_ctx[0].hw);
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
+struct clk_walk_move {
+	struct notifier_block nb;
+	struct clk *target;
+	struct clk *parent;
+	unsigned long action;
+	bool moved;
+	int ret;
+};
+
+static int clk_walk_move_callback(struct notifier_block *nb,
+				   unsigned long action, void *data)
+{
+	struct clk_walk_move *move = container_of(nb, typeof(*move), nb);
+
+	if (action == move->action && !move->moved) {
+		move->moved = true;
+		move->ret = clk_set_parent(move->target, move->parent);
+	}
+	return NOTIFY_OK;
+}
+
+static const struct clk_walk_move_param {
+	const char *desc;
+	bool move_self;
+	bool veto;
+	bool post;
+} clk_walk_move_params[] = {
+	{ .desc = "move next sibling" },
+	{ .desc = "move next sibling before veto", .veto = true },
+	{ .desc = "move current child", .move_self = true },
+	{ .desc = "move current child before veto", .move_self = true, .veto = true },
+	{ .desc = "move next sibling during POST", .post = true },
+	{ .desc = "move current child during POST", .move_self = true, .post = true },
+};
+KUNIT_ARRAY_PARAM_DESC(clk_walk_move, clk_walk_move_params, desc)
+
+/* A callback moving either cursor must not hide a remaining child's veto. */
+static void clk_mux_notifier_moving_sibling_test(struct kunit *test)
+{
+	static const char * const parents[] = { "parent-0", "parent-1" };
+	static const char * const names[] = { "walk-a", "walk-b", "walk-c" };
+	const struct clk_walk_move_param *param = test->param_value;
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_multiple_parent_ctx *children;
+	struct clk_walk_move move = { .nb.notifier_call = clk_walk_move_callback };
+	struct clk_mux_notifier n = {
+		.nb.notifier_call = clk_mux_notifier_callback,
+		.test = test,
+		.veto = param->veto,
+	};
+	struct clk *parent, *first_clk;
+	int i, ret;
+
+	children = kunit_kcalloc(test, 3, sizeof(*children), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, children);
+	/* Registration prepends, so create C, B, A to visit A first. */
+	for (i = 2; i >= 0; i--) {
+		children[i].hw.init = CLK_HW_INIT_PARENTS(names[i], parents,
+							&clk_multiple_parents_mux_ops, 0);
+		KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &children[i].hw), 0);
+	}
+	parent = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[0].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	first_clk = clk_hw_get_clk_kunit(test, &children[0].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, first_clk);
+	move.parent = ctx->new_parent;
+	move.action = param->post ? POST_RATE_CHANGE : PRE_RATE_CHANGE;
+	move.target = clk_hw_get_clk_kunit(test, &children[param->move_self ? 0 : 1].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, move.target);
+	n.clk = clk_hw_get_clk_kunit(test, &children[2].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, n.clk);
+	KUNIT_ASSERT_EQ(test, clk_notifier_register(n.clk, &n.nb), 0);
+	ret = clk_notifier_register(first_clk, &move.nb);
+	if (!ret) {
+		ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_2);
+		clk_notifier_unregister(first_clk, &move.nb);
+	}
+	clk_notifier_unregister(n.clk, &n.nb);
+	KUNIT_EXPECT_EQ(test, ret, param->veto ? -EBUSY : 0);
+	KUNIT_EXPECT_EQ(test, move.ret, 0);
+	KUNIT_EXPECT_TRUE(test, move.moved);
+	KUNIT_EXPECT_EQ(test, n.pre.count, 1);
+	KUNIT_EXPECT_EQ(test, n.post.count, param->veto ? 0 : 1);
+	KUNIT_EXPECT_EQ(test, n.abort.count, param->veto ? 1 : 0);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(parent),
+			param->veto ? DUMMY_CLOCK_RATE_1 : DUMMY_CLOCK_RATE_2);
+}
+
+/* A PRE attachment invalidates the outer plan; a POST attachment is complete. */
+static void clk_mux_notifier_attaching_subtree_check(struct kunit *test, bool post, bool late)
+{
+	static const char * const parents[] = { "parent-0", "parent-1" };
+	const unsigned long rate = 2 * DUMMY_CLOCK_RATE_1;
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_walk_move move = { .nb.notifier_call = clk_walk_move_callback };
+	struct clk_mux_notifier n = {
+		.nb.notifier_call = clk_mux_notifier_callback,
+		.test = test,
+	};
+	struct clk_multiple_parent_ctx *incoming;
+	struct clk_fixed_factor *div;
+	struct clk *parent, *notified;
+	int ret;
+
+	incoming = kunit_kzalloc(test, sizeof(*incoming), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, incoming);
+	incoming->current_parent = 1;
+	incoming->hw.init = CLK_HW_INIT_PARENTS("test-arriving-subtree", parents,
+						&clk_multiple_parents_mux_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &incoming->hw), 0);
+	div = kunit_kzalloc(test, sizeof(*div), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, div);
+	div->mult = 1;
+	div->div = 2;
+	div->hw.init = CLK_HW_INIT_HW("test-arriving-leaf", &incoming->hw,
+				       &clk_fixed_factor_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &div->hw), 0);
+	parent = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[0].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	move.parent = parent;
+	move.action = post ? POST_RATE_CHANGE : PRE_RATE_CHANGE;
+	move.target = clk_hw_get_clk_kunit(test, &incoming->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, move.target);
+	notified = late ? ctx->clk : parent;
+	n.clk = clk_hw_get_clk_kunit(test, &div->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, n.clk);
+	KUNIT_ASSERT_EQ(test, clk_hw_get_rate(&incoming->hw), DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, clk_hw_get_rate(&div->hw), DUMMY_CLOCK_RATE_2 / 2);
+	KUNIT_ASSERT_EQ(test, clk_notifier_register(n.clk, &n.nb), 0);
+	ret = clk_notifier_register(notified, &move.nb);
+	if (!ret) {
+		ret = clk_set_rate(parent, rate);
+		clk_notifier_unregister(notified, &move.nb);
+	}
+	KUNIT_EXPECT_EQ(test, ret, post ? 0 : -EBUSY);
+	KUNIT_EXPECT_EQ(test, move.ret, 0);
+	KUNIT_EXPECT_EQ(test, incoming->current_parent, 0);
+	KUNIT_EXPECT_EQ(test, clk_hw_get_rate(&incoming->hw), post ? rate : DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, clk_hw_get_rate(&div->hw),
+			post ? rate / 2 : DUMMY_CLOCK_RATE_1 / 2);
+	KUNIT_EXPECT_EQ(test, n.pre.count, 1);
+	KUNIT_EXPECT_EQ(test, n.post.count, 1);
+	KUNIT_EXPECT_EQ(test, n.abort.count, 0);
+	if (!post) {
+		/* The next request includes the attachment and must honor its veto. */
+		n.veto = true;
+		KUNIT_EXPECT_EQ(test, clk_set_rate(parent, rate), -EBUSY);
+		KUNIT_EXPECT_EQ(test, clk_get_rate(parent), DUMMY_CLOCK_RATE_1);
+		KUNIT_EXPECT_EQ(test, n.pre.count, 2);
+		KUNIT_EXPECT_EQ(test, n.abort.count, 1);
+		n.veto = false;
+		KUNIT_EXPECT_EQ(test, clk_set_rate(parent, rate), 0);
+		KUNIT_EXPECT_EQ(test, clk_hw_get_rate(&div->hw), rate / 2);
+		KUNIT_EXPECT_EQ(test, n.pre.count, 3);
+		KUNIT_EXPECT_EQ(test, n.post.count, 2);
+	}
+	clk_notifier_unregister(n.clk, &n.nb);
+}
+
+static void clk_mux_notifier_attaching_subtree_test(struct kunit *test)
+{
+	clk_mux_notifier_attaching_subtree_check(test, false, false);
+}
+
+static void clk_mux_notifier_post_attaching_subtree_test(struct kunit *test)
+{
+	clk_mux_notifier_attaching_subtree_check(test, true, false);
+}
+
+static void clk_mux_notifier_late_attaching_subtree_test(struct kunit *test)
+{
+	clk_mux_notifier_attaching_subtree_check(test, false, true);
+}
+
+/* A resume after PRE must not attach an unvalidated subtree to the plan. */
+static void clk_mux_notifier_pm_attaching_subtree_test(struct kunit *test)
+{
+	static const char * const parents[] = { "parent-0", "parent-1" };
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_mux_notifier n = {
+		.nb.notifier_call = clk_mux_notifier_callback,
+		.test = test,
+	};
+	struct clk_multiple_parent_ctx *incoming;
+	struct clk_fixed_factor *div;
+	struct device *dev;
+	struct clk *parent, *target;
+	int ret;
+
+	if (!IS_ENABLED(CONFIG_PM)) {
+		kunit_skip(test, "requires runtime PM");
+		return;
+	}
+	dev = kunit_device_register(test, "clk-attaching-divider-pm");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, dev);
+	KUNIT_ASSERT_EQ(test, devm_pm_runtime_enable(dev), 0);
+	div = kunit_kzalloc(test, sizeof(*div), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, div);
+	div->mult = 1;
+	div->div = 2;
+	div->hw.init = CLK_HW_INIT_HW("test-resuming-divider", &ctx->mux_ctx.hw,
+				       &clk_fixed_factor_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, dev, &div->hw), 0);
+	incoming = kunit_kzalloc(test, sizeof(*incoming), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, incoming);
+	incoming->current_parent = 1;
+	incoming->hw.init = CLK_HW_INIT_PARENTS("test-resume-attachment", parents,
+						&clk_multiple_parents_mux_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &incoming->hw), 0);
+	parent = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[0].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	n.clk = clk_hw_get_clk_kunit(test, &div->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, n.clk);
+	target = clk_hw_get_clk_kunit(test, &incoming->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, target);
+	KUNIT_ASSERT_EQ(test, clk_notifier_register(n.clk, &n.nb), 0);
+	ctx->move_pm_dev = dev;
+	ctx->pm_move_target = target;
+	ctx->pm_move_parent = parent;
+	ctx->pm_move_ret = -EINPROGRESS;
+	ret = clk_set_rate(parent, 2 * DUMMY_CLOCK_RATE_1);
+	ctx->pm_move_target = NULL;
+	ctx->move_pm_dev = NULL;
+	KUNIT_EXPECT_EQ(test, ret, -EBUSY);
+	KUNIT_EXPECT_EQ(test, ctx->pm_move_ret, 0);
+	KUNIT_EXPECT_EQ(test, incoming->current_parent, 0);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(parent), DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, n.pre.count, 1);
+	KUNIT_EXPECT_EQ(test, n.abort.count, 1);
+	KUNIT_EXPECT_EQ(test, n.post.count, 0);
+	KUNIT_EXPECT_EQ(test, n.guard.cookie, 0);
+	KUNIT_EXPECT_EQ(test, clk_set_rate(parent, 2 * DUMMY_CLOCK_RATE_1), 0);
+	KUNIT_EXPECT_EQ(test, n.pre.count, 2);
+	KUNIT_EXPECT_EQ(test, n.post.count, 1);
+	clk_notifier_unregister(n.clk, &n.nb);
+}
+
+/* Moving a planned clock onto another changing branch must abort the plan. */
+static void clk_mux_notifier_cross_branch_move_test(struct kunit *test)
+{
+	static const char * const parents[] = { "test-cross-p1", "test-cross-p2" };
+	const unsigned long target_rate = 2 * DUMMY_CLOCK_RATE_1;
+	struct clk_walk_move move = { .nb.notifier_call = clk_walk_move_callback };
+	struct clk_mux_notifier n = {
+		.nb.notifier_call = clk_mux_notifier_callback,
+		.test = test,
+	};
+	struct clk_dummy_context *top;
+	struct clk_fixed_factor *p1, *p2;
+	struct clk_multiple_parent_ctx *mux;
+	struct clk *top_clk, *p1_clk, *p2_clk, *mux_clk;
+	int ret;
+
+	top = kunit_kzalloc(test, sizeof(*top), GFP_KERNEL);
+	p1 = kunit_kzalloc(test, sizeof(*p1), GFP_KERNEL);
+	p2 = kunit_kzalloc(test, sizeof(*p2), GFP_KERNEL);
+	mux = kunit_kzalloc(test, sizeof(*mux), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, top);
+	KUNIT_ASSERT_NOT_NULL(test, p1);
+	KUNIT_ASSERT_NOT_NULL(test, p2);
+	KUNIT_ASSERT_NOT_NULL(test, mux);
+
+	top->rate = DUMMY_CLOCK_RATE_1;
+	top->hw.init = CLK_HW_INIT_NO_PARENT("test-cross-top", &clk_dummy_rate_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &top->hw), 0);
+
+	/* hlist_add_head visits the second-registered branch (p1) first. */
+	p2->mult = 1;
+	p2->div = 4;
+	p2->hw.init = CLK_HW_INIT_HW("test-cross-p2", &top->hw, &clk_fixed_factor_ops,
+				     CLK_SET_RATE_PARENT);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &p2->hw), 0);
+
+	p1->mult = 1;
+	p1->div = 1;
+	p1->hw.init = CLK_HW_INIT_HW("test-cross-p1", &top->hw, &clk_fixed_factor_ops,
+				     CLK_SET_RATE_PARENT);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &p1->hw), 0);
+
+	mux->hw.init = CLK_HW_INIT_PARENTS("test-cross-mux", parents,
+					   &clk_multiple_parents_mux_ops,
+					   CLK_SET_RATE_PARENT);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &mux->hw), 0);
+
+	top_clk = clk_hw_get_clk_kunit(test, &top->hw, NULL);
+	p1_clk = clk_hw_get_clk_kunit(test, &p1->hw, NULL);
+	p2_clk = clk_hw_get_clk_kunit(test, &p2->hw, NULL);
+	mux_clk = clk_hw_get_clk_kunit(test, &mux->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, top_clk);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, p1_clk);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, p2_clk);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, mux_clk);
+
+	n.clk = top_clk;
+	move.target = mux_clk;
+	move.parent = p2_clk;
+	move.action = PRE_RATE_CHANGE;
+
+	/*
+	 * Mode A: clk_set_rate(mux) visits p1 -> mux (marking mux pre_visited)
+	 * and moves mux ahead of the cursor onto p2; clk_pre_rate_change() must
+	 * reject the parent mismatch before returning on pre_visited.
+	 */
+	KUNIT_ASSERT_EQ(test, clk_notifier_register(top_clk, &n.nb), 0);
+	ret = clk_notifier_register(mux_clk, &move.nb);
+	if (!ret) {
+		ret = clk_set_rate(mux_clk, target_rate);
+		clk_notifier_unregister(mux_clk, &move.nb);
+	}
+	KUNIT_EXPECT_EQ(test, ret, -EBUSY);
+	KUNIT_EXPECT_EQ(test, move.ret, 0);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(top_clk), DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, mux->current_parent, 1);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(mux_clk), DUMMY_CLOCK_RATE_1 / 4);
+	KUNIT_EXPECT_EQ(test, n.pre.count, 1);
+	KUNIT_EXPECT_EQ(test, n.abort.count, 1);
+	KUNIT_EXPECT_EQ(test, n.post.count, 0);
+
+	/*
+	 * Mode B: clk_set_rate(top) visits empty p1, then p2 -> mux (marking
+	 * mux pre_visited) and moves mux behind the cursor onto p1;
+	 * clk_validate_rate_change() must reject the parent mismatch even with
+	 * pre_visited already set.
+	 */
+	move.parent = p1_clk;
+	move.moved = false;
+	move.ret = 0;
+	ret = clk_notifier_register(mux_clk, &move.nb);
+	if (!ret) {
+		ret = clk_set_rate(top_clk, target_rate);
+		clk_notifier_unregister(mux_clk, &move.nb);
+	}
+	clk_notifier_unregister(top_clk, &n.nb);
+	KUNIT_EXPECT_EQ(test, ret, -EBUSY);
+	KUNIT_EXPECT_EQ(test, move.ret, 0);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(top_clk), DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, mux->current_parent, 0);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(mux_clk), DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, n.pre.count, 2);
+	KUNIT_EXPECT_EQ(test, n.abort.count, 2);
+	KUNIT_EXPECT_EQ(test, n.post.count, 0);
+}
+
+struct clk_hw_reparent_move {
+	struct notifier_block nb;
+	struct clk_hw *target;
+	struct clk_hw *parent;
+	bool moved;
+};
+
+static int clk_hw_reparent_on_pre(struct notifier_block *nb,
+				  unsigned long action, void *data)
+{
+	struct clk_hw_reparent_move *move = container_of(nb, typeof(*move), nb);
+
+	if (action == PRE_RATE_CHANGE && !move->moved) {
+		move->moved = true;
+		clk_hw_reparent(move->target, move->parent);
+	}
+	return NOTIFY_OK;
+}
+
+/* A migrating clock must power its surviving old-parent path before top changes. */
+static void clk_mux_notifier_old_parent_pm_failure_test(struct kunit *test)
+{
+	static const char * const parents[] = {
+		"test-oldpm-old", "test-oldpm-new", "test-oldpm-alt"
+	};
+	const unsigned long target_rate = DUMMY_CLOCK_RATE_2;
+	struct clk_hw_reparent_move move = {
+		.nb.notifier_call = clk_hw_reparent_on_pre,
+	};
+	struct clk_mux_notifier n = {
+		.nb.notifier_call = clk_mux_notifier_callback,
+		.test = test,
+	};
+	struct clk_dummy_context *top;
+	struct clk_shared_migration_mux *mux;
+	struct clk_hw *old_parent, *new_parent, *alt_parent, *leaf;
+	struct device *old_dev, *alt_dev;
+	struct clk *top_clk, *old_clk, *mux_clk, *leaf_clk;
+	int ret;
+
+	if (!IS_ENABLED(CONFIG_PM)) {
+		kunit_skip(test, "requires runtime PM");
+		return;
+	}
+
+	top = kunit_kzalloc(test, sizeof(*top), GFP_KERNEL);
+	old_parent = kunit_kzalloc(test, sizeof(*old_parent), GFP_KERNEL);
+	new_parent = kunit_kzalloc(test, sizeof(*new_parent), GFP_KERNEL);
+	alt_parent = kunit_kzalloc(test, sizeof(*alt_parent), GFP_KERNEL);
+	mux = kunit_kzalloc(test, sizeof(*mux), GFP_KERNEL);
+	leaf = kunit_kzalloc(test, sizeof(*leaf), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, top);
+	KUNIT_ASSERT_NOT_NULL(test, old_parent);
+	KUNIT_ASSERT_NOT_NULL(test, new_parent);
+	KUNIT_ASSERT_NOT_NULL(test, alt_parent);
+	KUNIT_ASSERT_NOT_NULL(test, mux);
+	KUNIT_ASSERT_NOT_NULL(test, leaf);
+
+	top->rate = DUMMY_CLOCK_RATE_1;
+	top->hw.init = CLK_HW_INIT_NO_PARENT("test-oldpm-top", &clk_dummy_rate_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &top->hw), 0);
+
+	/* hlist_add_head visits new_parent, then old_parent, then alt_parent. */
+	alt_dev = kunit_device_register(test, "clk-alt-parent-pm");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, alt_dev);
+	KUNIT_ASSERT_EQ(test, devm_pm_runtime_enable(alt_dev), 0);
+	alt_parent->init = CLK_HW_INIT_HW("test-oldpm-alt", &top->hw, &empty_clk_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, alt_dev, alt_parent), 0);
+
+	old_dev = kunit_device_register(test, "clk-old-parent-pm");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, old_dev);
+	KUNIT_ASSERT_EQ(test, devm_pm_runtime_enable(old_dev), 0);
+	old_parent->init = CLK_HW_INIT_HW("test-oldpm-old", &top->hw, &empty_clk_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, old_dev, old_parent), 0);
+
+	new_parent->init = CLK_HW_INIT_HW("test-oldpm-new", &top->hw, &empty_clk_ops,
+					  CLK_SET_RATE_PARENT);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, new_parent), 0);
+
+	mux->mux.hw.init = CLK_HW_INIT_PARENTS("test-oldpm-mux", parents,
+					       &clk_shared_migration_mux_ops,
+					       CLK_SET_RATE_PARENT);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, &mux->mux.hw), 0);
+
+	leaf->init = CLK_HW_INIT_HW("test-oldpm-leaf", &mux->mux.hw, &empty_clk_ops, 0);
+	KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, leaf), 0);
+
+	top_clk = clk_hw_get_clk_kunit(test, &top->hw, NULL);
+	old_clk = clk_hw_get_clk_kunit(test, old_parent, NULL);
+	mux_clk = clk_hw_get_clk_kunit(test, &mux->mux.hw, NULL);
+	leaf_clk = clk_hw_get_clk_kunit(test, leaf, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, top_clk);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, old_clk);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, mux_clk);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, leaf_clk);
+
+	n.clk = leaf_clk;
+	KUNIT_ASSERT_EQ(test, clk_notifier_register(leaf_clk, &n.nb), 0);
+
+	/* Phase 1: old_parent resume failure must abort before top changes. */
+	clk_test_fail_pm(test, old_dev);
+	ret = clk_set_rate(mux_clk, target_rate);
+	clk_test_fail_pm(test, NULL);
+	KUNIT_EXPECT_EQ(test, ret, -EACCES);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(top_clk), DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, mux->mux.current_parent, 0);
+	KUNIT_EXPECT_EQ(test, n.pre.count, 1);
+	KUNIT_EXPECT_EQ(test, n.abort.count, 1);
+	KUNIT_EXPECT_EQ(test, n.rollbacks, 1);
+	KUNIT_EXPECT_EQ(test, n.commits, 0);
+
+	/*
+	 * Phase 2: moving mux onto unpowered alt_parent after mux collected PM
+	 * for old_parent must be rejected during post-resume validation.
+	 */
+	move.target = &mux->mux.hw;
+	move.parent = alt_parent;
+	ret = clk_notifier_register(old_clk, &move.nb);
+	if (!ret) {
+		ret = clk_set_rate(mux_clk, target_rate);
+		clk_notifier_unregister(old_clk, &move.nb);
+	}
+	KUNIT_EXPECT_EQ(test, ret, -EBUSY);
+	KUNIT_EXPECT_TRUE(test, move.moved);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(top_clk), DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_PTR_EQ(test, clk_hw_get_parent(&mux->mux.hw), alt_parent);
+	KUNIT_EXPECT_EQ(test, n.pre.count, 2);
+	KUNIT_EXPECT_EQ(test, n.abort.count, 2);
+	KUNIT_EXPECT_EQ(test, n.rollbacks, 2);
+	KUNIT_EXPECT_EQ(test, n.commits, 0);
+
+	/* Phase 3: with alt_parent powered cleanly, migration succeeds. */
+	KUNIT_EXPECT_EQ(test, clk_set_rate(mux_clk, target_rate), 0);
+	clk_notifier_unregister(leaf_clk, &n.nb);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(top_clk), target_rate);
+	KUNIT_EXPECT_EQ(test, mux->mux.current_parent, 1);
+	KUNIT_EXPECT_PTR_EQ(test, clk_hw_get_parent(&mux->mux.hw), new_parent);
+	KUNIT_EXPECT_EQ(test, n.commits, 1);
+	KUNIT_EXPECT_EQ(test, n.rollbacks, 2);
+}
+
+/* No further PRE can help once an earlier clock has vetoed the change. */
+static void clk_mux_notifier_rate_veto_stops_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_mux_notifier n[2] = {};
+	struct clk_hw *hw;
+	struct clk *parent;
+	int i, ret;
+
+	parent = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[0].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	for (i = 0; i < ARRAY_SIZE(n); i++) {
+		hw = kunit_kzalloc(test, sizeof(*hw), GFP_KERNEL);
+		KUNIT_ASSERT_NOT_NULL(test, hw);
+		hw->init = CLK_HW_INIT(i ? "test-first-veto" : "test-after-veto",
+				       "parent-0", &empty_clk_ops, 0);
+		KUNIT_ASSERT_EQ(test, clk_hw_register_kunit(test, NULL, hw), 0);
+		n[i].clk = clk_hw_get_clk_kunit(test, hw, NULL);
+		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, n[i].clk);
+		n[i].test = test;
+		n[i].nb.notifier_call = clk_mux_notifier_callback;
+		n[i].veto = i;
+	}
+	KUNIT_ASSERT_EQ(test, clk_notifier_register(n[0].clk, &n[0].nb), 0);
+	ret = clk_notifier_register(n[1].clk, &n[1].nb);
+	if (!ret) {
+		ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_2);
+		clk_notifier_unregister(n[1].clk, &n[1].nb);
+	}
+	clk_notifier_unregister(n[0].clk, &n[0].nb);
+	KUNIT_EXPECT_EQ(test, ret, -EBUSY);
+	KUNIT_EXPECT_EQ(test, n[1].pre.count, 1);
+	KUNIT_EXPECT_EQ(test, n[1].abort.count, 1);
+	KUNIT_EXPECT_EQ(test, n[0].pre.count, 0);
+	KUNIT_EXPECT_EQ(test, n[0].abort.count, 0);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(parent), DUMMY_CLOCK_RATE_1);
+}
+
+static int clk_nested_rate_test_callback(struct notifier_block *nb,
+					 unsigned long action, void *data)
+{
+	struct clk_nested_rate_test_ctx *ctx = container_of(nb, typeof(*ctx), nb);
+
+	if (action != PRE_RATE_CHANGE || ctx->active)
+		return NOTIFY_OK;
+	ctx->active = true;
+	clk_test_fail_pm(kunit_get_current_test(), ctx->dev);
+	ctx->ret = clk_set_rate(ctx->clk, ctx->rate);
+	clk_test_fail_pm(kunit_get_current_test(), NULL);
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
+/* Reuse the rate plan storage across changes to a large subtree. */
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
+	KUNIT_ASSERT_EQ(test, clk_notifier_register(child->clk, &child->nb), 0);
+
+	/* The upper provider resumes first; the lower one fails. */
+	ctx->tracked_pm_dev = dev;
+	clk_test_fail_pm(test, leaf_dev);
+	ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_2);
+	clk_test_fail_pm(test, NULL);
+	KUNIT_EXPECT_EQ(test, ret, -EACCES);
+	KUNIT_EXPECT_EQ(test, ctx->pm_refs_at_failure, 1);
+	KUNIT_EXPECT_EQ(test, ctx->pm_refs, 0);
+	KUNIT_EXPECT_EQ(test, ctx->mux_ctx.parents_ctx[0].rate, DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(ctx->clk), DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.rollbacks, 1);
+	clk_mux_notifier_expect_change(test, &child->pre_rate_change, 1);
+	clk_mux_notifier_expect_change(test, &child->abort_rate_change, 1);
+	KUNIT_EXPECT_EQ(test, child->div, 1);
+	KUNIT_EXPECT_EQ(test, child->post_rate_change.count, 0);
+
+	ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_2);
+	clk_notifier_unregister(child->clk, &child->nb);
+	KUNIT_EXPECT_EQ(test, ctx->pm_refs, 0);
+	ctx->tracked_pm_dev = NULL;
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.commits, 1);
+	KUNIT_EXPECT_EQ(test, child->post_rate_change.count, 1);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(child->clk), DUMMY_CLOCK_RATE_2 / 4);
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
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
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
+
+	KUNIT_ASSERT_EQ(test, clk_drop_range(clk), 0);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), expected_ret ? request : limit);
+}
+
+static void clk_mux_notifier_veto_keeps_request_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+
+	ctx->notifier.veto = true;
+	clk_mux_notifier_check_request(test, -EBUSY);
+}
+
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
 }
 
 struct clk_nested_parent_ctx {
@@ -2858,10 +5134,44 @@ static void clk_mux_notifier_guard_nested_test(struct kunit *test)
 
 static struct kunit_case clk_mux_notifier_test_cases[] = {
 	KUNIT_CASE(clk_mux_notifier_set_parent_test),
+	KUNIT_CASE(clk_mux_notifier_peer_veto_test),
 	KUNIT_CASE(clk_mux_notifier_set_parent_abort_child_test),
+	KUNIT_CASE(clk_mux_notifier_compensated_rate_test),
+	KUNIT_CASE(clk_mux_notifier_recalc_failure_test),
+	KUNIT_CASE(clk_mux_notifier_idle_pm_test),
+	KUNIT_CASE_PARAM(clk_mux_notifier_unregister_pm_test, clk_unregister_gen_params),
+	KUNIT_CASE_PARAM(clk_mux_notifier_failed_adoption_test, clk_adoption_gen_params),
+	KUNIT_CASE_PARAM(clk_mux_notifier_failed_adoption_replacement_test,
+			 clk_adoption_gen_params),
+	KUNIT_CASE(clk_mux_notifier_explicit_adoption_pm_test),
+	KUNIT_CASE(clk_mux_notifier_adoption_evict_unused_test),
+	KUNIT_CASE(clk_mux_notifier_adoption_rollback_test),
+	KUNIT_CASE_PARAM(clk_mux_notifier_failed_migration_test, clk_migration_gen_params),
+	KUNIT_CASE_PARAM(clk_mux_notifier_shared_ancestor_failed_migration_test,
+			 clk_shared_migration_gen_params),
+	KUNIT_CASE_PARAM(clk_mux_notifier_chained_failed_migration_test,
+			 clk_shared_migration_gen_params),
+	KUNIT_CASE(clk_mux_notifier_protected_orphan_test),
+	KUNIT_CASE(clk_mux_notifier_move_on_detach_test),
+	KUNIT_CASE(clk_mux_notifier_moving_child_test),
+	KUNIT_CASE_PARAM(clk_mux_notifier_moving_sibling_test, clk_walk_move_gen_params),
+	KUNIT_CASE(clk_mux_notifier_attaching_subtree_test),
+	KUNIT_CASE(clk_mux_notifier_post_attaching_subtree_test),
+	KUNIT_CASE(clk_mux_notifier_late_attaching_subtree_test),
+	KUNIT_CASE(clk_mux_notifier_pm_attaching_subtree_test),
+	KUNIT_CASE(clk_mux_notifier_cross_branch_move_test),
+	KUNIT_CASE(clk_mux_notifier_old_parent_pm_failure_test),
+	KUNIT_CASE(clk_mux_notifier_rate_veto_stops_test),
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

