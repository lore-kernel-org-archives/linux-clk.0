Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935202;
	b=BTm81C5wIZZcvMgLzRfoAGO6jWRhpfkDgbtq+1sBGMRVtDBobu2OlW7j2dd15hor1FW4
	 8b1WUsTvjnuZrI2/w5SC83Edy5jVRTZX5wLTWLqi+YXtnOBTrcOWGV5kmVmwNAWTjLM5k
	 ZsqblBabXjs3ywbA/rOzFPJanKi/cCx9D2x18/N5vfaIuZk7rvU8oksGmqU2ZEy9f/ycF
	 nlwRlTIVe3EWenWJcWQ7/9r6bNNfHGPqIFuY439D8JXS0szjuktL7e0B8Jys+qG3id416
	 SKjUsDg7Y5mOutparS9Of6uxdSCyZMl8DW2E+XyssnkCUrYS0hBP5nRbf7bo8ukn/nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935202;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O5MA90byD96/evPzRkTvL2GvZsdJIFZjsetOGpikK4c=;
	b=b3MJ1AsKAGeXgzzk3ph036+vKLuYZ8nhlcbCWQOdDRXrbaJVbJbIcYv0EGp3dFo4WPt2
	 EF+VUA8OjZIvJS/rCEP1SDljh9Nb3gWzv2LH/AHGZCBRjWHFLQWFymzr+65IMOBq7Mg/2
	 HsHUCkjhR/zsDRsY2sjY6/lxs19b9nvBuKdxYkPyhnWzBo1vcXHO9XVpdP33mXy/0pDGS
	 e7aEU1GT9AWAb0L/csL7UrMAojDQnvnF+sHYiN0KGYWKgVAWhwDw0n051UCFzEasOyaDk
	 6fcSWRyQPIuP0xdWlODgJb4GNPFrrkAY3bv5v+x/CrkFLQBmEuv+3d/7HlC+u2HjDvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEonCRNM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 181F7606A32D;
	Thu, 10 Dec 2026 20:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEonCRNM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B855D1F0092B;
	Thu, 10 Dec 2026 20:40:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935202;
	bh=O5MA90byD96/evPzRkTvL2GvZsdJIFZjsetOGpikK4c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eEonCRNMWbWvR8Kx/PQxloi9kJhkY2fj0LZeD8QesElBlsEz95Pmz/sV1qVyO7Ipv
	 6BitwryScSVVHx17tAP1/C1o0KnHIFwzexlBlZPRPYiozGbXY/Brm2F9EaMe2XfNdC
	 GWZtsY5dh2wbPTYyUCSIctiZOjV5bmzDOgbPOVDtOi9rrbV5tr8dbJKGMDidIxm0TV
	 OYiyEMisVP6Wo3vHsAMdxa0TloQKGn8QKVVAh4V8CbpB9M5Fd8nMMqEoCm8eOgGULH
	 t+Ns2gqAJN28REF8kGo0G+F1/p7ZcCeK0Yi5I6s89DKe8wh3PV0JIJ+uGiGv345z0X
	 2NJ5D52gjkpqA==
Message-ID: <sashiko-outbox-262039@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 6/7] clk: add a driver for the Atheros/Qualcomm ath79
 PLL controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210201648.76083-7-rosenp@gmail.com>
References: <20261210201648.76083-1-rosenp@gmail.com>
 <20261210201648.76083-7-rosenp@gmail.com>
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
Date: Thu, 10 Dec 2026 20:40:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: ath79: async probe can cause permanent -EBUSY in
  ath79_wdt_probe()
--

commit 7696ddbdba503334dc3c8d17e7f24d916e900d0a
Author: Rosen Penev <rosenp@gmail.com>

clk: add a driver for the Atheros/Qualcomm ath79 PLL controller

This commit adds a clock driver in drivers/clk to replace
arch/mips/ath79/clock.c.  It registers the reference and CPU clocks early
via CLK_OF_DECLARE_DRIVER(), and registers the remaining clocks from a
platform driver at arch_initcall.

> diff --git a/drivers/clk/clk-ath79.c b/drivers/clk/clk-ath79.c
> new file mode 100644
> index 0000000000000..95a2c4302832a
> --- /dev/null
> +++ b/drivers/clk/clk-ath79.c

[ ... ]

> +static struct platform_driver ath79_clk_driver =3D {
> +	.probe =3D ath79_clk_probe,
> +	.driver =3D {
> +		.name =3D "ath79-clk",
> +		.of_match_table =3D ath79_clk_of_match,
> +		.suppress_bind_attrs =3D true,
> +	},
> +};
> +
> +/*
> + * Register early, so that the DDR and AHB clocks are there before the
> + * device_initcall drivers that use them probe.
> + */
> +static int __init ath79_clk_driver_init(void)
> +{
> +	return platform_driver_register(&ath79_clk_driver);
> +}
> +arch_initcall(ath79_clk_driver_init);

[Severity: Medium]
Should ath79_clk_driver set .probe_type =3D PROBE_FORCE_SYNCHRONOUS to avoid
a regression in ath79_wdt_probe() when asynchronous probing is enabled?

ath79_clk_early_init() calls of_clk_add_hw_provider(), which marks the PLL
fwnode initialized (FWNODE_FLAG_INITIALIZED) while no driver is bound yet.
fw_devlink_create_devlink() then skips creating a supplier device link from
the watchdog node to the PLL.

With driver_async_probe=3D*, ath79_clk_probe() runs asynchronously and
ath79_wdt_probe() can execute before ATH79_CLK_AHB is registered:

drivers/watchdog/ath79_wdt.c:ath79_wdt_probe() {
	if (wdt_base)
		return -EBUSY;

	wdt_base =3D devm_platform_ioremap_resource(pdev, 0);
	if (IS_ERR(wdt_base))
		return PTR_ERR(wdt_base);

	wdt_clk =3D devm_clk_get_enabled(&pdev->dev, "wdt");
	if (IS_ERR(wdt_clk))
		return PTR_ERR(wdt_clk);
}

Previously arch/mips/ath79/clock.c registered ATH79_CLK_AHB early, so
devm_clk_get_enabled() never returned -EPROBE_DEFER.  When it does, devres
unmaps the region while leaving the static wdt_base non-NULL, so every
deferred-probe retry fails permanently with -EBUSY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210201648.7608=
3-1-rosenp@gmail.com?part=3D6
