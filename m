Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997444;
	b=PPBr2tvIUqpN4gb2UYbPhYnF5GiWwYs4BvzSdManbwfkxU0RZEkfx7PnQHJGytB00kPH
	 Wd+SMzaBV/SnI5t4nDmnh6ZjpLLgEuKjAgl2jCnAZHdBLzN4IxG/pTr73HZwTUU6IHQqm
	 qGwk3tpK+1lmdk5J7UHjVCQcvWEHmEX1zvT/fBjIQe6Gyfdowczo0TTsGSrh4iWEH8on6
	 IvUXLqQRoSQ6d0cQw4eALL8hOG/SL9wAYyTRGWCZo3Lc1U6Gkc4/KoUaha8NJKW9K9rWP
	 FoBfRLPRh0uxoY26oZMD/eUGpeQZHAAFxj/tYErUpLCvv7Fzmc5I5TXRNsEa1RKcAvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997444;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uWumTrbQ56nYkdP4PWO/VB1D+9gNLcXyHDFjNkJmtAU=;
	b=wLS0LhPi4VYENYyh5x0GXbrrldyG2Lk7rVLUvS9OH2YKjuZHLr/FQ8RZIDpGs1JZkfmz
	 E4aHo5HFcGyaL8ut/BfGDS6Wh+as0Vd73hjpmbGm4Jk1tc4Ij/tyXykVhVRFLOTMu/V41
	 4g43ZgTMZwGIZHz/97kuU0M3sc+vMIITWo9/2bXEV2ZX/42Hi5oVHgnnHViVPiQppGhyf
	 4qqAwEXlFMzeQzdszWLGaF1SWo1RCObJlOxsbMJQIGZ0XBlmhlPMMEosOjaYipsjPyg30
	 JJWd2vR3MeIxmb9+C9NmKu+JbUYEzAryFHW36pFfk+PJEOQzjR3W8kf7bhfAhayHPuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hq2dLjjS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17345606A31C
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 00:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hq2dLjjS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F17671F00896;
	Mon, 30 Nov 2026 00:10:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997443;
	bh=uWumTrbQ56nYkdP4PWO/VB1D+9gNLcXyHDFjNkJmtAU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=hq2dLjjSNiCoWXQ2jQzKC1KDE+0uB29Y+v/XYOX1KfMRjadTfueyUYZLmsXGLCKgt
	 xWci4VmnrZlgqOLpVbxMI77gA68Sv1od2vGNKMeh2tmUyaqljTbWUPhRDqfU+hXUJZ
	 vggpOfxvdW/GfMa1s8YwL+LfFLFFWXeFRhD4LMA4Wzw/vw1d/PCaAOqb6MZNLTXJQW
	 9XVhFQqnuI4oZ2I6ejgpzrO4m7Ui1AHkjEnEHKA7iSvJdQVqcCRTf57Ap3dzR3KTl7
	 ErCJ+dG6XXV7a+Wxu9dHuQyr9CCW0s7ZIjeaKAsRvzAPmTloJ4WztPoRqf8rauKNFI
	 43nBYcM5PZDOQ==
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
Subject: Re: [PATCH v8 1/2] clk: en7523: convert to full clk_hw
 implementation for en7581
From: Brian Masney <masneyb@kernel.org>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261121215918.183705-2-ansuelsmth@gmail.com>
References: <20261121215918.183705-1-ansuelsmth@gmail.com>
 <20261121215918.183705-2-ansuelsmth@gmail.com>
Date: Sun, 29 Nov 2026 19:10:36 -0500
Message-Id: <179599743682.206543.2198120737458170866.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=5072; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=GAeulrM/bntgU66lno7XHTR4FpFWWzF0zzsbvVL5tcY=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJ59v09XC598ZAB+85jl99IFnKqFc7J7f94wvSoWfDdV
 Uff7/qwv6OUhUGMi0FWTJFlSa5RQUTqKtt7dzRZYOawMoEMYeDiFICJHM9g+Kfhn/aI2+t4rYT3
 H3t+jdy5Ck1OL7fbyvacvs2499bUuDyGf/Yl/KruJz/d86+ZWfX4zK9vnZlV6zradkU510X/5D9
 0kRcA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

> In preparation for support of .set_rate, convert the clock register
> logic from fixed clock implementation to full clk_hw implementation with
> dedicated OPs for Airoha EN7581 SoC.
> 
> While at it also rework the en7581_register_clocks() and
> en7523_register_pcie_clk() function to return error on clock register
> fail or on allocating dynamic memory.
> 
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> ---
>  drivers/clk/clk-en7523.c | 105 ++++++++++++++++++++++++++++-----------
>  1 file changed, 75 insertions(+), 30 deletions(-)
>
> diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
> index 8f63482cbb7b..dd572333d1ac 100644
> --- a/drivers/clk/clk-en7523.c
> +++ b/drivers/clk/clk-en7523.c
> @@ -126,6 +126,12 @@ struct en_clk_gate {
>  	struct clk_hw hw;
>  };
>  
> +struct en_clk {
> +	struct regmap *map;
> +	const struct en_clk_desc *desc;
> +	struct clk_hw hw;
> +};
> +
>  struct en_rst_data {
>  	const u16 *bank_ofs;
>  	const u16 *idx_map;
> @@ -640,10 +646,11 @@ static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
>  		.ops = &soc_data->pcie_ops,
>  	};
>  	struct en_clk_gate *cg;
> +	int ret;
>  
>  	cg = devm_kzalloc(dev, sizeof(*cg), GFP_KERNEL);
>  	if (!cg)
> -		return NULL;
> +		return ERR_PTR(-ENOMEM);
>  
>  	cg->base = np_base;
>  	cg->hw.init = &init;
> @@ -651,8 +658,9 @@ static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
>  	if (init.ops->unprepare)
>  		init.ops->unprepare(&cg->hw);
>  
> -	if (clk_hw_register(dev, &cg->hw))
> -		return NULL;
> +	ret = clk_hw_register(dev, &cg->hw);

Since you are making changes here, let's move this to the devm_ variant.

> +	if (ret)
> +		return ERR_PTR(ret);
>  
>  	return &cg->hw;
>  }
> @@ -718,7 +726,8 @@ static void en7523_register_clocks(struct device *dev, struct clk_hw_onecell_dat
>  	}
>  
>  	hw = en7523_register_pcie_clk(dev, np_base);
> -	clk_data->hws[EN7523_CLK_PCIE] = hw;
> +	if (!IS_ERR(hw))
> +		clk_data->hws[EN7523_CLK_PCIE] = hw;
>  }
>  
>  static int en7523_clk_hw_init(struct platform_device *pdev,
> @@ -741,46 +750,79 @@ static int en7523_clk_hw_init(struct platform_device *pdev,
>  				     en7581_rst_ofs);
>  }
>  
> -static void en7581_register_clocks(struct device *dev, struct clk_hw_onecell_data *clk_data,
> -				   struct regmap *map, void __iomem *base)
> +static unsigned long en7581_recalc_rate(struct clk_hw *hw,
> +					unsigned long parent_rate)
> +{
> +	struct en_clk *c = container_of(hw, struct en_clk, hw);
> +	const struct en_clk_desc *desc = c->desc;
> +	struct device *dev = clk_hw_get_dev(hw);
> +	struct regmap *map = c->map;
> +	u32 val, reg, rate;
> +	int err;
> +
> +	err = regmap_read(map, desc->base_reg, &val);
> +	if (err) {
> +		dev_err(dev, "Failed reading fixed clk rate %s: %d\n",

recalc_rate can be called frequently, make this is a dev_dbg here and
below. This is mmio regmap and unlikely to fail though.

> +			desc->name, err);
> +		return 0;
> +	}
> +	rate = en7523_get_base_rate(desc, val);
> +
> +	reg = desc->div_reg ? desc->div_reg : desc->base_reg;
> +	err = regmap_read(map, reg, &val);
> +	if (err) {
> +		dev_err(dev, "Failed reading fixed clk div %s: %d\n",
> +			desc->name, err);
> +		return 0;
> +	}
> +
> +	return rate / en7523_get_div(desc, val);
> +}
> +
> +static const struct clk_ops en7581_clk_ops = {
> +	.recalc_rate = en7581_recalc_rate,
> +};
> +
> +static int en7581_register_clocks(struct device *dev, struct clk_hw_onecell_data *clk_data,
> +				  struct regmap *map, void __iomem *base)
>  {
>  	struct clk_hw *hw;
> -	u32 rate;
>  	int i;
>  
>  	for (i = 0; i < ARRAY_SIZE(en7581_base_clks); i++) {
>  		const struct en_clk_desc *desc = &en7581_base_clks[i];
> -		u32 val, reg = desc->div_reg ? desc->div_reg : desc->base_reg;
> +		struct clk_init_data init = {
> +			.ops = &en7581_clk_ops,
> +		};
> +		struct en_clk *en_clk;
>  		int err;
>  
> -		err = regmap_read(map, desc->base_reg, &val);
> +		en_clk = devm_kzalloc_obj(dev, *en_clk);
> +		if (!en_clk)
> +			return -ENOMEM;
> +
> +		init.name = desc->name;
> +		en_clk->map = map;
> +		en_clk->desc = desc;
> +		en_clk->hw.init = &init;
> +
> +		err = devm_clk_hw_register(dev, &en_clk->hw);
>  		if (err) {
> -			pr_err("Failed reading fixed clk rate %s: %d\n",
> -			       desc->name, err);
> -			continue;
> -		}
> -		rate = en7523_get_base_rate(desc, val);
> -
> -		err = regmap_read(map, reg, &val);
> -		if (err) {
> -			pr_err("Failed reading fixed clk div %s: %d\n",
> -			       desc->name, err);
> -			continue;
> -		}
> -		rate /= en7523_get_div(desc, val);
> -
> -		hw = clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);
> -		if (IS_ERR(hw)) {
> -			pr_err("Failed to register clk %s: %ld\n",
> -			       desc->name, PTR_ERR(hw));
> -			continue;
> +			dev_err_probe(dev, err, "Failed to register clk %s\n",

return dev_err_probe(...);

Brian

-- 
Brian Masney <masneyb@kernel.org>
