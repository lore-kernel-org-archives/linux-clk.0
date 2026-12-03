Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311876;
	b=VEWBVeT7J111mO4qLJuhNECOzbelP0OTmGL9wuaDRgrjmadhjnZKQnp7zsAp8nJM+K5M
	 r3c0ag6v72rTvuY63l3xyrfB8PhRhiVrjwuk22voHvVS00VclJjvKoqqrgD5EUKRa7E2F
	 N85G3lMuE9DMINSlKskbBBPsXmsY3zlBz4xh5pxq5jJSXnXhDvykO61lMVXu/UIYY70w1
	 k0h9h0JEI4/eqzbSYF2cORydNHn42X+BWpBVlCfwEl4p6BRL+LREzZCcByw2yyMx+rBDR
	 riZDSedyEXugbqcy8VVBWekSc/Dn2ZxsxzkDYGP6SdTDYwFlkydP8adR4rJgo5AWVCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=1Kmvvf2QptJB06NTo5pXhpLcYYb3aKyYd/4EIoTHnJ4=;
	b=UPfDHPpAvAdShG29Xw1ge/LlfuNcHBhTBBg/NQBJLzRQgC9klO8ZeXToTqVcBVumZy0Y
	 Vsrq0fWZM7ZHKxYiUisc3moGPyIloo/8N6sO33nHasVtkU+rJDRd2ydO7npY0bHVqZJtI
	 DgxYQhEZ4IPO7BTLfbXqxqKyF1vgW8GSYHuSI0A05/j0YYn6iigodLFgRnt3fAP6kY/j7
	 KWEFrdM7ukGIKsHbLtBOY+Vplj4aeREz6KdLuuk07wWOfOiKCOEBQD9JbHER0Clg8EZNS
	 j4BnGEL3gWdbTnplH16QGmpTd1n7qgQ087XTvPVNP8ReDEw8wk8bIWuOksFpYb5aP8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WxgQsjes;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DD6606A6AF
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 15:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8DD6606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WxgQsjes
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso13043953f8f.2
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 07:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311874; x=1796916674; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1Kmvvf2QptJB06NTo5pXhpLcYYb3aKyYd/4EIoTHnJ4=;
        b=WxgQsjesFJKmhtrEJfDTd56qol1HckJpjDGRfnHBlPYgiACc9ZCN2egc0zw2D8iqgw
         l3p7J+QwNWGBeecuzJODWrHcZPoZy6nDLynTVo6UaEhAZFUdo82JJFhwdx814sjtLqpH
         1/mWhMTB7m23hbIvSLI8bEvttaB5DVAzf4zd40qA5/A2CP/JfHcCzM+q+RbDJRB+BFJZ
         MdsQ620QmahC3vtIU7zLFRMB/LO/W9sIBSf8HUlpaLSO8JGONYhblMhUh/sRdoadfMOL
         IjA7epnTGb74muCUveNPNT9ahyjjkk+R0JTJuz+peE4dmPSncDEuz39N+qajIyTy08jK
         gPEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311874; x=1796916674;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Kmvvf2QptJB06NTo5pXhpLcYYb3aKyYd/4EIoTHnJ4=;
        b=Z53IhHmFPa+sa30ggpu7aPQPL2qUDWIXLU72cAdlLPMYI9pNfB4+OsFopgzG+ttZZL
         3hjSc4FXhhKOCo1jmWBmbEHAks5LC5EAbGS5WAU7s85F0gN3yzKQZdttQ9zksLiSr+Po
         LhzkXvz7vJ+CGEdtBSrOfeXfMXV3pWMrEkzVX72rjHYlIFiBMvW4gVaSwb/NzsEzIojo
         dtqOD6LamFcNdR3YsA8gZS12DUPplvqAT8IgT706UlffpSgI8Pu7bu1TyknQlXHQvHpg
         +M8zEXIWMapHjUlL82OQ4GBtaP5euoWbxZltx44R0oTSscntPnwvwO9Ru/ZKNHdXB1GR
         7Qvw==
X-Forwarded-Encrypted: i=1; AL+hErHeXAem63qMxxev+ci1lIv2LIa1XLnBUcyMl0zbwGNuHnjzIZfY/Ovom/Y6UQLufbh4l16OAi3I78A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WtOHe57YM7VWGxPF1m/vHVcJI+l74Gu+wOgmTZbBe8lKH/IcW
	3HVR73louDDjsRb+WIHagNq2d5+A3wB658m2lGq3qRrqRI3XVRRkZ4WFnE5jZ2/kzes=
X-Gm-Gg: AZFdTZefNKm0HjFOi0/WnRcZM+GEIZ0ERK+kjtG2p1PY3GxBE4BmecAcju1aa6nci74
	ZDYcJSA6MksOI0eertbP0kq8VzRX5YxLPhObDWnzCBNIqpvJ7hX8d4nYGbbflz0CCjA+StcDlg5
	MYfEph7NA07I+euqyCNHXY5jlTjyERenGeXtDc6dSdcTVjz015Pqp5BwcuWPji2dUzJ3tUUuogX
	RgRMObWpLQ6+JK9QYmTlQUIiLTEQyt7ET6QGSahO2HD4ZI6hZdXo2X6Nq952WPpnVJrVAoqwu+X
	qEFoyFdmdSPQI8Axlurxu0vX7WTRKlTCZv1GClCJ7qTtBKrV+fo6B3D8QjmyFF3xzmsAFbHs4UG
	XLn1pA7Ic0aVWJP3gE/i8AT4A68tis78d7EBJF8A5QzT+O8X2S65yvu7h/Ivxac7X0rN3zjklaI
	EJ3tmkBKbdSyJNQGoPf3MFyuSM5uGx4RYPeD7a5KZcaoYI3H5pf5H6v8MCLbg4hqauYlDteSi31
	1r3xaxjO4+kA2D+O+wAOXutXZhUvvaG3T/QJ7OKm5Wg2mnhhy3oObEYFB+P1JwQjJpb/OGnfv/y
	grn119Aq0exdkInK4BQzwBaGSnimETT+M7O6tcD/zXPlcs/u
X-Received: by 2002:a05:600c:b85:b0:4a1:f720:74cd with SMTP id 5b1f17b1804b1-4bb8892ca5amr866236955e9.24.1796311874327;
        Thu, 03 Dec 2026 07:31:14 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00664e8sm81718435e9.12.2026.12.03.07.31.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:13 -0800 (PST)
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
Subject: Re: [PATCH RFC RFT v3 07/13] clk: meson: gxbb: Model the PLL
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
In-Reply-To: <20261201-meson_refactor_n-v3-7-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-7-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186464.3767986.16469582315273042322.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1268; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=iJ3lBBGABd6jTFFiK4t+j78iQqBVJBVdvmrPlO7U0Rc=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3Vacd5UTVOpLbaomz0its5hc3D9VZJ1P53bXbUmt6
 btvrBHqKGVhEONikBVTZKnhrhZ/J6n1ZdZ0ndswc1iZQIYwcHEKwEQE+Bj+l3/UWHo948GPixPO
 bNfI3TDh1IurX65t2Sn2oLtba/nP09cZGY4meRp3uZtcuf69mVXJpnN9ylzhtoaZHfMsTOzUV6w
 RYQYA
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
>  drivers/clk/meson/gxbb.c | 260 ++++++++++++++++++++++++++++-------------------
>  1 file changed, 158 insertions(+), 102 deletions(-)
>
> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
> index 2d5128c0bf9e..b7350788b73e 100644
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
> +		 * CLK_DIVIDER_ONE_BASED: the register value is the divisor
> +		 * itself, so a value of 3 gives a divisor of 3.
> +		 * The hardware design sets the division factor of this prescaler
> +		 * to 3 to produce a 2G output.
> +		 */

Again paraphrasing doc.

-- 
Jerome

