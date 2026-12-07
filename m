Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681538;
	b=3exPD+CfVaXODc23FW0L0dFEX3BSnmH6e0oyuI7dOk9+rPmyUmwtxqqk/kca3++BljSK
	 uC0U8u+YcFkGThze61uBsXEMYMmOYc6sL77460pGXp6TlyKgQvTPkRdT41rIL2UaHeeQw
	 xYJrX6cIG30jrAGEaF1KsEbR3PD2MySxenFKvSaYjgTJmeyKCQx9RPJPCOjvlSWHQaMn4
	 GLUbIj4p6tNHYZgSP+sbP0z3T9Alki5Y7/YCTnQHTQEdqezncWThKl2vgAjUn/XL7+sIa
	 G6h2WnTPmF8NuF9TsoqDCOwWVq9UmUQyjrjitUIPU7x8BA5J6hvaNPIDZjciBt9t/Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681538;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=k3m/6B+i6pdVJJCqDpe/2IfCvZBdqAn9Iv+4d63g3Lk=;
	b=C5COyZV3KPeCWMWtViekYXo1OuGRdjTzJNjbsDax2l9xXu/l842UIWgAxsZFHGQwhneF
	 l/GkVFLRV/fVrtTx99KDYN1PqxUOnLQMUhkH4jwyDcpsoBWtSvDR27JCKeWPfHhSCioKg
	 gW3Xz8+QWLTofvq2iPwXfILFMNiXtSyliTsGlLA5BLd1TcJhIxcFwCQ9d4SpAmbhN6mg6
	 F9ne+seOP906SH6p4zFGrBcXnaItOnun9Q599NQ6c4ofOEJwqMCHUwd4AaD2kIAN3RKRY
	 rFA/58ZhxgK/ECoVFxO3K4sMARUzz95+Ssfmk4XR0J0vlLW4kFMMxinFMmz6JhFYctQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFK60MqC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91036606A31D;
	Mon,  7 Dec 2026 22:12:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFK60MqC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA9AF1F00A04;
	Mon,  7 Dec 2026 22:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681538;
	bh=k3m/6B+i6pdVJJCqDpe/2IfCvZBdqAn9Iv+4d63g3Lk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eFK60MqCMjSUwku5Y3XE94b7Tud0aqypqlELD/VLBPMfPNDrSZQ9SYdRSEb92Qnqo
	 re81pp2NvJJ/jDWR9regw5ZaLb2AFqZm+8BWCF8GxDVK/gxsV2Br9mWsJwjDJUsGIY
	 7+KUtOZ/bYvHip7hl2HvPRZtXud/YEMxwocWoWeC8IvFx/XTHbCtN33Ekn/H6Fh01O
	 Uc2GdKyp6gNJ+5FX3vj0GmVLH5Nn4bcLkNVFQzFxSiFxu3QFSqBTzDolma3RPFeD+8
	 InNv1w+x8+IZgf+5l9GxsTm6cdZJwxCD4yOyKO9GIX1ZyjNIVr9TaEzgumfreOfbbA
	 aYqEOTZc/PauQ==
Message-ID: <sashiko-outbox-255252@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 7/7] MIPS: ath79: remove the old clock code
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207204207.55818-8-rosenp@gmail.com>
References: <20261207204207.55818-1-rosenp@gmail.com>
 <20261207204207.55818-8-rosenp@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:12:17 +0000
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
- [Low] MIPS: ath79: COMMON_CLK_ATH79 remains deselectable under
  COMPILE_TEST
--

commit 91dd4c86e509974b9f9d9522c3c9cf14243cfda0
Author: Rosen Penev <rosenp@gmail.com>

MIPS: ath79: remove the old clock code

This commit removes arch/mips/ath79/clock.c and its conditional Makefile
entry now that drivers/clk/clk-ath79.c provides the ath79 PLL clocks.

> diff --git a/arch/mips/ath79/Makefile b/arch/mips/ath79/Makefile
> index b78ffdc9b3891..5df55b5e1c155 100644
> --- a/arch/mips/ath79/Makefile
> +++ b/arch/mips/ath79/Makefile
> @@ -8,7 +8,4 @@
> =20
>  obj-y	:=3D prom.o setup.o common.o
> =20
> -# replaced by the clk-ath79 driver
> -obj-$(if $(CONFIG_COMMON_CLK_ATH79),,y) +=3D clock.o
> -
>  obj-$(CONFIG_EARLY_PRINTK)		+=3D early_printk.o

[Severity: Low]
Can an ath79 kernel still be built with no PLL clock provider when
CONFIG_COMPILE_TEST=3Dy?

In drivers/clk/Kconfig, COMMON_CLK_ATH79 exposes its prompt with "if
COMPILE_TEST" rather than "if COMPILE_TEST && !ATH79", and config ATH79 in
arch/mips/Kconfig does not select it.  When CONFIG_ATH79=3Dy and
CONFIG_COMPILE_TEST=3Dy, CONFIG_COMMON_CLK_ATH79 can be disabled.

Previously this Makefile fallback still built clock.o in that case, so the
commit message claim that it is no longer built is inaccurate.  Without it,
plat_time_init() fails of_clk_get() for the CPU clock and leaves
mips_hpt_frequency unset, breaking R4k clockevent and clocksource init.

Tightening the prompt in drivers/clk/Kconfig to "if COMPILE_TEST && !ATH79"
or selecting COMMON_CLK_ATH79 from ATH79 would prevent this configuration.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207204207.5581=
8-1-rosenp@gmail.com?part=3D7
