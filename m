Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885918;
	b=XENhZ28z/xTn9NYHFq5M6D7MaQjtXEwwtm3aAieujteT7RZS8/YGJmDm8m8eHweCLF6f
	 ET94pw0QjrbyCYfE4bG7Ik42fRhiJN7zb0zPWxRuNKazpJ1fWZ36Hh+EEiLakADKh8gw6
	 uNWLVcdwNav0d8E+GlT3v5Wd8BArjeCvkZ3WP3pBkOc0Bvp5IjK6YBJ34RKAEQnYdv18C
	 v5ZdGSwolHMtPHiN3eFCymZCHZ5CRfknejMA4FEYFTLa4MrRTsdcthICDV3nAqpbhGdGC
	 hIpd0HBUe05dQ4Bg3xUo4lPgY1esia9oINcmlfh888ui8vJNw3DU18hzxOcUY22bhww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885918;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FHI8ZoNRtAPtnv4FyDRq35AVwMZlU17IqbPJ3UY9UXg=;
	b=fN9y9SVM0UXlz/E6Xj7QSzgC4KYmM2JBXMRuSd6LOQNjqhYBtoWB1rWwC8DwZvdnizsb
	 sZSNrIQeyxkjEqx8TdvlbT3ByFQbIrYWu+jx4nCG420bQOH0ZFb2pvJm82n4u+NjGNcTs
	 h7Umm7I/vn+vBMU6kl1OvE1Pm7zLgB1gxpXetDxobaU/mn9EasGs7TsA+7ZHEklLjx/kj
	 iNdd2NBEjwEtB5bS9WmoWgcpmy3fhi6pKxb9V71LWLQ/q1STACGz4Rb7tTpw0U+aoUUZk
	 eXvu0SUMXKT0h5F8slQkcVY4l7wE2VdoUClynJrkUD7n0oiiwxUKRhEL+NBEYpQMr3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=km90dt+C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB91606A31A;
	Thu, 10 Dec 2026 06:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=km90dt+C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 613B01F00A06;
	Thu, 10 Dec 2026 06:58:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796885917;
	bh=FHI8ZoNRtAPtnv4FyDRq35AVwMZlU17IqbPJ3UY9UXg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=km90dt+CkZhMg8Y3engnRB3acIODZqjtWJv2v0cSDSQVw6jAVpGf75MxMIypvl2IO
	 tV36nLUuwr76yMnojT399oGuWNVhzyES8Fvhsvt3ZOmINtkScwj0NRhv6EpOahXrcJ
	 H0beoVcYL8osSm1JqsR9RMo3rvZ8nP8s+PTyfscV58LCL7GYhicY+A8NuaF4xFUstW
	 BB22ephjYlrhwL0+Q/l1/JXJegVBNv/QJX4pHfPEtkAw5++093PAKsVeNrKkxmcqoW
	 ATXmUklGfyRVx9JpSnzuAEuxjT5/P4jAOkZmTTxMjRPqQ6CoLZ8xRt8MUwBCuPWvQC
	 hEVXy8Qi/3ynA==
Message-ID: <sashiko-outbox-260366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 09/14] clk: samsung: exynos8855: add block hsi clock
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Raghav Sharma" <raghav.s@samsung.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210065023.3056582-10-raghav.s@samsung.com>
References: <20261210065023.3056582-1-raghav.s@samsung.com>
 <CGME20261210063312epcas5p42c38489349d8732cbcb1c2058a6decf3@epcas5p4.samsung.com>
 <20261210065023.3056582-10-raghav.s@samsung.com>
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
Date: Thu, 10 Dec 2026 06:58:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: samsung: exynos8855: CMU_HSI parents bypass CMU_TOP
  output gates
- [Medium] clk: samsung: exynos8855: post-init UAF via __init probe and
  hsi_cmu_info
--

commit 9ec541c03d89bc76814a035d1feb99515ca67ab3
Author: Raghav Sharma <raghav.s@samsung.com>

clk: samsung: exynos8855: add block hsi clock support

This commit adds CMU_HSI clock definitions and registers the
samsung,exynos8855-cmu-hsi compatible in the Exynos8855 clock driver.

> diff --git a/drivers/clk/samsung/clk-exynos8855.c b/drivers/clk/samsung/c=
lk-exynos8855.c
> index a264cd6ddaa84..1524969b27bae 100644
> --- a/drivers/clk/samsung/clk-exynos8855.c
> +++ b/drivers/clk/samsung/clk-exynos8855.c

[ ... ]

> +/* List of parent clocks for Muxes in CMU_HSI */
> +PNAME(mout_clkcmu_hsi_noc_user_p) =3D { "oscclk", "dout_clkcmu_hsi_noc" =
};
> +PNAME(mout_clkcmu_hsi_ufs_embd_user_p) =3D { "oscclk", "dout_clkcmu_hsi_=
ufs_embd" };

[Severity: Medium]
Do these user mux parents bypass the CMU_TOP output gates
gout_clkcmu_hsi_noc and gout_clkcmu_hsi_ufs_embd?

In CMU_TOP, top_div_clks (dout_clkcmu_hsi_*) and top_gate_clks
(gout_clkcmu_hsi_*) both parent directly to mout_clkcmu_hsi_* in
parallel.  That leaves both gates as childless leaf clocks with dead
CLK_SET_RATE_PARENT flags and without CLK_IGNORE_UNUSED.

If manual clock gating fallback runs (for instance, when a DT node uses
a reg size other than 0x10000 so samsung_is_auto_capable() returns
false), clk_disable_unused() disables both gates and cuts off the clock
supply to CMU_HSI, hanging subsequent HSI and UFS accesses.

Should dout_clkcmu_hsi_* be parented to gout_clkcmu_hsi_* (or, if the
hardware gates sit after the dividers, should gout_clkcmu_hsi_* be
parented to dout_clkcmu_hsi_* and used as the CMU_HSI parents)?

[ ... ]

> +static const struct samsung_cmu_info hsi_cmu_info __initconst =3D {
> +	.mux_clks               =3D hsi_mux_clks,
> +	.nr_mux_clks            =3D ARRAY_SIZE(hsi_mux_clks),
> +	.gate_clks              =3D hsi_gate_clks,
> +	.nr_gate_clks           =3D ARRAY_SIZE(hsi_gate_clks),
> +	.nr_clk_ids             =3D CLKS_NR_HSI,
> +	.clk_regs               =3D hsi_clk_regs,
> +	.nr_clk_regs            =3D ARRAY_SIZE(hsi_clk_regs),
> +	.sysreg_clk_regs	=3D dcrg_memclk_sysreg,
> +	.nr_sysreg_clk_regs	=3D ARRAY_SIZE(dcrg_memclk_sysreg),
> +	.clk_name               =3D "bus",
> +	.auto_clock_gate        =3D true,
> +	.gate_dbg_offset        =3D EXYNOS8855_HSI_GATE_DBG_OFFSET,
> +	.option_offset          =3D CMU_HSI_CONTROLLER_OPTION0_CMU_CTRL,
> +	.drcg_offset            =3D EXYNOS8855_DRCG_EN_OFFSET,
> +	.memclk_offset          =3D EXYNOS8855_MEMCLK_OFFSET,
> +};
> +
>  static int __init exynos8855_cmu_probe(struct platform_device *pdev)
>  {
>  	const struct samsung_cmu_info *info;
> @@ -2207,6 +2379,9 @@ static int __init exynos8855_cmu_probe(struct platf=
orm_device *pdev)
> =20
>  static const struct of_device_id exynos8855_cmu_of_match[] =3D {
>  	{
> +		.compatible =3D "samsung,exynos8855-cmu-hsi",
> +		.data =3D &hsi_cmu_info,
> +	}, {

[Severity: Medium]
Can storing __initconst hsi_cmu_info in persistent
exynos8855_cmu_of_match[] cause a use-after-free after free_initmem()?

exynos8855_cmu_driver is registered with platform_driver_register(),
which leaves exynos8855_cmu_probe() (__init) and the __initconst
hsi_cmu_info and clock tables reachable after init memory is freed.
Setting suppress_bind_attrs =3D true does not block post-init probing.

After boot, adding a samsung,exynos8855-cmu-hsi node via a DT overlay
(or binding via driver_override and /sys/bus/platform/drivers_probe)
invokes platform_probe() -> exynos8855_cmu_probe(), executing freed
.init.text and reading freed .init.rodata.

Additionally, exynos8855_cmu_probe() passes of_device_get_match_data()
directly to exynos_arm64_register_cmu() without checking for NULL, which
would cause a NULL pointer dereference if matched via driver_override on
an unrelated platform device.

Should the probe path and CMU data stay out of __init/__initconst with a
NULL check on info, or use builtin_platform_driver_probe() after DT
devices are populated?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210065023.3056=
582-1-raghav.s@samsung.com?part=3D9
