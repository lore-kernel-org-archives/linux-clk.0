Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798670622;
	b=makP/JnGh401/WtvqFWFudCHTdWpa8W4PahF4N/zpqlz/oB0aMupsDYdSmQ3e4ckE1He
	 B9QGGf4MIJtNRobx1G9+fE+RcyWaLZFfjNjXTlYgCEgEoczkMKt0XT1jLW90MF6J3dwwx
	 ogY0f1W+SM5BLJeNsVWCwCI8Tkn0+zREgBipCIE5hvmhdqC1pz+V5rGiHi4OBRhJeP3dC
	 PJfo6rS+3PwmkAM5MVsQ9EDmHD/N5S6JzQ3WHz8oW4Ff8smuxPZN+L12kRh89TvnXWgF4
	 8gd+uo3Cjz7u9zf69uO0lkeyHkzRg2D3YLzj1KjuXb4USgGqv106Q4c6gt1z0/iHO7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798670622;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QOw6kxSGA+RIGiSHvdoLpG4tkX91Y3JV1+Uue1XB+ZM=;
	b=wvstDXwYF99kMe3N58nzTYvwDJaeOXLioBCTZjjaf22BnZKbrpaPAN83X/y0UD3tqH/n
	 E7H+aUDdZegt3F1wpFFBQeZPMN51KrkjjmXUutuk47BWA5TEdD0uIY2fsMVv40YRBw2EE
	 hBOsWijRcBInU2k8usFr6pVQXC3PQrNPl56kqDTEDbxHihT/e3jXoaVuo5/4XoMh3gTD4
	 PvtftG3YaV4c90VK2hIPXYFPBJLXLrpJW02T9lPM2xL1/NDRPk/9ggFxGylUd2zXSU/xk
	 uk5xKmn2p+T1LIMOxMflzWulan6qEgk8uPXjj8PzTixvKLsc+tzGro5CuBE6CGdZSRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOhRQAji;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650C6606A31F
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 22:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOhRQAji
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D721D1F000DB;
	Wed, 30 Dec 2026 22:43:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798670622;
	bh=QOw6kxSGA+RIGiSHvdoLpG4tkX91Y3JV1+Uue1XB+ZM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UOhRQAji9eBq+73AP5hBXaVdB9wC50eSSLtcfwl8NtAEs8km2/AovZoPgcuoQo5YL
	 7sC73cKnzs1tI2HQUpni4cZX7iYINalFNzXNKPpxg/pSXKG3kzGhh3ml5KLqayWNd4
	 aIA3+itfr4vzhQNROOl0k75LMrZz5QOnBIjCMtyuZNtnTAmyKUaEuTxfNqUB/MQn0U
	 MJ4ZUzXva/ihttRUfz+JhPtmaX9salkauuM0jmHf7AxQRTg2JTUCaRjkzY0DBz8pYY
	 Ex7PcoNA7NPqSLg9Pz2T+RUNDcQbY0hCpBSzjq3pgah6zXVvloIy6iUdyai6vWEvd1
	 I8kf2alB67bOA==
Message-ID: <sashiko-outbox-293382@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/15] clk: report a refused parent switch from
 clk_set_rate()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-9-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
 <20261230-clk-ccf-range-fixups-v2-9-bfa55375deb0@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 22:43:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: __clk_recalc_rates() zeroes cached rates on runtime PM
  get failure
--

commit 9b4e9d3967492574d53e02fc5bb68dd7178a4a28
Author: Jerome Brunet <jbrunet@baylibre.com>

clk: report a refused parent switch from clk_set_rate()

This commit propagates errors from clk_change_rate() when a parent
switch or clk_pm_runtime_get() fails, notifies the failed subtree with
ABORT_RATE_CHANGE, and recalculates cached rates from top on error.

> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 4a854d00e8c4b..2372b53995b15 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c

[ ... ]

> @@ -2648,7 +2685,14 @@ static int clk_core_set_rate_nolock(struct clk_cor=
e *core,
>  	}
> =20
>  	/* change the rates */
> -	clk_change_rate(top);
> +	ret =3D clk_change_rate(top);
> +
> +	/*
> +	 * A clock that refused to move sits below a parent this change may
> +	 * have reprogrammed, so its rate is not the one cached anymore.
> +	 */
> +	if (ret)
> +		__clk_recalc_rates(top, false, 0);
> =20
>  err:
>  	clk_pm_runtime_put(core);

[Severity: Medium]
Can this overwrite valid cached rates with 0 when clk_pm_runtime_get(top)
fails?

When CLK_SET_RATE_PARENT propagates a rate change to an ancestor top on a
different runtime-PM-managed device than core, clk_core_set_rate_nolock()
only resumes core before calling clk_change_rate(top).  If
clk_pm_runtime_get(top) fails there, clk_change_rate() returns an error
before modifying any hardware.

__clk_recalc_rates(top, false, 0) then calls clk_recalc(top, parent_rate),
which fails clk_pm_runtime_get(top) again and returns 0.  That overwrites
top->rate with 0 and propagates 0 Hz across all descendants in
top->children, so subsequent clk_get_rate() calls return 0 even though the
hardware never changed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-clk-ccf-ra=
nge-fixups-v2-0-bfa55375deb0@baylibre.com?part=3D9
