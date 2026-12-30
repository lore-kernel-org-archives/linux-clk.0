Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669872;
	b=COvdmQLguC+dB3Wlq/CczIN3lqzsqQ+9PKHqRrREshNPN1h6CQUZ8OOaKMm1MvsIVSE2
	 uPpu6CdzgMgis8N+MoXN9paxDNeQDjZ7q896bMZ6r2fPOEg75p1eRCrZ7iW1Jf67+C3yz
	 X1wgsi8/qe/sl1lwiyU416LbUj6kIZTAvDMUbBKKrlhVlv/emGfGp+B3tfRSOSrae1rdG
	 45kj1SfjGAyrobcoDYpFV/OJd8aG1XnDMx3xCa77JqwL/zR5u97MjuLvVLKQLhKMvzPwC
	 T7XhPq4GiPMIRvq57uQ440eBJwRuCWf1d48S2JCXrHJzhP1IncjOOHG8f8Nlqp3i2Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=DBb12LdyRaPMMvnK3aDYWgfM4dU1kqXhQGGZQtXwVJ4=;
	b=UH//AFBVSwo2DnjIbahr9orhWGxopC0y7XatJSJ6BWglcdtMCntLRmvY9gB93ipi3PZ/
	 HYXxKdyHn/ozq4BdFO5cN+N/XagxEtHqeCecoBvlLozcROehPYt3myC/GqNVB0pr9OyqP
	 Y16HdMlAazJBXxlyrgjIQc9T16wACvoMVtCI80smduY+SoVtgMEK8D1A5ka+zlFad6BJS
	 KFS8BsIRNUFQz35xrYHpxw7cRGPX0ba3u/wnFzt7gCxUsQ65TUO9gxaVwZFByxGvxqE9b
	 5YJRSTtWxvEjJ0y7ltgxBixXqH/w2MTugYqebcJYGElARUD95SQZ3MeZPt9AWldFKLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lYkH2myL;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D97606A6BD
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 22:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D97606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lYkH2myL
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so3511733f8f.3
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 14:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669870; x=1799274670; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DBb12LdyRaPMMvnK3aDYWgfM4dU1kqXhQGGZQtXwVJ4=;
        b=lYkH2myLsuDGFREHArZPUpg53R8vYWq1qLq+0ZzYBA4FnEMqDLKsiMI5tDZWSE/8f2
         D4hElyJbnogpVEQlDn2zSCGJI2P8FOPu6jnRNjcX8hKllvgnVUPj3ueLjcspyH0sOcpb
         qMg6MU8UsP07y5U4CG4jXISacEoAWXa60rEHvb+dTtSe7luXhANYhJl+xYrjDfmSILTc
         wRlfNgJ8aSIBx62aSdvynXO6iF6RGmSODOkF3xhlUCnA7wQgR4cD+Mvx2l56drXBmoN8
         VYhC07UuQfWGETkcudPXTAF9M//USMyePbT6dpj+igmMARegM6Prr0OH2ur5vmAsLCgX
         e8sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669870; x=1799274670;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DBb12LdyRaPMMvnK3aDYWgfM4dU1kqXhQGGZQtXwVJ4=;
        b=Dir/6kUyyKwhYYZFmfXouiV5BFNDZz566IkQ7kl1qYaFwVDdE3791Yd7O2liID34dH
         dX9pxX98kKMNNwOPhWUgWAb4C6PDXSBgFrVZAfeBMWIlgZPmcAZWkkzQEt0e9TV30piQ
         NuBqnMPB9XFjOOF4sMnGUY5Mie+RP7PHY14GYIs2d1seomxfd0YamC4yNsBh2hvT2k9U
         1sPxkr5/DX6wkmCm2mjLpZVZCvOKROnFZ/xDwCbOBIR+23Yp5WgThIRxFH/e6vPpeOhz
         tLHokZBm80Ph3TTX9HOeaN+k/jh2quYAcpi2t60PjTuQIbE4Zi/RIjBRQ0Rpk9RObOTU
         00tg==
X-Forwarded-Encrypted: i=1; AL+hErFpx3NrqUUKaw7jXDQcW8cDokr52JWmCVgPf1OrQvOQhjPqyZ24KRIxiU9gonIzSXORAoYy/Zzu+ag=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLQbnIAoU+EXVzD57BfKE8eXmNhYEhtCJpav1fqB8lI0S7h57O
	hrLm4Tn8pj8ciDqlEVWgYTzqMa7pPCavunC77AwSvSitoxLxEJlZiN8Q1JVrr/iUwYw=
X-Gm-Gg: AZFdTZdBA6kibLv/WDU6tNUm8CrtG8gVFuHRW3P7QE2OWtswRciKAXztOi0Qu6++PrL
	sfXAXfBVwPCXagFgNRb6QqQp78dGJb/bkISTH+hqMG3KLQ6Eixo1B9yMbD7WGE8MXfiEQnwUROD
	vWgtZiVBDlLlKks4zN2/hzBSg+8bcrML6zrYS2i15LoP6a7NSfhfoznBwrg1aMCBY3SBtBgxhTu
	W3/cAGzEO62K29KM/LE6zBOhZLUH+qV8RemMjPILrzHvMTaGGED69tOxqSiH4jez6H7UoiQ5SBc
	pbTUNNNyerT4wseIQH1kB93M5nfL9UeV/3xO8obMVx8Z6uBrHPkouBVKN0ytnXQM4XtrTagowaH
	tKpc2a3J/+uqyQ4XdwYz8POaofDz2lWTWnbPQ9+mxU9SDN35VNbIA/6oZJ04ilkT0uWQrOcKy3p
	/Z/xhEO3uiSpLBuzwzJEWpeXUd4qF63jpkXR6Uo3hq6TFr//YgA2n+LuWQLD4z6vBLqrpUdviUU
	sMsJVe05FcvxRdBhzxXIjQX2bTbJ6qhUkLnV6F7cjUEPm4cDBktFjkT8YJSIVteYJ0uoqygf/bk
	Z3rre9uuJK1EEckZZ8Yo/rlqJ9YEYA68xSb6FuvA5tkVQXMSfifzW5nvPXboQYN3OH5/Qg==
X-Received: by 2002:a05:6000:240e:b0:4f1:559b:4f83 with SMTP id ffacd0b85a97d-4f1559b5039mr26428607f8f.9.1798669869691;
        Wed, 30 Dec 2026 14:31:09 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm59887653f8f.26.2026.12.30.14.31.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:08 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:44 +0100
Subject: [PATCH v2 09/15] clk: report a refused parent switch from
 clk_set_rate()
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-9-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=10085; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=3gg8M37JBPfSGsuHSV2CpTjfjXed+D87lGXlsfi0Wh8=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVL97D6ZlS/i+M7F8x38P3tvz1Sro6dXcvN9C5jpF
 TvXsdy9o5SFQYyLQVZMkaWGu1r8naTWl1nTdW7DzGFlAhnCwMUpABNJUWD4n32ztnzKg9ehz79f
 UJiw4sFkl8WydwzXXd7lrjAn6uRtsw0Mf+Uj2ByY/NX+9ct+fiX/tUjxk/oH8Yk7Vtc+YXjuNvf
 gTS4A
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The hardware can refuse a parent switch during a rate change. In this
case, clk_change_rate() continues as if the clock has the new parent,
and clk_set_rate() returns 0. A failure of clk_pm_runtime_get() is also
silent. In the two cases, the notifiers that got PRE_RATE_CHANGE get
POST_RATE_CHANGE for a change that did not occur, or get no other event.

Return the first error from clk_change_rate(). The clock that cannot
change and the clocks below it get ABORT_RATE_CHANGE. The remaining part
of the plan is still applied, and the rates are then recalculated.

A clock that gets ABORT_RATE_CHANGE can still have a new rate, if a clock
above it did change. The notifiers have no event for this. Document this
limit.

The parent that CLK_OPS_PARENT_ENABLE enables is now released before the
clock is gated again. This has no effect on the hardware, because an
enabled clock keeps its parent enabled.

Fixes: 71472c0c06cf ("clk: add support for clock reparent on set_rate")
Fixes: 588fb54b0cc5 ("clk: Manage proper runtime PM state in clk_change_rate()")
Cc: <stable+noautosel@kernel.org> # clk_set_rate() behaviour change
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c      | 108 +++++++++++++++++++++++++++++++++++--------------
 drivers/clk/clk_test.c |  36 +++++++++++++++++
 include/linux/clk.h    |   4 +-
 3 files changed, 117 insertions(+), 31 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4a854d00e8c4..2372b53995b1 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2484,18 +2484,57 @@ static struct clk_core *clk_propagate_rate_change(struct clk_core *core,
 	return fail_clk;
 }
 
+/* Program the new parent and the new rate of one clock */
+static int __clk_change_rate(struct clk_core *core, struct clk_core *parent,
+			     unsigned long best_parent_rate)
+{
+	bool skip_set_rate = false;
+	int ret;
+
+	if (core->new_parent && core->new_parent != core->parent) {
+		ret = __clk_set_parent(core, core->new_parent,
+				       core->new_parent_index, true);
+		if (ret)
+			return ret;
+
+		if (core->ops->set_rate_and_parent)
+			skip_set_rate = true;
+	}
+
+	if (core->flags & CLK_OPS_PARENT_ENABLE)
+		clk_core_prepare_enable(parent);
+
+	trace_clk_set_rate(core, core->new_rate);
+
+	if (!skip_set_rate && core->ops->set_rate)
+		core->ops->set_rate(core->hw, core->new_rate, best_parent_rate);
+
+	trace_clk_set_rate_complete(core, core->new_rate);
+
+	core->rate = clk_recalc(core, best_parent_rate);
+
+	if (core->flags & CLK_OPS_PARENT_ENABLE)
+		clk_core_disable_unprepare(parent);
+
+	return 0;
+}
+
 /*
- * walk down a subtree and set the new rates notifying the rate
- * change on the way
+ * Walk down a subtree and set the new rates, notifying the rate change on the
+ * way.
+ *
+ * A clock that cannot be changed stays as it is, and it and the clocks below
+ * it are told the change is aborted. The rest of the subtree is still
+ * programmed. The first error met is returned.
  */
-static void clk_change_rate(struct clk_core *core)
+static int clk_change_rate(struct clk_core *core)
 {
 	struct clk_core *child;
 	struct hlist_node *tmp;
 	unsigned long old_rate;
 	unsigned long best_parent_rate = 0;
-	bool skip_set_rate = false;
 	struct clk_core *parent = NULL;
+	int ret, err;
 
 	old_rate = core->rate;
 
@@ -2507,40 +2546,26 @@ static void clk_change_rate(struct clk_core *core)
 		best_parent_rate = core->parent->rate;
 	}
 
-	if (clk_pm_runtime_get(core))
-		return;
+	ret = clk_pm_runtime_get(core);
+	if (ret)
+		goto abort;
 
 	if (core->flags & CLK_SET_RATE_UNGATE) {
 		clk_core_prepare(core);
 		clk_core_enable_lock(core);
 	}
 
-	if (core->new_parent && core->new_parent != core->parent) {
-		__clk_set_parent(core, core->new_parent, core->new_parent_index,
-				 true);
-		if (core->ops->set_rate_and_parent)
-			skip_set_rate = true;
-	}
-
-	if (core->flags & CLK_OPS_PARENT_ENABLE)
-		clk_core_prepare_enable(parent);
-
-	trace_clk_set_rate(core, core->new_rate);
-
-	if (!skip_set_rate && core->ops->set_rate)
-		core->ops->set_rate(core->hw, core->new_rate, best_parent_rate);
-
-	trace_clk_set_rate_complete(core, core->new_rate);
-
-	core->rate = clk_recalc(core, best_parent_rate);
+	ret = __clk_change_rate(core, parent, best_parent_rate);
 
 	if (core->flags & CLK_SET_RATE_UNGATE) {
 		clk_core_disable_lock(core);
 		clk_core_unprepare(core);
 	}
 
-	if (core->flags & CLK_OPS_PARENT_ENABLE)
-		clk_core_disable_unprepare(parent);
+	if (ret) {
+		clk_pm_runtime_put(core);
+		goto abort;
+	}
 
 	if (core->notifier_count && old_rate != core->rate)
 		__clk_notify(core, POST_RATE_CHANGE, old_rate, core->rate);
@@ -2559,7 +2584,9 @@ static void clk_change_rate(struct clk_core *core)
 		if (child->new_parent && child->new_parent != core)
 			continue;
 
-		clk_change_rate(child);
+		err = clk_change_rate(child);
+		if (!ret)
+			ret = err;
 
 		/* The change may have moved the next child: pick it again */
 		if (child->parent == core)
@@ -2567,10 +2594,20 @@ static void clk_change_rate(struct clk_core *core)
 	}
 
 	/* handle the new child who might not be in core->children yet */
-	if (core->new_child)
-		clk_change_rate(core->new_child);
+	if (core->new_child) {
+		err = clk_change_rate(core->new_child);
+		if (!ret)
+			ret = err;
+	}
 
 	clk_pm_runtime_put(core);
+
+	return ret;
+
+abort:
+	clk_propagate_rate_change(core, ABORT_RATE_CHANGE);
+
+	return ret;
 }
 
 static int clk_core_req_round_rate_nolock(struct clk_core *core,
@@ -2648,7 +2685,14 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 	}
 
 	/* change the rates */
-	clk_change_rate(top);
+	ret = clk_change_rate(top);
+
+	/*
+	 * A clock that refused to move sits below a parent this change may
+	 * have reprogrammed, so its rate is not the one cached anymore.
+	 */
+	if (ret)
+		__clk_recalc_rates(top, false, 0);
 
 err:
 	clk_pm_runtime_put(core);
@@ -2692,6 +2736,10 @@ static int clk_core_request_rate_nolock(struct clk_core *core,
  * Rate changes are accomplished via tree traversal that also recalculates the
  * rates for the clocks and fires off POST_RATE_CHANGE notifiers.
  *
+ * When the hardware refuses part of a rate change, the clocks it refused it
+ * for keep their parent and an error is returned, but the rest of the change
+ * is still applied: clk's parents and siblings may run at a new rate.
+ *
  * Returns 0 on success, -EERROR otherwise.
  */
 int clk_set_rate(struct clk *clk, unsigned long rate)
diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 428694a9868b..91656f3d987b 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -156,6 +156,7 @@ struct clk_multiple_parent_ctx {
 	struct clk_dummy_context parents_ctx[2];
 	struct clk_hw hw;
 	u8 current_parent;
+	bool refuse_set_parent;
 };
 
 static int clk_multiple_parents_mux_set_parent(struct clk_hw *hw, u8 index)
@@ -166,6 +167,9 @@ static int clk_multiple_parents_mux_set_parent(struct clk_hw *hw, u8 index)
 	if (index >= clk_hw_get_num_parents(hw))
 		return -EINVAL;
 
+	if (ctx->refuse_set_parent)
+		return -EIO;
+
 	ctx->current_parent = index;
 
 	return 0;
@@ -2609,6 +2613,7 @@ struct clk_mux_notifier_ctx {
 	struct notifier_block clk_nb;
 	struct clk_mux_notifier_rate_change pre_rate_change;
 	struct clk_mux_notifier_rate_change post_rate_change;
+	bool rate_change_aborted;
 };
 
 #define NOTIFIER_TIMEOUT_MS 100
@@ -2635,6 +2640,9 @@ static int clk_mux_notifier_callback(struct notifier_block *nb,
 		wake_up_interruptible(&ctx->post_rate_change.wq);
 	}
 
+	if (action & ABORT_RATE_CHANGE)
+		ctx->rate_change_aborted = true;
+
 	return 0;
 }
 
@@ -2733,8 +2741,36 @@ static void clk_mux_notifier_set_parent_test(struct kunit *test)
 	clk_put(clk);
 }
 
+/*
+ * Test that clk_set_rate() reports a parent switch that the hardware refuses.
+ * The mux stays on its parent, and the notifier gets ABORT_RATE_CHANGE and no
+ * POST_RATE_CHANGE.
+ */
+static void clk_mux_notifier_set_rate_refused_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_hw *hw = &ctx->mux_ctx.hw;
+	int ret;
+
+	/* The mux must move to get this rate, but the hardware refuses */
+	ctx->mux_ctx.refuse_set_parent = true;
+	ret = clk_set_rate(ctx->clk, DUMMY_CLOCK_RATE_2);
+	KUNIT_EXPECT_EQ(test, ret, -EIO);
+
+	/* The framework and the hardware still have the first parent */
+	KUNIT_EXPECT_PTR_EQ(test, clk_hw_get_parent(hw),
+			    &ctx->mux_ctx.parents_ctx[0].hw);
+	KUNIT_EXPECT_EQ(test, ctx->mux_ctx.current_parent, 0);
+
+	/* The notifier gets the abort and no POST_RATE_CHANGE */
+	KUNIT_EXPECT_TRUE(test, ctx->pre_rate_change.done);
+	KUNIT_EXPECT_TRUE(test, ctx->rate_change_aborted);
+	KUNIT_EXPECT_FALSE(test, ctx->post_rate_change.done);
+}
+
 static struct kunit_case clk_mux_notifier_test_cases[] = {
 	KUNIT_CASE(clk_mux_notifier_set_parent_test),
+	KUNIT_CASE(clk_mux_notifier_set_rate_refused_test),
 	{}
 };
 
diff --git a/include/linux/clk.h b/include/linux/clk.h
index c4c55c91cb83..b74732776a13 100644
--- a/include/linux/clk.h
+++ b/include/linux/clk.h
@@ -30,7 +30,9 @@ struct of_phandle_args;
  * ABORT_RATE_CHANGE: called if the rate change failed for some reason
  *     after PRE_RATE_CHANGE.  In this case, all registered notifiers on
  *     the clk will be called with ABORT_RATE_CHANGE. Callbacks must
- *     always return NOTIFY_DONE or NOTIFY_OK.
+ *     always return NOTIFY_DONE or NOTIFY_OK.  If the change failed
+ *     halfway, a parent may already have a new rate. The clk may then run
+ *     at another rate than before, without further notification.
  *
  * POST_RATE_CHANGE - called after the clk rate change has successfully
  *     completed.  Callbacks must always return NOTIFY_DONE or NOTIFY_OK.

-- 
2.53.0

