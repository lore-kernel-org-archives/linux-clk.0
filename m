Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233588;
	b=GhwMSH7dNTzgi4STOt8qPz3+a2ib3YLZhG76TSUxrmwrAUKoDhR/nB0RedlCdf2Lw3L/
	 05QxeiexQcgP4oDhh7NJDArAzCchZhnnqc7Uni7RZtsA+MAIuEgRXqpz7WckBP8MhYyhd
	 paftlfI2uGsq5AL5ch+fLT0k6gKF0hbiLuM+tt3ZB2M0uGyowpGNbyHKEuugyOiyq8pE7
	 vDSNswESOkE0pJOaW5zv752ymrF+yOzjeiNr2OdUsJ3cRLz4MABbZWDkzTUCtFqY03Ex5
	 GtJbcyz2++kQeM9jy6Z7P8hP380e4Yq4vm+MxAvFq8altoSRmnzT8Y3tWzNBnsKihwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233588;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gxvgSZa0867E3F9gevWbfMOPfbEdcdHvP38VP/G4yZY=;
	b=WeQllwwqBw6X4I+VR6P1DsB7M2RF1rtkF4xGlc3BdIbYPJyt8JyPH5Hp9XUTL7codKfd
	 acRSr8fRkinUwVMsG/nxy1Ax4RreZavYte8OSX5CtJHYfLIaO8d87GxbGcw4pVXm20CHz
	 aucUDU3H06FzC99M3RvZMxu27d5v6rV2f+QKdNSOXLiSW119WWPiODAUmSPaG1nqTEzm+
	 d0oVFo4EvBNqaR+A4hZsGkDHIr8bXcq4iFiT2RQmYhkTo1JRGRHgE2YbFQZUjxe2dNzRL
	 dnfENdXXeSrRtDU3SWWPnDyWW/oZdbDpitrFR81DyxkxGplJRNQDj2X4fKRmIWw33Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okk1id8k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C33E606A32D;
	Mon, 14 Dec 2026 07:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okk1id8k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2539A1F00936;
	Mon, 14 Dec 2026 07:33:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233588;
	bh=gxvgSZa0867E3F9gevWbfMOPfbEdcdHvP38VP/G4yZY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=okk1id8kD0SrL0XZpGnaZ1zHp/ryn14XlI+t43o46zLKOz/vCndgs/Od4H5xaHfbv
	 5hfLDf4BkIF3sWWcT+IRR033N31iFUW25iY/wYSMpp9r0gxitoxtiLi2qjIwYdVKww
	 G5xsuHDps8YNGkS7+rbxnT1MciaFhpojwu9jlRmLdKANmr27G1cjpgUvdKLsDoj75b
	 Iq1HVMklDrshrv9Hqw8K8n5boDJ+RsvB0nM0QLS8Gt3GuSNCDl10iqJCm793LA8RWw
	 g5NtEjbuXDPV4Aqz61gDujt2j0awYX0RbCydtv5UyZVPsbl4G0KtLDMokcHhz9Iwny
	 ikehScsMV37xA==
Message-ID: <sashiko-outbox-267981@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] clk: qcom: Add Global Clock controller (GCC) driver
 for Camano
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aditya Choudhury" <mail@inferno0230.in>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-camano-clk-v1-2-46819cc1f5fb@inferno0230.in>
References: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
 <20261214-camano-clk-v1-2-46819cc1f5fb@inferno0230.in>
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
Date: Mon, 14 Dec 2026 07:33:07 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] clk: qcom: gcc-camano PHY muxes lack clk_regmap_phy_mux_ops
  parking
- [High] clk: qcom: gcc-camano: missing suppress_bind_attrs crashes on
  rebind
- [Medium] clk: qcom: gcc-camano: GDSC_SLEEP_ENA_VOTE not cleared for
  PCIe GDSCs
- [Medium] clk: qcom: gcc-camano: missing udelay on video AXI ARES
  resets
- [Low] clk: qcom: gcc-camano: sentinel in num_post_div causes
  divide-by-zero
--

commit e1244590ffa1a5b41cf4236602873dcaf95a6d4c
Author: Aditya Choudhury <mail@inferno0230.in>

clk: qcom: Add Global Clock controller (GCC) driver for Camano

This commit adds the Global Clock Controller (GCC) driver for Qualcomm
Camano (SM7550) platforms, along with its Kconfig and Makefile entries.

> diff --git a/drivers/clk/qcom/gcc-camano.c b/drivers/clk/qcom/gcc-camano.c
> new file mode 100644
> index 0000000000000..52a1a0ce62466
> --- /dev/null
> +++ b/drivers/clk/qcom/gcc-camano.c
> @@ -0,0 +1,3294 @@

[ ... ]

> +static const struct clk_div_table post_div_table_gcc_gpll0_out_even[] =
=3D {
> +	{ 0x1, 2 },
> +	{ }
> +};
> +
> +static struct clk_alpha_pll_postdiv gcc_gpll0_out_even =3D {
> +	.offset =3D 0x0,
> +	.post_div_shift =3D 10,
> +	.post_div_table =3D post_div_table_gcc_gpll0_out_even,
> +	.num_post_div =3D ARRAY_SIZE(post_div_table_gcc_gpll0_out_even),
> +	.width =3D 4,
> +	.regs =3D clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_LUCID_OLE],
> +	.clkr.hw.init =3D &(const struct clk_init_data){
> +		.name =3D "gcc_gpll0_out_even",
> +		.parent_hws =3D (const struct clk_hw*[]){
> +			&gcc_gpll0.clkr.hw,
> +		},
> +		.num_parents =3D 1,
> +		.ops =3D &clk_alpha_pll_postdiv_lucid_ole_ops,
> +	},
> +};

[Severity: Low]
Can gcc_gpll0_out_even trigger a divide-by-zero in
clk_alpha_pll_postdiv_fabia_recalc_rate()?

num_post_div uses ARRAY_SIZE(post_div_table_gcc_gpll0_out_even), which
includes the trailing { 0, 0 } sentinel.  If the hardware post-divider
field reads 0, clk_alpha_pll_postdiv_fabia_recalc_rate() matches the
sentinel, sets div to 0, and divides parent_rate by 0, returning 0 Hz on
arm64 or faulting on architectures that trap on integer divide-by-zero.

Using ARRAY_SIZE(post_div_table_gcc_gpll0_out_even) - 1 avoids matching
the sentinel.

[ ... ]

> +static struct clk_regmap_mux gcc_pcie_0_pipe_clk_src =3D {
> +	.reg =3D 0x6b070,
> +	.shift =3D 0,
> +	.width =3D 2,
> +	.parent_map =3D gcc_parent_map_5,
> +	.clkr =3D {
> +		.hw.init =3D &(const struct clk_init_data){
> +			.name =3D "gcc_pcie_0_pipe_clk_src",
> +			.parent_data =3D gcc_parent_data_5,
> +			.num_parents =3D ARRAY_SIZE(gcc_parent_data_5),
> +			.ops =3D &clk_regmap_mux_closest_ops,
> +		},
> +	},
> +};

[Severity: High]
Should gcc_pcie_0_pipe_clk_src (and gcc_pcie_1_pipe_clk_src,
gcc_ufs_phy_rx_symbol_0_clk_src, gcc_ufs_phy_rx_symbol_1_clk_src,
gcc_ufs_phy_tx_symbol_0_clk_src, and gcc_usb3_prim_phy_pipe_clk_src) use
struct clk_regmap_phy_mux with clk_regmap_phy_mux_ops instead of
clk_regmap_mux_closest_ops?

clk_regmap_mux_closest_ops has no enable or disable callbacks, and the
in-tree Qualcomm PHY and controller drivers (such as qmp_pcie_power_on())
only enable and disable the child branch clocks without calling
clk_set_parent().  Without clk_regmap_phy_mux_ops, these muxes are never
switched to the PHY clock source on enable or parked on BI_TCXO on
disable, which can break PHY bring-up, GDSC power transitions, or
suspend/resume.

[ ... ]

> +	[GCC_VIDEO_AXI0_CLK_ARES] =3D { 0x32018, 2 },
> +	[GCC_VIDEO_AXI1_CLK_ARES] =3D { 0x3201c, 2 },

[Severity: Medium]
Do GCC_VIDEO_AXI0_CLK_ARES and GCC_VIDEO_AXI1_CLK_ARES need .udelay =3D 1000
like sibling Qualcomm GCC drivers (for example gcc-sm8550.c)?

When .udelay is omitted, qcom_reset() holds the reset asserted for only
1 us.  Consumers such as iris_vpu3x_power_off_hardware() rely on
reset_control_bulk_reset() to meet the hardware reset hold time, so a 1 us
pulse can leave the video AXI reset incomplete or hang the video
subsystem.

[ ... ]

> +static void gcc_camano_regs_configure(struct device *dev, struct regmap =
*regmap)
> +{
> +	/* FORCE_MEM_CORE_ON for ufs phy ice core clocks */
> +	qcom_branch_set_force_mem_core(regmap, gcc_ufs_phy_ice_core_clk, true);
> +}

[Severity: Medium]
Does gcc_camano_regs_configure() also need to clear GDSC_SLEEP_ENA_VOTE
at 0x52024?

The four PCIe GDSCs are marked VOTABLE with .collapse_ctrl =3D 0x52020,
matching the vote register layout in gcc-sm8550.c where
gcc_sm8550_regs_configure() writes 0 to 0x52024 so APPS GDSC votes are not
auto-removed in sleep.  If 0x52024 is left set, active or retained PCIe
power domains can collapse during sleep behind genpd's state tracking.

[ ... ]

> +static struct platform_driver gcc_camano_driver =3D {
> +	.probe =3D gcc_camano_probe,
> +	.driver =3D {
> +		.name =3D "gcc-camano",
> +		.of_match_table =3D gcc_camano_match_table,
> +	},
> +};

[Severity: High]
Should gcc_camano_driver set .suppress_bind_attrs =3D true?

gcc_camano_clocks[] holds file-scope static clk_regmap structs passed
directly to qcom_cc_really_probe() -> devm_clk_register_regmap() ->
__clk_register(), which clears hw->init to NULL on the first probe and
unconditionally dereferences init->name.  Without suppress_bind_attrs,
unbinding and rebinding the device via sysfs causes a NULL pointer
dereference in __clk_register().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-camano-clk=
-v1-0-46819cc1f5fb@inferno0230.in?part=3D2
