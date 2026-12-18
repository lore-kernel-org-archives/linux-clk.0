Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563105;
	b=bNyN7Af7/12lh4MW7KyOs3eQk7O24eCwU52642z0ejjQW+0TLFFOLN7gXDMbblWb5Qh0
	 WeWwNqTcOQ5TA8m6yjI3+MmERx40xAKrwxEbY6AY19JKqndrk4o3anhDv5K3+8z/LeCY5
	 cPcdyvJttaue3zdiQxfs6oUpTaER8d4BLj3uxeipl6s3SPMizSW4wVeBGg7PNZAPQdOf6
	 DRyj4m2e6v2HoeCMS/UqJz0TmiMfRTRVsjpWnSRpCQFy/hFbnm0esyPpk9NPgDN8e1Gxt
	 rM3GV5VofsUe6y9gP6O2euCM1gvYTtzrEcVVUeT+mP3qh84BLAIv4GBdiPfS3/t+8Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VSrL4M1q1kKqDbVEV7BOukE1zycokotuK7QXjm70rgg=;
	b=BaBGejafoZkRnd2rM+rTDM7MX0j9m/c2zXF1sa3kPkQ51teilRnW/7NEKDF2SLTXwLWT
	 Sn48sH5/WjOy1RJWbpWRTEO432tHYGE2asVdoxd02e+aCmtsZw6xXQymjWQIzwKd///53
	 AQOWD6CclWdp45k0EIB1CdLZ8QHg2M016KlBBta+Uf0goHOlV0hK0eAHoHncyp9+/KnN5
	 36ERLjfL8NxorUX622X3Jev3WcDRtZ1yeb9opjW4xvWy4VtrSJDyOxqqJc7CB1+UhtGML
	 ACBGZd2ZkR3Map0P3OWHbM2tzrT2CCqKNSAUlW1RsEIHVyZjYetOG/tJoWS9M/1an4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jEAvfFDR;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1BA606A6AA
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 03:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F1BA606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jEAvfFDR
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so487703c88.1
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 19:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797563100; x=1798167900; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VSrL4M1q1kKqDbVEV7BOukE1zycokotuK7QXjm70rgg=;
        b=jEAvfFDRkVkUQq5JnBAGMbtP8dirrBUtm283xqUVvwwfiAQW8xjIS5Jbvyi/yn1Gcj
         jKaq2ugf6bBh2KRM57TfcJSFl9TAfIafqCaxrhwDH4vVlvF50EzBu1XwRu20UaxW53ZW
         EA9JPYzHKAph8Oyf1TqmMLBXdrP+lmUwbFvNE8Kcf882CwXrouBb3zOjaPegJ0FhUsJm
         ymGBb/0KnuVVD91yFwhSEZDEpEbzHU1sJ9AZV4fiP/1iarGmzEDaQ2jnSp/7F948gq73
         zSLLbgjSO/jABpYEvuDB3/m6WZk4D13r/O1yuF2HX7G/Yq0znfKfRjuFeS7g9JTNkXV4
         slrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563100; x=1798167900;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VSrL4M1q1kKqDbVEV7BOukE1zycokotuK7QXjm70rgg=;
        b=o1rWT+3inXVQhFVuDr99J8hLEJgXtsuDYJYrhicnDkM7c+Wq4qMGSZ7FMBBAggDybe
         BFgypljNliMAqOwyaI3JN+wjBPv/QotNRUT1JwZ7QsA0c8cq+FrjoNlYQpvzPjvx3v/d
         ObjuV0q1nZXx7RCuqLwoq+inu/Prq/l2iC1I53+ijib5a07WuXck1utm0iM8mbuEgL9F
         jZQBEhk+b5eo/qKJF51mNj0K/212UPgDgzOz+dwdOB1qqgPXWHPATTZhhRTdHQ1bOvhB
         8reaKSSb52FB236S1JbLB4gQSJgZ7+qLKiP7Iz1sjEq27Qv+jyeMgLV5bvwL8WcMmscT
         JbBQ==
X-Gm-Message-State: AB4q+uGyZrelxrRgp3UEERU2ZoTtWste3F+xRKQXtcdmwDIA6BhtLqYa
	Mifun3YbPYReb/YL1gidI1CtJEP6XiP1GrrUbBomNAu1TWiE+k2+KWcn
X-Gm-Gg: AZFdTZea3ixDlsSlIjFYfNSgdmY5+8txpTrFQLNc4SjWYZmp2iOgsy4RCJDcsehg5ri
	QHasf3gjfegCCfHBKGVMFxv7hs9WAeRCGBJWftQKNL325nA1KVa9iOKwWO7n4asnAjS+933DcR2
	c6FhPI0WUTJ61x1I63XNl1JjWfQu0odU7XRiEtwhsdVomQZWkk6Kf7ZyQN9vpf3GKA10dSq5cGI
	wcQ26yFpyxcEAl0LKK1EPfThLWz1d2i4NFFci+wvDEf6YFb3St7oQ0La8x9r5bmN5ca5XK66bUG
	SAkHK+CP88b8aDLXgmQKe62T0Ks7xPt2NJwPqgkiMldYbPGebVxdzNpZJbDmgmantWRv9/Ih9L6
	pWDGa3fBeUNnc3nA8cP6iGKQ3uJSUsAcpV8FZT/Si4lOxD0RF9wvgAYeXZlbGjucMr0BZBVhsuw
	YqvFFFECwKIYDaonPADmwe1LCBbFfsC21VyOv1p88jkx6DkJEe1ajGG0iCyi4kgIrB3u31N3h1o
	mJbstdwWMGfQaVLNKj9MxQw/I9gLNlGyN6bg2nZz38SGliabpPSj/93u/ptOIHyehuMKAIQRAQ5
	JSt6JEvk9wVNKVpvLl6+/4qI8r/mjsqgRRoYJLW3Z7Onbw==
X-Received: by 2002:a05:7023:d212:20b0:1b6:2b65:a576 with SMTP id a92af1059eb24-1bc089df9abmr3567428c88.17.1797563100209;
        Thu, 17 Dec 2026 19:05:00 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d92absm22556048c88.13.2026.12.17.19.04.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:04:59 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org,
	theo.lebrun@bootlin.com,
	benoit.monin@bootlin.com,
	ccaione@baylibre.com,
	=?UTF-8?q?Gr=C3=A9gory_Clement?= <gregory.clement@bootlin.com>
Subject: [PATCH v2] clk: divider: Skip odd divisors for CLK_DIVIDER_EVEN_INTEGERS
Date: Fri, 18 Dec 2026 11:04:50 +0800
Message-ID: <20261218030453.2620583-1-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With CLK_DIVIDER_EVEN_INTEGERS, the divisor is 2 * (val + 1).
clk_divider_bestdiv() and _next_div() still consider odd divisors,
and _get_val() rounds them down. Skip odd divisors in the search.
If the rounded rate maps back to an odd divisor, encode the next
even one.

For a 200 MHz request with a 1 GHz parent, clk_round_rate() reports
200 MHz (/5), but clk_set_rate() programs /4 (250 MHz). With the fix,
both paths select /6 (166666667 Hz).

OpenAI Codex found the mismatch while checking clock rounding, wrote
the fix, test and commit message, and ran KUnit under QEMU.

Fixes: 6a136805e3c1 ("clk: divider: Introduce CLK_DIVIDER_EVEN_INTEGERS flag")
Link: https://lore.kernel.org/r/20250903-clk-eyeq7-v1-8-3f5024b5d6e2@bootlin.com
Link: https://lore.kernel.org/r/sashiko-outbox-167746@kernel.org
Cc: <stable+noautosel@kernel.org> # No EyeQ user sets these rates
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Changes in v2:
- Shorten the commit message and keep one example. The driver fix
  is unchanged.
- Use stable+noautosel as suggested by Théo Lebrun. Only clk-eyeq
  uses this flag, and no consumer sets the rates of those five clocks.
- Drop the extra register check. The cast let readl() access the
  mock register to check that /6 was encoded as 2. clk_change_rate()
  already reads it back via clk_divider_recalc_rate(), and
  clk_get_rate() returns the resulting rate.

Link to v1: https://lore.kernel.org/r/20261217105119.1325815-1-li.richking@gmail.com

 drivers/clk/clk-divider.c      | 11 ++++++++++-
 drivers/clk/clk-divider_test.c | 25 +++++++++++++++++++++----
 2 files changed, 31 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
index 6b092ad9a26d..c020474e17f1 100644
--- a/drivers/clk/clk-divider.c
+++ b/drivers/clk/clk-divider.c
@@ -128,7 +128,7 @@ static unsigned long _get_val(const struct clk_div_table *table,
 	if (flags & CLK_DIVIDER_MAX_AT_ZERO)
 		return (div == clk_div_mask(width) + 1) ? 0 : div;
 	if (flags & CLK_DIVIDER_EVEN_INTEGERS)
-		return (div >> 1) - 1;
+		return (div - 1) / 2;
 	if (table)
 		return  _get_table_val(table, div);
 	return div - 1;
@@ -300,6 +300,9 @@ static bool _is_best_div(unsigned long rate, unsigned long now,
 static unsigned long _next_div(const struct clk_div_table *table,
 			       unsigned long div, unsigned long flags)
 {
+	if (flags & CLK_DIVIDER_EVEN_INTEGERS)
+		return div + 2;
+
 	div++;
 
 	if (flags & CLK_DIVIDER_POWER_OF_TWO)
@@ -332,8 +335,14 @@ static unsigned long clk_divider_bestdiv(struct clk_hw *hw, struct clk_hw *paren
 		if (parent_rate / rate >= maxdiv)
 			return maxdiv;
 
+		/* Model an even divisor as a fixed /2 followed by a divider. */
+		if (flags & CLK_DIVIDER_EVEN_INTEGERS)
+			parent_rate = _get_div_round_up(parent_rate, 2);
+
 		bestdiv = _div_round(table, parent_rate, rate, flags);
 		bestdiv = bestdiv == 0 ? 1 : bestdiv;
+		if (flags & CLK_DIVIDER_EVEN_INTEGERS)
+			bestdiv *= 2;
 		bestdiv = bestdiv > maxdiv ? maxdiv : bestdiv;
 		return bestdiv;
 	}
diff --git a/drivers/clk/clk-divider_test.c b/drivers/clk/clk-divider_test.c
index 2322b92b7f53..88c2894fbfff 100644
--- a/drivers/clk/clk-divider_test.c
+++ b/drivers/clk/clk-divider_test.c
@@ -152,15 +152,14 @@ static struct kunit_suite clk_divider_bestdiv_test_suite = {
 };
 
 /*
- * Register a fixed-rate parent at @parent_rate and a 3-bit divider (/1 to
- * /8) using @fake_reg as its register, and return a consumer clk for the
- * divider.
+ * Register a fixed-rate parent at @parent_rate and a 3-bit divider using
+ * @fake_reg as its register, and return a consumer clk for the divider.
  */
 static struct clk *clk_divider_large_rate_init(struct kunit *test,
 					       u32 *fake_reg,
 					       unsigned long parent_rate,
 					       unsigned long flags,
-					       u8 div_flags)
+					       unsigned long div_flags)
 {
 	struct clk_hw *parent_hw, *div_hw;
 	struct clk *clk;
@@ -311,6 +310,23 @@ static void clk_divider_large_rate_round_max_pow2(struct kunit *test)
 					 CLK_DIVIDER_POWER_OF_TWO);
 }
 
+static void clk_divider_even_round_and_set_rate(struct kunit *test)
+{
+	struct clk *clk;
+	u32 *fake_reg;
+
+	fake_reg = kunit_kzalloc(test, sizeof(*fake_reg), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fake_reg);
+
+	clk = clk_divider_large_rate_init(test, fake_reg, PARENT_RATE_1GHZ,
+					  0, CLK_DIVIDER_EVEN_INTEGERS);
+
+	/* /5 is unavailable, so use /6 to stay below 200 MHz. */
+	KUNIT_EXPECT_EQ(test, clk_round_rate(clk, 200 * MEGA), 166666667);
+	KUNIT_ASSERT_EQ(test, clk_set_rate(clk, 200 * MEGA), 0);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), 166666667);
+}
+
 static struct kunit_case clk_divider_large_rate_test_cases[] = {
 	KUNIT_CASE(clk_divider_large_rate_round_up),
 	KUNIT_CASE(clk_divider_large_rate_round_closest),
@@ -319,6 +335,7 @@ static struct kunit_case clk_divider_large_rate_test_cases[] = {
 	KUNIT_CASE(clk_divider_large_rate_round_max_10ghz),
 	KUNIT_CASE(clk_divider_large_rate_round_max_closest),
 	KUNIT_CASE(clk_divider_large_rate_round_max_pow2),
+	KUNIT_CASE(clk_divider_even_round_and_set_rate),
 	{}
 };
 

base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
