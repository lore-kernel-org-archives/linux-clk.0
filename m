Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797531857;
	b=FnfbeRC4QVv972zJIHO1/kDwfkPoU27D39GroksSX+9hyRIpDFq2zyX/bCiIkPHMxqwn
	 kzFwUbAtTPBS7paqNPctphUTf1sMB+AGrN0hyWcZgmNOxzDdIaVT8tCQvwNh67gpjQ1Gv
	 eTHH2Ru2H1wxLeqg4wc3ac2noy0eOeOCcSbv16ihBo+54c79LNNRItzDAujtFms2M7yYo
	 1fXOaFwgkk4dwBTfwHeeSMw9941Mnkniyci3vUboo1ZiJJIm0R3gbjmT2J1Tvn+fLWqMo
	 HXBpp0/1ZUNRwxHLEwQj1DQnkyV0Oks8OwxmlTmNKb02uq8cqT8seo4hVWa2NhK8VJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531857;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7l5pjnNSNUVxrQQNbv+K3YOdYIipucYvYzWLrdExnq0=;
	b=mSmMPNHypCpXOzwctIH8FDES5NVE46U+rcjZLOjFcwBifMQI2UcgfQ7CbqGG/Uqh0Zns
	 iHqLpfIgG4vhHJmnvx7U2R944DVtjeA3T3Pii5Zvj2peY3+IJzHGMsZQYksTn6u7gFibc
	 B4fGcw08AXYlWSNVn+sXLPtXIhM6E/IxVgarLTawRh3oNyzMJbTEgR9eadCu+/bep7ziP
	 1EQQORdediTeTUpDD7o5ijP1ti2nsodbIqx5qxtSkUoSETiGkPoOCQt+aw9jxu5WiByri
	 lCrUrHef0NLRy8MZ6CWZXiZPhDXu/hiFoob4qqK8B1fk/46FlJ+0pPaIkkJ2ZY8v7oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPEshvD2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE93F606A331;
	Thu, 17 Dec 2026 18:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPEshvD2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797531857;
	b=3gAtdDlEaoo0/CD/4IMH2uUiwvFrgSb4oCYTP80qTdl/fP/txji9O9VTLQdJFOw6xqnb
	 MV6n1bYSIE++3CfqE2uSt6vSumGXR9/37Ds9kgw0eMCR9pyh51gZSTtHUYkaeSqTQzWOx
	 Y5U+4IcmmFLGShmivHZQHYqdZxizAAf2Zw8oOd8rp3RA9QTgOvDR4i2O0rwBhFfi/Q00N
	 o4w6GY9S73MDQ34GsxV+3bJX93OUdG4FWRkXB3l1keDfsVW7q2yIA+6+6qHDrrlHaTaYU
	 RgrKeoXYUxtOAMRTpplPnM+fTzAawdPlqRTDYXrkCuC8UqIwqLu87XxVBG8H9h5fSTQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531857;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7l5pjnNSNUVxrQQNbv+K3YOdYIipucYvYzWLrdExnq0=;
	b=10QV8VgQeMM0qLk7F6e+t2T3NBnlVo1Uza7G3eJ9kQL/0i8/w2141LDycOvxXa4J4L4y
	 piBzrKKjE4F0IszxU5phiTlea87IX4Rs9cvv4EpyuQME/4fBa4G/yfb7/ZgJgaN7gL0kU
	 +z8atSC2dIoerVjUIS0duGYESd2LknqNyxe8V2HbgqoukCgR5KUVC6zIYvkb8OCmDtvAt
	 y2bvxAQLhwgXrYBYx1T3MfdQ90fMSQGkOHDff18B6eoCGg6zcT3gQR9PCJvMuKwriVW1z
	 qMexdNruTDiAPSIL3JDsxL7sF9YT4U2rDb5VMKZucIgYnooZGkXKYMe4kzZDxrS4P6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E5FBF1F000DC;
	Thu, 17 Dec 2026 18:24:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531857;
	bh=7l5pjnNSNUVxrQQNbv+K3YOdYIipucYvYzWLrdExnq0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JPEshvD24sx8/UMA7a/B0uCvRVBOn9sSqitQHzblqLDj2II3goExoLm9Me6MP+lFV
	 00NVBCbGnot5QNbknNJOl0Qb4taPTEJkaiYZrBmliJEgO7erhGAeqK3dPtUnbxpUTD
	 7iR2nii5trbEW51Rn2zM0PXHpRq4wZU75dMKJKsUtW6pPLK0u/hN2ag7WA1gV1NcyR
	 /tZPFCpl3l+uCSo2AO5+oIcuWsqc9j3pUG5LLubYk8eVjLh9+Lqsd0wA/6nxszyWF3
	 ZfAYwFpyZa/0Mqggu96DSLtdA9xg4Z4tpDk/sRuVQiD3080mrj8p9TygR6KMG7X1nP
	 s+CMpVhgilNvw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 76887411DB;
	Thu, 17 Dec 2026 18:24:16 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Thu, 17 Dec 2026 19:23:52 +0100
Subject: [PATCH RFT v3 03/11] clk: meson: vid-pll-div: add set_rate and
 determine_rate support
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
Message-Id: <20261217-aml_pll_clock-v3-3-a4a73d5a8d9a@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4742;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=EL9AoqT1QUN4V8aoc63eNpLItB4X9iXUU6zITHtTVek=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7aKxtH21M/mP+Su8Lw/aKN46s7uBL75l4Mlj3Kv5T0o8
 Za3g3FHRykLgxgXg6yYIkv/XMsT7y4fPfN1j3oKzBxWJpAhDFycAjCR3laG/06MBmLuB7ONE8SX
 t7yU8Xl970r0oTtb254E5vB5reS2y2VkeHjDYFdtuU1A/EL1U2a3+N6XBiwwCdjPXlAql/hyx61
 37AA=
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Currently, the Amlogic video PLL divider driver only provides read-only
clock operations (`meson_vid_pll_div_ro_ops`).

Add a `preset` parameter to `struct meson_vid_pll_div_data` and implement
`determine_rate()` and `set_rate()` callbacks to allow changing the
divider ratio at runtime. Export the new `meson_vid_pll_div_ops`
under the `CLK_MESON` namespace.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/vid-pll-div.c | 97 ++++++++++++++++++++++++++++++++++++++++-
 drivers/clk/meson/vid-pll-div.h |  2 +
 2 files changed, 98 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/meson/vid-pll-div.c b/drivers/clk/meson/vid-pll-div.c
index 2a3cdbe6d86a..0a5aad8b2f8d 100644
--- a/drivers/clk/meson/vid-pll-div.c
+++ b/drivers/clk/meson/vid-pll-div.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/clk-provider.h>
+#include <linux/delay.h>
 #include <linux/module.h>
 
 #include "clk-regmap.h"
@@ -72,6 +73,13 @@ static const struct vid_pll_div *_get_table_val(unsigned int shift_val,
 	return NULL;
 }
 
+static unsigned long vid_pll_div_calc_rate(unsigned long parent_rate,
+					   const struct vid_pll_div *div)
+{
+	return DIV_ROUND_UP_ULL((u64)parent_rate * div->multiplier,
+				div->divider);
+}
+
 static unsigned long meson_vid_pll_div_recalc_rate(struct clk_hw *hw,
 						   unsigned long parent_rate)
 {
@@ -86,9 +94,96 @@ static unsigned long meson_vid_pll_div_recalc_rate(struct clk_hw *hw,
 		return 0;
 	}
 
-	return DIV_ROUND_UP_ULL(parent_rate * div->multiplier, div->divider);
+	return vid_pll_div_calc_rate(parent_rate, div);
+}
+
+static int meson_vid_pll_div_determine_rate(struct clk_hw *hw,
+					    struct clk_rate_request *req)
+{
+	const struct vid_pll_div *div, *best = NULL;
+	unsigned long best_rate = 0, rate;
+	unsigned long best_diff = ULONG_MAX, diff;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(vid_pll_div_table); i++) {
+		div = &vid_pll_div_table[i];
+		rate = vid_pll_div_calc_rate(req->best_parent_rate, div);
+		if (rate < req->min_rate || rate > req->max_rate)
+			continue;
+		diff = abs_diff(rate, req->rate);
+		if (!best || diff < best_diff) {
+			best_diff = diff;
+			best = div;
+			best_rate = rate;
+		}
+	}
+
+	if (!best)
+		return -EINVAL;
+
+	req->rate = best_rate;
+	return 0;
+}
+
+static const struct vid_pll_div *meson_vid_pll_div_get_div(unsigned long rate,
+							    unsigned long parent_rate)
+{
+	const struct vid_pll_div *div;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(vid_pll_div_table); i++) {
+		div = &vid_pll_div_table[i];
+
+		if (vid_pll_div_calc_rate(parent_rate, div) == rate)
+			return div;
+	}
+
+	return NULL;
 }
 
+static int meson_vid_pll_div_set_rate(struct clk_hw *hw, unsigned long rate,
+				      unsigned long parent_rate)
+{
+	struct clk_regmap *clk = to_clk_regmap(hw);
+	struct meson_vid_pll_div_data *pll_div = meson_vid_pll_div_data(clk);
+	const struct vid_pll_div *div = meson_vid_pll_div_get_div(rate, parent_rate);
+
+	if (!div)
+		return -EINVAL;
+
+	/* Clear sel, preset, val */
+	meson_parm_write(clk->map, &pll_div->sel, 0);
+	meson_parm_write(clk->map, &pll_div->val, 0);
+
+	if (MESON_PARM_APPLICABLE(&pll_div->preset)) {
+		meson_parm_write(clk->map, &pll_div->preset, 1);
+		usleep_range(10, 20);
+		meson_parm_write(clk->map, &pll_div->preset, 0);
+		usleep_range(10, 20);
+	}
+
+	/* Setup sel, then val under preset */
+	meson_parm_write(clk->map, &pll_div->sel, div->shift_sel);
+	meson_parm_write(clk->map, &pll_div->val, div->shift_val);
+
+	if (MESON_PARM_APPLICABLE(&pll_div->preset)) {
+		meson_parm_write(clk->map, &pll_div->preset, 1);
+		usleep_range(10, 20);
+		meson_parm_write(clk->map, &pll_div->preset, 0);
+		usleep_range(10, 20);
+	}
+
+	return 0;
+}
+
+const struct clk_ops meson_vid_pll_div_ops = {
+	.init		= clk_regmap_init,
+	.recalc_rate	= meson_vid_pll_div_recalc_rate,
+	.determine_rate	= meson_vid_pll_div_determine_rate,
+	.set_rate	= meson_vid_pll_div_set_rate,
+};
+EXPORT_SYMBOL_NS_GPL(meson_vid_pll_div_ops, "CLK_MESON");
+
 const struct clk_ops meson_vid_pll_div_ro_ops = {
 	.init		= clk_regmap_init,
 	.recalc_rate	= meson_vid_pll_div_recalc_rate,
diff --git a/drivers/clk/meson/vid-pll-div.h b/drivers/clk/meson/vid-pll-div.h
index c0128e33ccf9..297d05302dad 100644
--- a/drivers/clk/meson/vid-pll-div.h
+++ b/drivers/clk/meson/vid-pll-div.h
@@ -12,9 +12,11 @@
 
 struct meson_vid_pll_div_data {
 	struct parm val;
+	struct parm preset;
 	struct parm sel;
 };
 
+extern const struct clk_ops meson_vid_pll_div_ops;
 extern const struct clk_ops meson_vid_pll_div_ro_ops;
 
 #endif /* __MESON_VID_PLL_DIV_H */

-- 
2.56.1


