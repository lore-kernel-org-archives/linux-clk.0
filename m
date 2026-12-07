Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680640;
	b=shRw5QYslgbKLNV/1DOaY0Y8By9A/A4TgP7MR1Bpd5KkLjV5JwBBBFarSy+a780qA49C
	 xJ9cnPCXhLaRgxqjFCWdifIuRe+fVRmw291xut4e82AdFhTPn7P1qZth2I4rhe9QHlx9r
	 pmMb6PCpQDLtnlIQxHXnwx/javka9RUQXHUpGMqJClxNOkiG8K76f9iru2QahQ9ZPrE78
	 r+pNRJzeqFLaeQJ5KMaWyPcZRSjKwHHasynjuXdp1N8ZKMOygQQqQ2ocWNqxaRqC/K1fd
	 eZEWYRS27p+pphDwM/ZPvA2ZUMetXCGsjFlPijm45xz1JB1FnB3q+ugN9sKv14fkJPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680640;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0Sff08FLajbM4aS4qLg6q8QqRtLCELlXrLE+yU1T3Ms=;
	b=LJIWiB8fXWxV2UGYjvqE7zLzJpYo2MIvEV6VTB25WDL2ygD/xAMkcig9aqOrPiNF9oJS
	 6Jj0XzmyuPYdhwgFIFJxUJernqDOwQ1gUq5kvPj3tSFZ5zIoz+ZqEvO0iu1CCsRy3C/BW
	 JWlf/dQ//W6Bx5ojQHvxe1UwhuHdG1c38rIe3BGLgXpEv8/SjpvevKBiha9l3pMhxjo1p
	 ZqA1ZU/XeTNuSXe0YmkVYzlNiQZulGVtDR9BYV3l9QdKlEdjawO/3F3xb+q7bK56e4SI+
	 Z0EhQx0Nj9BQflq6wkqJMTXrEZ1uZM9sWVPbljsD1rcjNKthEn+gylrexnpG8fYNkfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HDMXMyN2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C366606A31C;
	Mon,  7 Dec 2026 21:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HDMXMyN2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAE8E1F00936;
	Mon,  7 Dec 2026 21:57:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680640;
	bh=0Sff08FLajbM4aS4qLg6q8QqRtLCELlXrLE+yU1T3Ms=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HDMXMyN2qwGU3Fb0KD3NQtxynnrxyWaGug+Sg9wkbov/72XjEnmCMyKa7ITCWkASB
	 c9qOUr9P9sH2jYihEhSkiZxijg8ZnqKWmXMADd/u4cEOI0EXkswfwKfaLI8DVQTbE+
	 KUVnprFdgIaVU/HLp8s4NtATH738WYb7d8C5mbjmyU9LfHNTX4v9t5q4tdVcorWs2e
	 KwgbZuenUJr2eJCiF6YX9KnNMRx5HVlvwQXGH7rZabVAhjYw1CASVDZ1pDDEGRQ91q
	 GesOl5nNAM5S0+79buzLgaZW3+wGwZy1P6RZrtYX8zJRQogm+oXHFQgGYS6lWJz1MV
	 bIE2vmTf5SWRA==
Message-ID: <sashiko-outbox-255221@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/7] clk: add a driver for the Atheros/Qualcomm ath79
 PLL controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207204207.55818-7-rosenp@gmail.com>
References: <20261207204207.55818-1-rosenp@gmail.com>
 <20261207204207.55818-7-rosenp@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:57:19 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] clk: ath79: missing HAS_IOMEM dependency breaks COMPILE_TEST
  builds
- [Medium] clk: ath79: racy hws update and skipped orphan reparent in
  ath79_clk_probe()
- [Medium] watchdog: ath79: stale wdt_base causes -EBUSY on deferred AHB
  clock probe
--

commit d012a0547a62004a34cb889157bcdac6eaecc30d
Author: Rosen Penev <rosenp@gmail.com>

clk: add a driver for the Atheros/Qualcomm ath79 PLL controller

This commit adds a common clock driver for Atheros/Qualcomm ath79 SoCs to
replace arch/mips/ath79/clock.c, registering the reference and CPU clocks
early via CLK_OF_DECLARE_DRIVER() and the remaining clocks in a platform
driver.

> diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
> index 97db129f184ec..09d0e330b2343 100644
> --- a/drivers/clk/Kconfig
> +++ b/drivers/clk/Kconfig
> @@ -66,6 +66,18 @@ config COMMON_CLK_APPLE_NCO
>  	  found on Apple SoCs such as t8103 (M1). The blocks are typically
>  	  generators of audio clocks.
> =20
> +config COMMON_CLK_ATH79
> +	bool "Clock driver for Atheros/Qualcomm ath79 SoCs" if COMPILE_TEST
> +	depends on ATH79 || COMPILE_TEST
> +	depends on OF
> +	default ATH79

[Severity: Medium]
Does COMMON_CLK_ATH79 need a dependency on HAS_IOMEM?

clk-ath79.c calls devm_ioremap() in ath79_clk_probe() and of_iomap() in
ath79_clk_early_init(), neither of which is available when HAS_IOMEM is
disabled.  Under COMPILE_TEST on architectures without IOMEM such as UML
(where NO_IOMEM is enabled by default) or s390 without PCI, enabling
COMMON_CLK_ATH79 causes link failures with undefined references to
devm_ioremap() (and of_iomap() where OF_ADDRESS is also disabled).

[ ... ]

> diff --git a/drivers/clk/clk-ath79.c b/drivers/clk/clk-ath79.c
> new file mode 100644
> index 0000000000000..3f2b892770bbe
> --- /dev/null
> +++ b/drivers/clk/clk-ath79.c

[ ... ]

> +	/*
> +	 * Hand the clocks to the provider registered early. Nothing can
> +	 * fail from here on, and the driver can't be unbound.
> +	 */
> +	for (i =3D 0; i < ATH79_CLK_NUM; i++)
> +		ath79_clk_data->hws[i] =3D hws[i];
> +
> +	return 0;
> +}

[Severity: Medium]
Can updating ath79_clk_data->hws[] in place race with concurrent clock
lookups and leave downstream orphan clocks unreparented?

ath79_clk_early_init() already published ath79_clk_data via
of_clk_add_hw_provider(), so consumers can look up clocks concurrently
under of_clk_mutex while ath79_clk_probe() overwrites the array with
plain stores and no publish ordering:

CPU0                              CPU1
ath79_clk_probe()
  devm_clk_hw_register_...()
                                  of_clk_get_hw_from_clkspec()
                                    mutex_lock(&of_clk_mutex)
                                    of_clk_hw_onecell_get()
  ath79_clk_data->hws[i] =3D hws[i]     return hw_data->hws[idx]  <-- data =
race
                                    mutex_unlock(&of_clk_mutex)
                                  clk_hw_create_clk()
                                    core =3D hw->core

In addition, __clk_core_init() runs clk_core_reparent_orphans_nolock()
while ath79_clk_data->hws[] still holds ERR_PTR(-EPROBE_DEFER), leaving
orphan clocks referencing late PLL outputs stuck at rate 0 and skipping
of_clk_set_defaults().

Re-registering the provider with of_clk_del_provider() and
of_clk_add_hw_provider() (or registering a fresh clk_hw_onecell_data via
devm_of_clk_add_hw_provider(), as clk-mt7621.c does) would serialize
publication under of_clk_mutex and trigger orphan reparenting.

> +static struct platform_driver ath79_clk_driver =3D {
> +	.probe =3D ath79_clk_probe,
> +	.driver =3D {
> +		.name =3D "ath79-clk",
> +		.of_match_table =3D ath79_clk_of_match,
> +		.suppress_bind_attrs =3D true,
> +	},
> +};
> +builtin_platform_driver(ath79_clk_driver);

[Severity: Medium]
Can deferring ATH79_CLK_AHB to device_initcall break ath79_wdt probing?

Previously arch/mips/ath79/clock.c registered ATH79_CLK_AHB early in
of_clk_init().  Now ath79_clk_early_init() returns -EPROBE_DEFER for it
while marking the fwnode initialized via of_clk_add_hw_provider(), and
ath79_clk_driver registers at the same device_initcall level as
ath79_wdt_driver.

With asynchronous probing (such as driver_async_probe=3D*), ath79_wdt_probe=
()
can run before ath79_clk_probe() finishes and receive -EPROBE_DEFER:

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

Because wdt_base is assigned before devm_clk_get_enabled() and never
cleared on error, devres unmaps the region while leaving wdt_base
non-NULL.  Every deferred-probe retry then fails permanently with -EBUSY.

Clearing wdt_base on error in ath79_wdt_probe() (or registering
ath79_clk_driver earlier, e.g. via arch_initcall like clk-mt7621.c) would
avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207204207.5581=
8-1-rosenp@gmail.com?part=3D6
