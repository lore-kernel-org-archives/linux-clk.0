Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535587;
	b=ziuc7DauhE5wyzLnRGqj/w2FeLrPoJDRuKLt62eau5GhqsEnICvU91Hb0c3kQ86lR0UO
	 E8fRgvONf9FLymeVhqQoxE+s1PTLaGxfHD744+MU1bQiie0MswzTmw9goXFiSqVP+360/
	 C6GbWpC2kxjrXFiE0hiETbz20tkINDU+DoriS0hAhSfW2GWXakn9FBRoIbClrkF9vGXQL
	 Sm+4q5pfZmRF7yY9yCjPVcLoHYZ/UIz7zpbgeYUCuFyAQktzMyVXGM0/Vf0WRr9sSTRi4
	 juBqe8wjPXDiZsBAVRDm6n8RIVy+QJG7bbSfN9yaZ2zvtkTRRQlAISMu1tAeZPcXOxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535587;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=R3RqkSnaP777XYepCFGEVb3m6F0S6f6dErdZgZbF5To=;
	b=bJ8hoDiI3HJTp8PUV1LNeIQbyETzj7hqpoEEaSRneVoKyWyMoG8DaeNXFiJ0kSJx8EnO
	 iFss7jwRM/L9T4Wx30sa5KWuLHGWg99H1PBjoiSUid9MHVYqk9AjgeoMM945qUWBpLxKW
	 J5z/KrmppHpHZYBLfjF9wCdJxj3MOBeC3bOVhwpLsBpTFd7uymttCYSJbIIqPHS43Bm7v
	 XtlI72aESKfAWKfeioG/s7VUhJ4pIueozocVt0/Ao+9v0h8Myy9nuRzDgiSG6rSmBJOuL
	 f9pfh6N9U/KXmDM9kHX6MNSi0w3AeV87ujhGnaC/exuJD4cMHDiGRhfEt8/mQB4sasw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvKcTdt1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD53606A31F;
	Sun,  6 Dec 2026 05:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvKcTdt1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1731B1F0092B;
	Sun,  6 Dec 2026 05:39:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796535587;
	bh=R3RqkSnaP777XYepCFGEVb3m6F0S6f6dErdZgZbF5To=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hvKcTdt1XWiWFrG3Q8Vklj/lmKxdLtGWPW1V3RHIICO+tBaisJzJKwFLlSj4nC5bM
	 SUG9ie/Ls4pceIC4ZzbTEf2KWP3+AQRUDpfTrFegayryH4I1Aw/L/v4sPSsokhkWgo
	 CpFSxIJ3ZaUpV8XyxBarhr2YPVaenWAC0hNxd41a0B6hPZWkG6W1WpIUwmO4+bzofv
	 FLiBhxU0qcFNChcYJALpcNAGayLo9G6xJXxu/8u27CZqR9IbDgkZJ5VwVUoC9D+5jx
	 VmyraSRdyEpkg2QaKzxSGJMGsPKZ6GBZ5OuOuoYlWRAXuoqFf/ZTmkWPuOz8BEk9Ux
	 IUS7xyx8Sip/g==
Message-ID: <sashiko-outbox-252186@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 2/8] clk: qcom: Add Global Clock Controller (GCC)
 driver for SM7250
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sreeshankar K" <sreeshankar0910@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206-sm7250-v18-2-954befb935bb@gmail.com>
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
 <20261206-sm7250-v18-2-954befb935bb@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 05:39:46 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] clk: qcom: gcc-sm7250: wrong ops on
  gcc_ufs_phy_unipro_core_clk_src
- [Low] clk: qcom: gcc-sm7250: open-coded subsys_initcall boilerplate
- [Low] clk: qcom: gcc-sm7250: gcc_cpuss_ahb_clk_src omits GPLL0 parents
- [Low] clk: qcom: gcc-sm7250: omit 0xf050 mock_utmi post-divider
--

commit a292a885f0973b1b98e878a0415d7b0876f4775c
Author: Sreeshankar K <sreeshankar0910@gmail.com>

clk: qcom: Add Global Clock Controller (GCC) driver for SM7250

This commit adds the Global Clock Controller (GCC) driver for the
Qualcomm SM7250 SoC, registering its PLLs, RCGs, branch clocks, GDSCs,
and resets.

> diff --git a/drivers/clk/qcom/gcc-sm7250.c b/drivers/clk/qcom/gcc-sm7250.c
> new file mode 100644
> index 0000000000000..a2c65546ac2da
> --- /dev/null
> +++ b/drivers/clk/qcom/gcc-sm7250.c
> @@ -0,0 +1,2277 @@

[ ... ]

> +static const struct parent_map gcc_parent_map_0_ao[] =3D {
> +	{ P_BI_TCXO, 0 },
> +};
> +
> +static const struct clk_parent_data gcc_parent_data_0_ao[] =3D {
> +	{ .index =3D DT_BI_TCXO_AO },
> +};

[ ... ]

> +static struct clk_rcg2 gcc_cpuss_ahb_clk_src =3D {
> +	.cmd_rcgr =3D 0x48010,
> +	.mnd_width =3D 0,
> +	.hid_width =3D 5,
> +	.parent_map =3D gcc_parent_map_0_ao,
> +	.freq_tbl =3D ftbl_gcc_cpuss_ahb_clk_src,
> +	.clkr.hw.init =3D &(const struct clk_init_data){
> +		.name =3D "gcc_cpuss_ahb_clk_src",
> +		.parent_data =3D gcc_parent_data_0_ao,
> +		.num_parents =3D ARRAY_SIZE(gcc_parent_data_0_ao),
> +		.flags =3D CLK_SET_RATE_PARENT,
> +		.ops =3D &clk_rcg2_ops,
> +	},
> +};

[Severity: Low]
Should gcc_cpuss_ahb_clk_src reuse gcc_parent_map_0 and include gpll0 and
gpll0_out_even in gcc_parent_data_0_ao?

Because num_parents is 1, __clk_init_parent() skips clk_rcg2_get_parent()
and unconditionally binds the clock to bi_tcxo_ao.  If firmware leaves
CPUSS AHB running from GPLL0, clk_rcg2_recalc_rate() will divide 19.2 MHz
by the hardware divider and report the wrong rate.  Sibling GCC drivers
such as gcc-sm8250.c reuse gcc_parent_map_0 and list both GPLL0 parents
in gcc_parent_data_0_ao, which also avoids duplicating gcc_parent_map_2.

[ ... ]

> +static struct clk_rcg2 gcc_ufs_phy_unipro_core_clk_src =3D {
> +	.cmd_rcgr =3D 0x77084,
> +	.mnd_width =3D 0,
> +	.hid_width =3D 5,
> +	.parent_map =3D gcc_parent_map_0,
> +	.freq_tbl =3D ftbl_gcc_ufs_phy_unipro_core_clk_src,
> +	.clkr.hw.init =3D &(const struct clk_init_data){
> +		.name =3D "gcc_ufs_phy_unipro_core_clk_src",
> +		.parent_data =3D gcc_parent_data_0,
> +		.num_parents =3D ARRAY_SIZE(gcc_parent_data_0),
> +		.ops =3D &clk_rcg2_ops,
> +	},
> +};

[Severity: Medium]
Should gcc_ufs_phy_unipro_core_clk_src use clk_rcg2_shared_ops like the
other UFS PHY RCGs under ufs_phy_gdsc?

With clk_rcg2_ops, this GPLL0-sourced RCG is not parked on the safe XO
source at registration or disable, which can leave it stuck and wedge
ufs_phy_gdsc on power-domain transitions.  In addition, ufshcd_init_clocks()
calls clk_set_rate() before enabling UFS clocks, which can fail with
-EBUSY when clk_rcg2_ops tries to update the unparked RCG directly.

[ ... ]

> +static struct clk_branch gcc_usb30_prim_mock_utmi_clk =3D {
> +	.halt_reg =3D 0xf01c,
> +	.halt_check =3D BRANCH_HALT,
> +	.clkr =3D {
> +		.enable_reg =3D 0xf01c,
> +		.enable_mask =3D BIT(0),
> +		.hw.init =3D &(const struct clk_init_data){
> +			.name =3D "gcc_usb30_prim_mock_utmi_clk",
> +			.parent_hws =3D (const struct clk_hw*[]) {
> +				&gcc_usb30_prim_mock_utmi_clk_src.clkr.hw,
> +			},
> +			.num_parents =3D 1,
> +			.flags =3D CLK_SET_RATE_PARENT,
> +			.ops =3D &clk_branch2_ops,
> +		},
> +	},
> +};

[Severity: Low]
Is gcc_usb30_prim_mock_utmi_clk missing the read-only post-divider at
offset 0xf050 between gcc_usb30_prim_mock_utmi_clk_src and this branch?

Other GCC drivers sharing this 0xf000..0xf080 USB30_PRIM register layout
(such as gcc-sm8250.c and gcc-sc7280.c) model a clk_regmap_div at 0xf050
with clk_regmap_div_ro_ops as the parent of gcc_usb30_prim_mock_utmi_clk.
If hardware or firmware sets a non-unity divider there, omitting it causes
this clock to misreport its rate and ignore the divider during rate
propagation.

[ ... ]

> +static int __init gcc_sm7250_init(void)
> +{
> +	return platform_driver_register(&gcc_sm7250_driver);
> +}
> +subsys_initcall(gcc_sm7250_init);
> +
> +static void __exit gcc_sm7250_exit(void)
> +{
> +	platform_driver_unregister(&gcc_sm7250_driver);
> +}
> +module_exit(gcc_sm7250_exit);

[Severity: Low]
This isn't a bug, but the init/exit boilerplate can be replaced with
subsys_platform_driver(gcc_sm7250_driver), matching the rest of the
Qualcomm clock drivers after commit 256a98c69673 ("clk: qcom: convert
drivers over to use subsys_platform_driver()").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-sm7250-v18=
-0-954befb935bb@gmail.com?part=3D2
