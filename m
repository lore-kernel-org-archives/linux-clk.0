Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374910;
	b=rKzZeL0dwKRkE1fpYlBJDxQWFYOcireDDku4vgFGwLyE2V2gSrkkUZ5TgWyPNIgYMvud
	 rodRZt24BEMlvkvEqkBJgMsciVeWecq4jafFW7FRVH1ugccoqemrPWV8MPNG7UmfQ2Izd
	 fRDUeQQ+riVoUevOn6RYw8Ie3wqsHOp+ol+PSvnsWmObxpYYvqbOuGOGA0sgoADt1xpke
	 apdB5Qto4N7yC3nCLw9c1ufz3gQxpcqlxCnHxBCzkQnQl8yo58EyrOUztGjAThsVgnDNh
	 d+fxPKM+i5klbEB3eHGm4Npdh5Ha+fxUoUblIjq7gk+3AnEEhdSwJEH6VgceuXySY8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374910;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ONcOCS00NPad7hOz7HZPzMqByYb/iALfb4HHMUdpvIQ=;
	b=owFpf2id8BPlbNNz6mJwCgxojs7hsdJ1nOloNkahWNK73IRkoiT57KmYft9GqZGBTuBZ
	 0DJ+5iEd7hx2IFCmJSR0xcDy2wtriJy7Kea787g4DRFfw0N69emxS+6cVSJSkxBMvG02s
	 /Wmd5NUKBSKrM188U1F9+ASO2oKcM7p4cssarOp+7dWSF6MyQpdcT6KX2QMWWMm4EUjbs
	 5dOSdVVYwVZwVUBzoxN9MqtcUYZslTOZCHGdUGV2X7ctCJsjNOhbsVTQLmUn4FO09pcYX
	 SlobRM3bi8cwSZ3AUY4p1z4A8zRGg+azYM8/k3ei710YYbw5mH8BBjQHWiITMQCOC7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ib/hjnbU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CB8606A31D
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 22:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ib/hjnbU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C16CE1F00936;
	Tue, 15 Dec 2026 22:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374909;
	bh=ONcOCS00NPad7hOz7HZPzMqByYb/iALfb4HHMUdpvIQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ib/hjnbU6w9kV2GxKF6ONvxyFG7RcLrqA8hAOCXPTAeiKAvzlCRsRJoCuZmOKOPXr
	 SY4UsJhIpcwaW4FgKaJlFgwghmbPWBspKcPGulkErYpGj98FJRhTtcyxVmG9h+qVjg
	 fKqN02Cpw3AxY7fbb/fUXjNV1T4DWlsMSxkpVBsSPdwCFL0riTBlYFgVrX3xsyzdkK
	 hI5WA2/Paz+oCJQ2zPmDjxKrEqrbYq9eOHZgloBkwo+2sP2NUnuz45cNy4EV8tQ7Zs
	 ZBy3YjZvJ2FfxPlVBskhrXwnVRw9OG/4WUKHyNFSHMqiKKo2/rtDawVrvyMOu/4cPw
	 qBW8WhE/YxJ5w==
Message-ID: <sashiko-outbox-271541@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] clk: aspeed: ast2700: Fix orphaned BCLK and MAC
 clock gate parents
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mo Elbadry" <elbadrym@google.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com>
References: <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com>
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
Date: Tue, 15 Dec 2026 22:48:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] clk: aspeed: bclk devm teardown causes UAF via non-devm
  bclk-gate
--

commit e1c7966dbd6cf78ead59bcc04c90d5a2399a0c72
Author: Mo Elbadry <elbadrym@google.com>

clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock gate parents

This commit registers an internal bclk divider with devm teardown as the
parent of SCU0_CLK_GATE_BCLK and reparents the SCU1 MAC clock gates to
SCU1_CLK_MACHCLK.

> diff --git a/drivers/clk/aspeed/clk-ast2700.c b/drivers/clk/aspeed/clk-as=
t2700.c
> index 62f490d9e188f..f5ff596568908 100644
> --- a/drivers/clk/aspeed/clk-ast2700.c
> +++ b/drivers/clk/aspeed/clk-ast2700.c

[ ... ]

> @@ -877,6 +877,34 @@ static inline const struct clk_hw *get_parent_hw_or_=
null(struct clk_hw **hws, in
>  		return hws[idx];
>  }
> =20
> +static void ast2700_clk_unregister_divider(void *data)
> +{
> +	clk_hw_unregister_divider(data);
> +}
> +
> +static struct clk_hw *
> +ast2700_soc0_register_bclk_div(struct device *dev,
> +			       struct ast2700_clk_ctrl *clk_ctrl,
> +			       const struct clk_hw *mpll_hw)
> +{
> +	struct clk_hw *hw;
> +	int ret;
> +
> +	hw =3D clk_hw_register_divider_table_parent_hw(dev, "bclk", mpll_hw, 0,
> +						     clk_ctrl->base + SCU0_CLK_SEL1,
> +						     20, 3, 0,
> +						     ast2700_clk_div_table2,
> +						     &clk_ctrl->lock);
> +	if (IS_ERR(hw))
> +		return hw;
> +
> +	ret =3D devm_add_action_or_reset(dev, ast2700_clk_unregister_divider, h=
w);
> +	if (ret)
> +		return ERR_PTR(ret);
> +
> +	return hw;
> +}

[ ... ]

> @@ -1004,7 +1032,17 @@ static int ast2700_soc_clk_probe(struct platform_d=
evice *pdev)
>  		} else if (clk->type =3D=3D CLK_GATE_ASPEED) {
>  			const struct ast2700_clk_gate_data *gate =3D &clk->data.gate;
> =20
> -			phw =3D get_parent_hw_or_null(hws, gate->parent_id);
> +			if (!clk_data->scu && id =3D=3D SCU0_CLK_GATE_BCLK) {
> +				struct clk_hw *bclk_hw;
> +
> +				bclk_hw =3D ast2700_soc0_register_bclk_div(dev, clk_ctrl,
> +									 hws[SCU0_CLK_MPLL]);
> +				if (IS_ERR(bclk_hw))
> +					return PTR_ERR(bclk_hw);
> +				phw =3D bclk_hw;
> +			} else {
> +				phw =3D get_parent_hw_or_null(hws, gate->parent_id);
> +			}
>  			reg =3D clk_ctrl->base + gate->reg;
>  			hws[id] =3D ast2700_clk_hw_register_gate(dev, clk->name, phw, reg, ga=
te->bit,
>  							       gate->flags, &clk_ctrl->lock);

[Severity: High]
Can tearing down bclk via devm cause a use-after-free through bclk-gate?

ast2700_clk_hw_register_gate() uses non-devm clk_hw_register() and the
driver has no remove callback.  If probe fails later or the device is
unbound, devres frees the struct clk_divider backing bclk_hw while
bclk-gate remains registered on clk_orphan_list.

clk_unregister() clears only parents[i].core and leaves parents[0].hw
pointing at the freed bclk_hw.  The next clock registration calls
clk_core_reparent_orphans_nolock() -> clk_core_fill_parent_index(), which
dereferences entry->hw->core in freed memory.

Converting ast2700_clk_hw_register_gate() to devm allocation and
devm_clk_hw_register() would unregister bclk-gate before bclk is freed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1797374303.series_2=
_clk_ast2700.v2.elbadrym@google.com?part=3D1
