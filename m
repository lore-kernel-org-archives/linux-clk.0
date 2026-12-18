Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563248;
	b=XVDoinYxjNoWQ6WCYKV0PDM7pFM/xl90OM+7xfY+cepU9iSwo4aR0Y3AnRJsCFzGsOBt
	 iGkn2Ldq0UqnE2FJjUYnwxCrlGDH4AoejY6dec/zlBQdEMLaOj0Hd3jn1YG6ytcmTYbLn
	 t2r3ash6eNuD6apTZmq4iWHIz0x+Iy8qobLNZQhEWIjTSeTVzuAbV3YoTMjtJeIV9iQHb
	 sxjQT4fmX0cfYVfb8Xy+PewaLjdnk523kp1O5tHed2tHIfYjXrPfrclgIdZsa9Ewqp0MJ
	 7+Ca/FdgzFIwNJv9/i0qzz4lJNTpXkiajI1GZvXAuuJzb+Opy+wc2Y8txSClN7YuUmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=I6triw50awwnxai89ywQnXc1guLp8lMrJAjStQ7RP54=;
	b=tKMeQaItrTsPqtPEHUvt8uI++YBefJ2rb5aah3TIsbUPaxfumo0EHOM+V4SAyfjZ1sOD
	 aeyCLbWVeomKUzmnTN4O0E8LaQg2UbF7ZumQec7HC574qfJRZBsu2kgHRMgBFacbf5L6e
	 8Ca4AiZqq7VqZSjYA59FVBXyLffxbpZEjaoXFSqQB5UAh5BIXMYHnUmjSAv0FNCvwXXPw
	 siJa5KHuqTJk+da4WDpu7TUzNJjLL5u7nr+B+LJ56Rs57btGZNcaJT9miIlwAQCb6BGdt
	 JEbkgDjRXo/qXYYth5hF5R+TKcIQFEH3UlMgClZREyPuQSu0EExhrPWlsN+vfN5gPwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ex4JxbpO;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DA5606A681
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 03:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04DA5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ex4JxbpO
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-387362aa672so336567eec.0
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 19:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797563247; x=1798168047; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I6triw50awwnxai89ywQnXc1guLp8lMrJAjStQ7RP54=;
        b=ex4JxbpOUipyG0OEKDgF6PK0Qp7oD9MCVj6HfnzGV5/ZbI01xfXZeAs/FBpu4CCNJj
         BgOGXXN4rXx6utyPueWIFe+PGmLGtNMGY6zTIGKYe68+4RHHpzel8u2Qc25TuMEKGMHX
         Gj2QHYGEPXSfe86WSwAlhSEvCbO1n2SxRA0XRzb4adQoBeTWzK82tNl5K0j3ViRSzl+6
         XDcU9HSjIAEpaIAa0cEkfnqONNwQPfzBUkzgyigxn0Hn4yqB2uqs3XUmcZkzYGSZdlmB
         4+t9oGuYPBMdVR8M1ye1f60Baw9EPrDipWTdN1O6JHz0czmkRnU2x3gjB8p5STYCpkxl
         mGPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563247; x=1798168047;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I6triw50awwnxai89ywQnXc1guLp8lMrJAjStQ7RP54=;
        b=RmaZwlrcF8CiueTgTqy1IIUvRe94fJ0G9wX9c3tTR2dTeoYrtCvmQ3L0wqettKmIrR
         kMdfRd1RJB+XBy9kiffffZKDddy/kKt/8J0JsliUqI3tmCwhph9ZLTQHLDqTu9qXr5Lv
         fipySlpRIXSbZ1lkLksWyknjKldpC48KQVHQkuReZlU1zt88Ckp1aGRf1PCXu7AYj35O
         lELjCvCbqgN5K+bI6TR9Z2kTZkZ1tBoxmaz+umvR1IYahhzLuakQKMj8guCO0nyMZR8E
         If667nTfoOvv7yAAPkUjfi9ai3j7w8FkUeJSYhBnkiJHlM2MVt+8qyAfmMn579okVOfC
         igtw==
X-Gm-Message-State: AB4q+uHTkKuJTOW5jq+fjWnNpCzFAkqEnJrb4Hdes8+MP09gX2DXSmzp
	Wok+sopOUksPbALtsKy1I3V5/PnFp8c9Uk2CFBj0Zztz4xraIWcGrECR
X-Gm-Gg: AZFdTZee9jLH4t7yJVwvn4QicoukWDNqcCfcs/SN6SFTj17FqvJEHtpEcgIZy4ZKQNv
	KHkvEK0x4gBl0vhtvRevDntWfH5G1N6iQHh/V0Gu3B08gTvBekDw9fOdOEWpv/4WlbccQkz4Z2H
	mUpbtfPsUomespCNnrEadqtyLkcxHA+Dr1tagoikDB40sZ+dTncdRqnbio1me34FCvJ1ZcdCrGr
	5vC/PyKvdLvoVsxW0PrjclQRT4wBUuEv2EejhLRk/iMBk+gFagyGzIbN4CPX3MYooNNcBscgDTx
	BWTkNqgBEmK4NlKl3rZ1u4zdm9KK+juW+lGWFSJ1tf5zKvewwiTyIIJZZ+tZJYpFji5UcbOQX1e
	xKFzIIUMaRDWddZcg3U50iVm1zBu3ocKmfP/Z+IYCbhKldgOFHwT4RII1rK0Jm7kCSU3OaM6bHl
	brJPcxXIgOK9bP1RyCZsiIF1s4wNNZtBX9GZnfOXSdk3WOqlAX/y2vz8fYXdrucXuRPyuYZJkdH
	8OW/eSoAoY7ZTuhyVh3KuIfQ1g8iRWBUp10B28NuK5Uq9k0nFg86ajXT07ZwtdRDj26B/ncZFR+
	5jbBcrNS9GDtuE8nG+c3u/uPl8LowvOLBhmkQDOS2ZG6rQ==
X-Received: by 2002:a05:7300:434e:b0:384:2662:a7fe with SMTP id 5a478bee46e88-38a72223062mr5571366eec.1.1797563246752;
        Thu, 17 Dec 2026 19:07:26 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm22244124c88.1.2026.12.17.19.07.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:07:26 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Frank Oltmanns <frank@oltmanns.dev>
Subject: [PATCH] clk: fractional-divider: Clamp low rates to the smallest fraction
Date: Fri, 18 Dec 2026 11:05:00 +0800
Message-ID: <20261218030719.2620958-1-li.richking@gmail.com>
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

With a 24 MHz parent and the zero-based 1-bit numerator and 3-bit
denominator used by i.MX ULP clocks, a request for 1 MHz rounds to
0 Hz. The closest fraction returned by rational_best_approximation()
is 0/1, but the smallest fraction the clock can encode is 1/8.

Subtracting one from the zero numerator in clk_fd_set_rate() sets
bits outside its field. The resulting fields read back as 2/1, or
48 MHz. Without CLK_FRAC_DIVIDER_ZERO_BASED, a zero numerator would
instead bypass the divider.

Use 1/max_n when the approximation gives a zero numerator. Share the
calculation between rate selection and programming so both respect
the same limits. Keep optional prescaling in rate selection only.

Codex found the mismatch, wrote the fix and regression test, ran the
tests and drafted this message.

Fixes: 82f53f9ee577 ("clk: fractional-divider: Introduce POWER_OF_TWO_PS flag")
Cc: stable@vger.kernel.org # 6.7+
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Tested with GCC 13.3, W=1 and CONFIG_WERROR=y on x86_64 and i386
under QEMU 8.2.2 TCG. With CONFIG_COMMON_CLK, CONFIG_KUNIT and
CONFIG_CLK_FD_KUNIT_TEST built in, boot with
kunit.filter_glob=clk-fd-approximation kunit_shutdown=reboot.
Only the new case failed before the fix. All five passed afterwards.

A separate local KUnit test used a RAM-backed register and the public
clk_round_rate(), clk_set_rate() and clk_get_rate() APIs. The 1 MHz
request above went from 0 Hz predicted and 48 MHz read back to 3 MHz
for both. All 14 round-trip cases passed on each architecture. No
physical peripheral was tested.

The existing KUnit suite and zero-based limits first appeared in
v6.7. Earlier trees need an adapted backport.

 drivers/clk/clk-fractional-divider.c      | 45 +++++++++++++----------
 drivers/clk/clk-fractional-divider_test.c | 19 ++++++++++
 2 files changed, 45 insertions(+), 19 deletions(-)

diff --git a/drivers/clk/clk-fractional-divider.c b/drivers/clk/clk-fractional-divider.c
index c8e00d75cd14..26bb1e581e08 100644
--- a/drivers/clk/clk-fractional-divider.c
+++ b/drivers/clk/clk-fractional-divider.c
@@ -117,13 +117,35 @@ static unsigned long clk_fd_recalc_rate(struct clk_hw *hw, unsigned long parent_
 	return ret;
 }
 
+static void clk_fd_best_ratio(const struct clk_fractional_divider *fd,
+			      unsigned long rate, unsigned long parent_rate,
+			      unsigned long *m, unsigned long *n)
+{
+	unsigned long max_m, max_n;
+
+	if (fd->flags & CLK_FRAC_DIVIDER_ZERO_BASED) {
+		max_m = BIT(fd->mwidth);
+		max_n = BIT(fd->nwidth);
+	} else {
+		max_m = GENMASK(fd->mwidth - 1, 0);
+		max_n = GENMASK(fd->nwidth - 1, 0);
+	}
+
+	rational_best_approximation(rate, parent_rate, max_m, max_n, m, n);
+
+	/* A zero numerator means bypass or cannot be encoded at all. */
+	if (!*m) {
+		*m = 1;
+		*n = max_n;
+	}
+}
+
 void clk_fractional_divider_general_approximation(struct clk_hw *hw,
 						  unsigned long rate,
 						  unsigned long *parent_rate,
 						  unsigned long *m, unsigned long *n)
 {
 	struct clk_fractional_divider *fd = to_clk_fd(hw);
-	unsigned long max_m, max_n;
 
 	/*
 	 * Get rate closer to *parent_rate to guarantee there is no overflow
@@ -139,15 +161,7 @@ void clk_fractional_divider_general_approximation(struct clk_hw *hw,
 			rate <<= scale - fd->nwidth;
 	}
 
-	if (fd->flags & CLK_FRAC_DIVIDER_ZERO_BASED) {
-		max_m = BIT(fd->mwidth);
-		max_n = BIT(fd->nwidth);
-	} else {
-		max_m = GENMASK(fd->mwidth - 1, 0);
-		max_n = GENMASK(fd->nwidth - 1, 0);
-	}
-
-	rational_best_approximation(rate, *parent_rate, max_m, max_n, m, n);
+	clk_fd_best_ratio(fd, rate, *parent_rate, m, n);
 }
 EXPORT_SYMBOL_GPL(clk_fractional_divider_general_approximation);
 
@@ -184,18 +198,11 @@ static int clk_fd_set_rate(struct clk_hw *hw, unsigned long rate,
 {
 	struct clk_fractional_divider *fd = to_clk_fd(hw);
 	unsigned long flags = 0;
-	unsigned long m, n, max_m, max_n;
+	unsigned long m, n;
 	u32 mmask, nmask;
 	u32 val;
 
-	if (fd->flags & CLK_FRAC_DIVIDER_ZERO_BASED) {
-		max_m = BIT(fd->mwidth);
-		max_n = BIT(fd->nwidth);
-	} else {
-		max_m = GENMASK(fd->mwidth - 1, 0);
-		max_n = GENMASK(fd->nwidth - 1, 0);
-	}
-	rational_best_approximation(rate, parent_rate, max_m, max_n, &m, &n);
+	clk_fd_best_ratio(fd, rate, parent_rate, &m, &n);
 
 	if (fd->flags & CLK_FRAC_DIVIDER_ZERO_BASED) {
 		m--;
diff --git a/drivers/clk/clk-fractional-divider_test.c b/drivers/clk/clk-fractional-divider_test.c
index 25fa35d89c1a..a06e826223bd 100644
--- a/drivers/clk/clk-fractional-divider_test.c
+++ b/drivers/clk/clk-fractional-divider_test.c
@@ -125,7 +125,26 @@ static void clk_fd_test_approximation_max_numerator_zero_based(struct kunit *tes
 	KUNIT_EXPECT_EQ(test, n, 1);
 }
 
+/* Even when 0/1 is closer, the smallest zero-based fraction is 1/8. */
+static void clk_fd_test_approximation_below_minimum(struct kunit *test)
+{
+	struct clk_fractional_divider fd = {
+		.mwidth = 1,
+		.nwidth = 3,
+		.flags = CLK_FRAC_DIVIDER_ZERO_BASED,
+	};
+	unsigned long parent_rate = 24000000;
+	unsigned long m, n;
+
+	clk_fractional_divider_general_approximation(&fd.hw, 1000000,
+						     &parent_rate, &m, &n);
+
+	KUNIT_EXPECT_EQ(test, m, 1);
+	KUNIT_EXPECT_EQ(test, n, 8);
+}
+
 static struct kunit_case clk_fd_approximation_test_cases[] = {
+	KUNIT_CASE(clk_fd_test_approximation_below_minimum),
 	KUNIT_CASE(clk_fd_test_approximation_max_denominator),
 	KUNIT_CASE(clk_fd_test_approximation_max_numerator),
 	KUNIT_CASE(clk_fd_test_approximation_max_denominator_zero_based),

base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
