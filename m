Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256879;
	b=uBwf9IOZpxtHcG2iBc/Fi0R4Di6DDIkPiQ/z2jqRYi9zEeb50/VB+QNDuuooHJ7067MN
	 shs4Qxia+E1Vy/WUQqnUhT7fCJh/400zuKU8AyRXQxdhk7/f1C3+hVsMOSxLCo/vkHdUv
	 vYGTPHRTu4v2Bn0MsIWy2fl3H4F/a/GsqGB+rAR0Rko3lksARByZ8iX2AmJxUeRoq1KqZ
	 MAHnwIj3chx9gRqG4lK0lBRjpuXGSeCxZ80iw/qr5KdlXXrvgl5VzkljbVaQloRJPI+oB
	 6dDK6gjK00HI7r7Sq5VUZt9yvcowbWulYG+VnC+88BRW7X7gB3sWUHK6QYchGfre6+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WQPUrEVZWsh2tp0kr0jAQzST0U9Htl8oWHmSdK7tYfs=;
	b=svtxbMQDj5w35tUnW6J4fjoTSGIhiAlcIo7Pnn4Sul75m5BTUa8AJC69ANDVD2Z8vNd1
	 z6zufufsD4at0m3LuBUmXmgENesvXgoGLxN5rLg2tknKR8L8VPEwYcn5oqL3aoeMCXmnO
	 8OBiuCpijVww+yoAqu8b+eUb6ECqVSds0MvYEqyZrFF7+FgYuGC11qXhSl4Qa3mXN+n6H
	 TellrDdSis/xrksqUegM978VPopSCZWCGK1x3JIVsuGI6avnaHH1YWOoLIDetJ6uGMJhH
	 k0CJIWPmfyLV47iEMBxb3rF+R82dMt6qaPUFzbLDg9QTxDQnvBmkEmBttVTC6XxEphg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rOtdGjRM;
	arc=none smtp.remote-ip=74.125.227.199
Received: from mail-pi2-f7.google.com (mail-pi2-f7.google.com [74.125.227.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D5BD606A329
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 14:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D5BD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rOtdGjRM
Received: by mail-pi2-f7.google.com with SMTP id 41be03b00d2f7-ce1babedddaso432621a12.1
        for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 06:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797256878; x=1797861678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WQPUrEVZWsh2tp0kr0jAQzST0U9Htl8oWHmSdK7tYfs=;
        b=rOtdGjRMry/7+SkYIxegDHglhdW3K8Uj2HCIRVhLKSFIrkoDuRCN8XdHyw6Xo5lq4v
         Scg8RYr85jObVq3UacTJ4EDlpPNDfnpr4cAnWSAO/J763TU5lFrmGxJP6SJIhAeW5d3F
         OV2TiGG/oQ6aXA6AgqJMdQR+gkLgdIrZ2WVY9coi1fqeU92WUx1CT5MlK294CnKMIRLq
         8glu4SuC8aA6jQyIu4K9Rj6tkQlGF8z2Lc8VSPSQzPCzLlG9W/bTIsDzYiR8AY0P8jxH
         nOvfOwyBxUfuCDCV7yEwCDTC5Dc5ejDNSS7djukawIcL/OIiFGQGej2vUIZt+Iail4jP
         kkLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256878; x=1797861678;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WQPUrEVZWsh2tp0kr0jAQzST0U9Htl8oWHmSdK7tYfs=;
        b=EwLXgp7RqEkVeq7vUjyXjwihO0V5OCS7dE3UVwN/iUyUrpKvzMG8nzVFgKkCTkuIlh
         6CjWIYANu3EhA4wljDnp1mcCKg/BitH9cXJVoDAALmPW5M3EADMyKjlB2qbEcNPaDbRq
         Ayns792AV0/+EcLqLGL4mzgtToFay87rM9jNguCjaKaLhXgfnru6YE+8lVuueMOEu9n3
         DcBBeZjnP38rpxl+AwxaLHX5ZnuynYBJZ368o/YZZbpIVPYXiYbjQSQr6Vdg5il5IV1Y
         yU49layZ41X8aNG8pbOSGT5DKzie3uBuGtUy7vGf8PvxydfvwuANNoD+2KXez7OHF2Vg
         gj8g==
X-Forwarded-Encrypted: i=1; AL+hErElT94Zv16N5TOcyVFLF/qUHHhvN0PJH3sxHowMyxeitdxyaiZpcrgNTe9ozMCZd9NEsHpIFKgafdQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvaYq4GYGb4vvtQwVtWDicoKTWPFXem/bTaoxKtJukhYNehmtQ
	aHNMQGofdXrVnmTuOAwALsa0Ec9G4zHyK4tycnZ664ZSHZZ0FQUmL2+Z
X-Gm-Gg: AZFdTZfFsqFmc3W/Qu58JwFTX3ci3zKEq6Q/INKvEAqOqlmkILkPoWInReObhSiV7e6
	7EG8cOmETvlmxRfcWrAZFUa2mYftj2nKC54JG+KJQGm69VaujtIOFBsn8CbUQb/owoxSJ9ISOkD
	NoDP1MNaZCqKlpMWh9jlytaapbEUc2InMeGIt+oMAssDTBTw7jLdpzxvDc0YpsVyIvqI7MvCec8
	w+CN+2Dce6ggMJVsogeMlSdSddsBc1w7gTnBILnswF6DKPwCWyxpIW0aUYIPJ3LAE69ypU/NV57
	SmjqQJQ+tk0db837HGYj5KWX9G15wCDQ5FfwGOgo28q2yNXGpwBTvcBvmq5v/DJ3umdjFoRT8YA
	Mzxvhz3yhRx4lowK38FwX2Y6hIvtVejxXLjosJOos2aybWPxStridqxnYrKnUz1u9PTAhTM9bue
	zvcYqj9DnBMZ47nfiMMbkkgAYRXv2maftLGDMnpCzOoLcyGlz6vs2N48u7sCO+sf17uqBDHWbKo
	YfE8dHQT78A6cUMsnY9wp5Fot+pe2EGHfWDtyApzidweyOplcUZucghCvfBzL4o6GZrK3TPYoVc
	nv0ojEXxF0lV5sguz/CNeO3KJX9PrLtjJ+RSNDIcgUGApXSF0us=
X-Received: by 2002:a05:6a00:2e93:b0:8e1:3062:d2c2 with SMTP id d2e1a72fcca58-8e9e97178dbmr4532808b3a.27.1797256878237;
        Mon, 14 Dec 2026 06:01:18 -0800 (PST)
Received: from [0.0.0.0] ([129.126.71.118])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea451741d2sm3645516b3a.34.2026.12.14.06.01.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 06:01:17 -0800 (PST)
Message-ID: <d0ae66b8-582b-4bfa-9e92-ef25d5e04cf2@gmail.com>
Date: Mon, 14 Dec 2026 22:01:08 +0800
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC/RFT v2 02/18] clk: meson: pll: add support for
 fractional mode enable bit
To: Ronald Claveau <linux-kernel-dev@aliel.fr>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Jian Hu <jian.hu@amlogic.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-2-e23b60e8a3d8@aliel.fr>
From: Chuan Liu <chuan.liu686@gmail.com>
In-Reply-To: <20261212-aml_pll_clock-v2-2-e23b60e8a3d8@aliel.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Ronald,

On 12/13/2026 4:44 AM, Ronald Claveau wrote:
> Some Amlogic PLLs require an explicit enable bit to be set when the
> fractional divider is used.
> 
> Add a new `frac_mode` parameter to `struct meson_clk_pll_data` and
> update `meson_clk_pll_set_rate()` to set or clear it depending on
> whether the calculated `frac` value is non-zero.
> 
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>   drivers/clk/meson/clk-pll.c | 3 +++
>   drivers/clk/meson/clk-pll.h | 1 +
>   2 files changed, 4 insertions(+)
> 
> diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
> index c7ef84c8a23f..2caca36f7105 100644
> --- a/drivers/clk/meson/clk-pll.c
> +++ b/drivers/clk/meson/clk-pll.c
> @@ -490,6 +490,9 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
>   	if (MESON_PARM_APPLICABLE(&pll->frac)) {
>   		frac = __pll_params_with_frac(rate, parent_rate, m, pll);
>   		meson_parm_write(clk->map, &pll->frac, frac);
> +
> +		if (MESON_PARM_APPLICABLE(&pll->frac_mode))
> +			meson_parm_write(clk->map, &pll->frac_mode, !!frac);

For additional context:
   1. On older Amlogic SoCs, DCO-based PLLs supporting fractional 
division or Spread Spectrum (SS) typically have an explicit control bit 
to enable the fractional functionality. Newer SoCs have generally moved 
to VCO-based PLL designs, which do not have this control bit.
   2. The frac_mode bit enables the fractional functionality, which is 
needed in two scenarios:
     - To achieve finer PLL output frequency resolution.
     - To enable Spread Spectrum for EMI reduction, where the fractional 
value is dynamically modulated.

Since our PLL ops do not currently implement set_spread_spectrum() [0], 
setting frac_mode based on whether frac is non-zero is sufficient for 
the current implementation.

However, once SS support is added, this logic will need to be extended 
to account for the SS enable state as well. The condition would be 
conceptually similar to:

if (MESON_PARM_APPLICABLE(&pll->frac_mode) &&
     (frac || (MESON_PARM_APPLICABLE(&pll->ss_en) &&
               meson_parm_read(clk->map, &pll->ss_en))))
         meson_parm_write(clk->map, &pll->frac_mode, 1);

In other words, frac_mode must remain enabled when either fractional 
division is in use or SS is enabled.

[1] 
https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/clk-provider.h#L293

>   	}
>   
>   	/* If the pll is stopped, bail out now */
> diff --git a/drivers/clk/meson/clk-pll.h b/drivers/clk/meson/clk-pll.h
> index 1100bd795056..c8ca0a037413 100644
> --- a/drivers/clk/meson/clk-pll.h
> +++ b/drivers/clk/meson/clk-pll.h
> @@ -24,6 +24,7 @@ struct meson_clk_pll_data {
>   	struct parm en;
>   	struct parm m;
>   	struct parm frac;
> +	struct parm frac_mode;
>   	struct parm l;
>   	struct parm rst;
>   	struct parm current_en;
> 

-- 
Best regards,
Chuan

