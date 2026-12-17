Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797531857;
	b=XOWsKvLn/eEu0549/4Om7kRXoQ/69uk+nEcucqTGvV835CUTQ9w1mrWxAwNJf0e2dcUe
	 b4YE1MzPcYLQMkIpKAUK4/sov5BdHNUhppCUV+E4iWrhZJX09ybmH09AtSmH9geJLeBW+
	 TjxsqdDQZOdyMFbvTZG8cVNiMEwFdRBB4v5M6XOHL8piPPhnRuRUhUTWkvRkyTWspj3fn
	 UoO5gOYcv5bkaoNmSZf7i/FzjRDli8GmIK6KIJD+spDZdKegEzLsB/nhtGhqQNZy9YHzw
	 u6rzHolPbbthZ2H8u3uEA7rv0Svro9wGLm/r+84ZlIBQK8+Ga3yHssxMbzvhptUlPkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531857;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uSzoEWcpg6tu6O2lqRhoAgbNBjnGT1ZX+PrgvhdrnH0=;
	b=sbOHP2lj+an2I8kcTaCZB2tEySKoo6WGIIUaN+6WfVjuE1n/6uAZk4Y/ZiuSxgpc6ZC/
	 dCvStQ3i0s3lwEmKoVWWM2/eF/V1F/7N279Uw4mJ509NJoZPQChn47OXUkSSGAjd9ioVD
	 8Dv4bRDOj3IcMqiPhDCx2NfkJLTfFzxyzC+4wCU+FCXKDpLj0fdtNw4s0zUHJ4cDwcot/
	 uTQhaNp9gjYXEwMFQ0rjHrA4dPydJhxAeHJOpT3ej7o6rYtYU4i6HVahQicLhCKc4B1fc
	 ClBtK+BddsgsNxKUYCxOxPKLEiBQdRViyyYYBtoryXrDQxSdxeK2sck9xH+PrBEmMiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MtbrHNF5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9372C606A32C;
	Thu, 17 Dec 2026 18:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MtbrHNF5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797531857;
	b=anY6jUh5DQocyoSG9YaN7de0eMRub3ce/p2ua7vqnChabrun3y/FN735DtMF/UApcEXn
	 M7wEGMQfsbbxz+2hQCcBJS/K16/RBQ5JFXkp+tmWBHxsjCeG7LeOHWlTnc4VvcgmetyWp
	 cFKWZCD8bQP4QQ4U1cycEvO0iqMygJAF71Z8zp5JfRHWc8euIsl9Yjd3Jeuz0elsiD/KI
	 xPSmT3EDEwufdfDOH/wEWotScCfyH9t0oQN1IZvuXLLdXCK/mwWYW2SK9V6iJ5qeXJwdj
	 KH16XFfTqNWLYavqHMvR3AUwVv4ZOcstHABMR4o15QCE9YucIrGHYpFyrVSDpZxjh0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531857;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uSzoEWcpg6tu6O2lqRhoAgbNBjnGT1ZX+PrgvhdrnH0=;
	b=WQMC/a8nO1pf+FjNwz/zfXSbkzJEk4ZSiqp3yzLtrF1cQUCv0hnZkSuMsDiGwK2MsO6t
	 Q2oa5hl8GGphzJ14UXmOtfK2gBrlXv31ELNoW7S9bSPCGa4iVYLL20jNjmZIJtoq5OYIo
	 6/CPcEqIwhPq+D1SXstNLu0py86+m9pka+m6tcSIMYCn+npHJVTdcW92n+SySQhjQ1tk1
	 DMAfrfgUzfwrnkWR/r0ylb3hwlOmRPxmaAiitG9OjDmu25QS/aLR56rIb+l0K/9z/57ai
	 TnQaZZtQeYD/IiZYXaj8Wj8wC4MxLffQPun8mX0OCXCOVFr3byFqy6v8TLWS62s4NYw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AFC991F000DB;
	Thu, 17 Dec 2026 18:24:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531857;
	bh=uSzoEWcpg6tu6O2lqRhoAgbNBjnGT1ZX+PrgvhdrnH0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MtbrHNF5bhYnXgxmYqssHVsqhG/nLguASHU/WZrqvv6NA4tHyQZF1QQcPxfyw+K3A
	 ng6jvhWLZizfuSqRGO+3dFY4l1cwAnemDjEMPopb3QQu1EUlzvCctbMAiQlsG6mwRP
	 TsACdfsE7bytUQ4yBK0eyGMdM86C20XNaAEVH7b167D6jLMCs9hq3QwAnEQOktk99z
	 G9gi7oYUd8XjAxRq5D9lnvmM4c3IlcwZ8ymcc9b+Z6MaFELD9ff1hAtlZK5IhzM66m
	 pQusfkQeJxMh13tfLzy3Z9Y0TfTvRIs1JkILPa7JE7JiuHATjN6c5PVY1hX791vgFy
	 Ur3Y5Ri2BAbzQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3EF78411D7;
	Thu, 17 Dec 2026 18:24:16 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Thu, 17 Dec 2026 19:23:51 +0100
Subject: [PATCH RFT v3 02/11] clk: meson: pll: add support for fractional
 mode enable bit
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
Message-Id: <20261217-aml_pll_clock-v3-2-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
In-Reply-To: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: Lucas Tanure <tanure@linux.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2292;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=otgYA8WBQoepNDAGwJWS5sRk/xJ3JQDXifiip8LBOHg=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7aKxpHHESFz3mUJbr/nofM08SbjBrXXMdcl/SwzDmj5R
 WX1PXrTUcrCIMbFICumyNI/1/LEu8tHz3zdo54CM4eVCWQIAxenAExklQsjw4W5/w6tdHOsC7h/
 cImR2vubjIncG+0ulu1fsqXn2aK3LPEM/9S3azHt8+sT/uuafa1z7gPTuc1vmMJ13lnyuS7WfVC
 rzQgA
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Some Amlogic PLLs require an explicit enable bit to be set when the
fractional divider is used.

Add a new `frac_mode` parameter to `struct meson_clk_pll_data` and
update `meson_clk_pll_set_rate()` to set or clear it depending on
whether the calculated `frac` value is non-zero.

Take frac_mode into account in meson_clk_pll_recalc_rate():
ignore the frac field when frac_mode is present and cleared.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/clk-pll.c | 15 +++++++++++----
 drivers/clk/meson/clk-pll.h |  1 +
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
index c7ef84c8a23f..72092e477c69 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -74,13 +74,17 @@ static unsigned long meson_clk_pll_recalc_rate(struct clk_hw *hw,
 {
 	struct clk_regmap *clk = to_clk_regmap(hw);
 	struct meson_clk_pll_data *pll = meson_clk_pll_data(clk);
-	unsigned int m, frac;
+	unsigned int m, frac = 0;
 
 	m = meson_parm_read(clk->map, &pll->m);
 
-	frac = MESON_PARM_APPLICABLE(&pll->frac) ?
-		meson_parm_read(clk->map, &pll->frac) :
-		0;
+	if (MESON_PARM_APPLICABLE(&pll->frac)) {
+		frac = meson_parm_read(clk->map, &pll->frac);
+
+		if (MESON_PARM_APPLICABLE(&pll->frac_mode) &&
+		    !meson_parm_read(clk->map, &pll->frac_mode))
+			frac = 0;
+	}
 
 	return __pll_params_to_rate(parent_rate, m, frac, pll);
 }
@@ -490,6 +494,9 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
 	if (MESON_PARM_APPLICABLE(&pll->frac)) {
 		frac = __pll_params_with_frac(rate, parent_rate, m, pll);
 		meson_parm_write(clk->map, &pll->frac, frac);
+
+		if (MESON_PARM_APPLICABLE(&pll->frac_mode))
+			meson_parm_write(clk->map, &pll->frac_mode, !!frac);
 	}
 
 	/* If the pll is stopped, bail out now */
diff --git a/drivers/clk/meson/clk-pll.h b/drivers/clk/meson/clk-pll.h
index 1100bd795056..c8ca0a037413 100644
--- a/drivers/clk/meson/clk-pll.h
+++ b/drivers/clk/meson/clk-pll.h
@@ -24,6 +24,7 @@ struct meson_clk_pll_data {
 	struct parm en;
 	struct parm m;
 	struct parm frac;
+	struct parm frac_mode;
 	struct parm l;
 	struct parm rst;
 	struct parm current_en;

-- 
2.56.1


