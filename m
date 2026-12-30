Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669864;
	b=PzUngOyWdn3JAPzweJgXNbO9SgkvW1pDxf7xC53SpHC7r5TK+J9OYKKz5GStrmMV95Nf
	 8zmlGc8KXMxnz91SYYt16uHvFVIFd+gAs9oCOB+ThfUaANttogLIEdwamHkUYbdn7iLq9
	 sV7svMsXOM4hCYi8uvYaX+v/myUWHEQ+puWXUQaFWewTq9AB7hq4TlX7peSyN5QNcfVxo
	 a13ijLyn+hODNmDu3klYRF34rIM+VLnBAA00gX8//I5E2sTA99K85GMU1zO15qXRwlQ7H
	 hWmCyLiP8Zu5C2dhSePZeZUU2+EFNNGBiiw307qjgYPxtYXQjFDLW24+xHNsWjBTycA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=udayHuNaZfkbSunAKT9fQ2PiwqMtDW06/o0u4taPlj0=;
	b=yYNpIgx/6h5Ut+3vMg/kfnAmIG8Gog4PBSvlj9Aymsbba6ZZcTd3Un53vqVgy2vMsIl2
	 tq3PfmIOviTWTYHhDvSq4z2+65UFkxSgi87XYqFS/pB9Nxj4qF8SNLjuNZIhQTD4anRr4
	 l/LBErMzx+hPMsB+lLQFeO6b3R36cUM/xieJ9l/9x2w7YfldQeyFWWLbrZ1jC7g+VdPsG
	 Pkb5bzbFeT7o+tYjJQjJv2QRJLZyOZxMb4tLKpVBAmhgbibMBGCnzP1Y7ZJbBj88ot3rZ
	 yDNA6BQt7bwjpeUgP8kn936NOPFupNfgs2KQ/3vM/2Oa8LBrHprimhi2ZYZYwQpGfWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=O7togGtS;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215FD60A2606
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 22:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 215FD60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=O7togGtS
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so49507325e9.1
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 14:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669863; x=1799274663; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udayHuNaZfkbSunAKT9fQ2PiwqMtDW06/o0u4taPlj0=;
        b=O7togGtSXwhDlI2if44ka+nOv/BoY8FnOdxhKIjX3SMc2N4bUh59WpnVspCT8+rcDK
         VYJGSepz94zQJt/isttBmVEvQ1+0XzurHNfXIU7GuqGbTQXYXqhdHopET6YNjADtrGzA
         aIvAxqNK2Mg2qvSGWZFwNDM5U6BIDqJuRPx4yAONU14M4EV3Qvkm5N2OrQck4MpJ1CeG
         xloE08lExAVobrsxbI8kba0KRNyOS7ZVOL8ohra+FBR70pKM+4ctN1+4ZpYmNjLDn3tU
         hJrmdRJXjAs2JailHTuWjuiIGA9JUtmmxCHGOtmCokOj7xzAYZNT5U42+MsbHFXTe3vm
         ze9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669863; x=1799274663;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=udayHuNaZfkbSunAKT9fQ2PiwqMtDW06/o0u4taPlj0=;
        b=pYE+tsQ+nKebMxGoR5JKtGPgBMzfXf4TMbNSslTuvYPSTV96w2R+KseJk9XZlbYjhq
         7X6SXOOakG0u5ZGOQNwKarj45ff888inIFafMypQAb6+YwuEQtIQaa5RL/btR9FTSvSr
         fCrGMVyTPIFTZnSJC7hVFx3IYLVGID85pdIr6qrFou+pQCKbPstMGPHajPKFBuUHpsno
         S/CHZJCoYaWG0LN24VgMjKNIs0PNm4aHTYarj3B2N0QVvczPs855UBIx+3yFccBZC1ZT
         bE7UJ2Rd+XMqCYT/PLSn7fL9dusrpzQA+f1Me/jWqHE/10B2DrcLB0k7B7eHcptkLqaA
         +BKA==
X-Forwarded-Encrypted: i=1; AL+hErGBmBsbgSpYagEfLLpYm1h8ljFNYPEC10nWl/CXXBxboHKatxTYVmkE892S5lZlUkZlillBsyxuVtY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/Qg4Eqznlk4ORN2NCs8Z4l1KftH0ecglaMfkvui+Tj0SW4CjS
	aM2G0tgMg2ijBW8qso0EI4qHgCTbOGOGGLhtxNdbmzI1eDpi980DEsWG3KaHJtjTCEg=
X-Gm-Gg: AZFdTZdJU11G0PY0HMjpGjT3gXssLQD0xHGmbiXRUTlmQdyzhz4yS9vM0Sa08/iLZsv
	0PY4BmsfG19g+8/nfnJZE262LpfehP37Xz4KeR/Nu72MJkMFW9hybfHgNBcwdFn0Wto1v+l/uth
	MM0FCED4kDLnrsRi4lmLN7omXwk29k5jxAs/ThvajFGuTdU4omv4ejq1I+mIoIE8BJ5cF9lPaZV
	IJQNAVrenB9Rjxz7RXdtJCYulYZsdmod1Bnwzzydsyw5Fwr7Lj7RPwEFGBDLv9VPaMAgXoANBES
	kk7BtxQGQFplxShEv9yZHLDmPd9N20xsUoPgKvSAnFGQIioLtVPgOjoCRT1wQe812137N1FN9qQ
	1aeolgwMM4JPmX/uiXHWGYNHcqXaMfmNL3I1ssib7Zjx9Vo6n15apYjVqDs5pXW/ohCUtMzHa6b
	IrHLsO77KtnpvlWB1mpnJqO8/T6cSWDdTDlz9zE1dB9VzlHTF5OQQYk9vOSLtZwVHvc0hpWN19i
	XGHO6Lqx4lYhBTZ0y5GDbIGV11Q/uMWBT/t8F6EJcipsx07KuvUMOyUTCK0m47TbY2UEekJmNe0
	ZHaFvGtbCmRUn8RMhGouajpaS1xtVWnzhuQRv6Mr1TiwO1Hytik9YUBzMGYM8VbqDfIy9A==
X-Received: by 2002:a05:600c:620b:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bdcf8b0938mr441098455e9.22.1798669862565;
        Wed, 30 Dec 2026 14:31:02 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm902187735e9.5.2026.12.30.14.31.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:02 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:41 +0100
Subject: [PATCH v2 06/15] clk: only record the rate requests of the
 consumers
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-6-bfa55375deb0@baylibre.com>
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
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=7933; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=s6f64XMwWlzevmehA22bapJototrs0JwqnjnikTwwv4=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZLbj9xSzjZda8O6/ujixrpDp1ziW+f9NhWqXOPOt
 txWvq6+o5SFQYyLQVZMkaWGu1r8naTWl1nTdW7DzGFlAhnCwMUpABO55sbIsGC+yX+dmWsOfJvx
 KOxkpNK6OatYV1UZl7x6Lzfl/3GLqxcZGW5vEazpnj5TaJcu29mWBPOn/LpLD4QEBDvNvP5/w8S
 yKzwA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

req_rate must be the last rate that a consumer requested. Currently, this
is not always true:

- clk_set_rate_range() records the clamped rate as a request. When the
  range becomes wider again, the clock does not return to the rate that
  the consumer requested.
- clk_set_rate() returns early if the clock already runs at the
  requested rate. It does not record the request, and an older request
  stays in place.

Do not record the request if another consumer protects the clock. The
request can only succeed because the clock already runs at the rounded
rate, and it must not move the clock when the protecting consumer changes
its range.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c      |  23 +++++++++--
 drivers/clk/clk_test.c | 106 +++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 125 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 9438e22f9c70..dd86e078c12e 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2643,13 +2643,28 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 	/* change the rates */
 	clk_change_rate(top);
 
-	core->req_rate = req_rate;
 err:
 	clk_pm_runtime_put(core);
 
 	return ret;
 }
 
+/*
+ * Set the rate a consumer asks for, and remember it. A request that another
+ * consumer's protection keeps from being applied is not remembered.
+ */
+static int clk_core_request_rate_nolock(struct clk_core *core,
+					unsigned long req_rate)
+{
+	int ret;
+
+	ret = clk_core_set_rate_nolock(core, req_rate);
+	if (!ret && !clk_core_rate_is_protected(core))
+		core->req_rate = req_rate;
+
+	return ret;
+}
+
 /**
  * clk_set_rate - specify a new rate for clk
  * @clk: the clk whose rate is being changed
@@ -2685,7 +2700,7 @@ int clk_set_rate(struct clk *clk, unsigned long rate)
 	if (clk->exclusive_count)
 		clk_core_rate_unprotect(clk->core);
 
-	ret = clk_core_set_rate_nolock(clk->core, rate);
+	ret = clk_core_request_rate_nolock(clk->core, rate);
 
 	if (clk->exclusive_count)
 		clk_core_rate_protect(clk->core);
@@ -2731,7 +2746,7 @@ int clk_set_rate_exclusive(struct clk *clk, unsigned long rate)
 	 * so before the consumer code path protect the clock provider
 	 */
 
-	ret = clk_core_set_rate_nolock(clk->core, rate);
+	ret = clk_core_request_rate_nolock(clk->core, rate);
 	if (!ret) {
 		clk_core_rate_protect(clk->core);
 		clk->exclusive_count++;
@@ -3572,7 +3587,7 @@ static int clk_rate_set(void *data, u64 val)
 	int ret;
 
 	clk_prepare_lock();
-	ret = clk_core_set_rate_nolock(core, val);
+	ret = clk_core_request_rate_nolock(core, val);
 	clk_prepare_unlock();
 
 	return ret;
diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index fb474142599b..428694a9868b 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -1231,12 +1231,50 @@ clk_test_single_parent_mux_set_range_no_request(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_2);
 }
 
+/*
+ * Test that a rate request is not ignored if the clock already runs at the
+ * requested rate.
+ */
+static void
+clk_test_single_parent_mux_set_range_request_current_rate(struct kunit *test)
+{
+	struct clk_single_parent_ctx *ctx = test->priv;
+	struct clk *clk = clk_hw_get_clk_kunit(test, &ctx->hw, NULL);
+	struct clk *parent = clk_hw_get_clk_kunit(test, &ctx->parent_ctx.hw,
+						  NULL);
+	int ret;
+
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+
+	/* First request */
+	ret = clk_set_rate(clk, DUMMY_CLOCK_RATE_1);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The parent moves the clock away from the requested rate */
+	ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_2);
+
+	/* Second request, for the rate that the clock already has */
+	ret = clk_set_rate(clk, DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* Both requests are in the new range */
+	ret = clk_set_rate_range(clk, DUMMY_CLOCK_INIT_RATE, ULONG_MAX);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The clock must have the rate of the second request */
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_2);
+}
+
 static struct kunit_case clk_single_parent_mux_test_cases[] = {
 	KUNIT_CASE(clk_test_single_parent_mux_get_parent),
 	KUNIT_CASE(clk_test_single_parent_mux_has_parent),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_disjoint_child_last),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_disjoint_parent_last),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_no_request),
+	KUNIT_CASE(clk_test_single_parent_mux_set_range_request_current_rate),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_round_rate_child_smaller),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_round_rate_parent_only),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_round_rate_parent_smaller),
@@ -1889,6 +1927,72 @@ static void clk_range_test_set_range_get_rate_lowered(struct kunit *test)
 	clk_put(clk);
 }
 
+/*
+ * Test that bringing a clock inside a new range is not taken as a request, so
+ * that widening the range again gives the clock back the rate asked of it.
+ */
+static void clk_range_test_set_range_keeps_request(struct kunit *test)
+{
+	struct clk_dummy_context *ctx = test->priv;
+	struct clk *clk = clk_hw_get_clk(&ctx->hw, NULL);
+	int ret;
+
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+
+	/* The consumer requests a rate */
+	ret = clk_set_rate(clk, DUMMY_CLOCK_RATE_1);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The new minimum is above the request. The clock moves up to it. */
+	ret = clk_set_rate_range(clk, DUMMY_CLOCK_RATE_2, ULONG_MAX);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_2);
+
+	/* The request is in the range again */
+	ret = clk_set_rate_range(clk, 0, ULONG_MAX);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The clock must return to the requested rate */
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_1);
+
+	clk_put(clk);
+}
+
+/*
+ * Test that a request made while another consumer protects the clock is not
+ * remembered: when that consumer widens its range, the clock keeps its rate.
+ */
+static void clk_range_test_set_range_protected_request(struct kunit *test)
+{
+	struct clk_dummy_context *ctx = test->priv;
+	struct clk *owner, *other;
+	int ret;
+
+	owner = clk_hw_get_clk(&ctx->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, owner);
+
+	other = clk_hw_get_clk(&ctx->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, other);
+
+	ret = clk_set_rate_range(owner, DUMMY_CLOCK_RATE_1, DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	ret = clk_set_rate_exclusive(owner, DUMMY_CLOCK_RATE_1);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The range turns this request into the current rate: no error */
+	ret = clk_set_rate(other, DUMMY_CLOCK_INIT_RATE);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+
+	/* The request of the other consumer is now in the range */
+	ret = clk_set_rate_range(owner, 0, ULONG_MAX);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(owner), DUMMY_CLOCK_RATE_1);
+
+	clk_rate_exclusive_put(owner);
+	clk_put(other);
+	clk_put(owner);
+}
+
 static struct kunit_case clk_range_test_cases[] = {
 	KUNIT_CASE(clk_range_test_set_range),
 	KUNIT_CASE(clk_range_test_set_range_invalid),
@@ -1901,6 +2005,8 @@ static struct kunit_case clk_range_test_cases[] = {
 	KUNIT_CASE(clk_range_test_set_range_set_round_rate_consistent_higher),
 	KUNIT_CASE(clk_range_test_set_range_get_rate_raised),
 	KUNIT_CASE(clk_range_test_set_range_get_rate_lowered),
+	KUNIT_CASE(clk_range_test_set_range_keeps_request),
+	KUNIT_CASE(clk_range_test_set_range_protected_request),
 	{}
 };
 

-- 
2.53.0

