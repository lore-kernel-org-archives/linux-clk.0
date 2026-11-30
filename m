Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998728;
	b=jylwINaQ88E+vT1iDWNwKWYX8LpqLn06TlmIege0vJAK/UVAp8OfiZ/Wt/9udj/D2wA7
	 w2zOebwL0OpYSF5TByDlLqnWlQAGCWc7kFDhR3Wn0I0AP8F8H8eFgL4+qREGUeIGADaRn
	 sVDB8lsqRhu1L/B1e1QGnkNV7iysu0HsbhhwpNVjIrEMcLC4k99nd8jA2ebJX3SOfa3G6
	 Lbhc5c9JeYMzql6HcIufCnC50Vkw3cgyGemTNdscrjRHsAoG3/33pVrE0LB5jv3G6SoPW
	 XTG5d4HYj1h3NdH54K7MPB6KanuWq0L/Ep0bObABPipZ+rO+6Wlayr2V5DxW0G/uyUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Google-Original-Message-ID:Date:From:To:Cc:Subject:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=h61+6NXfVzfmubiopTJKKbuKAljTVR7CN8a6TVBpqnc=;
	b=k/Pry6B/qIvlPybRyg7dAE34EqrtjRR+U3+wEkLAGJ+c7zg2h15wyTpqjw1JYbponzpM
	 rlVC16LRnJC7z7esAo5YB7ex+zatdG5yEoP3Sf9Em1GVhSfPw92IShUhBTY6gA3LLtEQi
	 uKF5Ma0e8G2N4K/3cV/CyWEJj2Cp/4He1uLdsAdgwYKOAZ6Vs2Sytr9cg754PX86Irrpf
	 x03utwrdsR/Z+LfRn2KPozKUlzCJfV3psqR0mA7tVa1mMREz1aUWRKSdZiSrDCUSmpc9b
	 vRqEx34BV0/DA/sYQH/ehUiJ1R5hI0L0D4xUWnEFyIQhI/1Ulir0yxQ/u9J4h3ZLs5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1pHJM+L;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077AE606A327
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 00:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 077AE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1pHJM+L
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492690dd5daso7628381f8f.1
        for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 16:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795998726; x=1796603526; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h61+6NXfVzfmubiopTJKKbuKAljTVR7CN8a6TVBpqnc=;
        b=e1pHJM+LwqXZJlKjIobsJielQpgTlT7n/SX5vqnqWg17kK7I4kkoYob8QHuVAi2jSG
         IQ8NFk9ki2KPgrOmK4wZGoB7KzuI+ccCLPdiEj53XtBZ8UMoMyiZk1JEG5dyfBgYUavk
         /6pi2DFuI+1CB/mxSltJJqB+fViuTV2KE3/3OgCTowU722+SiCkyZ6ZTjBWtcmKec/Jp
         Rs8U2ObbiNvHm+a7OssV1+h0wWKKi07z9gsqTqE721dB2pzdz9mPR2sTsKD99dkbuN8B
         lTpHKH2r4d5gnrn6hbe1/wtNFhSAxvo93sJQPV7foZINJCNRLSenZbTOFQZYXscFT6AW
         +faw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795998726; x=1796603526;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h61+6NXfVzfmubiopTJKKbuKAljTVR7CN8a6TVBpqnc=;
        b=NRwRm/pKrowhTEPb0/172fvOrfnTzP93xf43NheQlJP8WiOxI2NqzhvrRnLbahTBAJ
         iOcgsH82ovXxQBJ342esF77PCLnQ0CYvE6tlRYsKkoFTIu3FjxZry0JITV7aGMi38jx6
         i24OuFE0tV9pZbwvd+1TJvUefmK06gFvO8BBXJGdlzPcG6bdShaez+2K6Ga/YvTZ+9YN
         8I5/Q/7xgHDZORKk1u2cShPPc8K5gfAOZo2ZZy/BuLPNWBZvyUdfIAbjgtyG9Gb587Ef
         ZW8xstwXfHIXUVas0sf7NXlJ/H8YBKKmKF/B1fM1ijvf2P9dkvcoIQuuPFfh1FGhaHKt
         qUlA==
X-Forwarded-Encrypted: i=1; AL+hErEtjjbHbWKCZmEYxpPYkuAbzanlZmC/Bo+grbRavAJvj60FEtMrKlOT5AaGEYo01/Da4MUpWDFqbsg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Xg/DEPyJMxYt1P8ugw2NQ9ZtDOT8jYK1du+Z1TqWRZJNz8JH1
	7QNYBCHytBVGmY8ZfE4732zawlabA2TNYEqq9jVKzNt0g5HswT7cFp8q
X-Gm-Gg: AZFdTZcEzQ7lFTSFwPaPUAmS6dO2YEetr4PebTIhKwreZmod6GgJZGTA+xVw60sPXs+
	GKJVLoklANssAUkJbwxZayDssdhMsqtjGobCwemshhZ4P/6TFSRlj/kLYyMa+Pm/jl0KqnrwgLa
	tF9brbxNZsa5/YDxLbWCgdS7Aq7gbeag7YqAIp2Lbi5eXA7WNdhZuGRaVuvMlLRnM6zszRZM99k
	br3gjGCb3zF9Ar8/dvnU2dAYO4TRS1ZKhk7yAqddiCt8AQuwiMvfTp7qCZOLxTRTmicMHqeyIFX
	9ofJS9TB0YJyRvUk/QPKbokajjCOJvWsIknmdEedXkxMxveSNN3jnPDYNgF6F+1FJrnAdkwNi1x
	agRs6ZB5yQg9xtRWNnbE+g+yaZ+uo65X54AV/n4Mnnm8QLsrUWxPCREw5yppJaTyVNoNQ2H+tf5
	D1d0pEGibHQpMANVsOX3x9Y/Yi6ChQT715RAQ9KWAByYdJ/4s4MRYgLtEr+7Ijz9wHrTcykmgRm
	hIHW06/fai7fxTso+tEDitTTPYtR7vfi6/GW8QkgH4vGFuzgQq/FVDEEFW+rHOa3nwIE6X/wjjB
	d0hUEECLAgdTKbcdweA5J9KSy2m1qQe2e68XU4vv72m6iTwojVUkuJyI4D3mdvYg4w1Cq7wvKrU
	EAtmkhf9Y44NIpHQU
X-Received: by 2002:a05:6000:27c9:10b0:4ab:6077:32a5 with SMTP id ffacd0b85a97d-4abb30b85e2mr45905761f8f.30.1795998726215;
        Sun, 29 Nov 2026 16:32:06 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm67021140f8f.59.2026.11.29.16.32.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:32:05 -0800 (PST)
Message-ID: <6b0cc405.f0979b8b.82d75.69b8@mx.google.com>
X-Google-Original-Message-ID: <awzD87BFOExzRHre@Ansuel-XPS.>
Date: Mon, 30 Nov 2026 01:31:47 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Felix Fietkau <nbd@nbd.name>, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 4/5] clk: en7523: generalize register clocks function
References: <20261121212738.170775-1-ansuelsmth@gmail.com>
 <20261121212738.170775-5-ansuelsmth@gmail.com>
 <179599621643.201962.10048110742781718297.b4-review@b4>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179599621643.201962.10048110742781718297.b4-review@b4>

On Sun, Nov 29, 2026 at 06:50:16PM -0500, Brian Masney wrote:
> Hi Christian,
> 
> > Airoha AN7583 SoC will use the same logic used by Airoha EN7581 SoC to
> > register clocks. Generalize it to register clocks defined in soc_data.
> > 
> > Add the clocks definition in EN7581 SoC to support this new implementation.
> > 
> > Rework the .num_clocks value to declare the number of base clocks and
> > increase internally if PCIe OPs is_enabled is defined.
> > 
> > EN751221 is updated to address the new num_clocks meaning.
> > 
> > Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> > ---
> >  drivers/clk/clk-en7523.c | 29 +++++++++++++++++++----------
> >  1 file changed, 19 insertions(+), 10 deletions(-)
> >
> > diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
> > index 280918ec25e3..d2cc25f30561 100644
> > --- a/drivers/clk/clk-en7523.c
> > +++ b/drivers/clk/clk-en7523.c
> > @@ -147,6 +147,7 @@ struct en_clk_priv {
> >  
> >  struct en_clk_soc_data {
> >  	u32 num_clocks;
> > +	const struct en_clk_desc *base_clks;
> >  	const struct clk_ops pcie_ops;
> >  	int (*hw_init)(struct platform_device *pdev,
> >  		       struct clk_hw_onecell_data *clk_data);
> > @@ -799,12 +800,15 @@ static int en7523_clk_hw_init(struct platform_device *pdev,
> >  static void en7581_register_clocks(struct device *dev, struct clk_hw_onecell_data *clk_data,
> >  				   struct regmap *map, void __iomem *base)
> >  {
> > +	const struct en_clk_soc_data *soc_data;
> >  	struct clk_hw *hw;
> >  	u32 rate;
> >  	int i;
> >  
> > -	for (i = 0; i < ARRAY_SIZE(en7581_base_clks); i++) {
> > -		const struct en_clk_desc *desc = &en7581_base_clks[i];
> > +	soc_data = device_get_match_data(dev);
> > +
> > +	for (i = 0; i < soc_data->num_clocks; i++) {
> > +		const struct en_clk_desc *desc = &soc_data->base_clks[i];
> >  		u32 val, reg = desc->div_reg ? desc->div_reg : desc->base_reg;
> >  		int err;
> >  
> > @@ -1246,7 +1250,7 @@ static int en7523_clk_probe(struct platform_device *pdev)
> >  	const struct en_clk_soc_data *soc_data;
> >  	struct clk_hw_onecell_data *clk_data;
> >  	struct en_clk_priv *priv;
> > -	int r;
> > +	int num_clocks, r;
> >  
> >  	soc_data = device_get_match_data(&pdev->dev);
> >  
> > @@ -1256,15 +1260,18 @@ static int en7523_clk_probe(struct platform_device *pdev)
> >  
> >  	spin_lock_init(&priv->lock);
> >  
> > -	clk_data = devm_kzalloc(&pdev->dev,
> > -				struct_size(clk_data, hws, soc_data->num_clocks),
> > -				GFP_KERNEL);
> > +	num_clocks = soc_data->num_clocks;
> > +	/* Num clocks are incremented by 1 if PCIe clock is supported */
> > +	if (soc_data->pcie_ops.is_enabled)
> > +		num_clocks++;
> 
> Why can't soc_data->num_clocks store the actual count? Or in a different
> variable? Below you have to subtract one, and this is very fragile.
> 

I agree it's very fragile.

> > +
> > +	clk_data = devm_kzalloc_flex(&pdev->dev, *clk_data, hws, num_clocks);
> >  	if (!clk_data)
> >  		return -ENOMEM;
> >  
> >  	platform_set_drvdata(pdev, priv);
> >  
> > -	clk_data->num = soc_data->num_clocks;
> > +	clk_data->num = num_clocks;
> >  	r = soc_data->hw_init(pdev, clk_data);
> >  	if (r)
> >  		return r;
> > @@ -1273,7 +1280,7 @@ static int en7523_clk_probe(struct platform_device *pdev)
> >  }
> >  
> >  static const struct en_clk_soc_data en7523_data = {
> > -	.num_clocks = ARRAY_SIZE(en7523_base_clks) + 1,
> > +	.num_clocks = ARRAY_SIZE(en7523_base_clks),
> >  	.pcie_ops = {
> >  		.is_enabled = en7523_pci_is_enabled,
> >  		.prepare = en7523_pci_prepare,
> > @@ -1284,8 +1291,8 @@ static const struct en_clk_soc_data en7523_data = {
> >  };
> >  
> >  static const struct en_clk_soc_data en7581_data = {
> > -	/* We increment num_clocks by 1 to account for additional PCIe clock */
> > -	.num_clocks = ARRAY_SIZE(en7581_base_clks) + 1,
> > +	.base_clks = en7581_base_clks,
> > +	.num_clocks = ARRAY_SIZE(en7581_base_clks),
> >  	.pcie_ops = {
> >  		.is_enabled = en7581_pci_is_enabled,
> >  		.enable = en7581_pci_enable,
> > @@ -1295,7 +1302,8 @@ static const struct en_clk_soc_data en7581_data = {
> >  };
> >  
> >  static const struct en_clk_soc_data en751221_data = {
> > -	.num_clocks = EN751221_MAX_CLKS,
> > +	/* Decrease of one as PCIe is incremented internally with PCIe OPs */
> > +	.num_clocks = EN751221_MAX_CLKS - 1,
> 
> Here's where it's decremented again.
> 

Maybe you can also help here... the main problem is that there is this
special handling for the PCIe clock that is handled outside all the other
clocks... but for EN751221 it's included in the define... it was to not
change the resto of the code to align to the new define meaning...

Seems wasteful to introduce a dedicated variable for all the clocks and one
for only the SCU one.

But up to you what you prefer.

-- 
	Ansuel
