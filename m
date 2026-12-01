Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116218;
	b=1oBDAh+QQ+bwFq6aUaasmz3ymSCnf7yHzIn4ONlKSar3nWEMHs07GdUwH+pPkQtQtdU3
	 Wy2AASsme6tSXIgtImhYhdXHGxSNvOokSZOqg7zn3T/Zv5wPRlFh14txgoI72ShUAdvR3
	 xYuEAESPjTr1HsDuhw440v+ovtbiiISQe9WBFv1CRxRhmxcN5+s2aDFCgRwOd9yiConCr
	 98/iJiU4uIsvkllJ4s5gpmNIM/BA8CMuaQQhw2CPTGBQDZxxJEwtNQRCgmkwLx0w7DJqk
	 fQu2C/4F0i0ssk1TAgqPxLMh0NkYVDt25JOQsYS+ZAsjJC6glx5lDysJGpMc3r+1xUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116218;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KLjlcdHdkRqOQfyMZ6444e2ALwsm8qCHc2bzxQriv+w=;
	b=ze4sPx+zHsIoPoANcNmRmUyFXLRM1CZEX4OhiF1WpzBBjaTbaVps9Lv3C8Zu007FK1Cq
	 Wfdt4azGnph3mOqA3t++TpmaMb0VyhzMVf0HOjms3hkY+7ad41KW0zFLmsAl3rcMovYgv
	 M7ckLDT3vvDdWe0oyYxXiYcZP9kgUttC6gSoD9OyqDTB4BZZiZ+9LUCXIOAMqjDqKbyKl
	 PYdOI8Zm2Uc4HT+6+qIxusm53FyDcjjRriT5wjTnf4TKffPH9LWtfMY/Leli5LzczHY0T
	 YHp7ZqUDGuF3D6UYm46xV0tgcCtSJ4Faj3evbiWB+MOwtgEasA7g1QUyCzdKsmldlqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWWlap2I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36248606A320;
	Tue,  1 Dec 2026 09:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWWlap2I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 309F51F00897;
	Tue,  1 Dec 2026 09:10:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796116217;
	bh=KLjlcdHdkRqOQfyMZ6444e2ALwsm8qCHc2bzxQriv+w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RWWlap2IfhqncXB0/OlxiQsTyrzXzhIpaJo6s65Q4vrNRDT6B3r7Y4dJlYXxflnt/
	 /JRLV7fXsdzAYdgFYuXPpSPivz9KeLdfZgYENgITMITW/0w2Fa5tUjzfkvcKwEVdQ4
	 hKldVCkEc2znbcmAIAe7/mE62JVW01K6rDEUSmRqbEg3528M/DwwRiB6cPd6xGNsap
	 OGJrQDAWWIYmoIQIcScX63V4DVTjv9Nc88GfZhbugMKzClL6/GLIcQHnnO0c1V5MRK
	 x1H7rn/bQkxbETC9ZrJxsbAb2hgxUYEcAJbvu8eO19KcwMk6vJotPnG1tCz5j6rA8B
	 0vdSwr5hPGXIg==
Message-ID: <sashiko-outbox-242919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC RFT v3 01/13] clk: divider: Add
 CLK_DIVIDER_INVALID_ZERO flag
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261201-meson_refactor_n-v3-1-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-1-f85a4460fd80@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 09:10:14 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: divider: divider_ro_determine_rate() ignores
  CLK_DIVIDER_ALLOW_ZERO
--

commit 4e759b85217f16d179883cd2a607d512a8a7c0a5
Author: Jian Hu <jian.hu@amlogic.com>

clk: divider: Add CLK_DIVIDER_INVALID_ZERO flag

This commit adds the CLK_DIVIDER_INVALID_ZERO flag so divider_recalc_rate()
returns 0 instead of parent_rate when the decoded divisor is zero, and
makes divider_ro_determine_rate() return -EINVAL on a zero divisor.

> diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
> index f68216c65d3df..74ae203e5ff8a 100644
> --- a/drivers/clk/clk-divider.c
> +++ b/drivers/clk/clk-divider.c
> @@ -143,6 +143,9 @@ unsigned long divider_recalc_rate(struct clk_hw *hw, =
unsigned long parent_rate,
> =20
>  	div =3D _get_div(table, val, flags, width);
>  	if (!div) {
> +		if (flags & CLK_DIVIDER_INVALID_ZERO)
> +			return 0;
> +
>  		WARN(!(flags & CLK_DIVIDER_ALLOW_ZERO),
>  			"%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
>  			clk_hw_get_name(hw));
> @@ -380,6 +383,8 @@ int divider_ro_determine_rate(struct clk_hw *hw, stru=
ct clk_rate_request *req,
>  	int div;
> =20
>  	div =3D _get_div(table, val, flags, width);
> +	if (!div)
> +		return -EINVAL;

[Severity: Medium]
Does returning -EINVAL here unconditionally break read-only dividers where
a zero divisor is a valid divide-by-one bypass (such as those using
CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_ALLOW_ZERO, like DEFINE_SG2044_DIV_RO
in drivers/clk/sophgo/clk-sg2044.c)?

When CLK_DIVIDER_INVALID_ZERO is not set, divider_recalc_rate() treats
!div as a pass-through and returns parent_rate, whereas
divider_ro_determine_rate() now rejects it with -EINVAL instead of treating
div as 1.  This breaks clk_round_rate(), clk_set_rate() and parent rate
propagation across read-only bypass dividers when the register reads 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-meson_refa=
ctor_n-v3-0-f85a4460fd80@amlogic.com?part=3D1
