Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607426;
	b=h6jfNAVZnAp5ZOJ5IVlOwr79x/MU2zp2XlvUjPHB97EiuYXUOUEJMFiVbAbpyOf2uSnX
	 LOVSNleSlKiA+kAgeP0UVSXG7seqDMXa6vlYwbaDYKD5RzjeyQDPyuEsSgAH6xgAkeXJ8
	 +ryLPDQNtrQiC21keuvVE2KfTbOhyHyOjAyvdufLtuGutu7L91s/l0fkfDuP+JwXYqLgx
	 qovszLSW3ky21mwurp6rbp4PaiBy2ODeZzwNevl4IPHL5shUKCioH7yEHI2HdVcthR2fv
	 nlc6T6yQaSSiuzAmA0eeOw6v6ff9lqh1hfElXrnEVqn4d4eQKb5cnfMhpUWv0BSdHQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607426;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AZFrkdIAttHrH83dHjENDRUPSKjQH6/8Regxs0ZIfxk=;
	b=veXywlHnMkC0oFdAI1hl3/iRx3pbASZFoRhnS4ThVUbsgJ5Up2pSLs4CiryBWiZNCDye
	 PyM66j3p2L+aj/bxQjB63dXs8XfHKlgVwGT9OptOc5AbAA+sKgeBogYj6Ar5e0m1UbzTB
	 6Dp+FogzhEM8LQ2k3pQnjS5uouMB+kE7QRTAKtpkWNPR2D4lob1WI4wGLUMk+2ZurMFN9
	 z+jAPzmNADAK4npeUy7ktYLyhuzvPg/zRthUoYT84eHdWm/vEKiERB+gES+Tyd6MQcV++
	 IesSLM7WEdhxjsQuNNdYmxnRkejh3GQQErQMNgOOOHwSCATD0jorx30bxRiafriflsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKisBemZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB3C606A685;
	Fri, 18 Dec 2026 15:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKisBemZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C0481F000DE;
	Fri, 18 Dec 2026 15:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607425;
	bh=AZFrkdIAttHrH83dHjENDRUPSKjQH6/8Regxs0ZIfxk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KKisBemZbp7ER4t9SXtrHS1gWwHF3M7LeWD1OhlF3BnPrXGx6MDXU7i5Zrj1g4Jps
	 FYMYqcFG+JQXojhx1ke/JrlOaxwWmXEx97UO044NUYeda0eKeYxk8AwiOTAtXGsZjV
	 gEXJeUT1ifyufG/37Ofo6eQ+hctCuVCMbHXdc5xMPT/LrrNY26KanXF/1bal22NITa
	 FwyaIsM1I+58dX/W/TcaXBDm7u6ptDBZ9jGpqjfIYYiaA2hM5dHqlc4pri1NTBWPsp
	 FWn5fD4uRBiCRfJPkPvri6/8bwgI9ahJ5bAa+pvhkK4QelwsQiOcGd0WVFh+/Uk4ql
	 We/sKTfNAB74A==
Message-ID: <sashiko-outbox-278007@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] clk: qcom: Add SM7250 display clock controller
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ishu Brar" <patches@brar.si>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-dispcc-sm7250-v3-2-c0012a85e5d7@brar.si>
References: <20261218-dispcc-sm7250-v3-0-c0012a85e5d7@brar.si>
 <20261218-dispcc-sm7250-v3-2-c0012a85e5d7@brar.si>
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
Date: Fri, 18 Dec 2026 15:23:45 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] clk: qcom: dispcc-sm7250: non_gdsc_ahb_clk omits BRANCH_VOTED
  halt check
- [Medium] clk: qcom: dispcc-sm7250: missing use_rpm leaks CX power
  domain vote
- [Medium] clk: qcom: dispcc-sm7250: MDP RCG parked onto XO during probe
- [Medium] clk: qcom: dispcc-sm7250: DP crypto freq table uses kHz
  instead of Hz
- [Low] clk: qcom: SM_DISPCC_7250 Kconfig omits default m if ARCH_QCOM
- [Low] clk: qcom: dispcc-sm7250: duplicates dispcc-sm7150.c instead of
  extending it
--

commit 919064f912276893047c0e908aa693533a1ddb67
Author: Ishu Brar <patches@brar.si>

clk: qcom: Add SM7250 display clock controller driver

This commit adds the SM7250 display clock controller driver, providing the
MDSS clocks, MDSS GDSC, and core reset, along with its Kconfig and Makefile
entries.

> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index 677e0edccda2b..7ddd534e434bb 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -1705,6 +1705,16 @@ config SM_DISPCC_7150
>  	  Say Y if you want to support display devices and functionality such as
>  	  splash screen.
> =20
> +config SM_DISPCC_7250
> +	tristate "SM7250 Display Clock Controller"
> +	depends on ARM64 || COMPILE_TEST
> +	select SM_GCC_7250
> +	help
> +	  Support for the display clock controller on Qualcomm Technologies, Inc
> +	  SM7250 devices.
> +	  Say Y if you want to support display devices and functionality such as
> +	  splash screen.

[Severity: Low]
Should SM_DISPCC_7250 include "default m if ARCH_QCOM"?

arm64 defconfig relies on Kconfig defaults rather than listing individual
Qualcomm DISPCC drivers, and sibling DISPCC entries (as well as
SM_GPUCC_7250) set "default m if ARCH_QCOM".  Without it, SM_DISPCC_7250
stays disabled in standard arm64 defconfig builds.

> diff --git a/drivers/clk/qcom/dispcc-sm7250.c b/drivers/clk/qcom/dispcc-s=
m7250.c
> new file mode 100644
> index 0000000000000..109cb290daff9
> --- /dev/null
> +++ b/drivers/clk/qcom/dispcc-sm7250.c

[ ... ]

> +static const struct freq_tbl ftbl_dispcc_mdss_dp_crypto_clk_src[] =3D {
> +	F(108000, P_DP_PHY_PLL_LINK_CLK, 3, 0, 0),
> +	F(180000, P_DP_PHY_PLL_LINK_CLK, 3, 0, 0),
> +	F(360000, P_DP_PHY_PLL_LINK_CLK, 1.5, 0, 0),
> +	F(540000, P_DP_PHY_PLL_LINK_CLK, 1.5, 0, 0),
> +	{ }
> +};
> +
> +static struct clk_rcg2 dispcc_mdss_dp_crypto_clk_src =3D {
> +	.cmd_rcgr =3D 0x2194,
> +	.mnd_width =3D 0,
> +	.hid_width =3D 5,
> +	.parent_map =3D dispcc_parent_map_1,
> +	.freq_tbl =3D ftbl_dispcc_mdss_dp_crypto_clk_src,
> +	.clkr.hw.init =3D &(const struct clk_init_data) {
> +		.name =3D "dispcc_mdss_dp_crypto_clk_src",
> +		.parent_data =3D dispcc_parent_data_1,
> +		.num_parents =3D ARRAY_SIZE(dispcc_parent_data_1),
> +		.ops =3D &clk_rcg2_ops,
> +	},
> +};

[Severity: Medium]
Are the rates in ftbl_dispcc_mdss_dp_crypto_clk_src in kHz instead of Hz?

Because dispcc_mdss_dp_crypto_clk_src uses clk_rcg2_ops, qcom_find_freq()
compares Hz rate requests against this table and clamps anything above
540000 Hz to the last entry.  Standard Hz requests such as 108 MHz or
180 MHz can never reach the pre_div =3D 3 entries and get programmed with a
1.5 divider instead (double the requested frequency).  Sibling drivers for
the same 0x2194 RCG such as dispcc-sc7180.c use clk_byte2_ops, or if the
table is kept its entries need to be in Hz.

[ ... ]

> +static struct clk_rcg2 dispcc_mdss_mdp_clk_src =3D {
> +	.cmd_rcgr =3D 0x20c8,
> +	.mnd_width =3D 0,
> +	.hid_width =3D 5,
> +	.parent_map =3D dispcc_parent_map_3,
> +	.freq_tbl =3D ftbl_dispcc_mdss_mdp_clk_src,
> +	.clkr.hw.init =3D &(const struct clk_init_data) {
> +		.name =3D "dispcc_mdss_mdp_clk_src",
> +		.parent_data =3D dispcc_parent_data_3,
> +		.num_parents =3D ARRAY_SIZE(dispcc_parent_data_3),
> +		.flags =3D CLK_SET_RATE_PARENT,
> +		.ops =3D &clk_rcg2_shared_ops,
> +	},
> +};

[Severity: Medium]
Should dispcc_mdss_mdp_clk_src use clk_rcg2_shared_no_init_park_ops instead
of clk_rcg2_shared_ops?

During probe, devm_clk_register_regmap() calls clk_rcg2_shared_init() ->
clk_rcg2_shared_disable(), which parks the MDP RCG onto 19.2 MHz BI_TCXO.
That disrupts bootloader display handoff (such as continuous splash or
simple-framebuffer), and if the bootloader left the RCG sourced from
dispcc_pll0 while the PLL is in standby, update_config() times out with a
WARN_ON.  Sibling Lucid dispcc drivers such as dispcc-sm8250.c use
clk_rcg2_shared_no_init_park_ops to avoid parking at probe.

[ ... ]

> +static struct clk_branch dispcc_mdss_non_gdsc_ahb_clk =3D {
> +	.halt_reg =3D 0x4004,
> +	.halt_check =3D BRANCH_HALT,
> +	.clkr =3D {
> +		.enable_reg =3D 0x4004,
> +		.enable_mask =3D BIT(0),

[Severity: Medium]
Should dispcc_mdss_non_gdsc_ahb_clk use BRANCH_HALT_VOTED (or BRANCH_VOTED)
instead of BRANCH_HALT?

In clk_branch_wait(), BRANCH_VOTED skips halt-bit polling on disable because
another hardware voter such as RSCC or AOP may keep the clock running.  With
BRANCH_HALT, disabling dispcc_mdss_non_gdsc_ahb_clk while another voter is
active spins for 200 us, triggers a WARN(1) about status stuck at 'on', and
returns -EBUSY.  All other Qualcomm dispcc drivers (including
dispcc-sm7150.c at the same 0x4004 register) mark this branch as voted.

[ ... ]

> +static struct clk_regmap *dispcc_sm7250_clocks[] =3D {
> +	[DISPCC_MDSS_AHB_CLK] =3D &dispcc_mdss_ahb_clk.clkr,
> +	[DISPCC_MDSS_AHB_CLK_SRC] =3D &dispcc_mdss_ahb_clk_src.clkr,

[Severity: Low]
Can dispcc-sm7150.c be extended with compatible match data instead of
duplicating the driver here?

SM7250 and SM7150 share the same DT bindings, all 43 clock IDs and register
offsets, mdss_gdsc, DISPCC_MDSS_CORE_BCR, the critical CBCR, and the 0x8000
clock-gating write, differing only in dispcc_pll0 and the MDP and rotator
frequency tables.  Duplicating the file has already introduced silent
divergences such as dispcc_mdss_byte0_intf_clk gaining CLK_SET_RATE_PARENT
and dispcc_xo_clk_src dropping DT_BI_TCXO_AO.  Multi-SoC drivers like
dispcc-sm8250.c parameterize these per-SoC differences in one driver.

[ ... ]

> +static const struct qcom_cc_desc dispcc_sm7250_desc =3D {
> +	.config =3D &dispcc_sm7250_regmap_config,
> +	.clks =3D dispcc_sm7250_clocks,
> +	.num_clks =3D ARRAY_SIZE(dispcc_sm7250_clocks),
> +	.gdscs =3D dispcc_sm7250_gdscs,
> +	.num_gdscs =3D ARRAY_SIZE(dispcc_sm7250_gdscs),
> +	.resets =3D dispcc_sm7250_resets,
> +	.num_resets =3D ARRAY_SIZE(dispcc_sm7250_resets),
> +	.driver_data =3D &dispcc_sm7250_driver_data,
> +};

[Severity: Medium]
Does omitting .use_rpm =3D true from dispcc_sm7250_desc leak the CX power
domain vote?

qcom,sm7150-dispcc.yaml requires the CX power domain, which platform_probe()
powers on before calling dispcc_sm7250_probe().  Without .use_rpm =3D true,
qcom_cc_really_probe() skips devm_pm_runtime_enable() and the matching
pm_runtime_put_sync(), leaving pm_runtime_suspended() permanently false so
genpd_power_off() can never power off RPMHPD_CX (or its parent mx.pd), and
leaving core->rpm_enabled unset on all registered dispcc clocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dispcc-sm7=
250-v3-0-c0012a85e5d7@brar.si?part=3D2
