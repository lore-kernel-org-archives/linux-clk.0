Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005183;
	b=xR71pddYq8dGF2S3Ir+w7tXkbMY80BeDR1na1nZTro4CCmLSyZ6S2f7xEnWMdYaqOKKP
	 UqJKzFyFj1TDFBUytoPwuICMSGhzQh/rqEoE0seZQF+QW5uWIKL8YspNoefPx18AeOxvt
	 U+fmyBGBXIR9DQx4UN0CmtFQ05WXbYNw+L3Z3uE/TCwztawY/KucgZXz5/PfyQOCZTHml
	 3kRQzMBT8UbXuaiQlOnV1cjM2JzpAHa55RKu9KGU6hxhviViw6r/6dMo+p12YslgUxfih
	 LKq8GiCcuRxVXE5HxC9iNPVhdnk6cuY89XINghZiV9Y1BrcUdb9xHU7WTIP6yb+aeDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=2CMlt463CUUVLVL7LfyRspqYrncIeAvd/QbPjcbmECU=;
	b=BAG8oy31V+nGz+71BuzL0LrLHoMY6vBUilRT//P0YQZvQCi0oClw2d1Nr6Vx9Jtlx7sX
	 xvs8HaEoFgA5xVTHreHIP/nOdaU8zMukwnmkM8enHs7VK5vPlS1ETmaMd0TdN8xi06B24
	 8hk+70eLZKhWRcS6o7WNzukBdEnJHulEhBAAnVyM7YW8n9xZCM9rzLAI/HGvXrbtk9eum
	 hEWD0wOgcpnuaO7IWi58gsh3MBa5bYRCiriJiXuy8yLEzgE9mcnSlDMjlfD+eK0pgbNWq
	 rqFMYv2oXgipw2UP64y7LHLoNxUXVeis2BJBRF0DaKAALygrprRYeHHy0ASPM4bAFfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TcmTZnLY;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C32AF606A690
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 16:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C32AF606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TcmTZnLY
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so9825915e9.3
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 08:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797005181; x=1797609981; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2CMlt463CUUVLVL7LfyRspqYrncIeAvd/QbPjcbmECU=;
        b=TcmTZnLYZEG1JzLlUfo/YkmPto/UUDms2C5HMIPTOPm4cW5nQUHBerBSii6+CTkz5l
         rBiv1WCYboFN4hUhOB6Gnd/LTzIaZxM1ztw8c/c6QY8/xX+9Mw2V5GE3QkJqcmC/lJYo
         5F4AqvNQ7HQrf0PN08Fr58HFrzuf7eUYEaxPg4C2Ft82F4qj84LTGZrHZ/ZwzEeIimgn
         uXhKWBAq4g0XoNshssyUd0XJJr5+qW2ZyEt10Ihn2V0SNC1TngCOvM4HRumWlyJGcCoy
         jpMynh1xCCMIwjorDBJ+uaDhAz9cLrSAgFryfixya8YJDOqVE2bNAg5LRpBlzdMpQos5
         CKSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005181; x=1797609981;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2CMlt463CUUVLVL7LfyRspqYrncIeAvd/QbPjcbmECU=;
        b=xG1PM9n2mzUQ4Ip4rGjekzCy/ZuONbrF1c1UYpBMdh5JHUJz37H+p10YRPYHiTbR7g
         WBD7VVIXgNN022SmaL5hX9kNJmWsuYgBs4NCIxQ3NuGBOeBQRD13f+w1CHrMbHry4Lex
         C60CCsgpGvdA9TckEfAB5vxS4wbcaReTJrN8iw8sSfK+gsTqLm6UxhiolOzKZ1ebPBzw
         XI3OkJpOemKBapvNDLlvi48K63hHSzqOBDwPOoXBD0ZPjm1FEcEYmNgspknRdSEboiNB
         lh+hU5IEZyQMFVkoUVYwr1RCLLu3kPRYk240kyvfYYZnXKXmw4967bqo0qngnm50rxRd
         eTQw==
X-Forwarded-Encrypted: i=1; AL+hErHouNjQ/8ulq86kGuQcRanqgqyMiL6YOt51/q23wEZKgJfAFtr2TpIwHMZkluL8uuL4n/4aHM/Tpq4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9Jy5iSY+VjAqy2QB0Uewl7Q4x2j9OLnkPPIAYj+p9cqGycjYe
	dA70ETKHx/LZy8GlWOqTrxlKPBILCj0g5bTbnS/wU/sEisX3E3iemhbufK+I1/VBCek=
X-Gm-Gg: AZFdTZfVLiWU63sScrJvZbZpXoBsvKcBLh0jGymlp5qb7CqnmaLjOiKzJeKqbTkC+KA
	ldaDN5XDTIUab/JRVAhrCAJRIcjwbic/GRxDw40KmMGM1jeH5cg2NI9Hst4FXfY4oWx7su/5HwM
	Vu6yRx9Sv2bGPBmd5PozNC2tjb9rpI7tERkHuzP/lOopNOMtv+uktgSBinWzWjJFBEE/Cyl74tm
	zXLPr4WMzazqFC5ELjZRlWvkEPAnTdLVviVqQ3v+BUvS9mKdfMJY4xDnDvCaz2g6zoHNQxTA8Es
	QCzB/elgh5MMOtV2eik7r/hQ17PBrOeixhmh3db6jlC+IVmqLnNIloXWgM1wDwDAijOv95r7nfj
	Xc+VHGY9rHyP9lIp1BN9tYQKh/6GknEzYBgLQm9pLHpx3zHPSXT1WZIsn801+RO/nAgcPOsswol
	Juov/EVPrnH+/6XqbJkK+J2i7mr2VnqisAbe9gzXRnPJkZA+E4U+SKvA46fvWNbn7I2bKnEsR4d
	MvT2LNaNIHzaOLuPokIrDoOdRBbFlilt5g7JB1GXmn0rkIq8Ok5m1TJkZ8rvKcTwvpN0ywdVsWl
	bdjEBUSLKsVuykmmJhOIKUKYQAI4PKKUv/pk5gKazam/Avc+
X-Received: by 2002:a05:600c:4684:b0:4bc:2f0e:b8 with SMTP id 5b1f17b1804b1-4bc2f0e0470mr32528315e9.0.1797005181080;
        Fri, 11 Dec 2026 08:06:21 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341f72807sm5820167f8f.30.2026.12.11.08.06.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:06:20 -0800 (PST)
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
Subject: Re: [PATCH RFT v4 08/14] clk: meson: gxbb: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
In-Reply-To: <20261210-meson_refactor_n-v4-8-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-8-c9c808b4a7ad@amlogic.com>
Date: Fri, 11 Dec 2026 17:06:16 +0100
Message-Id: <179700517685.4130260.14884316424203544511.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5513; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=3BvrzEvYE+eKs3Ojn+x5ed6VwrmqiCKMomnQcxcFBt0=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNky8lWnNUpDtKumPv28dE94mMfpwLXpe7effvvVvd1Ec
 vnNH5M+d5SyMIhxMciKKbLUcFeLv5PU+jJrus5tmDmsTCBDGLg4BWAiU18xMux80R7zadH3avkz
 AtF75LwzpPY3/b06+bGRfRjfH+0N/68x/LPaaTp9xt6V6RoJbw+4Rc3d+MTv9Z2vUo99/h5ZER7
 l+oIDAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.
> 
> The GP0 PLL table lists contiguous multipliers, describe it with a
> pll_mult_range instead of a table.
> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  drivers/clk/meson/gxbb.c | 259 +++++++++++++++++++++++++++++------------------
>  1 file changed, 158 insertions(+), 101 deletions(-)
>
> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
> index 2d5128c0bf9e..69ba06c367f2 100644
> --- a/drivers/clk/meson/gxbb.c
> +++ b/drivers/clk/meson/gxbb.c
> @@ -115,6 +115,29 @@
>  #define HHI_BT656_CLK_CNTL		0x3d4
>  #define HHI_SAR_CLK_CNTL		0x3d8
>  
> +static struct clk_regmap gxbb_fixed_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HHI_MPLL_CNTL,
> +		.shift	= 9,
> +		.width	= 5,
> +		/*
> +		 * The GXBB and GXL fixed PLLs share this clock, but the
> +		 * pre-divider is fixed differently on each SoC:
> +		 *  - GXBB: divide by 4, 6 MHz input, 2.55 GHz output
> +		 *  - GXL:  divide by 3, 8 MHz input, 2 GHz output
> +		 */
> +		.flags = CLK_DIVIDER_ONE_BASED,
> +	},
> +	.hw.init = &(struct clk_init_data){
> +		.name = "fixed_prediv",
> +		.ops = &clk_regmap_divider_ro_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "xtal",
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  static struct clk_regmap gxbb_fixed_pll_dco = {
>  	.data = &(struct meson_clk_pll_data){
>  		.en = {
> @@ -127,11 +150,6 @@ static struct clk_regmap gxbb_fixed_pll_dco = {
>  			.shift   = 0,
>  			.width   = 9,
>  		},
> -		.n = {
> -			.reg_off = HHI_MPLL_CNTL,
> -			.shift   = 9,
> -			.width   = 5,
> -		},
>  		.frac = {
>  			.reg_off = HHI_MPLL_CNTL2,
>  			.shift   = 0,
> @@ -151,8 +169,8 @@ static struct clk_regmap gxbb_fixed_pll_dco = {
>  	.hw.init = &(struct clk_init_data){
>  		.name = "fixed_pll_dco",
>  		.ops = &meson_clk_pll_ro_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "xtal",
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&gxbb_fixed_prediv.hw
>  		},
>  		.num_parents = 1,
>  	},
> @@ -192,6 +210,29 @@ static struct clk_fixed_factor gxbb_hdmi_pll_pre_mult = {
>  	},
>  };
>  
> +static struct clk_regmap gxbb_hdmi_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HHI_HDMI_PLL_CNTL,
> +		.shift	= 9,
> +		.width	= 5,
> +		/* The pre-divider: divide by 1, 48 MHz input */
> +		.flags	= CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_ALLOW_ZERO,

I (and sashiko) have already commented on this. It is annoying to see it
un-adressed and nothing clearly explaining why it stays that way.

I should not to fish in your big series to see if the comments are addressed
or not.

Please reply comments, triming your reply when you disagree or have a question.
Do not reply to say "ok, I'll do it", just do it.

There are other unadressed points from v3. Please also address sashiko concerns
or clearly explain why you think they do not apply.

> +	},
> +	.hw.init = &(struct clk_init_data){
> +		.name = "hdmi_prediv",
> +		.ops = &clk_regmap_divider_ro_ops,
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&gxbb_hdmi_pll_pre_mult.hw
> +		},
> +		.num_parents = 1,
> +		/*
> +		 * Display directly handle hdmi pll registers ATM, we need
> +		 * NOCACHE to keep our view of the clock as accurate as possible
> +		 */

what you claim here is wrong. NOCACHE rereads only if this predivider is read.
When display changes this behind CCF back, the cache value the PLL gets goes
stale. This is how it is.

> +		.flags = CLK_GET_RATE_NOCACHE,
> +	},
> +};
> +
>  static struct clk_regmap gxbb_hdmi_pll_dco = {
>  	.data = &(struct meson_clk_pll_data){
>  		.en = {
> @@ -204,11 +245,6 @@ static struct clk_regmap gxbb_hdmi_pll_dco = {
>  			.shift   = 0,
>  			.width   = 9,
>  		},
> -		.n = {
> -			.reg_off = HHI_HDMI_PLL_CNTL,
> -			.shift   = 9,
> -			.width   = 5,
> -		},
>  		.frac = {
>  			.reg_off = HHI_HDMI_PLL_CNTL2,
>  			.shift   = 0,
> @@ -229,7 +265,33 @@ static struct clk_regmap gxbb_hdmi_pll_dco = {
>  		.name = "hdmi_pll_dco",
>  		.ops = &meson_clk_pll_ro_ops,
>  		.parent_hws = (const struct clk_hw *[]) {
> -			&gxbb_hdmi_pll_pre_mult.hw
> +			&gxbb_hdmi_prediv.hw
> +		},
> +		.num_parents = 1,
> +		/*
> +		 * Display directly handle hdmi pll registers ATM, we need
> +		 * NOCACHE to keep our view of the clock as accurate as possible
> +		 */
> +		.flags = CLK_GET_RATE_NOCACHE,
> +	},
> +};
> +
> +static struct clk_regmap gxl_hdmi_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HHI_HDMI_PLL_CNTL,
> +		.shift	= 9,
> +		.width	= 5,
> +		/*
> +		 * The pre-divider: divide by 1, 24 MHz input.
> +		 * The same applies to below.

This sentence refers to nothing: there is no other pre-divider below.

The divide-by-1 statement has the same problem Carlo raised on S7 in
v3. The clock is read-only and reports what the register holds, so the
comment can only go stale or be wrong. On S7 the stated value was wrong
(N = 3), and Carlo suggested dropping the sentence. v4 fixed the value
on S7 only. The other read-only pre-divider comments of this kind (axg,
a1, g12a, s4, meson8-ddr, gxbb hdmi, sm1 gp1) should get the same
treatment.

-- 
Jerome

