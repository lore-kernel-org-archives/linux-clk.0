Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330958;
	b=VSsyW6sOXtWo1F44pu8yeN1ffVObN6/V4YQXZ2h6+JbwBK+vd6fDzVJ60ij/l56gPF7R
	 KfE6vw3Gwvq+z9eAkkSaQ5mkJVWDfFcGW0Ui2UY0Q7Ph8mtf1mBY6F16gAgi/6pLpj4QH
	 dJyhEX1d4bgUtTb1oXDrlGarCju9xza2qgJ+SG4dMnaUgs1dBIL5w2q565ziaYfJ1V1gI
	 GCZL3u3KDDsQTQ2b7ujyzzRTovLKVH5Y+RSoL5pKITXlhGBaAplVkXFHoSa/tLj6HOy8e
	 NZLbpyWNG5+g68zeIshVSzNGhOMl3DQx3tmMVnQwXua1afSZUm+v2mAmw8preMvsVSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=3Xh6JKqechtoGpTI2+hLoT5lakvq75e737BWug0XVdQ=;
	b=N/3SuSQ9MDbOIEuCLpWU85CutG0sWzNmHE8Q6T2TODPLTEMgqHG3z431WoAuWUOKIGfw
	 62gSp7QBWZkLZi8t60m/d2eABflsV5cv1pgm8aSL3iQ19jp1AYhjaR8Pitma/EGffcM70
	 LGPxYB6FbJS9jLE6eUSb1xHGgzcpSZCygOWjeNqS3bIocWlhYbFzmeoaUXrhq3HhCmT6Y
	 kgZ0MknIRgrDDBlITMcj4nJyknzMQSf4XlpdxrsLXkCedriwanWxEelHp8WT6C4yfk+/n
	 n0IIvtgbjTarg+FZPIL5zQ2nPk1eRJkRsfFd7aUG4aZo+F3CgUZP1rpbJsnXvF9CjPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oM2gXCrX;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A040A606A321
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 10:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A040A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oM2gXCrX
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a357b1c649so419182f8f.3
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 02:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797330956; x=1797935756; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3Xh6JKqechtoGpTI2+hLoT5lakvq75e737BWug0XVdQ=;
        b=oM2gXCrXY4RZBTO+0Tfam9+lVyPz2a1MHBX9HnUftjT7g05JQUDxBKFUnl6+sEHlZV
         JL4FjHOHoc7A6cBD8PcSKJg2thKQbKLpiLxsevbGiklnIMqay8joxCiwh5GC1nSjnz5X
         /ZJVkGlpittJuJnAUrsLUZohZFqfMLiz7CGAf97O2U845i3y428x6yslSGHWXX1admxv
         f4mzquRq8biLAO3trOCJkZq2uRBMXwRNr1ohPCAab3TKW8Zqtq262vXrZ8gbnyd1mcEZ
         W19l/8H2szkgMQHTh0IHROuDDA5ydkMrYYBLZvVrQWM1AbyiU4nq7/wZT5cJli6W/ehV
         /LJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330956; x=1797935756;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Xh6JKqechtoGpTI2+hLoT5lakvq75e737BWug0XVdQ=;
        b=L92mbcI3PImvuVTkcsBb5ihjH4VfcVmYp1kUJ5LW0WikmZybmcxwTA5ntjiJXWsI84
         CSsfqU0ge7uRZDB6sYRWOYmVMqc3LsqHcAryfbZGZEb+HK7Gz0YshOwvka5QPcAw0PbE
         YwgCuvxVU/Q2b/BJIAhjTz/UNRWS7+/UZ0+OnnnYleMZV91pjXI/yVvwZG9/P2AO8PC6
         EGh5wwOiVgXUUnHho0fjBW9TBo+P2QTEhjcD8K3ZpUfDh6jODwpBWAnaK5mafv3M4BtF
         Kr5Trn7LeAh+QGQ3hTku2LMFhP9BdGuZnW6XyQrDFovnIPM+IJNhE62ciFjAhZOo3mcW
         /F2Q==
X-Forwarded-Encrypted: i=1; AL+hErHbOhYXUa2bSIz9Q9uZRShJ6cHFerq+/YkvoYNLsS1AXN5gtKmSsLBfydld/Sx5zU1jl5kxpnUyVO0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjEroRh+05iCwfMIm9B2Y7yDWS/X9yrQ1toi/484pjehoEXPiR
	uhzvzyOg9ucW0LsHDkRRd0te2oXj87BNcu626dCUrm2xWkKnSyAMRlhwpDwtSZ6OhO4=
X-Gm-Gg: AZFdTZf7A/JZzmYF/49+NLtxHDnO26hS5WI1GZBD1sN6E+K4thALgKnPegRspWw7sja
	ARI5rGhUv8MdN7GycC1ai2GjzWTKN876m+pqJz0nkBCgb0kMZX96frNtGP6M5qdUGL6raNpXxn/
	hssaXqjMCEI4ugyBWYAlBGfFdwjHTsHzUNUA9uoG4Q6Ubi5t1zapbZ5jZvLrjaNPwfzvWL4Gdw5
	18FmCO5q/qO9jBuVmgl9Uw/c7P63w0bwoZeyliZq7mss1BvCveEoeoUOyguSXAAk0M+62ihSsgX
	ArzGXS4JHNn7p5mKrFafEO9kGVIcnzUowWt2dN8dR2KtSMsL2r1m0e+X9B86eWaCi/1RTIDUb85
	MfGYT3umH4vROdcsz/IOBkwqsqwqq4mRjOUw9/EadJIs5FWt/Bld1s3ph1fsubb4EH+tMptji39
	HUMNdJ9cL46vjdCg2u0F6wWhiE66zS/r9D6VwOw+EccyjAxWOUDASaRG095TQcQqxxsHSX0zcpj
	gA94ALsuvzqqvAOoBfXmCqsI82ur4O1NLk2NSSjav99iLmP68Q7zkJAnseszJRRu7apjEhpkSqR
	fctYhzIlZvHBWg4M/93ccN3ZDd7CNL9ddH5a2kCi+OWOBVK0NsrntRqmY0s2gW4MVKcm3h33SVV
	PhW4P/XdxDWa5xHH42++Ujv64EsvThJ1FZ1vySrGI0csJ0f+jqnQlFiSLCjrepaukW9xJQcapQw
	+wn3551FaRylt3UaJ2ndlP4vZJcNxGZv/wx/vWfM9b
X-Received: by 2002:a5d:5f49:0:b0:4ac:7595:6f67 with SMTP id ffacd0b85a97d-4e9257de6e1mr3060201f8f.40.1797330955886;
        Tue, 15 Dec 2026 02:35:55 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f2957e8sm3537824f8f.55.2026.12.15.02.35.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:35:55 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 10:35:54 +0000
Message-Id: <DNL8NDTLARJN.2DZ1YYGP5MCD6@linaro.org>
Cc: <linux-arm-kernel@lists.infradead.org>,
 <linux-samsung-soc@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Sam Protsenko" <joe.skb7@gmail.com>,
 "Krzysztof Kozlowski" <krzk@kernel.org>, "Sylwester Nawrocki"
 <s.nawrocki@samsung.com>, "Chanwoo Choi" <cw00.choi@samsung.com>, "Peter
 Griffin" <peter.griffin@linaro.org>, "Alim Akhtar"
 <alim.akhtar@samsung.com>, "Stephen Boyd" <sboyd@kernel.org>, "Brian
 Masney" <bmasney+clk@redhat.com>, "Jerome Brunet"
 <jbrunet+clk@baylibre.com>
Subject: Re: [PATCH] clk: samsung: exynos850: keep APM RTC PCLK always on
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: aerc 0.21.0
References: <20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com>
In-Reply-To: <20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com>

(update Sam's email, put new one in c/c)

Hi Adil,

On Mon Dec 14, 2026 at 7:53 AM GMT, Adil H=C3=BCsrev Tepe wrote:
> The APM (ACPM) firmware on Exynos850 reads the RTC tick counter (RTC
> CURTICCNT) over APB in its handler for coprocessor MIF requests, i.e.
> whenever WLBT, GNSS, CP or CHUB power up. The s3c-rtc driver gates
> gout_rtc_pclk after probe, and with the gate off that APB read never
> completes: the Cortex-M in the APM stalls without a fault and the SoC is

Well, I don't see any data that confirms that APM is Cortex-M based.
It looks like Cortex-M though.

> warm-reset about one second later by the APM watchdog. The firmware is a
> consumer the kernel cannot see.
>
> Mark the clock CLK_IS_CRITICAL, as is already done for the APM I3C PCLK
> and the APM PMU ALIVE PCLK.
>
> Signed-off-by: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>
> ---
>  drivers/clk/samsung/clk-exynos850.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/clk/samsung/clk-exynos850.c b/drivers/clk/samsung/cl=
k-exynos850.c
> index ebcdde93bd4..51784eb0e84 100644
> --- a/drivers/clk/samsung/clk-exynos850.c
> +++ b/drivers/clk/samsung/clk-exynos850.c
> @@ -681,8 +681,16 @@ static const struct samsung_gate_clock apm_gate_clks=
[] __initconst =3D {
>  	GATE(CLK_GOUT_CLKCMU_CHUB_BUS, "gout_clkcmu_chub_bus",
>  	     "mout_clkcmu_chub_bus",
>  	     CLK_CON_GAT_GATE_CLKCMU_CHUB_BUS, 21, 0, 0),
> +	/*
> +	 * The ACPM firmware reads the RTC tick counter (CURTICCNT) over APB in
> +	 * its handler for coprocessor (WLBT/GNSS/CP/CHUB) MIF requests. rtc-s3=
c
> +	 * gates gout_rtc_pclk after probe; with it off that APB read never
> +	 * completes and the Cortex-M in the APM stalls, resetting the SoC abou=
t
> +	 * one second after any coprocessor power-up. Keep the gate on; the
> +	 * firmware is a consumer the kernel cannot see.
> +	 */

How to reproduce this?
Or did you manage to pull ACPM logs somehow?

>  	GATE(CLK_GOUT_RTC_PCLK, "gout_rtc_pclk", "dout_apm_bus",
> -	     CLK_CON_GAT_GOUT_APM_APBIF_RTC_PCLK, 21, 0, 0),
> +	     CLK_CON_GAT_GOUT_APM_APBIF_RTC_PCLK, 21, CLK_IS_CRITICAL, 0),
>  	GATE(CLK_GOUT_TOP_RTC_PCLK, "gout_top_rtc_pclk", "dout_apm_bus",
>  	     CLK_CON_GAT_GOUT_APM_APBIF_TOP_RTC_PCLK, 21, 0, 0),
>  	/* TODO: Should be dealt with or enabled in PMIC ACPM driver */
>

Best regards,
Alexey

