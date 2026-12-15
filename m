Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373661;
	b=wnVV77z62siOTXHR2RQXZ7BcMtvs8QUsVzZpGrJ5K95BTTy3qBmk6ib5UInS7MJkXZ0V
	 Fjle2ScL0Kre/QbS+aufb4lKCwfC0oDi42d9phhL7F0tCHj73qQA0Ml9X0ee99yyDqA+O
	 DBVpPBNa/YxN8vU1rn3+TfzGExZLIvGKCjsKR1ULzz21/cTQRvm1aedDzu30nIa350Ofh
	 TIRBFIgXXhGX/LLKJXnsulmPuYbaNJ24j5IAJRDSdeTRe5Q9kE4Uf/tYHXbMSBv4BzUZI
	 h5LzBBScxG3kOIEcntS+qgbDZPbZss9eEhowssgSCYGGRptTy4we48AieUGZGbB7UlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373661;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MtXCVXap4aGz4QItGKnFly45JFk2TcTRMpcznqLQi24=;
	b=pUZoofvswXuAPMu2KLOtT+FKBXLU3+SqCoIANWh66kS5EniQcMuHbksxN3HoqJCP2zuF
	 cykvqJPKzOePt5tza6Jfu0VsJ8h2hUfa4N1yoDYYlAaTZ5JDfaSoo5Y9uCBnvHeR/VuMz
	 c881qsoxBVLDHZwh/SiGr4CBzNFoDwCdjg0ScL80yEYeilbfDdBX77wl/Q/ue9/PoFKQt
	 K7aDe1p5zcj1IYy9NGhDKyr97rBFsQfH3oWL0+zyLY2OqTncYJQu3J1Vgj3i3sq4cfJoo
	 BRCMwdllxsbpN9Ms49GNstsrwwQDDq99zXtl/m2y+HyAyC6joiIu/fMKAzFTNTYN5EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSl8euAw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B317606A31D
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 22:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSl8euAw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5A581F00936;
	Tue, 15 Dec 2026 22:27:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797373660;
	bh=MtXCVXap4aGz4QItGKnFly45JFk2TcTRMpcznqLQi24=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iSl8euAwLKAei7GXv/b7jYax5U/uFwyYGulB09rc7p/1sX60ET8xUr6+8IMKSUbYF
	 O7e17cXdvkTNjWAzEa9KdWS6JKtdzsgiAEzJ10x1hr/NiRriFnDKa7SZzMWYzVJuDe
	 12OP8QZqZK/MLkn6+O5hEH7tqz1Ng+sT2sLX20ZVXKKlUX0ZT/qYXQC+YEWrL88ZF8
	 JjKL6kAXxHsoJj9Qn5ZdDfDPh1wOQAv+fWFd4YQadCmjUsc2x+mI0Wyqkt1qs3br39
	 ZtxOj2YeInof9aAEtohuAnEqLdxZLmfQkjpc2TDdv5KMqgfBzLyTvmmVohVTEmdnJ0
	 dMjfDYPbKCG1g==
Message-ID: <sashiko-outbox-271519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock
 gate parents
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mo Elbadry" <elbadrym@google.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <1797372954.series_2_clk_ast2700.00.elbadrym@google.com>
References: <1797372954.series_2_clk_ast2700.00.elbadrym@google.com>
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
Date: Tue, 15 Dec 2026 22:27:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: aspeed: ast2700_soc0_register_bclk_div() leaks non-devm
  bclk divider
--

commit 83815e92ea4253a4a7e571499949a39db90ad601
Author: Mo Elbadry <elbadrym@google.com>

clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock gate parents

This commit reparents the SCU1 MAC clock gates to SCU1_CLK_MACHCLK and
registers an internal SCU0 "bclk" divider clock as the parent of
SCU0_CLK_GATE_BCLK.

> diff --git a/drivers/clk/aspeed/clk-ast2700.c b/drivers/clk/aspeed/clk-as=
t2700.c
> index 62f490d9e188f..eb06a41bdb2aa 100644
> --- a/drivers/clk/aspeed/clk-ast2700.c
> +++ b/drivers/clk/aspeed/clk-ast2700.c

[ ... ]

> @@ -877,6 +877,18 @@ static inline const struct clk_hw *get_parent_hw_or_=
null(struct clk_hw **hws, in
>  		return hws[idx];
>  }
> =20
> +static struct clk_hw *
> +ast2700_soc0_register_bclk_div(struct device *dev,
> +			       struct ast2700_clk_ctrl *clk_ctrl,
> +			       const struct clk_hw *mpll_hw)
> +{
> +	return clk_hw_register_divider_table_parent_hw(dev, "bclk", mpll_hw, 0,
> +						       clk_ctrl->base + SCU0_CLK_SEL1,
> +						       20, 3, 0,
> +						       ast2700_clk_div_table2,
> +						       &clk_ctrl->lock);
> +}

[Severity: Medium]
Does this leak the "bclk" divider clock if ast2700_soc_clk_probe() fails
later or the driver is unbound?

clk_hw_register_divider_table_parent_hw() is not devres-managed, and
ast2700_soc_clk_probe() discards the returned clk_hw after registering
SCU0_CLK_GATE_BCLK.  If probe fails later or the device is unbound, devres
unmaps clk_ctrl->base and frees clk_ctrl while "bclk" stays registered.

Subsequent access to "bclk" (such as clk_summary or clk_divider_set_rate())
then hits a use-after-free on clk_ctrl->lock or reads unmapped MMIO, and a
re-probe fails with -EEXIST.

Registering it with __devm_clk_hw_register_divider() or a devm action
calling clk_hw_unregister_divider() would tear it down in order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1797372954.series_2=
_clk_ast2700.00.elbadrym@google.com?part=3D1
