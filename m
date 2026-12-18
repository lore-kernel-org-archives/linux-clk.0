Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609196;
	b=mMlyjnpPUMIC5XmB5chsbxC4+ylaW9qwiwrPj0/erQTyTDY7/39Lv0ATw/TGgLA9ilkG
	 spIB8+gib9i2tURAgllh2Obmo/bbGsRoGmd34iQCxoTLEkTFxcFjJcTSkhAkFLq1dq/LW
	 nrtlK+yazKJgXGRWyp7vZqBk3+zagbp5EWpiefpDARsfxHWYgT+AWoGahCeWJ+W+Bszq6
	 wkvkAFzuOQfxuV3P0/cl2vizWklSMXc7OWwEAryOfa578JQFlzuX92F4JLGd/YvPmKzBJ
	 N27gi0M0L0z76SWpaLJe247KkKS+E0J7PDSWlvbCjrxdua7+CK8/JJ+M/OuBgyC1EDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609196;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H/6LqEz2CZAIjYgKbtkelMxd7Dk/F8VuMfbGGOBxsG8=;
	b=JRjJWm2dowVkpFgXdfJbHUlGNdPHNcE83XpPB1XsA9eqXMWVNYK3XJ0+VHEy1guJFe7E
	 ija9HWmm54HY3EL9L/SpwhopCZiktLM+06tw15DjRLP8stz4P44tueFMgBow5laHxUA77
	 cVjnJnG+9xrqhooNh6ea9Ovh4t6G4RW3lPhe34p01KbSkNtFEBJqWnTsmWVdhfO2GwW50
	 0bOZsIHGe8JIY7QSEXsNRY/y3N/NFKV+zSa1HC6V6g+faARZTZcIQoRCx84JcMF3XnsSN
	 pjsc3GFWZf2bwxQfYAONTx0uhIeuqmLTLKr3sCEGwHLS+K7FJZi00rCEH7iA1uagc3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0qS6mks;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D675606A333;
	Fri, 18 Dec 2026 15:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0qS6mks
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 356941F000DD;
	Fri, 18 Dec 2026 15:53:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609196;
	bh=H/6LqEz2CZAIjYgKbtkelMxd7Dk/F8VuMfbGGOBxsG8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d0qS6mksO6h1UB3+C2Lomx/g2YhUT9qATSv6CIOP5XRAa8JRypVhQRh9+0nSJ5Qnv
	 1daHPSzzTwISuB3t+9h8cIOW7I66Bqa0BVjn6YSd5QFUCDHRtqb7RlW55XoZWxDOqR
	 4sUI8Z7YxmkXxt1nNg2jbmt2AKSIE/O/g7oINAPFj6l5xWfN2WXlMjPML83lOwlRXd
	 MIpp3L9g4GRV5FLStESJtha+DQNzJgejhi6SZPcQKxiYeLJ0N4b+wa0BvI24tXMa8L
	 +y4LYQJjFbSYBw+sC/Lwu7sbleRezqgSPum4PVGWUN/rNgzTgQsIuEa4UAprSgFAFi
	 0aHfCb+JC3YXg==
Message-ID: <sashiko-outbox-278107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/5] clk: qcom: add the South-East Global Clock
 Controller driver for Seca
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-seca-gcc-segcc-v2-5-09f0e80870ed@oss.qualcomm.com>
References: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
 <20261217-seca-gcc-segcc-v2-5-09f0e80870ed@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 15:53:15 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] clk: qcom: CONFIG_CLK_SECA_GCC omits gcc-nord.o needed for
  qcom,seca-gcc
- [Medium] clk: qcom: segcc-seca: CLK_SET_RATE_PARENT on RCGs escalates
  to fixed GPLLs
- [Low] clk: qcom: segcc-seca: num_post_div includes sentinel causing
  divide by zero
--

commit 9992bb4844348379cc4a4786328532978d696fed
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

clk: qcom: add the South-East Global Clock Controller driver for Seca

This commit adds the segcc-seca driver for the South-East Global Clock
Controller on the Qualcomm Seca SoC and wires it into CLK_SECA_GCC.

> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index 677e0edccda2b..266c77e180a65 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -349,7 +349,7 @@ config CLK_SECA_GCC
>  	  Support for the global clock controller on Seca devices.
>  	  Say Y if you want to use peripheral devices such as UART, SPI, I2C,
>  	  USB, SD/UFS, PCIe etc. The clock controller is a combination of
> -	  NE_GCC and NW_GCC.
> +	  SE_GCC, NE_GCC and NW_GCC.
> =20
>  config CLK_SECA_TCSRCC
>  	tristate "Seca TCSR Clock Controller"
> diff --git a/drivers/clk/qcom/Makefile b/drivers/clk/qcom/Makefile
> index c20a9817974b2..2a1458b659740 100644
> --- a/drivers/clk/qcom/Makefile
> +++ b/drivers/clk/qcom/Makefile
> @@ -57,7 +57,7 @@ obj-$(CONFIG_CLK_NORD_GCC) +=3D gcc-nord.o negcc-nord.o=
 nwgcc-nord.o segcc-nord.o
>  obj-$(CONFIG_CLK_NORD_GPUCC) +=3D gpucc-nord.o gpu2cc-nord.o
>  obj-$(CONFIG_CLK_NORD_TCSRCC) +=3D tcsrcc-nord.o
>  obj-$(CONFIG_CLK_NORD_VIDEOCC) +=3D videocc-glymur.o
> -obj-$(CONFIG_CLK_SECA_GCC) +=3D negcc-seca.o nwgcc-seca.o
> +obj-$(CONFIG_CLK_SECA_GCC) +=3D negcc-seca.o nwgcc-seca.o segcc-seca.o
>  obj-$(CONFIG_CLK_SECA_TCSRCC) +=3D tcsrcc-seca.o
>  obj-$(CONFIG_CLK_SHIKRA_AUDIOCORECC) +=3D audiocorecc-shikra.o
>  obj-$(CONFIG_CLK_SHIKRA_GCC) +=3D gcc-shikra.o

[Severity: Medium]
Should CONFIG_CLK_SECA_GCC also build gcc-nord.o?

Commit "clk: qcom: gcc-nord: add support for the Seca GCC" added the
qcom,seca-gcc compatible to gcc-nord.c, which is currently only built
under CONFIG_CLK_NORD_GCC.  A kernel built with CONFIG_CLK_SECA_GCC
enabled and CONFIG_CLK_NORD_GCC disabled will lack a driver for the main
Seca GCC.

The Kconfig help text for CLK_SECA_GCC also lists only SE_GCC, NE_GCC and
NW_GCC without GCC.

> diff --git a/drivers/clk/qcom/segcc-seca.c b/drivers/clk/qcom/segcc-seca.c
> new file mode 100644
> index 0000000000000..87fd650e099c4
> --- /dev/null
> +++ b/drivers/clk/qcom/segcc-seca.c

[ ... ]

> +static const struct clk_div_table post_div_table_se_gcc_gpll0_out_even[]=
 =3D {
> +	{ 0x1, 2 },
> +	{ }
> +};
> +
> +static struct clk_alpha_pll_postdiv se_gcc_gpll0_out_even =3D {
> +	.offset =3D 0x0,
> +	.post_div_shift =3D 10,
> +	.post_div_table =3D post_div_table_se_gcc_gpll0_out_even,
> +	.num_post_div =3D ARRAY_SIZE(post_div_table_se_gcc_gpll0_out_even),
> +	.width =3D 4,
> +	.regs =3D clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_LUCID_OLE],

[Severity: Low]
Can num_post_div counting the trailing { } sentinel cause a divide by
zero in clk_alpha_pll_postdiv_fabia_recalc_rate()?

se_gcc_gpll0_out_even uses clk_alpha_pll_postdiv_lucid_ole_ops, whose
recalc_rate callback iterates up to num_post_div without skipping div =3D=
=3D 0
entries.  If PLL_USER_CTL bits [13:10] read 0, the loop matches the
sentinel entry, sets div to 0, and divides parent_rate by 0, triggering a
UBSAN splat or returning 0 Hz instead of parent_rate.

Setting num_post_div to ARRAY_SIZE(post_div_table_se_gcc_gpll0_out_even) - 1
or adding a { 0x0, 1 } entry before the sentinel avoids matching it.

[ ... ]

> +static const struct freq_tbl ftbl_se_gcc_eee_emac0_clk_src[] =3D {
> +	F(66666667, P_SE_GCC_GPLL0_OUT_MAIN, 9, 0, 0),
> +	F(100000000, P_SE_GCC_GPLL0_OUT_MAIN, 6, 0, 0),
> +	{ }
> +};
> +
> +static struct clk_rcg2 se_gcc_eee_emac0_clk_src =3D {
> +	.cmd_rcgr =3D 0x240b8,
> +	.mnd_width =3D 16,
> +	.hid_width =3D 5,
> +	.parent_map =3D se_gcc_parent_map_0,
> +	.freq_tbl =3D ftbl_se_gcc_eee_emac0_clk_src,
> +	.hw_clk_ctrl =3D true,
> +	.clkr.hw.init =3D &(const struct clk_init_data) {
> +		.name =3D "se_gcc_eee_emac0_clk_src",
> +		.parent_data =3D se_gcc_parent_data_0,
> +		.num_parents =3D ARRAY_SIZE(se_gcc_parent_data_0),
> +		.flags =3D CLK_SET_RATE_PARENT,
> +		.ops =3D &clk_rcg2_shared_ops,
> +	},
> +};

[Severity: Medium]
Should CLK_SET_RATE_PARENT be dropped from the clk_rcg2 clocks in this
driver?

All 11 RCGs set CLK_SET_RATE_PARENT even though their parents are fixed
clocks, fixed GPLLs (clk_alpha_pll_fixed_lucid_ole_ops has no set_rate),
or se_gcc_gpll0_out_even which only has a single /2 divider entry.

When a consumer requests 66666667 Hz on se_gcc_eee_emac0_clk_src,
_freq_tbl_determine_rate() computes best_parent_rate as
(66666667 / 2) * 18 =3D 599999994 Hz instead of se_gcc_gpll0's 600000000 Hz
(a similar mismatch occurs on the 250 MHz GPLL5 RCGs).

clk_calc_new_rates() then escalates the rate change to se_gcc_gpll0,
causing clk_change_rate() to re-run set_rate on unrelated sibling RCGs
and leave PRE_RATE_CHANGE notifiers on the GPLL unpaired.

It also calls __clk_lucid_pll_postdiv_set_rate() on se_gcc_gpll0_out_even
with div =3D=3D 3, which misses post_div_table and writes an unmasked regis=
ter
value into PLL_USER_CTL if not in FSM mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-seca-gcc-s=
egcc-v2-0-09f0e80870ed@oss.qualcomm.com?part=3D5
