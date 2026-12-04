Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413213;
	b=1C1/m9e0/gWReaO1vuo/Uh+q11ntqeyxE+ZxjpwjM1NB80CX0wctY225CqAwwWyVQJki
	 JiszXbAb2IZxTmbJFl7etPNwYqQ/9TFFJTaqfornnkcEvqFfjj6pwHsFyA3+w9DKqN1es
	 jRwAP/+UklXxxzEcaiXh2MuiceT2C8d3ijq7NeOfrAVp8toIKbYWty5s63dcxaSBh2WuV
	 rOxwaUPbanMTWO3QDYetC1uucBjMAgQj0jHf5+wUBIMQXkn2RLbCLElbc2ajK/+bS8UGC
	 KlsO7cIF+/ev5ZVxXXr1L0eG3HUdQkMVCmQiTq6VTWaeETKKDClNV7C0FcW4MCXK6ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=2qJHEybOfUDmEAavus/SRlCLHdMXub/Udw0V4rff2Z8=;
	b=qHKMYSLVhI8JMIVagWcgtcq3dzozoxQnHUofZHnVGCJBz+oIptfl8mtHyvzK8IccD+b+
	 4KKHBP/b441y1HSR2c0WdR/rI2ncBmXrCgLQH2/H0cnrAjxGRIs1fwnNQS7NJNkowcO5l
	 MuReZ1lM3BBn3OEg9qSbWaKwkK12KmNJWjVj4xfszFoO91iwBh6X5mdMHBpXGyTFnEk7r
	 KPO+4KBRY5XRwggNHMuasuipT/jlRXF4zdcbAi3+QipUTeAhpTIxXXLl1CbXHOPVCt2US
	 K8h8PcXlnIVSJgSffNSAtEmBRcnksn0GgEeDKREjCdKyqMhlkl9bg7jdv5IXvC0H3ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WqlCpemT;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC10E606A6AA
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 19:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC10E606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WqlCpemT
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71ad7f06ab4so1269228eaf.1
        for <linux-clk@vger.kernel.org>; Fri, 04 Dec 2026 11:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796413207; x=1797018007; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2qJHEybOfUDmEAavus/SRlCLHdMXub/Udw0V4rff2Z8=;
        b=WqlCpemTtaZ2gh3fc6LVquK8DZUfWXTcOHWYqTYbaL8CEVewhM9Km+ucdKQqIaoRCi
         IzAWZv1EvkHTeDJPPuLzRRgDLrRBzzZemmL1WP5INQLw1sS+b2J+/4BkDGKQAuKMvMXE
         njTkHxjpew/Wl2eGEdv+FpzGpaX5RdFBNQqet8KFkf8KVW+WdHC3S9JHJi6ysj21zQ3L
         MOIEC9Wokk6qisRjwD3ufDRCMTwm0dBH4HQ8N2JmYitYouBewE6rpwCM5bX855w65mP+
         aNXEHY6PNt+gO1nfQqgHkC3HxscHTk1Dn23zagrHv2/j4X8a+43sDivk7/0IeZqvb4aE
         w8ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413207; x=1797018007;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2qJHEybOfUDmEAavus/SRlCLHdMXub/Udw0V4rff2Z8=;
        b=V65HqZOo2JMLUYfs8sbpiD01u0SRjaKPfxU8pcLf8QQd9ViCulLbcipeX4Jf0bJ+qh
         FJXmoUh8PUA66tBCV/V0OUHDmn0SX6+I6hXqJBq0aUaeP1xSewkkazGDUlnx8bf+oHpF
         CzH5qVY5BI8Wp+fUoZKqJw9MTyc4GQ5Vxx8Xo0/rj7dewjJpdcc68PYNL8G1aCc0ks9c
         0+nGPUmPwdVqG6RdJOvSN3ZJpE1+C2M0zh/JnXrGHB7zOcGvVilOyMqnDYsYiM66sUw9
         ezLttBIqu5iIJanyeCGXumZZc7twNIgsPDjvYtS6swQ038a6GYBie9ZoNT/KWmJXxjUm
         /ZNg==
X-Forwarded-Encrypted: i=1; AL+hErE9spTIMRg4VDzvPK1oxq9Af6fhugy9KQhhKwtYog0cTv60jAsBsNMm2xzVDzJYuWej6Xls2d7UFA0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lUi3Ftem5aEllrfK5To6Ic0HAWWzcJSog1SYtFuSPs+AW0g8B
	s+zQkXf9daqSvAVPXrfxuwT37LvqFP5+w1POzOnocjRSCkXrAZv2fgvmAEBpmrycbAHveGGFrEN
	xGLVykf/QanfKdL+t5Cubh0u5IQ==
X-Received: from iofl6-n1.prod.google.com ([2002:a05:6602:8386:10b0:9e8:9d0f:5a50])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c7ca:b0:717:163:aeac with SMTP id 006d021491bc7-71bf21b18edmr2298554eaf.68.1796413206774;
 Fri, 04 Dec 2026 11:40:06 -0800 (PST)
Date: Fri, 4 Dec 2026 11:40:06 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-11-2b0e4e8d9ea6@cressey.dev>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-11-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMXB0l1jXi6Ng0r@google.com>
Subject: Re: [PATCH 11/11] clk: zynqmp: Assign .num before accessing .hws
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

On Thu, Dec 03, 2026 at 04:15:49PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but zynqmp_register_clocks()
> fills it before zynqmp_clk_setup() sets num. The count is still zero
> with Clang 20 and 21, where kzalloc_flex() does not set it, and on v6.6
> to v6.19, which use kzalloc(). With __counted_by enabled,
> CONFIG_UBSAN_BOUNDS reports the accesses and CONFIG_UBSAN_TRAP makes the
> first one trap during probe.
> 
> Set num right after the allocation.
> 
> Found by an LLM-assisted check of __counted_by users.
> 
> Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/zynqmp/clkc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/zynqmp/clkc.c b/drivers/clk/zynqmp/clkc.c
> index d62f1901d0ab5..88d1281c284b8 100644
> --- a/drivers/clk/zynqmp/clkc.c
> +++ b/drivers/clk/zynqmp/clkc.c
> @@ -762,6 +762,7 @@ static int zynqmp_clk_setup(struct device_node *np)
>  	zynqmp_data = kzalloc_flex(*zynqmp_data, hws, clock_max_idx);
>  	if (!zynqmp_data)
>  		return -ENOMEM;
> +	zynqmp_data->num = clock_max_idx;
>  
>  	clock = kzalloc_objs(*clock, clock_max_idx);
>  	if (!clock) {
> @@ -772,7 +773,6 @@ static int zynqmp_clk_setup(struct device_node *np)
>  	zynqmp_get_clock_info();
>  	zynqmp_register_clocks(np);
>  
> -	zynqmp_data->num = clock_max_idx;
>  	return of_clk_add_hw_provider(np, of_clk_hw_onecell_get, zynqmp_data);
>  }
>  
> 
> -- 
> 2.56.0
> 

Reviewed-by: Justin Stitt <justinstitt@google.com>

Justin
