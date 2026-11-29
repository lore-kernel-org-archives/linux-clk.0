Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996231;
	b=hCHZRjCQFdp1Oibu8Uzdnzrlid85OZ5lFMtUZwwXBtX8WoWkuLtsba0s9uSRLgEeyEfp
	 qoDHn2swprwRxNPdMZMfGiKRTnwxJGGrJ0UucRdChhMUi/9qVfswpcrxvc1COgE2INcDa
	 1gNkT7cmScna/dmXxnwWOxmxtvaJ8NYz5F1NIJ+7gCdxqyZbvASUgM505sd/0hZNbHUHn
	 vzDWU60qxykYWDgNiEGUrUFMTvhPbarm2YoqQXJCUExuvozflCPr8AA90r3LlEP3roTh1
	 3SGy//7hCYYgGE+/Zx/Nj1L2TcHQxYxZVx7dh0Ba1EEPme1E6fcc+f+2EKXmO0IRIkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996231;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=H0xHDVh5wKhdg6bMn5JZ6CyD8u/FrYIiqv1POEPHQvk=;
	b=cPLozkT4hNxDdZIRSb/9rypSbJF3FahbSOwYJzon+r3nqLXtErTfRr9ujIzk7DH04MG0
	 Y3YfAFBEM1AuZLBUfUM1uXqOW9aB39ED1OV4oLajv/QuDBm2z+tLm2ORvi/7zJQsaK/FD
	 +HWoVkBVpQAsIrec9wew/hIWmfuR+G2puxdWT+sl24HH3vB9Q0dRHzDAvj2v5mtiU3N3r
	 rHg9H9XCYmZscdmluTvFvdMXhT44ph3YMgUvB8SJmke5PFzVtDIbcPYyXr1MLU152P57f
	 u2kC40eXiM3/t8Xw4tyB1jV1qRC6aE9Sj1Aby1zPVof5Th1Csw97tm1lVVBox8kPhNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FNhED6V+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF896606A337;
	Sun, 29 Nov 2026 23:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FNhED6V+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29BE91F00897;
	Sun, 29 Nov 2026 23:50:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795996231;
	bh=H0xHDVh5wKhdg6bMn5JZ6CyD8u/FrYIiqv1POEPHQvk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=FNhED6V+73JwxmfaP/DsB7KS0LRsFInUA1T/QmnH7wJ40Ao+y4UzGwkBo2FdR0T0s
	 x/L6UN7jJjyYB8JauvH7nHcs6OIy8vXm5m2VLb6ylpNV2trhfPR9xoyn3PE/h0z6F8
	 y8IkvXQVMtdf8R91CMSqIN+RVIFVJoHhW3OQwTP8FvPb+/uCpy4J44L3KgPdT6Oa/Q
	 LlZHIcT1VIjGf2QjsmDv/7UEADrJBM7LFLIm3aIsUfrGrGRYBjsrspG3B+tggzndu7
	 TtmRstnl+Y+Nfp1m+wOOdbrUCvmXgzsuJm90V7l/nDoDAyR5gLyNfOmaHiWmwE2LQx
	 f35zWCJ2fi9Zg==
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
Subject: Re: [PATCH v15 4/5] clk: en7523: generalize register clocks
 function
From: Brian Masney <masneyb@kernel.org>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Felix Fietkau <nbd@nbd.name>, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261121212738.170775-5-ansuelsmth@gmail.com>
References: <20261121212738.170775-1-ansuelsmth@gmail.com>
 <20261121212738.170775-5-ansuelsmth@gmail.com>
Date: Sun, 29 Nov 2026 18:50:16 -0500
Message-Id: <179599621643.201962.10048110742781718297.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=4194; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=XnunMGweBHW5QcnFsZk2nepcAu9gyDat6FRU0bso7Pc=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJ5djmq2U+vX/jPqD71+BR3iYtHD/NGvVV+mnI0a4Pih
 ACnWbu+d5SyMIhxMciKKbIsyTUqiEhdZXvvjiYLzBxWJpAhDFycAjARfmlGhuUasfaGL83nF09z
 KLhhZHfkm9XPRTnbF1jmfBUordG4ks7wv2TOnNKj7RuFbFz0umbkJZ1ocHuySVi0OsL0i+Lfqce
 WsgIA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Hi Christian,

> Airoha AN7583 SoC will use the same logic used by Airoha EN7581 SoC to
> register clocks. Generalize it to register clocks defined in soc_data.
> 
> Add the clocks definition in EN7581 SoC to support this new implementation.
> 
> Rework the .num_clocks value to declare the number of base clocks and
> increase internally if PCIe OPs is_enabled is defined.
> 
> EN751221 is updated to address the new num_clocks meaning.
> 
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> ---
>  drivers/clk/clk-en7523.c | 29 +++++++++++++++++++----------
>  1 file changed, 19 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
> index 280918ec25e3..d2cc25f30561 100644
> --- a/drivers/clk/clk-en7523.c
> +++ b/drivers/clk/clk-en7523.c
> @@ -147,6 +147,7 @@ struct en_clk_priv {
>  
>  struct en_clk_soc_data {
>  	u32 num_clocks;
> +	const struct en_clk_desc *base_clks;
>  	const struct clk_ops pcie_ops;
>  	int (*hw_init)(struct platform_device *pdev,
>  		       struct clk_hw_onecell_data *clk_data);
> @@ -799,12 +800,15 @@ static int en7523_clk_hw_init(struct platform_device *pdev,
>  static void en7581_register_clocks(struct device *dev, struct clk_hw_onecell_data *clk_data,
>  				   struct regmap *map, void __iomem *base)
>  {
> +	const struct en_clk_soc_data *soc_data;
>  	struct clk_hw *hw;
>  	u32 rate;
>  	int i;
>  
> -	for (i = 0; i < ARRAY_SIZE(en7581_base_clks); i++) {
> -		const struct en_clk_desc *desc = &en7581_base_clks[i];
> +	soc_data = device_get_match_data(dev);
> +
> +	for (i = 0; i < soc_data->num_clocks; i++) {
> +		const struct en_clk_desc *desc = &soc_data->base_clks[i];
>  		u32 val, reg = desc->div_reg ? desc->div_reg : desc->base_reg;
>  		int err;
>  
> @@ -1246,7 +1250,7 @@ static int en7523_clk_probe(struct platform_device *pdev)
>  	const struct en_clk_soc_data *soc_data;
>  	struct clk_hw_onecell_data *clk_data;
>  	struct en_clk_priv *priv;
> -	int r;
> +	int num_clocks, r;
>  
>  	soc_data = device_get_match_data(&pdev->dev);
>  
> @@ -1256,15 +1260,18 @@ static int en7523_clk_probe(struct platform_device *pdev)
>  
>  	spin_lock_init(&priv->lock);
>  
> -	clk_data = devm_kzalloc(&pdev->dev,
> -				struct_size(clk_data, hws, soc_data->num_clocks),
> -				GFP_KERNEL);
> +	num_clocks = soc_data->num_clocks;
> +	/* Num clocks are incremented by 1 if PCIe clock is supported */
> +	if (soc_data->pcie_ops.is_enabled)
> +		num_clocks++;

Why can't soc_data->num_clocks store the actual count? Or in a different
variable? Below you have to subtract one, and this is very fragile.

> +
> +	clk_data = devm_kzalloc_flex(&pdev->dev, *clk_data, hws, num_clocks);
>  	if (!clk_data)
>  		return -ENOMEM;
>  
>  	platform_set_drvdata(pdev, priv);
>  
> -	clk_data->num = soc_data->num_clocks;
> +	clk_data->num = num_clocks;
>  	r = soc_data->hw_init(pdev, clk_data);
>  	if (r)
>  		return r;
> @@ -1273,7 +1280,7 @@ static int en7523_clk_probe(struct platform_device *pdev)
>  }
>  
>  static const struct en_clk_soc_data en7523_data = {
> -	.num_clocks = ARRAY_SIZE(en7523_base_clks) + 1,
> +	.num_clocks = ARRAY_SIZE(en7523_base_clks),
>  	.pcie_ops = {
>  		.is_enabled = en7523_pci_is_enabled,
>  		.prepare = en7523_pci_prepare,
> @@ -1284,8 +1291,8 @@ static const struct en_clk_soc_data en7523_data = {
>  };
>  
>  static const struct en_clk_soc_data en7581_data = {
> -	/* We increment num_clocks by 1 to account for additional PCIe clock */
> -	.num_clocks = ARRAY_SIZE(en7581_base_clks) + 1,
> +	.base_clks = en7581_base_clks,
> +	.num_clocks = ARRAY_SIZE(en7581_base_clks),
>  	.pcie_ops = {
>  		.is_enabled = en7581_pci_is_enabled,
>  		.enable = en7581_pci_enable,
> @@ -1295,7 +1302,8 @@ static const struct en_clk_soc_data en7581_data = {
>  };
>  
>  static const struct en_clk_soc_data en751221_data = {
> -	.num_clocks = EN751221_MAX_CLKS,
> +	/* Decrease of one as PCIe is incremented internally with PCIe OPs */
> +	.num_clocks = EN751221_MAX_CLKS - 1,

Here's where it's decremented again.

Brian

-- 
Brian Masney <masneyb@kernel.org>
