Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748425;
	b=SjukC54Aw7LiLzWM+xFoIPvhVSQ4nxlwWjDoOuC5qH5bkjKX2amtXXv85ww8GW7dmS6I
	 zLzX23I0yBwpd03Y9MeQROHnVYhHAIDIev36GLg96pHJaJ+o6pnXrue6gdNCKYHTqXCCT
	 qdTraY4oHsXSGF0btqhXU0LQVduIxUnpJ56w2P4c755m0SbYmD1wOkH5RXROuepkzBG2e
	 kEPTfGN0fd2YxC5oih9AVKIsm8sDPoHy7CYUWOOt82eDAQx5yuja6g4BkqdDA+DepxdRt
	 fn5QsGNqTOUkkUdEzq6zTKntac6nQYjdDHy8fbOaFq1vP6kE4Xnho7kJHGTcjKTzs+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748425;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rNp8RNmbtvpJbIKfnWd3qTd+fqfK5sX2pjcI2IWA2bs=;
	b=sxYFATb765qWbFSto+vuB9pmvzIP8n/hJzAZDwQPob+D8wWe294wR5DgXIn/ofoDJBjq
	 kfLKnSlHxftQq7DUyWDpkl8sUYN+hHak21PJKil8969SBf7yCXm4GHZnA38lTpZSBnfM2
	 SwBvI6lJNLh1tpIDJ4OcqgbWFChxH8RtV0jYvkqJcoJhDXIqh8sMg9ie1RA/h+/9h43R5
	 rAGwhIcUfD4UMDdU66oqgFbaq8jfFMZ6VAAgxytPJUTIuxGX6TSHQmkGua/t8AHjCCTkE
	 S0tIGa+lff05AqlupzESRKnr+l8yjMtDHCQ/s8ArSNLzjyywLHoRhCDZGqkXmf6pcgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PM/xTJYI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFDF1606A685;
	Tue,  8 Dec 2026 16:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PM/xTJYI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0AED1F00A06;
	Tue,  8 Dec 2026 16:47:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748425;
	bh=rNp8RNmbtvpJbIKfnWd3qTd+fqfK5sX2pjcI2IWA2bs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PM/xTJYI3c7aG6+b8DYbaCZfsMwWT8w3HJudvjmCMRmCWEQKCjNub6c0Xf+bczc0Y
	 lBIEGKuISsaKmu/tPvhKWf94wgS3BA2T2rlFW9WnG6CVrgeCrdawKmTTnm0t67fj2K
	 o/JhzR/7NqRCbNJ/7XCBzGGcj6Pb44ukerRDiB7h9bTUdMwOMzn5S5RSuvdGxvDGTz
	 zkcsZmYYXjUUeF2mTWchIbD1fxbsK1ZcRtfmtJw3+pzkS/Wp+F+j8jTm/keK0E7gO+
	 nCzpI70f4rKEsUCwYZZoUiyiISN3RzOQqZzZlja+E7P78czIZDmy1IJ8qaJKgT+OdA
	 /tbwP+HoBgeVw==
Message-ID: <sashiko-outbox-257081@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT 07/19] clk: mmp: Pass struct device * in clock
 registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org, wsa+renesas@sang-engineering.com, lee@kernel.org
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-7-c6e928b44ea4@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-7-c6e928b44ea4@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 16:47:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: mmp: most PXA1908 clocks still register with NULL struct
  device *
--

commit 36e2948922bae9dc0b6529bd007c0fd92ea0d1a9
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

clk: mmp: Pass struct device * in clock registration

This commit adds a struct device * parameter to mmp_clk_register_apbc()
and passes &pdev->dev when registering clocks directly in the PXA1908
APBC and APMU drivers.

> diff --git a/drivers/clk/mmp/clk-pxa1908-apbc.c b/drivers/clk/mmp/clk-pxa=
1908-apbc.c
> index 85842e9a6cb36..30ebfd9249280 100644
> --- a/drivers/clk/mmp/clk-pxa1908-apbc.c
> +++ b/drivers/clk/mmp/clk-pxa1908-apbc.c
> @@ -73,20 +73,21 @@ static struct mmp_param_mux_clk apbc_mux_clks[] =3D {
>  	{0, "ssp2_mux", ssp_parent_names, ARRAY_SIZE(ssp_parent_names), 0, APBC=
_SSP2, 4, 3, 0, NULL},
>  };
> =20
> -static void pxa1908_apb_periph_clk_init(struct pxa1908_clk_unit *pxa_uni=
t)
> +static void pxa1908_apb_periph_clk_init(struct device *dev,
> +					struct pxa1908_clk_unit *pxa_unit)
>  {
>  	struct mmp_clk_unit *unit =3D &pxa_unit->unit;
>  	struct clk *clk;
> =20
> -	mmp_clk_register_gate(NULL, "pwm01_apb_share", "pll1_d48",
> +	mmp_clk_register_gate(dev, "pwm01_apb_share", "pll1_d48",
>  			CLK_SET_RATE_PARENT,
>  			pxa_unit->base + APBC_PWM0,
>  			0x5, 1, 0, 0, &pwm0_lock);
> -	mmp_clk_register_gate(NULL, "pwm23_apb_share", "pll1_d48",
> +	mmp_clk_register_gate(dev, "pwm23_apb_share", "pll1_d48",
>  			CLK_SET_RATE_PARENT,
>  			pxa_unit->base + APBC_PWM2,
>  			0x5, 1, 0, 0, &pwm2_lock);
> -	clk =3D mmp_clk_register_apbc("swjtag", NULL,
> +	clk =3D mmp_clk_register_apbc(dev, "swjtag", NULL,
>  			pxa_unit->base + APBC_SWJTAG, 10, 0, NULL);
>  	mmp_clk_add(unit, PXA1908_CLK_SWJTAG, clk);
>  	mmp_register_mux_clks(unit, apbc_mux_clks, pxa_unit->base,

[Severity: Medium]
Should the clocks registered through the mmp_register_*_clks() helpers
also receive the provider struct device *?

In pxa1908_apb_periph_clk_init() and pxa1908_axi_periph_clk_init(), only
the 6 direct registrations receive dev.  The remaining 29 go through
mmp_register_*_clks() in drivers/clk/mmp/clk.c, which still pass NULL.

The sibling PXA1908 platform drivers in clk-pxa1908-apbcp.c and
clk-pxa1908-mpmu.c (including mmp_clk_register_factor() in clk-frac.c)
also have &pdev->dev in probe, yet register all of their clocks with
NULL.

If runtime PM is enabled on these controllers, enabling most exported
clocks will bypass provider runtime PM tracking.  Storing dev in struct
mmp_clk_unit for the mmp_register_*_clks() helpers and adding a dev
argument to mmp_clk_register_factor() would cover the remaining clocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-topic-clk_=
chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com?part=3D7
