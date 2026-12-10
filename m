Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901979;
	b=AdyVH+pr8pgNbAtstYl0WJhz7U0CQVLmaLVcjh9jOQ14NW5ibDKRJTmTYbtgiiNbIml8
	 HvDUR5o8/BTfFIilu/Sfs55AH3G35AhDI7FLinHK2dR115sxjs9w53Ojzl0o/pZktr81l
	 ZUakHTJNfjPmCLFlXEn9/ImuqZT0W23KmjocG0/agIBTgdVHDKg3TCbEgMUeZrMVXozCC
	 pZ4Gydxqb5mGDItveaWfwox+3EuVxuyAUDQU7vmEjXsekfzEas8YI8V4O+PcKKUNqZQBE
	 yZxSjp4Gir4dXtGwOdkZFi3e/jMy9ySdHZlmcsNiThPiZ7zSXRoKmiCO6dqkSNW3Xiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901979;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qYO4WCQ6XM6o/ubwJLkEikMZg+m3ohHlsjFPJihi8Dg=;
	b=v11lUHq4aIvu5uWOqT8z/a5nLdVV2CJdFNL7DJcB6Z2RIpPyhj9N6cBb7x1pQ9iNLD3E
	 ONZy7rwGnknEWvx+hlwewWnDEH4IGQcJfz39km8DWJx0U0VF0VfQNRFPLCJVKaW0TOVoP
	 PSh0rczkWL3RpxXJh9p7y+X8sEqe8gZWGVlgnGYqfj1aTZZvz9JXG2Ms61oUKszIXYBkO
	 FNPOOU0OdVH8rkkHVCw/4x9dhaekJf7tQPj5aFNkWd4+meqo3CKUmQd/eYDgwhGlLOFiq
	 MZma03NYgQ9kJ7RPMQSNcqIlpGCU6qHwQPAoDBptx+SYhIWM3IbHxsATYbCimpLLV0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0gyXv5t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5F4606A327;
	Thu, 10 Dec 2026 11:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0gyXv5t
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796901979;
	b=GJH0mVRp7p8d3lXLE4RoaJKUQtJizXc0xe7Hu+8L98jyzkjxf6KA3aFOgO0Ax4RT5Y3A
	 zoiHXDCtpX7HZo8kJ35vttt3RmY50fn83s5KQj6RSIYdNV2TjhioqZB9mfzDuqMINvTRb
	 eH8OdGRO8ps520NgDflIQkfUUvRTfsZGQ/KW1YVHnSTEoFfye3ZGFwPkBYHrPqAQ42MAF
	 ADO1zf+DUSNsY6DpB9QTLQok6lKnl5P/1NNLyZrvIg7Jsii2Rr8/fnUyDKeE9zSHNjx5U
	 FpWpGDBryxjwGLWLzu7evtmW7y+8JMDXQyp6zrNjeQibMgtm7S+k9GkRENUDadmgptA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901979;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qYO4WCQ6XM6o/ubwJLkEikMZg+m3ohHlsjFPJihi8Dg=;
	b=W240SWhkcLgMrSfFEEwyjUcZBw9LWF7nrHwwWLlYbhn10fVM2sN8LDr3gX84RCQYyuPs
	 6/ayF13gsEOTCm/dssSvaZ7/ZELkuQjyedGj66LSX1LvJK1ml7L4t1ccXRZec6h3pTQQ+
	 QLoY14Wjs0iQBuUMvkAgDw8Vj3ZhPlFBrWiI66F168KkYBGzYMa4d2mn1N/gywvMNpgaV
	 P6jOsNAbISDTvymwnkp3KeLb/zVTfgG/MG9YXfwcJx3tXJqn6BNY9r1q2VpUQB/I7Cwef
	 NQ38xQmh/vci53tBD5IuPIJFUS6e5w4lTH9RZass0bq1SEv/ymbRp1tWI6L9EvoUNAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F01D11F00A1C;
	Thu, 10 Dec 2026 11:26:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901979;
	bh=qYO4WCQ6XM6o/ubwJLkEikMZg+m3ohHlsjFPJihi8Dg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z0gyXv5t2vH4jZvRCg8KLOgYPP8/LvWqNfCdYj/XLdVYYVxK8BG3d1iMDRhPAe4wk
	 jFAtKnndwG7SOwBfbwVawOwnKMp2O1qPsvRQ1tOZXx4bRlEWrSFMcH4uas5U/aRl72
	 XK2t6+kPeDEh5DAEBdmn7GYjZhu99P32LzHULXE3KGW9KMc6xZGtxZndhIxDssDqcS
	 WQsI8hVeZzaeTtDNBva1aBRlW/hDx6C7o2vrZ4s2knBND/80xA2igPsWru/I03NKwH
	 CAokOqx0CcxbPVPzLKa/lZGNn44o22ZhYF5Yb6jilYj8VENuGqvvhJ24WYH5AChqX1
	 6ihFP5+eJRiCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 74FE151F6D;
	Thu, 10 Dec 2026 11:26:15 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Thu, 10 Dec 2026 19:25:37 +0800
Subject: [PATCH RFT v4 02/14] clk: divider: Add CLK_DIVIDER_INVALID_ZERO
 flag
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
Message-Id: <20261210-meson_refactor_n-v4-2-c9c808b4a7ad@amlogic.com>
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
 Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796901972; l=3014;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=3gA21hVocLmDRMJs4H1ocVT9/JHpF+AYLBTyiyfS+EA=;
 b=lIL1oJSU3lPabdS3NuoNID7tElZK4sVUfellrqO6Gs8+sN0rSQgfAeBm3eAQOUulaKtv6i2Lj
 HfIJ6oP/82yAOuHn7mM9g17COUKZY23FRh1/A9B5NtQio8UOiFkrQ3S
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=zHUE+rNtH9z+Sb8au1/elWknjFQmy5QDVkBoxleuOIA=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20260415 with
 auth_id=735
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Reply-To: jian.hu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Jian Hu <jian.hu@amlogic.com>

When a divider register reads zero, divider_recalc_rate() currently
emits a warning (unless CLK_DIVIDER_ALLOW_ZERO is set) and returns
the parent rate.

This behaviour assumes a zero divisor acts as a pass-through, which
does not apply to all hardware. Some dividers, for example PLL
pre-dividers on Amlogic SoCs, come out of reset with a zero value
that does not produce a usable clock. Returning the parent rate
hides this fault behind an incorrect, plausible value.

CLK_DIVIDER_ALLOW_ZERO only suppresses the warning while still
reporting the parent rate, so it cannot represent this hardware
behaviour.

Add CLK_DIVIDER_INVALID_ZERO for dividers where a zero divisor value
is invalid. When this flag is set, recalc_rate() returns 0, making
the faulty state visible to the clock framework rather than hiding it
as a pass-through.

Return -EINVAL when the decoded divisor is zero in
divider_ro_determine_rate, rather than reporting a rate which
does not exist.

Suggested-by: Jerome Brunet <jbrunet@baylibre.com>
Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/clk-divider.c    | 6 ++++++
 include/linux/clk-provider.h | 3 +++
 2 files changed, 9 insertions(+)

diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
index 731eb00f7bed..cc9f5cc67d4d 100644
--- a/drivers/clk/clk-divider.c
+++ b/drivers/clk/clk-divider.c
@@ -152,6 +152,9 @@ unsigned long divider_recalc_rate(struct clk_hw *hw, unsigned long parent_rate,
 
 	div = _get_div(table, val, flags, width);
 	if (!div) {
+		if (flags & CLK_DIVIDER_INVALID_ZERO)
+			return 0;
+
 		WARN(1, "%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
 		     clk_hw_get_name(hw));
 		return parent_rate;
@@ -389,6 +392,9 @@ int divider_ro_determine_rate(struct clk_hw *hw, struct clk_rate_request *req,
 
 	div = _get_div(table, val, flags, width);
 	if (!div) {
+		if (flags & CLK_DIVIDER_INVALID_ZERO)
+			return -EINVAL;
+
 		WARN(1, "%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
 		     clk_hw_get_name(hw));
 		div = 1;
diff --git a/include/linux/clk-provider.h b/include/linux/clk-provider.h
index a355d1ee5189..ee964f0c9b0d 100644
--- a/include/linux/clk-provider.h
+++ b/include/linux/clk-provider.h
@@ -747,6 +747,8 @@ struct clk_div_table {
  *	big endian.
  * CLK_DIVIDER_EVEN_INTEGERS - clock divisor is 2, 4, 6, 8, 10, etc.
  *	Formula is 2 * (value read from hardware + 1).
+ * CLK_DIVIDER_INVALID_ZERO - A decoded divisor of zero indicates no usable
+ *	output. recalc_rate() returns 0 instead of the parent rate.
  */
 struct clk_divider {
 	struct clk_hw	hw;
@@ -770,6 +772,7 @@ struct clk_divider {
 #define CLK_DIVIDER_MAX_AT_ZERO		BIT(6)
 #define CLK_DIVIDER_BIG_ENDIAN		BIT(7)
 #define CLK_DIVIDER_EVEN_INTEGERS	BIT(8)
+#define CLK_DIVIDER_INVALID_ZERO	BIT(9)
 
 extern const struct clk_ops clk_divider_ops;
 extern const struct clk_ops clk_divider_ro_ops;

-- 
2.47.1


