Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533145;
	b=AAQcvyfGaJtWNR680L6KH84Y38a0OWLixTNzojmsPoQncyrpHnPUIuHhDpgdfTo4bSQx
	 JqOHHGzOuircAFS8Q0TXJQTWA+ETSwIwCsIbJpoGE75GiSolySz2sUpFWG7gVC/yODnxw
	 ovSjXSx0GEBlquGt7SlyA3gqt5GJ4JdjzvlZYTx1+OmiAl3UeleJYnszAajtAg5/Ds9MG
	 XC4g6jqi8i7LigiPtjltmben3LfSS7+aM782QUXSA+3q+/JSNr1JVYuQTLYKMqWvOxwpI
	 qExDQA3EfVI+wvXGw8sA7bD9ELmeIcegPVMj98qDlKyvj9jYnQYjJ79XFt8j8GpgApA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533145;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KYNk0jAZfy4SnOq36yf39v+75JXK2UyBzNaurCO+3J4=;
	b=OpEeUnPY85OcutHIrjO/VlUM7BPtRYvUQK3f7ArFj2fWf5SRHcV0EsxnExehkA/W/Sih
	 EWN47M1uXIlu8fCb7ZfQhYN6Vj+ZHwNFEn1/UVfruztR7K31vuqU0Cwy087NyNgL2iO+b
	 n1qed3IIp2LCUSyWLm7IeVsm3e8mEvRmz+AaAxKoGSlvxqCh29n4txUo7mOYq2cX5dRR9
	 A6vZoKwSLJa0X/tyLH+UULMOEiSfCweSJPmYrOvc5a/CQnxhc0UHxOgeLg5aLbZ//DTfC
	 V8r9kf6ZYiLX+s1mwhgzPC35+kFTymixEu8JiYvIGnpB1ZGInKLOJrLcisy3Ota1m3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F29Kxz+1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E9B606A323
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 18:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F29Kxz+1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4E961F000DB;
	Thu, 17 Dec 2026 18:45:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533144;
	bh=KYNk0jAZfy4SnOq36yf39v+75JXK2UyBzNaurCO+3J4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F29Kxz+1vMDQ3BVwBtYVkqE/eYaSK7UZ4Lr81r4CbwSjvOxtvic0usWfPomvK5iq2
	 6t8fnZ77NayDwiKjq9ec4a9NRTcORqjRMvtxlgObLaPC0iTZG1wFD1NQ5foYwgO3jb
	 oMX7v2Z5EQjrCudYbh76HMKO+VLx/hNuojSpUxneNLp3yR+/m6IWO5naxeewhnSqsW
	 QqGcowTQO5rhJ8MYQ8oxVaezZpCJXqjsLG5d4qLqy+zp2QOkluvDVokw6q0eyi3L0W
	 Ruq6JXscLHOsszdNQi3UOVOUd53otB1cnrqzImv7h7xpGSdlpyeZxOIJJFlxuRM/bK
	 KIgE3lU3dYw4Q==
Message-ID: <sashiko-outbox-275948@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v3 10/11] clk: meson: g12a: enable rate setting for
 HDMI PLL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261217-aml_pll_clock-v3-10-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
 <20261217-aml_pll_clock-v3-10-a4a73d5a8d9a@aliel.fr>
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
Date: Thu, 17 Dec 2026 18:45:44 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] clk: meson: g12a: HHI_HDMI_PLL_CNTL0 prediv and control bits
  uninitialized
- [Medium] clk: meson: g12a: single-bit lock check and missing reset
  retry on HDMI PLL
- [Low] clk: meson: g12a: HHI_HDMI_PLL_CNTL1 omitted from
  g12a_hdmi_pll_init_regs
--

commit 2a815ae138661b4a336fba52b0d1fac645c52ebb
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: g12a: enable rate setting for HDMI PLL

This commit switches the G12A HDMI PLL DCO and its output dividers from
read-only to writable clock operations, adding a multiplier range, an
initialization register sequence, and a prepare_lock() callback.

> diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
> index 667ae27dcadc6..9eb1fdb35b65e 100644
> --- a/drivers/clk/meson/g12a.c
> +++ b/drivers/clk/meson/g12a.c
> @@ -851,6 +851,40 @@ static struct clk_regmap g12a_hdmi_prediv =3D {

[ ... ]

> +static const struct reg_sequence g12a_hdmi_pll_init_regs[] =3D {
> +	{ .reg =3D HHI_HDMI_PLL_CNTL2, .def =3D 0x00000000 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL3, .def =3D 0x0a691c00 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL4, .def =3D 0x33771290 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL5, .def =3D 0x39270000 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL6, .def =3D 0x50540000 },
> +};

[Severity: Low]
Should HHI_HDMI_PLL_CNTL1 also be zeroed in g12a_hdmi_pll_init_regs[]?

g12a_hdmi_pll_dco maps .frac to bits [16:0] of HHI_HDMI_PLL_CNTL1, so
meson_parm_write() updates only that field and leaves bits [31:17]
untouched.  If hardware reset or prior firmware leaves bits [31:17]
non-zero, or if the PLL is enabled before clk_set_rate() runs, those
bits remain set.  The other G12A PLL init tables (g12a_gp0_pll_init_regs,
g12a_hifi_pll_init_regs, g12a_pcie_pll_init_regs) all zero CNTL1, and
meson_hdmi_pll_set_params() in drivers/gpu/drm/meson/meson_vclk.c writes
the full 32-bit register.

[ ... ]

> @@ -878,10 +912,16 @@ static struct clk_regmap g12a_hdmi_pll_dco =3D {
>  			.shift   =3D 29,
>  			.width   =3D 1,
>  		},
> +		.range =3D &g12a_hdmi_pll_mult_range,
> +		.init_regs =3D g12a_hdmi_pll_init_regs,
> +		.init_count =3D ARRAY_SIZE(g12a_hdmi_pll_init_regs),
> +		.flags =3D CLK_MESON_PLL_ROUND_CLOSEST |
> +			  CLK_MESON_PLL_NOINIT_ENABLED,
> +		.prepare_lock =3D g12a_hdmi_pll_prepare_lock,
>  	},
>  	.hw.init =3D &(struct clk_init_data){
>  		.name =3D "hdmi_pll_dco",
> -		.ops =3D &meson_clk_pll_ro_ops,
> +		.ops =3D &meson_clk_pll_ops,

[Severity: Medium]
Can switching g12a_hdmi_pll_dco to meson_clk_pll_ops report lock
prematurely or fail with -EIO on lock?

g12a_hdmi_pll_dco defines .l as bit 30 only (shift 30, width 1), so
meson_clk_pll_wait_lock() and meson_clk_pll_is_enabled() ignore bit 31.
In drivers/gpu/drm/meson/meson_vclk.c, meson_hdmi_pll_set_params()
defines HDMI_PLL_LOCK_G12A as (3 << 30) and waits for both bits 31 and
30 to assert.

In addition, meson_clk_pll_enable() pulses reset only once before timing
out with -EIO, whereas meson_hdmi_pll_set_params() re-pulses
HDMI_PLL_RESET_G12A (bit 29) in a retry loop because G12A HDMI PLL
hardware can fail to lock on a single reset release.  Without both lock
bits and a reset retry, clk_enable() or clk_set_rate() can either return
before the PLL is fully locked or fail intermittently during modesetting.

[ ... ]

> @@ -890,7 +930,7 @@ static struct clk_regmap g12a_hdmi_pll_dco =3D {
>  		 * Display directly handle hdmi pll registers ATM, we need
>  		 * NOCACHE to keep our view of the clock as accurate as possible
>  		 */
> -		.flags =3D CLK_GET_RATE_NOCACHE,
> +		.flags =3D CLK_GET_RATE_NOCACHE | CLK_IGNORE_UNUSED,
>  	},
>  };

[Severity: High]
Does this leave HHI_HDMI_PLL_CNTL0's pre-divider N and control bits
[27:24] uninitialized on a cold boot?

Unlike the other writable G12A PLLs (such as g12a_sys_prediv),
g12a_hdmi_prediv still uses clk_regmap_divider_ro_ops with
CLK_DIVIDER_ALLOW_ZERO, and g12a_hdmi_pll_dco omits CLK_SET_RATE_PARENT.
When HHI_HDMI_PLL_CNTL0[14:10] resets to 0, _get_div() reports divisor 1
in software, so CCF never programs N =3D 1 into hardware (and cannot reset
N back to 1 if firmware left N > 1).

Neither g12a_hdmi_pll_init_regs[] nor g12a_hdmi_pll_prepare_lock()
programs HHI_HDMI_PLL_CNTL0[27:24] either, whereas
meson_hdmi_pll_set_params() in drivers/gpu/drm/meson/meson_vclk.c
explicitly writes those control bits along with N =3D 1 (0x0b3a0400 | m).
Without prior bootloader HDMI setup, the PLL will fail to lock or reach
the requested frequency.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-aml_pll_cl=
ock-v3-0-a4a73d5a8d9a@aliel.fr?part=3D10
