Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669863;
	b=OJSYRNcsFuxAAJgCcwTDR9U9IBc87gq8hcqCvyVCd0ZDtwb7HGetocbyy7yDwosONIAC
	 OLAp0G7FNGzNZG6CMgXuISx1+rvfS6HmBftSEraO5/LWSYybwFgNz/M/FiojBXmvCU2/o
	 vpnk9uDhDPtX9cO8OC408la4LpPQ76GwVLXMni10mqQ77nQLurIZlq611DNOEJ+UAINen
	 ldvyYCvxfd2cCp5HtgoDgi/xMuUcksVtWcuPVDtbJkuw+atnedIBwu81o6+2gM3WCGt4b
	 6F8MRCCswTcRtWHFubkKempc90Lmz9lanj8uBLzPiu/k0gMT4bHuP/X4y6GpKft4nBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=t6zs+uGbCBtE0s9dt0Sy9anvJ8Ct9/4qwGAPXGd9QRA=;
	b=1gRrRueOkCQ5uqw6IO//eFmTEx6DvikFdm+UdoPF9OU9GjnQ6ztEmH8pjAbiB0YX1pHv
	 NtLZzHOO/lSWDX0WoyQ2uF9lvvl8GjYzEtEgKhC6LyLz64v3WK8WTyl7yD5uNGyM99yaj
	 z9SqJXYU8vTEgAX+yqRlOCsSM9pZ7k2JGvpNgp3e55+5TkZMNfGhmVFQNyOBPldtn/fIT
	 dyFdRebpJJeEqd+i1jOqEJWCYA/BxLxYaWaeLYxb/974fkJnSkaJCQOpiqKOmfJbZJFR+
	 BID4dWZc6zhci74zJcKTJBg+gBKgFZ5qwA/AGR0YgWvTVrItsz9/coQnqHw3utku3yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=f6hsYY0T;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A70606A69F
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 22:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5A70606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=f6hsYY0T
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efdb556955so3976614f8f.3
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 14:31:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669861; x=1799274661; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t6zs+uGbCBtE0s9dt0Sy9anvJ8Ct9/4qwGAPXGd9QRA=;
        b=f6hsYY0TN74tMyrZfd9zkm3S0Yr3W2fBY3dHCgJDpicOIO/gjO2CpUttQ67FWcOHqy
         zY2HwMRZ1WNESH6awOevih9EoJXF6T6x8C/i+xVoppPlPOMbFhaE/2wSLQkRWGkEp6tm
         BUEAJaVSKU2Q2Smi8KyJZbBWUyOcVUqBWOambQ1N07Hnd0/p7R+xHaIDVqwqc66r+v3m
         miX7eiRC6xK/xEq31v/5O9I08HcYdMWidUDTalQ19di/8j26ryTe1DKd2YZQmJUkNuCc
         +qVrHv40QYlIAK1oJJoQ8tQxZpBcuKieCUYdj7D1FEb2Hu3LBj5/6MWv97dGq2mqtTxS
         MByQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669861; x=1799274661;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t6zs+uGbCBtE0s9dt0Sy9anvJ8Ct9/4qwGAPXGd9QRA=;
        b=brfZChfZU8YvGTgSilbnYAz+P1kWQ9elNHpzS/fOnD9AXSvMu0TEtQ0DLl9cseDjts
         Q0//MxVdfExHI/wQelIAEz+rtLFiZuoz4VxSOegOzwE/1o9lyQiikuwDQMr9LAhLhNUu
         TdjUcrDiWS6xJHn7P1VZdkH3gOFBdOXLdd4WCo0ob/NiC3YK0H/zUxlFLvDtwk/xlVpo
         /6TK24vLuo+ivaqCT1EWedCrOcJVYkKq8A9GBwyoE4rN7oUmnrC5giEcGDOSS6+kuh4l
         h6qZBoCSJzhgoVi1rVzcerZo22czPoidgiWkprLnqUc/b8aHB3OPIHoS2stqCcbNmDXB
         QKvQ==
X-Forwarded-Encrypted: i=1; AL+hErEcTo3VRKOSVPZig86qy/sgW+JhfgeQX3oqbOBA4TJyuywoSMWpNyRJCs6/lyfIBm+elRghF3BWsFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiZCZaCrebjmN7Nn70nlp8efqrcdueUwLyHISdGxT43jr/G9kY
	GNfbM/vt/Y9yZcWHd9YnSphXUu9NtI/2Ci5HHIblkh5BGwa9Wfs4ivu8NgF7H4iYZ3c=
X-Gm-Gg: AZFdTZdyargwTHIza+NKbpnqAjjQxRfzqeJC96NauFhIuigQ3RGRQGNg6rJjxWD4C4+
	TJO6bFN1vWUx55lQzaFW7gxBOmIP1raFrJeW+omKSkVYr23IQvMmgKqTUsy9YDLhmU+ls9C4q9i
	2NDiakmDA9ySQ1EcY+xK0azFQs+yMpiOSJK7t16QXI4TxD1GGCejp64SlHWhp0mB2mSihC0yujF
	OjmDkD8DjPsgumYfSUzNoGuPiHYcnYYirIFpU0SjvncKfdVi5cSmz4fzYwK58Zu5R6IMtMBIrXn
	ylGjoP4mpHyZd7x7L8EwER1XlG/BIHFD1G0n2Gaer/eqsuGAHN66nbCOnPzxhs/Zt1/wazwt+kV
	rJ9PtDRZgsM5pSpeVpo/1yKExneYf2cv3OpXecG7lMOui8X9oK8QRNDuLx6Gd4auz3S8Xu9YtbP
	06rxvNhyOeNO3s0jBn4b6ohXWtjjJ5fJ/mKo7MDdReWFFzyK74awNT+XTaGYKNPOVHyxFUt7dMx
	9/h3KFw+qwGwmJg1Gv5/Q4CZrdg/LEExvKuPRoybEOA6xQtoyrCBSmLbHhohDdrk2zncCPIus2y
	ILHcppIVp9c+C6SSnjen8f9A0zfFbwzrUdBdJbe6dOcCRVb4tQ8D65juwEa2JvEuYMPoeQ==
X-Received: by 2002:a05:6000:240b:b0:4ef:c756:a421 with SMTP id ffacd0b85a97d-4f005ffb974mr46412716f8f.18.1798669861306;
        Wed, 30 Dec 2026 14:31:01 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee7bsm55998023f8f.8.2026.12.30.14.31.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:00 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:40 +0100
Subject: [PATCH v2 05/15] clk: do not take the current rate as a request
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-5-bfa55375deb0@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7325; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=dnUIAuk1oLJcjK7NHGTfGJ9hetfdNvm206DVeOIvWoo=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZIHOmd1WOx84FOe933t1W1vZaYuDvrVtDrRdOLje
 48259td6ChlYRDjYpAVU2Sp4a4Wfyep9WXWdJ3bMHNYmUCGMHBxCsBELsUyMnyuNbv2MNhy9Zkf
 C5UvmQapXF6z/lepl3zs7kNsRzPM9U8xMvzqP5BU0bn+9+sb14xltZ4KFmyrzA+Mmnr9n4HrSoW
 mDEYA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

req_rate is the rate that a range change aims for. It must be the last
rate that a consumer requested.

At registration, req_rate gets the current rate of the clock. A topology
change also writes the current rate to req_rate. Thus a range change can
move a clock back to an old rate that no consumer requested.

Set req_rate to zero when there is no request. In this case, a range
change aims for the current rate.

A topology change now drops the request of the clocks that it moves.
This replaces the fix-up done at orphan adoption. A parent switch that is
part of a rate change keeps the request.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c      | 38 +++++++++++++-------------------------
 drivers/clk/clk_test.c | 30 ++++++++++++++++++++++++++++++
 2 files changed, 43 insertions(+), 25 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index ecadf4c55401..9438e22f9c70 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -79,10 +79,11 @@ struct clk_parent_map {
  * @num_parents:       Number of possible parents.
  * @new_parent_index:  Index of the new parent during parent change operations.
  * @rate:              Current cached clock rate (Hz).
- * @req_rate:          The last rate requested by a call to clk_set_rate(). It's
- *                     initialized to clk_core->rate. It's also updated to
- *                     clk_core->rate every time the clock is reparented, and
- *                     when we're doing the orphan -> !orphan transition.
+ * @req_rate:          The last rate requested by a call to clk_set_rate(), or
+ *                     zero when there is none. The request is dropped every
+ *                     time the clock or one of its parents is reparented,
+ *                     except when a rate change does it, and when an orphan
+ *                     is adopted.
  * @new_rate:          New rate to be set during a rate change operation.
  * @new_parent:        Pointer to new parent during parent change. This is also
  *                     used when a clk's rate is changed.
@@ -1997,7 +1998,7 @@ static unsigned long clk_recalc(struct clk_core *core,
 /**
  * __clk_recalc_rates - recalculate all rates in the clk subtree
  * @core: first clk in the subtree
- * @update_req: Whether req_rate should be updated with the new rate
+ * @drop_req: Whether the requested rate should be dropped
  * @msg: notification type (see include/linux/clk.h)
  *
  * Walks the subtree of clks starting with @core and recalculates rates as it
@@ -2007,7 +2008,7 @@ static unsigned long clk_recalc(struct clk_core *core,
  * __clk_recalc_rates also propagates the POST_RATE_CHANGE notification,
  * if necessary.
  */
-static void __clk_recalc_rates(struct clk_core *core, bool update_req,
+static void __clk_recalc_rates(struct clk_core *core, bool drop_req,
 			       unsigned long msg)
 {
 	unsigned long old_rate;
@@ -2022,8 +2023,8 @@ static void __clk_recalc_rates(struct clk_core *core, bool update_req,
 		parent_rate = core->parent->rate;
 
 	core->rate = clk_recalc(core, parent_rate);
-	if (update_req)
-		core->req_rate = core->rate;
+	if (drop_req)
+		core->req_rate = 0;
 
 	/*
 	 * ignore NOTIFY_STOP and NOTIFY_BAD return values for POST_RATE_CHANGE
@@ -2033,7 +2034,7 @@ static void __clk_recalc_rates(struct clk_core *core, bool update_req,
 		__clk_notify(core, msg, old_rate, core->rate);
 
 	hlist_for_each_entry(child, &core->children, child_node)
-		__clk_recalc_rates(child, update_req, msg);
+		__clk_recalc_rates(child, drop_req, msg);
 }
 
 static unsigned long clk_core_get_rate_recalc(struct clk_core *core)
@@ -2778,7 +2779,7 @@ static int clk_set_rate_range_nolock(struct clk *clk,
 	}
 
 	rate = clk->core->req_rate;
-	if (clk->core->flags & CLK_GET_RATE_NOCACHE)
+	if (!rate || (clk->core->flags & CLK_GET_RATE_NOCACHE))
 		rate = clk_core_get_rate_recalc(clk->core);
 
 	/*
@@ -3034,7 +3035,7 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
 
 	/* propagate rate an accuracy recalculation accordingly */
 	if (ret) {
-		__clk_recalc_rates(core, true, ABORT_RATE_CHANGE);
+		__clk_recalc_rates(core, false, ABORT_RATE_CHANGE);
 	} else {
 		__clk_recalc_rates(core, true, POST_RATE_CHANGE);
 		__clk_recalc_accuracies(core);
@@ -3989,19 +3990,6 @@ static void clk_core_reparent_orphans_nolock(void)
 			__clk_set_parent_after(orphan, parent, NULL);
 			__clk_recalc_accuracies(orphan);
 			__clk_recalc_rates(orphan, true, 0);
-
-			/*
-			 * __clk_init_parent() will set the initial req_rate to
-			 * 0 if the clock doesn't have clk_ops::recalc_rate and
-			 * is an orphan when it's registered.
-			 *
-			 * 'req_rate' is used by clk_set_rate_range() and
-			 * clk_put() to trigger a clk_set_rate() call whenever
-			 * the boundaries are modified. Let's make sure
-			 * 'req_rate' is set to something non-zero so that
-			 * clk_set_rate_range() doesn't drop the frequency.
-			 */
-			orphan->req_rate = orphan->rate;
 		}
 	}
 }
@@ -4171,7 +4159,7 @@ static int __clk_core_init(struct clk_core *core)
 		rate = parent->rate;
 	else
 		rate = 0;
-	core->rate = core->req_rate = rate;
+	core->rate = rate;
 
 	/*
 	 * Enable CLK_IS_CRITICAL clocks so newly added critical clocks
diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 3159f171dc0c..fb474142599b 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -1202,11 +1202,41 @@ clk_test_single_parent_mux_set_range_round_rate_parent_smaller(struct kunit *tes
 	clk_put(clk);
 }
 
+/*
+ * Test that a range set on a clock no consumer asked a rate of keeps the
+ * clock at its current rate when that rate is within the range.
+ */
+static void
+clk_test_single_parent_mux_set_range_no_request(struct kunit *test)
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
+	/* The parent changes the rate of the clock. No consumer requests it. */
+	ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_2);
+
+	/* The current rate is in the new range */
+	ret = clk_set_rate_range(clk, DUMMY_CLOCK_INIT_RATE, ULONG_MAX);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The clock must keep its rate */
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_2);
+}
+
 static struct kunit_case clk_single_parent_mux_test_cases[] = {
 	KUNIT_CASE(clk_test_single_parent_mux_get_parent),
 	KUNIT_CASE(clk_test_single_parent_mux_has_parent),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_disjoint_child_last),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_disjoint_parent_last),
+	KUNIT_CASE(clk_test_single_parent_mux_set_range_no_request),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_round_rate_child_smaller),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_round_rate_parent_only),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_round_rate_parent_smaller),

-- 
2.53.0

