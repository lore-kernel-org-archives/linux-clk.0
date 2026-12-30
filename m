Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669861;
	b=KftkbP69O1QC1s6IiOqorlVVhkekVgcl4MN1zIo0m3YIReidafuiyiBuhDQ2mp6QIeZP
	 CFSEQ47CMd3nPSjQOWOUEINowYWa9SZsGtc8YTzpezZCvaLZ+H5XWZLIz+4X6DA19IpsJ
	 WU6OytaTsZ3JkRxwdGTGp0tAF8ArZQge97wxEmVaMX0V8oHik7JzBBQJ/ttoud0eKcLnY
	 fVtBaQabjf0rPv6+WGUp9q7JzjR5W2EFDjSJMrPVKxixnfL0QEQoYczzdpoEgQ+KpIKtg
	 6SSjvUZm1IBsrg9lk5JWPzIdsdwBgTGPNHGrnuhAIum1zqWZoDvaQT+/W1N59QWs2ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=KJEu/OAv5xzbFu/f0auazL69MsXEUHZstVNSSQJrxNc=;
	b=up2MO3747dfo0FXyO9wwdWS+Kf+NH28+nKnMwYes/QztKRRIHqHUi9pQCsEKKRTtQFBM
	 BJ9EB34xJapauQ85iAscU8o6NWt6jetbs/nEXntAe7GZ50dr4V5hQt73zsTzgvQrSj4E7
	 Q9Xornw1EIosMKHQWFVB42YRprZRHRkW1dTd94cn81nN/XAbsyvRT3toklta7wBF999oB
	 MQD92mcJ/7YYsVkgtrbXj5hBl+/ZcO/zFJK0LuXhnPnuWs2YkFLyWmxFpigRxJm//MAeu
	 yFuDD+zgPmTyrRV/6qgwKw9fmty0GXTlDov8AJ0Oja7sxz5U0ah7pmsQ+U8P9LxSnww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=T5Yh9Fm9;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2847606A68F
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 22:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2847606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=T5Yh9Fm9
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so24008165e9.1
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 14:31:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669859; x=1799274659; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KJEu/OAv5xzbFu/f0auazL69MsXEUHZstVNSSQJrxNc=;
        b=T5Yh9Fm9pyFta6oNSKBoYskW3LDc6Ut2mNs3MyIYg0fH+9Ul87/sThSUkvKCOiBTgo
         sO0FS0Fmsy/sR/Y7YrzrcTCSSw/nTMnsscUAe/GO5O6VfLTNTkzekoF8yqA3VZBmB46g
         Tub/J5xdQKLFJ2vt3r/p7bXF6A/3i6+P0jT/NXsEIv+t8J2g1C5m6XAJvfOKD9ey7Xm6
         PbKQ+CwjF7zOlwOgilD5BqYgPFSh4fZIeo1PO9bjYSf4tVLn4poAykNqmNypYRJSlWjw
         saEsmI9wmGZgpORCm66LEs/0meLdTLeII0yMGA19Vr8a9HKn0Sq72Qpe462/FcxXMK5J
         cJSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669859; x=1799274659;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KJEu/OAv5xzbFu/f0auazL69MsXEUHZstVNSSQJrxNc=;
        b=1Ya3dpeC0p7CPzOg9PwOkDwzTK7uYNKDH+qV9RuIGW9F3zemx47dB9yFDIipCdbzDY
         jlZo/QANJIrlMr8qCgbPNbNvWUpl8Z6csUQBNOIViIfOtU58oOV4kmN7DVS+lGhqfib4
         FA/YO+r1L4ThQ+VRZ4xCrq66j8av8T4mIHIKPJbG/Va4fnoLcX23RBHdzcPbmRE8B9mV
         RCusHunqGv+mkV/UMACkGxbxAFz+NtNAPg5xEEZR2UUhH2DeUEv8xFksa/mA/n3Xu+os
         cuCzEKgCeGGV6MyDCHQ5N6UTeHAXEqLG1ZK1blQE+BFJzyefs/V+l1EbHZgXlUfyZLDy
         lYGw==
X-Forwarded-Encrypted: i=1; AL+hErFpOsLtiMaSE3x/eTiZiEkfNGCEyeAP6sRh216W9W58FU2UFtAXbfyAlIxcxtQyVTMaMql+VtNYbCA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSwgUg1aChoytxOSk5dWPA4yW/zpboWr5B/oj/oXXwZDwodEGh
	RCfVGTt1RA4+p880Ou3UgbZK0LdnNWStT9fmSbJ5dczjUi+cDuB37p2rb7Qv+g15ZGo=
X-Gm-Gg: AZFdTZcP6+UQHPYP5PlWdhN9ODCWpsLjB8oSu/jAMODwdcrHTPY7WTGnrdbrUDWbd+W
	hB6tgYH9qCkBcWdmIsFa7/++H9TPzmbx+YZvPmz0Hhr/6ODKhaxnOpc7y6jm7HM4ffu+2I3kZ8Y
	P7/UHuX55eeTJWkxNPOGdf3A/2FrvimoC1EtJ6ROFNDQ9XNl4ByIjbCr05zo1M1Qmx2kXcivYQt
	Ey1rn2HtbWldWEalxB668+VQVBklqAtWdpBRm392vpAslhvXIFY7fD/waT6udKD2XTGWaQZ9nK2
	TxWvic5pi889Yg+WLqLDfaUtl9bNaQHGFSs5LXOxY3ywixHNU2KdeFt18JVNasXflshMOG5QYIS
	PpylMpjok2GAEbh+sknqHx807QrDLMw3csiPz3xr0RAmd3TGeBnCnTzxpNV1QHAHjrLyJJ6aSdb
	oJvqUKyizwlRbsk6I3U2P2f4Z+6rZZ51QXWvbrih21HSquSSMhrXAztgKE5cp1p3D248oe1Nh3K
	FXx8ArGhf9zx6IpaVRGMhX/SSBJZGbM/gEWojP1P3HST/zx3THYgzIjvgHoyJIQSvXoCgctBGci
	L3qSYqfJBIcNFQQgMvAp7c+JbBfN2WIwMYrnmXrrTtNqhcU3giWrx+B0YWe34FgJYEYTqw==
X-Received: by 2002:a05:600c:45d3:b0:4bf:47a0:a107 with SMTP id 5b1f17b1804b1-4bf47a0a21emr11580825e9.9.1798669859386;
        Wed, 30 Dec 2026 14:30:59 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1137937615e9.8.2026.12.30.14.30.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:30:58 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:39 +0100
Subject: [PATCH v2 04/15] clk: apply the range of pass-through clocks in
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-4-bfa55375deb0@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9247; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=60Si0EePwTesSUmAk3cFrgcny64/Xhx/eqOpuxm3UDQ=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZLlk89ucgzrvbrg55u0w59fKe2K7515SGLr2b+Ma
 f/9f1Q97yhlYRDjYpAVU2Sp4a4Wfyep9WXWdJ3bMHNYmUCGMHBxCsBEhCUZ/hdMztvMa6x5c637
 hZ9nLva2mf7OWRr9RHFGBrvq4R0hO9sY/qedU7D6J77tsDOXpUBa8vWDy+vqO+oq32SXvKztFVS
 J4AAA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

A pass-through clock has no determine_rate() and propagates rate
requests to its parent. The framework expects such a clock to run at the
rate of its parent. Thus the rate range of the clock also applies to the
parent. However, in clk_set_rate(), the range of the child is not passed
to its parent.

Forward the rate request through pass-through clocks in clk_set_rate(),
as clk_round_rate() does. The first clock that can round the rate then
gets the accumulated range.

clk_set_rate() now returns -EINVAL if that clock cannot round to a rate
in this range.

Fixes: 1c8e600440c7 ("clk: Add rate constraints to clocks")
Cc: <stable+noautosel@kernel.org> # clk_set_rate() behaviour change
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c      |  53 ++++++++++++++++--------
 drivers/clk/clk_test.c | 110 +++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 145 insertions(+), 18 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index bb6b3aa6807b..ecadf4c55401 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2331,14 +2331,18 @@ static void clk_calc_subtree(struct clk_core *core, unsigned long new_rate,
 }
 
 /*
- * calculate the new rates returning the topmost clock that has to be
- * changed.
+ * Calculate the new rates returning the topmost clock that has to be changed.
+ *
+ * The range of the request is the one of the clock, narrowed by the
+ * pass-through clocks the request came up through: they run at the rate of
+ * the clock, so their consumers constrain it as much as its own do.
  */
-static struct clk_core *clk_calc_new_rates(struct clk_core *core,
-					   unsigned long rate)
+static struct clk_core *clk_calc_new_rates_req(struct clk_core *core,
+					       struct clk_rate_request *req)
 {
 	struct clk_core *top = core;
 	struct clk_core *old_parent, *parent;
+	struct clk_rate_request parent_req;
 	unsigned long best_parent_rate = 0;
 	unsigned long new_rate;
 	unsigned long min_rate;
@@ -2355,25 +2359,23 @@ static struct clk_core *clk_calc_new_rates(struct clk_core *core,
 	if (parent)
 		best_parent_rate = parent->rate;
 
-	clk_core_get_boundaries(core, &min_rate, &max_rate);
+	/* determine_rate() is free to modify the request */
+	min_rate = req->min_rate;
+	max_rate = req->max_rate;
 
 	/* find the closest rate and parent clk/rate */
 	if (clk_core_can_round(core)) {
-		struct clk_rate_request req;
-
-		clk_core_init_rate_req(core, &req, rate);
+		trace_clk_rate_request_start(req);
 
-		trace_clk_rate_request_start(&req);
-
-		ret = clk_core_determine_round_nolock(core, &req);
+		ret = clk_core_determine_round_nolock(core, req);
 		if (ret < 0)
 			return NULL;
 
-		trace_clk_rate_request_done(&req);
+		trace_clk_rate_request_done(req);
 
-		best_parent_rate = req.best_parent_rate;
-		new_rate = req.rate;
-		parent = req.best_parent_hw ? req.best_parent_hw->core : NULL;
+		best_parent_rate = req->best_parent_rate;
+		new_rate = req->rate;
+		parent = req->best_parent_hw ? req->best_parent_hw->core : NULL;
 
 		if (new_rate < min_rate || new_rate > max_rate)
 			return NULL;
@@ -2383,7 +2385,9 @@ static struct clk_core *clk_calc_new_rates(struct clk_core *core,
 		return NULL;
 	} else {
 		/* pass-through clock with adjustable parent */
-		top = clk_calc_new_rates(parent, rate);
+		clk_core_forward_rate_req(core, req, parent, &parent_req,
+					  req->rate);
+		top = clk_calc_new_rates_req(parent, &parent_req);
 		new_rate = parent->new_rate;
 		goto out;
 	}
@@ -2407,8 +2411,10 @@ static struct clk_core *clk_calc_new_rates(struct clk_core *core,
 	}
 
 	if ((core->flags & CLK_SET_RATE_PARENT) && parent &&
-	    best_parent_rate != parent->rate)
-		top = clk_calc_new_rates(parent, best_parent_rate);
+	    best_parent_rate != parent->rate) {
+		clk_core_init_rate_req(parent, &parent_req, best_parent_rate);
+		top = clk_calc_new_rates_req(parent, &parent_req);
+	}
 
 out:
 	clk_calc_subtree(core, new_rate, parent, p_index);
@@ -2416,6 +2422,17 @@ static struct clk_core *clk_calc_new_rates(struct clk_core *core,
 	return top;
 }
 
+/* Calculate the new rates for a rate, within the range of the clock alone */
+static struct clk_core *clk_calc_new_rates(struct clk_core *core,
+					   unsigned long rate)
+{
+	struct clk_rate_request req;
+
+	clk_core_init_rate_req(core, &req, rate);
+
+	return clk_calc_new_rates_req(core, &req);
+}
+
 /*
  * Notify about rate changes in a subtree. Always walk down the whole tree
  * so that in case of an error we can walk down the whole tree again and
diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 0505ed357b20..3159f171dc0c 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -1443,6 +1443,115 @@ clk_orphan_two_level_root_last_test_suite = {
 	.test_cases = clk_orphan_two_level_root_last_test_cases,
 };
 
+static int clk_pass_through_test_init(struct kunit *test)
+{
+	struct clk_single_parent_two_lvl_ctx *ctx;
+	int ret;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	if (!ctx)
+		return -ENOMEM;
+	test->priv = ctx;
+
+	/* The root rounds, and accepts any rate it is asked for */
+	ctx->parent_parent_ctx.rate = DUMMY_CLOCK_INIT_RATE;
+	ctx->parent_parent_ctx.hw.init =
+		CLK_HW_INIT_NO_PARENT("root-parent", &clk_dummy_rate_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->parent_parent_ctx.hw);
+	if (ret)
+		return ret;
+
+	/* No ops and CLK_SET_RATE_PARENT: both clocks below are pass-through */
+	ctx->parent_ctx.hw.init =
+		CLK_HW_INIT_HW("intermediate-parent",
+			       &ctx->parent_parent_ctx.hw,
+			       &empty_clk_ops, CLK_SET_RATE_PARENT);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->parent_ctx.hw);
+	if (ret)
+		return ret;
+
+	ctx->hw.init = CLK_HW_INIT_HW("test-clk", &ctx->parent_ctx.hw,
+				      &empty_clk_ops, CLK_SET_RATE_PARENT);
+	return clk_hw_register_kunit(test, NULL, &ctx->hw);
+}
+
+/*
+ * Test that a rate asked of a pass-through clock beyond its range moves the
+ * root only as far as the range allows, which is also what rounding says.
+ */
+static void clk_pass_through_test_set_rate_range(struct kunit *test)
+{
+	struct clk_single_parent_two_lvl_ctx *ctx = test->priv;
+	struct clk *clk = clk_hw_get_clk_kunit(test, &ctx->parent_ctx.hw, NULL);
+	long rounded;
+	int ret;
+
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+
+	/* Only the pass-through clock has a range, the root has none */
+	ret = clk_set_rate_range(clk, DUMMY_CLOCK_INIT_RATE, DUMMY_CLOCK_RATE_1);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* Rounding a rate above the range gives the top of the range */
+	rounded = clk_round_rate(clk, DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, rounded, DUMMY_CLOCK_RATE_1);
+
+	/* Setting that rate must give what rounding promised */
+	ret = clk_set_rate(clk, DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_1);
+}
+
+/*
+ * Test that the range of a pass-through clock is honoured when the rate is
+ * asked of another pass-through clock below it.
+ */
+static void clk_pass_through_test_set_rate_range_below(struct kunit *test)
+{
+	struct clk_single_parent_two_lvl_ctx *ctx = test->priv;
+	struct clk *parent = clk_hw_get_clk_kunit(test, &ctx->parent_ctx.hw, NULL);
+	struct clk *clk = clk_hw_get_clk_kunit(test, &ctx->hw, NULL);
+	int ret;
+
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+
+	/* The range is on the middle clock, between the leaf and the root */
+	ret = clk_set_rate_range(parent, DUMMY_CLOCK_INIT_RATE,
+				 DUMMY_CLOCK_RATE_1);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/*
+	 * The leaf has no range of its own, and asks for a rate above the
+	 * parent range
+	 */
+	ret = clk_set_rate(clk, DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The chain runs at the rate of the root, capped by the middle clock */
+	KUNIT_EXPECT_EQ(test, clk_get_rate(parent), DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_1);
+}
+
+static struct kunit_case clk_pass_through_test_cases[] = {
+	KUNIT_CASE(clk_pass_through_test_set_rate_range),
+	KUNIT_CASE(clk_pass_through_test_set_rate_range_below),
+	{}
+};
+
+/*
+ * Test suite for the rate range of pass-through clocks.
+ *
+ * A pass-through clock sends each rate request to its parent. The root clock
+ * accepts all rates.
+ */
+static struct kunit_suite clk_pass_through_test_suite = {
+	.name = "clk-pass-through-test",
+	.init = clk_pass_through_test_init,
+	.test_cases = clk_pass_through_test_cases,
+};
+
 /*
  * Test that clk_set_rate_range won't return an error for a valid range
  * and that it will make sure the rate of the clock is within the
@@ -3889,6 +3998,7 @@ kunit_test_suites(
 	&clk_orphan_transparent_multiple_parent_mux_test_suite,
 	&clk_orphan_transparent_single_parent_test_suite,
 	&clk_orphan_two_level_root_last_test_suite,
+	&clk_pass_through_test_suite,
 	&clk_range_test_suite,
 	&clk_range_maximize_test_suite,
 	&clk_range_minimize_test_suite,

-- 
2.53.0

