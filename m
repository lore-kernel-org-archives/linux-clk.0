Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976061;
	b=Gg/0SAexKrU4CaiUYukoFTP8OK0e4adqTjEAY+9sU0wYSIZMVhv18bbgp6aBAaY6tO5s
	 /+3XFhfpq+/Iv1s6dClNl21YfI53urJjw7FF8VWc682tCBwmOLjdNVAkTQgjwkxfN462B
	 feuk8o14tW1XKQITsaaz/taf2Wv9oyZQbqT6Ctn+W1YBK8UF8vKZIk//hVaa2pEybkvU5
	 bY3+e4mPrhYQX/7T5BY+u9+ELolrQsZ4QEQftDQT3qJK5NFpspzGf/43TBiyFkgfKB1Iw
	 ynLRB1MRgS9pVQdYZP0KG+y8DI6Fd986Oqjfou61jvbhpSjEThmRx8/39jmjHI2p+FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976061;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v0eCnqtCAxxy9LNBHj/7hlyw3r0F9g8vGaP2tqcib/U=;
	b=JVUmypmOBTaIUO7VTeF56HxLX2bcrCr7LMdp8+gzTnwiNX3BiDbigXevGd3lkxqYQHWH
	 Mdi9evT7oRcJ6TSAXxDWDrzB0GeHifnp1HDZjt9Hf98cwQHU3pu0l548NTb9EdeDZ/p3n
	 6unKqfqW4fs7EqdswHOwL3JjQ+HOSz1+vu/9bkrD12ECi36CiC3/zhmiqNXCyi1V54+/v
	 bT08bdanNH8eDthZkoY1OFHymaZiR/Z+TZjF5ncozo4MQ642Fq63KtVMmClPJSyOeTcF3
	 d2NOtulmv7ZTa9/WHAEQgW1qoD8D/maa3AQ1AsAlD9INiQPOUVQw6uDU31Ov826NKfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COiua86L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB8E606A31A;
	Fri, 11 Dec 2026 08:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COiua86L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8EA61F0092B;
	Fri, 11 Dec 2026 08:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796976061;
	bh=v0eCnqtCAxxy9LNBHj/7hlyw3r0F9g8vGaP2tqcib/U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=COiua86LKjTAkTH2RFArvYc3kEsdPo2B4sTAtAHc2eDkIH3sAzpNf9PrWWnNJNCbv
	 GNUY+RIeH8xQ4pYLcMZ9B5A1WMMyRDgLt9FMDrPSNIUCVzAwX/qj+jtPXXgjkmJ4Yr
	 aELY4y44I9FSinoDHDJTBTsJfaFhNVpdcHlbRp0UJ6Ydth8nGlk/sbIp3SHLBjQzee
	 RqvjSgTCTBWLa/+V/YoeIk2Ir3sk0f4sqo98jC9nDTpS+Z4LqTG0tjD9eIq97/dWy7
	 R7LpF4PvxuZcdQ2pKSVuvvjDoXbofrnEPFir7xujpYd9H1DQiNzbjG99YNQtMUKn7b
	 AFDb3xM66bDeQ==
Message-ID: <sashiko-outbox-262833@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/6] clk: en7523: add support for Airoha AN7589
Reply-To: sashiko-reviews@lists.linux.dev
To: "John Crispin" <john@phrozen.org>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211074444.1685895-5-john@phrozen.org>
References: <20261211074444.1685895-1-john@phrozen.org>
 <20261211074444.1685895-5-john@phrozen.org>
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
Date: Fri, 11 Dec 2026 08:01:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: en7523: an7589_clk_hw_init() omits REG_PCIE_HB_RST reset
  pulse
--

commit 3efc8cd2eb62a8f3a88134d97f65840896394861
Author: John Crispin <john@phrozen.org>

clk: en7523: add support for Airoha AN7589

This commit adds clock and reset controller support for the Airoha AN7589
SoC to clk-en7523.

> diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
> index 5a9b2d09f7698..775f114d071eb 100644
> --- a/drivers/clk/clk-en7523.c
> +++ b/drivers/clk/clk-en7523.c

[ ... ]

> @@ -1692,6 +1980,24 @@ static int an7583_clk_hw_init(struct platform_devi=
ce *pdev,
>  	return en7581_serdes_phy_register(dev);
>  }
> =20
> +static int an7589_clk_hw_init(struct platform_device *pdev,
> +			      struct clk_hw_onecell_data *clk_data)
> +{
> +	struct en_clk_priv *priv =3D platform_get_drvdata(pdev);
> +	struct device *dev =3D &pdev->dev;
> +	int ret;
> +
> +	ret =3D an7583_register_clocks(pdev, clk_data);
> +	if (ret)
> +		return ret;
> +
> +	clk_data->hws[EN7523_CLK_GSW] =3D ERR_PTR(-ENOENT);
> +
> +	return en7581_reset_register(dev, priv->base, an7589_rst_map,
> +				     ARRAY_SIZE(an7589_rst_map),
> +				     an7589_rst_ofs);
> +}

[Severity: Medium]
Should an7589_clk_hw_init() pulse REG_PCIE_HB_RST in REG_RST_CTRL1?

Both en7581_clk_hw_init() and an7583_clk_hw_init() pulse REG_PCIE_HB_RST
during init, added for EN7581 in 584dfca970a2 ("clk: en7523: reset PCIE HB
on init for AN7581") to prevent PCIe instability and link training failures
on warm reboot.

AN7589 uses en7581_pci_enable() (which does not touch REG_RST_CTRL1) and
maps AN7589_PCIE_HB_RST to the same bit 29, while no in-tree PCIe driver
asserts that reset.  If AN7589 shares the warm-boot quirk, omitting this
pulse can leave the PCIe host bridge in a stale state across warm reboots.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211074444.1685=
895-1-john@phrozen.org?part=3D4
