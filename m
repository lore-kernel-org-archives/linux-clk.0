Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312064;
	b=nK6F2X7yY/xR2mEYrkvqAL9n/uS4vkLGLF124HmR/vts3+TfUNnbegKpNy7L8phugZWD
	 T95jLeF/iGrgcxquRXccHmsI+EyNRrVRYOWnvId0oAE4gGm/cCYfd+LhuyF7flilRUR3D
	 Ec6E42aPQL9mq6LNEr79pCHBKCXUBrUZE8aL18IYC8oJYMDE03RHUaiPJIjZWj5BhxM/J
	 m7s8m7wmmAPBV89gYyMxmdJE5HAGP378v/LfSBDSdrCDATjPwk5uwzbbxZ2sgjB8NQE5V
	 Ci7Dz5bjszSaRHOowecWBgiTRiwQ6Q47supMtE+p0YZK69cIndxox6c7OeeV2vbxrLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Spf1p470WXTrhF+cnWi8UW9HrKNdiXEelvT4xSUmCwA=;
	b=a7NThXo7medcn8dYIydXeBwcn1paZuWK5d0c8/t6hsyj6B5w+O2tmUQWOJaHjhBHa2gw
	 c90Cky4Dvj4cL7Nw/2hFfoAlIjSnYpoG3LuYtwtS/f5yjQZSpBp/OG+E8NGPg2r0OJAAf
	 iODw+bYNsWGgCyo4j7UbbLPXMqTVk4CdRxnUqBjxnOk37HF51fT/EXMdcyJzfi0nH6rSp
	 t6IyiCJu/i0CyT9cVXfTk1DDf24hMtwztoY6xXLaXRg3X5XbZEZ2LzMedu/LZtiCe1CZp
	 lwHtgXbQkHwpG6jsWlgzflboVuRcPQr4OzcUm8cMKg8Fh79/rctQL+SsIM5gFNIPMZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="SzUGx/HC";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F71606A32F
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 15:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46F71606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SzUGx/HC
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so115557645e9.3
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 07:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796312062; x=1796916862; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Spf1p470WXTrhF+cnWi8UW9HrKNdiXEelvT4xSUmCwA=;
        b=SzUGx/HCZpfiLt11dNAtdbPDVpakx+WgkkLxSoADVtxKZ8UZyhNH7Xwgg356DDh1di
         pzIVRRp5lHKYtk9SriMAzTXhab6GdnvXz9SPy0NolomO7SntiSRNQHpPZQUYeils8vkx
         Lvk4BEw5Q/7kdzQuUsPRdr3pc3tYF0Wa6ItNeqnuc6nK9t1GKr8Ua+YPUAru/CFMDDB4
         suVwSklyO2plk6RIMxSEhgALiugf/X4or/zsQnCfgacgk8c4hzhH1uEeLurSFaHv49mu
         PDN7ebsfFgFeRrt8LlC3mX/d6cpUhFqgALJr5VwajRhXMTUfCXBQyICSzhin9xytIb81
         CaAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312062; x=1796916862;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Spf1p470WXTrhF+cnWi8UW9HrKNdiXEelvT4xSUmCwA=;
        b=UsuiK0F1Sl327zV+e9cBVGityprRjcJNfVNmJYEM2/dKxZLbwm0ODdFLfg8T7k4WHg
         iGpxCntdAxSeaxIAR70vmEaHemnFC9u2IxlW70PYuvwOoyFkYEHIz7lAOxzNnWK5wV9L
         FXNErr9eG4GnzUMF9L7PfQRre/aE4MRy+ACQvSNUwzFWfOg8KNGId6NmSoHjSHWDR3ND
         S7SjUSsSnZIo3CactOaIeVzhh8ryAnSGRblIA+O5VUsbOI6+DUr1A0zhMCdKSkANdqvF
         JAS3qkOR87be+YhDwp6qZ4WG85NXXFuyarScbJ1NUqU+m6reRxy2veK8TfG1IDgqaMsr
         ztxQ==
X-Forwarded-Encrypted: i=1; AL+hErGI2yFwemaQTG6OBjLvklU9n0imZDf0mnBHEZyp5WePLErpdj711OPGK25WlWR4DA4F0Eei98c3IhI=@vger.kernel.org
X-Gm-Message-State: APuU4Z++f5kJa2Vy5gCwewPf/2EgAUHQQYUUnjreyPRDA3m//1iCqV5V
	yHPLmX4hZ/ZJs5EC0GjpXZWmdPURDjsM8E+LD43B+EOWaUsPtMpzPdz879oAwGyD+6g=
X-Gm-Gg: AZFdTZexKG6VSYXvKLcDaV0PIrVFod75wuEuFFzIlrbb3ZpY/DJp4FT7sKEGuKP/dJ1
	leuGSR2SIpgJ89hlNAZ7AKcFSKrTt/jS/Ks689flZU4cbbsEwCJ1dXtVx1ck1F2vr6OR0mGohyg
	wx1cvS43Agnr5RyhV9VWrXHI+Mo4p+mC8Flb32oYRuGa2Q7qspD0zjfWK90UREm494fFsozIWQC
	YnnvMBK30XGnneuv/Z6fYW2JEdr4uapHbQxWuwAJbH3+HMTSNo4oFWJDbyFppxqjLCnFOIloVkS
	jXhJE07kaMcao1FQ6ytuDJ/D0jQCRW5qB8Vb4qKwiyCoq/Yg71YGgSjVwyWbjYk9pBHJXg9Aq7E
	nGSs7qGd7otV8PlMXOlk7wntuHf4/75iqwN8e9efACTcG2FWHst3p0OWEpPjRKaUrzmHNlYhAwi
	HdBJZ1MMkeiMnkmp+qEt1oId184IYaVecHLj1NmiGGFmX8g4d3cBeEFyTRemb8iZnxzFdg9xqHg
	+Tb6fKIJlaN7IIRHuEjGbloEGIP4QhI52jyeXEgIrLmhYdDYz4Nxf5WZSPmq4TsOCaUzflppbRz
	iBcMxSa7u3UEdkhO4FJbE5BtSrfxPUcnk3vQIUkvoUJh/a4n
X-Received: by 2002:a05:600c:6298:b0:4bb:6375:aa41 with SMTP id 5b1f17b1804b1-4bb88934652mr857013255e9.27.1796312061848;
        Thu, 03 Dec 2026 07:34:21 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba3d3679bsm315742045e9.2.2026.12.03.07.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:34:21 -0800 (PST)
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
Subject: Re: [PATCH RFC RFT v3 01/13] clk: divider: Add
 CLK_DIVIDER_INVALID_ZERO flag
From: Jerome Brunet <jbrunet@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: Jian Hu <jian.hu@amlogic.com>, linux-clk@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <sashiko-outbox-242919@kernel.org>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-1-f85a4460fd80@amlogic.com>
 <sashiko-outbox-242919@kernel.org>
Date: Thu, 03 Dec 2026 16:34:19 +0100
Message-Id: <179631205956.3767986.11907283935334249760.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1965; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=7y/yRgq+YKjUyrMRHfuRT81wLu3jMWYNlVyMDV3ihzc=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3b+/ykRcfyi3cMUzjyxZm+Co269P3uVWucAYtvvNr
 giJ+WekOkpZGMS4GGTFFFlquKvF30lqfZk1Xec2zBxWJpAhDFycAjCRQHaGf1pbn0cL3XeN271h
 7WlPk9ebZjT93KT7h1P4+IZrQjP8tj5iZJhnbnFIpOLtjakMbvv8Tqb03Z7js1kmd6W5MX/VUrd
 nPVwA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-01 09:10:14+00:00, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: divider: divider_ro_determine_rate() ignores
>   CLK_DIVIDER_ALLOW_ZERO
> --
> 
> commit 4e759b85217f16d179883cd2a607d512a8a7c0a5
> Author: Jian Hu <jian.hu@amlogic.com>
> 
> clk: divider: Add CLK_DIVIDER_INVALID_ZERO flag
> 
> This commit adds the CLK_DIVIDER_INVALID_ZERO flag so divider_recalc_rate()
> returns 0 instead of parent_rate when the decoded divisor is zero, and
> makes divider_ro_determine_rate() return -EINVAL on a zero divisor.
> 
> > diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
> > index f68216c65d3df..74ae203e5ff8a 100644
> > --- a/drivers/clk/clk-divider.c
> > +++ b/drivers/clk/clk-divider.c
> > @@ -143,6 +143,9 @@ unsigned long divider_recalc_rate(struct clk_hw *hw, unsigned long parent_rate,
> >  
> >  	div = _get_div(table, val, flags, width);
> >  	if (!div) {
> > +		if (flags & CLK_DIVIDER_INVALID_ZERO)
> > +			return 0;
> > +
> >  		WARN(!(flags & CLK_DIVIDER_ALLOW_ZERO),
> >  			"%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
> >  			clk_hw_get_name(hw));
> > @@ -380,6 +383,8 @@ int divider_ro_determine_rate(struct clk_hw *hw, struct clk_rate_request *req,
> >  	int div;
> >  
> >  	div = _get_div(table, val, flags, width);
> > +	if (!div)
> > +		return -EINVAL;
> 
> [Severity: Medium]
> Does returning -EINVAL here unconditionally break read-only dividers where
> a zero divisor is a valid divide-by-one bypass (such as those using
> CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_ALLOW_ZERO, like DEFINE_SG2044_DIV_RO
> in drivers/clk/sophgo/clk-sg2044.c)?

Looks like a pre-existing issue (that needs fixing).

It would have either ask the parent to round to zero is CLK_SET_PARENT_RATE is set
or divided by zero. Probably need to check for ALLOW_ZERO is _get_div()

-- 
Jerome

