Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021769;
	b=x/5l3bBstneCjGZJPlFOIwl25dp6jFNfFM8bnUULlmq8R+30yJZ3brO33mQ4rcm/0DF1
	 tUmaAFBuHWps4aRh5ooA1YqKp/WVAYllJzEuSIBSmHk/nr0sZf0B6gTrLoJR+bmXAMwXU
	 qduVooZvdLxA0T47oiBmnxwSjSJFP9SN8CJiqFDgI+2kyRnlZ7Tr5Jy538TAURahu5qw7
	 iBFbycNvmLuXtMsH1a7S7roC6BR6ff35MybuFZMJrcEyqLUIUhEAcDL3chsMrjD4BADnz
	 jR0GCR4pMILE8sIMSFx/f4zOAVlxfGAphchEvU0tzB6YnF1z0U0lSCY3wkF2W34NPQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021769;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fsVPJDM40qQ1y+XfNrEcjXDk19Nn0zR6DN5BHHiYvfc=;
	b=4TlHev9WJx+XQ0ajHxopiFPjpWW+whFJIFkCitNtBkkieA1M/7KDrofmbxvSgB+ZtTZB
	 NO1N2V5aVQn+O6Sa/wkltmlPwvJZkUgUs/mf8ltBI65iy+cjS4DbTVpyTrw4OEIkRf9ep
	 yGa6KmIJ4pHkoWxlgMr/5Qfw7UDikDCufEOAzNzthQN30q4Ot2GkvCe6ooCyYxjKC576U
	 gYFI5WouscjCfMKv08sS7xp0kSjzOVS4qEYsD4Fe6jfz16mJW9e/6hXmNFKtgEj1XvBjT
	 zao3K7hFtRd9MPTJsrhEpmaaJVICZm/+Smplmi1YDVttEsrh1pKbUdoYneRlGTYb9TQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iq/C1maM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14DF606A32D
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 20:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iq/C1maM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021768;
	b=J8r0795iV01olsnX7Pdv4tHwebFijCWJWcgF8uytTyEDuCK8qjQU1CKRytjK3pDUQlmz
	 jN7iGzy3oAbJqzAa8PjOssIPeiG/0jcCpdzflSnojJIiusbmJn6murwMs2od0UTkUP1J6
	 WWBguLFvQJXBLB1Yy0ghSyPf3RBY9tRmPZUWRJNYusdDrJJjmesgzj07mEui2fJPEz+fM
	 FVuCYYasZc52vlZkLpyBB8bzeAWX6kHtmtdUohV3rRTRTaxJA1ljq/3rm4lzRu+/azGgl
	 U0ZNOV2th0/bUppBS8AegZMCBYYN7WZoIRMzvfEzchk9O4uSDRo52GPmdwblZgT6soQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021768;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fsVPJDM40qQ1y+XfNrEcjXDk19Nn0zR6DN5BHHiYvfc=;
	b=pIeqDD1lRLMEsmKGBrrfmqSTYM+nbGC5zZex206Filwv09/rJuaTPzSV2T16ES97wOLm
	 YqQwz3TJYoRiClpCMqYvMTbal2aWBzLLRGTaHnMe4VY5oeBxEyYE1ffuYigfg8JS1fv9Q
	 zx+KkkqPTVgVPufKqVIJwqIu+ItNOQsyufLx25oZ6GE22/WbMq4a+5pVBmXXm0A/tXAa5
	 mmnvStzRbStHPWnHvMCmEKo7gNwU7Nqa/As40UFm0//+q+OGzSG3nlkBpXZRjfVzvLrxh
	 2EZRahsdNn6jweXMHr3LWr6vvNWpOsDg9vBRU428pTzhwVuU3/0eFff/sxyA2FC1Rxw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 35CF71F01566;
	Fri, 11 Dec 2026 20:42:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021768;
	bh=fsVPJDM40qQ1y+XfNrEcjXDk19Nn0zR6DN5BHHiYvfc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iq/C1maMIQ7+LkKRn55ioMVC4Y8W9HCvxzyiXwmpnlSh5j/goThvzKFfoNIFDc5SP
	 VK/qMjqGJ5hhC8dCO20He3nIc6ba4vo8qXrU73H4fRRwgUm3IOYtt1HXvm5BzR1n1u
	 zLGKxHZTpZtAq0355HbP5Cr85RH5nQsWF8qi1SW1QVYQTetNfdnsxt9LTked8Ztw3Q
	 UdRb9PqoweOc3TjMBcdbuLuci4L0eEAR1jIBx3jcvrkDStSlN362TxD4izp4feOtZy
	 qr+A3OFqc++Mz1gNs3md1fTa+gmcL9+ACWHKghzzh71avDEu/8hc9u7cu92QPrrGVD
	 JiDb7NxAURMow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AF95152A82;
	Fri, 11 Dec 2026 20:42:47 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Fri, 11 Dec 2026 21:41:46 +0100
Subject: [PATCH RFC/RFT 03/11] clk: meson: vid-pll-div: add set_rate and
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
Message-Id: <20261211-aml_pll_clock-v1-3-2c8087f6b0f1@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3952;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=ObCCiiq62o/VcTfGGpRCuMSdYDa3oSFaToa/XmSvNF0=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7ZMgnX0LNMrtlfXvpt8c9kDy5ddbz4cWTu1puDYgr3Oi
 X8+MLDkd5SyMIhxMciKKbL0z7U88e7y0TNf96inwMxhZQIZwsDFKQATKZzD8L+qz36j7Nnp9x8u
 nvvObO67ma3ezTlmnHu8KufqK6w/pdLCyLDL6fValsjbMQvnGPJ5JVsFzOrY+TLB8P/0f+G+t+c
 mfOcDAA==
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
 drivers/clk/meson/vid-pll-div.c | 79 +++++++++++++++++++++++++++++++++++++++++
 drivers/clk/meson/vid-pll-div.h |  2 ++
 2 files changed, 81 insertions(+)

diff --git a/drivers/clk/meson/vid-pll-div.c b/drivers/clk/meson/vid-pll-div.c
index 2a3cdbe6d86a..0cf1657dd093 100644
--- a/drivers/clk/meson/vid-pll-div.c
+++ b/drivers/clk/meson/vid-pll-div.c
@@ -89,6 +89,85 @@ static unsigned long meson_vid_pll_div_recalc_rate(struct clk_hw *hw,
 	return DIV_ROUND_UP_ULL(parent_rate * div->multiplier, div->divider);
 }
 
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
+		rate = DIV_ROUND_CLOSEST_ULL((u64)req->best_parent_rate *
+					     div->multiplier, div->divider);
+		diff = abs_diff(rate, req->rate);
+		if (diff < best_diff) {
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
+		if (DIV_ROUND_CLOSEST_ULL((u64)parent_rate * div->multiplier,
+					  div->divider) == rate)
+			return div;
+	}
+
+	return NULL;
+}
+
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
+	if (MESON_PARM_APPLICABLE(&pll_div->preset))
+		meson_parm_write(clk->map, &pll_div->preset, 0);
+	meson_parm_write(clk->map, &pll_div->val, 0);
+
+	/* Setup sel, then val under preset */
+	meson_parm_write(clk->map, &pll_div->sel, div->shift_sel);
+	if (MESON_PARM_APPLICABLE(&pll_div->preset))
+		meson_parm_write(clk->map, &pll_div->preset, 1);
+	meson_parm_write(clk->map, &pll_div->val, div->shift_val);
+	if (MESON_PARM_APPLICABLE(&pll_div->preset))
+		meson_parm_write(clk->map, &pll_div->preset, 0);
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


