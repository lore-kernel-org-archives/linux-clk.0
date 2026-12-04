Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796412365;
	b=Cigqq7J1UGvTrCuRMc7vBsUUUNotsEHNDJ5GssVSQ5PlwCs8CcO3Lb+RPNr6hYNny/2D
	 aRQ8JWOOB29E2OsWeBF/mTiBNbpibvpSQgxGhOgfwjTFZcLZJ7xwdcrJuXYz/NSYweH2Z
	 f316kQINGtwDuJaivnm2uqhxd6SpHc1nazbQqYPcE4CmGRbxEqWkGtLMq7ot/TBuRpuv6
	 cl5ZsmMCaBbtbqADTg3ED7AZGJGBxjksWRMoasMbJ5Wlq6fXjg9HWGf74HfxNujj+RM6n
	 QW8hZ01OiEH64cwytsjgaCdmimULJmhCyWhYdJYQ0OL/WViNW1DiPz+cQ7k+2tM+98A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796412365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=HPPGpH/5fw6fnkXxGqM02iFTobIJXO9Xf4bRphmCi/8=;
	b=sDDFWsXsXrxRTZ/4jll2ylhTxO7N6K9jnDo6N7HUACr0Vs+CzFC5xtu/X+mGZkJb4xYH
	 B5oq74H64imucjEG23QasTb3UdQ9tFetBKtof8usOWRHi3s/bstnMxJO4+aNtY6iyK+Vo
	 nuI0po4bl6LobJkVxW75XdoZQyJt1M2NuC0DOHGYewHpHnT4JFAcrIs8RruH0f/jLxog4
	 0nmeaNe+37ADLx+m2Gckz43apccWoSxkp8Y3wBIB7mWhLv2nKdHKzwApbSko8bkPU38mG
	 X8ZFk4nkYUPUos3OAyQgudOyJWN3bn1kuyPeS4Wj5lKecyfod7U4AiWj4EKOnW90IyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qmlxvacy;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB260606A32C
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 19:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB260606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qmlxvacy
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71be335b7dfso1047435eaf.2
        for <linux-clk@vger.kernel.org>; Fri, 04 Dec 2026 11:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796412364; x=1797017164; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HPPGpH/5fw6fnkXxGqM02iFTobIJXO9Xf4bRphmCi/8=;
        b=QmlxvacysgX9OvsZdG6CnfOv36yu1/gqeYAOJKps5tdCrcdyUQE37YDOF1HGJrUdNK
         V93DJ1TJyrGVhmhIHuR77z0U/27X998yUi8+KI5mcfwC6g58ErpGjFGgB4iLePxRWXcM
         pDvK6f33BNkLqU49D+rZ1U0bAcMx1Y2qqPDdbH3e9lbWOQ+Z4IDD09WuK/lJQhPFlHtA
         90u3eq7mEp+fGVpCixlg3Efk73MZBephh+jzwUn87bmeFdlr9H3Yl5aONM+n9ciE429Z
         qHrOlTpTmUcZVQmDcuj3icXomVT3N7warDr9doc6zQ1l9+2l1vjlvTPHfLBR+zWSn8dK
         W8yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796412364; x=1797017164;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HPPGpH/5fw6fnkXxGqM02iFTobIJXO9Xf4bRphmCi/8=;
        b=QF1Xvcvj32GEZQvd/nIZZr3HfC0MjzKfCMcDF8kCLxhpaIIZ2NW4/V2gDo1ct8RlOT
         jMPlL3hAwVMmTJSagLeS232p+/g/WnB009SgBZWlL3XJAQ2/Bm/WMWN47i9QsqzOzjcb
         AVX1V8p0sfyk28kvOvAPil94ahLCtP/Ar8pZALSGFtx7rJGHOBQe5uGOAI/3sfuDiYXC
         VFMGH1oN1G0jkK8J11TSHdyRlsIcFBPwTK0POSbpxtTC0C9CY1nfw9HprKshsmhFc9fG
         c5uhW3i6vbyYo45QrcslW5BV66UxmKtMS37ge/vNd5d16lRcnLzP4tp7pR3d6DAbkXeS
         ZLiQ==
X-Forwarded-Encrypted: i=1; AL+hErHlNGV6yr1pRWFhZdjg5mq/5HwY/JWCgy4ktTOVunEkpfmVjJ/7TZeUcmi9YMAeya5PTThUF5Jh51s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pTRHbSwubXTN+MXJ58mEmmJlGF+x0NEQCN6KgsYTW2uVLk77e
	c0qqVPLFKCn03OlfKBF0X7UqhX8rTxMbEOifoVpTB/Daa6hBvIm74ekr3E4DkTN0XkT6O9xmE2X
	zrxvnIOva99feqtrfcGCD0oNQog==
X-Received: from iobhd10.prod.google.com ([2002:a05:6602:680a:b0:9ea:3fb0:262])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c446:10b0:71a:e74b:f97e with SMTP id 006d021491bc7-71bf203aa78mr1896235eaf.23.1796412363659;
 Fri, 04 Dec 2026 11:26:03 -0800 (PST)
Date: Fri, 4 Dec 2026 11:26:03 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-4-2b0e4e8d9ea6@cressey.dev>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-4-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMTwh59WGgZs4wo@google.com>
Subject: Re: [PATCH 04/11] clk: sifive: prci: Assign .num before accessing .hws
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

On Thu, Dec 03, 2026 at 04:15:42PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but __prci_register_clocks()
> fills it before it sets num. The count is still zero with Clang 20 and
> 21, where devm_kzalloc_flex() does not set it, and on v6.6 to v7.3,
> which use devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS
> reports the accesses and CONFIG_UBSAN_TRAP makes the first one trap
> during probe.
> 
> Set num right after the allocation.
> 
> Found by an LLM-assisted check of __counted_by users.
> 
> Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/sifive/sifive-prci.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/clk/sifive/sifive-prci.c b/drivers/clk/sifive/sifive-prci.c
> index 402b905d010ed..b4544d024dd88 100644
> --- a/drivers/clk/sifive/sifive-prci.c
> +++ b/drivers/clk/sifive/sifive-prci.c
> @@ -540,8 +540,6 @@ static int __prci_register_clocks(struct device *dev, struct __prci_data *pd,
>  		pd->hw_clks.hws[i] = &pic->hw;
>  	}
>  
> -	pd->hw_clks.num = i;
> -
>  	r = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get,
>  					&pd->hw_clks);
>  	if (r) {
> @@ -571,6 +569,8 @@ static int sifive_prci_probe(struct platform_device *pdev)
>  	if (!pd)
>  		return -ENOMEM;
>  
> +	pd->hw_clks.num = desc->num_clks;
> +
>  	pd->va = devm_platform_ioremap_resource(pdev, 0);
>  	if (IS_ERR(pd->va))
>  		return PTR_ERR(pd->va);
> 
> -- 
> 2.56.0
> 

Reviewed-by: Justin Stitt <justinstitt@google.com>

Justin
