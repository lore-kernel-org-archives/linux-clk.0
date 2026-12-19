Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679710;
	b=Ff8BSfBdAuGVAGVO5E+qAcnFYdaxMmR47aCjKxgDBeHiDnLAbDsMpecCOXx7/0kOHJTH
	 bjIYRVbrHqYghe2RebrYJfPo2IkoDm552TjpvW6qHI2SiN1BKvMvkswp81tHyuAqC4aEY
	 16TpECnJemTO3InpGtMRGUDEhnuqOoH59d8hRQNYrdGqHOeDMhb7MGbnuzeS5zyaVyULq
	 m0BtpJcoSrLHL6cgDY6bG2JK7kiNvX63t1ODDMm2v5TIxTGTB+Ih+IInE/SCh311n/DJj
	 AfYayOcPMyfnWJm5+6IFBtwRhXmYkXVMxUZ8ZQ+uTSf4vau1xiBGslJMAU5kC7oNJXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679710;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=27oAuhHwsG7HIxQyvHiqV3RVJLI91U1GM0MOOdgbCJw=;
	b=2ODQtdp87ysUFCFDCEdkeZuo3fITXbyzSavwKZ6OGCdWs13qdTK42CQqp8FUUOXWQ42q
	 bUmgVtrYxGMNBJavwkGxclFLTg/4JWTl/b4zyuv/0pofrWZL6WhsMgHHD7MWBYGsGBk2K
	 yoW54iTEOLoRxG59tqquu8aYLjZWe7nhu7LGCJO30QOcww8ZRbTexkxHGfmIx/pWX8qof
	 TaC4QSAIDqt3NIOd1TNZp6sD7k0JnvVIrDt81RdCCMu7bbsHlggBsV1MvfIMtxpwzbE7H
	 Ie5HCEAbu+yD89Dsh1zGecQ2GwxeQeO2WzAcCWoFXiW2o7uncd74V2D6MIp44vkGJMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQmzyede;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D81606A33F
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQmzyede
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 724F71F000DA;
	Sat, 19 Dec 2026 11:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797679709;
	bh=27oAuhHwsG7HIxQyvHiqV3RVJLI91U1GM0MOOdgbCJw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fQmzyedefkr/9l6oYcHwkaUtwMUSfQ4LsVaNV+nq4iBoj5QjxpgzdLQXy8AoeAJlW
	 sap41EoUbbbaYac9258P/B05ncrajl+Sg3+MGD33ufd+xpOGQF8tUIhyMDd82Bt+0W
	 a+rFehHx3LvHWGiY/0XZOgaBMcGTgutIjhNI4hmsWY17j8ZFoNEVeM+zXYWG3Yi5y2
	 Cn8pNgx8VVOSRVTum8mcBbQQ1/xNwujLSPjz9mFp0xg/l3HZV9OzSOdUti+gf9k+yk
	 f+KqDNOwunn3pko4ZMirOu07FE8sAv2Hg+4X0wVfgOnvqn7d4uHKl3ebk+Tcx4fGMb
	 F57KOpoktp6HA==
Message-ID: <sashiko-outbox-279394@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: rpmi: keep the number of discrete rates within the
 array
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liu Chao" <liuc63@xiaopeng.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261219111841.3283114-1-liuc63@xiaopeng.com>
References: <20261219111841.3283114-1-liuc63@xiaopeng.com>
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
Date: Sat, 19 Dec 2026 11:28:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: rpmi: 32-bit overflow in rpmi_clk_get_supported_rates()
  bounds check
--

commit a10361c485c73ddaab0637870d0a0dcc7e422172
Author: Liu Chao <liuc63@xiaopeng.com>

clk: rpmi: keep the number of discrete rates within the array

This commit adds bounds checks in rpmi_clk_get_supported_rates() to
reject discrete rate responses from firmware that exceed
RPMI_CLK_DISCRETE_MAX_NUM_RATES.

> diff --git a/drivers/clk/clk-rpmi.c b/drivers/clk/clk-rpmi.c
> index 40c11c373556f..7c9258fdce58d 100644
> --- a/drivers/clk/clk-rpmi.c
> +++ b/drivers/clk/clk-rpmi.c

[ ... ]

> @@ -275,6 +278,10 @@ static int rpmi_clk_get_supported_rates(u32 clkid, s=
truct rpmi_clk *rpmi_clk)
>  			if (!le32_to_cpu(resp->returned))
>  				return -EINVAL;
> =20
> +			if (clk_rate_idx + le32_to_cpu(resp->returned) >
> +				RPMI_CLK_DISCRETE_MAX_NUM_RATES)
> +				return -EINVAL;
> +
>  			for (j =3D 0; j < le32_to_cpu(resp->returned); j++) {
>  				if (rateidx >=3D clk_rate_idx + le32_to_cpu(resp->returned))
>  					break;

[Severity: Medium]
Can this addition wrap around on 32-bit RISC-V builds?

clk_rate_idx is a size_t and le32_to_cpu(resp->returned) is a u32.  On
32-bit targets, a large resp->returned (such as 0xffffffff) wraps the
sum below RPMI_CLK_DISCRETE_MAX_NUM_RATES and bypasses the check.

When resp->remaining stays non-zero, the next iteration wraps
clk_rate_idx backwards instead of advancing, allowing an infinite loop
during probe.  Checking le32_to_cpu(resp->returned) >
RPMI_CLK_DISCRETE_MAX_NUM_RATES - clk_rate_idx avoids the overflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219111841.3283=
114-1-liuc63@xiaopeng.com?part=3D1
