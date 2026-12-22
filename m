Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911866;
	b=lvZqGsVVNNpgMkmgK6B4mrlnV8ZxDhR3niIqGVMVMwR8REVHOz/hKNaKXGoLdcvlBlIS
	 5V0dCfVLaaq8AZAfUMzSdFHjJ+0gqBL4jesevPm85zKtHPaOO/YUE3MgqiVPSHGBnI59Y
	 Y51h6gFZ3p/PiRiQ+IxHszCHSYXaNt+D7zCVlsrdZdLRW352NJ1ng0MS5KrP+DmORfXC2
	 /55E8+8+Uc5jSPIsCUDzMZ65E5uSqZTMLg1+hW5eLUzsCFt2Z21iJ4DtYwPe24ugywawU
	 4IfRPj5GxFlZVIvNF6NXpK7gWVX7tJWviFZ8yzL3PKLrJI97DvXYaqCMLc+7bO0F8Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911866;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uZNf0Kc2hEViRALkTe8bKw/41YkNCjGIMqUSI0eIgE4=;
	b=hgNr8doG2Ke82JiYIUCLZXbCUvGm0hITwTVo9Wk0V+YC+rjyb7FnVmw5xrXoAzXmfd1C
	 feIgSYoorHi7siqDLdTY79Jcd4AB1zVomLYRqqNwnXyT2tQmkv2UYCOr/K0OAnUOmnbaG
	 FScq9vlmfZPZ2H7a1E5BrxBtTUZzfDd78IAVTVOn3Ccv/OdZkwVQvw9lkXFvBHeAQjR2g
	 5yOXZrApoixbB/eRZHOztwa3FfyeiBzg5S7aADUhFcD+bitliGDxvSpK+QCub1VtpwRal
	 X20f/+DlHPz4d/LWF/DkMvWFHj1zxhMLAXQTk6t5PutTJ0yW0XErs1+OgBdZHT8kMqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H/Wtxd8K";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE9E606A31A;
	Tue, 22 Dec 2026 03:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/Wtxd8K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 001BB1F000D9;
	Tue, 22 Dec 2026 03:57:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797911866;
	bh=uZNf0Kc2hEViRALkTe8bKw/41YkNCjGIMqUSI0eIgE4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H/Wtxd8KWm1ZPFvn3/fn3YvUVxAZE33erzHi9iLUy/V1PMDgXxpH/VoZrO/Dmwy08
	 Rqprn1sAN/KsSBZYHeIbhMvHIrggiQfPAogjuHx5D9IHgKo1lfcfdCkoFSxrvzgp9x
	 Ysrvo+9h40FsSuUu4DR2AOFH8zGnap9a/GWaaUY8BlxXYG4co0oLHYNX7brbHK8nDT
	 kogArn15g6lruxAWvAuTdF4aNf/4rCnydAlZnFLvzSS2hIpXbRPkww/3EDAYCXwzpK
	 eePn6W2uFuqvTkrJZyrTuitJHnEYF4SbH6vW8WouoSEgqWiLv7zZ+YdWDAmLOT8I2P
	 VQUGKzSICw7cA==
Message-ID: <sashiko-outbox-283732@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/5] clk: qcom: Add Global Clock controller (GCC)
 driver for Camano
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aditya Choudhury" <mail@inferno0230.in>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-camano-clk-v3-2-da92da0af85d@inferno0230.in>
References: <20261222-camano-clk-v3-0-da92da0af85d@inferno0230.in>
 <20261222-camano-clk-v3-2-da92da0af85d@inferno0230.in>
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
Date: Tue, 22 Dec 2026 03:57:45 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] clk: qcom: gcc-camano: missing suppress_bind_attrs crashes on
  rebind
- [High] clk: qcom: gcc-camano: PCIe pipe_div2 clocks use
  BRANCH_HALT_VOTED
- [High] clk: qcom: gcc-camano: UFS/USB3 PHY muxes lack
  clk_regmap_phy_mux_ops
- [Low] clk: qcom: gcc-camano: sentinel in num_post_div causes divide by
  zero
--

commit 8f8656813ff12ea9a3a0ae1cd17fe53f78e5d368
Author: Aditya Choudhury <mail@inferno0230.in>

clk: qcom: Add Global Clock controller (GCC) driver for Camano

This commit adds the Global Clock Controller (GCC) driver for Qualcomm
Camano (SM7550) platforms, along with its Kconfig and Makefile entries.

> diff --git a/drivers/clk/qcom/gcc-camano.c b/drivers/clk/qcom/gcc-camano.c
> new file mode 100644
> index 0000000000000..0cd6723d87914
> --- /dev/null
> +++ b/drivers/clk/qcom/gcc-camano.c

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

[Severity: Low]
Can gcc_gpll0_out_even trigger a divide by zero in
clk_alpha_pll_postdiv_fabia_recalc_rate()?

num_post_div counts the trailing { 0, 0 } sentinel needed by
divider_determine_rate(), and there is no preceding { 0x0, 1 } entry.  If
the post-divider register field reads 0, recalc_rate matches the sentinel,
sets div to 0, and divides parent_rate by zero.

Setting num_post_div to ARRAY_SIZE(post_div_table_gcc_gpll0_out_even) - 1
or adding a { 0x0, 1 } entry before the sentinel would avoid matching the
terminator.

[ ... ]

> +static struct clk_regmap_mux gcc_ufs_phy_rx_symbol_0_clk_src =3D {
> +	.reg =3D 0x77064,
> +	.shift =3D 0,
> +	.width =3D 2,
> +	.parent_map =3D gcc_parent_map_11,
> +	.clkr =3D {
> +		.hw.init =3D &(const struct clk_init_data){
> +			.name =3D "gcc_ufs_phy_rx_symbol_0_clk_src",
> +			.parent_data =3D gcc_parent_data_11,
> +			.num_parents =3D ARRAY_SIZE(gcc_parent_data_11),
> +			.ops =3D &clk_regmap_mux_closest_ops,
> +		},
> +	},
> +};
> +
> +static struct clk_regmap_mux gcc_ufs_phy_rx_symbol_1_clk_src =3D {
> +	.reg =3D 0x770e0,
> +	.shift =3D 0,
> +	.width =3D 2,
> +	.parent_map =3D gcc_parent_map_12,
> +	.clkr =3D {
> +		.hw.init =3D &(const struct clk_init_data){
> +			.name =3D "gcc_ufs_phy_rx_symbol_1_clk_src",
> +			.parent_data =3D gcc_parent_data_12,
> +			.num_parents =3D ARRAY_SIZE(gcc_parent_data_12),
> +			.ops =3D &clk_regmap_mux_closest_ops,
> +		},
> +	},
> +};
> +
> +static struct clk_regmap_mux gcc_ufs_phy_tx_symbol_0_clk_src =3D {
> +	.reg =3D 0x77054,
> +	.shift =3D 0,
> +	.width =3D 2,
> +	.parent_map =3D gcc_parent_map_13,
> +	.clkr =3D {
> +		.hw.init =3D &(const struct clk_init_data){
> +			.name =3D "gcc_ufs_phy_tx_symbol_0_clk_src",
> +			.parent_data =3D gcc_parent_data_13,
> +			.num_parents =3D ARRAY_SIZE(gcc_parent_data_13),
> +			.ops =3D &clk_regmap_mux_closest_ops,
> +		},
> +	},
> +};
> +
> +static struct clk_regmap_mux gcc_usb3_prim_phy_pipe_clk_src =3D {
> +	.reg =3D 0x3906c,
> +	.shift =3D 0,
> +	.width =3D 2,
> +	.parent_map =3D gcc_parent_map_14,
> +	.clkr =3D {
> +		.hw.init =3D &(const struct clk_init_data){
> +			.name =3D "gcc_usb3_prim_phy_pipe_clk_src",
> +			.parent_data =3D gcc_parent_data_14,
> +			.num_parents =3D ARRAY_SIZE(gcc_parent_data_14),
> +			.ops =3D &clk_regmap_mux_closest_ops,
> +		},
> +	},
> +};

[Severity: High]
Should these four UFS and USB3 PHY muxes use struct clk_regmap_phy_mux
with clk_regmap_phy_mux_ops instead of clk_regmap_mux_closest_ops?

clk_regmap_mux_closest_ops has no enable or disable callbacks, and the
UFS and USB3 drivers never call clk_set_parent() on these muxes.  Without
clk_regmap_phy_mux_ops to select the PHY clock on enable and park on XO
on disable, UFS and USB3 PHY bring-up and GDSC power transitions can
fail.

[ ... ]

> +static struct clk_branch gcc_pcie_0_pipe_div2_clk =3D {
> +	.halt_reg =3D 0x6b098,
> +	.halt_check =3D BRANCH_HALT_VOTED,
> +	.clkr =3D {
> +		.enable_reg =3D 0x52010,
> +		.enable_mask =3D BIT(26),

[ ... ]

> +static struct clk_branch gcc_pcie_1_pipe_div2_clk =3D {
> +	.halt_reg =3D 0x8d0a4,
> +	.halt_check =3D BRANCH_HALT_VOTED,
> +	.clkr =3D {
> +		.enable_reg =3D 0x52010,
> +		.enable_mask =3D BIT(27),

[Severity: High]
Should gcc_pcie_0_pipe_div2_clk and gcc_pcie_1_pipe_div2_clk use
BRANCH_HALT_SKIP instead of BRANCH_HALT_VOTED?

qmp_pcie_power_on() enables both pipe and pipediv2 clocks before
deasserting nocsr_reset and starting the PHY PIPE clock.  Because these
branches have no hwcg_reg and use BRANCH_HALT_VOTED, clk_branch_wait()
polls the halt bit, warns that the clock status is stuck at 'off', and
returns -EBUSY, aborting PCIe PHY power-on.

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

qcom_cc_probe() registers the file-scope static clk_regmap, DFS clk_rcg2,
and gdsc structs directly, and __clk_register() clears hw->init to NULL
on the first probe.  Unbinding and rebinding the device via sysfs causes
__clk_register() to dereference NULL init->name and crash the kernel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-camano-clk=
-v3-0-da92da0af85d@inferno0230.in?part=3D2
