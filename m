Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634208;
	b=Efvt4gW2TG3ljrx5H4SJjdS33yl2FPEdDwt6UjkkB75xyFtrfBJX4EeGchZr69F+8X3+
	 j98C+IqR+Ha5WHgxiy0B1fiILZCls1zsD6+wqfJSuq+lifmqyADDiXTZMVYIiYIMrUKO1
	 RHAHXfcOYC5Fa7GRLVZ0T89ZkWeNxW22SEv0pveUJasw3TXki+Ptuo06DI5jhpZfw1g90
	 aA4Eu+S1/oM1Lb/bVuHoLtgkAoL1dt7zzMcC3+OsfEI9x/+Gj7x4HaRtfvqKdodDoSkRz
	 cQ6FM+le/Y2xKhFUW5YodK5QlY1F+MZuOSfYE3l55aSTBI8QSCUFMMqlijVzD8d2M4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634208;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wh1hYRWdd/s814dkMYDczx/t0X1bvanGUKGKCdUlcWc=;
	b=fA4ctlXlqd/kHu+m4voxJyIZyQUEmkZEAiR+Vv1GtwbSraDWjS1HDiusSuwmS4FYE+ZM
	 P0kDwZn4f1ejlQ30kd5wUJ37aDhaCrryc5agDF+AM5MHKwEVr18RAfTXzAWLlVxOJKtFM
	 kxUk9Nn8TwYME8OWOQi6KCpJXsHRsjaZDBnD7vV09UCs088FDZvcRk2pRwj85cbVakQfm
	 x/RbZeEbU0dYmnSI+UiwRg/Fs1tGl+AWd+sJHsA0q++fBzFgo0+MS1/tEvHf2DZZxsfkb
	 ye3dieU4TDQ8ym2l4eYXYmmv08N6Q0r2JC0VtgIfqM5mjGpDmTz5Wc/b/vbpuUi1oGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eweq+TP3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5561E606A69D;
	Wed, 30 Dec 2026 12:36:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eweq+TP3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAE4E1F000DB;
	Wed, 30 Dec 2026 12:36:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634208;
	bh=wh1hYRWdd/s814dkMYDczx/t0X1bvanGUKGKCdUlcWc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eweq+TP36HxNWsMLtMnbDAVJGLEPLjodHQbCnOzSzPXAHSXHcr0OsYownJw4RMMbY
	 /cuKGF8cdzBYFl6Rm1lp5uVkMnrbHH1A1tCUzTsdCR6y1S5/bqXNATGVO0F00bHP71
	 2ixKS16ROU1VxHCiq/GoyFWBuoaxJ1EljRrPP4L/4HVX7GPS/AnxCTmUjdLMURtntV
	 mGVoPNKMeMEZXk5CFj2FS9b2VUcjleRVv5M1zmmu0l1NB1pSdLQWu5xaVPuX76pHOO
	 8PEr1bAvmFXjc7ATSU9LIBwfAV2kCHesyfo6RGTnOb3g20uPIHqJBr8i96B2uGRG5J
	 W2YqzfS0X20Fg==
Message-ID: <sashiko-outbox-292803@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v5 12/16] clk: meson: meson8: Model the PLL
 pre-divider as a divider clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261230-meson_refactor_n-v5-12-d2400c9284d9@amlogic.com>
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
 <20261230-meson_refactor_n-v5-12-d2400c9284d9@amlogic.com>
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
Date: Wed, 30 Dec 2026 12:36:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: meson: meson8b: single-entry prediv tables report 0 Hz
  for valid N
--

commit 6d81f18617d4f99e56e451c011409fcab9c8460a
Author: Jian Hu <jian.hu@amlogic.com>

clk: meson: meson8: Model the PLL pre-divider as a divider clock

This commit models the Meson8/8b/8m2 DDR, fixed, HDMI, sys, and gp PLL
pre-dividers as separate divider clocks and makes them parents of their
respective DCOs instead of using the PLL n parameter.

> diff --git a/drivers/clk/meson/meson8b.c b/drivers/clk/meson/meson8b.c
> index bc029c6ab622d..974941f7f467a 100644
> --- a/drivers/clk/meson/meson8b.c
> +++ b/drivers/clk/meson/meson8b.c

[ ... ]

> @@ -185,17 +197,42 @@ static struct clk_regmap meson8b_fixed_pll =3D {
>  	},
>  };
> =20
> +/* Force the pre-divider at 1 to minimize PLL jitter */
> +static const struct clk_div_table meson8b_pll_prediv_div_table[] =3D {
> +	{ .val =3D 1, .div =3D 1 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap meson8b_hdmi_prediv =3D {
> +	.data =3D &(struct clk_regmap_div_data){
> +		.offset =3D HHI_VID_PLL_CNTL,
> +		.shift	=3D 10,
> +		.width	=3D 5,
> +		.table	=3D meson8b_pll_prediv_div_table,
> +		.flags	=3D CLK_DIVIDER_INVALID_ZERO,
> +	},

[Severity: Medium]
Can these single-entry divider tables cause valid boot-time pre-divider
settings to recalculate as 0 Hz?

With CLK_DIVIDER_INVALID_ZERO set, divider_recalc_rate() returns 0 whenever
_get_table_div() does not find the register value in the table, whereas
meson_clk_pll_recalc_rate() previously decoded all 5-bit values 1..31.

If the bootloader leaves meson8b_hdmi_prediv or meson8b_sys_prediv with a
pre-divider other than 1 (or meson8m2_gp_prediv with a value other than 3),
the PLL and downstream clocks such as cpu_clk report 0 Hz until
clk_set_rate() is called.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-meson_refa=
ctor_n-v5-0-d2400c9284d9@amlogic.com?part=3D12
