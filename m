Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061933;
	b=I/f6J1/UmqjYtBxc/AAykcx9J0MzDPvSSgKsCHQ1T2GoQNczOum3O9Es0mLu5rwZiA26
	 5mvgjOHh4OoJCV52bg5wNuvyJl4FPCVYP8cjNJtGGWoUjO7h/oQzb+EqL6BeTDJ6l+jA2
	 91otJRqhw8PQNMXaSPzetxA8fZt+oAKHg4bfoDIHS2QLuZD4NqGGlm58QpZ3//aOOfZ40
	 ltEf6wtE577cnvoj13e5mc1km4eCK/Z/wDjvA5tmikoxF/ms3AxbR7tduNlY6BT//nNVh
	 gDyjhF1O+smQAdcYkm2kTPmGXRASxzXz7inw0LtXZ/ZeTWSP5QDb7VyG1fhLEfQMUlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Google-Original-Message-ID:Date:From:To:Cc:Subject:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+XbaaJGvsWcj4Zmz2rhDDNRFKDL2Pgu/C1YiixtK8Ws=;
	b=JQg5m+mFbQO63we1y/5PdZx7UFYLwiJvqdzmk1wFhjZIBIVVmcYQ7kv/0BgdpjMGy8C1
	 y2Ygfmuv8AQ66bNDkeYFQTYEY4Gh6/YJDA5D10061AJMaucrkElUkNWOc/7WeoucWLKXn
	 qO7V9sgF/oaxqiNfS7sIQ88xif9D2bTr5rbmvvhCBiLsqeqA9P80V2xdkp/y0HWovGnmh
	 BnKPSSjHx1Gjst7MDs6Msve5jKZympGZLjcPHX9py6Ri6msnCR/m88y7IodId99QMa+6U
	 Gw7oTdIlZVgTMrTqB5wIlYh1quRBk396zfi9OFqOYIDh7ruCA3AdmNezMW46Pd9wldg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUCBjhjC;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96109606A320
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 18:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96109606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUCBjhjC
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so5898154f8f.0
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 10:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796061931; x=1796666731; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+XbaaJGvsWcj4Zmz2rhDDNRFKDL2Pgu/C1YiixtK8Ws=;
        b=jUCBjhjCzM+oMfs/Q/zg3eb1kSnOiOttQN0qMvwVZZnHm6LF+H9RVSP2ZKqSo99aiC
         FwM4EHTbxCzOaf0ZGFfgDAfi3RzFv/pVyAnbb8BWFfGXDJcxazoUfrEjUNr91Z/y/9LO
         o1IAKeTZ7avtZFm9F4CyYOiBEOWaLf3Ea5wX8Mp5coF+1cKXzqYFR668pAyXKQJq64Lk
         ghQ3fYVDRs+MoeKIaKPu60NW3TUTuMqG0or1dFbNicuSPJCqxXIUkw6n8heUxazNyTxA
         5koCVM+QVSuD9C3biHso+J1Je8oV2kB7O5+360aIxfViaGTNXURmLRszYK7nx8QdyGJ8
         05dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061931; x=1796666731;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+XbaaJGvsWcj4Zmz2rhDDNRFKDL2Pgu/C1YiixtK8Ws=;
        b=a29fd7PbkQDUWY6Ih2FncvbJzetWqbvpitIyi+pPBV20veBf155Im/w/7IqBwIW6+Z
         6UyPox7wpZd+TxHq4im7tJR7NPx0UszVV/gVIfYTzjQgyohjmgwDr41kNwyBY/1mBD4q
         svRsOC6yFVWt4VZ+AgJ4GBP0jlYMGvrehZqatjcFsTvmpfqS8yYe2P0yLj4asPs3UUBp
         masLnvggfsFy3+turb/Qur+E0/GylnMz2ExIjfyDltJV1X8uZNR6UoACePXvjrm96i9r
         XETT5ldOSVdphCoW7Azzfmp+QZef7Au9ZppyP8hGFO6NU+4IzJmBOKB5uTzD/VdGqUYz
         GiFQ==
X-Forwarded-Encrypted: i=1; AL+hErGHsCQCiYALQngRe9GFfeSsYWjBWwbXpl5xXXyeWIFA0Ajj6iScnr1Sv60S+Bv/7Z7r2A+a0JrMCSM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IrL59PJXjupiuYgU0JeIJ+Oz9fOQqoWodbL3Zj3pngWis4ltP
	QU3vySb+JM+UKgdbFgaCgszbYJ+GSg/oy+h4LVauR3juEbcvM+uwodiT
X-Gm-Gg: AZFdTZda18rFfXWar6j4MPHOReJqGrsoQX/VkaO6kvAw2rhEsw/F4koqVaKNGnE03ee
	cn2nDluNm1t4vXQ+yOCtFUf8ECeUdXEfrn8J2YAVLldQifr1nKjYUXxfi/s42z9klSXMkp+cmIt
	jc8W++yJiKRApcXMt2l9jKXNVHHsiqMTjH04zuJKT9PwNZk8TwrQnu7I94o0oLgS5yw3IBWbeHq
	rXtPFNQ5hgMcDUSp+z7Y0QhdOMDywyBqUdDmAqmJ2QkHENA+HrkTrCii/WBYNJLC0/+JRhOoobc
	0ersJpUIzEvhD8sSCi2E2CnUtzb/nI2nRzqHMcssUEVlWAWvxbdqzOjq8nV9YMv/2eT5NSxzGmC
	jZvf76X4GuGzR7MtX732W/H96QVkSU5FXnBt0vKmpU2ZZqK4wMVr+1bkGMQN249V0gNMP13Y5UG
	wPJCDS14cz71QlL8zqm8BNRqiilPA7AGXtA9Yv4xTPYHJnpD8E5lkqx6Y6qe2/w3wByXMAw9zB8
	RccWeG/EWpGbLAIzaHJkT2mT2nwt+VAXkT1k6mm7N5TFGubirlVXOCUS7Zo1swc6ywIVvGEBsog
	uWXST0v6XnjNkOBU0nfvlv+FgW2I66GF6mdRtMsXJSL4Ef4DVpJ8TyUSLN31Cc2YPvINXcF8VCt
	V6AC3k13LQCSf9nvc
X-Received: by 2002:a05:6000:2990:20b0:4aa:2afc:e63b with SMTP id ffacd0b85a97d-4abb400bb25mr51069272f8f.36.1796061930718;
        Mon, 30 Nov 2026 10:05:30 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b8e564e39asm30082997f8f.57.2026.11.30.10.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:05:30 -0800 (PST)
Message-ID: <6b0dbaea.5aca4ead.21b531.be65@mx.google.com>
X-Google-Original-Message-ID: <aw265iqLmnig_6Uu@Ansuel-XPS.>
Date: Mon, 30 Nov 2026 19:05:26 +0100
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
Subject: Re: [PATCH v16 8/8] clk: en7523: add support for Airoha AN7583 clock
References: <20261130012507.660547-1-ansuelsmth@gmail.com>
 <20261130012507.660547-9-ansuelsmth@gmail.com>
 <179606185862.326272.7277880566063492121.b4-review@b4>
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
In-Reply-To: <179606185862.326272.7277880566063492121.b4-review@b4>

On Mon, Nov 30, 2026 at 01:04:18PM -0500, Brian Masney wrote:
> Hi Christian,
> 
> > Add support for Airoha AN7583 clock and reset.
> > 
> > Airoha AN7583 SoC have the same register address of EN7581 but implement
> > different bits and additional base clocks. Also reset are different with
> > the introduction of 2 dedicated MDIO line and drop of some reset lines.
> > 
> > Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> > ---
> > +static int an7583_clk_hw_init(struct platform_device *pdev,
> > +			      struct clk_hw_onecell_data *clk_data)
> > +{
> > +	struct en_clk_priv *priv = platform_get_drvdata(pdev);
> > +	struct device *dev = &pdev->dev;
> > +	struct regmap *map;
> > +	void __iomem *base;
> > +	u32 val;
> > +	int ret;
> > +
> > +	map = syscon_regmap_lookup_by_phandle(dev->of_node, "airoha,chip-scu");
> > +	if (IS_ERR(map))
> > +		return PTR_ERR(map);
> > +
> > +	base = devm_platform_ioremap_resource(pdev, 0);
> > +	if (IS_ERR(base))
> > +		return PTR_ERR(base);
> > +
> > +	priv->base = base;
> > +
> > +	en7581_register_clocks(dev, clk_data, map, base);
> 
> The feedback from Sashiko is valid about the missing return check here.
> I looked through the other commits and everything else looks good.
> 

Thanks for the quick feedback. I was waiting just that so send the last
revision. I'm already on it and I will push in the next few minutes.

-- 
	Ansuel
