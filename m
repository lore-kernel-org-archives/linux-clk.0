Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634399;
	b=UGJOfQz5FQ6DGcFpok9hUPh8Q7yPBevvn8Lwwv+yU1Me+iLAk9Jiat0ajNTE9fUPZOhl
	 vM6aFcV1bsxyhx8uNN78degwYCX3AhMcGFUCAq7dgjAOiN16Pw9N48dMjYD2Bu40cTgoi
	 gj7H0VU69oxzzoMMnoZlunJ8z6uDZHz52VeRr5mc8fyEbJgFajtw792PmLFelrldz4C4Q
	 WVC1ixAmIMQ6M4iNYl1D6XmaSOtJ4qcOWHm+UFx0NyHf4rzhP6nr20305WClB9+aA7LKC
	 nPKrQeCms8huSoPGmuZOD9ZQmIyQoSZz6Bc8njV6dy8f6Pm10efaIBCuiVMincmt/xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634399;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VDe8YtXOcWS1fx0KmEd74vXkecwCMzo9Fwf5xCuUuPg=;
	b=vueCX9zxIVmSo1Kp9ZMfmPDMPWHipIe39jvMc7rpl/EuAPa+1uQg7QLs8GYvRLAg8mc4
	 95+rS6l7JmDGynmGwohEpMwnXmv2lbb+NpASkrjTQgAP2JZYB7Ks34JmKVnXfHPFgIcg7
	 b3Is9Pvu5lTXEBDEHvhLk8rSFzPsrKxaW3a51HSJR8R/iW3G030gikjAww92I+scOlkz8
	 I2u6V48wLDNZUB7lD/RAdkduyDYTF1uNR5gXpxPs3Wdd64rQo7EcT5IYwiboubdmzIuzw
	 STE09dKnO9Hw5n8NxdOELch/D3BKuZYJCXmpUHYcw703zYV20M/D7rFluicgv3J0tPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f1I2+cqJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838AB606A31F;
	Wed, 30 Dec 2026 12:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f1I2+cqJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AFC61F000D9;
	Wed, 30 Dec 2026 12:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634398;
	bh=VDe8YtXOcWS1fx0KmEd74vXkecwCMzo9Fwf5xCuUuPg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f1I2+cqJMB886zTQASWVIvnuk+Q1ut/qnQzZlTjQCcJkUPDPLdyWZ2kCwZF3ZxbxQ
	 WVUai2rWMiQYYV/kyoFZTIgk2e0oaJygUS4suCHSpZL7Ga4T+0EZA6Y343+hTr5L4E
	 HG7zsEWyUjUrQt+LcuoAOwZOLWO9owTXF7P+8+ung9pZ956+5tpCzAN7XpouJtDhv6
	 HA8RCzrst2gVLuEUrYLkFxCwC3GPw9mNNps88t7EZBOC9egLfCqGREgRe/Fu1D3PAd
	 +ckElZ/psss7vBI5KfbCOZOPP1nHb+4vMr6H3WG0JW4cIgxP9Qh7+vS3atMV4h0MkW
	 6ZBnTMh0zpiUA==
Message-ID: <sashiko-outbox-292805@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v5 15/16] clk: meson: t7: Model the PLL pre-divider
 as a divider clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261230-meson_refactor_n-v5-15-d2400c9284d9@amlogic.com>
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
 <20261230-meson_refactor_n-v5-15-d2400c9284d9@amlogic.com>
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
Date: Wed, 30 Dec 2026 12:39:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] clk: meson: t7: single-entry prediv table breaks recalc_rate
  for n > 1
- [Medium] clk: meson: t7: clk_change_rate() writes prediv while PLL is
  enabled
- [Medium] clk: meson: t7: CLK_GET_RATE_NOCACHE on pcie_prediv leaves
  stale 0 Hz
--

commit 8d3236b52b3429b88b1d914895d061d48db9c12c
Author: Jian Hu <jian.hu@amlogic.com>

clk: meson: t7: Model the PLL pre-divider as a divider clock

This commit moves the pre-divider of the T7 GP0, GP1, HiFi, PCIe, HDMI,
and MCLK PLLs out of the PLL n parameter into standalone regmap divider
clocks and parents each PLL DCO to its pre-divider.

> diff --git a/drivers/clk/meson/t7-pll.c b/drivers/clk/meson/t7-pll.c
> index 0a622f45fa368..ca170a4e77b83 100644
> --- a/drivers/clk/meson/t7-pll.c
> +++ b/drivers/clk/meson/t7-pll.c
> @@ -71,6 +71,30 @@
>  #define MCLK_PLL_CNTL4		0x10
>  #define MCLK_PLL_STS		0x14
> =20
> +/* Force the pre-divider at 1 to minimize PLL jitter */
> +static const struct clk_div_table t7_pll_prediv_div_table[] =3D {
> +	{ .val =3D 1, .div =3D 1 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap t7_gp0_prediv =3D {
> +	.data =3D &(struct clk_regmap_div_data){
> +		.offset =3D GP0PLL_CTRL0,
> +		.shift	=3D 10,
> +		.width	=3D 5,
> +		.table	=3D t7_pll_prediv_div_table,
> +		.flags =3D CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init =3D &(struct clk_init_data) {
> +		.name =3D "gp0_prediv",
> +		.ops =3D &clk_regmap_divider_ops,
> +		.parent_data =3D &(const struct clk_parent_data) {
> +			.fw_name =3D "in0",
> +		},
> +		.num_parents =3D 1,
> +	},
> +};

[Severity: Medium]
Does this single-entry t7_pll_prediv_div_table break rate recalculation
when hardware has a pre-divider greater than 1?

With CLK_DIVIDER_INVALID_ZERO and only { .val =3D 1, .div =3D 1 } in the
table, divider_recalc_rate() gets 0 from _get_table_div() for any
hardware value in 2..31.  If the bootloader leaves any of the six T7 PLLs
with n > 1, the pre-divider, DCO, and child clocks will all report 0 Hz.

Restricting the table to n =3D 1 also stops non-fractional range PLLs (such
as t7_hdmi_pll_dco, t7_gp1_pll_dco, and t7_mclk_pll_dco) from synthesizing
intermediate rates with n > 1 as meson_clk_get_pll_range_index() used to,
which is a behavioral change not mentioned in the commit message.

[ ... ]

> @@ -119,10 +138,11 @@ static struct clk_regmap t7_gp0_pll_dco =3D {
>  	.hw.init =3D &(struct clk_init_data){
>  		.name =3D "gp0_pll_dco",
>  		.ops =3D &meson_clk_pll_ops,
> -		.parent_data =3D &(const struct clk_parent_data) {
> -			.fw_name =3D "in0",
> +		.parent_hws =3D (const struct clk_hw *[]) {
> +			&t7_gp0_prediv.hw
>  		},
>  		.num_parents =3D 1,
> +		.flags =3D CLK_SET_RATE_PARENT,
>  	},
>  };

[Severity: Medium]
Can setting CLK_SET_RATE_PARENT on t7_gp0_pll_dco (and the gp1, hifi,
hdmi, and mclk DCOs) write the pre-divider while the PLL is still enabled?

Previously meson_clk_pll_set_rate() called meson_clk_pll_disable() before
updating n and m together.  Now, if a PLL is enabled with prediv !=3D 1,
clk_change_rate() updates the parent pre-divider first while the PLL is
still running, which can drive the DCO out of range and glitch consumers.

Also, because the pre-divider and DCO cached 0 Hz before that rate change,
a lock-failure rollback in meson_clk_pll_set_rate() passes old_rate =3D 0
and fails with -EINVAL.

[ ... ]

> @@ -292,6 +340,32 @@ static struct clk_regmap t7_hifi_pll =3D {
>  	},
>  };
> =20
> +static struct clk_regmap t7_pcie_prediv =3D {
> +	.data =3D &(struct clk_regmap_div_data){
> +		.offset =3D PCIEPLL_CTRL0,
> +		.shift	=3D 10,
> +		.width	=3D 5,
> +		.table	=3D t7_pll_prediv_div_table,
> +		.flags	=3D CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init =3D &(struct clk_init_data) {
> +		.name =3D "pcie_prediv",
> +		.ops =3D &clk_regmap_divider_ops,
> +		.parent_data =3D &(const struct clk_parent_data) {
> +			.fw_name =3D "in0",
> +		},
> +		.num_parents =3D 1,
> +		/*
> +		 * The PCIe prediv register reads zero on power-on.
> +		 * CLK_DIVIDER_INVALID_ZERO makes the first rate return 0 Hz,
> +		 * which gets cached by CCF. The PCIe PLL enable callback
> +		 * later writes a valid non-zero divider value. Use
> +		 * CLK_GET_RATE_NOCACHE to avoid stale cached rate.
> +		 */
> +		.flags =3D CLK_GET_RATE_NOCACHE,
> +	},
> +};

[Severity: Medium]
As reported by Jerome Brunet on RFC v3 [1], does CLK_GET_RATE_NOCACHE on
t7_pcie_prediv actually avoid stale 0 Hz rates on the PCIe PLL clocks?

t7_pcie_pll_dco uses meson_clk_pcie_pll_ops, which defers writing
t7_pcie_pll_init_regs until meson_clk_pcie_pll_enable(), so at
registration t7_pcie_prediv and its descendants cache 0 Hz.

clk_core_get_rate_recalc() only checks CLK_GET_RATE_NOCACHE on the queried
clock itself, and __clk_recalc_rates() reads the cached core->parent->rate
without recalculating ancestors.

After enabling t7_pcie_pll, calling clk_get_rate() on t7_pcie_pll (or its
intermediate clocks) still returns 0 Hz unless clk_get_rate() was called
on t7_pcie_prediv first.

[1] https://lore.kernel.org/r/179631186464.3767986.12375491563355304515.b4-=
review@b4

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-meson_refa=
ctor_n-v5-0-d2400c9284d9@amlogic.com?part=3D15
