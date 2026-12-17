Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532695;
	b=EX8TQbCfqY5vZuzA9RZhZWhsGssOQwvn+gSd96rL2bOLSBXQ3tTxU8SYof6LA+M8KaE+
	 zCMCD7EnLB1iF7sNqRX0Bxv/xdHZGdKnju6czyuTph+KwJP4GOOrI2BkVIKTGOYMCH1N0
	 jQXmZZadWeb8C0Aom+P41kE//F+Coq6WnOeNa9ZTCPpiGaakwWJhSsQPxNZ9AzVNM8XJZ
	 QRGdPZdkPyfjtFA9RBPnGLQCGexLVHbH5BExPRHjxnZZnBK373vkKREBG1b20m6cJOP53
	 eKG9q2+jVu6snVlMn6U8E36/qQ/aPvpkAhLAF9JIDNscMG78+wWXTRxoqyQqiPsJtdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532695;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JE9Atb9D2BLEXxZZdntYtkTa047y0FsWfN+HMW915nc=;
	b=v1J78M9TP2jhfmudE0QPQClcA++w1ZNeESG+RXoynM0Qy0lTLCu/YYgarXDyCirWePKV
	 K1hZyJJ4vcXkbIH9XNIoWoLjolAykSOcyqon91N4fmwlakez6L6ht2JFGJN3T/sDZvCb0
	 74IZAqRyKJh9ab48ZS7mimx1Xl5UMPFNztD6KZP2OzegTyoJF8fVriBfIvxBG8FkUlT19
	 17C39PycCw9GsYQdBqaE9U/wNk9sh3jV+xN+718zE9RP0j4/xI1D+v22E0CV0jpScqAxY
	 DgRuokR7XhRPzyUnuoTsDKwMT6gNDssyko2PQnSgUES/zXz1AV7s9kEX4eCR2zpMCYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnAIhcP1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B29606A31D
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 18:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnAIhcP1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D70861F000DD;
	Thu, 17 Dec 2026 18:38:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532695;
	bh=JE9Atb9D2BLEXxZZdntYtkTa047y0FsWfN+HMW915nc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KnAIhcP1MwpZZ1e5ITRC52YTuj7jsWrDDgEukNXoSnJ1BVBxXQnI90v1CbOIKztzq
	 s+PajHsG4an4Nn/piyTeq54WrWOAwR+VJo7nJXCTaq2mKyaacpMW/Q+Azb3NiMy0t5
	 k/jURcaHgnU3MfxGiLKRSMCG/plnql5830Jgx1ROdXyBHom9BhSycEBlAH4eqftP7e
	 amXjeaK2Vx9H7lzMu5WdDwY+dkN5zcVeQiib+FJ3032UbB17/p++ravymcyWWSoQii
	 ceQzqwwdi5MmSJ4KPYBhycosj7fRS25r56DEK+xQrPGpA79TFQwYN9psbBusuYAIBV
	 rvrTmI83mrMWg==
Message-ID: <sashiko-outbox-275930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v3 09/11] clk: meson: pll: add optional prepare_lock
 callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261217-aml_pll_clock-v3-9-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
 <20261217-aml_pll_clock-v3-9-a4a73d5a8d9a@aliel.fr>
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
Date: Thu, 17 Dec 2026 18:38:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: meson: pll: prepare_lock() omitted from
  meson_clk_pll_enable()
- [Low] clk: meson: pll: commit message contradicts
  __meson_clk_pll_set_rate()
--

commit 6421f3407cc993464272b4de904d599c9a31dea3
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: pll: add optional prepare_lock callback

This commit adds an optional prepare_lock() callback to struct
meson_clk_pll_data and calls it from __meson_clk_pll_set_rate() after
programming the multiplier and fractional parameters.

> Add an optional prepare_lock() callback to struct meson_clk_pll_data,
> invoked in meson_clk_pll_set_rate() right after programming m, n and
> frac, and before enabling/locking the PLL.

[Severity: Low]
Is this description accurate?  __meson_clk_pll_set_rate() has no n
parameter (it only programs m, frac, and frac_mode), and
pll->prepare_lock() is called before the !enabled early return, so it
also runs when the PLL is stopped and is not being enabled or locked.

[ ... ]

> diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
> index 0f729ac1f9da1..d233b81887a92 100644
> --- a/drivers/clk/meson/clk-pll.c
> +++ b/drivers/clk/meson/clk-pll.c
> @@ -500,6 +500,9 @@ static int __meson_clk_pll_set_rate(struct clk_hw *hw=
, unsigned long rate,
>  			meson_parm_write(clk->map, &pll->frac_mode, !!frac);
>  	}
> =20
> +	if (pll->prepare_lock)
> +		pll->prepare_lock(clk, m, frac);
> +
>  	/* If the pll is stopped, bail out now */
>  	if (!enabled)
>  		return 0;

[Severity: Medium]
Should pll->prepare_lock() be called from meson_clk_pll_enable() instead
of only __meson_clk_pll_set_rate()?

If the PLL is disabled at init time, meson_clk_pll_init() writes the
static init_regs defaults while leaving the hardware m and frac values
intact.

When a consumer later calls clk_set_rate() for that same rate followed by
clk_prepare_enable(), clk_core_set_rate_nolock() returns early without
calling set_rate().  meson_clk_pll_enable() then tries to lock the PLL
with mismatched loop settings, which can time out with -EIO.

Calling pll->prepare_lock() from meson_clk_pll_enable() while the PLL is
held in reset, reading the current m and frac from hardware, would ensure
every lock attempt uses matching loop parameters and avoid running the
callback on a stopped PLL that is not being locked.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-aml_pll_cl=
ock-v3-0-a4a73d5a8d9a@aliel.fr?part=3D9
