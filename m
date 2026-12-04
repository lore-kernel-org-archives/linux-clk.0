Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796403469;
	b=b0ybmtd1hfMtfPEnZ2y8efVQmnFcrkZiqTeBGPfLJVUz7GTVY6oOxyPaDJHIqsfYtE0s
	 4Mju9w4cwnQAp5+mGJWsYBwTACCVU4z3nonGqlEgMsaF8ehgB8NZW989AtGNxuQUM3+3T
	 Nf7wmLfLA8AsbcibOjfGiZceO3zGfndtieXhzD3YkdIDbWDRQCJDqmaPUkxk7zKbt5TjL
	 WAWOvhdAc/6acwrSgWkx50gg1OvYoVVa6tT1UZ8IgBhSqIeSaRhP9EDIYZxkTCZwkM65s
	 qziMm7UnIoNTRSd6TENX3uHD1koj2iDgZ6zWV+5Pmccgm3e3eCL39t+0oeGh546nYnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JMA81eOm/tv/fxVcTlzMTuaOrUq9195NY1Wy/oS/a3Y=;
	b=dktUsHFsQceoOLhhb/LdhY+tKqisQmmb+cbnXXGCCGOEfBlTBluLTXkmMoUC8fXzzOJG
	 e3A9dhcxHrJ1xF8bwLt0HO15gUMd6EbK5sG9OdwZwjuBWwC+9IHI9LGHiTwTXKRmleB5g
	 LcPDLrLtsac0FHtRgxtakQbhaO8EJSvd1YHAY+XgWCEujleAvnTU4UpLyhGo21U+3g6ZD
	 9iH6o09Wqpka5RteUocnaj+FqQUV3dFqHeJ5TZn8Bp3ZFiiP2VCMISYEMOia2ajU7Po13
	 bXu785uarYKWhO6b/oV7cKTYYSlvmcN/Ck1g7eb0pe2IwsbOy2XPE8iArxS6G4/9amA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KIiBRZaQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A003606A322
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 16:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A003606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KIiBRZaQ
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so1353875a12.0
        for <linux-clk@vger.kernel.org>; Fri, 04 Dec 2026 08:57:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796403468; cv=none;
        d=google.com; s=arc-20260327;
        b=Ih6RqwQeYe2vjkUlj3FKLQ/cEp+rZRi5gmb/GTVvXq/liYl6B64M5X60TBlN//i8U/
         /VLoW9e1MsgYu9PjLHtQVfNRZjoeIS5+6XqQlf7Qz0uYT2SQS2Xp6Go/U+GgnISI5pij
         iLqpTnYuxlweLfsTS4926sK2bPr8e2E8jWeLmNxg3bFpVB4JwetJeGU2bDBQOyOOcXA2
         npIoNm7M3DkTAPc0vCvWUolxUdWf2GbDAcOwTMLVqJF2v1J095epSiv65oWXSqAmMqMs
         GtHDL983ruy77yDDpv2F4s7FozCFSgxpssWJQRShDc3hMsKiw4FfSIkonQFXOHt0lbZO
         FepQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JMA81eOm/tv/fxVcTlzMTuaOrUq9195NY1Wy/oS/a3Y=;
        fh=ZKFzcU5EVKVOOoI0Re+xj24ggtvcDYjeNKxLXC+dEMk=;
        b=b6ZszYmUXjnBSFrMq1kmhnTRfQuW1JXsaleWnCUKfXk2n/Zdk3G9On+wzlAtSWcT/n
         e0bT3s0axnMQmz24d93vrtWA+FnHTz8390D1vwhG4WGz4zCvDDxE1StngcQNiwmIJbnt
         rUMyowpJS0eJtUFx5OxpUB7/9bIpzTOtNOP/XkzIjmvRdRiuWR72GgEBRAt8qGx63Smp
         AVWZoGRxd4qTPeUUjtqrohpuwzxrlI3ALeq63vxRPnPCOwf7eMvQwlGLW77Y7amror0v
         rJmpa2BYRBnJ/quYarEkWVgIVhB7ItpLwv6njno2H8LWETd+VQdC2UDhm65HJBee+IAq
         E/xg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796403468; x=1797008268; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JMA81eOm/tv/fxVcTlzMTuaOrUq9195NY1Wy/oS/a3Y=;
        b=KIiBRZaQt4eZGePKlVp44boueWywb+mDropokSKLCzJuVCXw9/MT8xTnd4/b2NnbHh
         DD941k5kIDmELm09n2qkZqFk8Rvvxulp8m8tqh3AlI9jcmGWeI/dM0CNMrtjjjuESJKZ
         aHfCth7TH7pqgY9RLUkgms3bazk6WnnxkoP/neRHMvTpalwRM5KYmYEbJSTA+W3ir5eR
         1d9iatiQ2pfIyHa9i9Idmefv+YLCGedKW1JmGtJJ1nOJemD4wbtVJ89VyONSBiogSsjQ
         Q3NjX0DbpYtG3JrE91B0PgG9m56XhC3ei6UntGhqqVO3XwSJ01SWsuCUtrRUMX83+bIC
         6/fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403468; x=1797008268;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JMA81eOm/tv/fxVcTlzMTuaOrUq9195NY1Wy/oS/a3Y=;
        b=SnHa5J3wfYHeICM9FltWMlYxbd+HynQYPcks+X5b9cO2EDCfftTjxtNjLXNpDOd6ra
         +KQ/i7No/+35lfvNHgcycRnxUhWy7YwoO79iMA6MS/y4R4sEaJaxsUmtlpsT3jmCuDB7
         zRgq3Q157s25QY7R+xZPf55tPqCePXL4bH9bRaAEjjYW/AgKEvfuoYO9OhtVDHgJSu0W
         pQYmKEKyZ7yZPwAyaq/WKav0AQFe4ZsvCE27uWZLKjkM7yCZpGzVq/7brA7KMbZH58ha
         XlPILG9YGz+5o5zbMGSEqp7t3SA39CXGNDQzmiza8CRebABmpf9RX0NjdXrIDhrKjopx
         Ngaw==
X-Forwarded-Encrypted: i=1; AL+hErFxAedVkCX2snZe9tF0Z8iEk4OJ8s57ODvmTYfAlAGlku9PLLd1YApg2euqQny6TxMur2Tel5CnF7Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EsnykUKW7yQbQemgqMJ7Z1YKG4BaSMZVydNEm+8CRUTly9/+U
	41ME6H+l+m8+SoVGWfURX7PnNS8KpUw//v1j0ByaT0bnWFIZ5dOzHXkylyYktF+RGzYdi+lecYX
	t8EDLkEtjcVSkhsQfFGeiLpaGLuvfKNGgDwriDbmndg==
X-Gm-Gg: AZFdTZd4x5G6wutTg38jI+8mIwUePlYxZyK4UdMSP/GtJGJOZ4p56korfm0U6RXiAin
	FNC5N1cjxVOh/UHg09aTNn6o9vdzJVlXppiLYPuHakaaI5/Vai9Y89ukTijtQBZWuypZFFBlvwt
	8e+zeIXM5d3pkV4521iSiTAvlALJzNz9jUp5SAUQG+v4pKYQxQOwkyeAb01yNvvqPhCujXPrInj
	huGReV9B7Tf90QMHQs0lIYQToZEI6/i2XMoBg5IM8OCxVZoAS3VxjVgosEJrdKpcVejF/5jvHJ7
	bvMxB9vAgU2x2kPMNIMc0T/XezQyh5eSGGXEkGRXAq51yvnyxOC2Mzvx4F/RfPt1Y2CP9/cs7Pr
	ww7QeH3NP0QorWF5bs0i9fAu/kVx4lkXzJ6dy+0r3ndKcAZP5imVMTm6MKuvRabXtg9qN03Y=
X-Received: by 2002:a05:6402:2812:b0:6b8:ac39:bb96 with SMTP id
 4fb4d7f45d1cf-6bcc1d0a4a0mr1582552a12.12.1796403467752; Fri, 04 Dec 2026
 08:57:47 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CGME20261203145325epcas5p4cbe000c2566285b42739adc780ed2812@epcas5p4.samsung.com>
 <20261203151046.1562399-1-raghav.s@samsung.com> <20261203151046.1562399-6-raghav.s@samsung.com>
In-Reply-To: <20261203151046.1562399-6-raghav.s@samsung.com>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Fri, 4 Dec 2026 16:57:35 +0000
X-Gm-Features: Aa3M54oJY03NLXWzx-bdqV2Q3ofAKMmSYu32UgxEFcQg7yMsIVVd1p4bWSH_Tw0
Message-ID: <CADrjBPp6TUzQ1UvqJsSqDb5ac7dvaNgHK=PUEDVodqeOeWhUJg@mail.gmail.com>
Subject: Re: [PATCH v4 05/14] clk: samsung: clk-pll: Add support for pll_4313
To: Raghav Sharma <raghav.s@samsung.com>
Cc: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com, 
	alim.akhtar@samsung.com, sboyd@kernel.org, bmasney+clk@redhat.com, 
	jbrunet+clk@baylibre.com, robh@kernel.org, conor+dt@kernel.org, 
	linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com, 
	pokala.reddy@samsung.com
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 15:10, Raghav Sharma <raghav.s@samsung.com> wrote:
>
> From: Alim Akhtar <alim.akhtar@samsung.com>
>
> PLLs 4313 are found in the Exynos8855 SoC and it is similar
> to pll_531x except for PLL_CON8 offset, so re-using code for
> pll_4313.
>
> Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
> Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/clk/samsung/clk-pll.c | 11 ++++++++++-
>  drivers/clk/samsung/clk-pll.h |  1 +
>  2 files changed, 11 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/clk/samsung/clk-pll.c b/drivers/clk/samsung/clk-pll.c
> index 3d837bd74355..7b0756127306 100644
> --- a/drivers/clk/samsung/clk-pll.c
> +++ b/drivers/clk/samsung/clk-pll.c
> @@ -1306,7 +1306,15 @@ static unsigned long samsung_pll531x_recalc_rate(struct clk_hw *hw,
>         u64 mdiv, fout = parent_rate;
>
>         pll_con0 = readl_relaxed(pll->con_reg);
> -       pll_con8 = readl_relaxed(pll->con_reg + 20);
> +       if (pll->type == pll_4313) {
> +               /* Offset for PLL_CON8 which hold FDIV different for PLL_4313
> +                * which is PLL_LOCKTIME_OFFSET - 0x4
> +                */
> +               pll_con8 = readl_relaxed(pll->lock_reg - 4);
> +       } else {
> +               pll_con8 = readl_relaxed(pll->con_reg + 20);
> +       }
> +
>         mdiv = (pll_con0 >> PLL531X_MDIV_SHIFT) & PLL531X_MDIV_MASK;
>         pdiv = (pll_con0 >> PLL531X_PDIV_SHIFT) & PLL531X_PDIV_MASK;
>         sdiv = (pll_con0 >> PLL531X_SDIV_SHIFT) & PLL531X_SDIV_MASK;
> @@ -1729,6 +1737,7 @@ static void __init _samsung_clk_register_pll(struct samsung_clk_provider *ctx,
>         case pll_309:
>         case pll_531x:
>         case pll_4311:
> +       case pll_4313:
>                 init.ops = &samsung_pll531x_clk_ops;
>                 break;
>         case pll_1031x:
> diff --git a/drivers/clk/samsung/clk-pll.h b/drivers/clk/samsung/clk-pll.h
> index 2457cf47c109..4825e1f5b9db 100644
> --- a/drivers/clk/samsung/clk-pll.h
> +++ b/drivers/clk/samsung/clk-pll.h
> @@ -49,6 +49,7 @@ enum samsung_pll_type {
>         pll_0718x,
>         pll_0732x,
>         pll_4311,
> +       pll_4313,
>         pll_1017x,
>         pll_1031x,
>         pll_a9fracm,
> --
> 2.34.1
>
