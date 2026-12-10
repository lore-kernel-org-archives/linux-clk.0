Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903040;
	b=fG21l86fx5mXiCrRrl3LVk1TV7+9W2Y0LMM/SPBh0C+r3mQTNAoqQ51ZgeRcBcvgjb4p
	 /Zq91vuvzDsgRWZj5aJjMGoeumeSKPiqcS0Z177oKQZZBvhrNu9dYpLsQjX1FtqB/t4UG
	 n9lR5CRrL57rYgYocBZtQfk3v1al71abIwAEuVXfrYmcKOUdYd38keK1TOAIyMY8v1t3M
	 suU5CQnwFJ2ipKtakSCz4XrrWh1CirxDGvJUM8Bzy8mbEkbbyW9lR5hwGopHsjDxg0cUc
	 Nj1TLbUiclcxExP8mcWt1ZUYqokpJO5UrPx0Mb+QSOQX6vsJ7dJoIqE1B8+/4PzvZ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903040;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TJQn/ki1eoa5eJcqap6oUDHGTMkmDbcKgDM+d6bdod0=;
	b=nwwUXo4S8DqV4oQUZS3fAAlv/vPCIMfZcF65oWNwcFGoYa/Uc4/Cm3823p6o03pL/W37
	 1q8nY6d6G7yeoAKYC/cEQiRCtCnIm1h36VKazNxwQEgf43xiQowF37PZQJ7h0k0al6VtS
	 9LHbh26MmX9KOMrKCZDmJPaw1HOnR/0tHoeKvTuPkVvo1It8tF7lOheNFJXZD4vmztQog
	 TecI6kr9hSFcG+NsSx4+mJAC4l0a14WIGlErOJPgO6zf38heyuXofgol/5vVe9HiKakVI
	 oChoe9gjvq+zy+wOasdSHYG5r7lFnXot6d/v5X6WMLFJYBQ0elS6sVcCTf5XxvmLhVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=En2DQJVK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31697606A325;
	Thu, 10 Dec 2026 11:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=En2DQJVK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F68A1F0092B;
	Thu, 10 Dec 2026 11:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903039;
	bh=TJQn/ki1eoa5eJcqap6oUDHGTMkmDbcKgDM+d6bdod0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=En2DQJVK60BeSuXc6g/NcVleL+erl5Uk4711VzFOezmwHy8ygKcx9wLuhXUDWDysR
	 RBLt8VfJsOe25NI0nMqhkCIcKt0QFHYxuaz04zYpcXEEakAmMSIUhpUGGL4KIF5USt
	 PvzU1F9RDSkovNB4/GrdG57NDBYLqB23lzSiEhn5UTqLjHmuqQG+tjLJHA1dVtwtb/
	 Ul6qcPb0Wl+nvA9wbL+fGwCw/+uXs6wewL/+Q8Ysbz4ZHEay2rcOaAidtyekOOdf2c
	 MDoXwCPC3RAyClmFYP+4pts8mILjXM/pjTuJibZnIvzDlmqQMUj4ziZfNbhnn/3FM6
	 4ukbJZ7La4vqQ==
Message-ID: <sashiko-outbox-260935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 07/14] clk: meson: c3: Model the PLL pre-divider
 as a divider clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261210-meson_refactor_n-v4-7-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-7-c9c808b4a7ad@amlogic.com>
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
Date: Thu, 10 Dec 2026 11:43:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: meson: c3: 1-entry prediv table reports n>=3D2 as 0 Hz and
  drops n>1
--

commit eb6a4d6108872708c017932af1a289ecf826d098
Author: Jian Hu <jian.hu@amlogic.com>

clk: meson: c3: Model the PLL pre-divider as a divider clock

This commit removes the dedicated n parameter from the C3 GP0, HIFI, and
MCLK PLL DCOs and models each pre-divider as a separate divider clock.

> diff --git a/drivers/clk/meson/c3-pll.c b/drivers/clk/meson/c3-pll.c
> index dd047d17488c1..d1f53f1c7c981 100644
> --- a/drivers/clk/meson/c3-pll.c
> +++ b/drivers/clk/meson/c3-pll.c
> @@ -230,6 +230,30 @@ static struct clk_regmap c3_fclk_div7 =3D {
>  	},
>  };
> =20
> +/* Force the pre-divider at 1 to minimize PLL jitter */
> +static const struct clk_div_table c3_pll_prediv_div_table[] =3D {
> +	{ .val =3D 1, .div =3D 1 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap c3_gp0_prediv =3D {
> +	.data =3D &(struct clk_regmap_div_data) {
> +		.offset =3D ANACTRL_GP0PLL_CTRL0,
> +		.shift	=3D 10,
> +		.width	=3D 5,
> +		.table	=3D c3_pll_prediv_div_table,
> +		.flags =3D CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init =3D &(struct clk_init_data) {
> +		.name =3D "gp0_prediv",
> +		.ops =3D &clk_regmap_divider_ops,
> +		.parent_data =3D &(const struct clk_parent_data) {
> +			.fw_name =3D "top",
> +		},
> +		.num_parents =3D 1,
> +	},
> +};

[Severity: Medium]
Can c3_pll_prediv_div_table with CLK_DIVIDER_INVALID_ZERO cause valid
hardware pre-divider values to be reported as 0 Hz?

In divider_recalc_rate(), _get_table_div() returns 0 for any register value
absent from c3_pll_prediv_div_table, not only 0.  If the bootloader leaves
n in 2..31 on c3_gp0_prediv, c3_hifi_prediv, or c3_mclk_prediv, the PLL
reports 0 Hz until clk_set_rate() rewrites it to 1.

Previously, meson_clk_pll_recalc_rate() returned 0 only when n =3D=3D 0.
Forcing the pre-divider to 1 also drops previously reachable n =3D 2 and
n =3D 3 ratios on the integer-only c3_mclk_pll_dco (which has no fractional
divider), a behavioral change not mentioned in the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-meson_refa=
ctor_n-v4-0-c9c808b4a7ad@amlogic.com?part=3D7
