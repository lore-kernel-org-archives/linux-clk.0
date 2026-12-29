Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545494;
	b=CVXAgXrnMvBQB8PRetWkBBjl1LYR+mqk7eOlqaL1kMFYQsT6xGviBS4Uojfp+UYcTC1y
	 sFS/HSIfrXIp6TUqCinvGCrPpTLDGbAng2uqfpmOWIaym8NyaTT6n/vkCg2fUk61VxZQZ
	 F5L6HWTkxFCpa/2ubk81R74K10/RV0gcNVilsrbblw6/nCf7OoBycfRrCuPeFer+64W7m
	 G10Hv/U6nwY+qHOI5GsBW8APO2Ng5/vqqFnPGgZU9vDfTYbM4AB5aafve9IfbIY4zz+e4
	 DCrkE8Jf92wcPCLaviMkf+dWyIo4vbspz7n81aAzzGNNnLNAxbAxLenUgWoiZ3amWEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545494;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NrspO3SxtByl8tMGfz3fSSKEtpq3jnLY9JB2OGfnivk=;
	b=oWnurX/q3G1w7vvNFAXeBkff/s0uINzE49Z+eUm7pcOEtvc8WjwZwirpzOh7Si1SGsyx
	 FFg8tvzhkbNDXaxW7s8tQSPdcpa8hhGDxDwpHAKclgeWnhhmnXuFRvdyjSmsUBLJrjmAs
	 esy2RFbku4nwrERYCJIIAlzKlFRTTclS/boy/zdq7bajZ1Qw2GeVH3lzmSwNjIkWWEJn4
	 3DNc4/nxb2uHx1npULlNZnx6elwDH9PvMGRiYu5DDZLLOP1ZkwOnh2i+BD0gzwkFMqNqW
	 TxLsWYqfHHn2b9B2QbiAO3hV1oEws9iGRxvXc88DlOLnQJ9H3GnRne54KokUvqYkNgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VKg/BLc3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0CBD606A335;
	Tue, 29 Dec 2026 11:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKg/BLc3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 625441F000DA;
	Tue, 29 Dec 2026 11:58:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798545494;
	bh=NrspO3SxtByl8tMGfz3fSSKEtpq3jnLY9JB2OGfnivk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VKg/BLc3frSWl4RyzFDu55ObqBh+RhqEw4BX2xho2lVhe6AoGpM6mj4Vgl2nDKD4j
	 9z5pFP6Caf+w1aX0zCNrVe6A56ZglmCbhOInhPWdBQ01Szog+0CDqlojS8EF3bgXO2
	 i+V89OYqf6cJcv+Js1f/hH++RNAglruCU83Q3RUe5Jb84usl+np0P9IWiYvrvt1UDv
	 PN2xGf5pHBc5OiYIdCml4qzRqeE/4AmDKyl0C3sgyLLmG3+GuS3IQcOTN2JtxctnmD
	 lEHKh6uoFtU3SeyrKtzTRkvaNr9OZBL8JOjLACZYT+EJNZobK9N7CFSimbyEWbVzu4
	 NpTKdZPHdcWow==
Message-ID: <sashiko-outbox-291473@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/12] drm/msm/dsi: Handle divider_get_val() errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-sunxi@lists.linux.dev, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261229-clk-divider-get-val-checks-v1-12-7a2384e5ab56@amlogic.com>
References: <20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com>
 <20261229-clk-divider-get-val-checks-v1-12-7a2384e5ab56@amlogic.com>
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
Date: Tue, 29 Dec 2026 11:58:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/dsi: unreachable divider_get_val() error check and wrong
  Fixes tag
--

commit 0fa57b5f2190c26517854015fc68be44a21c2ccc
Author: Jian Hu <jian.hu@amlogic.com>

drm/msm/dsi: Handle divider_get_val() errors

This commit stores the return value of divider_get_val() in an int in
dsi_pll_14nm_postdiv_set_rate() and returns early if it is negative.

> diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_14nm.c b/drivers/gpu/drm=
/msm/dsi/phy/dsi_phy_14nm.c
> index a156c7e7cea83..264efd80c1b14 100644
> --- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_14nm.c
> +++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_14nm.c

[ ... ]

> @@ -649,13 +649,15 @@ static int dsi_pll_14nm_postdiv_set_rate(struct clk=
_hw *hw, unsigned long rate,
> =20
>  	value =3D divider_get_val(rate, parent_rate, NULL, postdiv->width,
>  				postdiv->flags);
> +	if (value < 0)
> +		return value;

[Severity: Low]
Can divider_get_val() ever return a negative value here?

pll_14nm_postdiv_register() sets width to 4 and flags to
CLK_DIVIDER_ONE_BASED, and table is NULL.  In drivers/clk/clk-divider.c,
_is_valid_div() always returns true without a table or
CLK_DIVIDER_POWER_OF_TWO, so divider_get_val() clamps the result to [0, 15].

That makes the value < 0 check unreachable dead code, so an invalid rate
cannot corrupt REG_DSI_14nm_PHY_CMN_CLK_CFG0 as the commit message claims.

If this is kept as defensive cleanup, the commit message should say so and
drop the Fixes tag for f079f6d999cb ("drm/msm/dsi: Add PHY/PLL for 8x96")
to avoid unnecessary stable backports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-clk-divide=
r-get-val-checks-v1-0-7a2384e5ab56@amlogic.com?part=3D12
