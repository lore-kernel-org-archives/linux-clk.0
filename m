Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060662;
	b=fKJsLPeoBoYCeBjlqNoJHM0QtACmvmTqrK6AJtURqGYpbDn2Jsvwy/moz+q43GHiRs50
	 wkWQLvEHht+PsT7qL3hohUlVENk99ctHHGfUv3QFUUi4dbGJ35ygA0dSBAxhx+WJkiTTB
	 zNobyWEYiRE/ACaZa0HVOdBlANQNmsH6HnQc05eqCq/G806XDRpGWbZMOw7Nusp63jC+Q
	 lmkxc5rNlirGdxOrtooSbVj5yM8xPwyteEOzj/9IOX//eAr+pp3yniQ8nPcyvl/6NJ0Nt
	 ZiN0yKbhYxfbk9I94kgpS9fJUkhwmw7HALyMOPj6Tm59RUqIw7hP9CzW1ccoHgbTKZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060662;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gzNklG0j7/QTiDrVxysjj1rKQMlHcHWT5EiAb6MbDug=;
	b=Xbj775og4RUslg7+6R84Z+Ki1vefcMwOMv/bol3vDrTl+rH9IS0Ql/figyoSG82zmSUB
	 eU/chB00+VB7DDNW0J7L5i+e60XPzIWe8dcQGiNcIRjJItTU19YmXF2TJzP2s7QBR0pWr
	 2AiJKqCN0Huh4WRlhJXdIJk20EvD2ShZeIwiPpp8nRE0KV4ncNUSlya+VguTo0sndcWJQ
	 yoLJ7SQUtSEp/e0Kg13q1L24yfQS/9Bn8eAtOfcOMYJegVK1JieeJ3VCVjQRxzUGFDgWA
	 +l9NWP+dphqLQkSUpwJ8ZtTWs6fBtKPex+Sh4dVIIDEU0ChWscGUEbE8QF6yZ/I0bgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzdFTnYM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 132FF606A31C
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 17:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzdFTnYM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DAB01F000C1;
	Mon, 30 Nov 2026 17:44:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796060661;
	bh=gzNklG0j7/QTiDrVxysjj1rKQMlHcHWT5EiAb6MbDug=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=lzdFTnYM8i7wFwCwJBjw1g5c7swjAoNa4iJpxYWlu3IU1POBEFWMLjOmlSDYcMVfY
	 Vf3JNhJm0fYEZEqIXtEXjsbA7ywgHWDZBvs46cQUiXiNeG3CzuPBhlBiyreuI2dCgL
	 LfaUNed5pSx9wVMeUrrWgRKuy9jsN5AB2J3YJ1Lof1YyeOgBVVFoEYIHULe11xSVyZ
	 +yadbwCLy25cCJfo+Bfeu6BehcPW66mJfndOAIu1TTjJQn9uKC9Zy+lbJOWuTrtI2N
	 pdwIQH7qCfhbCVD+W+VSfc4t6OyZ6Jpds5vq3PTeBzFNfJmFzZHLzn8ic6fQv2DK11
	 cxLnNpzkGVDiQ==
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
Subject: Re: [PATCH] clk: aspeed: Manage AST2700 gate and divider clocks
From: Brian Masney <masneyb@kernel.org>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: ryan_chen@aspeedtech.com, sboyd@kernel.org, bmasney+clk@redhat.com, 
 jbrunet+clk@baylibre.com, joel@jms.id.au, andrew@codeconstruct.com.au, 
 billy_tsai@aspeedtech.com, linux-clk@vger.kernel.org, 
 linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261130-7242f82796-u04-0@mail.sdu.edu.cn>
References: <20261130-7242f82796-u04-0@mail.sdu.edu.cn>
Date: Mon, 30 Nov 2026 12:44:16 -0500
Message-Id: <179606065608.299249.11649845308855077940.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=4361; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=A5G6Z1YXjgm6XNb1su+DkvkoQYFdnUx0+O3elRGfIno=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJ5t358FLVONMA66qeHxymLZRHvHkfOnswU4KewMvim5
 OF3u+9t6ihlYRDjYpAVU2RZkmtUEJG6yvbeHU0WmDmsTCBDGLg4BWAiDFsZ/gpt9pqsoJqxvOvH
 16MWnNvc+CJWiew4vansLpf7/5Iq3veMDHtemebZfT1lvPj5hf/mLl7nXnzet/xDedCknq/Hlt1
 X3M0HAA==
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Hi Guangshuo,

> The AST2700 driver registers the custom gates and table dividers without
> arranging cleanup. They can outlive the register mapping and lock that
> they use on probe failure or unbind.
> 
> Use managed registration for both clock types and allocate the gate
> alongside its registration.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/clk/aspeed/clk-ast2700.c | 30 +++++++++++++-----------------
>  include/linux/clk-provider.h     | 22 ++++++++++++++++++++++
>  2 files changed, 35 insertions(+), 17 deletions(-)
>
> diff --git a/drivers/clk/aspeed/clk-ast2700.c b/drivers/clk/aspeed/clk-ast2700.c
> index 495b7fa3395b..6c67f89e9d20 100644
> --- a/drivers/clk/aspeed/clk-ast2700.c
> +++ b/drivers/clk/aspeed/clk-ast2700.c
> @@ -826,10 +826,9 @@ static struct clk_hw *ast2700_clk_hw_register_gate(struct device *dev, const cha
>  {
>  	struct clk_init_data init = {};
>  	struct clk_gate *gate;
> -	struct clk_hw *hw;
> -	int ret = -EINVAL;
> +	int ret;
>  
> -	gate = kzalloc_obj(*gate);
> +	gate = devm_kzalloc_obj(dev, *gate);
>  	if (!gate)
>  		return ERR_PTR(-ENOMEM);
>  
> @@ -847,14 +846,11 @@ static struct clk_hw *ast2700_clk_hw_register_gate(struct device *dev, const cha
>  	gate->lock = lock;
>  	gate->hw.init = &init;
>  
> -	hw = &gate->hw;
> -	ret = clk_hw_register(dev, hw);
> -	if (ret) {
> -		kfree(gate);
> -		hw = ERR_PTR(ret);
> -	}
> +	ret = devm_clk_hw_register(dev, &gate->hw);
> +	if (ret)
> +		return ERR_PTR(ret);
>  
> -	return hw;
> +	return &gate->hw;
>  }
>  
>  static void ast2700_soc1_configure_i3c_clk(struct ast2700_clk_ctrl *clk_ctrl)
> @@ -994,13 +990,13 @@ static int ast2700_soc_clk_probe(struct platform_device *pdev)
>  
>  			reg = clk_ctrl->base + divider->reg;
>  			phw = hws[divider->parent_id];
> -			hws[id] = clk_hw_register_divider_table_parent_hw(dev, clk->name,
> -									  phw,
> -									  0, reg,
> -									  divider->bit_shift,
> -									  divider->bit_width, 0,
> -									  divider->div_table,
> -									  &clk_ctrl->lock);
> +			hws[id] = devm_clk_hw_register_divider_table_parent_hw(dev, clk->name, phw,
> +									       0, reg,
> +									       divider->bit_shift,
> +									       divider->bit_width,
> +									       0,
> +									       divider->div_table,
> +									       &clk_ctrl->lock);
>  		} else if (clk->type == CLK_GATE_ASPEED) {
>  			const struct ast2700_clk_gate_data *gate = &clk->data.gate;

The changes to this file look correct and need to be one patch.

>  
> diff --git a/include/linux/clk-provider.h b/include/linux/clk-provider.h
> index a355d1ee5189..ff5425171101 100644
> --- a/include/linux/clk-provider.h
> +++ b/include/linux/clk-provider.h
> @@ -1019,6 +1019,28 @@ struct clk *clk_register_divider_table(struct device *dev, const char *name,
>  				       (width), (clk_divider_flags), (table), \
>  				       (lock))
>  
> +/**
> + * devm_clk_hw_register_divider_table_parent_hw - register a table based divider
> + * clock with the clock framework
> + * @dev: device registering this clock
> + * @name: name of this clock
> + * @parent_hw: pointer to parent clk
> + * @flags: framework-specific flags
> + * @reg: register address to adjust divider
> + * @shift: number of bits to shift the bitfield
> + * @width: width of the bitfield
> + * @clk_divider_flags: divider-specific flags for this clock
> + * @table: array of divider/value pairs ending with a div set to 0
> + * @lock: shared register lock for this clock
> + */
> +#define devm_clk_hw_register_divider_table_parent_hw(dev, name, parent_hw, flags,  \
> +						reg, shift, width,	      \
> +						clk_divider_flags, table,     \
> +						lock)			      \
> +	__devm_clk_hw_register_divider((dev), NULL, (name), NULL, (parent_hw),     \
> +				  NULL, (flags), (reg), (shift), (width),     \
> +				  (clk_divider_flags), (table), (lock))

This needs to be split out into a separate patch. Also the reg and other
line starts don't line up with the dev parameter. The \ line
continuations at the end don't line up with the first line.

Brian

-- 
Brian Masney <masneyb@kernel.org>
