Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973318;
	b=ufysWK4aPdIVZVG7jmd6CgwVWcdlNJfV7k7zhYZgt/WaNRKvQ49ytAF/YpiB82nniJzM
	 OVwjaayo2YI0hby89OPQdliI5GoFcZhj1ekwehmBfvOx3zNU1TwXOV1Wu2PX4cXq8THbZ
	 8/C0llGrYdX/hRtc2dX6tKytOZt2RbSW0BOiAh+Y2m/unkZPAavd2X3EC6yGeABpNtOIi
	 1o4l7U01cwaiTW9ksNxnLGArv56aKc8bBPKmed18IcoM8w8p6qazVavnnomA7G9/syd50
	 Uy4cVVGXjHHg9MDhlRNVVYKeF0I+xja3v68e/LvQzq8OmIq5GEzix50MrFAw6OwFp2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973318;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DMUE//zBoXSLRdMxOZRAge3ZHoOcRbEn/lA9ssjvdEM=;
	b=Sa+e71SQrixkVpJK8frPHm9yhFQnjdb3QTwjFZfd4uCtbjD5X59Vg0m7x3wuxeLs3qSQ
	 OdLaHY1AwKDXAexC4HxPIacmZouKleVt8b7tUBbXiafso/wvoxT5V04hREI14j0Lpsssd
	 JjE6+Ij12FARUoVfyma1KnK09NGv7MPylEzjShkLZng7y2O2lHLe6IJhoYd3ws78EGIvN
	 aqwh0RnzV2wS1QswNJqgvY1s7kJ+fLkVg+p1kF4ojos99pBhPQzyOnCSBE92RHchRSyVR
	 5uIpvwAheRbjAmLZb9+4KXMXWFYPA1UP9OIIEYj2MYf9KAahb1WK3wcWrwlwhGHj/lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMLlcVqq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EABD606A31A
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 21:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMLlcVqq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15C191F000DA;
	Tue, 22 Dec 2026 21:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973318;
	bh=DMUE//zBoXSLRdMxOZRAge3ZHoOcRbEn/lA9ssjvdEM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jMLlcVqqP+Mm75X3/DphnuoRdePPvh5D+/rcGRrdLTm1o6OaO9uCLRzT4zJ4UuTp+
	 1OufDjPZmX3GKbf8tnBm8p+FQhqKlsq9723JwO2L6GaMD5OE7YiDBwJHeHxOpFO/SV
	 robHKMpo9sOQX6BB1GNUZ4cemrhUe6UFl3334xha2e65zEhYwhXRCIyK99dwzfbjNr
	 9TDQPM5WAkphtBmAsX66SZ6DExwZmalpF6b4qBp5InhWE6T9cdcvnpPdgEDFbs5Pn/
	 7pnOpUn8p8pI1PHFKdyQdnYBLnpTqHV1pSQImyVs3L8PZAc6W7kv/FnBWQaTpRyU6n
	 1MURjPWpfBIDA==
Message-ID: <sashiko-outbox-284990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 07/13] clk: meson: pll: avoid infinite recursion
 when rolling back rate
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-aml_pll_clock-v4-7-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
 <20261222-aml_pll_clock-v4-7-ea35e7707803@aliel.fr>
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
Date: Tue, 22 Dec 2026 21:01:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: meson: pll: inconsistent pr_warn/pr_err logging on lock
  failure
--

commit 2c4914c6f7a65cd635c2e870bbca8aaa59cfbe02
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: pll: avoid infinite recursion when rolling back rate

This commit adds a try_rollback parameter to a new
__meson_clk_pll_set_rate() helper so that restoring the previous rate on a
PLL lock failure is attempted at most once instead of recursing
indefinitely.

> diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
> index 72092e477c692..0f729ac1f9da1 100644
> --- a/drivers/clk/meson/clk-pll.c
> +++ b/drivers/clk/meson/clk-pll.c

[ ... ]

> @@ -505,20 +506,31 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw=
, unsigned long rate,
> =20
>  	ret =3D meson_clk_pll_enable(hw);
>  	if (ret) {
> -		pr_warn("%s: pll %s didn't lock, trying to set old rate %lu\n",
> -			__func__, clk_hw_get_name(hw), old_rate);
> -		/*
> -		 * FIXME: Do we really need/want this HACK ?
> -		 * It looks unsafe. what happens if the clock gets into a
> -		 * broken state and we can't lock back on the old_rate ? Looks
> -		 * like an infinite recursion is possible
> -		 */
> -		meson_clk_pll_set_rate(hw, old_rate, parent_rate);
> +		if (try_rollback)
> +			pr_warn("%s: pll %s didn't lock with rate %lu\n",
> +				__func__, clk_hw_get_name(hw), rate);
> +		else
> +			pr_err("%s: pll %s didn't lock with rate %lu\n",
> +				__func__, clk_hw_get_name(hw), rate);
> +
> +		/* FIXME: Do we really need/want this HACK ? */
> +		if (try_rollback && old_rate) {
> +			pr_warn("%s: trying to restore old rate %lu\n",
> +				__func__, old_rate);
> +			__meson_clk_pll_set_rate(hw, old_rate, parent_rate,
> +						 false);
> +		}
>  	}

[Severity: Low]
Should the pr_warn() vs pr_err() check match the try_rollback && old_rate
condition below?

When old_rate is 0 (for example, if a pre-divider with
CLK_DIVIDER_INVALID_ZERO leaves clk_hw_get_rate() at 0 while pll->en is
set) and meson_clk_pll_enable() fails, this logs only a warning and skips
rollback, returning -EIO without emitting pr_err().

Also, the return value of the recursive __meson_clk_pll_set_rate() call is
ignored, so if meson_clk_get_pll_mult() returns -EINVAL early during
rollback, it exits before logging pr_err() as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-aml_pll_cl=
ock-v4-0-ea35e7707803@aliel.fr?part=3D7
