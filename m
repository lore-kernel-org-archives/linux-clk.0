Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797108357;
	b=3dNj0+qs4VdnCg3W0xAnmux6vMTgwp3biaJtkIJBvh8PZY01TvmNYkw8Q5hoRoMQazjz
	 u4vCnuUKDgSMVRH+Dbc7w7ldy/HqdLWolWJQKcNitk23/MJgpNsDZ7y3EYR5sGqgv0JjV
	 I7jHkz2W0dW43w75kpWnfG3wn6eiWxBwTAAw1HWNpD2f8kK2yzLHMuWL6NurEYU72D+/+
	 dmfKCmkpquTMf0FtVhHQVBzv/6SGiuGdqUm7+Vbm6cyQUv3PYQdxx8g6GcoC8ZunwG3i/
	 Ca61VzWmZfO/fQPWy1N1EvRWUsd5IS9+kRwoFa/ZmWw8F1zlKdSS833U5vqzduAMKWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108357;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yt60Ai7svMXTLTMZYCfnXoDbBRK/ysxfAPSDmXjjhnw=;
	b=j0uBqy7b64Yby1chWB7cffbqNNESbhY89TbXy1tCAqgsYCcjBFrJ9WwZ33Jrf4BJnDuH
	 rquHQ79ZnSbu1IbiA/97a1U8Fmc/ld/OyAFqW0A552HwtJlCP2g65Gdxo+9KM43GkBHux
	 2KfwlqRC5WkSHF4lSZBnXdUDSNz2TeXJazoQ+x7rQzk1OLF/g6QKXnWZiaTHF6RxuAcin
	 2eEKbc5pd6F8n5/uNdeUtCowSjArJangpU/PQOa8QWprnRwNHw5YMRK2ayoVJP8IMma8z
	 JbwbT+tiEohsXb3SshixDpwco3T+G7ZTh3r0Bur9kd1rdnayTn5eSjIvsoiqFQWuEKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIiVmdov;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1DC606A335;
	Sat, 12 Dec 2026 20:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIiVmdov
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797108357;
	b=JrIqnG7hWFkQOz2cEl/g6wgOTUdXcnqqVdiWpWMEi7jrlm8UkV9FZWOUoWt19atGqALa
	 nnF/mCOMzf3D5khlXPPVTcUEBh7Hl2xHx9bXgbnuy/LjEOab/FFRzgKU1VvldAcpqNzJg
	 qpwt2e3rF+1YyzyND7MYqytOKJyQ78Uvkb8swZFNc/skOzaPVGGVDNXJaJg+43L8cTCp+
	 TAREWDtC4gGduTM6Qhooh4iDvLkeBItALnLOV34TqqPG7ANJszs06s3YqKyTD/4vqyDre
	 yvzwH5x2ylSveWRHto6kVNQIRXUqWCizsrWU4mO39debfkfrVLLN6dhFZ2/MZdyoGsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797108357;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yt60Ai7svMXTLTMZYCfnXoDbBRK/ysxfAPSDmXjjhnw=;
	b=AKz9LTbqox1CLuuWEq7v+nGoQ+kvs+xkWSceF9MtaZ48qOFzD7I7fCZlNp9exmSonaWz
	 Ct9MjJVp9BJuzXNO3QFnKtff4KU8ZXJ7gUy8EyFmp2xgpbvxzxJaIe1DD/HTfaR+4WTh8
	 Q+6sewIHCbK1Eez7lwtHFzjv6N8PKLrRneQhxL7dShiPY+FkI7lqM1BjA7wnn2GIdLzHC
	 y23RaKDDnNHJSKpwFXYDA4G0AVXlvMDOT5v7c0FeIzGaH7jckrSpwkkKN6bY3brtyNlBx
	 QB/DaSO9pQiGKM18n3jKBcK0cbAXkpIep4WEno9g50z28P5qbGxHEMeEq2S+WMpnmxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6D3581F00936;
	Sat, 12 Dec 2026 20:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797108356;
	bh=Yt60Ai7svMXTLTMZYCfnXoDbBRK/ysxfAPSDmXjjhnw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nIiVmdov1lqxi+Axb8Gz0H6Stxci2c9vPc6Cvsz/Na/R0HaXZIEVZHwFMjlaObH0Q
	 Dx97p/pPqPwyAkT+Ua2eKcQPkaQ7fhwpSgC+qY45LNSTJCvDmitdMgaA5drJN4IxHB
	 VhcaslyfJ0GNRffWoYNPEXcMBAn6gJo0MgYTBFoOVIOP9vVG+rxkdafckZE/7EQlB8
	 Voe4F4VqTQyeBEb2gdugIlLGlst9DpNN+2x0AAINXbjTk2MrkghzXA3ZAcGl9+bTq9
	 oxJoUuzDZVeKUs2NW0KFiysK7bAxAup7RrFF570rM8wifFTHaMqHXhuU/ENTnUnBHa
	 xHa3Jeo6tLo9w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 971395308D;
	Sat, 12 Dec 2026 20:45:54 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Sat, 12 Dec 2026 21:45:04 +0100
Subject: [PATCH RFC/RFT v2 07/18] clk: meson: pll: avoid infinite recursion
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
Message-Id: <20261212-aml_pll_clock-v2-7-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
In-Reply-To: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2575;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=TIEIEdxqb/zbCpAawFd3rjlwHyercD5cBByO7pEpI24=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bspsLAy2K9jz6wLQt+f/Pz2Zt+PD8u6qwxN7WuXeOe9
 dahadbejlIWBjEuBlkxRZb+uZYn3l0+eubrHvUUmDmsTCBDGLg4BWAiB9wY/vvPSPZpz6nfOymv
 8VGPvLc222XZ9Afx6wzriuUt97llxTL8jxKQuOR26+iGrq4nhQvCDgQ5h+drRZ2sC/l8eP3Cp21
 RnAA=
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


