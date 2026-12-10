Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901979;
	b=nuAKdzHLoUYifXtP1n9OChf9OIJFVFEL9QhRNO5OVd79CCHORF5yRWjyC9P8wCjuYkde
	 ZSmyjbjvnQX1hDcXtl8bpUQDgcF+vwHwJMbOY/yoPyUNug/mQfGxxKXlpbnlO+7/Vwbn7
	 72VD12M1m8S+F8wR8BYSboyGDpHJAp1Nn3CYKTx7E17QLTrAhd1+NFruYRrA8vKcUPeG/
	 BDN07qJbNPm23OOzS9/sCYxmab0CZvQ1ySbfschoOk6Dw+9oEP54YD7OGUeWsdE63wQRW
	 Q4AGmdEWmf3uSzdrN0auVXfVbR3qpInt8SNxDYlOu7cA3jPOi3g7ch2RfjaaNuHeonQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901979;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8doVtS9HpgaW4Lw/SnfMbzdRyDIStSNKd1LJ8R6uPtQ=;
	b=YcehHiJ5jhDrX91FwQiZOVNLpwe2BFdnNsuh/AuLsW1wz8BbYV2KO51aWBQPf9GHOYT1
	 WNuJaEWg55JABZcK0VWkK0Ii17MKisbcoKG7uUARo58uS3NgeYbUlX106feKMog0ocp1a
	 BTT1A/Vzf6EnnbgTBJRZcQb/Qc2uUa0GsMPHHY/gjMfdI5RspIAec7Jr57/23A1gIJm3u
	 u5qESa+RUvSiscEJEJ3TsiDmNzVWSdHEpZtc/NEvthyA4ZR3Fxs4utkyaGlxK21u0UkUI
	 fqF/dxdW00JfWFBuJWgC9v4UiALXQQdTBn2E8yzZAj7fINBxdkPlJm9M/tV+nwl25cA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1CVHRqa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 798C6606A32E;
	Thu, 10 Dec 2026 11:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1CVHRqa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796901979;
	b=tqpJrPdHSESDB81QQuUf0ThMP79sjZl8sUDjGTywhe6fV73H0jBUmeiK9Hy06wyEE4QZ
	 hokSzZax4ZS/KF90fvI54QtVBGW8avTc6UplJYLaY4yKLmUGaRuZ6mBft0n8TLaZFwZgh
	 4R50+PwOGm7XrQGFh+AzmTlhOU+4WTAWR8fd4lOSSLOaBrVcQYVnyJVfU4nTu9qGHn8Vl
	 ILD/80c3fYR3TJgmgPBudP8OXBnlxUPvQDc40MbTIazqqP0tTehWGCajika0lCP7xqXH3
	 /dbRnkNZAsFhDYj28dKRO9O4CHyFDL/rbC3hciNVPC0z5HQEXJUSFbFpLYQuJtfrgNA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901979;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8doVtS9HpgaW4Lw/SnfMbzdRyDIStSNKd1LJ8R6uPtQ=;
	b=bB18Qi4/Hzyq96qxFGFs6GCGbxdRpi/YnHrEV8RSFAQGFTp4fQ5BHhItkf4gSOUvfYvk
	 3oJ9zWmXqv1kWvFajEgojJgqstA3Lj8aaLswJjpCLUEy03Ae7fMHSsXAd+6lnzBiyTYlg
	 7b/eTmdYpjE7qfNo0FfnJx/DqzjPqYAgJPPXEIHrVtyy8gI75DqZi0CkE9FCseCA2Ccnx
	 zU11hkN5SEZjrmc12i+BCLPh/Qyt03CpW8toTlwCjrkehx58FOi3S+ky4QosNT7oFu8fj
	 4Dt6dXSZWhEOQewsOJYZ39fqfQ/DfonsPdmCa34+SZ1bwrgoAaqqK2ENbtt3BKwviFw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BC54C1F00A21;
	Thu, 10 Dec 2026 11:26:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901979;
	bh=8doVtS9HpgaW4Lw/SnfMbzdRyDIStSNKd1LJ8R6uPtQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=U1CVHRqakhGWdqH8Yb8IUED3eQZ+Sabl5Hjsp4FkUKudoOwLBn0dg5bSEccFsg4h/
	 mLSiZu9vvjYVQRUsWL8tnSCpYN7iGC6TVabvoCS8xnBp4UU+un2vytLwY3keArwc6f
	 dYHPHzqQFgAyDEYvcROt0KwPHb/qLggiJPq1ibYw9/g49KABIxUHpoxCgKr4GBdDBP
	 AoyieIINcHeMc7FLRKNxrsEK1yDnYcUYYBXAr1o+ZPrn1a/CJmrYLJ4hUGo8JaEszc
	 ohqsYsnUDx0yx55Ze60uEr8qC+PMJvDTsA5ldVcry+Cu59Aqzzc/6qLqGxkIUNluvX
	 0GuA3L5KNb6Vw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 431C351F71;
	Thu, 10 Dec 2026 11:26:15 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Thu, 10 Dec 2026 19:25:36 +0800
Subject: [PATCH RFT v4 01/14] clk: divider: Fix a division by zero in
 divider_ro_determine_rate()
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
Message-Id: <20261210-meson_refactor_n-v4-1-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
In-Reply-To: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>
Cc: Carlo Caione <ccaione@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Jian Hu <jian.hu@amlogic.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796901972; l=3353;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=hEEZlQFOpA6kqdWNSObQQypOIfNxPbXtnb2b5eCA8bY=;
 b=wZi5C+kpaRChOB4pGUqAY2W+34YyLEXSMKlgfCP9AhkTDyhxkLU0H30JyNeQncjrxSj62dX+0
 yx4h+68U+lsDKdvuY1567t/ryHPvqg4K1Xynfw/uVuzfQc5bqHkoswX
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=zHUE+rNtH9z+Sb8au1/elWknjFQmy5QDVkBoxleuOIA=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20260415 with
 auth_id=735
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Reply-To: jian.hu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Jian Hu <jian.hu@amlogic.com>

divider_ro_determine_rate() decodes the divisor from the register with
_get_div() and then uses it as a divisor. Nothing guarantees that the
decoded value is not zero: a divider table may not describe the value read
from the register, and CLK_DIVIDER_ONE_BASED encodes a register value of
zero as a divisor of zero.

With CLK_SET_RATE_PARENT this asks the parent to round a rate of zero,
without it DIV_ROUND_UP_ULL() is called with a zero divisor, which is
undefined and divides by zero.

Treat a zero divisor as a bypass when CLK_DIVIDER_ALLOW_ZERO is set and
fall back to a divisor of one with a warning when the clock does not set it.

Since _get_div() now handles CLK_DIVIDER_ALLOW_ZERO, the condition of the
WARN in divider_recalc_rate() is always true; simplify it while at it.

Fixes: b15ee490e163 ("clk: divider: read-only divider can propagate rate change")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/all/sashiko-outbox-242919@kernel.org/
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/clk-divider.c | 39 ++++++++++++++++++++++++++-------------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
index f68216c65d3d..731eb00f7bed 100644
--- a/drivers/clk/clk-divider.c
+++ b/drivers/clk/clk-divider.c
@@ -94,17 +94,26 @@ static unsigned int _get_table_div(const struct clk_div_table *table,
 static unsigned int _get_div(const struct clk_div_table *table,
 			     unsigned int val, unsigned long flags, u8 width)
 {
+	unsigned int div;
+
 	if (flags & CLK_DIVIDER_ONE_BASED)
-		return val;
-	if (flags & CLK_DIVIDER_POWER_OF_TWO)
-		return 1 << val;
-	if (flags & CLK_DIVIDER_MAX_AT_ZERO)
-		return val ? val : clk_div_mask(width) + 1;
-	if (flags & CLK_DIVIDER_EVEN_INTEGERS)
-		return 2 * (val + 1);
-	if (table)
-		return _get_table_div(table, val);
-	return val + 1;
+		div = val;
+	else if (flags & CLK_DIVIDER_POWER_OF_TWO)
+		div = 1 << val;
+	else if (flags & CLK_DIVIDER_MAX_AT_ZERO)
+		div = val ? val : clk_div_mask(width) + 1;
+	else if (flags & CLK_DIVIDER_EVEN_INTEGERS)
+		div = 2 * (val + 1);
+	else if (table)
+		div = _get_table_div(table, val);
+	else
+		div = val + 1;
+
+	/* A zero divisor is a bypass for the clocks which allow it */
+	if (!div && (flags & CLK_DIVIDER_ALLOW_ZERO))
+		div = 1;
+
+	return div;
 }
 
 static unsigned int _get_table_val(const struct clk_div_table *table,
@@ -143,9 +152,8 @@ unsigned long divider_recalc_rate(struct clk_hw *hw, unsigned long parent_rate,
 
 	div = _get_div(table, val, flags, width);
 	if (!div) {
-		WARN(!(flags & CLK_DIVIDER_ALLOW_ZERO),
-			"%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
-			clk_hw_get_name(hw));
+		WARN(1, "%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
+		     clk_hw_get_name(hw));
 		return parent_rate;
 	}
 
@@ -380,6 +388,11 @@ int divider_ro_determine_rate(struct clk_hw *hw, struct clk_rate_request *req,
 	int div;
 
 	div = _get_div(table, val, flags, width);
+	if (!div) {
+		WARN(1, "%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
+		     clk_hw_get_name(hw));
+		div = 1;
+	}
 
 	/* Even a read-only clock can propagate a rate change */
 	if (clk_hw_get_flags(hw) & CLK_SET_RATE_PARENT) {

-- 
2.47.1


