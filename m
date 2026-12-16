Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390238;
	b=NXZ52xlotGZiKD8ykdHK3S9XLOJFJFuBrTpSTdET6lBE9VB+cty0RYDHlp6YwdTzWg+b
	 rZElGMsmW4Hmbt3ePbzNKj4eUrHcqVql7TppjeyTn/r2znHbSVu36+e7PuYpeYQ8DWv1o
	 tWEBP7PiCN+8Lxks69PZJH9/aNOc7Ru+wM2U1x5YSYIONqQpwSFW41lzkQqTSQC+jHJU0
	 huvVGOZEYub1MhyYEk02KH9HT1HeLz9h/FPrUbtEd382PRYeuNUt0MForAj+t9shIIbvu
	 l6nrT6UFdoxDReWBFNW77EP4Yoiaj37RiExlLZxwzGbslItkOXE0uSk+tSpNI9Wk4tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390238;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=diLcHbFvINZasoJfGMkgWdl9RATMELWjLZtNRLTXGIc=;
	b=IQwAC7r2IDoGAf04sbdk/iiA6hFQF49zRhE79qyp3QsNWyjn85ds5zZwQ2M6omeFCUZY
	 05MhwPRBHzj7j8G4HM2hSvRUgO9iqe6ZIajogHqeKD5lzaLmRSSUvQwZO5zmj8gnLWrlr
	 +9F6ZATF+5Ah7riS9ULbAhyo4pDHcT7zJd56gACu2GdXeIdatgh2VdspWBBrJtcHduJjj
	 kSWzY3b3bncq9kctPHzsmIjkQBNwJeid56kkmZ0IQZ8L+9dY+ij2cfpBgPsh120In5Z0R
	 mbwr1VZMZrovOLftT2Ad+4BfLzioJSx2dZ3fHHCSOScuXQ2ifkHSD1Lt0aju0wmu9bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JON3REKx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E280606A31D;
	Wed, 16 Dec 2026 03:03:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JON3REKx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67AB11F00936;
	Wed, 16 Dec 2026 03:03:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797390237;
	bh=diLcHbFvINZasoJfGMkgWdl9RATMELWjLZtNRLTXGIc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JON3REKx0af3vXOlpNUtVPYae7PB4nK+Vdwm/m0xww6bbuhPmp/pOADmlU4JVmFtQ
	 37ssiplBlwRmR/hUrbJ1HHow/1X5arD99PThrF8W7dKuStmj59YiKKlbxRovfu33F9
	 SexlSc96I7I1AZXSvDGMgSOcvKwIQ80DCuZ7USySIZrAw+inJHBxQs4ZLJzraHxgor
	 voQofDeRRqo1U8j2zpeL4CIr4DX/si0U0XUxRp2TwBvFJVlpNS+buETviE9TUxd/Dx
	 DVkzpSnwe2FCi1TWVmr/vaqAnjbLapzrZ04avu3KZBn54IexaDkZGpnykFU90obhft
	 IjirUPfubv0dQ==
Message-ID: <sashiko-outbox-271929@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 7/9] clk: realtek: Add RTD1625-CRT clock controller
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yu-Chun Lin" <eleanor.lin@realtek.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216024639.3411373-8-eleanor.lin@realtek.com>
References: <20261216024639.3411373-1-eleanor.lin@realtek.com>
 <20261216024639.3411373-8-eleanor.lin@realtek.com>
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
Date: Wed, 16 Dec 2026 03:03:57 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] clk: realtek: static clk_hw->init cleared in rtk_clk_probe()
  breaks retry
- [Medium] clk: realtek: clk_en_acpu gate bit index mismatches DT ID
  RTD1625_CRT_CLK_EN_ACPU
- [Medium] clk: realtek: missing CLK_SET_RATE_PARENT on clk_en_npu and
  clk_en_npu_mipi_csi
- [Medium] clk: realtek: sparse NULL holes in rtd1625_crt_hw_data return
  dummy clocks
- [Low] clk: realtek: wrong phase accessor macro used on pll_emmc in
  pll_emmc_vp0/vp1
--

commit 497e09ce859e7aafa172de85251cb556c62e12be
Author: Cheng-Yu Lee <cylee12@realtek.com>

clk: realtek: Add RTD1625-CRT clock controller driver

This commit adds the CRT domain clock controller driver for the Realtek
RTD1625 SoC, exposing its PLLs, muxes, fixed factors, and clock gates, and
registering an auxiliary device for the shared reset controller.

> diff --git a/drivers/clk/realtek/clk-rtd1625-crt.c b/drivers/clk/realtek/=
clk-rtd1625-crt.c
> new file mode 100644
> index 0000000000000..db113f1639bbc
> --- /dev/null
> +++ b/drivers/clk/realtek/clk-rtd1625-crt.c

[ ... ]

> +static struct rtk_clk_regmap_pll_mmc pll_emmc =3D {
> +	.pll_ofs        =3D 0x1f0,
> +	.ssc_dig_ofs    =3D 0x6b0,
> +	.clkr.hw.init   =3D CLK_HW_INIT_HW("pll_emmc", &pll_emmc_ref.hw, &rtk_c=
lk_pll_mmc_ops, 0),
> +};
> +
> +static struct rtk_clk_pll_mmc_phase pll_emmc_vp0 =3D {
> +	.clkr.hw.init =3D CLK_HW_INIT_HW("pll_emmc_vp0",
> +				       &__rtk_clk_regmap_pll_mmc_phase_hw(&pll_emmc),
> +				       &rtk_clk_pll_mmc_phase_ops, 0),
> +	.pll_mmc =3D &pll_emmc,
> +	.phsel_mask =3D GENMASK(7, 3),
> +};
> +
> +static struct rtk_clk_pll_mmc_phase pll_emmc_vp1 =3D {
> +	.clkr.hw.init =3D CLK_HW_INIT_HW("pll_emmc_vp1",
> +				       &__rtk_clk_regmap_pll_mmc_phase_hw(&pll_emmc),
> +				       &rtk_clk_pll_mmc_phase_ops, 0),
> +	.pll_mmc =3D &pll_emmc,
> +	.phsel_mask =3D GENMASK(12, 8),
> +};

[Severity: Low]
Should pll_emmc_vp0 and pll_emmc_vp1 use
__rtk_clk_regmap_pll_mmc_hw(&pll_emmc) instead of
__rtk_clk_regmap_pll_mmc_phase_hw(&pll_emmc)?

pll_emmc is a struct rtk_clk_regmap_pll_mmc rather than a struct
rtk_clk_pll_mmc_phase.  Both macros expand to the same untyped expression
today, so there is no runtime impact, but converting the macros to type-safe
helpers or changing the struct layout would break this.

[ ... ]

> +static RTK_CLK_REGMAP_GATE_HW(clk_en_jpeg, &clk_sysh.hw, 0, 0x58, 4, 1);
> +static RTK_CLK_REGMAP_GATE_HW(clk_en_acpu, &__rtk_clk_regmap_pll_hw(&pll=
_acpu),
> +			      CLK_SET_RATE_PARENT, 0x58, 6, 1);

[Severity: Medium]
Is bit 6 at offset 0x58 the right hardware gate for clk_en_acpu?

In include/dt-bindings/clock/realtek,rtd1625-clk.h, RTD1625_CRT_CLK_EN_ACPU
is ID 33, placed before RTD1625_CRT_CLK_EN_JPEG (ID 34).  All other 87 CRT
gates follow bit_idx =3D=3D (DT_ID % 16) * 2, which would place ID 33 at 0x=
58
bit 2 rather than bit 6 (slot 35).

If the hardware places the ACPU gate at bit 2, enabling or disabling
clk_en_acpu will toggle the wrong hardware gate and leave the ACPU gate
uncontrolled.

[ ... ]

> +static RTK_CLK_REGMAP_GATE_HW(clk_en_npu, &clk_npu.hw, 0, 0x8c, 12, 1);

[ ... ]

> +static RTK_CLK_REGMAP_GATE_HW(clk_en_npu_mipi_csi, &clk_npu_mipi_csi.hw,=
 0, 0x894, 26, 1);

[Severity: Medium]
Should clk_en_npu and clk_en_npu_mipi_csi set CLK_SET_RATE_PARENT?

Both intermediate 1:1 parents (clk_npu and clk_npu_mipi_csi) set
CLK_SET_RATE_PARENT to propagate rate changes up to pll_npu, and the other
gates under programmable PLLs in this driver do the same.  With flags set to
0, clk_set_rate() on RTD1625_CRT_CLK_EN_NPU or RTD1625_CRT_CLK_EN_NPU_MIPI_=
CSI
silently returns 0 without changing pll_npu's frequency.

[ ... ]

> +static struct clk_hw_onecell_data rtd1625_crt_hw_data =3D {
> +	.num =3D RTD1625_CRT_CLK_MAX,
> +	.hws =3D {
> +		[RTD1625_CRT_CLK_EN_MISC]       =3D &__rtk_clk_regmap_gate_hw(&clk_en_=
misc),

[Severity: Medium]
Can looking up an unpopulated index in rtd1625_crt_hw_data return a NULL
dummy clock instead of ERR_PTR(-ENOENT)?

rtd1625_crt_hw_data has 174 slots but populates 111 of them, leaving 63 NULL
holes (including 21 defined DT binding IDs such as RTD1625_CRT_CLK_EN_DIP).
rtk_clk_probe() skips NULL entries and registers of_clk_hw_onecell_get()
directly on this table.

When a consumer looks up one of those IDs via clk_get(),
of_clk_hw_onecell_get() returns NULL, which clk_get() treats as a valid
dummy clock.  Drivers checking IS_ERR(clk) then proceed with a NULL clock,
making clk_prepare_enable() a no-op and clk_get_rate() return 0.

Using a custom get_hw callback that returns ERR_PTR(-ENOENT) for NULL slots,
or filling unused slots with ERR_PTR(-ENOENT) and skipping IS_ERR_OR_NULL()
during registration, would match the CCF provider contract.

[ ... ]

> +static const struct rtk_clk_desc rtd1625_crt_desc =3D {
> +	.clk_data  =3D &rtd1625_crt_hw_data,
> +	.clks      =3D rtd1625_crt_regmap_clks,
> +	.num_clks  =3D ARRAY_SIZE(rtd1625_crt_regmap_clks),
> +	.aux_name  =3D "rtd1625_crt_rst",
> +};
> +
> +static int rtd1625_crt_probe(struct platform_device *pdev)
> +{
> +	const struct rtk_clk_desc *desc;
> +
> +	desc =3D device_get_match_data(&pdev->dev);
> +	if (!desc)
> +		return -EINVAL;
> +
> +	return rtk_clk_probe(pdev, desc);
> +}

[Severity: Medium]
Does passing file-scope static clk_hw structs into rtk_clk_probe() crash on=
 a
deferred probe retry?

On the first probe, devm_clk_hw_register() -> __clk_register() clears
hw->init to NULL.  If devm_of_clk_add_hw_provider() later returns
-EPROBE_DEFER via of_clk_set_defaults() (when a DT assigned-clocks entry
points to an unprobed provider), devres unwinds without restoring hw->init.

On the next probe attempt, __clk_register() dereferences hw->init->name and
panics with a NULL pointer dereference.  Allocating per-instance clock data
or preserving the clk_init_data pointers would avoid breaking retries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216024639.3411=
373-1-eleanor.lin@realtek.com?part=3D7
