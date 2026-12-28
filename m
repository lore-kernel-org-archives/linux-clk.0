Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437622;
	b=0jKnB8AM/Vh1le+/ts4psdOzC5qE9JPMpdPjj6colv/zPk/uBG1SiSqPaLp8ej/sewKn
	 iq+XqVZd4uEQTbnmivtNMyAO+p58EWBFhSfHrHp4DR7rR1Vj6F+sm2WbzA6gGVxjMtFyQ
	 3N1AXNBQWyBaSp+3e6r1RMkh2tTpk2NM2U/yjs3DSHBaw9/hpTRfP3LJ+4uBZGfNnlTFK
	 CHyERKmR3PmSr3agF+KENeuwKsNCiH+8J6SpB+jncyOdujgt9US68XUQhIoQtRXYz2sAS
	 RcVwMwlw+2JGQLjZhCGAYFaL7ncA84fljLKrpMNhncMTRSHGvIDVVq+gXz/SEmrD4yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437622;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yFGqWkFPnfMECKBXE4yL+vQXkDWlBSDyRdaMjmeRTDc=;
	b=3C36fydjSLeouXfGc6wqhbssyssRNPtRVnRRs1E3gmxdJcOwdptAuIrZYNZwaL7/mK/X
	 io4kUO7rdk7gswm/XCihz8/2ltZzueU9q41lyGiofKEBpJYaQ8o0ZK42JyRMXRfCewEC9
	 NHuQSkJx9QkG95p8I3CxbKDQCujxw/H7Lm6GKzJetBh08nSI/XyVbiwKobUXKx/YMH0pR
	 dpvAPyv2W/2Z0XQjNez+nvKNbDJkvgdn94Q8NCd6M51TYKIu4nI8gs2hzMAzwgmQMZeoj
	 PswQWgVUfwVwcbklQyb8YTTs2aqFJKHqQVDlI05PVQwWfBBVeLxn1auurjptMKXLCfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhRGhNWh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFC4606A31F;
	Mon, 28 Dec 2026 06:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhRGhNWh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22EDB1F000D9;
	Mon, 28 Dec 2026 06:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798437622;
	bh=yFGqWkFPnfMECKBXE4yL+vQXkDWlBSDyRdaMjmeRTDc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NhRGhNWhOh1OqOelcZyW8ujnaY8zz+43GcUyud3AwnjGDdk9BajK9KCJRV8rahsVo
	 vNJ4azteObbi9BeCYMEsLOAoVmVat4SB9NwgleixVKu1DYO2Q6mpm8P3ZeU8MDguFK
	 3qgX+wftsZDXR9a9w+3/Ncb2tQFx3G6gAzvwcJJh5PqhGx9XrT63w+s8mEBfIY3p1k
	 yTsYOm/nROe0oFuSpK6qrjIqf4JUFmIKsf42A8FeIEnzgv1um7R/2J5wKnldSz6QQZ
	 N/D/xQ4hKsp88FUNof/gzEjFpKCR/E+WBZov7LVi+bTPiyHwH0DMVwtKkHZOG9ZcTx
	 PProetP0MixPg==
Message-ID: <sashiko-outbox-290030@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] clk: qcom: Add the Netrani global clock controller
Reply-To: sashiko-reviews@lists.linux.dev
To: SignKirigami <prcups@krgm.moe>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-netrani-clock-v1-2-72194960bb04@krgm.moe>
References: <20261228-netrani-clock-v1-0-72194960bb04@krgm.moe>
 <20261228-netrani-clock-v1-2-72194960bb04@krgm.moe>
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
Date: Mon, 28 Dec 2026 06:00:21 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] clk: qcom: gcc-netrani: use clk_rcg2_shared_floor_ops for SDCC
  RCGs
- [High] clk: qcom: CLK_IS_CRITICAL with use_rpm blocks CX power
  collapse
- [High] clk: qcom: gcc_pcie_0_pipe_div2_clk uses BRANCH_HALT_VOTED
  instead of SKIP
- [Medium] clk: qcom: gcc-netrani: omitted GCC_VIDEO_XO_CLK fails lookup
  with -EINVAL
- [Medium] clk: qcom: postdiv sentinel in num_post_div causes
  divide-by-zero
- [Medium] clk: qcom: missing suppress_bind_attrs causes NULL deref on
  rebind
- [Medium] clk: qcom: asymmetric QUPV3 wrap0/wrap1 offsets for s5_div
  and qspi0
- [Medium] clk: qcom: clkref_en clocks use BRANCH_HALT causing WARN on
  disable
- [Low] clk: qcom: QUPV3 wrap0/1 s1 RCGs use 120 MHz s0 table instead of
  s1 table
--

commit bc86c08f10152b71be612168050df7935c3c3709
Author: SignKirigami <prcups@krgm.moe>

clk: qcom: Add the Netrani global clock controller

This commit adds the Global Clock Controller driver for Qualcomm Netrani,
including its PLLs, RCGs, branch clocks, QUP DFS roots, resets, and GDSCs.

> diff --git a/drivers/clk/qcom/gcc-netrani.c b/drivers/clk/qcom/gcc-netran=
i.c
> new file mode 100644
> index 0000000000000..29d8926f0c753
> --- /dev/null
> +++ b/drivers/clk/qcom/gcc-netrani.c
> @@ -0,0 +1,2785 @@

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

[ ... ]

> +static const struct clk_div_table post_div_table_gcc_gpll0_out_odd[] =3D=
 {
> +	{ 0x2, 3 },
> +	{ }
> +};
> +
> +static struct clk_alpha_pll_postdiv gcc_gpll0_out_odd =3D {
> +	.offset =3D 0x0,
> +	.post_div_shift =3D 14,
> +	.post_div_table =3D post_div_table_gcc_gpll0_out_odd,
> +	.num_post_div =3D ARRAY_SIZE(post_div_table_gcc_gpll0_out_odd),

[Severity: Medium]
Can num_post_div including the trailing { } sentinel cause a divide-by-zero
in clk_alpha_pll_postdiv_fabia_recalc_rate()?

Both post_div_table_gcc_gpll0_out_even and post_div_table_gcc_gpll0_out_odd
omit a val =3D=3D 0 entry, while clk_alpha_pll_postdiv_fabia_recalc_rate() =
loops
up to pll->num_post_div and overwrites div without checking for zero.  If
PLL_USER_CTL leaves either post-divider field at 0, the loop matches the
{ 0, 0 } sentinel and divides parent_rate by 0, triggering UBSAN and
reporting 0 Hz on arm64.  Using ARRAY_SIZE(...) - 1 avoids matching the
sentinel.

[ ... ]

> +static const struct freq_tbl ftbl_gcc_qupv3_wrap0_s1_clk_src[] =3D {
> +	F(7372800, P_GCC_GPLL0_OUT_EVEN, 1, 384, 15625),
> +	F(14745600, P_GCC_GPLL0_OUT_EVEN, 1, 768, 15625),
> +	F(19200000, P_BI_TCXO, 1, 0, 0),
> +	F(29491200, P_GCC_GPLL0_OUT_EVEN, 1, 1536, 15625),
> +	F(32000000, P_GCC_GPLL0_OUT_EVEN, 1, 8, 75),
> +	F(48000000, P_GCC_GPLL0_OUT_EVEN, 1, 4, 25),
> +	F(64000000, P_GCC_GPLL0_OUT_EVEN, 1, 16, 75),
> +	F(75000000, P_GCC_GPLL0_OUT_EVEN, 4, 0, 0),
> +	F(80000000, P_GCC_GPLL0_OUT_EVEN, 1, 4, 15),
> +	F(96000000, P_GCC_GPLL0_OUT_EVEN, 1, 8, 25),
> +	F(100000000, P_GCC_GPLL0_OUT_MAIN, 6, 0, 0),
> +	{ }
> +};
> +
> +static struct clk_init_data gcc_qupv3_wrap0_s1_clk_src_init =3D {
> +	.name =3D "gcc_qupv3_wrap0_s1_clk_src",
> +	.parent_data =3D gcc_parent_data_0,
> +	.num_parents =3D ARRAY_SIZE(gcc_parent_data_0),
> +	.flags =3D CLK_SET_RATE_PARENT,
> +	.ops =3D &clk_rcg2_shared_ops,
> +};
> +
> +static struct clk_rcg2 gcc_qupv3_wrap0_s1_clk_src =3D {
> +	.cmd_rcgr =3D 0x27148,
> +	.mnd_width =3D 16,
> +	.hid_width =3D 5,
> +	.parent_map =3D gcc_parent_map_0,
> +	.freq_tbl =3D ftbl_gcc_qupv3_wrap0_s0_clk_src,
> +	.clkr.hw.init =3D &gcc_qupv3_wrap0_s1_clk_src_init,
> +};

[Severity: Low]
Should gcc_qupv3_wrap0_s1_clk_src and gcc_qupv3_wrap1_s1_clk_src use
ftbl_gcc_qupv3_wrap0_s1_clk_src instead of ftbl_gcc_qupv3_wrap0_s0_clk_src?

ftbl_gcc_qupv3_wrap0_s1_clk_src is defined right above and capped at 100 MHz
(matching register-compatible gcc-sm4450.c), whereas the s0 table allows up
to 120 MHz.  If Netrani SE1 shares the 100 MHz limit, clk_set_rate() can
overclock it when DFS is disabled.

[ ... ]

> +static struct clk_rcg2 gcc_sdcc1_apps_clk_src =3D {
> +	.cmd_rcgr =3D 0xb3010,
> +	.mnd_width =3D 8,
> +	.hid_width =3D 5,
> +	.parent_map =3D gcc_parent_map_3,
> +	.freq_tbl =3D ftbl_gcc_sdcc1_apps_clk_src,
> +	.clkr.hw.init =3D &(const struct clk_init_data) {
> +		.name =3D "gcc_sdcc1_apps_clk_src",
> +		.parent_data =3D gcc_parent_data_3,
> +		.num_parents =3D ARRAY_SIZE(gcc_parent_data_3),
> +		.flags =3D CLK_SET_RATE_PARENT,
> +		.ops =3D &clk_rcg2_shared_ops,
> +	},
> +};

[ ... ]

> +static struct clk_rcg2 gcc_sdcc1_ice_core_clk_src =3D {

[ ... ]

> +		.ops =3D &clk_rcg2_shared_ops,
> +	},
> +};

[ ... ]

> +static struct clk_rcg2 gcc_sdcc2_apps_clk_src =3D {

[ ... ]

> +		.ops =3D &clk_rcg2_shared_ops,
> +	},
> +};

[Severity: High]
Should gcc_sdcc1_apps_clk_src, gcc_sdcc1_ice_core_clk_src, and
gcc_sdcc2_apps_clk_src use clk_rcg2_shared_floor_ops instead of
clk_rcg2_shared_ops?

clk_rcg2_shared_ops rounds rates up (ceiling) and parks the RCG during prob=
e,
which overclocks eMMC and SD card requests above negotiated bus limits (for
example, 52 MHz rounds up to 100 MHz and 200 MHz rounds up to 384 MHz on
SDCC1), breaking storage initialization.  clk_rcg2_shared_floor_ops uses
floor rounding and leaves bootloader-configured rates unparked at probe, as
in gcc-sm4450.c.

[ ... ]

> +static struct clk_branch gcc_camera_sleep_clk =3D {
> +	.halt_reg =3D 0x36018,
> +	.halt_check =3D BRANCH_HALT,
> +	.clkr =3D {
> +		.enable_reg =3D 0x36018,
> +		.enable_mask =3D BIT(0),
> +		.hw.init =3D &(const struct clk_init_data) {
> +			.name =3D "gcc_camera_sleep_clk",
> +			.flags =3D CLK_IS_CRITICAL,
> +			.ops =3D &clk_branch2_ops,
> +		},
> +	},
> +};

[Severity: High]
Does marking gcc_camera_sleep_clk with CLK_IS_CRITICAL defeat .use_rpm =3D =
true
in gcc_netrani_desc?

Because qcom_cc_really_probe() enables runtime PM on the GCC device before
registering clocks, __clk_core_init() prepares CLK_IS_CRITICAL clocks via
clk_core_prepare() -> clk_pm_runtime_get().  That permanently pins
dev->power.usage_count >=3D 1 and prevents the CX power domain from collaps=
ing.
Enabling 0x36018 in gcc_netrani_critical_cbcrs[] instead (as gcc-sm4450.c
does) avoids holding a runtime PM reference.

[ ... ]

> +static struct clk_branch gcc_eusb3_0_clkref_en =3D {
> +	.halt_reg =3D 0x9c00c,
> +	.halt_check =3D BRANCH_HALT,
> +	.clkr =3D {
> +		.enable_reg =3D 0x9c00c,
> +		.enable_mask =3D BIT(0),
> +		.hw.init =3D &(const struct clk_init_data) {
> +			.name =3D "gcc_eusb3_0_clkref_en",
> +			.ops =3D &clk_branch2_ops,
> +		},
> +	},
> +};

[Severity: Medium]
Should gcc_eusb3_0_clkref_en (along with gcc_pcie_0_clkref_en,
gcc_ufs_0_clkref_en, gcc_ufs_pad_clkref_en, and gcc_usb3_0_clkref_en) use
BRANCH_HALT_DELAY instead of BRANCH_HALT?

These clkref_en registers have no CBCR_CLK_OFF status bit (compare
gcc-sm4450.c at the same offsets).  With BRANCH_HALT, clk_branch_wait() ski=
ps
the stabilization delay on enable and spins for 200 us before emitting a
WARN(1) on every disable.

[ ... ]

> +static struct clk_branch gcc_pcie_0_pipe_div2_clk =3D {
> +	.halt_reg =3D 0x7b094,
> +	.halt_check =3D BRANCH_HALT_VOTED,
> +	.clkr =3D {
> +		.enable_reg =3D 0x62010,
> +		.enable_mask =3D BIT(26),
> +		.hw.init =3D &(const struct clk_init_data) {
> +			.name =3D "gcc_pcie_0_pipe_div2_clk",

[Severity: High]
Should gcc_pcie_0_pipe_div2_clk use BRANCH_HALT_SKIP instead of
BRANCH_HALT_VOTED?

This clock is derived from the external PCIe PHY pipe clock, which is not
running yet when the PCIe controller enables it.  BRANCH_HALT_VOTED polls
CBCR_CLK_OFF in clk_branch_wait() on enable, triggering a WARN(1) and faili=
ng
clk_enable() with -EBUSY (compare gcc_pcie_0_pipe_clk above and
gcc-sm4450.c).

[ ... ]

> +static struct clk_regmap_div gcc_qupv3_wrap0_s5_div_clk_src =3D {
> +	.reg =3D 0x2774c,

[ ... ]

> +static struct clk_branch gcc_qupv3_wrap0_qspi0_clk =3D {
> +	.halt_reg =3D 0x27744,

[ ... ]

> +static struct clk_regmap_div gcc_qupv3_wrap1_s5_div_clk_src =3D {
> +	.reg =3D 0x28744,

[ ... ]

> +static struct clk_branch gcc_qupv3_wrap1_qspi0_clk =3D {
> +	.halt_reg =3D 0x28748,

[Severity: Medium]
Are the register offsets for wrap0 and wrap1 s5_div_clk_src and qspi0_clk
consistent with the hardware?

All other QUPV3 wrapper 0 and wrapper 1 registers follow an exact +0x1000
stride, but here wrapper 0 places qspi0_clk at +0x744 and s5_div_clk_src at
+0x74c, while wrapper 1 reverses them with s5_div_clk_src at +0x744 and
qspi0_clk at +0x748.  If one wrapper has swapped offsets, s5_div_clk_src
reads the wrong register for rate calculation and qspi0_clk polls the wrong
halt_reg.

[ ... ]

> +	[GCC_USB3_PRIM_PHY_PIPE_CLK_SRC] =3D &gcc_usb3_prim_phy_pipe_clk_src.cl=
kr,
> +	[GCC_VIDEO_THROTTLE_CORE_CLK] =3D &gcc_video_throttle_core_clk.clkr,
> +};

[Severity: Medium]
Does omitting GCC_VIDEO_XO_CLK (ID 139) at the end of gcc_netrani_clocks[]
break DT lookups for that clock?

Because GCC_VIDEO_THROTTLE_CORE_CLK (138) is the highest index in the array,
ARRAY_SIZE(gcc_netrani_clocks) is 139 instead of 140.  Unlike the six lower
omitted CBCR IDs (which return a dummy NULL clock), looking up
GCC_VIDEO_XO_CLK hits idx >=3D max(cc->num_rclks, cc->num_clk_refs) in
qcom_cc_clk_hw_get() and fails with -EINVAL.  Adding
[GCC_VIDEO_XO_CLK] =3D NULL sizes the table to cover all exported IDs.

[ ... ]

> +static struct platform_driver gcc_netrani_driver =3D {
> +	.probe =3D gcc_netrani_probe,
> +	.driver =3D {
> +		.name =3D "gcc-netrani",
> +		.of_match_table =3D gcc_netrani_match_table,
> +	},
> +};

[Severity: Medium]
Can unbinding and rebinding gcc-netrani via sysfs cause a NULL pointer
dereference in __clk_register()?

The driver registers file-scope static clk_hw structs and mutable DFS
clk_init_data structs without setting .suppress_bind_attrs =3D true.  During
the first probe, __clk_register() clears hw->init to NULL and
clk_rcg2_enable_dfs() mutates the DFS init structs and clears rcg->freq_tbl,
so a subsequent rebind immediately dereferences NULL init->name.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-netrani-cl=
ock-v1-0-72194960bb04@krgm.moe?part=3D2
