Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418682;
	b=wFGqxJQV3/4/7GT5MmEbHvMSPAQjSnOsbJNH4ZHRljmXK3IKZK7UY+FEpwOOGEkqvMp3
	 VMV/5uxA6XfAYm3cloFds80wmGGMhNnTD0tmlTg1xcAh09iPlOSnYDHO3cfvgHue4ZDhd
	 8OModyqTXzR66+4by9YvFh7ImsbTziCs/63d98l0/jKXB0E5Oq68+Pekwc5Tco0Gy/+Cv
	 Cc8ZgnNqI4KvAPagwN2dHeZmw+J29qWTUgVolcj3ctUk1Id0Eiu2Vc9gXiCvhdtDi9rpv
	 k5A3CTQU0cX8MnoJP9QqePAf/+o4Ne7inHRyXqHqJSotSQ7e5c1yzJnbLiWnXstIamg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418682;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g6jg90jq3ZgodER06HWb8zkAqSwNN4aLDE3+rZATORk=;
	b=cTC+EhBtg3mSmMVZQOKo8QtW8CF1dl2Lq8ytWq5ugr4Ou0olKPvKjikZOPobVpL4ctN7
	 184JK/DEgYYFWJ380x8o8c8ANjNd0OxKRY3rJEAD8pgAQ/4KA2IuV6Vr/tsS/Pz4jQnfM
	 zIvaGuIc+iCyh+RAet7Yebmuho9HGJr+B9YfQfX+OhteVMbB4eCM304NIbMtKMq7hFJv8
	 pFjRUr6t47LWYbKLrm6AD/DvtsTgwWdbn9YmKXPryZbFQIJSmjHMHEtOeG+IISEglfQb3
	 UN/sPcnTSQctc6BoTuss5Oe7s56CG00zpFXXOdNRANPU5MPemsoJEyeex+fj+zeYcow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQ+swec+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27827606A320;
	Wed, 16 Dec 2026 10:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQ+swec+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE7931F01562;
	Wed, 16 Dec 2026 10:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418682;
	bh=g6jg90jq3ZgodER06HWb8zkAqSwNN4aLDE3+rZATORk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oQ+swec+bwzUp7qQWGC1WsNz/+MHxCG3IJrp8p67dSw+2PFbdoudqfPRusxhdwumU
	 VRFjJ0PdAuBD1M4SuSRwB1dWMXJNOt1hDs3ZeTE8IE21YLd1EMsoVPB+asdtfWf7Jb
	 eTOcTZXBFJbALohXvFsQTtVXQvxFP08E0bMIouKtatMtwnOWaUTj4YOpD4EPVM9Xmf
	 F5K3F2xq2jUl+PRFRdtvdzd6DPwPmxkB0CWrfIQBwavjw9q00zCiSW2nwXUBWtHOzv
	 xRLlXDBEyzg4s7QAsYmfvD/mx+5vv/7BPHX52tiGJNuKZlJ68KmIK2UwgNZ0Qklh/6
	 /lgxeSAexXLNQ==
Message-ID: <sashiko-outbox-272814@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] clk: metanoia: add MT2824 PLL driver
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVub8OudCBNb25pbg==?= <benoit.monin@bootlin.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-mt2824-clk-v3-3-676473df6f0c@bootlin.com>
References: <20261216-mt2824-clk-v3-0-676473df6f0c@bootlin.com>
 <20261216-mt2824-clk-v3-3-676473df6f0c@bootlin.com>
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
Date: Wed, 16 Dec 2026 10:58:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: metanoia: module unload unregisters critical PLL clocks
--

commit 1147cd456b7cd4fc4f2d57398da8b69efa83ed5c
Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>

clk: metanoia: add MT2824 PLL driver

This commit adds the read-only PLL clock provider driver for the Metanoia
MT2824 SoC, exposing pclk, pclk-div2, pclk-div4, and pll-out3 from the
register configuration programmed by boot firmware.

> diff --git a/drivers/clk/metanoia/clk-mt2824-pll.c b/drivers/clk/metanoia=
/clk-mt2824-pll.c
> new file mode 100644
> index 0000000000000..7b845d559e76c
> --- /dev/null
> +++ b/drivers/clk/metanoia/clk-mt2824-pll.c

[ ... ]

> +	pclk_hw =3D mt2824_pll_register(dev, "pclk", base, 2, CLK_IS_CRITICAL);
> +	if (IS_ERR(pclk_hw))
> +		return PTR_ERR(pclk_hw);
> +	data->hws[MT2824_PLL_PCLK] =3D pclk_hw;
> +
> +	out3_hw =3D mt2824_pll_register(dev, "pll-out3", base, 3, 0);
> +	if (IS_ERR(out3_hw))
> +		return PTR_ERR(out3_hw);
> +	data->hws[MT2824_PLL_OUT3] =3D out3_hw;
> +
> +	div2_hw =3D devm_clk_hw_register_fixed_factor_parent_hw(dev, "pclk-div2=
",
> +							      pclk_hw,
> +							      CLK_IS_CRITICAL,
> +							      1, 2);
> +	if (IS_ERR(div2_hw))
> +		return PTR_ERR(div2_hw);
> +	data->hws[MT2824_PLL_PCLK_DIV2] =3D div2_hw;
> +
> +	div4_hw =3D devm_clk_hw_register_fixed_factor_parent_hw(dev, "pclk-div4=
",
> +							      pclk_hw,
> +							      CLK_IS_CRITICAL,
> +							      1, 4);

[ ... ]

> +static struct platform_driver mt2824_pll_driver =3D {
> +	.probe =3D mt2824_pll_probe,
> +	.driver =3D {
> +		.name =3D "clk-mt2824-pll",
> +		.of_match_table =3D mt2824_pll_of_match,
> +		.suppress_bind_attrs =3D true,
> +	},
> +};
> +module_platform_driver(mt2824_pll_driver);

[Severity: Medium]
Can unloading the clk-mt2824-pll module unregister the CLK_IS_CRITICAL
clocks?

CLK_MT2824_PLL is tristate and module_platform_driver() emits a module_exit
callback that calls platform_driver_unregister().  Although
suppress_bind_attrs blocks sysfs unbind, rmmod still detaches the device and
runs devres teardown.

Unregistering pclk-div4, pclk-div2, and pclk while they remain prepared
triggers clk_unregister() warnings, leaks prepare_count and enable_count on
the parent reference clock, and orphans any downstream child clocks.  Using
builtin_platform_driver() (or omitting module_exit) would prevent rmmod from
unloading the PLL provider.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-mt2824-clk=
-v3-0-676473df6f0c@bootlin.com?part=3D3
