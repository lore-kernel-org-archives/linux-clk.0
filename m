Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046486;
	b=NAnoJY+orAIf94OrkgKvMTNXvQ6rSUG/eNMb/3lS3OM3NULowZ1i8lhnihn+xh50GPmM
	 3a6Wdonnf6yXlSZWa7c5OpUDDvNMrWy4AZaMCiyzCnNxrwCwAisha9s+FOf2x6UcGGN3F
	 hQ0HiXXnxRRda/RN2hQQfpUf86WURPHZIK1AWsoO2hMDSYX3aoZgACtIRu4XVwxnnQsBg
	 NBKNsO07t5ko4WH0cSTsvKO3HYYsQeu31THLkxAdhQ4SDApo0O4cqSE/plGZHeD4vXdbv
	 A6d/90fsuKAMvdkmnZu++iE/XsqtDZmbBo5c16mghBhA/Hn7XclmNtwIYKpxajZehbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=;
	b=vy2vVyL2RjRiNj/z8VQkooDFjmeUAQKGzX1WXuaZY/3vG5Sa52gGcVc3UiqwrfAhZwV+
	 +/EehoEpZvrHxaB7okFZxIVUMZb8LQS0V6I7BKY9zuyBWm1PRy7pWsFkVv8Te+IJzJkFO
	 12CRH1FxE9nPEN2sJwfpnDZD748cdlJ2V/fAZ0cp7v48M38j0Mt/DxTupyQPZAr/HbO3q
	 THXxYda5/wy68Q6NUpGuhYvKckDJVLhPNTwiVO/QPD9VRFZ/6hJLUBi3YjgXCC1WhKvPY
	 4mcdXh/yY3SLHCQI/SJuBHGm45WC3ZTWA/OgsBta/OrAhhTXgZ+YfGnCTpW8zI6TrXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKiwX5n8;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD7BF606A325
	for <linux-clk@vger.kernel.org>; Sat, 12 Dec 2026 03:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD7BF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKiwX5n8
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cc758830601so1238813a12.2
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 19:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046485; x=1797651285; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=;
        b=KKiwX5n8+93yYwY6r2sDqNEm2J2+PX20Ui3yg1nnijykY7qsXEE6nTLTYVNZzqnYNK
         IMxlZ72D3GP9WByVw0GwyFJmvxrhXvsgtLPkNLxjNe9Dg5UxQkvzVnglEQ9Wr17eI1Bv
         WHzZPrBZ7IXouMg0A6PIHnrmWkaFQFSot/uWY8OPQ2lI4rKQ8CwaBxt7nvyV72wWquj2
         mdGrg/0cR5TtK8O33mh9A1hYScaQPFAUjsleGYYnc5kUTuzVEq9AL0c06JjPvqiynIxl
         ZYAgZVdYkp9VkUeZ+DJi84mlLERzQPB9hxTRI2HwBKv+sqTx+T9MtznpUbHq5d/7ky94
         dYHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046485; x=1797651285;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=;
        b=rhpegdE5wiYz+Vj4rj3p2v2eoPu6XTtCoSrxY+95iyQwQEvC9kiTHd1Lc680yO1jF/
         tYRIMU3B6uGWrOBukwwh4pVd5elFdxd9EAvFQam5lIm4M6gT9QctGpChodKL/BiqBHPQ
         l9I96Bs4HVOjpqPDidnLTKreXRtIYivPRsT0PRZfG/1ql0jxNqR3A6WxQeHJNE8i+GbG
         ik2CoULxFq8vxVp7nVCdvy0W9uxXyn/kifbd35HQNa8Srd7MLbjokgG9KKKASaxvbbTG
         rM7Z5UP75uk7mdYRKgRrt1MpAGizLjQM8iBerpawtWJhO0kD3VMCnIvmKk+AZhzT/xM5
         +sVA==
X-Forwarded-Encrypted: i=1; AL+hErEde8FhyAuNFt/f066klyz+wYk2z60qkeXih+6kD8WHLGK6IkIOK/QTwQqH9kg+jIR3UGno3L/S6f4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgLgH/ZM3QDIPIMkqoOhY8uc4j1D6t9cEGSdz2XZXgSYoOtCI9
	5L4ITv5U1Tb884GWLpXCn9PJoPo5u/q8OJ+xI8qA9jkXOa98zasAXHqX
X-Gm-Gg: AZFdTZeMxnLl7WcIbAnTE/0xJjRHq/BwsGGb83Ga6tQlmlzEuPzo51Oqb8TwjZDNjJp
	LfPTpLqyIJGwICi33a9M65MIqgVHloDtLXz3a0v3I4x/ajGvZxVjD1RVzOxemUbuVirXYc9MMwL
	zusaqBC6UU3L+OYX7tfzYhnt4zZr1Uz2A0z0m0qIQnwIxad24PfBBn3WIX76eb/Y1vTd5VYh/nq
	R5uHVElNF3ynFrAFAmIW4H0UarX2ieohV9VB9FuSKNmekjKAMqVFkLkLnj+ses5lPb5aSXGgPFC
	khbda+jxNL6ohAVqSt0PU6JQJsgQv4ymt6OkXPUvJlg7QYKcVbX+IFO+lgk62DBBp/+/d+P+YGU
	YOx/qGSWtmBdngiBemTIs4EgB7Oc6w8ILwN8hzsPmhlvyDI/+lVR9KLiYARICXxYPda2zCVo845
	eG/XTzPxyW9v3j2NtEl/r+wKKNPsA+haiT/iX1CMWCQe+t++se7Eda4BxR4VwlhO3Iayr5fc61X
	wBc/+Dz95jCfDsI+cJbQersBhwHNMuZ22J9iMVeU6wO76Q4zUfPKW5oTeV/iZ1aUKwEVHJXPsO1
	+7nRipLODxqrukD/NPy8lQhJ29cNMw==
X-Received: by 2002:a17:90b:4c0f:b0:3b3:fd13:683a with SMTP id 98e67ed59e1d1-3b8ba80c839mr4116198a91.59.1797046484991;
        Fri, 11 Dec 2026 19:34:44 -0800 (PST)
Received: from [127.0.1.1] ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05aa35sm6146910a91.8.2026.12.11.19.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:34:44 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, Henrik Grimler <henrik@grimler.se>
Cc: Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Chanwoo Choi <cw00.choi@samsung.com>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, linux-samsung-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] clk: samsung: exynos5420: add VPLL rates for 650, 700
 and 750 MHz
In-Reply-To: <58e3580d-4488-4d13-80c6-27189e26991c@kernel.org>
References: <20261106054210.2893230-3-nirvanah@nirvanahyj.com>
 <gab995302678.0.1795335886363@nirvanahyj.com>
 <20261201094226.GA817@localhost>
 <20261205134340.2439865-1-nirvanah@nirvanahyj.com>
 <58e3580d-4488-4d13-80c6-27189e26991c@kernel.org>
Date: Sat, 12 Dec 2026 12:34:40 +0900
Message-ID: <179704648064.4008421.14136944693000746145@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On 05/12/2026 15:10, Krzysztof Kozlowski wrote:
> I have no clue and I also assume there were different bins, I think,
> which could explain missing some frequencies. This should be compared
> also with vendor kernel for Odroid XU3 and XU4. And with older designs
> as well, because this is Exynos5420 as well and vendor kernel clearly
> limits MPLL at 600 MHz (e.g. arch/arm/mach-exynos/clock-exynos5420.c
> from Galaxy SM T800 vendor dump)

Thanks, I compared them. None of the vendor kernels I checked has a
VPLL rate above 600 MHz:

  - ARTIK linux-artik 3.10:          VPLL max 600, GPU max 543
  - Hardkernel odroidxu3-3.10.y:     VPLL max 600, GPU max 600
  - Hardkernel odroidxu4-4.14.y,
    odroid-5.4.y, odroidxu4-6.1.y:   VPLL max 600, GPU max 600
  - SM-T800 3.4 (clock-exynos5420.c): VPLL max 600, GPU max 533

In the SM-T800 file the 600 MHz limit is on the VPLL table (the MPLL
table has only 532 MHz), and the G3D clock comes from VPLL. The
G3D ASV voltage tables there also stop at 533/543 MHz.

So there is no vendor or documentation basis for 650/700/750 MHz on
VPLL, only measurements from my board. I am withdrawing patch 2/4 and
will not send a v2. Thanks to you and Henrik for the review.

Best regards,
YJ
