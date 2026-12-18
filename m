Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620728;
	b=AGKhyx1nSdsNqQPlJkuS6Yp57k1MsnTQy/2uyLfGlogVJmF3fQNL8RU324AytLfXRspF
	 peSyzu0HpAQBbXq9oouPHpweVifHo1S4pwiVL0XL74+eCh7MJ/0VZZIAMwMZENPTJC4/x
	 3IEJzO/XcZtcriUE30neSIMJwdWzZ+iIy1DWbu+PQnXfeN80P2A8T8LkNI97xruG77Pj8
	 dF89DktqWIUjfJoJmSkDGe5atq4rpLU+IpnW2cHe+QY9nrIqLt1HTROi/HcuQo6PdNekY
	 fwi+8mPeGSlAKQfbW1+fbjnszQQ7D7xAHQPCf5hZV5wighKUNkZYTvqalFTQ3Ji3u0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ffHpL/UP2GG5abwcoh3GdadGsfmMAcNmRDJAw5W6Lmo=;
	b=PA9PFp2L/TasK6/TSBK1CRODDlvdI4Lc2H0YsOYEUl7MUy7tt3gPJaJ8Y6bCqHokMv1q
	 5yzWutx1OGbVgUmvikCqaH3MMjUBV8tjcgFQVru8pcHv52VSSYVtGHklhzx1bHYSUsPUf
	 onw9rJ6loKAXHYiRwKaRtbI54Zyohb4+GBKgxo7GCUwpaDiB6oMZoI6pGmgFZPy3/TnBF
	 061y46ocb7S6pV9lCFpmZWCYHDrdMdyKO8v2jerxQGGiE4E+PkZ0X16D3nZsvcS/emz+k
	 z1QGxq/pTDd6T+KM4hMfLCGfsYcGRDbwwo3s11KnY774rclaQnXODYiER/6JrMsEb+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MQNXsBzk;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6867606A69D
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 19:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6867606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MQNXsBzk
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so20728635e9.2
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 11:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620726; x=1798225526; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ffHpL/UP2GG5abwcoh3GdadGsfmMAcNmRDJAw5W6Lmo=;
        b=MQNXsBzkMWWVP2JQ5CuHn9hVkEyYXBlI3wiZIDmU8vzuIqGNEHHFIIYaF5d1Hpz+v/
         n6QgTR9BE4UjMGxxlPfDkUkCqxFH6AGpbuRHo0CeyX078dvndRn1OxyRskdfl5CCD/Vd
         cGAMlpHNj6TjO4sWryPtSFqSb0wATJdajcTfVB7UCvVPwtDoQ1MVMP0Q+qknihipsopv
         ozRiAcdtc+TLJRC7O0T58M18Q7LCF1zBNb21m2JFVhKU/ep/VvhVw7gWbMuhi1rg+W9a
         aSOszi3KKNBBbfy15P3KDx87lXO5KAYr09Oe2B3BR0yKEY2kpy8xRR1pg3C+sMrqjROl
         miyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620726; x=1798225526;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ffHpL/UP2GG5abwcoh3GdadGsfmMAcNmRDJAw5W6Lmo=;
        b=bwGWEx35QfeNkJ1oz+taR3mFwUt7EOFM7nh8DrY1YcCKcPKasnwc4ISpvcoO6Fi4Cx
         bhf6MTmL3SDm9sbhu4KNrM41gz8lO7YGfdzpsxCx2DmXi8XM5gM3xtEas2gJXaKg3fdq
         rysm3oTtGGSuybBIjinth86u77VqU2YjGC/28yzoP0DRIXn07G0+Q5/A3jzh1mHy2Qi7
         SJxE2b4vqkCUmTeje2opfJfmhurtYfnP/Ux7AzMyIWnTJncw6AC9jtVKDoxSzpz96o+8
         YKoWNL9H0W9Be69KKX422XLRHMm8LGtvEVxweP5nJN3tmm4mujVAs0/+MZR/BecAAJTj
         xcOg==
X-Forwarded-Encrypted: i=1; AL+hErEn91NiGqRPSJ7Sygc9NzS/a9yrcg3gOPYouwuPlq7IYn700LYXQxXyzSJbMPs7baC4+LbgDDyWoa0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBOxRNvG3HxjfadN7OyB0X1Z+x1mZYJ7fdIN/0Deo8fJ5BLNqv
	+oo1O2vNTgywF5ccDnyQ/kNHEHfDT3qSoYTkeL/DeSVjho9sLwgbmBDz2zhKlkN/cXI=
X-Gm-Gg: AZFdTZe++yn6EvSrbM4eA9pYy06u2F20ZhbpoALgl7WyIjYtLrl3coRTRcCbxwmf5PV
	wgawaE7ODDPaCa4VUDcEyyO53bWSzrVBs6t6qTU6fWdmqbhnlsdHMpQcwGg2GSnDnfGCv5WXRSu
	ViJrxXICK25avmVRIk1H87D80qJ5HVMDAxg0Geml+9rgI6R0m2W+j9YgfROsjZHTom0t04Q1vLN
	CyuquK+QO7nZ8K1E/GA+4cxNOGWzXGeVlLn2NmL8PFfyw/lszMPdU+iRo4ocYHZ6gZ8GVdGnr7H
	sMpRz/3IDc+uJm8s9VMhuz3wiSk0zV3bXy3BzL1NGhF7pKqMG9Xgx2/+3NZ0OKsOV4w9aIp6gs6
	ZRAKDgqB5CyjdCKGR+gi2/+V27G35alEPqUYNsPci/qXwqgrJ8EwYt8IZhWGGKjtVLE8wd8u6Hq
	uF6F2+gurfokvL5HjLHFcKXcmvLFs70g9I0WugscsjfZ1c4pBAji86QeZVXYiZaFWduDCX5G6VT
	WC6q71kCknbJDj7tF19Fvl8Tp8TGBNRyfw+tlq0FM9zo3IO3Ai1WpX3t/7V/kTb5jdpEoazZYAH
	OSTUm40XNUzMt/Mt912tFu+oQmwrjMrTBQs/AZGjTe6pR5Lkj0/voS5HbwFqqZZN20D4JA==
X-Received: by 2002:a05:600c:848a:b0:4bd:98bf:d9b3 with SMTP id 5b1f17b1804b1-4bd9e0de1f4mr130433015e9.26.1797620726220;
        Fri, 18 Dec 2026 11:05:26 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm23333705f8f.4.2026.12.18.11.05.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:25 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:11 +0100
Subject: [PATCH 5/9] clk: move the protection a clock carries when it is
 reparented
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
Message-Id: <20261218-clk-ccf-range-fixups-v1-5-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>, 
 Mike Turquette <mturquette@linaro.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Stephen Boyd <sboyd@codeaurora.org>, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-doc@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4382; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=GLfAZTb38Fl03kH0HBPXL6fISfuH/aol06PY7SXsDqE=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza/SeBjaJH6tlue23zy7t7Xu6ZmV68o9vu8OUgu5I
 PFVNHRTRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACYS/oGR4eg7ucSvc9RVyq74
 dCxf/zLdSOh6qdDbmVff/r6jG7WhNpGR4contg1TAuo0GArStZ0+HSttmt98Z89hY95NnXyLAkV
 +cgEA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The protection of a clock also applies to all the clocks above it.
clk_hw_reparent() and orphan adoption can move a protected clock. When
this occurs, the protection stays on the old parents and the new parents
do not get it:

- The new parent can change its rate while the clock is protected.
- The old parents stay locked.
- When the clock releases the protection, the framework gives the
  warning "already unprotected" for the new parent, or removes a
  protection that another clock has on it.

clk_set_parent() and clk_set_rate() do not move a protected clock.

Move the protection in clk_reparent(): take it on the new parent and
release it on the old parent.

Fixes: e55a839a7a1c ("clk: add clock protection mechanism to clk core")
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c      |  6 ++++++
 drivers/clk/clk_test.c | 58 ++++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 64 insertions(+)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 816a1d4dac6f..e33f99c29f9b 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2140,6 +2140,12 @@ static void clk_reparent(struct clk_core *core, struct clk_core *new_parent)
 {
 	bool was_orphan = core->orphan;
 
+	/* The protection on the clock moves with it to the new parent */
+	if (clk_core_rate_is_protected(core)) {
+		clk_core_rate_protect(new_parent);
+		clk_core_rate_unprotect(core->parent);
+	}
+
 	hlist_del(&core->child_node);
 
 	if (new_parent) {
diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 26fe5ab4a876..d31ab87a5147 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -1613,6 +1613,63 @@ static struct kunit_suite clk_pass_through_test_suite = {
 	.test_cases = clk_pass_through_test_cases,
 };
 
+/*
+ * Test that the protection of an orphan follows it to the parent it finds:
+ * once registered, that parent cannot change rate, and releasing the
+ * protection releases it on the parent too.
+ */
+static void clk_protect_reparent_test_orphan_adopted(struct kunit *test)
+{
+	struct clk_single_parent_ctx *ctx;
+	struct clk *clk, *parent;
+	int ret;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+
+	/* The clock is an orphan: its parent is not registered */
+	ctx->hw.init = CLK_HW_INIT("test-clk", "parent-clk", &empty_clk_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->hw);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* Protect the rate of the orphan */
+	clk = clk_hw_get_clk_kunit(test, &ctx->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+	ret = clk_rate_exclusive_get(clk);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* Register the parent. The orphan moves below it. */
+	ctx->parent_ctx.rate = DUMMY_CLOCK_RATE_1;
+	ctx->parent_ctx.hw.init =
+		CLK_HW_INIT_NO_PARENT("parent-clk", &clk_dummy_rate_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->parent_ctx.hw);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The protection applies to the parent: its rate cannot change */
+	parent = clk_hw_get_clk_kunit(test, &ctx->parent_ctx.hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	KUNIT_EXPECT_EQ(test, clk_set_rate(parent, DUMMY_CLOCK_RATE_2), -EBUSY);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(parent), DUMMY_CLOCK_RATE_1);
+
+	/* Without the protection, the rate of the parent can change */
+	clk_rate_exclusive_put(clk);
+
+	KUNIT_EXPECT_EQ(test, clk_set_rate(parent, DUMMY_CLOCK_RATE_2), 0);
+}
+
+static struct kunit_case clk_protect_reparent_test_cases[] = {
+	KUNIT_CASE(clk_protect_reparent_test_orphan_adopted),
+	{}
+};
+
+/*
+ * Test suite for the protection of a clock moving to another parent.
+ */
+static struct kunit_suite clk_protect_reparent_test_suite = {
+	.name = "clk-protect-reparent-test",
+	.test_cases = clk_protect_reparent_test_cases,
+};
+
 /*
  * Test that clk_set_rate_range won't return an error for a valid range
  * and that it will make sure the rate of the clock is within the
@@ -4120,6 +4177,7 @@ kunit_test_suites(
 	&clk_orphan_transparent_single_parent_test_suite,
 	&clk_orphan_two_level_root_last_test_suite,
 	&clk_pass_through_test_suite,
+	&clk_protect_reparent_test_suite,
 	&clk_range_test_suite,
 	&clk_range_maximize_test_suite,
 	&clk_range_minimize_test_suite,

-- 
2.53.0

