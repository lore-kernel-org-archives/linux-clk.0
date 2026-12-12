Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797108750;
	b=sHyo5jW8iTTjlrTqz/7PMDJIR/tXeT1kUTotUwCVNzC5RUDz3WhLUx3WKMC0m/QcqsYX
	 6Hf4Zfz0oq+UKQp/NUtkpe/xA6dIfM7uyDOv6GIZPcDioqJIbXmw31T/1d1CVgFUuTelX
	 shaFnQWbP41Be9rCKAFXuxxuYSN4RSXcsBbxU4JCqLW0MuoDC1jurznfa1cZFyYGYeD+V
	 1xiTjpydK0FlQ1ObBZt2nbv6w2sPplBVXPXGuV3jiWGint5fApYBTbGs86GVF8+ghq3Cd
	 n8wKJWZsyaD96gTac0NnS7GKi4+Dp52rm5+XOF1aHKZ4udMtf9O0Ut5TyuV+igWS0Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108750;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TtlrPOKh/2bJVBM6eQ88i3Nv42Lxxy5aWzD7KEZ0T68=;
	b=qAcBXc81GZ2Vo6hy6NEPxWpXW3oLS4ETbss4Hu/qtNOS8lDS9f5i2eYUme7M3xdG2gTZ
	 63A7v/bd8F4Pg+gm8QouAtkHyXkVQg8zcl4+WVc+06EP1XeTgpRAqtlAZGkhHZchgZmxK
	 dQw9MeKTRBYV8PUq8kFxAlb5tlx/dmPtvqPo+xY/VKsmDHAfg74uzxgSH3xZp69w72ckn
	 DbEHANvuu/esl1fuLTQkkA8UtXBJgz10PY+Oh1lb7njGcUz9u3so0oeGm7V1/P7Cfdf7u
	 toTPr8/5lIqCHWvC/R5H5UgITg5atAmCC47zTTW4a8rynP+rq7vakWROmEoftdzOLtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tj2+PbA7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D91AA606A31A;
	Sat, 12 Dec 2026 20:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tj2+PbA7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 062961F01562;
	Sat, 12 Dec 2026 20:52:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797108750;
	bh=TtlrPOKh/2bJVBM6eQ88i3Nv42Lxxy5aWzD7KEZ0T68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tj2+PbA7GtxotnM5lqNGHstgNIKYZJv74EcsMbwByS8ldGnC+8GsBphGxpNIUSQFe
	 pM/ke1FjkL/3e6DVzqSAIfUPeYcIpCSWElGwyR9Xz8CTFXhoi4xuP5LowBPzUHd9mU
	 3FeTWC61G3vB1HFhFQZTSPVCuRJDtNgaW2XC0qMQ0dSRnTSyZbdD71gBMafkuNKi9x
	 JmqpTYzICWd0Emonf0Zh71y/9bck3yQjOShnWSgwcj6+6uNT6fONbroseyOmZ5KbP2
	 dLgQBO5G28qrgCotcWmvwE842xzWONpdz8QTQAsiXav6ZCEo3YO0qpdUg820jYtpJl
	 M0caFU/YGDAlA==
Message-ID: <sashiko-outbox-266000@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC/RFT v2 02/18] clk: meson: pll: add support for
 fractional mode enable bit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261212-aml_pll_clock-v2-2-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-2-e23b60e8a3d8@aliel.fr>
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
Date: Sat, 12 Dec 2026 20:52:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: meson: pll: meson_clk_pll_recalc_rate() ignores
  frac_mode enable bit
--

commit ae68eb06b6afd60ff9a51a48a368ff74301e8807
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: pll: add support for fractional mode enable bit

This commit adds a frac_mode parameter to struct meson_clk_pll_data and
updates meson_clk_pll_set_rate() to set or clear it based on whether the
calculated frac value is non-zero.

> diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
> index c7ef84c8a23f7..2caca36f71052 100644
> --- a/drivers/clk/meson/clk-pll.c
> +++ b/drivers/clk/meson/clk-pll.c
> @@ -490,6 +490,9 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw, =
unsigned long rate,
>  	if (MESON_PARM_APPLICABLE(&pll->frac)) {
>  		frac =3D __pll_params_with_frac(rate, parent_rate, m, pll);
>  		meson_parm_write(clk->map, &pll->frac, frac);
> +
> +		if (MESON_PARM_APPLICABLE(&pll->frac_mode))
> +			meson_parm_write(clk->map, &pll->frac_mode, !!frac);
>  	}
> =20
>  	/* If the pll is stopped, bail out now */

[Severity: Medium]
Should meson_clk_pll_recalc_rate() also check pll->frac_mode?

Right now meson_clk_pll_recalc_rate() always reads pll->frac when it is
configured.  If the bootloader or reset state leaves pll->frac_mode
cleared with non-zero bits in pll->frac, meson_clk_pll_recalc_rate()
reports a fractional rate while the hardware runs in integer mode.

When a caller later requests that fractional rate,
clk_core_set_rate_nolock() sees no change and skips
meson_clk_pll_set_rate(), leaving pll->frac_mode disabled.  Treating
frac as 0 when pll->frac_mode is applicable and reads 0 avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-aml_pll_cl=
ock-v2-0-e23b60e8a3d8@aliel.fr?part=3D2
