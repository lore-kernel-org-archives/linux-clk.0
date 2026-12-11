Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021769;
	b=30YIIQc+TTDIf7PgKitLBsRfJ6SHqIssWYqQ8aQLjHLe3dUs09zpZaXVJIzGtuZaPFD3
	 HnM9a1E9ao0I+lO5JIqdyaLvd4d7Gu7HDPXaPJncrjQFBUqcheayJAKmp9H/YXgn3Ygq+
	 LEXUDz38zWSIID4oKrq8ND7tOiZmqJ+uPYovcNamjw19O8P2iIxXjccwqkmOkYrPI4A6s
	 kB2wypK3LzKOzo9jwDGp1b9b1VZerI0W4STZyHCnKe/HjrK+GBH+psOJ++wnswfLiiRGv
	 9Fp0IaLka5Uzf8uu8KYKjPd4NGO+i+Q5oOj//csHfv0EwkW6YLdgl2flGbtJz9i3hyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021769;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yt60Ai7svMXTLTMZYCfnXoDbBRK/ysxfAPSDmXjjhnw=;
	b=ukyd8gQzBYcTq63nVW0IiykTckWRiotVfvPBIQ4ihAFdCpmWH3e75DEhHcO7urqEFXOx
	 JT5Af6Frr8rDhZNO8cl4iNzcoH/b2sYZvOf+Z0NF6v0ykx8QA2OLVDDom6wtfWroYWvcS
	 o4lbQ1Bcu2Ucmw7h/Y2SGG9KT8kYU39fKLKwvtgAS9tnKTmMcAcJxy5K1CWvmna1dCu81
	 fwstlq80wZoZcLV+8ZjgMOWAGGVPwyS1Ed2ZzIUd2eEJyYdEI60Fnax3RAInbm5nvAJSB
	 irIjkj/mGzhtKR8HWdcz8iXLPUPArCtKAQkX6bzeqFbYetwRo8T+V5440iZ/mugfIqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mw5e1q/U";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1835606A32E
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 20:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mw5e1q/U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021769;
	b=PklTEH7gENamLVCpBe7PTTTG81BKujxaKHCjjtJQRFxGw6feBEBpN93o4frYNsEzWZcH
	 NG4YnLRbUk9Y91ID+Vn7dx8nQkRJZRhJl0sRWsC4Zq0PEcKI73zVmvCQ+pMISqTVQi1OF
	 JUecFq3jD4Hi3HUP6dXhFsX51zEwN4amoRd656nX7Yjjmn4GU97SSzxJP98nfZo/rDggg
	 xl2CUGMT3H8oSMC2//nvq4ibhrUE1HCkHQ6AafY9SVxr8/FdDVrtJ66FNHHN1LS5UbY/d
	 yVDUfNSDTcAdmsj++Z0q8JwsGV+UR7rB3u5ngTGU4C86AhxxIXN+EyG+yuYVqWTQkLA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021769;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yt60Ai7svMXTLTMZYCfnXoDbBRK/ysxfAPSDmXjjhnw=;
	b=KCb8KecQvr4WOWR2SH8XW8NIFE3Lxn93kM6JA8Cy0TFv2BR9xQOmI6xidcV1Fs8qgsgg
	 Y8VAQYYEocr2UP0a/DRHoMA6NIlW6LlAkbYwa9nOSFmR6+vs6Sc2Nv5dFt4Wiio7wy5j4
	 /JgcCA1LExj8X6B56Ta5MDG3i479CSskmPurCLI+gi3y9bNTYJv6pxBPdUHp6MfcttNaY
	 1IGmlbtsEb3TFn+HqnFC4ltU/ZeiU7Wa8ENQ5ZHqB22SzGfFFeaPt9qQ2PUCQ7cmOLD56
	 oQ4/0D1rEZlcrW2W4ESKp17gyJSSsmqgZrntQTnAKxgn8vvP+BOb7oq+EujBxqiskDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 122A41F01564;
	Fri, 11 Dec 2026 20:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021769;
	bh=Yt60Ai7svMXTLTMZYCfnXoDbBRK/ysxfAPSDmXjjhnw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mw5e1q/USNb8z9CfilhB23OkJXv1S3ZFww70nmD2DwL7vPAV3ts/wGCEwuszqql15
	 3r2drhOT842ts4W1PDO0lidrPLqB0rnla/0GHLM43E1B9HvCy2/4viGTjLw+ZJsnLo
	 QvtY8xmjp/KRrQWGuWJScc6SvF1jMC1zgPFW6qG9/X22RyCWVwzAJKWMnfiIlGqJei
	 BArsL60tQ+IW8XMuB1bUoZO3xuIMrOXoEwIpyyVmslFGXG3MLNI2Pt78ejU6asGZgu
	 gcy7q/TwO42zLXYlB6XCRrkDuSx6DWlm0iBtDlnRtJqKi3d25f1P1XICAU6H2ZiFs7
	 /svIEFlAb6mCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 923D652A90;
	Fri, 11 Dec 2026 20:42:48 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Fri, 11 Dec 2026 21:41:50 +0100
Subject: [PATCH RFC/RFT 07/11] clk: meson: pll: avoid infinite recursion
 when rolling back rate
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
Message-Id: <20261211-aml_pll_clock-v1-7-2c8087f6b0f1@aliel.fr>
References: <20261211-aml_pll_clock-v1-0-2c8087f6b0f1@aliel.fr>
In-Reply-To: <20261211-aml_pll_clock-v1-0-2c8087f6b0f1@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2575;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=TIEIEdxqb/zbCpAawFd3rjlwHyercD5cBByO7pEpI24=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7ZMgv2S9AXiBQ2ZP03Xyx6qUnF99/GS6L0szyds23xj1
 xQfZwrsKGVhEONikBVTZOmfa3ni3eWjZ77uUU+BmcPKBDKEgYtTACZybTXDP6MjjZm+WzcIz/k+
 4+IRC1NZ3f2cC7WO7NhampGzLGHjoS8M/71Y5DOyrC7bdxw6qbsmz+fnyizJzw/nN7NNND5rvJ6
 BjQUA
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

When the PLL fails to lock after a rate change, meson_clk_pll_set_rate()
tries to restore the old rate by calling itself. If the PLL cannot lock
on the old rate either, this recurses indefinitely, as noted by the
existing FIXME.

Remove the part of the FIXME about infinite recursion

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/clk-pll.c | 34 +++++++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
index 2caca36f7105..27baf9d23fed 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -463,8 +463,9 @@ static void meson_clk_pll_disable(struct clk_hw *hw)
 		meson_parm_write(clk->map, &pll->current_en, 0);
 }
 
-static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
-				  unsigned long parent_rate)
+static int __meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
+				    unsigned long parent_rate,
+				    bool try_rollback)
 {
 	struct clk_regmap *clk = to_clk_regmap(hw);
 	struct meson_clk_pll_data *pll = meson_clk_pll_data(clk);
@@ -501,20 +502,31 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
 
 	ret = meson_clk_pll_enable(hw);
 	if (ret) {
-		pr_warn("%s: pll %s didn't lock, trying to set old rate %lu\n",
-			__func__, clk_hw_get_name(hw), old_rate);
-		/*
-		 * FIXME: Do we really need/want this HACK ?
-		 * It looks unsafe. what happens if the clock gets into a
-		 * broken state and we can't lock back on the old_rate ? Looks
-		 * like an infinite recursion is possible
-		 */
-		meson_clk_pll_set_rate(hw, old_rate, parent_rate);
+		if (try_rollback)
+			pr_warn("%s: pll %s didn't lock with rate %lu\n",
+				__func__, clk_hw_get_name(hw), rate);
+		else
+			pr_err("%s: pll %s didn't lock with rate %lu\n",
+				__func__, clk_hw_get_name(hw), rate);
+
+		/* FIXME: Do we really need/want this HACK ? */
+		if (try_rollback && old_rate) {
+			pr_warn("%s: trying to restore old rate %lu\n",
+				__func__, old_rate);
+			__meson_clk_pll_set_rate(hw, old_rate, parent_rate,
+						 false);
+		}
 	}
 
 	return ret;
 }
 
+static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
+				  unsigned long parent_rate)
+{
+	return __meson_clk_pll_set_rate(hw, rate, parent_rate, true);
+}
+
 /*
  * The Meson G12A PCIE PLL is fined tuned to deliver a very precise
  * 100MHz reference clock for the PCIe Analog PHY, and thus requires

-- 
2.56.1


