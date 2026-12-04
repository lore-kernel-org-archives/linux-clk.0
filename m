Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401451;
	b=nFzWZP+/UOmbpyNcgUNjr3rT5r40gk7+IHc/bAHCMuo19jGCr5fwWXB52fbzEs7dTwnZ
	 WiHuS7lvrMo9q8ltzDZOMngpOGYI/sX0VxJ21bINLygIrvJaybUsZ8eUCcJr4ZyDnIo8J
	 klRKQluskgPbANxX8x7Wwze+1CZK4D35K8iVfOvj+Av3qwDUNLNOIXG40F/+0gYGbcm/f
	 8yNo0Se4Zn4UUEXqlQTVQ5Peza6HnhiOkSDW6KXOUdLVuaokRmrBN5iMwEMdVmSELXfr3
	 r4N7NytK3BjjBVOp5Ao62y2w3rWAyy9ddJ0iMfoenMQB3+090e9JffcLgZAvGRJGyvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401451;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MT5tI1/f0BE43q0dppLdQj64W+EBMoenoUkM6/09P70=;
	b=KjL6b1Z4YHwFZuXPnXourdwd+JJZMpwZoeoyjQZEYqcK3vUuBmKUxkqVPaKEQT4y5mks
	 thE775Kao196s5Wh/UUJPmxTItngscVYgsi/O1UP1+kJBXc7mKNcJgI2BtLpymow1JJZU
	 TpRBukBpuvDUc6ksrIiMtt6EmlAiLaqsDm/1vco9YRIU+AgB+52Azms83qGlMBxq2Cxyy
	 LDiMadrwnTzJP/97++7CpIv1qXkPNlhw3RHrgG6HWWUsn1XWw3U4Lmj8Inx15D2gb4XxA
	 GdMzmzEm50+JcabgutwLNS2Y119EnQgzQymh6YLMBNqpRNLzxa5LvoEZKIQHTQoCFXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OslqIiTl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401EC606A322;
	Fri,  4 Dec 2026 16:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OslqIiTl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 894041F000C2;
	Fri,  4 Dec 2026 16:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796401450;
	bh=MT5tI1/f0BE43q0dppLdQj64W+EBMoenoUkM6/09P70=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OslqIiTlrUlsFPZElBtVRb+qrw6mjnp3GO/7/PpORSFBQinSx9JpOZVSFUT7FPDTa
	 iQE2iY612lsqViDxrj76rGrTfd+5WlwUvGfy6LRpeD3qTzsTjrvMT/NYSFlRyjajzB
	 nsHAme9rEr3YXJDJPJuaa6mcYkr3ChCZhyuG9Cp42Z6gNmYhp4aOA+EUqbnH37Nplm
	 I/AiP4Pyi0crkTpcAGsvZZoNwHWxb2ZaiBgyRNB6ys0DvoRhsdjkBJSw53NncjJ0j7
	 +nXpjKVOnzrNWeO/wgDdJyAqlHyGTKgvcby6fKIUctK0we97HNKyO7hE1ZTUEKKn8U
	 5k+OqHi7X9RuQ==
Message-ID: <sashiko-outbox-250182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 07/13] reset: add Synaptics SL2610 reset controller
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jisheng Zhang" <jszhang@kernel.org>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261204140732.31223-8-jszhang@kernel.org>
References: <20261204140732.31223-1-jszhang@kernel.org>
 <20261204140732.31223-8-jszhang@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 16:24:10 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] reset: sl2610_reset_reset() uses regmap_set_bits() RMW on
  pulse reset bits
- [Medium] reset: sl2610_reset_probe() dereferences NULL
  platform_get_device_id()
--

commit ce7199e60b6a12fd2ab39a73fe98cf4ce93b1945
Author: Jisheng Zhang <jszhang@kernel.org>

reset: add Synaptics SL2610 reset controller support

This commit adds a reset controller driver for the Synaptics SL2610 SoC and
MCU system controllers, handling both pulse and sticky reset lines via the
parent syscon regmap.

> diff --git a/drivers/reset/reset-sl2610.c b/drivers/reset/reset-sl2610.c
> new file mode 100644
> index 0000000000000..dc55a05d29d89
> --- /dev/null
> +++ b/drivers/reset/reset-sl2610.c
> @@ -0,0 +1,224 @@

[ ... ]

> +static int sl2610_reset_reset(struct reset_controller_dev *rcdev,
> +			      unsigned long id)
> +{
> +	struct sl2610_reset_priv *priv =3D to_sl2610_reset_priv(rcdev);
> +	const struct sl2610_reset_cfg *cfg =3D &priv->cfgs[id];
> +
> +	if (cfg->sticky)
> +		return -ENOTSUPP;
> +
> +	return regmap_set_bits(priv->regmap, cfg->reg, cfg->bit);
> +}

[Severity: Medium]
Can regmap_set_bits() skip the pulse reset or reset sibling peripherals her=
e?

regmap_set_bits() calls regmap_update_bits_base() with force =3D false, so
_regmap_update_bits() skips the write when cfg->bit already reads as 1 and
returns 0 without pulsing the reset.

It also writes back orig | cfg->bit, which re-triggers any sibling peripher=
al
bit in SL2610_GBL_PERIFRESET or SL2610_GBL_APBPERIFRESET that currently rea=
ds
as 1.  Using regmap_write() with cfg->bit (as in berlin_reset_reset()), or
regmap_write_bits() if other bits must be preserved, avoids both issues.

[ ... ]

> +static int sl2610_reset_probe(struct platform_device *pdev)
> +{
> +	struct device_node *parent_np =3D pdev->dev.parent->of_node;
> +	struct sl2610_reset_priv *priv;
> +	const struct sl2610_reset_data *data =3D
> +		(void *)platform_get_device_id(pdev)->driver_data;

[Severity: Medium]
Could platform_get_device_id(pdev) return NULL here?

When a platform device is bound via sysfs driver_override, platform_match()
returns early via device_match_driver_override() without calling
platform_match_id(), leaving pdev->id_entry NULL and causing a NULL pointer
dereference.  Check platform_get_device_id(pdev) for NULL and return -ENODE=
V.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204140732.3122=
3-1-jszhang@kernel.org?part=3D7
