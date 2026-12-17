Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.0
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504686;
	b=BAujWvEq7DGiH9VxQPLBrL1A3dr2nD9LfkmksXsB+C/me2y5ynmbtfzWtgJQChy4qpiy
	 HGR9d12I0+NGC7DPYBRniLT6X8cnfleCNrehXuwTjt/NsUUCigLFFPgF7WT3jKKCPogpj
	 lHCGZPsiio3wmmmzdYFmonqdGXZ3HY5roQgKqS5DVras05NnOBa2FeeVDe+wrgkLdkqv2
	 m+pv273AZvE0et7NWz2MFkZNaPh5nm5PSHp0FVmyiKU3RbZ8lBtEdQ3tXN40YHiNWKIVE
	 dbYG3E5A5pfGV0s1aEMHlghtTAwNv/UxLM451pyPWWalBE8foc+tr4RgOh6rgnAn4iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=w+dyC3owr+UMk+Q47ede1rtOIKs9aroPXeUxdgyXZnc=;
	b=jsXu9uMngsvPwspSR+FVG7jk7bzsqlm08iN3lRmI7uFRAi45Ym1R8izfW7C/PqCNFfLB
	 Ai9+IW3TOO8JMTQxXrjUv0RuAmEAGBxUqvuEPsWmixwB9hXVkm13OdK8GkrHHvD5Y/21n
	 VtwhdErTP9a++Qu1lyuPG613GILBVeo2MaWUSJsVcE8yW3mMZH80rzf/1XIfh/kKIx5LH
	 0asAPE9NvH3H0/cA4UHq8pbG3a9PMhRcw28JqoBBOU+0i6wa1/itVE0KKvTvyTcslzMEm
	 T/DIoKJHAT6gA6/LhfmAURDh1mwYBo8WWkDDKKbg/VtKLAIj0O5fRRjGPlpG8kuMSDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sLaw076X;
	arc=none smtp.remote-ip=74.125.229.0
Received: from mail-dy2-f0.google.com (mail-dy2-f0.google.com [74.125.229.0])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A882F606A31D
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 10:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A882F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sLaw076X
Received: by mail-dy2-f0.google.com with SMTP id 5a478bee46e88-33e5ae86ff2so110390eec.0
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 02:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797504685; x=1798109485; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w+dyC3owr+UMk+Q47ede1rtOIKs9aroPXeUxdgyXZnc=;
        b=sLaw076X1B7Ap4rVnUHPMjtXFD/Lse9FfHrOgJ7yS6GADAAzER41+4Tddj5aPxteAC
         7X/Otrk6BqeUR+76AFH4jm61J0TCVJIjQumDMImL2mbBNDavIGhvD7dQAYiULMW2uFc/
         PX+5ZLrm9Cq1z1CwhBLq2b0pnUwuQWT6FvjxzrvfFUZMLreXQu0SvRnUuMEqvGthObQo
         ndyF0Se6dK7m6ZD916jT/LAf/zhLsZRztNaTHEFRoB6YIo2xLW2BdwzZhXxa1fULIFuC
         4mhc/YrOumSbpYNBIJf5OEW+G27lBOBNL0mTvpMRaaUEz5wgZeNV33DWMvd3CeGVPwAX
         O5+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504685; x=1798109485;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w+dyC3owr+UMk+Q47ede1rtOIKs9aroPXeUxdgyXZnc=;
        b=nfkiMUfxPMtTIBVRAveE3M3MwBirfmbVPD/zE3nd8sAaUaKrP5QbgnIWFV4GF+Batw
         rInCb5KuSJtYs4T4BhRxTjHEnuYMLJcdGTviMGW7l6XXNL8ECbzXa1196lWC/aLMKa8A
         5AZs0o8wsG7aOmJpKjpeB2UWNCecoskXcgwqaHK7ICitfJhoR445/b+V2ik/dZrlAp5f
         4tNk3x3sTW3ZeoKsMeJXT0VQ9MiQKwwgFV35gwQREuEpcO8ujuvgHD5h7WFuqXD/ib7s
         pM7tkd9PcSew40R9J2pi5Qm30MZexhT3lDdG6TpAqNfhmh52I9K9/68DP8BstKCMtWJB
         iEyw==
X-Gm-Message-State: AB4q+uGc9tT4qDsV0JKZT0xH9v3jSgAHRtmBlPm88k9fjuSzueJ0yq39
	lcvG/yNOfR+68bnIciUKhfwj/FwdB+bCSziHV5B5ELwHp/kZ052aHHE2
X-Gm-Gg: AZFdTZe8N0VsjzIS8o7JUbT+dYL2+PWKfLIgqFYZJ0b0s8kK5cm89nKH68P7EFD7RqQ
	pOnX+Ek4AOlA+3M5soJYKAKRSFNH5GSCLHmSgkV5w2IUqARoxNCa+Pp3C6IYAQq5gpszdIecGlx
	5I4FkWmPGGsDnTgq4AGnB1dTQHh4PH697B/S60SnqId2Fb9NpQhiJhOUQYgaYa67bzcAg7iSxS+
	EEBKfV9JdM5y9+jZ/zZNAfL3b2tA/gYbhj0W+XrfRoRMHAHjXKcZKl7PGTauvylAQUvu7yS7oW9
	aBkkBYYDj4sP5Ee3bqa2A4YDF9DMJUyDzQ97a62zabeS30sGJ5KrSrXErmgRMtBC+H6b+j/esWB
	59ZhsmgumS7E9HMqf08wpyBUDlQswnyZa581uHsOmxasxak7N/w65oOU/LJo77HV7RPBH6o76vB
	6ACYnhLukEXYcvkfPx1E50Bh65NxV3JcZg2Sss43OyELDqtSGPR7+o5TTKkJ4R0cMamlCpTDn2f
	sRTcyQ67e6I2l1/Pk0r7HeOvJ79hXEtf0Kdai5A3KKI7BUp0xonuV992b+ZuGUF1/pUisz6eyfb
	d4NTkm9P3h2SwhYQNZUx46gUKMBKAj5WSRpBPh6Y5XqBug==
X-Received: by 2002:a05:7300:b213:b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-38a7262c847mr2116174eec.15.1797504684551;
        Thu, 17 Dec 2026 02:51:24 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm21567259eec.9.2026.12.17.02.51.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:51:24 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org,
	theo.lebrun@bootlin.com,
	benoit.monin@bootlin.com,
	ccaione@baylibre.com
Subject: [PATCH] clk: divider: Skip odd divisors for CLK_DIVIDER_EVEN_INTEGERS
Date: Thu, 17 Dec 2026 18:51:17 +0800
Message-ID: <20261217105119.1325815-1-li.richking@gmail.com>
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
Content-Transfer-Encoding: 8bit

With a 1 GHz parent, clk_round_rate() reports 200 MHz for a 200 MHz
request even though the divider cannot divide by five. clk_set_rate()
then writes 1 to the register, selecting /4 and running the clock at
250 MHz, 25% above the requested rate.

Treat the fixed factor of two separately when rounding with a fixed
parent. Rounding the halved parent rate up preserves the result of
rounding the final rate up, even for odd parent rates. When searching
parent rates, step through the even divisors starting at two.

Encoding the rounded rate can still yield an odd divisor. For example,
32768 Hz divided by 254 rounds up to 130 Hz, but dividing 32768 by 130
and rounding up gives 253. Subtract one before halving the divisor so
that both 253 and 254 select /254.

OpenAI Codex found the mismatch while checking clock rounding, wrote
the fix, test and commit message, and ran KUnit under QEMU.

Fixes: 6a136805e3c1 ("clk: divider: Introduce CLK_DIVIDER_EVEN_INTEGERS flag")
Link: https://lore.kernel.org/r/20250903-clk-eyeq7-v1-8-3f5024b5d6e2@bootlin.com
Link: https://lore.kernel.org/r/sashiko-outbox-167746@kernel.org
Cc: <stable@vger.kernel.org> # 6.13+, needs adaptation for older trees
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
On next-20261216, booting the clock KUnit suites with QEMU 8.2.2
(TCG) on x86-64 and i386 exercises the public round/set/get path
using the existing in-memory register. The test reproduces the
200 MHz prediction and 250 MHz readback on the unmodified divider.
Both are 166666667 Hz with the fix.

For backports, older trees lack _get_div_round_up() and the KUnit
fixture. Round the parent up as parent_rate / 2 + parent_rate % 2
and omit the test where the fixture is unavailable.

 drivers/clk/clk-divider.c      | 11 ++++++++++-
 drivers/clk/clk-divider_test.c | 26 ++++++++++++++++++++++----
 2 files changed, 32 insertions(+), 5 deletions(-)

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
index 2322b92b7f53..56cea75bfb25 100644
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
@@ -311,6 +310,24 @@ static void clk_divider_large_rate_round_max_pow2(struct kunit *test)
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
+	KUNIT_EXPECT_EQ(test, readl((void __iomem __force *)fake_reg), 2);
+}
+
 static struct kunit_case clk_divider_large_rate_test_cases[] = {
 	KUNIT_CASE(clk_divider_large_rate_round_up),
 	KUNIT_CASE(clk_divider_large_rate_round_closest),
@@ -319,6 +336,7 @@ static struct kunit_case clk_divider_large_rate_test_cases[] = {
 	KUNIT_CASE(clk_divider_large_rate_round_max_10ghz),
 	KUNIT_CASE(clk_divider_large_rate_round_max_closest),
 	KUNIT_CASE(clk_divider_large_rate_round_max_pow2),
+	KUNIT_CASE(clk_divider_even_round_and_set_rate),
 	{}
 };
 

base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
