Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310612;
	b=dJ+oU6u9rZgv5U+px20hIEZUXa5X9ZWqKzRzkQV4YcbFKnTFfBvGk5MdhB0yB43JMkKv
	 PnmWB5PGMM2KSbk/U6laTxRdgGbdqo7k3WJsAAEUqX63r7agH1o5BpWKFMwF1HugRgaGf
	 1miRga7jRTbvvX9OS4PFG/baDXiXl+3m9ViuT7+d88xhWrykl0hWwC9zYoE9BSduPpMNE
	 X7vthcD3bwpdTNdf16cqMyHnxUzZwlHrpVuHaWPXLeK16KDuRyMmpkrfz3rta7nEx7eul
	 aZXw+OIquEWffa5x9XxIb5cTeiQZZ9720T/zzycwtdtbLiSd/+1AFT2IJiQGZMJ+Snw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=mW/60/CKZ2tKHEzY5VyqULOa3+5kBvzJ59XwJo+ZaV4=;
	b=y6jwJgabksqMBPTb4rIghQ+GvteGgnPliznD8Vq9EXkNI5RdV/WeRHJ+cpdzHC+pdP9+
	 EvL9z+KM7pB4Qcv7+5KAz1L0jFMVD14A+UQUkGnV0VtEHleLO+I3vW9mA4l9Gvgwth/QI
	 v6BMjq44PTFzXdxQxnTKLKaj9lPmhJ4EomxeKqHhjfklTxgNKq6JchuVIm7o9FOEY/Uwv
	 tUfwCYzx7tUXY2M+7NRvmu95fnTP/FvhG1f8bImhOZIGllTOIpgOUpYUgEUvY3RbB4fPI
	 KgpnsrHMGJE85y+nI0OoMrkSa1Gl9KqzU5YasyR3q933eO0trzcKP8AFWM/+SFQc3nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=C0XcdrrG;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC12F606A32C
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 15:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC12F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=C0XcdrrG
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so2469524866b.3
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 07:10:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796310610; x=1796915410; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mW/60/CKZ2tKHEzY5VyqULOa3+5kBvzJ59XwJo+ZaV4=;
        b=C0XcdrrGecs6RgiPQTR9+R0vYa+vml5/3tK/mnrHv6flv+Uskf+frpboGm/K0anSa4
         CGMnGh8zGeKRCO/tYu/NwbmUVjrMEFVBF0ox2+wItfDzuhkG9uW0Gc9s0DuJCEoDgi8+
         7Hi8zkDtenMq2kuPdViv8ybHLDALk/Q1H0trAG2JO+KWGWitRK5lilr2HPvopWyhLZwR
         Xv+rwZ51C9Vv67Q2PfNVcdfxLGdcLzKbBlClCaQ/cton+FOEfINt4mtyyc6gYbam+Gqm
         a4quleqUrcEH46i7MHe/9pQyvXzaFhHQYwDZpJeKONFTMNAJD/CBAxzuyHbF9Z02uIu2
         Ni7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310610; x=1796915410;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mW/60/CKZ2tKHEzY5VyqULOa3+5kBvzJ59XwJo+ZaV4=;
        b=arwuurS229elguhYuJJtss1jCFQtYYt0ZOSEMQMgRVudKN80NzfaAXbmheY8krS+OO
         L8+okkfjl9USIwxbOy5jBRzwY4SuEKpok90Xfv5OiKXbsge+I23U1r3ZgWck3jmY3LMX
         XSyaKL3E2YO6uUqi2JT0Gf7SLmKOKGFraBLK6RYI1O4OE4UGkTG5Y2rwaDoH6VceNqnn
         lGu4Vlw/dQGbrNcdPMhf5LaXYjDjCcDKCk/5aIdvwOtlM/ecdWTK4VTGlNKpubOssf/o
         JEiLAg3muIeKM+69Tw8H+3QZwJbs5snRm2oJW+GYOGJj7dDl0PJwrqWO+hefDIsZH2Jm
         ir8Q==
X-Forwarded-Encrypted: i=1; AL+hErE/lj8SG/YtcN9bR7uxXbX61/ToXrbxuuZOSWIeQPLEi/fezP7jTDSv6lqq2Kt3dAsKFIWyzF3QO8Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oGHNtJ2+Mj/UySgEghiwX7po/yZ64golD9KZwYaJcHZLeSKRY
	Ty6ipqr5W70ZowzYlpAXeU8d2bBCNDxw/TO5bczdk1Hm6kwLT8siyLiD6xjS7deVCLc=
X-Gm-Gg: AZFdTZe8YGyJpST6abeg/1aCGZDICBfMM4g9QoX3nY20PJgzVwML2Mq06Fj50ov/i0q
	iV2dKoObtMeMmk8poNKzYqvEP/rxvemTygchd3xcR5QMWGg3JwanY/TjnhgTsCm3zY7DO6y7BDM
	hrphxuWygkDYYwywmMMUkIDhvK1kKPf8Dgo6H60QnIrPwDebIeWbwihzfy4KTN1bLgOVv0Kmj3O
	zHG1rWDLdPBQglPlddZAVkSV3nrKc4bJIqj1YhF0MH4HhHYiGFiUOXoyov5c9nk4b2JKRXKE9UY
	BV5YjaKqdVpsAeGyZ+hanJCfnc9xefDFBntJAs6alSz+7PEWdVSWA8XiC/YWNxbG7CMalCoJ5A7
	BuzOMpJAx1eFFUNVIW2HYzqahdixkqXkxye6nDoL696jjKZQSaRzjk4YpCPDDG4m0hsZ3uhELIs
	M64lmWNsbUz+o1DRGsu7PBhLmRRIq2C9/EaLXUGwej7QPUxYbB+3O5kQL13oBLK4d4zoP0pfJFV
	bBYdAgnv9ZbgLZVbRi62UOQIfWjK4X2pXhS9mPlktyrf9b7HyyAmm0mez5mdD0dTQl9XWrJoLMf
	fdFUlDap3ItG7hcSz/K6HtEn8kOh1QOAUaYCUjEsM7mk1+4AzO+DaeVFLbccExFlQyHfmg==
X-Received: by 2002:a17:906:115a:b0:c3e:ee86:d2c with SMTP id a640c23a62f3a-c513a866684mr3062993466b.27.1796310610250;
        Thu, 03 Dec 2026 07:10:10 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm839554466b.14.2026.12.03.07.10.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:10:09 -0800 (PST)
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
Cc: sashiko-reviews@lists.linux.dev, linux-clk@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <77c5295f-f5f9-4b43-b4ab-265300d0897a@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-7-f85a4460fd80@amlogic.com>
 <sashiko-outbox-242942@kernel.org>
 <77c5295f-f5f9-4b43-b4ab-265300d0897a@amlogic.com>
Date: Thu, 03 Dec 2026 16:10:08 +0100
Message-Id: <179631060852.3767986.14591587256472203348.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1631; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=axFR7zdkciRRa1Ocm0N02zwQSIR694+00B+fL7uNq3Q=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCbQFVf/4dCJHj/vRzx7crMXneUsyP0oPX6AhkVyy+c
 /J+UvG1jlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAEwkK5CR4VnrX/3uuPSZwa7/
 N7gbeV6yLIx+UZ07qUlVKPb1Vc11HQz/gzbdN9v7802Ntk6nMEcXg+qkh49zViZFJW7jz7tXwr6
 LGQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-02 17:19:31+08:00, Jian Hu wrote:
> On 12/1/2026 5:16 PM, sashiko-bot@kernel.org wrote:
> 
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [High] clk: meson: gxbb: accidental revert of gxbb_cts_encp_sel mux
> >    shift to 20
> > - [Medium] clk: meson: gxbb: missing zero-divisor flag on gxbb and gxl
> >    hdmi_prediv
> > --
> >
> > commit 3ea24038e4185d59261a086515637e35e0fcb1ea
> > Author: Jian Hu <jian.hu@amlogic.com>
> >
> > clk: meson: gxbb: Model the PLL pre-divider as a divider clock
> >
> > This commit models the GXBB and GXL PLL pre-dividers as separate divider
> > clocks parenting the DCOs and replaces the GP0 PLL parameter tables with
> > multiplier ranges.
> >
> > [ ... ]
> > [ ... ]
> > [Severity: Medium]
> > Should gxbb_hdmi_prediv and gxl_hdmi_prediv also set
> > CLK_DIVIDER_INVALID_ZERO?
> >
> > Previously, meson_clk_pll_recalc_rate() returned 0 when the pre-divider n
> > field read 0.  With only CLK_DIVIDER_ONE_BASED, if HHI_HDMI_PLL_CNTL[13:9]
> > is 0 at boot before the display driver initializes the HDMI PLL,
> > divider_recalc_rate() triggers a WARN() during clock registration and
> > returns the parent rate instead of 0 Hz.
> 
> Unlike G12A, the HDMI PLL on GXL and GXBB is pre-initialized by firmware.
> The divider register reads back as 1 rather than 0 at clock registration 
> time,
> so we do not need `CLK_DIVIDER_INVALID_ZERO` and no WARN will be triggered.
> 
> 
> I will add comment for hdmi_prediv in v3.

I think it is safer to follow sashiko advice on this

-- 
Jerome

