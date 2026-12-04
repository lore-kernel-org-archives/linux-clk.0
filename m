Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372637;
	b=EJKxF5CWz7dfTDXCWaXCO4dqeH6NnOqmzqIN5dtRBXyrNr9CdSA5zC/ma+dND3GU7bKc
	 /VmZBKiIPWNLNYkH8F49D9QAX4es5wxYa0P8Z048GMTaxsBg+SbTXWBW1pMYz9l9hOK23
	 qrkjqpCUKrKPtwI0U8/qrOzWEb/tNHgG9ZVaivoRyGEoNlXvbLALbBchli034hgQI2Ds0
	 NjUL2W1WVA4w20MLMXStoxxdAIvAzldzsmlo+4wASkYnY2vbNn7Om4plhPn8tX3LGKViR
	 dQ4/ZjQoLeTQv5ViJOigWPjSSQoyXc6ctE1eT+UO/b5wunQ42hUb4DJ289lC3pZ6Maw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=gHF7GAOA4BxqsbooW//XeNyIZEBlezU4LJ7vdxdcKDY=;
	b=Alwp3+POhn7xnLI6ePlQD1/9tsxNJerRLHOe945zeNT2ECsUWn4sIvUSEoJPfUqQlyb0
	 6rVQkDIKSaabA5IUIzN7N7LJMOdPMbrmy9qGBW2MRSU9jzguEeTeJED92icHU/CW8pEx7
	 DnwRrw5n0BRDEwNWI2NiFaQm77TPcADIJRLV+rB8B+McYzQFsnVhuNg2dQeorp5v0sVtY
	 3YybmmXbMtmloB9y6Du61BIP3edaUS2OqDou6WT+n186OjZta/LRNueokh3yMLnuIUMWE
	 OM9rg6A3J3MO5rt5QorsWfCsfYnOvzIHjrH6EuZajn53AtpNRWPJxnAZdr08l7g8ShQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=I36xIY0r;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AAE606A322
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 08:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7AAE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=I36xIY0r
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso732882f8f.0
        for <linux-clk@vger.kernel.org>; Fri, 04 Dec 2026 00:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796372635; x=1796977435; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gHF7GAOA4BxqsbooW//XeNyIZEBlezU4LJ7vdxdcKDY=;
        b=I36xIY0rorM7oAROJ2MgwkU/Vp+X7mVxEFXx82bkIjvGiTGTSFAXkkuvJCUEyr1eTt
         wBJGYCEhFz+bcVN+wEUUr1AyJONNKfoloNSOswAT9Ca9Ixu3doRuOgukTXaiC+dpS2iQ
         oaFCR0/gbsv6/MdeQjJfk5YS53pjsoCCKvb6YAedRGNgO22oToel6cm2xkA8Kt3LIv5E
         jlcOK/yLnQhB+HlXF7SjAirHXIG7GLcv5IVaIbPefGqzwxPGf69PtLj8954mwpAiu3En
         G4e5xGTXgfdYPxCJAq9U/+ipyLiSS3UOqbUNFWhYMloLWxOxbWEz0VmEkXTulpYc4ao6
         JJvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372635; x=1796977435;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gHF7GAOA4BxqsbooW//XeNyIZEBlezU4LJ7vdxdcKDY=;
        b=VX4aLt8GbuxmkGCr+fCfVZjHrQRYTW+/Slu58UUf5PS84zExRAcRbYnGxYBRDINpl3
         WKEdHDbLVNmHH26wiXJHYZkE0caMYUppy0xJmRItFte4kRrufucDE+IbxwW8pAcsWjTF
         J7m6TQBxWE8P4tVH0khR3xSjyDCBClo08D9bJBKFh2o1dzU6nGEuavntTqFkmOkhZUPI
         laKrRoGHKrP/gK1Th7PDjFzCN7cyfeNHUAE4cwlyNHVv5KhWuhU88VH7B4sQbW5hkSJh
         G9ciNzNIOQ32EDYhdFz3knZG0daWuEqFRABzjnFCASCO0JHcl/5zT+OHhL4EmfbwCLyn
         yljg==
X-Forwarded-Encrypted: i=1; AL+hErEJW4EcDnWgJ50fDSE8R4tOwwuowhBON2K6B84OQsDAtVKUrtSZya2HpYo4c/CBtPM4B9iNgARF3F4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+saq/wUtTdk47rSX2NdYh9dBX8Te5nPD00wOgrDRT6cGL9B3ae
	u0aDOea/QWWnAxnZAB351jTXMrOOh7Xa9uDghWh9xSBUrKk55G5uDUToUuS0R3oLFLE=
X-Gm-Gg: AZFdTZcEssMxPdQQgIwA37NRCLA9ip/yXpQEP06a6BeDwpa03baW1qWySKFm/gUUgrz
	Lh+6dus4dZMD5ZMZxnlG9VnGPmpaYojTny4/oZPQDR8MqZ5jy4fCgOOaQj0Cnzevyc/ouQ08F/X
	yZD8i6clrrNbR9UG5CFCDPNbvok/+niSjOOzMZWpSJq31pjMTVEwgc/7veFE6Uyp0LGyizF4Xf3
	Oh66bvuFz9MIpSExIznIDIsJCigLI+1DCi6L/q9jtI/bE/bFML//LDs4GVhAxHPfdq9qcO6BT97
	9V8lWo+TExd++/WdA9Rop/KkvKNaWq89twX0pUnQSSWGj5RM9QAjfsAue7TS3UfKk+SpA7pemEy
	CctUcYyAI95aSNN1Ev71VRRpMCTTAwyVchgLT4LKn5i9V5z0WAssRKJevGYUyRf2GFXwWPMaFdD
	AO8grtaG8HSss4TfdP8MExcjjEPDxAAH2iAr1hxPh3Kc3LnKdjeKZXYiEfvUKGZ72Vc5mPelLED
	PVxmkIqWog3FJBYsDs6l3YEgqBS3O33G/zkWF8v0z5mCcUOwAbM/5CPu1W4//M+69wOtuM0UG6S
	z1d8zdnBJhX1N8hQlsFCvrToR4eWufkaP+HbZy2NJysMfTenVeiFfYGSEqq27kjGzht9oQ==
X-Received: by 2002:a05:600c:1384:b0:4a3:5d64:df91 with SMTP id 5b1f17b1804b1-4bbeb8b930emr22744215e9.18.1796372635226;
        Fri, 04 Dec 2026 00:23:55 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2acc6esm41491785e9.14.2026.12.04.00.23.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:23:54 -0800 (PST)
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
Subject: Re: [PATCH] clk: bm1880: Release clocks before unmapping their
 registers
From: Jerome Brunet <jbrunet@baylibre.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: mani@kernel.org, sboyd@kernel.org, bmasney+clk@redhat.com, 
 jbrunet+clk@baylibre.com, linux-arm-kernel@lists.infradead.org, 
 linux-clk@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261130-7242f82796-u06-0@mail.sdu.edu.cn>
References: <20261130-7242f82796-u06-0@mail.sdu.edu.cn>
Date: Fri, 04 Dec 2026 09:23:44 +0100
Message-Id: <179637262495.3916230.8575397708031870219.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3249; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=GlQLTiCokZRDZ+mfeaLVCY28BDpGUbRpHMSiMn+G3HM=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlCFZP+NjpZTLnwap/3Cp7nAp+r92YKZ1UoFGkmV+7Jn
 OUn02bWUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgInobGL4X3FhT0by7SV3DuZO
 eKX6s51f6JHkpbK5x7pvL2+0W3px3VpGhvbdHwT3xB40nvKsR+qeeKuDbmuctoDmjLCkD1t6RX8
 HswEA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> BM1880 registers clocks against device-managed register mappings but
> never removes the clocks on unbind or provider registration failure. A
> remaining clock can then read the unmapped registers.
> 
> Manage the registrations and composite clock parts with the device, and
> unwind the entire set if a registration fails. Keep the PLL and divider
> initialization data available for a subsequent bind.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 1ab4601da55b ("clk: Add common clock driver for BM1880 SoC")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/clk/clk-bm1880.c | 188 +++++++++++++++++----------------------
>  1 file changed, 83 insertions(+), 105 deletions(-)
>
> diff --git a/drivers/clk/clk-bm1880.c b/drivers/clk/clk-bm1880.c
> index 122e57176c1c..30e7c519b199 100644
> --- a/drivers/clk/clk-bm1880.c
> +++ b/drivers/clk/clk-bm1880.c
> @@ -59,6 +59,7 @@
>  static DEFINE_SPINLOCK(bm1880_clk_lock);
>  
>  struct bm1880_clock_data {
> +	struct device *dev;

It is not necessary to store that, just make it an argument to you register functions

>  	void __iomem *pll_base;
>  	void __iomem *sys_base;
>  	struct clk_hw_onecell_data hw_data;
> @@ -99,7 +100,7 @@ struct bm1880_div_hw_clock {
>  	void __iomem *base;
>  	spinlock_t *lock;
>  	struct clk_hw hw;
> -	struct clk_init_data init;
> +	const struct clk_init_data *init;
>  };
>  
>  struct bm1880_composite_clock {
> @@ -133,7 +134,7 @@ struct bm1880_pll_hw_clock {
>  	struct bm1880_pll_clock pll;
>  	void __iomem *base;
>  	struct clk_hw hw;
> -	struct clk_init_data init;
> +	const struct clk_init_data *init;

If the problem fixed is re-registration, please follow the discussion here and adjust
https://lore.kernel.org/linux-clk/20261124231751.83938-1-joshuacov@gmail.com/

>  };
>  
>  static const struct clk_ops bm1880_pll_ops;
> @@ -174,7 +175,7 @@ static const struct clk_ops bm1880_clk_div_ops;
>  		.pll.id = _id,						\
>  		.pll.name = _name,					\
>  		.pll.reg = _reg,					\
> -		.hw.init = CLK_HW_INIT_PARENTS_DATA(_name, _parent,	\
> +		.init = CLK_HW_INIT_PARENTS_DATA(_name, _parent,	\
>  						    &bm1880_pll_ops,	\
>  						    _flags),		\
>  	}
> @@ -188,7 +189,7 @@ static const struct clk_ops bm1880_clk_div_ops;
>  		.div.width = _width,					\
>  		.div.initval = _initval,				\
>  		.div.table = _table,					\
> -		.hw.init = CLK_HW_INIT_HW(_name, _parent,		\
> +		.init = CLK_HW_INIT_HW(_name, _parent,		\
>  					  &bm1880_clk_div_ops,		\
>  					  _flags),			\
>  	}
> @@ -506,15 +507,16 @@ static const struct clk_ops bm1880_pll_ops = {
>  };
>  
>  static struct clk_hw *bm1880_clk_register_pll(struct bm1880_pll_hw_clock *pll_clk,
> -					      void __iomem *sys_base)
> +					      struct bm1880_clock_data *data)
>  {
>  	struct clk_hw *hw;
>  	int err;
>  
> -	pll_clk->base = sys_base;
> +	pll_clk->base = data->pll_base;
>  	hw = &pll_clk->hw;
>  
> -	err = clk_hw_register(NULL, hw);
> +	hw->init = pll_clk->init;
> +	err = devm_clk_hw_register(data->dev, hw);
>  	if (err)
>  		return ERR_PTR(err);

... passing the whole data was not really needed then

-- 
Jerome

