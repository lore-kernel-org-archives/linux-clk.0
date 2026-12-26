Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286140;
	b=jBMcoGUFRwxz0YQYPMrykPemHiF0ARS5nXScH3Yl0H99YOFMnxVwTgemTuXHsj0H/Js8
	 kbytlogNcHm3zTUf0mE7/DQtExdKme4ZvmQTokWo8TaE3hjh4hsZSRD349wP0n4xja8Lj
	 yFmcVw9Me5icIhC+4+H7r3AqK5Z8pf01isT2Nbt7LGvt+xpY9Kr2xr11OcWfHy6jLxtP1
	 5sDoAYrO+otlyOWjowPavhxZtvvoDybCK+SJeHG1SWVRfRxo0p0fo1Om+jwSrg0Pt3jLt
	 KVv6SaYnvp3rLfZ87aROmiOQjeFzfFYA7eFn5chRvYVh2LWOKhEECeDOXK7eYU/XvWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286140;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wfkfCzyAT/emh8yQynTageJp7kYG5MihoHkJQVe3gXM=;
	b=j5froBUy3cUDzRmoxj96KVqWmef/QbhVwt0W/L91J1FF0RPKb4tu6rOfLuz6JOw7/LKY
	 Qj7a9f3k2+FkoxL6oX1qIs47Wvi7heFrDjUHMZI5p2c1Lgn0PGlYMgyLhyZGRCWMnfqmH
	 XvJPFumysA0QeRajFPCMe/qXuoO4KB14LAUgpIJMTRMqpenNfbpWsn5m6VRzbfkiJwUGS
	 7Zfbe78bNZ6VVhyZcFJsf98OF1YHPex17jcQw97zSYCqMZuLdce2dGzmOjFf5yzjXGqm5
	 UHYqzv86y9LCOmAh2UcYypwxAsJWR0xRdEBj3paFKtUuDj1WBKi60Fx0f1sIMYyy2xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lm5fYHLw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1B1606A31A
	for <linux-clk@vger.kernel.org>; Sat, 26 Dec 2026 11:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lm5fYHLw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24D1D1F000DA;
	Sat, 26 Dec 2026 11:55:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798286140;
	bh=wfkfCzyAT/emh8yQynTageJp7kYG5MihoHkJQVe3gXM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lm5fYHLwJ3Pf/vo7QL/ZZ7DMKXie1Y7DGQ5TTo04CpP+XrfogY+cPqwyTfuw8iwkQ
	 USWk92GqZdlwQh6yWrtnUIfVeyuimy18yH5NuoanA18KkWA4vauixdO9+yr+ldVei6
	 ny3kUYuClgunTHgytULMrfnAs2E7PYFx0fUBhaDydxinqy0v3EG/97srVdx9m5JBGT
	 acgDMo4h4n0E3PRP6tGEt/snNKTSY4oH8f7tPcZggyteiyM74Rfdq55u29+RmCCbkb
	 4ZlhVelc+sazvMc0vlelRtoAal1HJfG/TtO+llzmCZ2I7/7qvQ40QCOUymx2NiJ0Mh
	 gp0nwLOpodjjg==
Message-ID: <sashiko-outbox-288872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] clk: samsung: pll: Sign-extend KDIV for pll_1460x
 and mask updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261226-clk-samsung-pll1460x-v1-1-b337082de12b@gmail.com>
References: <20261226-clk-samsung-pll1460x-v1-0-b337082de12b@gmail.com>
 <20261226-clk-samsung-pll1460x-v1-1-b337082de12b@gmail.com>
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
Date: Sat, 26 Dec 2026 11:55:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: samsung: missing Fixes trailers for pll_1460x and pll_4650c
  bug fixes
--

commit 6a49a333f5153147f4d0a5465d67b66c79a38693
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

> clk: samsung: pll: Sign-extend KDIV for pll_1460x and mask updates
>
> For pll_1460x, the 16-bit fractional K divider in CON1 is a signed
> two's-complement value, matching Samsung's universal7420 vendor driver
> (drivers/clk/samsung/clk-pll.c:799-837) and mainline pll_36xx,
> pll_0831x, pll_2650x and pll_2650xx. Mainline
> samsung_pll46xx_recalc_rate() treats KDIV as unsigned.
>
> On a Galaxy S6 (SM-G9209, Exynos7420), the bootloader leaves
> AUD_PLL_CON0 at 0xa0210122 and AUD_PLL_CON1 at 0xffffc49c (M=3D33, P=3D1,
> S=3D2, K=3D-15204). Unsigned interpretation reports fout_aud_pll as
> 202,608,032 Hz instead of 196,608,032 Hz, shifting dout_aud_cdclk
> (101,304,016 -> 98,304,016 Hz) and sclk_i2s1 (12,663,002 ->
> 12,288,002 Hz).
>
> Sign-extend KDIV as s16 for pll_1460x only. Keep pll_4600, pll_4650 and
> pll_4650c unsigned because Exynos4 EPLL uses unsigned KDIV values above
> 32767 (for example, k=3D47710 in clk-exynos4.c). Also guard against
> pdiv =3D=3D 0 (divide-by-zero in do_div()) and compute m as s64 returning=
 0
> when m <=3D 0 (preventing u32 wraparound when mdiv =3D=3D 0 and kdiv < 0).
>
> Also fix two related bugs in samsung_pll46xx_mpk_change() and
> samsung_pll46xx_set_rate():
> - Pass struct samsung_clk_pll * to samsung_pll46xx_mpk_change() so
>   pll_1460x uses PLL1460X_MDIV_MASK (10 bits) instead of
>   PLL46XX_MDIV_MASK (9 bits), pll_4650c uses PLL4650C_KDIV_MASK, and
>   old_kdiv is compared against (rate->kdiv & kdiv_mask).
> - Use kdiv_mask (PLL4650C_KDIV_MASK for pll_4650c, PLL46XX_KDIV_MASK
>   otherwise) when clearing and writing CON1 so negative values stored
>   in unsigned int do not clobber MFR/MRR or bits [23:22]/[31:29],
>   matching samsung_pll0831x_set_rate() and samsung_pll2650x_set_rate().
>
> The recalc_rate() change was verified live on a Samsung Galaxy S6
> (SM-G9209, Exynos7420). The pdiv/m guards, mpk_change() and set_rate()
> paths, and this v7.4-rc7 patch were compile-tested only.
>
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

[Severity: Low]
This fixes bugs in pll_1460x KDIV/MDIV handling and pll_4650c KDIV
masking.  Should this include:

  Fixes: 0c23e2af6792 ("clk: samsung: add support for 145xx and 1460x PLLs")
  Fixes: 5c89658a2ef3 ("clk: samsung: pll: Add support for rate configurati=
on of PLL46xx")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-clk-samsun=
g-pll1460x-v1-0-b337082de12b@gmail.com?part=3D1
