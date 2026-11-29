Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795956501;
	b=NlcjtKZbF7Vv1jEtQVJL3YrPqq8vsnZxD04VTjGidN2C4VIRJFrrx3FtngfVqFdrcdU+
	 RkbwsmfV7PMAc/AFvTeUkAv+DUjGZjYtCYNGPnK1B9l8JaEqVceGt5X9z8TrXettS0CAc
	 hYLSdE7h/ydmt1hyFFA/G7TOGDx8zmM+NbBC7TdVTyL6aLYzk4yzhoDcnWgbYe1PIVQs3
	 /C1lfncTcMf4XsCiDKU60EbTA5Lje7Sd/MzH19+qWLDw1d8Te0B0oTuQXib2wCWKOAKZ9
	 7aohYwl6DqmhGFLmZDzDHPa5H2OU9XuuTdVyRNkZE8hpxE6YkmwazYgFY8bvmOyU2yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795956501;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KG4k/ysu0AsSV4pgEs1T9LVCZX7o1yfzU4nqWJ81g7k=;
	b=5HOVRbYJJyiyl0/Hr46M82yLW+613nIw2E61MvrflCdGCWW0JLkBYTUGNrRVtQKf2Xet
	 HozevwAnxytsLVHSiZKttnX8ZVdRuvLiO4j0HztxloV7XIh8stGaaWq+R6DIWXHOJH2Br
	 1/2Yewd1HQXybIDCFR1Ja+d4HIOgbOb31y8Uw/RJylrjdMdkacxkgKIwQQ8BkDMHZ4N7f
	 ddA3tqSPDxC7LGYaXiZ6/vU9zVppLUXR1NDaEh9jzwg4qxbCwVZ5ZgmXbIqANnGi1BzPV
	 skplQhYvgXprmHRqPvgH+KVqEsw7s2pgNSHR2bne5358l+4DhJ05jSloUrNlE5/un6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWGyXKMX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8308E606A325;
	Sun, 29 Nov 2026 12:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWGyXKMX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A89C91F000C1;
	Sun, 29 Nov 2026 12:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795956501;
	bh=KG4k/ysu0AsSV4pgEs1T9LVCZX7o1yfzU4nqWJ81g7k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HWGyXKMXn23tQ8SV63u1I4M2ZFfW8k6kW8RwOMvegJrKyJV6z5XxZNVHUhLzxCK0x
	 Rb/FjwmjsJax2DBU4G/FW97lOlxYa7wYrVSIJ/CklW/Crww1qdYnQsZG6rDmPEND5Z
	 fQL31PC2u9Ohvf9q7ppYMX0Csj/l/2obqwhQ/lu6Di9rHZEfeAgRr8YgSHWAsh9A07
	 lgYHo/oR6kyjbbMIAshq1LTDmWzFFZ4KKJ9uNxA1rjfmXMarPtoAcpEiRsCVC46uha
	 P2xe3Ttz1sMyDqAFSJ4SBXymTPGKX83afVTxLESODoCapysZ7SPBVaXSAz5RYcyEae
	 TdzUn5Kv1BfKA==
Message-ID: <sashiko-outbox-239606@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 05/16] phy: spacemit: add Innosilicon DP TX PHY
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cody Kang" <codykang.hk@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261129-k3-display-v4-5-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-5-ce6cf7988202@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 12:48:20 +0000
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
- [Medium] phy: spacemit: restore DPTX_ANA_BG_EN_RCAL after
  k3_inno_dp_phy_exit()
--

commit db47538992daf82cf49bc60c2552401b3362a0b7
Author: Cody Kang <codykang@vsit.ai>

phy: spacemit: add Innosilicon DP TX PHY driver

This commit adds a PHY and pixel-clock provider driver for the Innosilicon
DisplayPort transmit PHY on the SpacemiT K3 SoC.

> diff --git a/drivers/phy/spacemit/phy-k3-inno-dp.c b/drivers/phy/spacemit=
/phy-k3-inno-dp.c
> new file mode 100644
> index 0000000000000..75ec9e16d2757
> --- /dev/null
> +++ b/drivers/phy/spacemit/phy-k3-inno-dp.c
[ ... ]
> +/* Bandgap and lane supplies back on after exit. */
> +static int k3_inno_dp_phy_init(struct phy *phy)
> +{
> +	struct k3_inno_dp_phy *p =3D phy_get_drvdata(phy);
> +	struct regmap *rm =3D p->regmap;
> +	int ret;
> +
> +	ret =3D regmap_set_bits(rm, DPTX_ANA_TX_CTRL6, DPTX_ANA_BG_EN);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_set_bits(rm, DPTX_ANA_TX_ENABLE,
> +			      DPTX_ANA_TX_EN_LDO_D3 | DPTX_ANA_TX_EN_LDO_D2 |
> +			      DPTX_ANA_TX_EN_LDO_D1 | DPTX_ANA_TX_EN_LDO_D0 |
> +			      DPTX_ANA_TX_EN_DRV_D3 | DPTX_ANA_TX_EN_DRV_D2 |
> +			      DPTX_ANA_TX_EN_DRV_D1 | DPTX_ANA_TX_EN_DRV_D0);
> +	if (ret)
> +		return ret;
> +
> +	return regmap_set_bits(rm, DPTX_ANA_TX_CTRL3,
> +			       DPTX_ANA_TX_EN_P2S_D3 | DPTX_ANA_TX_EN_P2S_D2 |
> +			       DPTX_ANA_TX_EN_P2S_D1 | DPTX_ANA_TX_EN_P2S_D0);
> +}
> +
> +static int k3_inno_dp_phy_exit(struct phy *phy)
> +{
> +	struct k3_inno_dp_phy *p =3D phy_get_drvdata(phy);
> +	struct regmap *rm =3D p->regmap;
> +
[ ... ]
> +	regmap_write_bits(rm, DPTX_ANA_TX_CTRL6, DPTX_ANA_BG_EN,
> +			  FIELD_PREP(DPTX_ANA_BG_EN, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_CTRL7, DPTX_ANA_BG_EN_RCAL,
> +			  FIELD_PREP(DPTX_ANA_BG_EN_RCAL, 0));

[Severity: Medium]
Should k3_inno_dp_phy_init() (or k3_inno_dp_phy_calibrate()) re-enable
DPTX_ANA_BG_EN_RCAL in DPTX_ANA_TX_CTRL7?  k3_inno_dp_phy_exit() clears
it, and neither k3_inno_dp_phy_init() nor k3_inno_dp_phy_calibrate() sets
it back, leaving the resistor-calibration reference disabled if the PHY is
re-initialized after phy_exit().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129-k3-display=
-v4-0-ce6cf7988202@gmail.com?part=3D5
