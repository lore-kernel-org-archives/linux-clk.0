Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886146;
	b=V19ulNgllT/czbN6E9pNJH9IHRmSvR61BYeB78jY9u2fy8yr1UtNRfekdW80Az9uauHf
	 BReGHefkms+5tY9gKsusOnqj2RaTaX0ykWH9d4B4KXNIDFHIGYYXw45483Ty8kKY3LKdf
	 bAB3aRgGlwFIeWc8tqdYN/A3158eaxYhQij/h3ob7RR3e4BqqT1yLc/8878aO+RCPiOpK
	 4lGKZscpluFAvqjw1UhIydF58sSC2SqpQ5ARp25UZTTxDHm4OoSspVepV6TzMgRVeshQU
	 7HBv6JssMgA2SoSsYfn/N+YPf5f3ZIbUn9yLtsO+0wETF1IHf2lj9Uef0NlHywYNLgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886146;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P8qOx3FhcObo9k23LCzMW++NBIk7ovrvZuGbBl0c+2E=;
	b=OopdOPWWsx9P935vy/7hlgMUXl3/70HgRYc5efehqWE7CGtCQqH8Wki8IgICUek1CfUp
	 eHzdRRZyKfSD+661YxW/Dc8jodDi/e23479T4G2p+uNY2qNzLLQGFsoHGsmFGmFhbBrEU
	 1PyTsPlzhbJhebL7Dtd6vy7w4gLdW6+zWnIsAVQO1BN2MfBzyz6XGrBsgoh2mpraFhq21
	 PlNUs8s0/vfPsObF2X1uFYPgTxmnrFbkZ6KOokGOEZB+wYWIa1GUKrSEsE5LpcvqInL3i
	 L4us2PrLTjd3AumB/l1LiZzM9C7YYv52TaUgquAk3bnfV0+uXJJ5x30B63bhiTYNAaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8fzjDGK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE98B606A33F;
	Thu, 10 Dec 2026 07:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8fzjDGK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B1091F00A04;
	Thu, 10 Dec 2026 07:02:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796886146;
	bh=P8qOx3FhcObo9k23LCzMW++NBIk7ovrvZuGbBl0c+2E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c8fzjDGKLZsH+lzrhxXgQqb19dPQ9lClRhkO8wtWwOmcrQTYJzAjzk45VCpnBS+T/
	 GcUTrVBP/4XeUADpbWS+0kI5N+VJWjwUhGigMO1tSr8FeEoDoqUrP1+TLeoQejzTqI
	 6+fAIXAllaCMerAm+mMqwP/nJzAMpsLHpJWP+JAFz5W/zJM46VBzDm+dB+rBy2OnZz
	 kS0wteuUaCt+PqYH0m6glHXiZTSas3NKZLBI6JzlV7M2bAfxQqkpqy5fjqfQUvXKoq
	 dzg9yUuLFIMF7v5Yaivp3/q48KvRtBa3QbLfH2IwXV8BPRy5XR3BuN9y1E9EvOc82f
	 BUAmyw+Gm9x8w==
Message-ID: <sashiko-outbox-260369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 07/14] clk: samsung: exynos8855: add block peric
 clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Raghav Sharma" <raghav.s@samsung.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210065023.3056582-8-raghav.s@samsung.com>
References: <20261210065023.3056582-1-raghav.s@samsung.com>
 <CGME20261210063306epcas5p4a67b07f3d1b29d850057acd0df946f3d@epcas5p4.samsung.com>
 <20261210065023.3056582-8-raghav.s@samsung.com>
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
Date: Thu, 10 Dec 2026 07:02:25 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] clk: samsung: exynos8855: VGEN_LITE gate register omitted
  from peric_clk_regs
- [Medium] clk: samsung: exynos8855: wrong parent for
  CLK_GOUT_PERIC_UART_DBG_PERIC_PCLK
- [Medium] clk: samsung: exynos8855: missing CLK_SET_RATE_PARENT on
  PERIC MMC and USI clks
- [Medium] clk: samsung: exynos8855: CMU_PERIC parents bypass CMU_TOP
  output gates
- [Medium] clk: samsung: exynos8855: omit internal gate registers from
  peric_clk_regs
- [Medium] clk: samsung: exynos8855: post-init probe uses freed __init
  code and data
--

commit 8f5ebdd4bf32963e6b03e4376835b985562b51b2
Author: Alim Akhtar <alim.akhtar@samsung.com>

clk: samsung: exynos8855: add block peric clock

This commit adds the CMU_PERIC clock definitions, register list, and
platform driver match data for Exynos8855.

> diff --git a/drivers/clk/samsung/clk-exynos8855.c b/drivers/clk/samsung/c=
lk-exynos8855.c
> index 25b6e0150a39a..708c7705bec9a 100644
> --- a/drivers/clk/samsung/clk-exynos8855.c
> +++ b/drivers/clk/samsung/clk-exynos8855.c

[ ... ]

> @@ -1439,6 +1441,584 @@ static void __init exynos8855_cmu_top_init(struct=
 device_node *np)

[ ... ]

> +#define CLK_CON_GAT_BLK_PERIC_UID_QE_D_SPDMA_IPCLKPORT_PCLK	0x2034
> +#define CLK_CON_GAT_BLK_PERIC_UID_S2MPU_S0_PERIC_IPCLKPORT_CLK			0x2040
> +#define CLK_CON_GAT_BLK_PERIC_UID_S2MPU_S0_PMMU0_PERIC_IPCLKPORT_CLK		0x=
2044
> +#define CLK_CON_GAT_BLK_PERIC_UID_S2PC_PERIC_IPCLKPORT_PCLK			0x2048
> +#define CLK_CON_GAT_BLK_PERIC_UID_SPC_PERIC_IPCLKPORT_PCLK			0x2058

[Severity: Medium]
As reported by Peter Griffin on v1 [1], should the omitted internal gate
registers (such as the gaps at 0x2038-0x203c, 0x204c-0x2054, 0x20a8-0x20b4,
and 0x20bc-0x2108) also be defined and included in peric_clk_regs[]?

samsung_clk_extended_sleep_init() only saves and restores registers listed
in peric_clk_regs[].  When CMU_PERIC is powered off and on across suspend
or power-domain transitions, bootloader-configured state for unexposed
internal gates (RSTNSYNC, SLH_AXI, XIU) can be lost and hang peripherals.

[ ... ]

> +static const unsigned long peric_clk_regs[] __initconst =3D {

[ ... ]

> +	CLK_CON_GAT_BLK_PERIC_UID_VGEN_D_PDMA_IPCLKPORT_CLK,
> +	CLK_CON_GAT_BLK_PERIC_UID_VGEN_D_SPDMA_IPCLKPORT_CLK,
> +	CLK_CON_GAT_BLK_PERIC_UID_BLK_PERIC_FRC_OTP_DESERIAL_IPCLKPORT_I_CLK,

[Severity: Medium]
Is CLK_CON_GAT_BLK_PERIC_UID_VGEN_LITE_D_PERIC_IPCLKPORT_CLK (0x20a4)
missing from peric_clk_regs[]?

CLK_GOUT_PERIC_VGEN_LITE_D_PERIC_CLK is registered in peric_gate_clks[]
against that offset, so omitting it here leaves the register unsaved across
suspend and resume, and skipped by exynos_arm64_init_clocks() if CMU_PERIC
falls back to manual clock gating mode.

[ ... ]

> +PNAME(mout_clkcmu_peric_ip_user_p) =3D { "oscclk", "dout_clkcmu_peric_ip=
" };
> +PNAME(mout_clkcmu_peric_mmc_card_user_p) =3D { "oscclk", "dout_clkcmu_pe=
ric_mmc_card" };
> +PNAME(mout_clkcmu_peric_noc_user_p) =3D { "oscclk", "dout_clkcmu_peric_n=
oc" };

[Severity: Medium]
Do these CMU_PERIC parent chains bypass the CMU_TOP output gates?

In top_div_clks[], dout_clkcmu_peric_{noc,mmc_card,ip} are parented
directly to mout_clkcmu_peric_* rather than gout_clkcmu_peric_*, leaving
CLK_GOUT_CLKCMU_PERIC_{NOC,MMC_CARD,IP} as unreferenced leaf gates.

If CMU_TOP runs in manual clock gating mode, clk_disable_unused() will gate
those outputs off at late_initcall_sync and cut clocks to CMU_PERIC.
Parenting top_div_clks[] to gout_clkcmu_peric_* (matching clk-exynos5515.c)
keeps the output gates enabled while PERIC clocks are active.

[ ... ]

> +static const struct samsung_mux_clock peric_mux_clks[] __initconst =3D {
> +	MUX(CLK_MOUT_PERIC_IP_USER, "mout_clkcmu_peric_ip_user",
> +	    mout_clkcmu_peric_ip_user_p, PLL_CON0_MUX_CLKCMU_PERIC_IP_USER, 4, =
1),
> +	MUX(CLK_MOUT_PERIC_MMC_CARD_USER, "mout_clkcmu_peric_mmc_card_user",
> +	    mout_clkcmu_peric_mmc_card_user_p, PLL_CON0_MUX_CLKCMU_PERIC_MMC_CA=
RD_USER,
> +		4, 1),

[Severity: Medium]
Should CLK_MOUT_PERIC_MMC_CARD_USER and CLK_GOUT_PERIC_MMC_CARD_SDCLKIN set
CLK_SET_RATE_PARENT?

CMU_PERIC has no internal MMC divider, so without CLK_SET_RATE_PARENT on
both clocks, clk_set_rate() from dw_mci_exynos_adjust_clock() stops in
CMU_PERIC instead of scaling dout_clkcmu_peric_mmc_card in CMU_TOP.

The same applies to the seven dedicated USI functional IPCLK gates
(CLK_GOUT_PERIC_USI00_USI_IPCLK through CLK_GOUT_PERIC_USI04_USI_IPCLK,
CLK_GOUT_PERIC_USI09_USI_OIS_IPCLK, and CLK_GOUT_PERIC_USI10_USI_OIS_IPCLK),
which pass flags =3D 0 and prevent s3c64xx_spi_config() from adjusting their
per-instance CLK_DOUT_PERIC_USI*_USI dividers.

[ ... ]

> +	GATE(CLK_GOUT_PERIC_UART_DBG_PERIC_PCLK, "gout_peric_uart_dbg_peric_pcl=
k",
> +	     "dout_clkcmu_peric_uart_dbg",
> +	     CLK_CON_GAT_BLK_PERIC_UID_UART_DBG_IPCLKPORT_PCLK,
> +	     21, 0, 0),

[Severity: Medium]
Should CLK_GOUT_PERIC_UART_DBG_PERIC_PCLK be parented to
dout_clkcmu_peric_nocp instead of dout_clkcmu_peric_uart_dbg?

All other *_IPCLKPORT_PCLK gates in this block use dout_clkcmu_peric_nocp,
while the separate CLK_GOUT_PERIC_UART_DBG_IPCLK gate is already parented
to dout_clkcmu_peric_uart_dbg.  Using the UART functional divider here
reports the wrong APB bus rate and tracks enable counts on the wrong branch.

[ ... ]

> +static const struct samsung_cmu_info peric_cmu_info __initconst =3D {

[ ... ]

>  static int __init exynos8855_cmu_probe(struct platform_device *pdev)
>  {
>  	const struct samsung_cmu_info *info;
> @@ -1451,7 +2031,11 @@ static int __init exynos8855_cmu_probe(struct plat=
form_device *pdev)
>  }
> =20
>  static const struct of_device_id exynos8855_cmu_of_match[] =3D {
> -	{ },
> +	{
> +		.compatible =3D "samsung,exynos8855-cmu-peric",
> +		.data =3D &peric_cmu_info
> +	}, {
> +	},
>  };

[Severity: Medium]
Can exynos8855_cmu_probe() execute and dereference freed __init memory if
probing happens after free_initmem()?

exynos8855_cmu_of_match[] stores a pointer to __initconst peric_cmu_info,
and exynos8855_cmu_driver is registered permanently via
platform_driver_register() with an __init probe callback.  Setting
suppress_bind_attrs does not stop post-init probing via a DT overlay or a
deferred probe retry, which faults on arm64 once free_initmem() unmaps the
__init region.

Marking exynos8855_cmu_probe() __ref and returning -ENODEV when
system_state >=3D SYSTEM_FREEING_INITMEM (or dropping __init/__initconst on
runtime-reachable probe paths and data) avoids the use-after-free.

[1] https://lore.kernel.org/r/CADrjBPrBMea9kmYG-=3D0w=3DgA6xZYk1+1uFNvjqJUe=
NXeRaxaHZA@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210065023.3056=
582-1-raghav.s@samsung.com?part=3D7
