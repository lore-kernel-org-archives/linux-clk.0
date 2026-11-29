Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996233;
	b=zkIHt/1qnQGQpLRGTZvbeSNcskFZrqizFHVKf3WCkVnyIEuUmueeOGKxuWd3wGqILeR0
	 evZrROy96t1gq2BkrD8marMKjH1CeltZIkVltGg4gxy2zppIFIvdlLyuHxJ7biS3PDL1n
	 MDfQK1IogJj29F86mPxZoFIvR7VDw+aRpXDi6ZyO/j23QEytyBa8l0wh0h9B/E4LG7rOe
	 0F4u/aEqln0lT2VQoIlxOUFB3bV+zrZ18sYo0tyqHS4G9aWYGuuxUWZkK+kfQ7IHNPUrx
	 T9A+kChGd5Bfa/M0Xp8uAhT6YFFpi57v0HTlzdEjTpAbr+BYgaBLMxNnmViTP+cGJ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996233;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8Xt9iFAe9Ikt3Di80qMmuti7ApDUQgZqCriWBx3J8ds=;
	b=D1mS+OTZ3skyP+xsXBf2zal92iPrppaDWFQFpfnGwaAf9o/FZoW6OkbSAYkkX2TOOPB2
	 qoyIlEfIbluma5djGOp6i5s1QORtpS47hsLmnSw10IZOeQ35RTeird1RKpniEfYwsHRCW
	 gwObfqIJLmaS69lBurTfIHFqDENuC1uiZt8JBFETgpUpmW82dAzockPkR8V0rRBhW5uLD
	 UPkVpHM6wOVaHqoxtVqKSvr+uDPqfZjTiNokkxI8M213KVm6uWr6EbfKDcnrNA4YiqsCT
	 fDpF2QG8qIa/f9j1cMxhdBF5aceq1z0aTAKJ9BvBIP8h8/ygnQPInQAkhLJKBmtjc3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWDeQSKh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36461606A31C;
	Sun, 29 Nov 2026 23:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWDeQSKh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF7831F00899;
	Sun, 29 Nov 2026 23:50:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795996233;
	bh=8Xt9iFAe9Ikt3Di80qMmuti7ApDUQgZqCriWBx3J8ds=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=UWDeQSKhXB9uw34lDYboY+NhzyPiqDI4kX0PLFYvLJYobMpI/VUr3ChWEUYMH/DY5
	 QQWEcfgUTgJSx0p5Rw0Mek4G7XCuLfyjsRUhSwYwg7oILPTUFdaQXdTLh39Y8zJSHF
	 bJtukDlrbevdh150jUu5eXN0F96afOyJtXAsMvu/QWufCf9NtMmD5VUjjDl4dqk8bi
	 nOKqe8hhYubRcLRP2I2oiqnol12JwxagbarCw1oT7VR9+JjUhk0t/LzSChN/43Zfed
	 a4WvgUepM51BqQ3AbDT0HDnr8C9PFaXrZXK5e7bwpkbKGflUvtjwtWSoc/oSKncwgt
	 5AZ6GU/CXsg9Q==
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
Subject: Re: [PATCH v15 5/5] clk: en7523: add support for Airoha AN7583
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
In-Reply-To: <20261121212738.170775-6-ansuelsmth@gmail.com>
References: <20261121212738.170775-1-ansuelsmth@gmail.com>
 <20261121212738.170775-6-ansuelsmth@gmail.com>
Date: Sun, 29 Nov 2026 18:50:16 -0500
Message-Id: <179599621643.201962.15587526106851364223.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=8929; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=YWFZqdlVK3xa7XIbo4zq0GhkTvfI8Hrf7nGAu5/Bg+o=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJ5djkeUBRLkfmpLdXRahFfsWT6xQ/rv6h9cU/xWOjY3
 ncv2PNgRykLgxgXg6yYIsuSXKOCiNRVtvfuaLLAzGFlAhnCwMUpABNZEcTIsKXo05G5fa2vwrVu
 HOfP0FY8wpn6lVVrW5Xxj2Wyiu6XBBkZZp//e+OaSkZrSamLmIhbWkTtEfH/10sMPse+ksyM8Zj
 MAgA=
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
>  drivers/clk/clk-en7523.c | 248 +++++++++++++++++++++++++++++++++++++++
>  1 file changed, 248 insertions(+)
>
> diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
> index d2cc25f30561..db168b924bef 100644
> --- a/drivers/clk/clk-en7523.c
> +++ b/drivers/clk/clk-en7523.c
> @@ -13,6 +13,7 @@
>  #include <linux/reset-controller.h>
>  #include <linux/spinlock.h>
>  #include <dt-bindings/clock/en7523-clk.h>
> +#include <dt-bindings/reset/airoha,an7583-reset.h>
>  #include <dt-bindings/reset/airoha,en7523-reset.h>
>  #include <dt-bindings/reset/airoha,en7581-reset.h>
>  #include <dt-bindings/clock/econet,en751221-scu.h>
> @@ -167,6 +168,14 @@ static const u32 crypto_base[] = { 540000000, 480000000 };
>  static const u32 emmc7581_base[] = { 200000000, 150000000 };
>  /* EN751221 */
>  static const u32 gsw751221_base[] = { 500000000, 250000000, 400000000, 200000000 };
> +/* AN7583 */
> +static const u32 gsw7583_base[] = { 540672000, 270336000, 400000000, 200000000 };
> +static const u32 emi7583_base[] = { 540672000, 480000000, 400000000, 300000000 };
> +static const u32 bus7583_base[] = { 600000000, 540672000, 480000000, 400000000 };
> +static const u32 spi7583_base[] = { 400000000, 12500000 };
> +static const u32 npu7583_base[] = { 666000000, 800000000, 720000000, 600000000 };
> +static const u32 crypto7583_base[] = { 540672000, 400000000 };
> +static const u32 emmc7583_base[] = { 150000000, 200000000 };
>  
>  static const struct en_clk_desc en7523_base_clks[] = {
>  	{
> @@ -369,6 +378,138 @@ static const struct en_clk_desc en7581_base_clks[] = {
>  	}
>  };
>  
> +static const struct en_clk_desc an7583_base_clks[] = {
> +	{
> +		.id = EN7523_CLK_GSW,
> +		.name = "gsw",
> +
> +		.base_reg = REG_GSW_CLK_DIV_SEL,
> +		.base_bits = 2,
> +		.base_shift = 8,
> +		.base_values = gsw7583_base,
> +		.n_base_values = ARRAY_SIZE(gsw7583_base),
> +
> +		.div_bits = 3,
> +		.div_shift = 0,
> +		.div_step = 1,
> +		.div_offset = 1,
> +	}, {
> +		.id = EN7523_CLK_EMI,
> +		.name = "emi",
> +
> +		.base_reg = REG_EMI_CLK_DIV_SEL,
> +		.base_bits = 2,
> +		.base_shift = 8,
> +		.base_values = emi7583_base,
> +		.n_base_values = ARRAY_SIZE(emi7583_base),
> +
> +		.div_bits = 3,
> +		.div_shift = 0,
> +		.div_step = 1,
> +		.div_offset = 1,
> +	}, {
> +		.id = EN7523_CLK_BUS,
> +		.name = "bus",
> +
> +		.base_reg = REG_BUS_CLK_DIV_SEL,
> +		.base_bits = 2,
> +		.base_shift = 8,
> +		.base_values = bus7583_base,
> +		.n_base_values = ARRAY_SIZE(bus7583_base),
> +
> +		.div_bits = 3,
> +		.div_shift = 0,
> +		.div_step = 1,
> +		.div_offset = 1,
> +	}, {
> +		.id = EN7523_CLK_SLIC,
> +		.name = "slic",
> +
> +		.base_reg = REG_SPI_CLK_FREQ_SEL,
> +		.base_bits = 1,
> +		.base_shift = 1,
> +		.base_values = slic_base,
> +		.n_base_values = ARRAY_SIZE(slic_base),
> +
> +		.div_reg = REG_SPI_CLK_DIV_SEL,
> +		.div_bits = 5,
> +		.div_shift = 24,
> +		.div_val0 = 20,
> +		.div_step = 2,
> +	}, {
> +		.id = EN7523_CLK_SPI,
> +		.name = "spi",
> +
> +		.base_reg = REG_SPI_CLK_FREQ_SEL,
> +		.base_bits = 1,
> +		.base_shift = 0,
> +		.base_values = spi7583_base,
> +		.n_base_values = ARRAY_SIZE(spi7583_base),
> +
> +		.div_reg = REG_SPI_CLK_DIV_SEL,
> +		.div_bits = 5,
> +		.div_shift = 8,
> +		.div_val0 = 40,
> +		.div_step = 2,
> +	}, {
> +		.id = EN7523_CLK_NPU,
> +		.name = "npu",
> +
> +		.base_reg = REG_NPU_CLK_DIV_SEL,
> +		.base_bits = 2,
> +		.base_shift = 9,
> +		.base_values = npu7583_base,
> +		.n_base_values = ARRAY_SIZE(npu7583_base),
> +
> +		.div_bits = 3,
> +		.div_shift = 0,
> +		.div_step = 1,
> +		.div_offset = 1,
> +	}, {
> +		.id = EN7523_CLK_CRYPTO,
> +		.name = "crypto",
> +
> +		.base_reg = REG_CRYPTO_CLKSRC2,
> +		.base_bits = 1,
> +		.base_shift = 0,
> +		.base_values = crypto7583_base,
> +		.n_base_values = ARRAY_SIZE(crypto7583_base),
> +	}, {
> +		.id = EN7581_CLK_EMMC,
> +		.name = "emmc",
> +
> +		.base_reg = REG_CRYPTO_CLKSRC2,
> +		.base_bits = 1,
> +		.base_shift = 13,
> +		.base_values = emmc7583_base,
> +		.n_base_values = ARRAY_SIZE(emmc7583_base),
> +	}, {
> +		.id = AN7583_CLK_MDIO0,
> +		.name = "mdio0",
> +
> +		.base_reg = REG_CRYPTO_CLKSRC2,
> +
> +		.base_value = 25000000,
> +
> +		.div_bits = 4,
> +		.div_shift = 15,
> +		.div_step = 1,
> +		.div_offset = 1,
> +	}, {
> +		.id = AN7583_CLK_MDIO1,
> +		.name = "mdio1",
> +
> +		.base_reg = REG_CRYPTO_CLKSRC2,
> +
> +		.base_value = 25000000,
> +
> +		.div_bits = 4,
> +		.div_shift = 19,
> +		.div_step = 1,
> +		.div_offset = 1,
> +	}
> +};
> +
>  static const u16 en7581_rst_ofs[] = {
>  	REG_RST_CTRL2,
>  	REG_RST_CTRL1,
> @@ -544,6 +685,64 @@ static const u16 en751221_rst_map[] = {
>  	[EN751221_USB_PHY_P1_RST]	= 3 * RST_NR_PER_BANK + 7,
>  };
>  
> +static const u16 an7583_rst_map[] = {
> +	/* RST_CTRL2 */
> +	[AN7583_XPON_PHY_RST]		= 0,
> +	[AN7583_GPON_OLT_RST]		= 1,
> +	[AN7583_CPU_TIMER2_RST]		= 2,
> +	[AN7583_HSUART_RST]		= 3,
> +	[AN7583_UART4_RST]		= 4,
> +	[AN7583_UART5_RST]		= 5,
> +	[AN7583_I2C2_RST]		= 6,
> +	[AN7583_XSI_MAC_RST]		= 7,
> +	[AN7583_XSI_PHY_RST]		= 8,
> +	[AN7583_NPU_RST]		= 9,
> +	[AN7583_TRNG_MSTART_RST]	= 12,
> +	[AN7583_DUAL_HSI0_RST]		= 13,
> +	[AN7583_DUAL_HSI1_RST]		= 14,
> +	[AN7583_DUAL_HSI0_MAC_RST]	= 16,
> +	[AN7583_DUAL_HSI1_MAC_RST]	= 17,
> +	[AN7583_XPON_XFI_RST]		= 18,
> +	[AN7583_WDMA_RST]		= 19,
> +	[AN7583_WOE0_RST]		= 20,
> +	[AN7583_HSDMA_RST]		= 22,
> +	[AN7583_TDMA_RST]		= 24,
> +	[AN7583_EMMC_RST]		= 25,
> +	[AN7583_SOE_RST]		= 26,
> +	[AN7583_XFP_MAC_RST]		= 28,
> +	[AN7583_MDIO0_RST]		= 30,
> +	[AN7583_MDIO1_RST]		= 31,
> +	/* RST_CTRL1 */
> +	[AN7583_PCM1_ZSI_ISI_RST]	= RST_NR_PER_BANK + 0,
> +	[AN7583_FE_PDMA_RST]		= RST_NR_PER_BANK + 1,
> +	[AN7583_FE_QDMA_RST]		= RST_NR_PER_BANK + 2,
> +	[AN7583_PCM_SPIWP_RST]		= RST_NR_PER_BANK + 4,
> +	[AN7583_CRYPTO_RST]		= RST_NR_PER_BANK + 6,
> +	[AN7583_TIMER_RST]		= RST_NR_PER_BANK + 8,
> +	[AN7583_PCM1_RST]		= RST_NR_PER_BANK + 11,
> +	[AN7583_UART_RST]		= RST_NR_PER_BANK + 12,
> +	[AN7583_GPIO_RST]		= RST_NR_PER_BANK + 13,
> +	[AN7583_GDMA_RST]		= RST_NR_PER_BANK + 14,
> +	[AN7583_I2C_MASTER_RST]		= RST_NR_PER_BANK + 16,
> +	[AN7583_PCM2_ZSI_ISI_RST]	= RST_NR_PER_BANK + 17,
> +	[AN7583_SFC_RST]		= RST_NR_PER_BANK + 18,
> +	[AN7583_UART2_RST]		= RST_NR_PER_BANK + 19,
> +	[AN7583_GDMP_RST]		= RST_NR_PER_BANK + 20,
> +	[AN7583_FE_RST]			= RST_NR_PER_BANK + 21,
> +	[AN7583_USB_HOST_P0_RST]	= RST_NR_PER_BANK + 22,
> +	[AN7583_GSW_RST]		= RST_NR_PER_BANK + 23,
> +	[AN7583_SFC2_PCM_RST]		= RST_NR_PER_BANK + 25,
> +	[AN7583_PCIE0_RST]		= RST_NR_PER_BANK + 26,
> +	[AN7583_PCIE1_RST]		= RST_NR_PER_BANK + 27,
> +	[AN7583_CPU_TIMER_RST]		= RST_NR_PER_BANK + 28,
> +	[AN7583_PCIE_HB_RST]		= RST_NR_PER_BANK + 29,
> +	[AN7583_XPON_MAC_RST]		= RST_NR_PER_BANK + 31,
> +
> +	/* RST_PCIC */
> +	[AN7583_PCIC_PERSTOUT0_RST]	= 2 * RST_NR_PER_BANK + 29,
> +	[AN7583_PCIC_PERSTOUT1_RST]	= 2 * RST_NR_PER_BANK + 26,
> +};
> +
>  static int en7581_reset_register(struct device *dev, void __iomem *base,
>  				 const u16 *rst_map, int nr_resets,
>  				 const u16 *rst_reg_ofs);
> @@ -1145,6 +1344,43 @@ static int en7581_clk_hw_init(struct platform_device *pdev,
>  	return en7581_serdes_phy_register(&pdev->dev);
>  }
>  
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

In v13 [1], I mentioned the lack of the .set_rate, .round_rate, or
.determine_rate callbacks, and you mentioned that's coming in the
other series related to this driver. I'll review that other series
next, and if I request changes there, I'd like for you to submit the
next version with both patch sets combined so that all of the changes
are together.

[1] https://lore.kernel.org/all/6b00d8bb.5576de51.27441d.756e@mx.google.com/

Brian

-- 
Brian Masney <masneyb@kernel.org>
