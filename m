Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002505;
	b=X0Ca0b7IEue/HKZM1tp1IjzfczYNrZR1mXxRZNq561/MTpxbBpTgwRLV8MtnbpzNnxmK
	 xFl+Dy5FkstUzYm23O27/07QBvElT5uk3aHyBmiS3mxPbItz+Wm/fGf6xUXL02as70T5D
	 ycWEmD4mM/yJ84Ne0pY5BCKfqYW4tfgzZirOTiMILIabEVAbmYN8r6/fw4GJpbi5vXb2c
	 7tnr9K6eTihUG5V6hxwmiiHc0zqu+2xgK6G5qAIG+CRzF0E7EZXJBLkuILOAP9+PB7L/P
	 LZrP+DcN+8Cf/ZcmBKOJMmaVpUS9h+J1CVWB9B3G1dFl+QEWPsoloXXX701so1jIDVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002505;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=yVTuU/P+81gATY8xhKQY+fcxGcCOBbDqgDzyqkq9/TE=;
	b=oCKg31DyY2tXxQjb7S1QUboNVsL5aNelkdxqmrKr2lcXysJYrN67GegoLhIA4EHBZeX6
	 WVuTJ6Klw9+8U7S5i8H/l18ccmkfOOxkoBBllETP8/YgfYoUSJ7+3FpnZG09eOy0BvSoq
	 LOOG/LA5nhgIqXSJwuia5g93eKuSXu8rbCkftHp6HNfh1oOsH7Vjka1/jo4aGyaWkuIXE
	 ql/3SNlMf3eGC1fqiVB0KfxMp8/CyhlJZ6pz4LP/p8/jOBfgm33eluhx7js9yXYK1vTOz
	 vWF3H99AJRK5oJd0h/nHeZMsXJLuHg7uBpC0+Dj+JTZ3cZR754nsUfw7h97Q3CUkhAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UW4XJg3Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C55A3606A31C;
	Mon, 30 Nov 2026 01:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UW4XJg3Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 357491F00896;
	Mon, 30 Nov 2026 01:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796002505;
	bh=yVTuU/P+81gATY8xhKQY+fcxGcCOBbDqgDzyqkq9/TE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UW4XJg3Zd8OSDoESPJMKf2CftkUhMxrBj/amdscMl8ItWDd/ufv1SgznXlqB+yqrJ
	 eEWM7y8me4i4k1U3r6cZ5B7F7VS+MKN0bjb3klfnwAtfms/2Riis/ALQWlLVOsbrRB
	 +Z5PNP4fWitXVECcDKcAZt6w1pSxOAKAKT41LncC5RJp9jkSP4mWViFsMOAGENVhtt
	 0rcEa9a32ocoE6JzF4G6VECRYytYm5Y/XW2MCLX29wUW/vtZL8m1oe6LKctiyK87NY
	 8KPxCwpZjagpLN4J0nIFHqtF3WeTqV4YX8Qske21S63YNud/PSyFjoPYyBWFR8CHvP
	 NOrVLRPNSmKlA==
Message-ID: <sashiko-outbox-240208@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 8/8] clk: en7523: add support for Airoha AN7583
 clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>, linux-clk@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261130012507.660547-9-ansuelsmth@gmail.com>
References: <20261130012507.660547-1-ansuelsmth@gmail.com>
 <20261130012507.660547-9-ansuelsmth@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 01:35:04 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: en7523: unchecked en7581_register_clocks() return in
  an7583_clk_hw_init()
--

commit 9ef5aa8e833843fe127e6fd5746ea40e75110952
Author: Christian Marangi <ansuelsmth@gmail.com>

clk: en7523: add support for Airoha AN7583 clock

This commit adds clock and reset controller support for the Airoha AN7583
SoC to the en7523 clock driver.

> diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
> index e91fb9c066c30..07d9e18875808 100644
> --- a/drivers/clk/clk-en7523.c
> +++ b/drivers/clk/clk-en7523.c

[ ... ]

> @@ -1462,6 +1648,43 @@ static int en7581_clk_hw_init(struct platform_devi=
ce *pdev,
>  	return en7581_serdes_phy_register(&pdev->dev);
>  }
> =20
> +static int an7583_clk_hw_init(struct platform_device *pdev,
> +			      struct clk_hw_onecell_data *clk_data)
> +{
> +	struct en_clk_priv *priv =3D platform_get_drvdata(pdev);
> +	struct device *dev =3D &pdev->dev;
> +	struct regmap *map;
> +	void __iomem *base;
> +	u32 val;
> +	int ret;
> +
> +	map =3D syscon_regmap_lookup_by_phandle(dev->of_node, "airoha,chip-scu"=
);
> +	if (IS_ERR(map))
> +		return PTR_ERR(map);
> +
> +	base =3D devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(base))
> +		return PTR_ERR(base);
> +
> +	priv->base =3D base;
> +
> +	en7581_register_clocks(dev, clk_data, map, base);

[Severity: Medium]
Should the return value of en7581_register_clocks() be checked here, as in
en7581_clk_hw_init()?  If an allocation or clock registration fails inside
en7581_register_clocks(), probe still succeeds and registers clk_data with
unpopulated NULL clk_data->hws[] entries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130012507.6605=
47-1-ansuelsmth@gmail.com?part=3D8
