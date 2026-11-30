Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061865;
	b=LelZ9YVCTrTkLR/ch3OiddSKUW6gG34kCYKBdQ9QiKRsaYwymmKMLOMz6EvM/Gpm0Yfw
	 rUktpTj7KQqC+e/EaSzwtQQm/dAi6B59Fp31TeqmLrVGdNvaF7ZFXzqRUycKxEsi4XlzV
	 MKh7F2nR/foICHfgPIdKSOS+ki+opbtOBZCr2NSz5Bmj/8x+C4Pbkohgd3TaDHfsoKSkS
	 0a/sfvdyXO5bSXBmTSKOABmf+8JvnpcHpwwo2SJF9WVQe4tQYMY4SMwhCPGiQRQzeSqB0
	 zf1cql8oYQI8i98euSqVNZYHIfYbGy/o97sHj61ZpgpofeRh9xRBvxfO0w6YkiegWoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061865;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JLqfrO/b9JboBW4za7LL8OdOgNyPSfE6YMnE/11Vb6Q=;
	b=ObiUp9ohdyQ72h1EYZ3OqcuSQ4YQlCyG+qZGb6rqnUzpcd2IHhWNhQPI/DNg5gRXSdW9
	 qW+2QKjHte76lFo29356UMhjED3E6FrGD+iSLmgEpm+v5x2s7O4g16cuROx/3xIhECtQc
	 /7q5krsniDH/7IUhlAbYsdveuJh/y7X5YErJRw4fEbRGjrLP8YAEx176BvjY9lXg8mjxL
	 tpcfx9mjgnslDwkBT31RYOl88cTbhjq2cnpeRFSeOb2rn1ngL51pcemRPfQGgP9jNe6VC
	 kQGd+dQ9dEDzgnzuLi3/o/xlFuRK30rlbBjQMcpHMK7BrbGpQ9CUKWbHsH0nrwgJRrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2oebKa+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EDB4606A33A;
	Mon, 30 Nov 2026 18:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2oebKa+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A29831F008A0;
	Mon, 30 Nov 2026 18:04:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796061864;
	bh=JLqfrO/b9JboBW4za7LL8OdOgNyPSfE6YMnE/11Vb6Q=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=b2oebKa+03juWDhJ1PJQTPwQ20ARmJGr5bdPcwAmPrvZBiO+zXH+b605ijMQqtHUF
	 HiwhxBU7srY3LK44Nvk56zcZ7AdAwF19cMPwhxjx0V94GiZkbFnLdU9Cg9c3H2WWFi
	 HvIu1S0v2Ux5GuixKnSgB7RXy1/vlywS5YPsx5T/YKd9UPpU2lsm067DXV+6q4OGev
	 YPtNZA8eNdkaWzTsggLiA+DJI7oYIVZTUQl5StenKZZr3P5kWGzvfG+3EZlGOIVko0
	 /scauLoG4b02q4zOj3yBMb9y5NDZT/TNIvXRuJUAHoMQV4/NyUsM785zTh9aT0TqjL
	 nOAjSkM4x0y8Q==
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v16 8/8] clk: en7523: add support for Airoha AN7583
 clock
From: Brian Masney <masneyb@kernel.org>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Felix Fietkau <nbd@nbd.name>, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261130012507.660547-9-ansuelsmth@gmail.com>
References: <20261130012507.660547-1-ansuelsmth@gmail.com>
 <20261130012507.660547-9-ansuelsmth@gmail.com>
Date: Mon, 30 Nov 2026 13:04:18 -0500
Message-Id: <179606185862.326272.7277880566063492121.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=1188; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=iB3W+/FS9FPdHFk+gzKI1eLcOOGwkRzJ9JsXj19M0P0=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJ5dy1JqbTy0Bc/5pW331jB+N+R3oknDuY6TVT69GP/J
 vF0Lr9JHaUsDGJcDLJiiixLco0KIlJX2d67o8kCM4eVCWQIAxenAEwkpJXhf+1LpvuHxddl7Pez
 L9WYNflTRdLUXQuCIlu1itP5zgSJOjP8r4+zfXOAXeeFQ3mDbceTC9wl9q58Jo479hl2p2dcj8/
 jBwA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Hi Christian,

> Add support for Airoha AN7583 clock and reset.
> 
> Airoha AN7583 SoC have the same register address of EN7581 but implement
> different bits and additional base clocks. Also reset are different with
> the introduction of 2 dedicated MDIO line and drop of some reset lines.
> 
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> ---
> +static int an7583_clk_hw_init(struct platform_device *pdev,
> +			      struct clk_hw_onecell_data *clk_data)
> +{
> +	struct en_clk_priv *priv = platform_get_drvdata(pdev);
> +	struct device *dev = &pdev->dev;
> +	struct regmap *map;
> +	void __iomem *base;
> +	u32 val;
> +	int ret;
> +
> +	map = syscon_regmap_lookup_by_phandle(dev->of_node, "airoha,chip-scu");
> +	if (IS_ERR(map))
> +		return PTR_ERR(map);
> +
> +	base = devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(base))
> +		return PTR_ERR(base);
> +
> +	priv->base = base;
> +
> +	en7581_register_clocks(dev, clk_data, map, base);

The feedback from Sashiko is valid about the missing return check here.
I looked through the other commits and everything else looks good.

Brian

-- 
Brian Masney <masneyb@kernel.org>
