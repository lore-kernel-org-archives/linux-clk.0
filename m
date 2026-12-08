Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773290;
	b=bcCZL7m/iG+i+LZDIXWuqdbe8j1ZKbbc2vLwMsfuwvC6A7Ch7837wcmBKlWllflgP0BM
	 jf1uqyj2V4cwCHZYG2B1nEPbwHBQwpu6QC+Yl9ofzDk61qYAFaSwbGAUaYr9Sdw4+KquB
	 3s+/E3AMqoxvAg7QpJgdl6sbGOJ9hfN4mXR49gVfOOXkapurSnSop+2WU8BUmLggBm9hY
	 sNhewCmzgg6VIypofxL1OVgsM+NjyrnFtWkCLZSl/jPshD65yAvMIpChOsq8TwBhdgsFP
	 wJEW4x7iJPG2SJyk5EjAxwOSPEl1kyKDfZIbBjVkDHBgxyxngbG3x+IIYkY1ZxA30WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773290;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=70oiMkNWjjuMfQIlWx87jXK6ve0ArrUpx78rYtslsXs=;
	b=UywmUF1nEMBwahqTby0oZs2hTaVpUYCuJwPigIpfRQgaeTExhg39XKMA/OAYbePG4+C1
	 d11F2Arktpv4vm+7ddBWyqkJQoekx3Ns0FCJNZTGBdJiAZvNrj64mAmsgFjHkyXqzMtzh
	 uZDnasiE9nCoCJrVnx+yLcRofhaJlsMqfJYavMUPAbrUOriJhtumu55m8bww8SIT1do6p
	 SUkYRnlR8JHoLnZ6SrNqOLKjF1EafxcE+CnZcjVVtQ9iXpdory7H4/mrvLuZNWNErH5Fk
	 mEFJuIZjogoZF0WbHv7QzrTrXx+QUudItN7xeTjbV8sAhUVI/ulnK1BewTuCVTfhlUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmJKxYfp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCEC3606A32D;
	Tue,  8 Dec 2026 23:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmJKxYfp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 640F51F0092B;
	Tue,  8 Dec 2026 23:41:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796773290;
	bh=70oiMkNWjjuMfQIlWx87jXK6ve0ArrUpx78rYtslsXs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GmJKxYfpEj/tPs1RFMlfvXMPED3M+gmvJDqvJXLPMb1dv73n6ccAS1nF9UpV/m5Cm
	 supXjATFGu9s55nqeT3EpB86l3JRT7jGitdJyXGE5Mbl7utboj+MLsRsZFBcSLFY8X
	 tNzbht/rs9Feq84ATOM+5M1zWlGWehlC0vdALf/XvXpqu3sbjCQMtzG0jn17J1g60C
	 SeRn+vCNzP7fnOpDIwdjzlC6Mg3iocxzcfQvOh7WLcQt22GN/R62K8kn1r9iMtPbbn
	 XcioU5yoeEETPJEhtsjgZnh4Fa+FsTcANzDCXb8mbxlNp64Oxj/C0VFM7+lAO4gszE
	 PM9dsBx4waLyA==
Message-ID: <sashiko-outbox-257677@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 6/7] clk: add a driver for the Atheros/Qualcomm ath79
 PLL controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208232309.156415-7-rosenp@gmail.com>
References: <20261208232309.156415-1-rosenp@gmail.com>
 <20261208232309.156415-7-rosenp@gmail.com>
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
Date: Tue, 08 Dec 2026 23:41:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: ath79: missing rollback and updating check in
  ath79_pcie_pll_prepare()
- [Medium] clk: ath79: async probe can cause permanent -EBUSY in
  ath79_wdt_probe()
--

commit 27703fb8db1bf78a00e49759654b5fdcebebe669
Author: Rosen Penev <rosenp@gmail.com>

clk: add a driver for the Atheros/Qualcomm ath79 PLL controller

This commit adds a common clock driver for Atheros/Qualcomm ath79 SoCs to
replace arch/mips/ath79/clock.c, registering the reference and CPU clocks
early via CLK_OF_DECLARE_DRIVER() and the remaining clocks from a platform
driver.

> diff --git a/drivers/clk/clk-ath79.c b/drivers/clk/clk-ath79.c
> new file mode 100644
> index 0000000000000..224f026617867
> --- /dev/null
> +++ b/drivers/clk/clk-ath79.c

[ ... ]

> +static int ath79_pcie_pll_is_prepared(struct clk_hw *hw)
> +{
> +	struct ath79_pcie_pll *pll =3D to_ath79_pcie_pll(hw);
> +
> +	return !(readl(pll->reg) & (pll->pwd | pll->bypass));
> +}
> +
> +static int ath79_pcie_pll_prepare(struct clk_hw *hw)
> +{
> +	struct ath79_pcie_pll *pll =3D to_ath79_pcie_pll(hw);
> +	u32 t;
> +	int ret;
> +
> +	/*
> +	 * Every write freezes the high speed clocks for about 60 us, so
> +	 * leave a PLL that the bootloader already started alone.
> +	 */
> +	if (ath79_pcie_pll_is_prepared(hw))
> +		return 0;
> +
> +	t =3D readl(pll->reg) & ~pll->pwd;
> +	writel(t, pll->reg);
> +	ret =3D ath79_pcie_pll_wait(pll);
> +	if (ret)
> +		return ret;
> +
> +	writel(t & ~pll->bypass, pll->reg);
> +	return ath79_pcie_pll_wait(pll);
> +}

[Severity: Medium]
Can a timeout in ath79_pcie_pll_prepare() leave the PLL half-configured and
cause a retry to return false success?

When the second ath79_pcie_pll_wait() times out, ath79_pcie_pll_prepare()
returns -ETIMEDOUT with both pll->pwd and pll->bypass cleared, and
clk_core_prepare() does not call unprepare() on failure.  Because
ath79_pcie_pll_is_prepared() ignores pll->updating, a subsequent
clk_prepare() short-circuits and returns 0 even while the PLL update is
still in progress.

A timeout on the first wait likewise leaves pll->pwd cleared without
rolling it back.  Restoring the cleared bits on timeout and including
pll->updating in ath79_pcie_pll_is_prepared() would keep the hardware state
consistent.

[ ... ]

> +static struct platform_driver ath79_clk_driver =3D {
> +	.probe =3D ath79_clk_probe,
> +	.driver =3D {
> +		.name =3D "ath79-clk",
> +		.of_match_table =3D ath79_clk_of_match,
> +		.suppress_bind_attrs =3D true,
> +	},
> +};

[Severity: Medium]
Can asynchronous probing of ath79_clk_driver cause ath79_wdt_probe() to
fail permanently with -EBUSY?

ath79_clk_early_init() leaves ATH79_CLK_AHB as ERR_PTR(-EPROBE_DEFER) and
calls of_clk_add_hw_provider(), which marks the PLL fwnode initialized so
fw_devlink_create_devlink() skips creating a supplier link to the PLL.

With driver_async_probe=3D* or driver_async_probe=3Dath79-clk, ath79_clk_pr=
obe()
can run asynchronously after arch_initcall_sync, letting ath79_wdt_probe()
run first and get -EPROBE_DEFER:

drivers/watchdog/ath79_wdt.c:ath79_wdt_probe() {
	if (wdt_base)
		return -EBUSY;

	wdt_base =3D devm_platform_ioremap_resource(pdev, 0);
	if (IS_ERR(wdt_base))
		return PTR_ERR(wdt_base);

	wdt_clk =3D devm_clk_get_enabled(&pdev->dev, "wdt");
	if (IS_ERR(wdt_clk))
		return PTR_ERR(wdt_clk);
	...
}

Because ath79_wdt_probe() leaves static wdt_base set on -EPROBE_DEFER,
devres unmaps the region while every deferred retry fails with -EBUSY.
Previously arch/mips/ath79/clock.c registered ATH79_CLK_AHB early; setting
.probe_type =3D PROBE_FORCE_SYNCHRONOUS on ath79_clk_driver avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208232309.1564=
15-1-rosenp@gmail.com?part=3D6
