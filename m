Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758264;
	b=ra7d89yAMFCWrbSrtteC3ULgdxNmgZSoL5vSqT21zF60/CIBTMKNe78nbueeNVH7/9Xr
	 QS5GMpY5UXHG1163r412wo96ktF+9V8njIuocyFfLQ0QdLrXex+81YWtmL46EQS/OYl73
	 1vOGNeDCopcTP2teqNSUXeE78zfWeM3v7wdEe+8Tba2kr9ccbwaE5enGPccw/ZuMQ/HFe
	 +wzoZwYv1HwN64LKY/HxL7gM0eJX53E83/d8SCHX3wRHo74XiFjgnVHp5Baepsvn31vfA
	 kOGyX6MX/mtcDdf8i3QNpQ6omzL4kItVT/TgyFEwQbhe/i2bCK1DxLjAGqUA8/u77yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758264;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e2hlLpkANiW66ntjTuoXAUD4/JJOPzuQcrzIvqj5b8A=;
	b=XzW0b0DUMOsplfx7BW4wwy4/AhdMXV0+QiMKlMvQkD8CzVfjlCmfEU2Rvha4ADTRu6qz
	 UZky7QTMJU5G2bXxAGeu1OIvku/w1U0zqUaFHBJpDX5BOIgWJcPGiMIZJxjPWKc2TfcDn
	 OHSxToFGTVeo0RGH5yJzeFGn7kRQpBV5j4GUp8PzPHMorCCTIsH2B28GNbd/ztcCa6pN3
	 2WqNJM9bZYu75zBBgdo+geXjWKJO2rpojiV21OWbl1ckYxmOIwywWXOwbDmMF5YEtU7E5
	 MbZAvClF4cOwBr4UgGByuyburf8hWQugdzWfT5SV7cEP4+0bmoNhbazTZsQRKRF/dXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6SPIJk8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C481B606A31A;
	Sun, 20 Dec 2026 09:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6SPIJk8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49A1A1F000D9;
	Sun, 20 Dec 2026 09:17:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797758264;
	bh=e2hlLpkANiW66ntjTuoXAUD4/JJOPzuQcrzIvqj5b8A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W6SPIJk8wrVEzqB+7/IRLBd1PBsqQApqDYe8u0DBZhqN4ukxS3Wr1OVIRX/QD1L6b
	 1jE3llLOvMEuqkJxJPfFxng5MH+gLhYLvTept3KIP1fnPXBGDrTvmi0DM1XegEZ+9/
	 Ape165H8AbvUDccYockdDS1/foaN96ENCNrhfXnHybqd1EYnHAmBkGxUdevFhP8mZ8
	 I1ZRYN6KhwkXkOxNqAOIzsCYKckv/4PgR312RrT7PTu/2/8RWWPsLl46o667vjoVJo
	 lTRFJ4qPlwXMjnCBDNHzXrrQw18ezuDC9E5zJVJ2uXkU8t03wT8PXi4fn3Ud4povuH
	 OBanmBwgryQ5g==
Message-ID: <sashiko-outbox-280216@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] phy: samsung-usb2: Add Exynos7420 HSIC support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-4-42e5517ef001@gmail.com>
References: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com>
 <20261220-phy-samsung-usb2-exynos7420-hsic-v1-4-42e5517ef001@gmail.com>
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
Date: Sun, 20 Dec 2026 09:17:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] phy: samsung-usb2: incomplete HSIC reset in
  exynos7420_hsic_power_on()
- [Low] phy: samsung-usb2: CONFIG_ARM64 OF match gate links unreachable
  dead code
--

commit 973b7d35883b60a62f004366f3fd55f9ea6adc95
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

phy: samsung-usb2: Add Exynos7420 HSIC support

This commit adds Exynos7420 HSIC PHY support to the shared Samsung USB2
PHY driver, adding extra clock rate setup and switching the driver's
serialization lock from a spinlock to a mutex.

> diff --git a/drivers/phy/samsung/phy-exynos5250-usb2.c b/drivers/phy/sams=
ung/phy-exynos5250-usb2.c
> index 21b06072f8665..8a0d62810386d 100644
> --- a/drivers/phy/samsung/phy-exynos5250-usb2.c
> +++ b/drivers/phy/samsung/phy-exynos5250-usb2.c

[ ... ]

> @@ -416,3 +430,112 @@ const struct samsung_usb2_phy_config exynos5420_usb=
2_phy_config =3D {
>  	.phys			=3D exynos5420_phys,
>  	.rate_to_clk		=3D exynos5250_rate_to_clk,
>  };
> +
> +static int exynos7420_hsic_power_on(struct samsung_usb2_phy_instance *in=
st)
> +{

[ ... ]

> +	val =3D readl(drv->reg_phy + EXYNOS_5250_HOSTPHYCTRL0);
> +	val &=3D ~EXYNOS_5250_HOSTPHYCTRL0_PHYSWRSTALL;
> +	writel(val, drv->reg_phy + EXYNOS_5250_HOSTPHYCTRL0);
> +
> +	val =3D readl(drv->reg_phy + EXYNOS_5250_HSICPHYCTRL1);
> +	val &=3D ~(EXYNOS_5250_HSICPHYCTRLX_REFCLKSEL_MASK |
> +		 EXYNOS_5250_HSICPHYCTRLX_REFCLKDIV_MASK |
> +		 EXYNOS_5250_HSICPHYCTRLX_SIDDQ |
> +		 EXYNOS_5250_HSICPHYCTRLX_FORCESLEEP |
> +		 EXYNOS_5250_HSICPHYCTRLX_FORCESUSPEND |
> +		 EXYNOS_5250_HSICPHYCTRLX_PHYSWRST);
> +	val |=3D EXYNOS_5250_HSICPHYCTRLX_REFCLKSEL_DEFAULT |
> +	       EXYNOS_5250_HSICPHYCTRLX_REFCLKDIV_12;
> +	writel(val, drv->reg_phy + EXYNOS_5250_HSICPHYCTRL1);

[Severity: Medium]
Is this HSIC reset sequence sufficient to bring up the PHY cleanly,
especially after a suspend/resume cycle?

exynos7420_hsic_power_on() clears EXYNOS_5250_HOSTPHYCTRL0_PHYSWRSTALL
before clearing SIDDQ, FORCESLEEP, and FORCESUSPEND and programming
REFCLKSEL/REFCLKDIV in EXYNOS_5250_HSICPHYCTRL1, and it never pulses
EXYNOS_5250_HSICPHYCTRLX_PHYSWRST high then low.

After exynos7420_hsic_power_off() sets PHYSWRSTALL along with SIDDQ,
FORCESLEEP, and FORCESUSPEND, the next power-on releases PHYSWRSTALL
while the HSIC PHY is still powered down, unlike exynos5250_power_on()
which holds PHYSWRST asserted for 10 us after clearing those bits.

In addition, the read-modify-write on EXYNOS_5250_HSICPHYCTRL1 does not
clear EXYNOS_5250_HSICPHYCTRLX_UTMISWRST, so if UTMI reset was left
asserted by reset defaults or firmware, the PHY stays stuck in reset.

[ ... ]

> diff --git a/drivers/phy/samsung/phy-samsung-usb2.c b/drivers/phy/samsung=
/phy-samsung-usb2.c
> index 307d33a244322..6756eb1b1e57d 100644
> --- a/drivers/phy/samsung/phy-samsung-usb2.c
> +++ b/drivers/phy/samsung/phy-samsung-usb2.c

[ ... ]

> @@ -121,6 +160,7 @@ static const struct of_device_id samsung_usb2_phy_of_=
match[] =3D {
>  	},
>  #endif
>  #ifdef CONFIG_PHY_EXYNOS5250_USB2
> +#ifndef CONFIG_ARM64
>  	{
>  		.compatible =3D "samsung,exynos5250-usb2-phy",
>  		.data =3D &exynos5250_usb2_phy_config,
> @@ -129,6 +169,12 @@ static const struct of_device_id samsung_usb2_phy_of=
_match[] =3D {
>  		.compatible =3D "samsung,exynos5420-usb2-phy",
>  		.data =3D &exynos5420_usb2_phy_config,
>  	},
> +#else
> +	{
> +		.compatible =3D "samsung,exynos7420-usb2-phy",
> +		.data =3D &exynos7420_usb2_phy_config,
> +	},
> +#endif
>  #endif
>  #ifdef CONFIG_PHY_S5PV210_USB2
>  	{

[Severity: Low]
Does gating samsung_usb2_phy_of_match on CONFIG_ARM64 leave unreachable
code linked into phy-exynos-usb2.o on both ARM32 and ARM64?

PHY_EXYNOS5250_USB2 unconditionally builds all of phy-exynos5250-usb2.o
with external linkage for exynos5250_usb2_phy_config,
exynos5420_usb2_phy_config, and exynos7420_usb2_phy_config, even though
Exynos7420 shares no functions with Exynos5250.

As a result, ARM64 Exynos builds link the Exynos5250/5420 functions and
tables as dead code, and ARM32 Exynos5250/5420 builds do the same for
Exynos7420.  Either introducing a separate PHY_EXYNOS7420_USB2 Kconfig
option or dropping the #ifndef CONFIG_ARM64 split would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-phy-samsun=
g-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com?part=3D4
