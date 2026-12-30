Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798632967;
	b=vkl4VQS885RAXNcNfnJKWwgxA9SGBPcA0w4CPCgalnm/ynAoxnjxt1WoRmJleyo/GikE
	 1QpdXnGIjUhwNMB5GHUiS3slyBsjllIVO7dRAf0XdhtovdhlCY6zWt3JawdNeCIYSMslr
	 cR4sYqwPenCrQyfzLkrmYYCv+8MbwsGpbrhlxCusIFllGT/jiA3Zlxhk5Ks+9J+iZBEPB
	 u+niPYBEJgoF1tcLpMHapJRXYklJv+ap3AkWgRgIW672V+IxzqvKdig1WIt3ZrpPY/575
	 yLj3801uuANCTUxVaJDzWrjo9GvKg8IJjAUILfAD9g7UdopAxr3f2j5aJyiSPQETbrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632967;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EDWafYjn9NQ44+57PKYHBKeEOCxbCzIZapa2V7D96ug=;
	b=AbxYmuBYYO99Foz26QKAr/+gQnocRTTwX50wS2JIlHD/fQ2/EN8l4qUQDG7Kp37F3MWF
	 JzAaoZze6m6UqM8RsFFFvJV2I3PraeA4PLPXdG1xuh2upAVGN6b1GRiKYKo7RJZJPS4oN
	 CuX1dVFM3zY6Lv+bJ95j6c3ClyXBNdNgEioFHTg7mlBEFMCwhu6yn5HF87YRiUKPq4n3t
	 dLZ2sSG05Cs5om6nTalgA+t0KP26iRj2Jti2ymsI54bOSDyEcJhl7dntaDBPP1PmDZG9q
	 FdZtaN01WumPH5Bi92bynW8tdwPa39RgDg7f0akvLf+LofUluli98mSh23ikHaT2chQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NTO/r4X6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4C5606A68A;
	Wed, 30 Dec 2026 12:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTO/r4X6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798632967;
	b=n4AzO8jk8tEJZ4cSJAs3yOunfCQlvO7j8+IUv4ZQSPrxUtoF14HbOavZ6JqOY1rzC9UK
	 zSN7SNCwrKepH+sz6OmXg+ThwIKq+Uiu5bMXZJZ/uqzSgLGKiLXWleWfYVy92k7rKRPgh
	 rxRoGy8sjBCsUA1i4F0rznYvtkUVDwfdrP22Ts8EJrnRhq41IFt01K9ynDbgeU0ksS3iP
	 5ORB4y8pUSKMCTKzLNuT97i5cj0YLpW3ZL5b2S7Sd7Bn4+9uQJR6RIcNnIKBhld25DRds
	 M8UjXH8T/EZ+oKWkukFmBIfEKNgNsd+QcYI6+RA/Lf+B7U2O9SUknWltkwcplGIekXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798632967;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EDWafYjn9NQ44+57PKYHBKeEOCxbCzIZapa2V7D96ug=;
	b=FUN4oOW7fqRL+5g//70qBtwWZiCnruxaeCprKMF5TzFT6f5+I79N48BjCnCZdRPtgOcV
	 t0QqZZJ9c9Q7ye7RTADIJrFHO6wKaKyp0ymy7W0n/FW0Fq2rUFC8oAegXZmodlw+hNd63
	 Ae2SSGLH37mr9fjt+FJ4RlJr0EM3ieUSTgwdJnAuwWY0Ezopes5JdTWHLicub9ZL6tKjD
	 jqzthH2m7qNoxAIiH2iJ1qdsDmNuwlfudAVlM3PgKzUIhtchQMWfRz7Nflwv5EDov0GyC
	 7RjY5mRg8bxnQZf1JmflZaKjtD5sU0OfHfp00vDIHVnc9NSZK/iEcW4HJWHVppikqJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B96AB1F000DD;
	Wed, 30 Dec 2026 12:16:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798632967;
	bh=EDWafYjn9NQ44+57PKYHBKeEOCxbCzIZapa2V7D96ug=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NTO/r4X6PpQNGJJhlcjmdrfjedMQHzl0HjltcPdACppRDNBJTnLbFZNjbhsGWp6bf
	 h3Cb022wlgclLWBbK1Kuc4FiEQMQWuGx1uk/BS+1wLzrsIpUugp9n38PyM1dEqk7gH
	 BU6F05zZhKMdBUX8DTgHUC/qUUx1ms2ml+itg3I1z9S7ghgMSaeUr3Sy3tmqieTb0r
	 XUOsqrJS0/dzJ1DkVVKS5TtVjyWyFO4UzF3u3Mkm3WvYtlo9PqiIp+BjDg6FZCujNN
	 XmAiCaxS4qXU7ovfj89tXzHgHKgAkh1smbM+zpL3DBeOutFrkAYtyaPJ4wuj0LFFZu
	 Ulac2ME5hjyMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4154858ADE;
	Wed, 30 Dec 2026 12:16:06 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Wed, 30 Dec 2026 20:15:40 +0800
Subject: [PATCH RFT v5 01/16] clk: divider: Fix a division by zero in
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
Message-Id: <20261230-meson_refactor_n-v5-1-d2400c9284d9@amlogic.com>
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
In-Reply-To: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 James Hogan <jhogan@kernel.org>, Michael Turquette <mturquette@linaro.org>, 
 Haojian Zhuang <haojian.zhuang@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Arnd Bergmann <arnd@arndb.de>, Rob Herring <rob.herring@calxeda.com>
Cc: Carlo Caione <ccaione@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Jian Hu <jian.hu@amlogic.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798632963; l=3340;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=+9oUUGEydTYi/5QSAoV/GIW7PozXnzOR+RxcF15P8bE=;
 b=taHqimz7ikQFN32f4ZRA6pmdn8VBb6fnVKXuVqXSTNiERHaSvefbpR3ZDJEZWV8f4JXPy4YyG
 ftgOp7oXy3ADQp0Xzs2S24FikPluE7DekWnpIG3t53ZaoRMkTmxWYli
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
decoded value is not zero: a divider table may not describe the value
read from the register, and CLK_DIVIDER_ONE_BASED encodes a register
value of zero as a divisor of zero.

With CLK_SET_RATE_PARENT this asks the parent to round a rate of zero,
without it DIV_ROUND_UP_ULL() is called with a zero divisor, which is
undefined and divides by zero.

Treat a zero divisor as a bypass when CLK_DIVIDER_ALLOW_ZERO is set and
fall back to a divisor of one with a warning when the clock does not
set it.

Since _get_div() now handles CLK_DIVIDER_ALLOW_ZERO, the condition of the
WARN in divider_recalc_rate() is always true; simplify it while at it.

Fixes: e6d5e7d90be9 ("clk-divider: Fix READ_ONLY when divider > 1")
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


