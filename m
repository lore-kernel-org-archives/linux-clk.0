Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.158.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673464;
	b=2krX6Kmv+aOD/pR3zjcEmk7Nx9D++1361F7R8TaGrfggViWIGDUPMDiO4gZMYqFggSf2
	 0Llq2b5n+JeHbpV8kYSvHJrlmHVaNIzT8ReKLPIzp4lpjMeR/eX9u03iI3gYcIDD5/YSQ
	 ROUZHQ8xBg2yU8EYaMdx3OGJdJx9zLTS8DgE5Sz0qZq15FnhI9b9Vev05qEiJLHcsJB/J
	 xAmtDjlTScyZxI+HA1LkHRj8vXmeCdjTQpkY12VdH7a2IKyBr/uDIiGkxLgcZYjT+9yg4
	 nvsgSD3AZRG/Evcb56V8KdP+Qvo4PtHtedTm0FEyojTNwWzmdjdSVYZJlnY5R0i7Oig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673464;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=h0Zrt8GiSDEg9OBCOPMRX0PkAnOCJud9InjgZRxQM8A=;
	b=lQbKQ9RckTMGnOkHiZfwLyfTUiwTfr03HmFYR/yTvUkGZdptYwk356NxzX1zltcoZjQv
	 wUZHlLcuzA2chhG+32Vz0iwPKYRoiqUw7KGfFg95YaV/2euUSgJSGT8HaNipVVxhAvxV+
	 llguYlH0qBCC7vBNxo2GN2IhjRwlVbjfB3RTefFBqEgF+Gukl20Js3ZF5HLumOSkwpje7
	 aAnikNrGSwaQIkwbmrB9qFjd7QnMzm7ePYe4bXCQt9QM6aFLwjGkuPFdMIVMrFoB9O3qI
	 +wvh2FEJfcyUzQCz+7/NK7H5zB+zQGBdXfoxATWXfqwTU9M1ZjJnZa2/TzQWmpSQR9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=benettiengineering.com;
	spf=pass smtp.mailfrom=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=SNqJhdDT;
	arc=none smtp.remote-ip=62.149.158.217
Received: from smtpcmd01-g.aruba.it (smtpcmd01-g.aruba.it [62.149.158.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1D3606A684
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 23:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A1D3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=SNqJhdDT
Received: from localhost.localdomain ([87.2.175.133])
	by Aruba SMTP with ESMTPSA
	id j389xsGhfLOpzj38AxLoTi; Thu, 31 Dec 2026 00:30:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798673454; bh=YtGBRzYvu9eScBn2+m08mtoMOBHmPu69nd8AWx6Na1M=;
	h=From:To:Subject:Date:MIME-Version;
	b=SNqJhdDTO7FqjtyLLXt0eaFJD2q29Od+t0bYNJ3H/ROVZZuvaASN5QNQIIJL+cj8S
	 k92ylGj4ODbSIOgDNX32tFXyWtY+jaM0aq80LfE4WD9/yMWx6iry+nKp1tDGNlgpxb
	 iyp1MCgoKx1TrPTN+pt3a/EjEGTL/YOasbo1CdeYmi2TSXui7DuRMb92KUqp6X/XZF
	 7RiBPuSuWVq99MbRy/+khOYjYPuEcsgC2fqMcSCWIP/YqLa4Rf4co7qZYchrBdUZTW
	 fbYBjYizROpLIabP0ITn+Ce2V65Yc/+CYIghCgeo575PMth522zdeZPvxlnymNRifI
	 HSks/Bi1aSx1w==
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
Subject: [PATCH 1/2] clk: rockchip: allow to limit the input rate of fractional dividers
Date: Thu, 31 Dec 2026 00:30:51 +0100
Message-ID: <20261230233053.3819208-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230233053.3819208-1-giulio.benetti@benettiengineering.com>
References: <20261230233053.3819208-1-giulio.benetti@benettiengineering.com>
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
X-CMAE-Envelope: MS4xfJgDBb0lD+xnBXnGoLmUNMTBxcQ6b6OpsH+kElnbHdSL+wJHMpFSOElwRaz+SAesXIeG9KhJEjZ2oJpWSJPhj/D2OXwQ338WVE8gANGMxgKCn0ltne8Z
 ZGMJa0KBGEuaHfEF+Uv/0diuspkBzDHyZuuvYAOtkBznwQ5mHgV70ApeTXvKqh94uUimTVgyeCCX70M2kRuQhh0iv2KusiVFTinMICnfFZ33ROLTXhD7Iz+l
 4nu1pNCpI83o5ogmbUGpEQ1Kz9ONnJ1o5JHpD+Qw7UDqJ5wW6ojft3c189J1JWMBEnqizovEUE6o79YZHDz8t7wekUpULQHihx4wBYY5VD2hbBWXYBk9kp8J
 Jgd6XeANG0mWL5x1yFtTd30ILmzXrmjERaxLk29H1Arbc+n2Aq//18SYk9RzDpvV8AjK0DrX1lGzyR8RvYSDd4dUp9aN2yz9YL1PIEdXf6pXPtmxbdHfLnMD
 7PsFQHSGhT5t4cqKT4DBtcBG9jQ2AZXy4MCev1/ois+ABE4EniwFyma8NP+InZDI59Bv/LzKLY+xJAMRXVzFUHmTrspkvouMX5+mN+oLsD7gDY6icteqb/AG
 DcDrYvVm5iipvIWvvq6pFL646mmQtzyxechQ01iepBwkp99tcZBpPMImaYmy05UsLJLlXu1PRMEuWfcc6F86lDrn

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
index 8160e07ed102..c51c9f62c9e2 100644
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
@@ -204,7 +220,7 @@ static struct clk *rockchip_clk_register_frac_branch(
 		void __iomem *base, int muxdiv_offset, u8 div_flags,
 		int gate_offset, u8 gate_shift, u8 gate_flags,
 		unsigned long flags, struct rockchip_clk_branch *child,
-		spinlock_t *lock)
+		unsigned long max_prate, spinlock_t *lock)
 {
 	struct clk_hw *hw;
 	struct rockchip_clk_frac *frac;
@@ -243,6 +259,7 @@ static struct clk *rockchip_clk_register_frac_branch(
 	div->nwidth = 16;
 	div->lock = lock;
 	div->approximation = rockchip_fractional_approximation;
+	frac->max_prate = max_prate;
 	div_ops = &clk_fractional_divider_ops;
 
 	hw = clk_hw_register_composite(NULL, name, parent_names, num_parents,
@@ -587,7 +604,7 @@ void rockchip_clk_register_branches(struct rockchip_clk_provider *ctx,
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

