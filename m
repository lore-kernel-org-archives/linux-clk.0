Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222544;
	b=0NrUQKUDN9lWrzI4MO8fUUYPIoLLri3SHt1XLCuZ/WPdxv+621FBYfs8Lj8l66yEeO/u
	 wISEH7xcSgreO6llb6eyKeeS9dmRR8TfuBVdtHa08y85YjCuzYxkcQqouF2ZDdtX8pI0x
	 IfCl0dmaRN219SNkTRUYv1xCv2Bl67TU0vHOfQzqAGhzkjzlBk4pFKTZvPMHGvji1djFX
	 ELwby3dC84lAO5zeL0nQ+O0Do20WtpX0K+wVlmh1obdXYNdobiIC6stVdcR4fLnpjW2Pg
	 4GBJWixS/4jQL7yuGnwBflzRIgFys/ATX2oAW+gyMjDGjG2zoRYX8kJHw6D9/8COQzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=VUgpWouCb9NAM6sDTZUbasCMKaf+fBsMYPw23Y+5pOo=;
	b=UvYsZgDkr/CNVj7uVTqz9o7HV5B43ORbBqDwdOZ8GgZhYOZq+wiQuTlGYuJZdxIv+08R
	 XdXQx3O7Bnt3ysERj7h3QNgHAJm+Z3mLu7j+wVEYUeMLtoM/VanBHk6Dt3ljcOWmyEXd+
	 F/UOaQh9gtt8QIqtWtBJ3vRyrhBG0Me5d8xt8B500nTd2+0rlVc12TLSpt41lNWI3smcO
	 OAufigXxtEcY7xAn3uwVZImbBMCbXFt5YJqbI6Egsj2H7aEn/uP1by6dB3HAvt/txwlc8
	 X/hJSnHnsqoAnSgh5wi1fpG3gpHLR6itIpCDR2pF9Bq0FBKAz8yDysFxwNmoDCa3trA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ih7xOZRm;
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68CD8606A330
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 14:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68CD8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ih7xOZRm
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-cde795fea95so3655464a12.1
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 06:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222544; x=1796827344; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VUgpWouCb9NAM6sDTZUbasCMKaf+fBsMYPw23Y+5pOo=;
        b=Ih7xOZRmCUC6eus0cv4/sObILq6uc/DqnaDsM6hlR0HrOwHlMN8kYzlBKTcoeq0fPg
         WnPaWjDEFhhspLOxFfwk61Sl5fmMoNFzLdDFiKsmelJXPPahhCVHGuHXr+pT1rjVx9fj
         E7dCB+d8PtSrXxd3JsxIIJL1o5Z5a7CKiTYuBQ8R+WvWYy/ARI5TLjW50y6YgxuTWwhZ
         4Csrj1SWLkUAaFrVdGxhCCZmDBzlFri/2T3NbAt72J5E/VEWI+RXfUzIcuYXVLEXPv2A
         tJSqtoNDY+DqydY/qtZ7WmEIty+X7l4b/hkqGpw9Ttzwumql8SxE/4uTouJSYbBSdOnQ
         rqrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222544; x=1796827344;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VUgpWouCb9NAM6sDTZUbasCMKaf+fBsMYPw23Y+5pOo=;
        b=IIPmTFdtl8B2pWvqfsYH1b6R001gqcQJtkC+neqXI/xreLtuJztYDLmVdyddxm2Mcw
         MGSuvub8J0/wKS1ldeggdN8Y4oZ3OypaSMIa9Y2d7CZLPI3GbJ5OEmVzFTWeAtKWPYjp
         FkpoI65leXa4qhklE+YBhRCl/9t+SSs0+3GiGpzFI9utdV5mv/Gv17AgWUhoxV8teSDu
         kd4QJ5xa+Y4hrE+7kkdTw6yK0Ve+hJscTOC8YltwLs8RyZzqy8xjlsZZKiCh4ryfE457
         xi0xrM2C7EDIbo7PetD9/E+c+NxKCGnVae68NU1E2E41KSo/iaBOR6zVOPTo39wzsNYM
         ZGpg==
X-Forwarded-Encrypted: i=1; AL+hErFNPdrAZHnlJOiB9C2WoEBjWMuJkthnBmt30x8GsvogGUxZxaDw6wAgfdn7NQeovXUxxC+clE2hLpY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pVL5sKnRIQxrolvdn+Sz5c3whtdC/D31YoqXdP6zU1TbjSmaf
	iGpKQEkXdjZwEf93UVFc6nFqkVLXQUmL3KFekBsiPig7h13TqFUSK/mh+D90Avr2214cOh6O
X-Gm-Gg: AZFdTZf1Fou8dPJy6HyoVhSSf7cvgTeuDGFI+vDyGc6HAVB4/kfVbf0lXT6ARcmIqZZ
	eLlJJh32TvFu7hvjdNVCj1Xorz1Rtd5E0Q57tnH8OivMKorBzkosTk8O9xtQBKZ9qIBdffayIb4
	FTLM4B9QWpjYI/gIuysj6YIk4BS8WHcQ0en9zQhI6I3kIjWEuhWRepmRjqNhuNpmiQo6p98hngF
	rkBPm9DjHDg/u8xvwv3fX9/AfLRKZp5DPMn1yiq4QZV2utoTturIpZ8cAoPttv0d2ULZzZ/tuqy
	skCxaltjoLRPhTMpjUfbBTV8oMk9IxMCnQpCrz0UglND1a1hS7pkLl0VWI6cvn8dBooIaCoDUMm
	FyO6LsQhqHHkvfojANGRZlPA1C1PcCAky+0es0hLWmD4eQBVknbFvd9N5rludgkWkgECFCPlSeW
	eyg7134+tnn6UmT2s3sGyJSgciIP0NpeJrGV4beqHpP14MlXvKlE/h5jslrRaADfWYXVNk3muEc
	wgcFv8f1+4hThPcu02WX2Z5JdWQAoYvBGcvRl2iQPfkUPzum8p2TFGzlaw1EBcONOe8qB321iTk
	RGEQdAeDKvtjj2lf1eRX0n6iey/yT7+j/au1iOqOd8ZW5ql+2LE4bKL9
X-Received: by 2002:a05:6a00:288c:b0:874:705d:f64e with SMTP id d2e1a72fcca58-8c87c6712dcmr38317569b3a.28.1796222543628;
        Wed, 02 Dec 2026 06:42:23 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm22699638b3a.4.2026.12.02.06.42.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:42:23 -0800 (PST)
Date: Wed, 02 Dec 2026 22:42:18 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 05/16] phy: spacemit: add Innosilicon DP TX PHY driver
Message-ID: <954d28a9-094c-48a0-b97e-fff1777b6600@gmail.com>
In-Reply-To: <sashiko-outbox-239606@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-5-ce6cf7988202@gmail.com>
 <sashiko-outbox-239606@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 29 Nov 2026 12:48:20 +0000, sashiko-bot@kernel.org wrote:
[...]
> > +	regmap_write_bits(rm, DPTX_ANA_TX_CTRL7, DPTX_ANA_BG_EN_RCAL,
> > +			  FIELD_PREP(DPTX_ANA_BG_EN_RCAL, 0));

[...]
> [Severity: Medium]
> Should k3_inno_dp_phy_init() (or k3_inno_dp_phy_calibrate()) re-enable
> DPTX_ANA_BG_EN_RCAL in DPTX_ANA_TX_CTRL7?  k3_inno_dp_phy_exit() clears
> it, and neither k3_inno_dp_phy_init() nor k3_inno_dp_phy_calibrate() sets
> it back, leaving the resistor-calibration reference disabled if the PHY is
> re-initialized after phy_exit().

So double checked the code, the write in k3_inno_dp_phy_exit() is not
needed, will drop it in v5.

Cody
