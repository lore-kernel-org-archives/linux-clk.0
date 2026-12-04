Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411838;
	b=FquDGGc+WvWJisMyGX6Pk0vGQ23ZAzmQWI1yMwXF0W52Qj0xSJ1yEkA/I0LSk0tyYzL+
	 kXfpSN/fRHXVxlpKKm6pOy0rO5z2Lz5ZJulh4Vsxb+I34YIRcyGQXHOpKZxgL+tTBkMmB
	 H0J1EqW/gn7221J179ouRyy0lXEroHpnajFLDZYj8LtijJVyyoOyUu14gNCHeFo6SBzVD
	 ozBQ/m1sjav/TdB+ex7l2w3w1gJlyrss/wA8sSXFe173O8vHCHE2wnSFDW8Iyz4pPB+yK
	 VPVJCovsMVBQzrLaYCWUSzgXrOaDu3sqTdZcP7JihaFyNIR1ZzXvETHzE/F9ji2RmGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=AldPDQfblQd4VsoJTYFMr/jjf/yS1xd+pL5zt7re9ao=;
	b=qNTjimeD65Uy2Io34GBW5VFACe9TegkxmamoL7w6/8FinCc4y69YkfELznc8VhSST/0e
	 n6HRe2G8jYzzl7Byo/Qk4nSG9/a2qLAUkoo0QkJaRcYuAsDjMUWRbbeV8lGOiVSM7PlwH
	 Y6QdcG+LMmUCf/PNThuicfgPcT1l6EtsGAgyPDEncaWauqTs5aPgrClmI80Wcnn6Exkih
	 HGPPwbS94t3nEOwgTiZSl0DWcnjZSbqsfBuPSw1M1Cgz5M7Ai9faYPxJTqHsFGyD+8aNd
	 QMSK0TYXttgYbjaV3BjftT6Vh8jnZIubFspanh6fmrL4UgG9vbjJPEKJYJOmUe8CqXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eMQjYBwX;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE11606A32D
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 19:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAE11606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eMQjYBwX
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4e778acdbc6so1574456b6e.3
        for <linux-clk@vger.kernel.org>; Fri, 04 Dec 2026 11:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796411836; x=1797016636; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AldPDQfblQd4VsoJTYFMr/jjf/yS1xd+pL5zt7re9ao=;
        b=eMQjYBwXyBFNQJsiS5NuFW1OJZL7pCjZdd8PdsvViiSbfkWAPNatJkK7NVkp7/kGVN
         XMGHYzRcv0eWIR7iRndUNLCuB2kS0TjMAhxRbwKWhX9M9kxAaOZNvKqYE33bvIXyJ8QY
         zZNk3hcZd6qsQeUG/p3P+ufF7DJ+C2wuP9kd6y9SahPcJpdz7wCsa4XVswrYmdDVWk4c
         f3P4pR6u8syoDDP8mbjgCabCcLs/K9EqAJBSUCkPmDIvxqSxFdbze0vgRGWtPpG0SFXu
         8pcGGK1zIo04JPBiukJ1kGCwSRSsUDPvocPNSIQPN+Aw/koHT5GJ4o6VwYMGOix3LA3K
         mnHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411836; x=1797016636;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AldPDQfblQd4VsoJTYFMr/jjf/yS1xd+pL5zt7re9ao=;
        b=juDYhndLrzNyyedOoLaGFLvq0djc4L7MePC+w+4XlIktBpS5kydvW4D3+cPRn8Kj/P
         HHCSTF0PH4ZQSZb0t829QJ4hp6mK1evi6irpFPzvkex8xhwfUVQVKcO7KhBEqE6ps4so
         hzz0oJIJCwddqT4HDNgwCWsRwoVqaXup59T/I3JJgiw71pymr9kYu+zuuASxn7af1tWp
         iVD3tkeaavdlDsQtW6MtgBqjE8Qb/jWrpQUPonGjjQl/JZxsbx1i74XgCB9xvVwvkDTV
         Ji1b1dq+BHURQPa720mpYhv2obqA9CEiV6rtQ3Ggg4OUtwBZuVV4yi4DJkfLO1zvHfkP
         mHKw==
X-Forwarded-Encrypted: i=1; AL+hErGDJVHdD6E5GXwMvYadC6tbqY3zyH2SNRcaspHxo/EZmLlHOtGks7Gopjph8hNn9JjoZ3kfz+acha4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ruAyNcxJIOLtfbxugdLlTsFTbrZBa5Cp+8s5TXhLavlEhqsWR
	3w8h1WTTDjbYM0KG6Ah1VN8J+FHDyX/YDQCj+4Yptlvcbyw/6/b0y5IgmsdaLQgMWwZhAmtRdr7
	VLSeuTL64zfB3E/3cz0mJ9uFiuQ==
X-Received: from jabdy34.prod.google.com ([2002:a05:6638:1d62:b0:61c:b9e6:7e1d])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1c85:b0:71b:8a74:fc20 with SMTP id 006d021491bc7-71bf2063655mr2902120eaf.39.1796411836320;
 Fri, 04 Dec 2026 11:17:16 -0800 (PST)
Date: Fri, 4 Dec 2026 11:17:15 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-1-2b0e4e8d9ea6@cressey.dev>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-1-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMRndsHnLlBs-le@google.com>
Subject: Re: [PATCH 01/11] clk: anlogic: Assign .num before accessing .hws
From: Justin Stitt <justinstitt@google.com>
To: Ben Cressey <ben@cressey.dev>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, Manivannan Sadhasivam <mani@kernel.org>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, Michal Simek <michal.simek@amd.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, 
	Samuel Holland <samuel.holland@sifive.com>, Emil Renner Berthing <kernel@esmil.dk>, 
	Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, 
	Kees Cook <kees@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
	linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, 
	Changhuang Liang <changhuang.liang@starfivetech.com>
Content-Type: text/plain; charset="us-ascii"

Hi,

On Thu, Dec 03, 2026 at 04:15:39PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but dr1_cru_clk_register()
> fills it before it sets num. With Clang 20 and 21, devm_kzalloc_flex()
> leaves num at zero. CONFIG_UBSAN_BOUNDS then reports the accesses and
> CONFIG_UBSAN_TRAP makes the first one trap during probe.
> 
> Set num right after the allocation.
> 
> Found by an LLM-assisted check of __counted_by users.
> 
> Fixes: c4e2f5e69ba4 ("clk: anlogic: add cru support for Anlogic DR1V90 SoC")
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/anlogic/cru_dr1.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/clk/anlogic/cru_dr1.c b/drivers/clk/anlogic/cru_dr1.c
> index 478a52d5fa36c..b4ab385455e8b 100644
> --- a/drivers/clk/anlogic/cru_dr1.c
> +++ b/drivers/clk/anlogic/cru_dr1.c
> @@ -187,6 +187,8 @@ int dr1_cru_clk_register(struct device *dev, void __iomem *base,
>  	if (!priv)
>  		return -ENOMEM;
>  
> +	priv->num = nr_clks;
> +
>  	for (i = 0; i < nr_clks; i++) {
>  		const struct cru_clk *clk = &clks[i];
>  
> @@ -200,8 +202,6 @@ int dr1_cru_clk_register(struct device *dev, void __iomem *base,
>  		priv->hws[i] = clk->hw;
>  	}
>  
> -	priv->num = nr_clks;
> -
>  	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, priv);
>  	if (ret)
>  		dev_err(dev, "failed to add clock hardware provider\n");
> 
> -- 
> 2.56.0
> 


Reviewed-by: Justin Stitt <justinstitt@google.com>

Justin
