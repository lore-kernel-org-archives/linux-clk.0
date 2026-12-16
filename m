Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438341;
	b=5hcugSZCEc9eCoESU1gWc07/VtyOUirkJa9hge38sWBuCTOraGkc/AXaEZm8Nvtr7DpG
	 Hy2evye3njw8mz2wNY+2Cqwd0e/0zEG17hzFjbtyf1NUQSIRTMJ3KPz+mVSahcfjD5TBG
	 Ez/+8yRtJ0MNRP3Nh9KR2KvCxmlWJMqb5liDYsLi+Ct7d6zmUp4jYlL1nu60o4bmvtetz
	 RN2gKNGMToudVA9RRKnoY8B2XzkEChrP1v8vgOmhA5aYj6ovhn9kaK+1ONeT0Dh0gwiL5
	 AbLI2dOXqRcAhvERhn2IAwTIINbwYx250U66WT7HSSmXpTDzk4fZ+P7+o7Rk8dbxGUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438341;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9rwvuMtQlCOLlN9Ln0oZ9R51OBBwt5WckniTZ3VX+ZE=;
	b=KO5ttsfzFGGQ53OcqMStHzseGoQ4JTT+1ebZqucakf3sW2W9+9INgcQTrqxtu217f91F
	 Uzb/kMLLr9+BO+HjnDRQ+jKOBrMwQcsfYjTstA+DbZpn/jHsJKY2MFpJvHqheuKQyeFqx
	 KJTk9TG8nAlg05E+K6Ht481qLLJOg9aXCyS8FLIvg0KhSwv4gVRPsSJIyH8qhLSYUSUT0
	 Y46gok2UYX3BrrIacLqi1ZogmgCT85h7CvU+ariLw7akAhDwK+WUndBGt9vUXj/49gyVm
	 5V0ACwmxyXzQ5ZmvmpQ+b+DW3au6LRjp8QRbcnSaF0g4o4oST0KUNFVy+C0hV421NVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mjZn9w9s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB3E606A322;
	Wed, 16 Dec 2026 16:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mjZn9w9s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 443FF1F01562;
	Wed, 16 Dec 2026 16:25:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438341;
	bh=9rwvuMtQlCOLlN9Ln0oZ9R51OBBwt5WckniTZ3VX+ZE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mjZn9w9szlmFZoWLnzTZ3c8S86X1JMW3s3AP8GNt5tpDxsMi8N4CK1Zm+Ycsnb+d9
	 XlvqKn8H8fhnj7lsWZqV6ddnyZVvs3kJtwlf6PVIFRbJdmV/xrgGRTTVFurIlzzCt8
	 S5r0T738XtyW0E5Hb25z9bevAQJDk6AWuuZrkGsU4jYP3satSnSnzq95mpoR7Ochja
	 +lj38DJq7weeVKu4aq2Pz3opJWtseXcj2ts0S4iEfWP0Xc878NovXP1Cw+hkdpjAgO
	 Pzl10VfDmaE4TzoXljOGcGCv9lGAxfOBlYCt9SomQzMzzTjGegMkuHquFoQjXuX/Om
	 nBwQRA0Jc9sKg==
Message-ID: <sashiko-outbox-273468@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] clk: qcom: Add SM7250 display clock controller
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ishu Brar" <patches@brar.si>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-dispcc-sm7250-v2-2-ce189b9695a8@brar.si>
References: <20261216-dispcc-sm7250-v2-0-ce189b9695a8@brar.si>
 <20261216-dispcc-sm7250-v2-2-ce189b9695a8@brar.si>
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
Date: Wed, 16 Dec 2026 16:25:40 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] clk: qcom: dispcc-sm7250: MDP RCG parked on XO at probe time
- [Medium] clk: qcom: dispcc-sm7250: non_gdsc_ahb_clk missing
  BRANCH_VOTED
- [Medium] clk: qcom: dispcc-sm7250: dispcc_xo_clk_src uses sleep-voted
  XO
- [Medium] clk: qcom: dispcc-sm7250: missing .use_rpm leaks CX power
  domain
- [Medium] clk: qcom: dispcc-sm7250: DP crypto freq table uses kHz not
  Hz
- [Low] clk: qcom: dispcc-sm7250: commit message misstates SM7150
  differences
- [Low] clk: qcom: SM_DISPCC_7250 Kconfig omits default m if ARCH_QCOM
- [Low] clk: qcom: dispcc-sm7250: duplicates dispcc-sm7150.c driver
--

commit e2d6d4e5dbe846400464b12be7ae49e4de330ca3
Author: Ishu Brar <patches@brar.si>

clk: qcom: Add SM7250 display clock controller driver

This patch adds a display clock controller driver for the Qualcomm SM7250
SoC, providing the MDSS clocks, MDSS GDSC, and core reset.

> The register layout is the same as on SM7150,
> which this driver is derived from; the differences are the Lucid PLL, who=
se
> settings come from the downstream driver of the platform, and the AHB, MDP
> and rotator clocks, which take GPLL0 from the GCC as a parent.

[Severity: Low]
Is this description of the differences from SM7150 accurate?

In dispcc-sm7150.c, dispcc_mdss_ahb_clk_src, dispcc_mdss_mdp_clk_src, and
dispcc_mdss_rot_clk_src already take P_GCC_DISP_GPLL0_CLK from GCC as a
parent; the AHB clock is identical, while MDP and rotator only differ in
their frequency tables.

At the same time, the commit message does not mention other behavioral
differences relative to dispcc-sm7150.c: dispcc_xo_clk_src switches from
DT_BI_TCXO_AO to DT_BI_TCXO, dispcc_mdss_non_gdsc_ahb_clk switches from
BRANCH_VOTED to BRANCH_HALT, and dispcc_mdss_byte0_intf_clk adds
CLK_SET_RATE_PARENT.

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

arm64 defconfig enables CONFIG_COMMON_CLK_QCOM=3Dy and relies on Kconfig
defaults to build Qualcomm display clock controllers as modules, as all
existing ARM64 *_DISPCC_* entries and SM_GPUCC_7250 do.  Without it,
SM_DISPCC_7250 stays disabled in defconfig builds.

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

[Severity: Medium]
Are these ftbl_dispcc_mdss_dp_crypto_clk_src frequencies in kHz instead of
Hz?

With clk_rcg2_ops, qcom_find_freq() clamps any Hz-scale request above
540000 Hz to the last entry (pre_div =3D 1.5), making the pre_div =3D 3
entries unreachable and overclocking 108 MHz and 180 MHz DisplayPort
crypto modes by 2x while reporting 540 kHz.  Either convert the table to
Hz or use clk_byte2_ops as dispcc-sc7180.c does for this RCG.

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
Does using clk_rcg2_shared_ops here break bootloader display handoff?

During probe, clock registration invokes clk_rcg2_shared_init() ->
clk_rcg2_shared_disable(), which parks the active MDP RCG onto 19.2 MHz
BI_TCXO mid-scanout and can cause flicker or panel blanking until DRM
re-initializes MDSS.  Switching to clk_rcg2_shared_no_init_park_ops, as
sibling Lucid drivers such as dispcc-sm8250.c do, avoids parking the live
clock.

[ ... ]

> +static struct clk_rcg2 dispcc_xo_clk_src =3D {
> +	.cmd_rcgr =3D 0x6044,
> +	.mnd_width =3D 0,
> +	.hid_width =3D 5,
> +	.parent_map =3D dispcc_parent_map_2,
> +	.freq_tbl =3D ftbl_dispcc_mdss_byte0_clk_src,
> +	.clkr.hw.init =3D &(const struct clk_init_data) {
> +		.name =3D "dispcc_xo_clk_src",
> +		.parent_data =3D dispcc_parent_data_2,
> +		.num_parents =3D ARRAY_SIZE(dispcc_parent_data_2),
> +		.ops =3D &clk_rcg2_ops,
> +	},
> +};

[Severity: Medium]
Should dispcc_xo_clk_src use DT_BI_TCXO_AO instead of dispcc_parent_data_2
(DT_BI_TCXO)?

DT_BI_TCXO_AO is declared to match clock index 1 in the
qcom,sm7150-dispcc.yaml binding but is left unused.  DT_BI_TCXO maps to
RPMH_CXO_CLK, which votes in RPMH_SLEEP_STATE and blocks XO shutdown
during system sleep whenever dispcc_xo_clk_src is enabled, whereas
DT_BI_TCXO_AO (RPMH_CXO_CLK_A, as used in dispcc-sm7150.c) only votes in
active and wake states.

[ ... ]

> +static struct clk_branch dispcc_mdss_non_gdsc_ahb_clk =3D {
> +	.halt_reg =3D 0x4004,
> +	.halt_check =3D BRANCH_HALT,
> +	.clkr =3D {
> +		.enable_reg =3D 0x4004,
> +		.enable_mask =3D BIT(0),

[Severity: Medium]
Should dispcc_mdss_non_gdsc_ahb_clk use BRANCH_VOTED (or BRANCH_HALT_VOTED)
instead of BRANCH_HALT?

In clk_branch_wait(), omitting BRANCH_VOTED forces halt-bit polling on
disable; if another hardware voter such as RSCC keeps this branch active,
disabling it busy-waits 200 us, triggers a WARN(1) ("status stuck at
'on'"), and returns -EBUSY.  All other Qualcomm dispcc drivers, including
dispcc-sm7150.c for this same 0x4004 register, mark it as voted.

[ ... ]

> +static struct clk_regmap *dispcc_sm7250_clocks[] =3D {
> +	[DISPCC_MDSS_AHB_CLK] =3D &dispcc_mdss_ahb_clk.clkr,
> +	[DISPCC_MDSS_AHB_CLK_SRC] =3D &dispcc_mdss_ahb_clk_src.clkr,

[Severity: Low]
Can this extend dispcc-sm7150.c instead of duplicating it?

SM7250 and SM7150 share the same DT binding, clock/reset/GDSC header, 43
clocks and register offsets, MDSS GDSC, reset map, critical CBCR, and
0x8000 clock-gating setup; only dispcc_pll0 (Fabia vs Lucid) and the MDP
and rotator frequency tables differ.  Parameterizing dispcc-sm7150.c with
compatible match data, as dispcc-sm8250.c does, would avoid duplicating
over 1000 lines and prevent copy-paste drift.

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
Does omitting .use_rpm =3D true leak the CX power domain vote?

The qcom,sm7150-dispcc.yaml binding requires the CX power domain, which
platform_probe() powers on via dev_pm_domain_attach().  Without
.use_rpm =3D true, qcom_cc_really_probe() skips devm_pm_runtime_enable()
and pm_runtime_put_sync(), leaving pm_runtime_suspended() false so
genpd_power_off() can never power off RPMHPD_CX (or its parent mx.pd)
while the driver is bound, and leaving runtime PM disabled on the
registered clocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dispcc-sm7=
250-v2-0-ce189b9695a8@brar.si?part=3D2
