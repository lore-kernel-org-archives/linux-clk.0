Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693006;
	b=AEEVvoMAhgmwLvDQ9JCNPYt1DYr5RbQQjrQRmshE56QXwHbjPIosrg5sohw1E7x8fxVC
	 zW7hHlZSsNx17jsUCDlVCH7wKjKilRw5yRAFANMSyguheD/CpzFIr20QOZ8WzXKifcz7K
	 Oe3ahSuh+AeixVZASpoVkz3GBcDC8Y3QPioIAP2ohSF2d2M5NG0nbP31NdehTkhmhnN0J
	 qj5gutA7pqaIQ+KJtniNavipItM8198uSsS3rIkedmQbdxtrgFghZQ4OCTQLQw9zRn0xg
	 Xd9Vm/yiVqFAJ4P/8y+rj6C54rgDNNJU0cVH5f0k1mCZNFNGcxIxXrYcK+XmF831Eiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693006;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vwmmzn+23KtQgdekzNiMdU9TduZaL8WaRkV/Bi29Zno=;
	b=R4B9xC2a2fMRpjG9tMvMAZqtqnPoifaBFk+YZu+gFl4PW3lbgfq2mLFkOzelOwclVuvD
	 wjoXvgvsSBgL9pSiR7B1DhaBIjL2cL1vMqOIPLCaY4+jhaRK+eqWB126Pp0PuAuCqFKkB
	 OQEtdwpYnt9QTObB3/X1qm9N4K3rINEPbyBlE0Of0brX+PSbhdX5KED3A4saCuUXtfxWf
	 HMlrbME4C3jySAqZlzRXRWHEIoutce2BJ6geMRgKJiqPWwyrDFNPKdW/jc9oSMFUvHSLD
	 HF2jq2MGNTW4Rvs5xa12/yZrxe2RMRZgL/FN6R7+YCOINFi32UA95j6RyBCo8BsUj3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIVBO0+j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A185606A31D;
	Tue,  8 Dec 2026 01:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIVBO0+j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9B91F00936;
	Tue,  8 Dec 2026 01:23:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693005;
	bh=vwmmzn+23KtQgdekzNiMdU9TduZaL8WaRkV/Bi29Zno=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=YIVBO0+j4wio7Zw/d+84zo7e2muq77oB3f722Cb9m6NGm6oJ3JSTTxYtsoY7nP24o
	 Xh40C2GYAOIIEAm7rcLgM/1YXWWy/ilqO2QPOCKMl6LH5nAIPizM0YTzjSsj7+IYgc
	 gir7cWJxN8ZVTJWMuppLomWQwR7dLf1dUaNWKmA6JdSdivVmjD5QMGn1f5vCxyL5Kl
	 tDjWoKwCvGCXQKD2c2vculted1iezFCaFf5f3dsTaiuXPK0j3T1543p0DynYDQXnTp
	 MX6OQPRuYy9C+oVV4lLEPzyo9CBmNyroFHWDt6+aztkKogzmud9l5dBv86vQJjE1tV
	 74Hgjp2N/AGjA==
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
Subject: Re: [PATCH v4 09/13] clk: berlin: add Synaptics clock controller
 helpers
From: Brian Masney <masneyb@kernel.org>
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Lee Jones <lee@kernel.org>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, mfd@lists.linux.dev, 
 Richard GENOUD <richard.genoud@posteo.net>, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261204140732.31223-10-jszhang@kernel.org>
References: <20261204140732.31223-1-jszhang@kernel.org>
 <20261204140732.31223-10-jszhang@kernel.org>
Date: Mon, 07 Dec 2026 20:23:13 -0500
Message-Id: <179669299379.98726.13325389883623259631.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=1693; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=tGUMvlJ7o8ERros/jOLa2yojGhz3H13otVU+y3WY7/k=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFY5hSr0j8zmT6ZucYPqk9ZP7CCF+T5ht20ssP55jJp
 k5bKlLeUcrCIMbFICumyLIk16ggInWV7b07miwwc1iZQIYwcHEKwETOmTD8T72ewmcXvtel6GqV
 VXHDsnv2VwMvBHsoeK+3XPQt8oyOIiPDrRd/Gb//Vl8d8Ne/a19UduDEaVM5Nnsvbjt/k9Hijfg
 zXgA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Hi Jisheng,

> Add the configurable divider and gate clock implementation shared by
> Synaptics system controllers. Provide the MCU system manager helper for
> registering its fixed clocks, gates and peripheral dividers.
> 
> Keep clock resources managed by the MFD clock device and obtain the
> register range and provider node from its parent.
> 
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> ---
> +struct clk_hw *sl_clk_register(struct device *dev, void __iomem *reg,
> +			       const char *name, const char * const *parent_names,
> +			       unsigned int num_parents, unsigned long flags,
> +			       spinlock_t *lock)
> +{
> +	struct clk_init_data init = {};
> +	struct sl_clk *clk;
> +	unsigned int i;
> +	int ret;
> +
> +	if (!dev || !reg || !name || !parent_names || !num_parents ||
> +	    num_parents > SL_MAX_PARENTS || !lock)
> +		return ERR_PTR(-EINVAL);
> +
> +	for (i = 0; i < num_parents; i++)
> +		if (!parent_names[i])
> +			return ERR_PTR(-EINVAL);
> +
> +	clk = devm_kzalloc(dev, sizeof(*clk), GFP_KERNEL);
> +	if (!clk)
> +		return ERR_PTR(-ENOMEM);
> +
> +	clk->dev = dev;
> +	clk->reg = reg;
> +	clk->lock = lock;
> +
> +	init.name = name;
> +	init.ops = &sl_clk_ops;
> +	init.parent_names = parent_names;

Use parent_data instead of parent_names.

I see that Sashiko gave quite a bit of feedback about this driver and
the bit that I glanced at looks legit, so I'm not going to look further
at this driver. If you use a LLM, you can have it use the clk.md file
that I have at [1] to help you further.

[1] https://github.com/masoncl/review-prompts/pull/123

Brian

-- 
Brian Masney <masneyb@kernel.org>
