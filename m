Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996230;
	b=IXUo04ILhUwMT9sETpWFFjbEluLydcgnJTva2OFLC3/+YMMGuv3nEWkgbx02I6mMKq31
	 1OJFKHvqJPJojHHWy9XBCzUukNxoTmCSQ0gNOz22VosvP/L8CweO+sc2MZPuL3A+Ajjq3
	 7pNP0GhdE4wI5c0gwD1kvg6hKE1YJvcqLTa9oPLBGOedrC9TTSqZlKqgxmpc2QxCjqGgd
	 VuMKeLhQG9Pz0b3naWAEbLb96RBym1yJgxF2lBOZpAZSOcF52N0AQvnDBc3Tg3cwBNKdN
	 /d4zy4tmD+WvyZlPeDVi/q7jfFCr1oRcyCALVQZIbYtOeyKN8VSu8zrLmE9X+tLndCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996230;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bkaPXOpA2rlCSnlU2CYm7OW3D8lfBPGvHOC2M9V9lgc=;
	b=B/gTM53MSAkICxHmIl0UqU52CnHr3F1AbJdSGzQhliC3RTzoNCaWs28mlITLWlqxxiEn
	 WdVxVL+T+GZdcgDrMCTksPz1KOLy0xTo6XXObrkdwX9aPTV2vBveXsYyGKDgus5FoVs92
	 hyONhyHsdjgUM27Y62apEedSVBfiQRMwAgmKvFDx8/DMMBXpR48fNCurYi06aaK2cju/q
	 0JY3DuhGWYSZX+Spnni1s/zok26siXjs2cwgV/gF1lElFH3wmvRFa6GP/k2M/HfU6ZJLW
	 i1yibW8b1bbdMeQVvETo7oEzxj0/mGKMXJMTtwDwoskOl4YukptLG8QebajUxUVA9Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NDWAJ2Nt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA9A606A31C;
	Sun, 29 Nov 2026 23:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NDWAJ2Nt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BF0E1F00896;
	Sun, 29 Nov 2026 23:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795996229;
	bh=bkaPXOpA2rlCSnlU2CYm7OW3D8lfBPGvHOC2M9V9lgc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=NDWAJ2NtdqD+ru4Xy7b/IocHDNMihr+kMfCn7jFYgIAHLRkAKY/Y4xS3M6V4VLhn0
	 wErDcnad5CHMLMEAIFPx/j6Y9tPMH7Zhc5PUCksQya6uEnH7txj/XmELXmknrtrAjL
	 1wUjBBENXKUprysqecIq0JH3VzFyO6iFaYuqrVxo80azlRmoJybOZB6Xa08H3QTuv3
	 fqZB+nogZHZlCorP1qiNsHQgIrTH3K80/ttfMtOXXK/xJltdzBkG1HE+z4DPFJxctq
	 PJp1n/czK+4fYAN9/gmSosiD6hhbaEdoWaO5ixI29s1I6ZxloaY8Slb3YVy0cMwzYx
	 TkthTAbOS1gvQ==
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
Subject: Re: [PATCH v15 3/5] clk: en7523: protect concurrent access to
 reset and PCI register
From: Brian Masney <masneyb@kernel.org>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Felix Fietkau <nbd@nbd.name>, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261121212738.170775-4-ansuelsmth@gmail.com>
References: <20261121212738.170775-1-ansuelsmth@gmail.com>
 <20261121212738.170775-4-ansuelsmth@gmail.com>
Date: Sun, 29 Nov 2026 18:50:16 -0500
Message-Id: <179599621642.201962.7289868292731447862.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=7678; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=/LNfHvxRXIUuXuj5/vyeftvgUr1XKHHNZYOvvQP6pJ0=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJ5dlkmP0sUftc9NfvYzJzqOVH+L381cUde2jbDZUfFN
 C+RmN/pHaUsDGJcDLJiiixLco0KIlJX2d67o8kCM4eVCWQIAxenAExk/imG/05uYnZpHtZlM9l+
 RPR37p24bTrXcjPb+5VbtJLsM4WTNjEyfNnBbHzx8pVrXnpnatRDm+bqVc0r1rUsTbvluu38RlY
 TTgA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Hi Christian,

> Use spinlock for concurrent access to reset and PCI register to catch case
> when clock is enabled/disabled while a reset is also operated at the same
> time. This is needed as register are shared for both clock and reset
> operation and rmw operation require protection against writing inconsistent
> data.
> 
> Some minor rework was needed for PCI unprepare case to permit calling it
> before clk_hw_register and reference the global spinlock.
> 
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> ---
>  drivers/clk/clk-en7523.c | 104 ++++++++++++++++++++++++++++++---------
>  1 file changed, 82 insertions(+), 22 deletions(-)
>
> diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
> index d1d8935f0a1a..280918ec25e3 100644
> --- a/drivers/clk/clk-en7523.c
> +++ b/drivers/clk/clk-en7523.c
> @@ -150,6 +150,7 @@ struct en_clk_soc_data {
>  	const struct clk_ops pcie_ops;
>  	int (*hw_init)(struct platform_device *pdev,
>  		       struct clk_hw_onecell_data *clk_data);
> +	void (*pci_unprepare)(struct device *dev, struct en_clk_gate *cg);
>  };
>  
>  static const u32 gsw_base[] = { 400000000, 500000000 };
> @@ -584,53 +585,95 @@ static int en7523_pci_is_enabled(struct clk_hw *hw)
>  static int en7523_pci_prepare(struct clk_hw *hw)
>  {
>  	struct en_clk_gate *cg = container_of(hw, struct en_clk_gate, hw);
> +	struct device *dev = clk_hw_get_dev(hw);
>  	void __iomem *np_base = cg->base;
> +	struct en_clk_priv *priv;
>  	u32 val, mask;
>  
> +	priv = dev_get_drvdata(dev);
> +
>  	/* Need to pull device low before reset */
> -	val = readl(np_base + REG_PCI_CONTROL);
> -	val &= ~(REG_PCI_CONTROL_PERSTOUT1 | REG_PCI_CONTROL_PERSTOUT);
> -	writel(val, np_base + REG_PCI_CONTROL);
> +	scoped_guard(spinlock_irqsave, &priv->lock) {
> +		val = readl(np_base + REG_PCI_CONTROL);
> +		val &= ~(REG_PCI_CONTROL_PERSTOUT1 | REG_PCI_CONTROL_PERSTOUT);
> +		writel(val, np_base + REG_PCI_CONTROL);
> +	}
> +
>  	usleep_range(1000, 2000);
>  
>  	/* Enable PCIe port 1 */
> -	val |= REG_PCI_CONTROL_REFCLK_EN1;
> -	writel(val, np_base + REG_PCI_CONTROL);
> +	scoped_guard(spinlock_irqsave, &priv->lock) {
> +		val = readl(np_base + REG_PCI_CONTROL);
> +		val |= REG_PCI_CONTROL_REFCLK_EN1;
> +		writel(val, np_base + REG_PCI_CONTROL);
> +	}
> +
>  	usleep_range(1000, 2000);
>  
>  	/* Reset to default */
> -	val = readl(np_base + REG_RESET_CONTROL1);
> -	mask = REG_RESET_CONTROL_PCIE1 | REG_RESET_CONTROL_PCIE2 |
> -	       REG_RESET_CONTROL_PCIEHB;
> -	writel(val & ~mask, np_base + REG_RESET_CONTROL1);
> +	scoped_guard(spinlock_irqsave, &priv->lock) {
> +		val = readl(np_base + REG_RESET_CONTROL1);
> +		mask = REG_RESET_CONTROL_PCIE1 | REG_RESET_CONTROL_PCIE2 |
> +		REG_RESET_CONTROL_PCIEHB;

The continuation line lost it's alignment and should be aligned with
REG_RESET_CONTROL_PCIE1.

> +		writel(val & ~mask, np_base + REG_RESET_CONTROL1);
> +	}
> +
>  	usleep_range(1000, 2000);
> -	writel(val | mask, np_base + REG_RESET_CONTROL1);
> +
> +	scoped_guard(spinlock_irqsave, &priv->lock) {
> +		val = readl(np_base + REG_RESET_CONTROL1);
> +		writel(val | mask, np_base + REG_RESET_CONTROL1);
> +	}
> +
>  	msleep(100);
> -	writel(val & ~mask, np_base + REG_RESET_CONTROL1);
> +
> +	scoped_guard(spinlock_irqsave, &priv->lock) {
> +		val = readl(np_base + REG_RESET_CONTROL1);
> +		writel(val & ~mask, np_base + REG_RESET_CONTROL1);
> +	}
> +
>  	usleep_range(5000, 10000);
>  
>  	/* Release device */
> -	mask = REG_PCI_CONTROL_PERSTOUT1 | REG_PCI_CONTROL_PERSTOUT;
> -	val = readl(np_base + REG_PCI_CONTROL);
> -	writel(val & ~mask, np_base + REG_PCI_CONTROL);
> +	scoped_guard(spinlock_irqsave, &priv->lock) {
> +		val = readl(np_base + REG_PCI_CONTROL);
> +		mask = REG_PCI_CONTROL_PERSTOUT1 | REG_PCI_CONTROL_PERSTOUT;
> +		writel(val & ~mask, np_base + REG_PCI_CONTROL);
> +	}
> +
>  	usleep_range(1000, 2000);
> -	writel(val | mask, np_base + REG_PCI_CONTROL);
> +
> +	scoped_guard(spinlock_irqsave, &priv->lock) {
> +		val = readl(np_base + REG_PCI_CONTROL);
> +		writel(val | mask, np_base + REG_PCI_CONTROL);
> +	}
> +
>  	msleep(250);
>  
>  	return 0;
>  }
>  
> -static void en7523_pci_unprepare(struct clk_hw *hw)
> +static void __en7523_pci_unprepare(struct device *dev, struct en_clk_gate *cg)
>  {
> -	struct en_clk_gate *cg = container_of(hw, struct en_clk_gate, hw);
> +	struct en_clk_priv *priv = dev_get_drvdata(dev);
>  	void __iomem *np_base = cg->base;
>  	u32 val;
>  
> +	guard(spinlock_irqsave)(&priv->lock);
> +
>  	val = readl(np_base + REG_PCI_CONTROL);
>  	val &= ~REG_PCI_CONTROL_REFCLK_EN1;
>  	writel(val, np_base + REG_PCI_CONTROL);
>  }
>  
> +static void en7523_pci_unprepare(struct clk_hw *hw)
> +{
> +	struct en_clk_gate *cg = container_of(hw, struct en_clk_gate, hw);
> +	struct device *dev = clk_hw_get_dev(hw);
> +
> +	__en7523_pci_unprepare(dev, cg);
> +}
> +
>  static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
>  					       void __iomem *np_base)
>  {
> @@ -648,8 +691,8 @@ static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
>  	cg->base = np_base;
>  	cg->hw.init = &init;
>  
> -	if (init.ops->unprepare)
> -		init.ops->unprepare(&cg->hw);
> +	if (soc_data->pci_unprepare)
> +		soc_data->pci_unprepare(dev, cg);

This should be a separate commit from the scoped guard changes.

>  
>  	if (devm_clk_hw_register(dev, &cg->hw))
>  		return NULL;
> @@ -670,10 +713,16 @@ static int en7581_pci_is_enabled(struct clk_hw *hw)
>  static int en7581_pci_enable(struct clk_hw *hw)
>  {
>  	struct en_clk_gate *cg = container_of(hw, struct en_clk_gate, hw);
> +	struct device *dev = clk_hw_get_dev(hw);
>  	void __iomem *np_base = cg->base;
> +	struct en_clk_priv *priv;
>  	u32 val, mask;
>  
> +	priv = dev_get_drvdata(dev);
>  	mask = REG_PCI_CONTROL_REFCLK_EN0 | REG_PCI_CONTROL_REFCLK_EN1;
> +
> +	guard(spinlock_irqsave)(&priv->lock);
> +
>  	val = readl(np_base + REG_PCI_CONTROL);
>  	writel(val | mask, np_base + REG_PCI_CONTROL);
>  
> @@ -683,10 +732,16 @@ static int en7581_pci_enable(struct clk_hw *hw)
>  static void en7581_pci_disable(struct clk_hw *hw)
>  {
>  	struct en_clk_gate *cg = container_of(hw, struct en_clk_gate, hw);
> +	struct device *dev = clk_hw_get_dev(hw);
>  	void __iomem *np_base = cg->base;
> +	struct en_clk_priv *priv;
>  	u32 val, mask;
>  
> +	priv = dev_get_drvdata(dev);
>  	mask = REG_PCI_CONTROL_REFCLK_EN0 | REG_PCI_CONTROL_REFCLK_EN1;
> +
> +	guard(spinlock_irqsave)(&priv->lock);
> +
>  	val = readl(np_base + REG_PCI_CONTROL);
>  	writel(val & ~mask, np_base + REG_PCI_CONTROL);
>  }
> @@ -787,11 +842,14 @@ static int en7523_reset_update(struct reset_controller_dev *rcdev,
>  			       unsigned long id, bool assert)
>  {
>  	struct en_rst_data *rst_data = container_of(rcdev, struct en_rst_data, rcdev);
> +	struct en_clk_priv *priv = dev_get_drvdata(rcdev->dev);
>  	u32 offset = rst_data->bank_ofs[id / RST_NR_PER_BANK];
>  	void __iomem *addr = rst_data->base + offset;
>  	bool inverted = false;
>  	u32 val;
>  
> +	guard(spinlock_irqsave)(&priv->lock);
> +
>  	/* For PCIC reset logic is inverted, 0:assert 1:deassert */
>  	if (offset == REG_NP_SCU_PCIC)
>  		inverted = true;
> @@ -832,6 +890,7 @@ static int en7523_reset_status(struct reset_controller_dev *rcdev,
>  		inverted = true;
>  
>  	val = readl(addr) & BIT(id % RST_NR_PER_BANK);
> +

Drop the whitespace change since nothing else in this function is
touched.

Brian

-- 
Brian Masney <masneyb@kernel.org>
