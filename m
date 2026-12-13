Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157311;
	b=BErGrz5PjYjP0WVnbbRQJEwVlx6yjwEvg8EADVbIlVRHWW7kA9LkrcnmkHjcwftjLRQa
	 JLreeLBvn39o6vqQG2UjE0elE9JLC2Ac2KsFTKDUw5YCM5GXZEWrQS6zqeV4+tEtbTOJ5
	 bppc4/58OxsU5V5UgAEIbEitT/VSkfZ9bnslhGtQNUVLm1Uxw9qG1O24HcYrQ7fwcy+pq
	 6EDEEpVYIk4XRDydpAL50z+ncNSXoXsWFixDZlyl6BthLqq/a6E0WAY9Pdo9e5bZA7Rm4
	 uu0mF4qI4adlBMrI2XpIWfQK47+353vHm6m9XQdJOyrLjbeg63eNQk3erMHHlva5vaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157311;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=txK2htXotrS2VgfRUI/R3ozO3AqfuH41vy+6oIRxLho=;
	b=uPmAUV71G33bNN2WfhPtt/ZGLDIE8I6vQvIIcxr0F4YYXkK8JksplJbpb/6T0x0OTWqw
	 nDTnyRQ1DhSAJj4QM5OejY9lSlIrOYTcCwdUDZ6vFlEulPKiUlC6H19RvzNb+jJFQG7HO
	 YgFkV1qT6SpoWnJWVQh1mh95v027D+o0W9SL/owsLXP/3A99xbnWCRQEACo/TrIJHfhWU
	 XVIr38WeBeAyjXIq7D5y0XOJrAP9KbgAH79fS0CMpfxIboqbtwBavg1PyDjP//dM6t6m2
	 As+fXU7+X5L+ZJSw+/29134GokwQsfPbukpdkCSuVo2r5dCaAx672m0H6ESwmStSB0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y/9rpae3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE37606A684;
	Sun, 13 Dec 2026 10:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/9rpae3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA0521F00936;
	Sun, 13 Dec 2026 10:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797157311;
	bh=txK2htXotrS2VgfRUI/R3ozO3AqfuH41vy+6oIRxLho=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y/9rpae3xGRWUulqvHSrsh2qG3VKjd9oU2gAwOPkhzWnoufNFEVYPEeRn4ugOfkdG
	 gvst3i6AXZbRbic3UtThqJWDFvc4UyRd2b09wEMJ8XgU+vzdMCbM3bxnjlo5KPQi9t
	 oLYCh4atOIcbCwPCyuF4kvDZY5HBDecLCRBnGjys218XY9l+VG1CynebuKbA1gnuRL
	 QJN+MpKuz+6K3c6dVAoGaX6AY9P3Qcg5yHFrqL7b2W7+z2CM6KfALkomKDTyBtrwQU
	 c3Gzsth6fulDsfu+p2FZ+Myzyz7o9ggGPhga+4X+huYgsLOL3mvhW+i9B/jN03XZ+X
	 W8oUb20KYdGJQ==
Message-ID: <sashiko-outbox-266627@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 12/22] clk: meson: t7: add the video, VPU and HDMI
 TX clocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-13-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-13-tanure@linux.com>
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
Date: Sun, 13 Dec 2026 10:21:50 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] clk: meson: t7: t7_vclk_div and t7_vclk omit VCLK enable and
  reset bits
- [Medium] clk: meson: t7: HDMI_VID_PLL_CLK_DIV 0x204 exceeds 0x1c8 DT
  regmap window
- [Medium] clk: meson: t7: single-parent T7_HDMITX_OUT muxes never read
  or write HW
--

commit b23252f6f6476263fd73fdb23ad5392f0f94af67
Author: Lucas Tanure <tanure@linux.com>

clk: meson: t7: add the video, VPU and HDMI TX clocks

This commit adds the video clock tree, VPU, VAPB, and HDMI transmitter cloc=
ks
to the Amlogic T7 peripherals clock controller driver, and selects
COMMON_CLK_MESON_VID_PLL_DIV in Kconfig.

> diff --git a/drivers/clk/meson/t7-peripherals.c b/drivers/clk/meson/t7-pe=
ripherals.c
> index 2f429ea86796d..b219e2a026d00 100644
> --- a/drivers/clk/meson/t7-peripherals.c
> +++ b/drivers/clk/meson/t7-peripherals.c

[ ... ]

> @@ -46,6 +58,7 @@
>  #define PWM_CLK_AO_GH_CTRL	0x1ac
>  #define SPICC_CLK_CTRL1		0x1c0
>  #define SPICC_CLK_CTRL2		0x1c4
> +#define HDMI_VID_PLL_CLK_DIV	0x204

[Severity: Medium]
Does accessing HDMI_VID_PLL_CLK_DIV at 0x204 exceed the 0x1c8 MMIO window
in existing DTBs?

meson_clkc_mmio_probe() sets regmap_cfg.max_register to resource_size(res)
minus reg_stride, which is 0x1c4 for the 0x1c8 reg size in amlogic-t7.dtsi.
All regmap reads and writes to 0x204 then fail with -EIO.

During registration, meson_vid_pll_div_recalc_rate() -> meson_parm_read()
ignores -EIO and reads an uninitialized stack variable, while
clk_regmap_mux_get_parent() truncates -EIO to u8 and orphans
t7_hdmi_vid_pll_sel and t7_vid_pll_sel.

Later commit "arm64: dts: amlogic: t7: describe the video clocks of the
peripheral clock controller" widens amlogic-t7.dtsi to 0x208, but bisection
and existing 0x1c8 DTBs remain broken.  Skipping registration of clocks
beyond resource_size(res) would preserve backwards compatibility.

[ ... ]

> +static struct clk_regmap t7_vclk_div =3D {
> +	.data =3D &(struct clk_regmap_div_data){
> +		.offset =3D VID_CLK0_DIV,
> +		.shift =3D 0,
> +		.width =3D 8,
> +	},
> +	.hw.init =3D &(struct clk_init_data){
> +		.name =3D "vclk_div",
> +		.ops =3D &clk_regmap_divider_ops,
> +		.parent_hws =3D (const struct clk_hw *[]) { &t7_vclk_sel.hw },
> +		.num_parents =3D 1,
> +		.flags =3D CLK_SET_RATE_PARENT,
> +	},
> +};
> +
> +static struct clk_regmap t7_vclk =3D {
> +	.data =3D &(struct clk_regmap_gate_data){
> +		.offset =3D VID_CLK0_CTRL,
> +		.bit_idx =3D 19,
> +	},
> +	.hw.init =3D &(struct clk_init_data) {
> +		.name =3D "vclk",
> +		.ops =3D &clk_regmap_gate_ops,
> +		.parent_hws =3D (const struct clk_hw *[]) { &t7_vclk_div.hw },
> +		.num_parents =3D 1,
> +		.flags =3D CLK_SET_RATE_PARENT,
> +	},
> +};

[Severity: High]
Do t7_vclk_div and t7_vclk omit the VCLK divider enable and reset bits?

Using plain clk_regmap_divider_ops and clk_regmap_gate_ops means nothing
sets VID_CLK0_DIV bit 16 (divider enable), clears VID_CLK0_DIV bit 17
(divider reset), or pulses VID_CLK0_CTRL bit 15 (soft reset) after ungating
bit 19.

On a cold boot where the bootloader has not initialized HDMI, downstream
display clocks will have no running divider output even though the clock
framework reports them enabled.  Using meson_vclk_div_ops and
meson_vclk_gate_ops from drivers/clk/meson/vclk.c would handle these bits.

[ ... ]

> +/*
> + * Last stage before the HDMI transmitter: a source select, a divider an=
d a
> + * gate for each of its pixel, front end and PNX clocks. Source 0 is the
> + * encoder 0 clock above; the encoder 2 clocks are not described.
> + */
> +#define T7_HDMITX_OUT(_name, _parent, _shift)				\
> +static const struct clk_parent_data t7_##_name##_parents[] =3D {		\
> +	{ .hw =3D &t7_##_parent.hw },					\
> +};									\
> +static MESON_COMP_SEL(t7_, _name, ENC_HDMI_CLK_CTRL, (_shift) + 5, 0x3,	\
> +		      t7_##_name##_parents, NULL, 0,			\
> +		      CLK_SET_RATE_PARENT | CLK_SET_RATE_NO_REPARENT);	\
> +static T7_COMP_DIV(_name, ENC_HDMI_CLK_CTRL, (_shift), 4);		\
> +static T7_COMP_GATE(_name, ENC_HDMI_CLK_CTRL, (_shift) + 4, 0)
> +
> +T7_HDMITX_OUT(hdmitx_pixel, hdmi_tx, 0);
> +T7_HDMITX_OUT(hdmitx_fe, hdmi_tx_fe, 8);
> +T7_HDMITX_OUT(hdmitx_pnx, hdmi_tx_pnx, 16);

[Severity: Medium]
Can the ENC_HDMI_CLK_CTRL muxes in T7_HDMITX_OUT ever read or write
hardware when registered with num_parents =3D=3D 1?

__clk_init_parent() skips get_parent() when core->num_parents <=3D 1 and
caches parent 0 without reading ENC_HDMI_CLK_CTRL.  Later clk_set_parent()
or assigned-clock-parents calls for source 0 then short-circuit in
clk_core_set_parent_nolock(), so clk_regmap_mux_set_parent() never runs.

If reset state or firmware leaves any of these 2-bit fields selecting a
non-zero source such as encoder 2, the clock framework reports encoder 0
while hardware stays routed to the other source, breaking HDMI TX output.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213100421.9077=
99-1-tanure@linux.com?part=3D12
