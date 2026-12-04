Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413095;
	b=RLwSgiSTbsmkvgBC7uFGWr9sqYxPVjETmDP92KvFi5JhY/wwbd1WYsern1PksfXhpmRV
	 A9QlxnFnJoyVDAL3x8cHClhtYtyQm1zb6EtlYMhS+/wz2y/oeEPj+UAaG7L3bq79/yjlU
	 gdUcy6I45CEJ3BNX/SuMK4cVLkSTFJmXAA/VkYLGH3JDaVgF+ThMwdv0/qMURcgOI05aC
	 p+YQL6K4TXdVp+FLbhqZRWnczBhQElOo1EU23XZvFxLGD2LZZ17jLjpI+x2eq4616JUSA
	 WoCwJkyKXpdGXyGU0MRzN+pIZGGQ/F9YRNOit/WkFb5AtcMTWbMjcQ0YXLG3S0Jy2Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=OOX0KKXnEd5i6gOeEnOeIrpGhn1IrMdmC2gcu8tKbcE=;
	b=zOWxZkgSNS+q+cGG0N2eq1IaWrRJgZVjrLmJen2Q7O4tZNrFlWKTSHZGEQ0zZrmvhEXQ
	 GpyvifFcVgjujVdTVG7rPEzZlUSBzaV01QCZl29LDUpI2NXGVKdbA5lcn3zYNvFcfq3jm
	 Qae0GyKDc4ohL7O/CCgVgmGWf7enHI6HtVt8HOpSNdW+7Rxzd1mddgQaxLpPvD6NMaDRn
	 h56HAQ2XWhj9kCZOkXNnvHGgwBGUuq0wU02GPszLJDIsUUq4zfw57kd3RubTmTcB5zFEV
	 TK8/I4xFlFdq+SXtE4J9k1vnuwCHjF3VHxOz+bPmvWfLgILyN1cQjUWetF+A+FhDxZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NOJpOOdz;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D9B6606A333
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 19:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D9B6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NOJpOOdz
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-451d80641efso1284297fac.2
        for <linux-clk@vger.kernel.org>; Fri, 04 Dec 2026 11:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796413094; x=1797017894; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OOX0KKXnEd5i6gOeEnOeIrpGhn1IrMdmC2gcu8tKbcE=;
        b=NOJpOOdzhVNi4N1WCdul8NU+Ysif96RcsWX3QUahfULI4gX9L81CVx/xGXuU4pZeld
         2JEzRdqpqcQAXqTWw1u4ImmKibXEkImWqtnaj2VJJpAMNk6ThWzMxtfb0pYEDU+mQ8O+
         5SXrq7xkAarXz9R0AC3G+K1iJR5oOdJ2InY7WEMw7oKd4iW5beQzsMJ5nOiCI4qdZNRW
         ZdaXaQPBTrcsx6+LZbzbS2KMqKh1SRIEFqrpJlccQbh67F0xmOY8rtIcu2nxImHetf5V
         VRvv+kwu9U+irRWPciFG063sLaAAbeenm5Z77wYqPN0mDTPR+JhabXSNeiOBSn1np5/8
         dRKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413094; x=1797017894;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOX0KKXnEd5i6gOeEnOeIrpGhn1IrMdmC2gcu8tKbcE=;
        b=T6uGAoOMnOsWSKAUSafQD8V/2y6zvOxvzXHj50RniK7NDqY2Ertv+lTH45dFYOLiNP
         zEscQ+rwZf0ajgsLkJK4r3DVSKc2tvildEg7RkBKX+Ms7BtbHfLIRSOXoM0mF7jSsGpI
         jp5Lt0sUdJsp8/s5K6zDNh91bapaweiBxkmawM+ihMaH17tFOQH5EfdswuhQAlh8YNyO
         kBGoNTuofvjwIFdxazxlalRSy+83whJqb3EtvbzY7C0eMPkxPbv6dX6zTGECcsP47st2
         p1YDwOHB1ZFdZgmEAmRdGwwqJzbo87HPqJqb3xh8BEUo7yKBiPwRu4qRHeC3X0sL+/eX
         PDtw==
X-Forwarded-Encrypted: i=1; AL+hErELO0TYV/wawg03UP7EwvVRugK6zPnIUe5mPOZ8/oosSDlxCPyvPsKfQD8PLnKRmt7ZNyggwoV2g8A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/ACZHsX9QJgJAdWCFEZUawNFC17Z7m6HSPU09feQ3B8t0M7sR
	1CNCVvKQOSY7ruQAB+vuytKOPi8p+saL3I04SmAsgyrm2tFTpsctu475E1X+eikL7SotTJ37HpF
	VvGm/lUxdvec6wcVdQ2rxz5jWZg==
X-Received: from iojj9.prod.google.com ([2002:a05:6602:8209:b0:9ea:3f2b:3781])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c74b:b0:71a:ee17:febc with SMTP id 006d021491bc7-71bf20a00b1mr2060632eaf.76.1796413093818;
 Fri, 04 Dec 2026 11:38:13 -0800 (PST)
Date: Fri, 4 Dec 2026 11:38:13 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-9-2b0e4e8d9ea6@cressey.dev>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-9-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMWnAbOaOtzf1YE@google.com>
Subject: Re: [PATCH 09/11] clk: bm1880: Size .hws by the highest clock id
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
	Changhuang Liang <changhuang.liang@starfivetech.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

Hi,

On Thu, Dec 03, 2026 at 04:15:47PM -0800, Ben Cressey wrote:
> bm1880_clk_probe() sizes hws[] by the sum of the five clock tables, but
> the array is indexed by clock id. The sum is 68 while the ids in the
> tables run from 1 to 68. BM1880_CLK_AXI6 is stored one element past the
> end of hws[], which CONFIG_UBSAN_BOUNDS can report, and
> of_clk_hw_onecell_get() rejects its index.
> 
> Size hws[] by the highest clock id plus one. Keep that count in the
> driver rather than use BM1880_NR_CLKS from the binding header, as in
> commit 26ec588063d9 ("clk: nuvoton: ma35d1: Keep the clock count in the
> driver").
> 
> Found by an LLM-assisted review of __counted_by users.
> 
> Fixes: 1ab4601da55b ("clk: Add common clock driver for BM1880 SoC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/clk-bm1880.c | 8 +++-----
>  1 file changed, 3 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/clk/clk-bm1880.c b/drivers/clk/clk-bm1880.c
> index da8ff672ee0f9..dc13d90bdd919 100644
> --- a/drivers/clk/clk-bm1880.c
> +++ b/drivers/clk/clk-bm1880.c
> @@ -53,6 +53,8 @@
>  #define BM1880_CLK_DIV27	0xac
>  #define BM1880_CLK_DIV28	0xb0
>  
> +#define BM1880_CLK_COUNT	(BM1880_CLK_AXI6 + 1)
> +
>  #define to_bm1880_pll_clk(_hw) container_of(_hw, struct bm1880_pll_hw_clock, hw)
>  #define to_bm1880_div_clk(_hw) container_of(_hw, struct bm1880_div_hw_clock, hw)
>  
> @@ -883,11 +885,7 @@ static int bm1880_clk_probe(struct platform_device *pdev)
>  	if (IS_ERR(sys_base))
>  		return PTR_ERR(sys_base);
>  
> -	num_clks = ARRAY_SIZE(bm1880_pll_clks) +
> -		   ARRAY_SIZE(bm1880_div_clks) +
> -		   ARRAY_SIZE(bm1880_mux_clks) +
> -		   ARRAY_SIZE(bm1880_composite_clks) +
> -		   ARRAY_SIZE(bm1880_gate_clks);
> +	num_clks = BM1880_CLK_COUNT;
>  
>  	clk_data = devm_kzalloc_flex(dev, *clk_data, hw_data.hws, num_clks);
>  	if (!clk_data)
> 
> -- 
> 2.56.0
> 

Reviewed-by: Justin Stitt <justinstitt@google.com>

Justin
