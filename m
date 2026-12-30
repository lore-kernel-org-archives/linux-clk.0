Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798632968;
	b=0k5jqirPXoALTRhFtcvbb4Npp/7AooYZot4UJhg/o5/ghbvqBV5RLNgd4x9bp3390t9D
	 XxVALfBDemdWVSvOGdj+sR/587JohWb86OxI3KVLLO9oMntmkkfl36LRyPSI/5JxL0nc0
	 8N9smOLkoGqpOW1xrqnCi8wDpW9TGXYNxGDbMWuQ6v0FjbxyohFw5cd+HDTCZzmffIXh1
	 dny+amg9jfwc83jhgXrCYEkD/looU3j8CfcUhiEs37r4xxymo5TzLoATUrwZJMSLDkkuI
	 jURyE8q/xeVy22UXW7bnRPfCK5eUhZOgHgeY5KEzb63RpmYKgFS90OTK4b9ezPAthfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632968;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yW5cTzy7Bbf6KUQkzE/PZuA4Hy+gAOtCGBUBRCYUnAM=;
	b=PO5peuy8HJPhGadtwdXehvkU+59g8wrwp2FGp4rAIr294H4LOugeoCIkNs3eBZ99G/ri
	 jQbINTK34w82Tnim9Jwag5O6PMv5lQ6z30xM8AO929mXJo5/w4h3yokotEvQY3bK4JosO
	 HReI4Lo0cxOUMkRrnWuxa9BlrU4VTFPDySO2PhazlvHsgJfUv6/BZbZT17XtD8SKXPVhz
	 qmtrufyw8yQGAhv7HGxT6jXJYCn9cGlISDgEB0JHlLNRVxXceD+HGNrF0JvUogZCt+I0O
	 eJbI6AJoZGUqHT4OcIFHUGHwYqpN6v8w0R9mscFNGGDyg7a+Ht9y2trbn8NS2VMQ3RA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hp6Tt64m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ACB7606A688;
	Wed, 30 Dec 2026 12:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hp6Tt64m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798632968;
	b=TJKoGNjwpHbDryAVdECo9qOXWndgGnF5AATSUA2oiRhoQEKtzLkY11oYbW6kYGIytYcP
	 LlCxeeHlAyZWOn/MAvR3lK2WmOT95gH/9M+LpzpRKLNZEdiFx3QIIeJd88VKewo804iIo
	 WhP/5t280s3updFqinfW5mMt78P7tPubS1VHjqrhypVg/UrMwAl7ZECI3h42JeUgTynXD
	 H+mBtpfjqjhAglJNC3P2kKYU1a1dpsVX6vkc9RGvpOqMuq/z9sB5L27UFJaw0APigX5j6
	 dTCYgXCfwVWXLhJ5BzD1GB8J2oYRQWJP1KqmKafYqlxxq4QGqUEFyhvEy5owjsoz78A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798632968;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yW5cTzy7Bbf6KUQkzE/PZuA4Hy+gAOtCGBUBRCYUnAM=;
	b=hysBIa4eeZ813Vabp/1fLYlWXveCj+8umDxyR3WlZlMjkkTGaEN/8fJRhDoC82jKozUJ
	 xCfmcJ2FvfODOTaUlnQtQ44j2pNEeFtxX0BExq6TJSqZwPagn4DGLjxz3nmsdk1SG/yDb
	 yuJ1ryyUPbA4gStw9Ln5XOBhlvlusmC271HkLL/pSjNOHKl5PGqiAyfpgQ1k2ZxLLbK1G
	 HSsTZPZ6d03QtOMnb8E/J3Z/V97ra+s96GVUoxTyra3THmvtPwOxKgsEKgHKl9mM38FKD
	 XNK8D9GEI0TC3nmbWd3wUXEpjP/OSJiN1z9/4/O+XvHuj6i9Q9xL549zNwt+4wj/Xow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4B4541F000D9;
	Wed, 30 Dec 2026 12:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798632967;
	bh=yW5cTzy7Bbf6KUQkzE/PZuA4Hy+gAOtCGBUBRCYUnAM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hp6Tt64mt+g/4emZFGW1VAudoVTNZ5CK8RWHv8rUt6CwEhizGKQEathoFaQlFo0WP
	 giqum/mH1kjf7P2hElOUUYU5+m+Z74spEiZ3SeM7fcDy+WoumsiggKF9juEUjNnm9K
	 pjkEbsoVdg7WpiTnkJfQWZ9fWDARZLJ8i6vMBUYYoMxra4LbZMePxLcAXO90L/TiF9
	 di57DRv+MHexiWhyj0BcMvSDhHzSsuRmFKYTl9xOYZwyABTU0rkPaecTPvauiWZqdZ
	 AUNeUKwL8hjGNaHwmATNkjUkIe0sJxdl0uLYbG58GUAvqID6jAl8UgsLra31md6upH
	 FLr3UK2pta/NQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C724958AF2;
	Wed, 30 Dec 2026 12:16:06 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Wed, 30 Dec 2026 20:15:42 +0800
Subject: [PATCH RFT v5 03/16] clk: divider: Add CLK_DIVIDER_INVALID_ZERO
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
Message-Id: <20261230-meson_refactor_n-v5-3-d2400c9284d9@amlogic.com>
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
 Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798632963; l=3014;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=caIRjWlV9qT6pOCvjXcvVKK3Q8MRzKmAd4KU/vxCjJ4=;
 b=UC2bJEWviHugMaSr1iHAMMCHmVt2pabjik+GulluH1vhePAQXudC0MpEAHj1jndCd6yldRmVH
 R98EwqxA0TSAfvDt3A+lwX/qQUpwDBvUNcik56ksNRJn6Kox098LiR0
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
index a7b752934935..0cbcad5f5c6e 100644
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


