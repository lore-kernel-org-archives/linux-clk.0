Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434328;
	b=PZtguyrc2JC4c0SbnUdfNB29WBc/mhro/Ake51f6wuBBGtOB1KkIiVf4vt6ko3lSaKvC
	 bzJQvjsfr/Jqoa9HfHg1M3lk9Jkv0eEvVvfjYrutYRcXe9PvPu+STzzZWnJnoKUav4/fX
	 pUlHq30JKdUvqOHxbxeS1b8i+FmAHHocCFLlcQXdXEP99VtONz9h4JLgA3ncZd9UAvyFB
	 eJR9BucoqQ9ulL6FrKxTYpLzEksDgjimPaGuIQnor9V0BjILLihLSWr+9BizqpgQBB/VR
	 jGkAbPyWch56akvSpjuu48LM8FZXxN16q+cqO7LVRAUrj+KfnfCLv3msqfo1xRkzK/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434328;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P/1NxU2ZXSjO1hSVKh6LSvcXeaV7DnlkyAC3cHnByS4=;
	b=YvcNnrHK+WK7+OVuNCLUFdagleMNZY6rTI/3oEzFeOL4kUl1IR7UTF2JjjZTMmKh7lSn
	 xqge3uZryUTgMzbplsRNpfErT3/vYGHM08v7mvltIMU4ykz6SFXPCkOQkcfvUDJtDf3X2
	 zBzjlL9AJMjRJ1379sUfcHJEajyoZJFhQHT98xFd5SZ9MUHSYK7XY+0Ykx3CzwnK5Fk1l
	 IvYXRocxxmKLrTJYyLdZMwIFPMoiXkzFJPgAv7Tq3WNTxetbFVHBrvHs0nQngmo/UaqCB
	 bIDiBMP8yW2Ep/zTxDu9S3fImNTd/fFGExkZZwfS8YKbmGhVTeFmlvD5mB9jcBuhmZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKeuAAHE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52343606A31D;
	Wed, 16 Dec 2026 15:18:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKeuAAHE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD9781F01565;
	Wed, 16 Dec 2026 15:18:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434327;
	bh=P/1NxU2ZXSjO1hSVKh6LSvcXeaV7DnlkyAC3cHnByS4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bKeuAAHEo6garbB3xU+q/VRaoRLv/WNjSMYrBGUNTrcla86DopdTWehqvGks4hFYh
	 J7pzNyRzTXkHh69uu6mUUxtCHR4wLxPalC+DvvLPBI49vLxTkW9tyjTz4yNREF27M9
	 Rb/u0qqB83YVw6I6bvGiMmcJ2T6QEa7Qe9BxkxtkPtXCn1iC1VKBrsQB8G1qnx0ffr
	 0BiUoTqAnytfBZaFPab76U7prVM2Sp65fLm6dhk3cu5L9SWAGos9Q5V6v/OamfTxpm
	 FOGkVi9IKHxHRTtoDCpRtOhZwEuU0oj5+TCh2vLdbGIVi2yNHb8C8pT4tx62wtGt+c
	 jRWjw/cFhjTdw==
Message-ID: <sashiko-outbox-273295@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] clk: qcom: add the South-East Global Clock
 Controller driver for Seca
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-seca-gcc-segcc-v1-4-005852d6ae90@oss.qualcomm.com>
References: <20261215-seca-gcc-segcc-v1-0-005852d6ae90@oss.qualcomm.com>
 <20261215-seca-gcc-segcc-v1-4-005852d6ae90@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 15:18:47 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] clk: qcom: segcc-seca: CLK_SET_RATE_PARENT on RCGs escalates
  to fixed GPLLs
- [Medium] clk: qcom: segcc-seca: missing use_rpm pins CX power domain
  permanently on
- [Medium] clk: qcom: segcc-seca: missing hw_clk_ctrl on
  se_gcc_tscss_clk_src
- [Low] clk: qcom: segcc-seca: num_post_div includes sentinel causing
  divide by zero
--

commit 4d170912be31322816da1835b834fe0f2173405d
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

clk: qcom: add the South-East Global Clock Controller driver for Seca

This commit adds the South-East Global Clock Controller (SEGCC) driver for
the Qualcomm Seca SoC and wires it into Kconfig and Makefile under
CONFIG_CLK_SECA_GCC.

> diff --git a/drivers/clk/qcom/segcc-seca.c b/drivers/clk/qcom/segcc-seca.c
> new file mode 100644
> index 0000000000000..25859ece16ae6
> --- /dev/null
> +++ b/drivers/clk/qcom/segcc-seca.c
> @@ -0,0 +1,1005 @@

[ ... ]

> +static const struct clk_div_table post_div_table_se_gcc_gpll0_out_even[]=
 =3D {
> +	{ 0x1, 2 },
> +	{ }
> +};
> +
> +static struct clk_alpha_pll_postdiv se_gcc_gpll0_out_even =3D {
> +	.offset =3D 0x0,
> +	.post_div_shift =3D 10,
> +	.post_div_table =3D post_div_table_se_gcc_gpll0_out_even,
> +	.num_post_div =3D ARRAY_SIZE(post_div_table_se_gcc_gpll0_out_even),
> +	.width =3D 4,

[Severity: Low]
Can ARRAY_SIZE(post_div_table_se_gcc_gpll0_out_even) cause a divide by zero
in clk_alpha_pll_postdiv_fabia_recalc_rate()?

num_post_div counts the trailing { 0, 0 } sentinel.  If the hardware
post-divider field reads 0, clk_alpha_pll_postdiv_fabia_recalc_rate() match=
es
the sentinel, overwrites div to 0, and computes parent_rate / 0 instead of
using the default div =3D 1.  Using ARRAY_SIZE(...) - 1 avoids this.

[ ... ]

> +static const struct freq_tbl ftbl_se_gcc_eee_emac0_clk_src[] =3D {
> +	F(66666667, P_SE_GCC_GPLL0_OUT_MAIN, 9, 0, 0),
> +	F(100000000, P_SE_GCC_GPLL0_OUT_MAIN, 6, 0, 0),
> +	{ }
> +};
> +
> +static struct clk_rcg2 se_gcc_eee_emac0_clk_src =3D {
> +	.cmd_rcgr =3D 0x240b8,
> +	.mnd_width =3D 16,
> +	.hid_width =3D 5,
> +	.parent_map =3D se_gcc_parent_map_0,
> +	.freq_tbl =3D ftbl_se_gcc_eee_emac0_clk_src,
> +	.hw_clk_ctrl =3D true,
> +	.clkr.hw.init =3D &(const struct clk_init_data) {
> +		.name =3D "se_gcc_eee_emac0_clk_src",
> +		.parent_data =3D se_gcc_parent_data_0,
> +		.num_parents =3D ARRAY_SIZE(se_gcc_parent_data_0),
> +		.flags =3D CLK_SET_RATE_PARENT,
> +		.ops =3D &clk_rcg2_shared_ops,
> +	},
> +};

[Severity: Medium]
Should CLK_SET_RATE_PARENT be dropped from se_gcc_eee_emac0_clk_src and the
other clk_rcg2 clocks in this driver?

All parents of these RCGs are fixed clocks or fixed GPLLs using
clk_alpha_pll_fixed_lucid_ole_ops.  With CLK_SET_RATE_PARENT set,
_freq_tbl_determine_rate() computes best_parent_rate as (66666667 / 2) * 18,
or 599999994 Hz, which does not match se_gcc_gpll0 at 600 MHz.

clk_calc_new_rates() then escalates the rate change to se_gcc_gpll0, causing
clk_change_rate() to re-run set_rate on every active sibling under that GPLL
and leaving PRE_RATE_CHANGE notifiers unpaired.  Dropping CLK_SET_RATE_PARE=
NT
from all 11 clk_rcg2 definitions avoids this.

[ ... ]

> +static struct clk_rcg2 se_gcc_tscss_clk_src =3D {
> +	.cmd_rcgr =3D 0x2a010,
> +	.mnd_width =3D 0,
> +	.hid_width =3D 5,
> +	.parent_map =3D se_gcc_parent_map_3,
> +	.freq_tbl =3D ftbl_se_gcc_emac0_ptp_clk_src,
> +	.clkr.hw.init =3D &(const struct clk_init_data) {
> +		.name =3D "se_gcc_tscss_clk_src",
> +		.parent_data =3D se_gcc_parent_data_3,
> +		.num_parents =3D ARRAY_SIZE(se_gcc_parent_data_3),
> +		.flags =3D CLK_SET_RATE_PARENT,
> +		.ops =3D &clk_rcg2_shared_ops,
> +	},
> +};

[Severity: Medium]
Is .hw_clk_ctrl =3D true missing on se_gcc_tscss_clk_src?

Every other RCG in the Seca GCC drivers sets .hw_clk_ctrl =3D true, as does
gcc_tscss_clk_src in drivers/clk/qcom/gcc-shikra.c.  Leaving hw_clk_ctrl
false causes __clk_rcg2_configure_mnd() to clear CFG_HW_CLK_CTRL_MASK in
CFG_RCGR on every rate update.

Because se_gcc_tscss_clk_src uses clk_rcg2_shared_ops, clearing hardware
clock control can prevent child branches (se_gcc_tscss_cntr_clk and
se_gcc_tscss_etu_clk) from ungating the RCG, leading to clk_branch_wait()
timeouts.

[ ... ]

> +static const struct qcom_cc_desc se_gcc_seca_desc =3D {
> +	.config =3D &se_gcc_seca_regmap_config,
> +	.clks =3D se_gcc_seca_clocks,
> +	.num_clks =3D ARRAY_SIZE(se_gcc_seca_clocks),
> +	.resets =3D se_gcc_seca_resets,
> +	.num_resets =3D ARRAY_SIZE(se_gcc_seca_resets),
> +	.gdscs =3D se_gcc_seca_gdscs,
> +	.num_gdscs =3D ARRAY_SIZE(se_gcc_seca_gdscs),
> +};

[Severity: Medium]
Should se_gcc_seca_desc set .use_rpm =3D true?

Documentation/devicetree/bindings/clock/qcom,seca-segcc.yaml requires the
RPMHPD_CX power domain, which genpd powers on at probe.  Without .use_rpm =
=3D
true, qcom_cc_really_probe() leaves runtime PM disabled on this device, so
pm_runtime_suspended() stays false and RPMHPD_CX can never power off.

This also leaves core->rpm_enabled false in clk_pm_runtime_init() for all
clocks registered by this driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-seca-gcc-s=
egcc-v1-0-005852d6ae90@oss.qualcomm.com?part=3D4
