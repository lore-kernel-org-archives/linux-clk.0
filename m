Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413142;
	b=Mr1gZKqYGBW3xOUGYpHtVP/DpneLsEAWiNhG1IqO0E32lWNZJstQ+wUHQziBt6NwfAD5
	 ha9VFkWsSy5Ulb8tEJi5QUAbCmEjXCBwhMQwvc0oAuA0WWm2X4ZKAwbuQsFXXsBfUnYMI
	 5vRicEYwsL/Yd5dpjZrTCR5BHqKubAuFTXT0VRpCxyALoWIZLTo71URktLtz6TJH1b6US
	 rR57YrRv1f48qp/ocYspozHR2ybi5oscEOri3KUsxtlE82kpm+8howpRd7iS7P3VLIl4i
	 7HT4kI0ZW9OHPeqngfLVzo3cYyZne5ru8yfnnQ4bvrXIt1opgkpjrGDl9V8LOch/afQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=UrNpBmfONNhXcMAx0C7yOAlZ1FIhvM+giHax68+f7CY=;
	b=vsLb+hVEYfO6cpGjrCWc/6pSnIwE0qEvU7sPMZ7by9BHX38hsrfbgo4fJTouMr6hYRSx
	 w0xa+0x6TZreZcZkBuzREkReSrE1NFzfLfNlY/7iYLTPAVqqoHGAI6+g/6MKbFWtpMPPa
	 iIMEzfDmA2s3OVayzfOX3S8QevfWjaEPehsQZVvPZ/C8o6QHtBoVAB9ABRicK/+f9igUA
	 w1FiZIFgA4UKDKhOdotdHhquLO0RfWv/E8pq8rrAkAfHXAkFtpdCISqxw73sVr/UezhKL
	 UnxK/FQUyEznRsZVmJoQ/Y7Uf4tqlSCS1UZua08HAGmtXebPvakQNZ0dMbjjmyCAkSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NABwvjba;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DF0606A32D
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 19:39:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6DF0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NABwvjba
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-85f37d25fa3so1587926a34.1
        for <linux-clk@vger.kernel.org>; Fri, 04 Dec 2026 11:39:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796413141; x=1797017941; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UrNpBmfONNhXcMAx0C7yOAlZ1FIhvM+giHax68+f7CY=;
        b=NABwvjbaEl1r9Ixt26BQaq6w3iLuooc4DowY9xCgVez4qV5PtF4mA3vUQ01Upg4AuW
         96XtUY2atIEzKLh1K+MzWfUihUOeXhAU/f4i/FOjfN/LnoQgAgYv/K1kfSQAxSm/Tzmx
         JLiEJlif5rxytOpIzCzEjj0/JdFv5gh2a7KdxLg5xHy3oP5YTl8hwUih5lhVWDyZ/1/1
         wfl6oYZ0boi55hcQIdd00Yuo3ZdZCkZsEBvWB2XlAatIBRMVat5S3Qzqd9ZFO1jQG8CX
         84dS25BtpucxY69zSEbmatkjDHQSgntPRv9bE60eoqxm7KRmMo5fVQauc5TRlXKdzats
         WV0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413141; x=1797017941;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UrNpBmfONNhXcMAx0C7yOAlZ1FIhvM+giHax68+f7CY=;
        b=E1kvYMxBaTfIAKcAeKsjCn3/V83eeJvGBJ/uVawUsPyAKxfgrQcP11wenPrIqdsW26
         NTu5oM+QShMlTsu4b9MXYP1PnhBCqwIfhy94PTfcV0HAKTRLQJQeMCaMkYfXfIC4VOcm
         YUTwwkCSiBOiO2t4feYvsSabGewzTp3UZzWkirsXrAYaLBUTCyXiO1xYhFvNujgchf9b
         uSDrarezbT7dOuPqb+Pn+870HjielX3HBjynLIMIr19LSCLot0S6SWvBaho0NW20noFx
         JFC3puffMfP/MNEQdjMDgEyMQZA2eJxNIpKsja/C4nE8yu+1E67ygglM6tEq6PLPHR3J
         k+GQ==
X-Forwarded-Encrypted: i=1; AL+hErFNNbRpS5edPwA8bEn5kppQI3Sce5R65lpkQeslqnzN7ClTOcQGAbqS8HMEzl0bx5GK5YZt8j/3KVI=@vger.kernel.org
X-Gm-Message-State: APuU4Z98LSd87sW04f+N8SJzgr3FhvL0GK9TbAxtPd5K/QW9ziy8FdzQ
	jZHRfzrISyIN0Bgdi67A59DpeTNCLfN6qlEehO0tcRinBZkcFk9h1Xuhl2wdwd3YFbxBh80JHXE
	hSCLpbjOio/WMy6T2juSui6aXGw==
X-Received: from iocrb20-n2.prod.google.com ([2002:a05:6602:a594:20b0:9cb:4cd1:ccdf])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:339b:10b0:71b:c1a8:c924 with SMTP id 006d021491bc7-71bf2072031mr2175134eaf.19.1796413140797;
 Fri, 04 Dec 2026 11:39:00 -0800 (PST)
Date: Fri, 4 Dec 2026 11:39:00 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-10-2b0e4e8d9ea6@cressey.dev>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-10-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMWxg9wmKA5DvQs@google.com>
Subject: Re: [PATCH 10/11] clk: bm1880: Assign .num before accessing .hws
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

On Thu, Dec 03, 2026 at 04:15:48PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but bm1880_clk_probe() fills
> it before it sets num. The count is still zero with Clang 20 and 21,
> where devm_kzalloc_flex() does not set it, and on v6.6 to v7.3, which
> use devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS
> reports the accesses and CONFIG_UBSAN_TRAP makes the first one trap
> during probe.
> 
> Set num before the loop that fills hws[].
> 
> Found by an LLM-assisted check of __counted_by users.
> 
> Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/clk-bm1880.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/drivers/clk/clk-bm1880.c b/drivers/clk/clk-bm1880.c
> index dc13d90bdd919..e2511991eeea2 100644
> --- a/drivers/clk/clk-bm1880.c
> +++ b/drivers/clk/clk-bm1880.c
> @@ -893,12 +893,11 @@ static int bm1880_clk_probe(struct platform_device *pdev)
>  
>  	clk_data->pll_base = pll_base;
>  	clk_data->sys_base = sys_base;
> +	clk_data->hw_data.num = num_clks;
>  
>  	for (i = 0; i < num_clks; i++)
>  		clk_data->hw_data.hws[i] = ERR_PTR(-ENOENT);
>  
> -	clk_data->hw_data.num = num_clks;
> -
>  	bm1880_clk_register_plls(bm1880_pll_clks,
>  				 ARRAY_SIZE(bm1880_pll_clks),
>  				 clk_data);
> 
> -- 
> 2.56.0
> 

Reviewed-by: Justin Stitt <justinstitt@google.com>

Justin
