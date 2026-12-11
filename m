Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005167;
	b=gmjVh2qzw8BKmdku+53rbcwlw+kLHsv+enmzkEnofrAWKcjmmFhhcNoaCpi55D9+SjVk
	 rJMt/Ez/0UEixyqB5MDRLRc39n5YllC//raxmvySaxzOSy1DBLc1ALd38jwCjObKcKzr0
	 Vooi1JtSjp6X/2xfisPspML6+9SoW863Z9Q5Ppzv3uDNGkJV2n3RwmUCR70q+179xl+iI
	 JaEyNNEDRVtJMyI2C1jHR5NKg7xmD+Pduh1mZgqUM/SXqUcDllo4CowVbPG/UZcmGk3dX
	 IWrstX00faDz0ftwaENBOIsPgsoMjQETfD6fI9jjEpdziAAl3b3m30aNCfzD0MMS33Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=U2tWnOgehxTlDlkoy4BDPGUFQuJJ6btb1a/9nK0OlHs=;
	b=RMvsyeSM6IpoLcqXJ5HCLPi8oThlzV5z2uaewUaY9KFa6LEhUcLYUnetskNkELYtHPja
	 nGuxkHFlWdvEOXt1+gq9C1eFZNBWrGEkkLKNRhvQZZUswnFnOYS+6GD/no5PuayhnYZDK
	 YMINi/nnlMBQbTqC7u6hXuUFfPY8/rVlCQHj1/NxVSSE6eMO5DBjJQJTKlLzQY/5pOn1j
	 0RYC+ZRIPWfd7xszQxR/nQbCyyckpjKBO3Jyh8ULkdL4xvDp2GzC1+1g+3boFYHv5LpxW
	 GVwJwN9hfTPPcpGz/Y3ZCvVW4RrI8lRzHt1HJo46iis0gvppZKULlD3D95Wg51sve5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UkTxuhzv;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2892606A33B
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 16:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2892606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UkTxuhzv
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c559e9bf774so159902066b.2
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 08:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797005164; x=1797609964; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U2tWnOgehxTlDlkoy4BDPGUFQuJJ6btb1a/9nK0OlHs=;
        b=UkTxuhzvYczzXU61FJHecY+Mx89ALogSMpJDg2bDwZzpgdY8YqUgFvFV8aAyg9q2sT
         7wqTD5m17gxK3JUWo5M1otMXZSkeS4kpPO3YpjH+ORQXq23tQbblveZjju9hkqR1YyOP
         pe3JXcVPO+YvbP8axUklNAG37z3rsH8XatIam217lt5UAP/IcaqD1mkVCcgsXxnxr98h
         KnxXrM+dlZ+YHwbBJxcAdEtKt5+NQONAxulwmwhvoxzj2n6f71ahiHp4cQxeHgffX9WX
         c89vhVlj5X+BlsaJjBoHp0SDI+7sTsB5iDG1bCA0wjWYCA8GZ6TSvFtT4cmOq/MXfW1d
         Hk8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005164; x=1797609964;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U2tWnOgehxTlDlkoy4BDPGUFQuJJ6btb1a/9nK0OlHs=;
        b=PojERSM253VaM31ZIONl3Cb5jAEk0SzAUjhbyBDvBcrm9yeXuOQflaULs439DvyS41
         Rh5rlKNrgfkQ48Ay2Zlvwc3Tv1lJn+wKLzcc06OpZWsjaaWDE2HDDeBqhmFHsZPLi4O6
         DGt6rDTD4JDiSKWJ6qjyJ7ho8k0ah2jnJvRhb7qX0cDozVpU8oxO4iWGaReZdwVlREEk
         hlXyQKbRqkK6z7pi3NLs5Cj7NHqPurt6E00g7JslPCApkAKqcTMVj4bGuAE39Nl3wHFT
         nS70huwcYuZuN9WSbFhage/dmTP1nL3/c5QiqWIcMDSB8HeYUXwlyNvxHPiYJ46bmHO0
         EXIA==
X-Forwarded-Encrypted: i=1; AL+hErGi7zKWcyBeJ8D0tBMjMPUnYZIQIYDgg0pzhp+UmVpyhAR/lnHAPIL5vMWrUiI3ZBRUVMMqiMjjcWw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFy3a6ZANriPbYjlVNcFlG3SpQYAwxdaiE5REVEngcAQz+2gpQ1
	bhRU8Coyz4rxzW/pyYSi8o3vlDWpRR6JVNyDrrbTyV6+rH3VW37NGgn5wsTijviRyTQ=
X-Gm-Gg: AZFdTZdVNHGT/Fp9/fIydc/VOPGtyFP/kg6kCHv/ReyqSgZyFSDmjsoHcvb9aZIZPl3
	A7Q38teVac6koyb5iGzWCNqPtmAjqbhxpPKJ9K6oA/dVRDM+Tt00cghtJX9Xp+zg7xrwPvWCsmJ
	q/qUZ30qmfsz04gh3d1Bt7Kb0MKimbmJomdJmjzjoUNvQYZV2wS7UaI2vvWwd9T7eO9LBIxaAlh
	wICrN9+Fi+7afN47rHjhZx9oMVuaZnePMJTKd7LMHcSQkmwYvviiRs9plJK+6rxiqFw9tI54T3A
	rN9/cFZp9o02VEtYxEJQYmBudvHLLUJgF3m/35oCsXBpZWtNrW1SJsFc53ze9Bh3d/RyvwfuLRF
	cS1/JdHMQ2TH1rCly9OqJ9e2NnRgXbvUR9nkbs2Nz8WGlsrFBRtLhevMD6s7xsyJZJhLty5Tg7A
	yfIdT9Uc18ji4q9WKurMmnZSc+HQeQLXhk6OjrdjdKXrnnR4mxmJyjgOlHMsw8SfPJel3DbEHAO
	4l3Z7ePKhjodhTeAYLSSYuI3NzQqus7ZJI1j12q3YRC1eWtPWHVzrDe0SWvE1tVzumdop9Ctk6w
	s5bXbk668T8idfEYotXoEd7T6RqDryefIL/OnYwOfHRChkT9
X-Received: by 2002:a17:907:db03:b0:c50:79a1:2a9f with SMTP id a640c23a62f3a-c55d11f18a0mr226047466b.38.1797005164253;
        Fri, 11 Dec 2026 08:06:04 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3496sm6045631f8f.18.2026.12.11.08.06.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:06:03 -0800 (PST)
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
Subject: Re: [PATCH RFT v4 02/14] clk: divider: Add
 CLK_DIVIDER_INVALID_ZERO flag
From: Jerome Brunet <jbrunet@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: Jian Hu <jian.hu@amlogic.com>, linux-clk@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <sashiko-outbox-260948@kernel.org>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-2-c9c808b4a7ad@amlogic.com>
 <sashiko-outbox-260948@kernel.org>
Date: Fri, 11 Dec 2026 17:06:02 +0100
Message-Id: <179700516262.4130260.2312329649953194583.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2436; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=tOa3oVuwdiBkydvmVBXcp8sZarOgKSQfDb06nCFFHv8=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNky8lnOt/8orjYTz5suZFH3U3NJ8g+3ssmrP/NNdmF3v
 P9P+rh4RykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACbyW5KR4WF1RftkOZkggReG
 7BkrmyKLvl28dNn2yE3tKdNta3QsbjMyPOqeIdl1LmRfkd5RxkW1ITnvv141lX7ZYCrWt7Sh6u5
 SDgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-10 11:50:48+00:00, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] clk: divider: divide-by-zero in divider_get_val() on zero
>   recalc_rate
> --
> 
> commit 24f67a187b3a43bff680836b43f4d947d5b64bf8
> Author: Jian Hu <jian.hu@amlogic.com>
> 
> clk: divider: Add CLK_DIVIDER_INVALID_ZERO flag
> 
> This commit adds the CLK_DIVIDER_INVALID_ZERO flag so divider clocks where
> a zero divisor is invalid return 0 from divider_recalc_rate() and -EINVAL
> from divider_ro_determine_rate().
> 
> > diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
> > index 731eb00f7bede..cc9f5cc67d4d3 100644
> > --- a/drivers/clk/clk-divider.c
> > +++ b/drivers/clk/clk-divider.c
> > @@ -152,6 +152,9 @@ unsigned long divider_recalc_rate(struct clk_hw *hw, unsigned long parent_rate,
> >  
> >  	div = _get_div(table, val, flags, width);
> >  	if (!div) {
> > +		if (flags & CLK_DIVIDER_INVALID_ZERO)
> > +			return 0;
> > +
> >  		WARN(1, "%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
> >  		     clk_hw_get_name(hw));
> >  		return parent_rate;
> 
> [Severity: High]
> Can returning 0 from divider_recalc_rate() trigger a divide-by-zero in
> divider_get_val()?
> 
> When clk_set_rate() updates an ancestor while a writable divider with
> CLK_DIVIDER_INVALID_ZERO (or a writable divider beneath it) has a zero
> divisor, clk_calc_subtree() stores 0 in child->new_rate and
> clk_change_rate() then calls core->ops->set_rate() with rate == 0.
> 
> clk_divider_set_rate() passes that 0 directly to divider_get_val(), which
> does not guard against a zero rate:
> 
> drivers/clk/clk-divider.c:divider_get_val() {
>     ...
> 	div = DIV_ROUND_UP_ULL((u64)parent_rate, rate);
> 
> 	if (!_is_valid_div(table, div, flags))
> 		return -EINVAL;
>     ...
> }
> 
> On architectures that trap on integer division by zero (or with
> CONFIG_UBSAN_DIV_ZERO), this causes a kernel oops.  On arm64 without UBSAN
> trapping, div evaluates to 0 and _is_valid_div() accepts it when table is
> NULL and CLK_DIVIDER_POWER_OF_TWO is unset, corrupting the divider.
> 
> Returning -EINVAL from divider_get_val() when !rate (or !div) avoids both.

Yes I think this the proper way to deal with this. Make this a separate fix

Fixes: 9d9f78ed9af0 ("clk: basic clock hardware types")

-- 
Jerome

