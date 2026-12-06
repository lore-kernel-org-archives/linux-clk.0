Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524948;
	b=IBRKcatKf+3oT06vOE9GlkvKMyYZ2k3rj71iVjNpyOCkO5UpTJEiSJo5JV7EGT2eFbLU
	 W64jFHfovGHHATfnXXIUjJ9kGVPbe2zd6P6PgwvSll72oxBfAbimQqgj4G+q6UQtLZX2l
	 0Ykn364/czk+KHBHFSTTMs3TRt7Z1gzwtQ/QF3yVc/2juS20vZqrYwmawplZsZM7HIlkl
	 YIALqSv6yzCZ0IJdjDO6ljjFueN2gNas6e0BlmEpMXhb7oc9JxRiP1eQCU4dPIMVEuPlI
	 kC0d138SF4lUmLihdPtmYaC+f2mGJ1zchyBAhkeAqshCDCjbND1wSPMBTyVelE/Z+Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Vrod23cl4RBK/+xpLBqLR/nFaZhKszeI1Zm10QBvyIg=;
	b=d8EwH05ayA7ybyzFuFb7T9QUPW41Dl+XmLiBxvHNyNr30hX31441gsW6gi87q0oL51aC
	 eQY54BdriNCwNHhL0aGMBz4Gz4o/DDQwxMwwLS4h/8n0Fq7Fr7BXvP+zwa50Mru+VwKWT
	 Z3X5lBi/QpgNl7+CkLHBn8ek1RJgv6IbFr0DcYTgnKu4S+UqyzR9Kh1zDSRCmzwhacCoF
	 MDExQMiJwMRWX5wBHjbKwCZfyagMu7pBSg5aqqIy21LgEvYKLKOjhB+E4PE/ygs9iJm1F
	 1Zr8y44OazvoRQ2F159xb0nzX+iTfJ6bkIkY2vTxdx45kOTRev7ZYdd+F91oZnaOpCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tRMM+oqE;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 059A8606A32F
	for <linux-clk@vger.kernel.org>; Sun,  6 Dec 2026 02:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 059A8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tRMM+oqE
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so13526405e9.0
        for <linux-clk@vger.kernel.org>; Sat, 05 Dec 2026 18:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796524946; x=1797129746; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vrod23cl4RBK/+xpLBqLR/nFaZhKszeI1Zm10QBvyIg=;
        b=tRMM+oqEx2Kye+lCkHHfNdmFzz+T5MEfwpDcmD5NThxzHgcmzQcJCDIGQcoSthY7+0
         cX5WRlcKfLzD9kDUse7qS0hk/RM6R+rY0Y+v6i5xQvnEsjIwFG4yqS3XoQik+PPGaX8f
         tv3K4P1NpUP+OKJ79GKtiQ49UngadJGiqlhG6FrufueNaCpDn7PXwwI+C3WMuxfe6ECJ
         F1VR8kN/Vk5nowjrlWQBGQOZZgNHr/D7Fru0d+ryH1mtk9jBls1+3aKweExk1cvrYqTG
         SjvMpWiZJg+eAeJJ7tebTEjaOu6Zsp7nNJmKLV4PvQjLCaH5Mk0kz9TFkquRUaFuxsK0
         FxRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796524946; x=1797129746;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vrod23cl4RBK/+xpLBqLR/nFaZhKszeI1Zm10QBvyIg=;
        b=e8ZtTv775htNRiOjzccj7X+8Fg2XOz5bjaku5R01uYZT087dP0pyevrRzo93tM/6jq
         h7UuLd25to+PZIKN62aipozkISPqNf9JqdoV/7br4QGFRFtvh2KBjPEALoQPvtu4ZDF1
         5Iq2S7RMgc7M8aMvucgvV5T00GvSBriVF1yPze1lkzQzaNdmVpqvajbZVepn0hMYFhaT
         i4XpvXZZHlwivpM8GtX8ya1EJY64DpqTcpWJeCFarM6Nzhk9bVAgokyrdT7RNCmQ3X6R
         zlODJChsjat7OvwArILr8X/PiyAP9BaPH0H85bOaIwewMUTsPG3V9cjy173as3CHiu0K
         Uhng==
X-Forwarded-Encrypted: i=1; AL+hErEAXG4R3Dgn8sgcedW5c/7VpNeioUKQ1M9k4edPWwjr8SMTjeS7p0SJ6SK6gF+KrinvUJrxCoLEesc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8YZ1pp1JAH0qRrP/B5EiOf1Qurnel1KVi4dL/Y0cm0HnZ3IT2
	o5DzkeQeaC4Kop/jmzntpfUD2Tc/h7OtJAnfNFEuT8oextWC5aYLuKN8RpCWsKlT19g=
X-Gm-Gg: AZFdTZdf8POeW5Nt3Szh2mQHOcCIHYlfJyWZLf3pYaotI0xic/HEa9R0Xyu0rAiK3Kv
	o48c/SMFs/tLWinZ+0RHrXBKx8abX2WRv/dT8ADgCwrxMl+8xRR4UZN9bqPysLYnJmLEG6/frs/
	bmj7UbjJvOAsNaEQY3ExA4l4O+4yJcdKQaEaJ53eUzBx30CaRHfaZhTzszNRqmqSgwMoKU9/85c
	enGhgl1yD42ptmaM8xGNLlvBNUgNp6HEPOyXbPRIUkDC+ZTP52Do+MnPaYcuNUW4EomoLaOfQDj
	8Y0nRYl/D6Zc5fievxdQD7p2wa3ttNAAd+WgoGuvupEVqWh5lPm4jevotR65yOc3Yipf9KrBuRw
	DMl86XofLaZyhjU+dZ71qbzqoUodQXZcc22Y36AhJvbYapmT01gANWD5L2Tn7GEW+nO9MjrI6oI
	zwNv3aGTMnwAIirkZeWE3UvSDg4zCQz7k64bv9M4pJ+VbAhNAvD/TedY4PrYS67AzNzxu1LZ/GY
	wM+fgLpfTUEXNTnIcPboE6mN2fsJXopnQo3aRbDEOD3IoknO4Wg1xCar8LeVT5EB/NoH6KHxMqt
	eqzIW7UvOVkKGAwavkyXStxTnD/4orYPIJnL2uBgBOCKQK1emC+ARSHUe6vWKuL1Rz5XxG868Pr
	uZe123ntGq83iIUj0Q0TMDlvR/ReE+wPE+bzeWja6ZT0Z5+RozsBJl3+aQrgeE9onVA+kTOTwRG
	DMcy0p/mI=
X-Received: by 2002:a05:600c:3f0f:b0:4a3:12fb:1ee7 with SMTP id 5b1f17b1804b1-4bbeb8bb3e2mr115200525e9.25.1796524946191;
        Sat, 05 Dec 2026 18:42:26 -0800 (PST)
Received: from [127.0.1.1] (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf1703f80sm72773515e9.1.2026.12.05.18.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:42:24 -0800 (PST)
From: Alexey Klimov <alexey.klimov@linaro.org>
Date: Sun, 06 Dec 2026 02:42:11 +0000
Subject: [PATCH RFC 1/2] clk: add CLK_GET_RATE_RECALC_ANCESTORS flag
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
Message-Id: <20261206-e850_acpm_clks_unstale-v1-1-3eda94959b0b@linaro.org>
References: <20261206-e850_acpm_clks_unstale-v1-0-3eda94959b0b@linaro.org>
In-Reply-To: <20261206-e850_acpm_clks_unstale-v1-0-3eda94959b0b@linaro.org>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Sam Protsenko <joe.skb7@gmail.com>, 
 Thomas Turner <tturner@lineageos.org>, linux-clk@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, 
 "Claude Opus 5.5" <noreply@anthropic.com>
X-Mailer: b4 0.14.3

Some clocks sit at the bottom of a chain of PLLs, muxes and dividers that
can be reprogrammed without the clock framework knowing about it. On
Exynos850, for example, the ACPM firmware reprograms the CPU cluster PLLs
on DVFS requests, and potentially on thermal frequency scaling events.
ACPM controls different clocks; DVFS clocks is the main usage at this
point.

CLK_GET_RATE_NOCACHE does not help for such clocks and its parent clock.

Add a CLK_GET_RATE_RECALC_ANCESTORS flag. For a clock with this flag:

 - clk_get_rate() walks the ancestors from the root down and re-reads
   their rates from hardware. The subtree of the topmost ancestor whose
   rate changed is recalculated, so that the other children of that
   ancestor are updated as well and the tree stays consistent.

 - clk_set_rate() refreshes the rates before rounding the requested
   rate.  Otherwise the early bail-out, which compares the rounded rate
   with the cached rate, can skip a rate change because the cached rate
   happens to equal the requested rate while the hardware runs at a
   different one.

 - clk_change_rate() refreshes the ancestors after ->set_rate(), since
   setting the rate may have changed the ancestors as well, and uses the
   refreshed parent rate to recalculate the clock rate.

The flag implies the CLK_GET_RATE_NOCACHE behaviour for the clock itself.
Existing CLK_GET_RATE_NOCACHE users should not be affected.

Rate change notifiers are not called for changes found this way, since the
framework only finds out about them after the fact. A mux parent changed
behind the framework's back is not detected either.

Add KUnit tests covering a change of the root and of an intermediate
ancestor, the update of a sibling, a ->set_rate() that changes the
ancestors, and the stale early bail-out in clk_set_rate().

Co-authored-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Alexey Klimov <alexey.klimov@linaro.org>
---
 drivers/clk/clk.c            |  82 ++++++++++++++--
 drivers/clk/clk_test.c       | 217 +++++++++++++++++++++++++++++++++++++++++++
 include/linux/clk-provider.h |   5 +
 3 files changed, 298 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 673eac47450b..5977a5c7be77 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2031,10 +2031,61 @@ static void __clk_recalc_rates(struct clk_core *core, bool update_req,
 		__clk_recalc_rates(child, update_req, msg);
 }
 
+/**
+ * clk_core_recalc_ancestors - re-read the rates of all ancestors of a clk
+ * @core: the clk whose ancestors are recalculated
+ *
+ * Walks the ancestors of @core from the root down and recalculates their rates
+ * from hardware. As soon as an ancestor is found whose rate differs from the
+ * cached one, the whole subtree of that ancestor is recalculated, so that its
+ * other children see the new rate as well.
+ *
+ * Return: true if the subtree of an ancestor, which includes @core, has been
+ * recalculated, false if all ancestor rates were up to date.
+ */
+static bool clk_core_recalc_ancestors(struct clk_core *core)
+{
+	struct clk_core *parent = core->parent;
+	unsigned long parent_rate = 0;
+
+	lockdep_assert_held(&prepare_lock);
+
+	if (!parent)
+		return false;
+
+	if (clk_core_recalc_ancestors(parent))
+		return true;
+
+	if (parent->parent)
+		parent_rate = parent->parent->rate;
+
+	if (clk_recalc(parent, parent_rate) == parent->rate)
+		return false;
+
+	__clk_recalc_rates(parent, false, 0);
+
+	return true;
+}
+
+static bool clk_core_rate_is_uncached(struct clk_core *core)
+{
+	return core->flags & (CLK_GET_RATE_NOCACHE |
+			      CLK_GET_RATE_RECALC_ANCESTORS);
+}
+
+static void clk_core_recalc_uncached_rate(struct clk_core *core)
+{
+	if ((core->flags & CLK_GET_RATE_RECALC_ANCESTORS) &&
+	    clk_core_recalc_ancestors(core))
+		return;
+
+	__clk_recalc_rates(core, false, 0);
+}
+
 static unsigned long clk_core_get_rate_recalc(struct clk_core *core)
 {
-	if (core && (core->flags & CLK_GET_RATE_NOCACHE))
-		__clk_recalc_rates(core, false, 0);
+	if (core && clk_core_rate_is_uncached(core))
+		clk_core_recalc_uncached_rate(core);
 
 	return clk_core_get_rate_nolock(core);
 }
@@ -2044,9 +2095,10 @@ static unsigned long clk_core_get_rate_recalc(struct clk_core *core)
  * @clk: the clk whose rate is being returned
  *
  * Simply returns the cached rate of the clk, unless CLK_GET_RATE_NOCACHE flag
- * is set, which means a recalc_rate will be issued. Can be called regardless of
- * the clock enabledness. If clk is NULL, or if an error occurred, then returns
- * 0.
+ * is set, which means a recalc_rate will be issued. If the
+ * CLK_GET_RATE_RECALC_ANCESTORS flag is set, the rates of all ancestors of the
+ * clk are recalculated as well. Can be called regardless of the clock
+ * enabledness. If clk is NULL, or if an error occurred, then returns 0.
  */
 unsigned long clk_get_rate(struct clk *clk)
 {
@@ -2509,6 +2561,16 @@ static void clk_change_rate(struct clk_core *core)
 
 	trace_clk_set_rate_complete(core, core->new_rate);
 
+	/*
+	 * Setting the rate may have changed the rates of the ancestors behind
+	 * the clock framework's back, for example when the rate change is
+	 * carried out by firmware.
+	 */
+	if ((core->flags & CLK_GET_RATE_RECALC_ANCESTORS) && parent) {
+		clk_core_recalc_ancestors(core);
+		best_parent_rate = parent->rate;
+	}
+
 	core->rate = clk_recalc(core, best_parent_rate);
 
 	if (core->flags & CLK_SET_RATE_UNGATE) {
@@ -2583,6 +2645,13 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 	if (!core)
 		return 0;
 
+	/*
+	 * The cached rates may be stale, refresh them so that both the
+	 * rounding and the early bail-out below use the hardware rates.
+	 */
+	if (core->flags & CLK_GET_RATE_RECALC_ANCESTORS)
+		clk_core_recalc_uncached_rate(core);
+
 	rate = clk_core_req_round_rate_nolock(core, req_rate);
 
 	/* bail early if nothing to do */
@@ -2751,7 +2820,7 @@ static int clk_set_rate_range_nolock(struct clk *clk,
 	}
 
 	rate = clk->core->req_rate;
-	if (clk->core->flags & CLK_GET_RATE_NOCACHE)
+	if (clk_core_rate_is_uncached(clk->core))
 		rate = clk_core_get_rate_recalc(clk->core);
 
 	/*
@@ -3639,6 +3708,7 @@ static const struct {
 	ENTRY(CLK_IS_CRITICAL),
 	ENTRY(CLK_OPS_PARENT_ENABLE),
 	ENTRY(CLK_DUTY_CYCLE_PARENT),
+	ENTRY(CLK_GET_RATE_RECALC_ANCESTORS),
 #undef ENTRY
 };
 
diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 0505ed357b20..7c3dd9ad9de3 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -475,6 +475,222 @@ static struct kunit_suite clk_uncached_test_suite = {
 	.test_cases = clk_uncached_test_cases,
 };
 
+/*
+ * Clock tree mimicking a firmware-controlled DVFS domain:
+ *
+ *   pll (root) -> div -> leaf (CLK_GET_RATE_RECALC_ANCESTORS)
+ *                    \-> sibling
+ *
+ * The pll rate and the div value can change behind the clock framework's
+ * back, and setting the rate of the leaf reprograms the pll, as firmware
+ * would do.
+ */
+struct clk_recalc_ancestors_context {
+	struct clk_dummy_context pll;
+	struct clk_hw div_hw;
+	unsigned int div;
+	struct clk_hw leaf_hw;
+	unsigned int leaf_set_rate_calls;
+	struct clk_hw sibling_hw;
+};
+
+static unsigned long clk_recalc_ancestors_div_recalc_rate(struct clk_hw *hw,
+							   unsigned long parent_rate)
+{
+	struct clk_recalc_ancestors_context *ctx =
+		container_of(hw, struct clk_recalc_ancestors_context, div_hw);
+
+	return parent_rate / ctx->div;
+}
+
+static const struct clk_ops clk_recalc_ancestors_div_ops = {
+	.recalc_rate = clk_recalc_ancestors_div_recalc_rate,
+};
+
+static unsigned long clk_recalc_ancestors_leaf_recalc_rate(struct clk_hw *hw,
+							    unsigned long parent_rate)
+{
+	return parent_rate;
+}
+
+static int clk_recalc_ancestors_leaf_set_rate(struct clk_hw *hw,
+					      unsigned long rate,
+					      unsigned long parent_rate)
+{
+	struct clk_recalc_ancestors_context *ctx =
+		container_of(hw, struct clk_recalc_ancestors_context, leaf_hw);
+
+	/* The "firmware" reprograms the pll behind the framework's back */
+	ctx->pll.rate = rate * ctx->div;
+	ctx->leaf_set_rate_calls++;
+
+	return 0;
+}
+
+static const struct clk_ops clk_recalc_ancestors_leaf_ops = {
+	.recalc_rate = clk_recalc_ancestors_leaf_recalc_rate,
+	.determine_rate = clk_determine_rate_noop,
+	.set_rate = clk_recalc_ancestors_leaf_set_rate,
+};
+
+static int clk_recalc_ancestors_test_init(struct kunit *test)
+{
+	struct clk_recalc_ancestors_context *ctx;
+	int ret;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	if (!ctx)
+		return -ENOMEM;
+	test->priv = ctx;
+
+	ctx->pll.rate = DUMMY_CLOCK_INIT_RATE;
+	ctx->pll.hw.init = CLK_HW_INIT_NO_PARENT("test-pll",
+						 &clk_dummy_rate_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->pll.hw);
+	if (ret)
+		return ret;
+
+	ctx->div = 1;
+	ctx->div_hw.init = CLK_HW_INIT_HW("test-div", &ctx->pll.hw,
+					  &clk_recalc_ancestors_div_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->div_hw);
+	if (ret)
+		return ret;
+
+	ctx->leaf_hw.init = CLK_HW_INIT_HW("test-leaf", &ctx->div_hw,
+					   &clk_recalc_ancestors_leaf_ops,
+					   CLK_GET_RATE_RECALC_ANCESTORS);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->leaf_hw);
+	if (ret)
+		return ret;
+
+	ctx->sibling_hw.init = CLK_HW_INIT_HW("test-sibling", &ctx->div_hw,
+					      &empty_clk_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->sibling_hw);
+	if (ret)
+		return ret;
+
+	return 0;
+}
+
+/*
+ * Test that clk_get_rate() on a CLK_GET_RATE_RECALC_ANCESTORS clock returns
+ * the new rate if the root of its parent chain changed rate behind the clock
+ * framework's back.
+ */
+static void clk_test_recalc_ancestors_root_changed(struct kunit *test)
+{
+	struct clk_recalc_ancestors_context *ctx = test->priv;
+	struct clk *clk = clk_hw_get_clk(&ctx->leaf_hw, NULL);
+
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_INIT_RATE);
+
+	ctx->pll.rate = DUMMY_CLOCK_RATE_1;
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_1);
+
+	clk_put(clk);
+}
+
+/*
+ * Test that clk_get_rate() on a CLK_GET_RATE_RECALC_ANCESTORS clock returns
+ * the new rate if an intermediate ancestor changed rate behind the clock
+ * framework's back.
+ */
+static void clk_test_recalc_ancestors_intermediate_changed(struct kunit *test)
+{
+	struct clk_recalc_ancestors_context *ctx = test->priv;
+	struct clk *clk = clk_hw_get_clk(&ctx->leaf_hw, NULL);
+
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_INIT_RATE);
+
+	ctx->div = 2;
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_INIT_RATE / 2);
+
+	clk_put(clk);
+}
+
+/*
+ * Test that once an ancestor rate change has been detected, the other
+ * children of that ancestor are updated as well.
+ */
+static void clk_test_recalc_ancestors_sibling_updated(struct kunit *test)
+{
+	struct clk_recalc_ancestors_context *ctx = test->priv;
+	struct clk *clk = clk_hw_get_clk(&ctx->leaf_hw, NULL);
+
+	ctx->pll.rate = DUMMY_CLOCK_RATE_1;
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, clk_hw_get_rate(&ctx->sibling_hw),
+			DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, clk_hw_get_rate(&ctx->div_hw),
+			DUMMY_CLOCK_RATE_1);
+
+	clk_put(clk);
+}
+
+/*
+ * Test that when setting the rate of a CLK_GET_RATE_RECALC_ANCESTORS clock
+ * changes the rate of its ancestors, the cached rates of the clock and of its
+ * ancestors are correct afterwards.
+ */
+static void clk_test_recalc_ancestors_set_rate(struct kunit *test)
+{
+	struct clk_recalc_ancestors_context *ctx = test->priv;
+	struct clk *clk = clk_hw_get_clk(&ctx->leaf_hw, NULL);
+
+	KUNIT_ASSERT_EQ(test, clk_set_rate(clk, DUMMY_CLOCK_RATE_1), 0);
+	KUNIT_EXPECT_EQ(test, ctx->leaf_set_rate_calls, 1);
+	KUNIT_EXPECT_EQ(test, clk_hw_get_rate(&ctx->leaf_hw),
+			DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, clk_hw_get_rate(&ctx->pll.hw),
+			DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_1);
+
+	clk_put(clk);
+}
+
+/*
+ * Test that clk_set_rate() on a CLK_GET_RATE_RECALC_ANCESTORS clock does not
+ * bail out early based on a stale cached rate.
+ *
+ * The hardware changed from the initial rate to DUMMY_CLOCK_RATE_1 without
+ * the clock framework knowing, so the cached rate is still the initial one.
+ * Requesting the initial rate must still call ->set_rate().
+ */
+static void clk_test_recalc_ancestors_set_rate_stale_cache(struct kunit *test)
+{
+	struct clk_recalc_ancestors_context *ctx = test->priv;
+	struct clk *clk = clk_hw_get_clk(&ctx->leaf_hw, NULL);
+
+	ctx->pll.rate = DUMMY_CLOCK_RATE_1;
+
+	KUNIT_ASSERT_EQ(test, clk_set_rate(clk, DUMMY_CLOCK_INIT_RATE), 0);
+	KUNIT_EXPECT_EQ(test, ctx->leaf_set_rate_calls, 1);
+	KUNIT_EXPECT_EQ(test, ctx->pll.rate, DUMMY_CLOCK_INIT_RATE);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_INIT_RATE);
+
+	clk_put(clk);
+}
+
+static struct kunit_case clk_recalc_ancestors_test_cases[] = {
+	KUNIT_CASE(clk_test_recalc_ancestors_root_changed),
+	KUNIT_CASE(clk_test_recalc_ancestors_intermediate_changed),
+	KUNIT_CASE(clk_test_recalc_ancestors_sibling_updated),
+	KUNIT_CASE(clk_test_recalc_ancestors_set_rate),
+	KUNIT_CASE(clk_test_recalc_ancestors_set_rate_stale_cache),
+	{}
+};
+
+/*
+ * Test suite for a CLK_GET_RATE_RECALC_ANCESTORS clock whose ancestors can
+ * change rate behind the clock framework's back.
+ */
+static struct kunit_suite clk_recalc_ancestors_test_suite = {
+	.name = "clk-recalc-ancestors-test",
+	.init = clk_recalc_ancestors_test_init,
+	.test_cases = clk_recalc_ancestors_test_cases,
+};
+
 static int
 clk_multiple_parents_mux_test_init(struct kunit *test)
 {
@@ -3896,6 +4112,7 @@ kunit_test_suites(
 	&clk_register_clk_parent_data_device_suite,
 	&clk_single_parent_mux_test_suite,
 	&clk_uncached_test_suite,
+	&clk_recalc_ancestors_test_suite,
 );
 MODULE_DESCRIPTION("Kunit tests for clk framework");
 MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
diff --git a/include/linux/clk-provider.h b/include/linux/clk-provider.h
index c2b80cb3ab0b..6309588363a0 100644
--- a/include/linux/clk-provider.h
+++ b/include/linux/clk-provider.h
@@ -30,6 +30,9 @@
  * * CLK_IS_CRITICAL - do not gate, ever
  * * CLK_OPS_PARENT_ENABLE - parents need enable during gate/ungate, set rate and re-parent
  * * CLK_DUTY_CYCLE_PARENT - duty cycle call may be forwarded to the parent clock
+ * * CLK_GET_RATE_RECALC_ANCESTORS - do not use the cached clk rate, and re-read
+ *   the rates of all ancestors first, as they can change without the clock
+ *   framework knowing
  */
 /* Please update clk_flags[] in drivers/clk/clk.c when making changes here! */
 #define CLK_SET_RATE_GATE	BIT(0)
@@ -46,6 +49,8 @@
 #define CLK_IS_CRITICAL		BIT(11)
 #define CLK_OPS_PARENT_ENABLE	BIT(12)
 #define CLK_DUTY_CYCLE_PARENT	BIT(13)
+/* ancestor rates can change behind the clk framework's back, re-read them */
+#define CLK_GET_RATE_RECALC_ANCESTORS	BIT(14)
 
 struct clk;
 struct clk_hw;

-- 
2.53.0

