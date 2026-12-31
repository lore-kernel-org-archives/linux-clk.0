Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710469;
	b=y4B9DjCVszoL+eGsOOlMcfeGs5wxLskZf7ZuCye1zdLslH5kZdnlYdFPjFv76M7G0/Gn
	 6uoWQIALs1vpenomqaj1IqsUc4Vwv61ve6uZ3o5OnHJ/87/JnP1yrV+e/z8adhQbx3FdK
	 oB5ln+gG00ZcaGrB/PZhlVLkBq+A++QXWkUnGlHtcGt/UL9Xa88v3xzdK9qQrz+is2hjC
	 fyXwBfADcc8DJhqYFPu0P7ytFsGYI7hF0G1RseT7uOXlXZ5zxjFjPxdvF8MHGpbq/Xb3W
	 QfDTs1fZ1twJ+nrvz+z0sPnD2LpYA12kjTcmQlQ8cfuZ4xXBn1+yvRxuqsIdORwLogw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710469;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=/MvCq713zEF+2EXpHXLWCdzQI1XtQhmOQxvaJRJfVDI=;
	b=kPIUPbWX5yWfaDYabC305/hNVyJs3+w+ZFKl6z+7Nw/a2brdDfQROiwKtp13JHikBBms
	 5MMwAuQR3Am9TYb//ts6U2xv6C8jZ7WH8DO2ZglpFlrkQNEWTlQx6EUoFZqrrRBg7ejfX
	 23dW8xUfInBLGSMog5zu/kArXz63rsrm3pXoXlNqibpJRalWqmQgpuQREiBD2Ln/5CiaU
	 aK8RMNPfmgZs1gP1OwYhEbd1vz0llU6cOOg+o2nmnT7D3pLlaLYWfQQewDrGpzxG5kazJ
	 HqQMxWIXLtuEd6ls2aQE/e/3DAfHke8yPd5JEowhWOdAMBNztFehGsoUgPsWOF620uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=benettiengineering.com;
	spf=pass smtp.mailfrom=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=MbLJU4Gd;
	arc=none smtp.remote-ip=62.149.156.147
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E315606A31F
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 09:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E315606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=MbLJU4Gd
Received: from localhost.localdomain ([87.2.175.133])
	by Aruba SMTP with ESMTPSA
	id jCl0xwck0ct6mjCl1xe4rg; Thu, 31 Dec 2026 10:47:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798710459; bh=8v2lebMQlsyy0oXYQfgkKdduPntTNny0DeN9ZUcnGlo=;
	h=From:To:Subject:Date:MIME-Version;
	b=MbLJU4GdxuyBZceYUbCq9URHECIluGNF5BQEMuCWtuGNef3+W3Dn8okdTaszkv2Tw
	 ndoeNJQUbOpLk53ZceXnlfXXAP8HNCC9yVloCD8skTGQo9pN6sSuR+HOtjAXet4DED
	 lSYgDPSWv71EgbWfiF3z/6cSuNogtgSPtmLhYJbR7q3BnuYfdGi3eEFD/9wFMT8SMw
	 6ZnVZJurBllhkO1wlKI8Ar8V4fOtrlLM/I5VLaapMRFa5U8IE7L7CVFfchVgHW1lZA
	 Q3w8Zz29UoaM5xPm91SpTnge9Fz7nEZ8VM0nFQXe/1ZXq+P/Tun8mlazCX5dRo1VnD
	 VIKS36wCR+KJA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Elaine Zhang <zhangqing@rock-chips.com>,
	Finley Xiao <finley.xiao@rock-chips.com>,
	Jagan Teki <jagan@amarulasolutions.com>,
	linux-clk@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Giulio Benetti <giulio.benetti@benettiengineering.com>
Subject: [PATCH v2 2/3] clk: rockchip: allow to limit the input rate of fractional dividers
Date: Thu, 31 Dec 2026 10:47:36 +0100
Message-ID: <20261231094737.1916649-3-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231094737.1916649-1-giulio.benetti@benettiengineering.com>
References: <20261231094737.1916649-1-giulio.benetti@benettiengineering.com>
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
X-CMAE-Envelope: MS4xfNK0+0r5KSKxARbeNDhlSw2EKir5QOo8rFFRw6P+wCV2QmvOgrLuNgaTdv0nhb/R7cYxS5pO5IiMwfqcyb+770Ar67wvFLc+8q3LSIfhkR4M1etp/Nu+
 ccsAN5WBzsukCxTsIuHOu8r90gIFcuA9m3Io/9xPwS4nFfOQ1j6vFK4F6mj9AHBguuOtz0r9Z1p4jHIVIMQ2C4Uy8RyTKURTGZqNE9enWbjOlMJ4adXn1Neo
 pFVG8tasw4ZwJPrKXjgJncyrq3/OXSqhhh92HDuyoIEqwKH8A2XDfSpI2HPFX6/9FDE3S7qcfK9liy+GA8Yl/D1Kzpj6KmjvZuWnBA7Pt5xtGCAgAuGnR9Tt
 h++V7BsOwlg3vPs9JpZOZfBs1Q8lH6cvJXea3pmOeVpmUHFyTd9wDujUjsjMGNJarUC9HIjsGFwa9HPVViD4VSUJI8a+qlqssHseOCoi101um5lf8CVdi1p9
 jNPYDtbxObmTaH4Kf7c6/+x+0n1hinpGXGX3PlemaAbUOaRkVsS8iuC0bs92pauv6H6tfYxqyjIdEfqRxYihXGgZavG+PC8XI1xbQ29UyBduW2aImJqPe8S1
 FzjBGd7hKjTx0NyLWlBCsV2h6RK49EAfSjRylpmElhXYyOckxfCbIlfQKr3g4O91HEXi6WUwsEqdNRFpWTOLAnYe

From: Finley Xiao <finley.xiao@rock-chips.com>

The fractional dividers of some Rockchip SoCs only work up to a maximum
input rate, lower than the rate of the PLLs that feed them. The driver does
not know about it and always asks for the full PLL rate when it needs more
precision.

Add COMPOSITE_FRACMUX_LIMIT(), which takes that maximum rate. When the PLL
is faster, let the integer divider in front of the fractional one bring the
rate below the limit. Nothing changes for the clocks without a limit.

Link: https://lore.kernel.org/r/20201014022812.6733-2-zhangqing@rock-chips.com
Link: https://lore.kernel.org/r/20201028114259.219698-1-jagan@amarulasolutions.com
Signed-off-by: Finley Xiao <finley.xiao@rock-chips.com>
Signed-off-by: Elaine Zhang <zhangqing@rock-chips.com>
Signed-off-by: Jagan Teki <jagan@amarulasolutions.com>
[Giulio: rebase, keep the limit inside the Rockchip driver, don't refuse
 rates above 1/20 of the input rate, reword the commit log]
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 drivers/clk/rockchip/clk.c | 25 +++++++++++++++++++++----
 drivers/clk/rockchip/clk.h | 21 +++++++++++++++++++++
 2 files changed, 42 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/rockchip/clk.c b/drivers/clk/rockchip/clk.c
index bb148737b5ae..9783d780d8e2 100644
--- a/drivers/clk/rockchip/clk.c
+++ b/drivers/clk/rockchip/clk.c
@@ -134,11 +134,16 @@ struct rockchip_clk_frac {
 
 	bool					rate_change_remuxed;
 	int					rate_change_idx;
+
+	unsigned long				max_prate;
 };
 
 #define to_rockchip_clk_frac_nb(nb) \
 			container_of(nb, struct rockchip_clk_frac, clk_nb)
 
+#define to_rockchip_clk_frac_div(_div) \
+			container_of(_div, struct rockchip_clk_frac, div)
+
 static int rockchip_clk_frac_notifier_cb(struct notifier_block *nb,
 					 unsigned long event, void *data)
 {
@@ -177,20 +182,31 @@ static int rockchip_clk_frac_notifier_cb(struct notifier_block *nb,
 /*
  * fractional divider must set that denominator is 20 times larger than
  * numerator to generate precise clock frequency.
+ *
+ * Some fractional dividers do not work above a maximum input rate. In that
+ * case let the integer divider in front of them bring the rate below it.
  */
 static void rockchip_fractional_approximation(struct clk_hw *hw,
 		unsigned long rate, unsigned long *parent_rate,
 		unsigned long *m, unsigned long *n)
 {
 	struct clk_fractional_divider *fd = to_clk_fd(hw);
-	unsigned long p_rate, p_parent_rate;
+	struct rockchip_clk_frac *frac = to_rockchip_clk_frac_div(fd);
+	unsigned long max_prate = frac->max_prate;
+	unsigned long p_rate, p_parent_rate, div;
 	struct clk_hw *p_parent;
 
 	p_rate = clk_hw_get_rate(clk_hw_get_parent(hw));
-	if ((rate * 20 > p_rate) && (p_rate % rate != 0)) {
+	if (((rate * 20 > p_rate) && (p_rate % rate != 0)) ||
+	    (max_prate && p_rate > max_prate)) {
 		p_parent = clk_hw_get_parent(clk_hw_get_parent(hw));
 		p_parent_rate = clk_hw_get_rate(p_parent);
 		*parent_rate = p_parent_rate;
+
+		if (max_prate && p_parent_rate > max_prate) {
+			div = DIV_ROUND_UP(p_parent_rate, max_prate);
+			*parent_rate = DIV_ROUND_UP(p_parent_rate, div);
+		}
 	}
 
 	fd->flags |= CLK_FRAC_DIVIDER_POWER_OF_TWO_PS;
@@ -208,7 +224,7 @@ static struct clk *rockchip_clk_register_frac_branch(
 		void __iomem *base, int muxdiv_offset, u8 div_flags,
 		int gate_offset, u8 gate_shift, u8 gate_flags,
 		unsigned long flags, struct rockchip_clk_branch *child,
-		spinlock_t *lock)
+		unsigned long max_prate, spinlock_t *lock)
 {
 	struct clk_hw *hw;
 	struct rockchip_clk_frac *frac;
@@ -247,6 +263,7 @@ static struct clk *rockchip_clk_register_frac_branch(
 	div->nwidth = 16;
 	div->lock = lock;
 	div->approximation = rockchip_fractional_approximation;
+	frac->max_prate = max_prate;
 	div_ops = &clk_fractional_divider_ops;
 
 	hw = clk_hw_register_composite(NULL, name, parent_names, num_parents,
@@ -591,7 +608,7 @@ void rockchip_clk_register_branches(struct rockchip_clk_provider *ctx,
 				list->div_flags,
 				list->gate_offset, list->gate_shift,
 				list->gate_flags, flags, list->child,
-				&ctx->lock);
+				list->max_prate, &ctx->lock);
 			break;
 		case branch_fraction_divider_v2:
 			clk = rockchip_clk_register_frac_v2(NULL, list->name,
diff --git a/drivers/clk/rockchip/clk.h b/drivers/clk/rockchip/clk.h
index f086065f3fea..5d3e89b2282e 100644
--- a/drivers/clk/rockchip/clk.h
+++ b/drivers/clk/rockchip/clk.h
@@ -883,6 +883,7 @@ struct rockchip_clk_branch {
 	unsigned int			linked_clk_id;
 	enum rockchip_grf_type		grf_type;
 	struct rockchip_clk_branch	*child;
+	unsigned long			max_prate;
 };
 
 #define COMPOSITE(_id, cname, pnames, f, mo, ms, mw, mf, ds, dw,\
@@ -1079,6 +1080,26 @@ struct rockchip_clk_branch {
 		.child		= ch,				\
 	}
 
+#define COMPOSITE_FRACMUX_LIMIT(_id, cname, pname, f, mo, df, go, gs,	\
+				gf, ch, prate)			\
+	{							\
+		.id		= _id,				\
+		.branch_type	= branch_fraction_divider,	\
+		.name		= cname,			\
+		.parent_names	= (const char *[]){ pname },	\
+		.num_parents	= 1,				\
+		.flags		= f,				\
+		.muxdiv_offset	= mo,				\
+		.div_shift	= 16,				\
+		.div_width	= 16,				\
+		.div_flags	= df,				\
+		.gate_offset	= go,				\
+		.gate_shift	= gs,				\
+		.gate_flags	= gf,				\
+		.child		= ch,				\
+		.max_prate	= prate,			\
+	}
+
 #define COMPOSITE_FRAC_V2(_id, cname, pname, f, mo, ms, mw, do, ds, dw, df) \
 	{							\
 		.id		= _id,				\
-- 
2.47.3

