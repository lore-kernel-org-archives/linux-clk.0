Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125073;
	b=enrHyKDSJNB1Z2jB3vf8rnTRNL4fkY7jNsPQlZY1h4YOVb4W6sr+dKvEXpVzKeZ3B3GT
	 qCOUeNbZoeEBWSGyCiokYZD9Vlk9UIjbciHQ3e3+YsKRrxAuqiqGbq+7U4twWwYDcelD0
	 uyzMZBhjgpACvF9a9ndLAtYmzYadVWyw+QS6OpP/mGHN1j1XIfQpp+blUrBU9UBS8nFo3
	 ngQav3Trb663IrEGzkyDK3clDdkeK1MaLSGtN5Ca9U3vCU6KejQSHXEbsxAt4tx2MvvFc
	 nb155H7W82APmz+dXDbWYOFkDeIoXV/ergJGL2Y/WAx8gwjySJ/vyZyZ/pg2WDvEJhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RSYYuOwe6Enc5BYp3/5OpcCbyeRnTCovQpbl8+0hZlA=;
	b=tQSzXQmn14eLdL/ypHLFD81sIt4Hs+xbwdHIa2tCG1CWcG95eTaTYj5hZscSHQwmMeFt
	 VHdgD7clLLiR60bRIt5cnSqWtdVnFXX7rnRMT2/JG/LGsWalAf8tuVwyc4NcdVS7Nehc4
	 V9cpfuw8m7ycwW1jHC2kW8QF/dMtCnE1QqnFU5lLIzKPdI4it3rMHYg/XVKuysNKBFbpg
	 fJ096/Y1o8tt8jSnIMyKBCqn7+Wypc7bi8Gq3ISyNqyZrpFDDmN0EMp7CejUmK2tsnfH6
	 AC+yIyaO2/lXnxohZtYiN6q3yg121bt8MCMwXd/9QRPH9ineuwU/wR/g+hwUsclwl0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=baqqsZxM;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907FC606A31A
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 11:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 907FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=baqqsZxM
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so760692f8f.1
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 03:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796125070; x=1796729870; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RSYYuOwe6Enc5BYp3/5OpcCbyeRnTCovQpbl8+0hZlA=;
        b=baqqsZxMuHPtvHzTLAZ3PlMD5gKTqLC1bispYoadlNYdw/h0OiABKjOOr0h5BE9hFK
         cVQ2TbgcpDjLtVhc004uitpoagZDYdNgZ1ubAD0EOZ31wuBmCwlmk5sQjbhnriG8b+XM
         EapmuHO0fZZFBX5Adjas9f0DWXb/VMoYxrvcK0yR+TkKz4mFSnC5aznmkyyA9NTvk+xh
         Of+cdCEgDUAhpXtykgY9LO3qitVOAM2LfvuwqnCBAHiqbKWWcsQ65D9Vkc+YSD7DoWpM
         DABtGinHh4/ccxfBcVbGp18GpkxQpKDk5chct6jzJrlstXqTQLv9CGoKy1293lujEEZf
         A21g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125070; x=1796729870;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RSYYuOwe6Enc5BYp3/5OpcCbyeRnTCovQpbl8+0hZlA=;
        b=vs9i8/gINTNGyMjUWfnVAqVifU0SuUr4/v29whE0rzPNfgzny9kjqjnSKVQ8VLn8bl
         l2zE+mADbk04W03fPgTqx4MQYPVcDeJyqdZHUk7hImoUYsb/hw37TxPNq3jmP8h+9gP8
         iMeWNStlwoqirXSH0B46sThyWEj+VHs2cnxnvMXog2SnCBr2UL0l3Uggx2V4c4vMlafu
         o/h2SnTM/GvskG4vs1Gng/pn+xK/PNWq9Hl0xKrCg8Qb4CMG8Dpo26iBUNMIJ7i5UBXs
         vlNSz6nanX46HhnlDFiz1LNHeXXGO6ETWgMIp+hnyzlbWZo/hFEfEUfpttF4PLIUKtPX
         rgEw==
X-Forwarded-Encrypted: i=1; AL+hErEWC4/lw7RFaE+2z7hBeu5qGXiQb3h+GEu9QAQfuyiWXCE+UmQRKR1BEgq5nKnTV8eMkYADjnVqI8g=@vger.kernel.org
X-Gm-Message-State: APuU4Z98Aoj9mEYkuxv1afb/x921BM0HNg6UCS4BavI+sXqIv1OZaQvU
	EkELmv1apqbWdI/IHkZtMe8C0i/KpWvLbF0L3DCILy4FmiI9+0xbMuldS+A8yYPE9U8=
X-Gm-Gg: AZFdTZfEAwB0pXVHztViyYxhtwiJsnjy5Lnk/IIEjyS5/42J6Cuem0MngES3XnPCy8o
	F5z06jDA8NmdFzmBqxdySYRiROeIj5nahRRF5BZsz+QMRaDaklZjVYIDv8gdLB3MwyUD9ezW3bY
	8hmBJZ0xXQIrqXRIqo5rsR3lO6rhLUKYUiRObYJIDzgmP93b6NEtXGDooP+2XbnV/QvJi5PSEFs
	y2h75PpkaHynMtDGubhltUlzQwvKnEZMPd9WDlnEUsSWO9R1FbwCvi3I2/srjdA9L2r0wktY2ci
	jWa7eVNo7ByrWmYScmlG8edCei5yDvEZUQgiI14Sb/DJdJwpbJNjU0mwNSU8LPG8QNiOX+55sj1
	O9Gol7yrOn8X9OsthZiZ82WFpY36pVGVj27GaBp9jKvDnLI0jlZM8LrsJsr/M5UtnH1YCxk54SD
	MuIw2H5zBU/4QS0+PF7aFGfiOy8QMbXI+M0gC7jhWX6/HATefCpcXz6lhYOev8156VnXK+kamH6
	zRVImXX47wI2wrd5dw7rUfVAMW97vNrLoJoiDMMS9cqV3NqNB5ksiytmUunQZDCWn+7alzDd5tK
	DvqFeLJVHftGFyWbxyvVNE7V8iTOJXSZaoGrX6960YMM+Plzx9t6ZVf3CzzmELUpr5EC4vd/JTQ
	yU6o31qfInjc=
X-Received: by 2002:a05:6000:61d:b0:4bf:6241:aac2 with SMTP id ffacd0b85a97d-4bf6241ad61mr29725325f8f.33.1796125069825;
        Tue, 01 Dec 2026 03:37:49 -0800 (PST)
Received: from macbook (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm72427405f8f.16.2026.12.01.03.37.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:37:49 -0800 (PST)
Date: Tue, 1 Dec 2026 12:37:44 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: jian.hu@amlogic.com
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-clk@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH RFC RFT v3 11/13] clk: meson: s7: Model the PLL
 pre-divider as a divider clock
Message-ID: <aw6wbLqTpp1mrPf0@macbook>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-11-f85a4460fd80@amlogic.com>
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
In-Reply-To: <20261201-meson_refactor_n-v3-11-f85a4460fd80@amlogic.com>

On Tue, Dec 01, 2026 at 16:56:24 +0100, Jian Hu via B4 Relay wrote:
> From: Jian Hu <jian.hu@amlogic.com>
> 
> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.
> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  drivers/clk/meson/s7-pll.c | 33 ++++++++++++++++++++++++++-------
>  1 file changed, 26 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/clk/meson/s7-pll.c b/drivers/clk/meson/s7-pll.c
> index 5b115c3ff35e..0387c25082ac 100644
> --- a/drivers/clk/meson/s7-pll.c
> +++ b/drivers/clk/meson/s7-pll.c
> @@ -38,6 +38,29 @@
>  #define HDMIPLL_CTRL3			0x1cc
>  #define HDMIPLL_STS			0x1dc
>  
> +static struct clk_regmap s7_fixed_pll_prediv = {
> +	.data = &(struct clk_regmap_div_data) {
> +		.offset = FIXPLL_CTRL0,
> +		.shift	= 11,
> +		.width	= 5,
> +		/*
> +		 * CLK_DIVIDER_ONE_BASED: the register value is the divisor
> +		 * itself, so a value of 1 gives a divisor of 1 and the PLL
> +		 * input is not divided. The hardware keeps this pre-divider
> +		 * at 1, which minimizes the PLL jitter.
> +		 */

Nit: the firmware runs the fixed PLL with N=3 (FIXPLL_CTRL0 =
0x92091bf4), so fixed_pll_prediv is 8 MHz here. The clock is read-only,
so I'd just drop that sentence. With that:

Tested-by: Carlo Caione <ccaione@baylibre.com> # S7 BH201

Thanks!

--
Carlo Caione
