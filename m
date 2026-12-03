Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311879;
	b=eK1KYqiyaoAKvUu/9l0pkA7KS038SMsKg7k9EgXoY+rRMIJ+FY388BoSVeqOQWyigvAv
	 AuUPniV0BAiuu0h7ccqymGXuL8PxhEkpf1vYsdyvPk5rsOTWRvhayNRF+wZ1eAGLdSzHk
	 X/ZCkAKTqvLI28LrF0e0ScZ2DtVarfYUHbeFkHDwAu97+TWta0J4HPG7YvzISJMLZcpVh
	 ijdzr5YXwuzsk3yIHw9cgztnncnBR9njMly10w7FjHUQTAKk2DpXDdzb1lkciLgic2mml
	 A1kZlHtacdfmaTLNjuxg+3TgF6fAsOU5fASBRhYtuyVRQ6lf063weM8m4n47/EAzD3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=HmWhL+DeOeciO9Iy1R7ebDmA0LUnbpgYY0yYLokIUz4=;
	b=I8yTZ1qUWKkpaejoFSM7eYiI3YxsphAvKwNbjLj/iv6NRlLDotzQoYlPJQ9sdddvEaEj
	 DxbLKwUZDjc5vtqI7HqNTBc9hJG3w4gfOclcer9G1G1G33RNLc2ZqqqjNJpMRWyFywRH1
	 ppaGTax1yETsKVdzXFS9Q4TikawOfF7h3wMdHkzM4EHEmPPxn93PAi0hg4bXNoyWTzIGx
	 IovnQxxh/Wijjp2Nk/Dsyw0NzHXmPdRaQVQVV0I/lKAjQr/abPqxKeesc8z0It/tQP1XG
	 eheIaD8e20uP66XMqtbWK79gct6mPdetSE2xm8eBlfcsAfa8aT7vviExyw5L7raPhDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GKJv1YpV;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFE960A260A
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 15:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCFE960A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GKJv1YpV
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c51bf011392so1165936766b.3
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 07:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311877; x=1796916677; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HmWhL+DeOeciO9Iy1R7ebDmA0LUnbpgYY0yYLokIUz4=;
        b=GKJv1YpVEgnrqghredFi7NqJg9z12R4zKjwdCbwPK7asTpqt07P7LmYHsFQlv7BNzV
         sEUHowWhHGK+TlMoR4UXP3MIr6FDkXaX5Rqn55b0fD74L36HCv7wMazDDVdkRGyNR5WC
         92c99Kk/xH0DqlDNcW/q4QZ66tR3TPTH6y7N/LNBOcNUc7nhr+QyudOieki+SK7J/Ujr
         mV1RE3KWNHfcY9kgsRzja/0PHrT7Y5l7O5cID2bBXVz295jq6iPLigtgfkLwI1giEyfh
         h02DMtUuO9fXyqxT+uVtyMh4vcEzh0ier8BiddQr8rsVLS25kU/Q7RIJx+cC6eqGk5oR
         UTew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311877; x=1796916677;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HmWhL+DeOeciO9Iy1R7ebDmA0LUnbpgYY0yYLokIUz4=;
        b=skf78qbWyhAx84WKhIOeSZ8narRUm375x21I9mZB8RzZvpDnDiM6qD49MDgzhCgw9e
         SnmTyBHUM+OS0XuU3Wf4607eyrpD5ng3w+upEEe+gG4SzTDJXn+Xy6oJZjhIhnW2sLSx
         hMPXwNOTubaY1ZUzA/0sQvxovoph9f/p/uk5S+jzkfpO0cC8Z+GR7e+iwQm/20kQNin3
         KyihCyqBBEzIEvqRsSQNdQhK9TaUnAP9/bBuiGxRlypHJcWfl73JS2yirQ3O0w1coYIw
         +odWVlKtBV/MdZnaoE7z9PMfuHgmacpYw0qD75HgmiOp5k3ttmHtPAbjq5c/bqyiaInS
         ik3g==
X-Forwarded-Encrypted: i=1; AL+hErExz8kaglvZ7Es1/Cq5yOreeQfG2Z9YFQ7RoFQjx5YMiX57Amnb8nyT/vgltQFPjDmvWhsrWmKht3U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KAYDxetswYkJfjT7MsV6ZYkUACAgeFO7Klhjn/nYj4sNQqzVG
	op2TjjT3akCVlSPBsXMWaGWSI23XO7qprUUPbC0iCEerzvJ6WScxB5EPnx/sVmGgJr4=
X-Gm-Gg: AZFdTZdt+vG6B54rjotkb6KLMGDkQ7hXFUyYanMwp8WZ34MjDDg6x+n/rEiCSlPIXG2
	5QizXtAiKYZV+f1RbJhZhdhYB/9qnKzPqkOp0Kr4TMBR4qX3rUM8smN5xGRHla5wQ4prbuuV4iO
	Lo971IZv8Mmj3IM+v4FiHU9WeRKUPyyDNvSdjhuySihCETBb9CPGDW/AaGGQfuiAC8aO+E98WEl
	6OuSDW339y8w2T37eF/N+p8KOdiPgCNjv3EzpFn2CBJckI1g+dpmRLjWP8sBTUvMtih1xlDSpDA
	AYiW6VN0HvkdZnbX8GJjvOUeABopLa6UdG1NYx6RSlQZnf9/gE+ENwHQ4I361StYBPsOesT24xP
	qZFLTu1oLqWOmVPs8diHvMC06Jxd1KszBGotkZVdDs3NOZR8Hy5wL8MBwCWtALQRM14+N64kcvs
	pU+ug4DxQOUcgeSaWhxhE/FLBfMOMqzEFQs5Y1gYMtEcywxrlOEyostoFRoVg1QFHsG1gmPov62
	nnYm393FvKmpdjzF7D59ZOOaB78xFuIo1U6S2F3P/N10LOfeW+KM7Lw4IqNFoI5hCQqrj/uvXXW
	Kz2jHdd/2tGqRFz0adu+6o+HAaMaZN9T8UDiO2iRM40P/3vzR92sXe2pegcX8UNQFD3PCw==
X-Received: by 2002:a17:906:ee85:b0:c51:8d51:2907 with SMTP id a640c23a62f3a-c518d512fe8mr2671152966b.36.1796311877302;
        Thu, 03 Dec 2026 07:31:17 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2e6dsm82078640f8f.6.2026.12.03.07.31.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:16 -0800 (PST)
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
Subject: Re: [PATCH RFC RFT v3 12/13] clk: meson: t7: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261201-meson_refactor_n-v3-12-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-12-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186464.3767986.12375491563355304515.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=6225; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=pjYszQy58bkpou5JkxEBTYTSFa8OR2E3bzOB+5mEIxQ=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VZS6hyJXFaP7i+3jjV/+7nznPUFH6M81mLhDnduw
 a//NOs6SlkYxLgYZMUUWWq4q8XfSWp9mTVd5zbMHFYmkCEMXJwCMJH3Bgz/lALsNlr6H7j3b26G
 ouOBtTPWpx5+WqT5XGnL6ehu1yOHpzH803skM/0M9+zuNSamOqvCli9JuiJnl7Z/Xr3m0k++M26
 +ZgQA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.
> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  drivers/clk/meson/t7-pll.c | 192 +++++++++++++++++++++++++++++++++++----------
>  1 file changed, 150 insertions(+), 42 deletions(-)
>
> diff --git a/drivers/clk/meson/t7-pll.c b/drivers/clk/meson/t7-pll.c
> index 0a622f45fa36..fb20e9e5f991 100644
> --- a/drivers/clk/meson/t7-pll.c
> +++ b/drivers/clk/meson/t7-pll.c
> @@ -71,6 +71,34 @@
>  #define MCLK_PLL_CNTL4		0x10
>  #define MCLK_PLL_STS		0x14
>  
> +/* Force the pre-divider at 1 to minimize PLL jitter */
> +static const struct clk_div_table t7_pll_prediv_div_table[] = {
> +	{ .val = 1, .div = 1 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap t7_gp0_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = GP0PLL_CTRL0,
> +		.shift	= 10,
> +		.width	= 5,
> +		.table	= t7_pll_prediv_div_table,
> +		/*
> +		 * CLK_DIVIDER_INVALID_ZERO to report 0 Hz during registration.
> +		 * The same applies below.
> +		 */
> +		.flags = CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init = &(struct clk_init_data) {
> +		.name = "gp0_prediv",
> +		.ops = &clk_regmap_divider_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "in0",
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  static const struct pll_mult_range t7_media_pll_mult_range = {
>  	.min = 125,
>  	.max = 250,
> @@ -97,11 +125,6 @@ static struct clk_regmap t7_gp0_pll_dco = {
>  			.shift   = 0,
>  			.width   = 8,
>  		},
> -		.n = {
> -			.reg_off = GP0PLL_CTRL0,
> -			.shift   = 10,
> -			.width   = 5,
> -		},
>  		.l = {
>  			.reg_off = GP0PLL_STS,
>  			.shift   = 31,
> @@ -119,10 +142,11 @@ static struct clk_regmap t7_gp0_pll_dco = {
>  	.hw.init = &(struct clk_init_data){
>  		.name = "gp0_pll_dco",
>  		.ops = &meson_clk_pll_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "in0",
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&t7_gp0_prediv.hw
>  		},
>  		.num_parents = 1,
> +		.flags = CLK_SET_RATE_PARENT,
>  	},
>  };
>  
> @@ -144,6 +168,24 @@ static struct clk_regmap t7_gp0_pll = {
>  	},
>  };
>  
> +static struct clk_regmap t7_gp1_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = GP1PLL_CTRL0,
> +		.shift	= 16,
> +		.width	= 5,
> +		.table	= t7_pll_prediv_div_table,
> +		.flags	= CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init = &(struct clk_init_data) {
> +		.name = "gp1_prediv",
> +		.ops = &clk_regmap_divider_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "in0",
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  /*
>   * Compared with GP0 PLL, GP1 PLL is a newly designed PLL with
>   * a DCO range of 1.6GHz to 3.2GHz.
> @@ -171,11 +213,6 @@ static struct clk_regmap t7_gp1_pll_dco = {
>  			.shift   = 0,
>  			.width   = 8,
>  		},
> -		.n = {
> -			.reg_off = GP1PLL_CTRL0,
> -			.shift   = 16,
> -			.width   = 5,
> -		},
>  		.l = {
>  			.reg_off = GP1PLL_STS,
>  			.shift   = 31,
> @@ -193,10 +230,11 @@ static struct clk_regmap t7_gp1_pll_dco = {
>  	.hw.init = &(struct clk_init_data){
>  		.name = "gp1_pll_dco",
>  		.ops = &meson_clk_pll_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "in0",
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&t7_gp1_prediv.hw
>  		},
>  		.num_parents = 1,
> +		.flags = CLK_SET_RATE_PARENT,
>  	},
>  };
>  
> @@ -218,6 +256,24 @@ static struct clk_regmap t7_gp1_pll = {
>  	},
>  };
>  
> +static struct clk_regmap t7_hifi_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HIFIPLL_CTRL0,
> +		.shift	= 10,
> +		.width	= 5,
> +		.table	= t7_pll_prediv_div_table,
> +		.flags	= CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init = &(struct clk_init_data) {
> +		.name = "hifi_prediv",
> +		.ops = &clk_regmap_divider_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "in0",
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  static const struct reg_sequence t7_hifi_init_regs[] = {
>  	{ .reg = HIFIPLL_CTRL1, .def = 0x00000000 },
>  	{ .reg = HIFIPLL_CTRL2, .def = 0x00000000 },
> @@ -239,11 +295,6 @@ static struct clk_regmap t7_hifi_pll_dco = {
>  			.shift   = 0,
>  			.width   = 8,
>  		},
> -		.n = {
> -			.reg_off = HIFIPLL_CTRL0,
> -			.shift   = 10,
> -			.width   = 5,
> -		},
>  		.frac = {
>  			.reg_off = HIFIPLL_CTRL1,
>  			.shift   = 0,
> @@ -267,10 +318,11 @@ static struct clk_regmap t7_hifi_pll_dco = {
>  	.hw.init = &(struct clk_init_data){
>  		.name = "hifi_pll_dco",
>  		.ops = &meson_clk_pll_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "in0",
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&t7_hifi_prediv.hw
>  		},
>  		.num_parents = 1,
> +		.flags = CLK_SET_RATE_PARENT,
>  	},
>  };
>  
> @@ -292,6 +344,32 @@ static struct clk_regmap t7_hifi_pll = {
>  	},
>  };
>  
> +static struct clk_regmap t7_pcie_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = PCIEPLL_CTRL0,
> +		.shift	= 10,
> +		.width	= 5,
> +		.table	= t7_pll_prediv_div_table,
> +		.flags	= CLK_DIVIDER_INVALID_ZERO,

So it means the valid value being, it divides by 2 at least ? 

> +	},
> +	.hw.init = &(struct clk_init_data) {
> +		.name = "pcie_prediv",
> +		.ops = &clk_regmap_divider_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "in0",
> +		},
> +		.num_parents = 1,
> +		/*
> +		 * The PCIe prediv register reads zero on power-on.
> +		 * CLK_DIVIDER_INVALID_ZERO makes the first rate return 0 Hz,
> +		 * which gets cached by CCF. The PCIe PLL enable callback
> +		 * later writes a valid non-zero divider value. Use
> +		 * CLK_GET_RATE_NOCACHE to avoid stale cached rate.
> +		 */
> +		.flags = CLK_GET_RATE_NOCACHE,

DCO registers first so the no cache is not necessary and would not have
been a correct solution anyway

-- 
Jerome

