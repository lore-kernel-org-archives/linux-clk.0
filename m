Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779344;
	b=Y1t3RYo2nCjWopNnAyi0awPFsGM1KJqn/7hSHU7TXf5SsuXJLt00zLOqSADZa49nY3F2
	 5ijUTq7Lm2zEiJxmpE2PDf7VX07g/cH0uN0dTu1v7WSrPwJXOIlN9Lgr2mWnqeFupItEX
	 aYOxZIlUsUf7iOxnz+GpEPBIY97VDam6B53wxijZt8gNZlMgvtI7E1lswlFvKujHi97OZ
	 OwJZ7zNPEyax4C0tcvnLHme2YExVdb6uIyrNNaA089Gvo4a4P09EaLiXe+k/jd3bNISlD
	 NSFH2KUsw+I/pxUD3AtPQE5hXmxJfzvrXkqgbk4fUU9DakZs/pgHu22WoxUBKjbZm+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779344;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vfh4tBHQYGF4qSXYhtSk//kcVF7VfE6snhaFEbjCFxc=;
	b=uAbyOa6soge3DpWV+6u/8YVGgXM9SN6KgLfveEmWJmAtrxEkRcxYol0zmyaXSWQskf7A
	 OL0VTlcBAelkk/x50tckaafbsUQtpyG2wCgDdjuAJp+BLkNyy5z+JegFpsw09d8JNyzsY
	 xmLFIEkVn+aqfIo5XpCLd8ZGWFmHR6Ah+hxk1192hsQuJ5zAJLdfklbaRtJ+8OV8J3WPV
	 KpzAqUKYDGzi50BFNZB3wcmW3DU41u7WQYjlNLTThs5CJy8h8iREkCBQMzicFcQV65hBH
	 VoDq53i1oKUtqYF4Sak76FOqay7Zd3HRVDHa3xugtc85A9CALZVa/OtSVYXHrI/lrOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hOIXF3r/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0472606A31A;
	Sun, 20 Dec 2026 15:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOIXF3r/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 093521F000D9;
	Sun, 20 Dec 2026 15:09:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779344;
	bh=vfh4tBHQYGF4qSXYhtSk//kcVF7VfE6snhaFEbjCFxc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hOIXF3r/8mSYbYkEUyBd13J3/mvaGUlztCaCcP//59aDQQ+ca6QZBhpk3XNM0uP2w
	 GeekcGBz4t/hvXI8Tbcuer5j89luAmOx9/feyXBO27EeM4j6l1u9kJDCoLYAjLhmd3
	 3ZpSRDDv5vddDM5mJhlAJQBrmiIoDN8EID7CUCj9Q6wnduIuZUzefbV4+E9uH4ZHeF
	 L/HUx2TlR5V26rP5bhtQjPJHVj8eFhlqNwoM7x6WIYx7LRY7lnOXIxpZI8ldfsDOxI
	 YHDzGflpzRbFY4X3xtIv+y7gb7PVF4wPw9EGHt1/xR6pK2RoCwMNRKlyQ3ZFgX1ucm
	 zJB3K37U95Y1w==
Message-ID: <sashiko-outbox-280481@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] clk: samsung: exynos7: Add the FSYS0 HSIC and
 USB host clocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-2-54976033741d@gmail.com>
References: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-0-54976033741d@gmail.com>
 <20261220-phy-samsung-usb2-exynos7420-hsic-v2-2-54976033741d@gmail.com>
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
Date: Sun, 20 Dec 2026 15:09:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: samsung: missing pdiv check and rollback in
  samsung_pll3xxx_enable()
--

commit a962b99303927698ae8b31ef9b1ca1955cf99381
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

clk: samsung: exynos7: Add the FSYS0 HSIC and USB host clocks

This commit adds the HSIC PLL, divider, bridge, and PHY clocks to CMU_FSYS0
on Exynos7 and returns 0 from samsung_pll35xx_recalc_rate() when pdiv is 0.

> diff --git a/drivers/clk/samsung/clk-pll.c b/drivers/clk/samsung/clk-pll.c
> index 3d837bd743558..075bad2b45d3d 100644
> --- a/drivers/clk/samsung/clk-pll.c
> +++ b/drivers/clk/samsung/clk-pll.c
> @@ -221,6 +221,10 @@ static unsigned long samsung_pll35xx_recalc_rate(str=
uct clk_hw *hw,
>  	pdiv =3D (pll_con >> PLL35XX_PDIV_SHIFT) & PLL35XX_PDIV_MASK;
>  	sdiv =3D (pll_con >> PLL35XX_SDIV_SHIFT) & PLL35XX_SDIV_MASK;
> =20
> +	/* A powered-down HSIC PLL may not have been programmed yet. */
> +	if (!pdiv)
> +		return 0;
> +
>  	fvco *=3D mdiv;
>  	do_div(fvco, (pdiv << sdiv));
> =20

[Severity: Medium]
What happens if a consumer enables FOUT_HSIC_PLL before clk_set_rate()
programs valid dividers?

samsung_pll3xxx_enable() sets BIT(pll->enable_offs) without checking pdiv
and leaves that bit set if samsung_pll_lock_wait() returns -ETIMEDOUT.
clk_core_enable() does not call ops->disable() or increment enable_count
on error, and samsung_pll35xx_clk_ops has no .is_enabled callback.

That leaves the enable bit stuck in hardware while enable_count stays 0,
so a later clk_set_rate() preserves it in samsung_pll35xx_set_rate() and
locks the PLL without the clock framework knowing it is enabled.  Should
samsung_pll3xxx_enable() reject pdiv =3D=3D 0 and clear the bit on timeout?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-phy-samsun=
g-usb2-exynos7420-hsic-v2-0-54976033741d@gmail.com?part=3D2
