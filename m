Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892276;
	b=P3w7XGMG6wG6/p1U6D0PbtDYrllEpy5od/fae+tEBHJBKS+TiPMZxUNgihn8RaAJlaQN
	 8o95NGdUoxHxXh0XlADzPYjZjtEIQDuTF6ckbpfVs5EzLUjOuCKKSAJoIhNhINjTryLBh
	 uGlA6bP+evk5iVodqvdAag1CEWOpDu2rtOJumpjAx8XQT++PKUrbTI1mZ4KsR4mrYcBCi
	 URoy+KW5bmDeWm0rlKcPxhXp7iVf6yaZJzfqm9GOQbNrc5/EErbfvJMaFE1wy+vlgZOET
	 YnfkHHkaPItYqjQKmlVaDmalyxySBoTsycJ2AT9/d/xoArYUAP+zZxp1q5+c5j1eTqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892276;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e/IKL5mFH/7Fr3HSi20MrLz7wy/ylEDdv5/2lnq1bLc=;
	b=wjusyxfkq7j3zXHgk0IdGc7eaeJ6OZzh3VudWmFue+IwYnYIY1jUD/sL88YcDKrEEzVU
	 y3v1/0TG8/WmqUg3q4KrQzap7Jb+NdmdcGvK0p9GGA5QxAfO2xMcIRIYfF/cF1eZX8v3a
	 PzPP735VB2iAphU5umw9JwkeuVUC66HIMwRFy3LkWg4lHPznhZeATx8fGU/FP7NBAW7j5
	 wAvH8S2jR+TFx6OytcxbVr7PCNCLm1lx/pn4LDBlK1bhZOv3ZTVxz4y13QZ0WvraEJRZl
	 DKsYdd2fpG81XnRyan2kOWBhEGebfN1f8/7/l5n0ZLdmPvpuAaLdQZV3L1kHYFPx1tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqoeL3Of;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163E1606A6B0;
	Thu, 10 Dec 2026 08:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqoeL3Of
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 864B61F00A10;
	Thu, 10 Dec 2026 08:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892275;
	bh=e/IKL5mFH/7Fr3HSi20MrLz7wy/ylEDdv5/2lnq1bLc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WqoeL3OfaWKAvhtk1bvWIUjpw8pjMAyCSm0YiTKn4Hx+mTIgEMwJwTjiEZzv8CunX
	 +1L0Zl7eYx6JqrralT9hs+hgIyYVWRuM4w7TeJG3dFuQe8UKj51OUJUS08LQWeR59K
	 FfvOqU7QpX/sZZQZtSRDF9N/E2Tg8VM1Qd1tUZXCMjR/Od3Af5AiTbEoHEn7BUgoKW
	 mHwtb/vJE0pRXFMI2CERRB8IkNAfBJOTxVRWiaRnqfh/KX46MjHo8oN+nUBoauQ89g
	 IXakgcf74IDI/hHvFAN4mrXCVC69M0SjgQGdnocYK95/dOC89jPnAfD5GjGf5wHUaq
	 nnZdw6BAXi26A==
Message-ID: <sashiko-outbox-260559@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] clk: mstar: add the M7642 eMMC PLL driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210082710.7-3-emfox@debian.org>
References: <20261210082710.7-1-emfox@debian.org>
 <20261210082710.7-3-emfox@debian.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 08:44:35 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] clk: mstar: MSTAR_M7642_EMMC_PLL depends on undefined
  ARCH_MSTAR symbol
- [Medium] clk: mstar: m7642_pll_recalc_rate() returns parent_rate
  instead of 0
- [Medium] clk: mstar: m7642_pll_set_rate() does not gate
  bootloader-enabled PLL
- [Medium] clk: mstar: broken reset and un-flushed MMIO writes in
  m7642_pll_set_rate()
- [Low] clk: mstar: MSTAR_M7642_EMMC_PLL is bool despite modular help
  and driver
- [Low] clk: mstar: redundant devm_kstrdup() of dev_name() in
  m7642_pll_probe()
--

commit f98bf187c3fc0bffd4128c0212339558f999d335
Author: Emfox Zhou <emfox@debian.org>

clk: mstar: add the M7642 eMMC PLL driver

This commit adds a platform clock driver for the MStar M7642 eMMC PLL,
supporting sixteen discrete table-driven rates and a gate register in
CLKGEN0.

> diff --git a/drivers/clk/mstar/Kconfig b/drivers/clk/mstar/Kconfig
> index b9bcb5e028141..de3f5d2541554 100644
> --- a/drivers/clk/mstar/Kconfig
> +++ b/drivers/clk/mstar/Kconfig
> @@ -14,3 +14,13 @@ config MSTAR_MSC313_MPLL
>  	help
>  	  Support for the MPLL PLL and dividers block present on
>  	  MStar/Sigmastar SoCs.
> +
> +config MSTAR_M7642_EMMC_PLL
> +	bool "MStar M7642 eMMC PLL driver"
> +	depends on ARCH_MSTAR || COMPILE_TEST

[Severity: High]
Does ARCH_MSTAR exist anywhere in the tree?  32-bit MStar platforms define
ARCH_MSTARV7 and arm64 MediaTek platforms define ARCH_MEDIATEK (compare
MST_IRQ in drivers/irqchip/Kconfig).  Because Kconfig evaluates undefined
symbols to n, MSTAR_M7642_EMMC_PLL cannot be selected on real M7642 arm64
builds unless COMPILE_TEST is enabled.

> +	help
> +	  Support for the eMMC PLL on the MStar M7642 SoC.  The block has no
> +	  continuous frequency control: it is programmed from a table of
> +	  enumerated settings.
> +
> +	  Say M here if you have an M7642 based board.

[Severity: Low]
Should MSTAR_M7642_EMMC_PLL be tristate instead of bool?  The help text
instructs users to say M and the driver uses module_platform_driver() and
MODULE_* macros, which contradicts a bool symbol that forbids modular build=
s.

> diff --git a/drivers/clk/mstar/clk-m7642-emmc-pll.c b/drivers/clk/mstar/c=
lk-m7642-emmc-pll.c
> new file mode 100644
> index 0000000000000..ef8634471ba84
> --- /dev/null
> +++ b/drivers/clk/mstar/clk-m7642-emmc-pll.c

[ ... ]

> +static unsigned long m7642_pll_recalc_rate(struct clk_hw *hw,
> +					   unsigned long parent_rate)
> +{
> +	struct m7642_pll *pll =3D to_m7642_pll(hw);
> +	u32 lo =3D readl(pll->base + M7642_PLL_DDFSET_LO);
> +	u32 hi =3D readl(pll->base + M7642_PLL_DDFSET_HI);
> +	u32 pdiv =3D readl(pll->base + M7642_PLL_PDIV) & M7642_PLL_PDIV_MASK;
> +	unsigned int i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(m7642_pll_table); i++) {
> +		const struct m7642_pll_setting *s =3D &m7642_pll_table[i];
> +
> +		if (s->ddfset_hi =3D=3D (hi & 0xff) && s->ddfset_lo =3D=3D (lo & 0xfff=
f) &&
> +		    s->pdiv =3D=3D pdiv)
> +			return s->rate;
> +	}
> +
> +	return parent_rate;
> +}

[Severity: Medium]
Should m7642_pll_recalc_rate() return 0 instead of parent_rate when the
registers do not match any row in m7642_pll_table?

The struct clk_ops recalc_rate contract in include/linux/clk-provider.h
requires returning 0 when the rate cannot be determined.  Returning
parent_rate reports a fabricated crystal frequency to consumers such as an
eMMC host controller computing bus dividers or timeouts, and if parent_rate
happens to match a table rate, clk_core_set_rate_nolock() will skip
reprogramming the PLL.

[ ... ]

> +	/* Reset first: a write into a running PLL does not latch. */
> +	writel(M7642_PLL_RESET_BIT, pll->base + M7642_PLL_RESET);
> +	writel(0, pll->base + M7642_PLL_RESET);
> +
> +	writel(s->ddfset_hi, pll->base + M7642_PLL_DDFSET_HI);
> +	writel(s->ddfset_lo, pll->base + M7642_PLL_DDFSET_LO);
> +
> +	writel(M7642_PLL_FBDIV_VAL, pll->base + M7642_PLL_FBDIV);
> +
> +	writel((readl(pll->base + M7642_PLL_PDIV) & ~M7642_PLL_PDIV_MASK) |
> +	       (s->pdiv & M7642_PLL_PDIV_MASK),
> +	       pll->base + M7642_PLL_PDIV);
> +
> +	/*
> +	 * Only the 20 MHz row needs the test bit; every other row clears it, so
> +	 * the bit is derived from the row rather than remembered in the table.
> +	 */
> +	if (s->rate =3D=3D 20000000)
> +		writel(readl(pll->base + M7642_PLL_TEST) | M7642_PLL_TEST_BIT,
> +		       pll->base + M7642_PLL_TEST);
> +	else
> +		writel(readl(pll->base + M7642_PLL_TEST) & ~M7642_PLL_TEST_BIT,
> +		       pll->base + M7642_PLL_TEST);
> +
> +	udelay(M7642_PLL_SETTLE_US);

[Severity: Medium]
Does m7642_pll_set_rate() deassert M7642_PLL_RESET too early and pulse it t=
oo
briefly?  Despite the comment that writes into a running PLL do not latch,
reset is cleared before programming the divider registers, and two
back-to-back posted writel() calls on arm64 can arrive nanoseconds apart
(shorter than a 12 MHz reference cycle) with no read-back or delay between
them.

In addition, M7642_PLL_RESET, M7642_PLL_DDFSET_HI (whose upper byte is mask=
ed
off in m7642_pll_recalc_rate()), and M7642_PLL_FBDIV use raw writel() inste=
ad
of read-modify-write like M7642_PLL_PDIV and M7642_PLL_TEST, which will zero
any other control bits sharing those 16-bit RIU registers.

Finally, udelay(M7642_PLL_SETTLE_US) runs immediately after a posted writel=
()
without a readl() from pll->base; on arm64 writel() does not order a
following udelay() after the write reaches the peripheral, so a read-back is
needed before starting the settle delay.

[ ... ]

> +	name =3D devm_kstrdup(dev, dev_name(dev), GFP_KERNEL);
> +	if (!name)
> +		return -ENOMEM;
> +
> +	init.name =3D name;

[Severity: Low]
Is this devm_kstrdup() allocation needed?  __clk_register() immediately
copies init->name with kstrdup_const() and clears hw->init, so passing
dev_name(dev) directly (as clk-msc313-cpupll.c and clk-msc313-mpll.c do)
avoids keeping an unused string and devres node allocated for the lifetime =
of
the device.

> +	init.ops =3D &m7642_pll_ops;
> +	/*
> +	 * The PLL must not be reprogrammed while it is driving the card: refuse
> +	 * clk_set_rate() while the clock is enabled instead of trusting caller=
s to
> +	 * disable it first.
> +	 */
> +	init.flags =3D CLK_SET_RATE_GATE;

[Severity: Medium]
Can m7642_pll_set_rate() still reset and reprogram a live PLL if the
bootloader left M7642_CKG_EMMC_PLL enabled?

CLK_SET_RATE_GATE only calls clk_core_rate_protect() in clk_core_prepare(),
and clk_core_set_rate_nolock() only checks software protect_count without
consulting ops->is_enabled().  If a rate change happens before the first
clk_prepare_enable() (for instance via DT assigned-clock-rates or an early
clk_set_rate()), m7642_pll_set_rate() will assert M7642_PLL_RESET_BIT while
the gate is still set and glitch the live eMMC clock; m7642_pll_set_rate()
should gate M7642_CKG_EMMC_PLL when m7642_pll_is_enabled() is true.

Also, because CLK_SET_RATE_GATE is tied to prepare/unprepare rather than
enable/disable, the comments stating that clk_set_rate() returns -EBUSY whi=
le
enabled and that callers perform a disable / set / enable sequence are
inaccurate: calling clk_disable() without clk_unprepare() will still fail
with -EBUSY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210082710.7-1-=
emfox@debian.org?part=3D2
