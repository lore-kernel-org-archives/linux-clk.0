Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691932;
	b=iaQ/70vyYLmB6bIt94Itid1bTXui4rM8xU3pMybfFzulEzuZ7gwmZuPW7IbvKcFYmPuG
	 gHknvquRLSqu7tJrC2uR4y/QnhEIRIeuAZGGtcQ7hZS9aQr/n1dld8zZM9valSeptNage
	 JLVqPIGS48FA23nrwvop/uiC5My0w6Nif93LyPqEw0rZFGe2jjHNwxQH8ZKjjIKpAD+WI
	 6f50J1rham+TvUKkayw2duUTl411smNftqPUsLeemI15jUpYaQat/KLTs6o8HCOfvslxj
	 xlfcR0M5VnOi34CbLP0ceXN2Pi4imKc7AJzU++8N0DRKH3g7C5cdUdrjwWWMZXN0D5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691932;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nC40h9tkfKGd9TlxvgIPrE5yKZ3USarepJBGUDHUYrI=;
	b=YTqo0EGqxNbKMTbGRrGhaIV/Jndu/8SNXE6BZBjxqOoB0P9V0uyZSSYeXQOc7K/bJrOv
	 R41tDZXRcXrguG7SaR34XZA4N36Qh6Mfbeu0hhsCepRiUiEEdrFSAGq/5L007mgQWxU05
	 bZki2eZznpWSqbgohMJzX2Qp1/mqVvAwGAsdbBF01hrpHc6dligII/lBx0gXm5yfZ7ese
	 x58T+m8nMrf+if2oOgS0UKJqFbnLiWkeLJgoWtzzfmBbr/xAv+jO5EHNxk9LjogwLswu/
	 sJ/61eF6/ZnkGgRiL8VGIZh0F5gOw/F68R4MzTq9uU6PQmijFwTzKuJtkCKKwZYcDpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKk4SlqG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A153B606A32F;
	Sat, 19 Dec 2026 14:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKk4SlqG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA0D21F000D9;
	Sat, 19 Dec 2026 14:52:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691932;
	bh=nC40h9tkfKGd9TlxvgIPrE5yKZ3USarepJBGUDHUYrI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KKk4SlqGBxrQp7Kl3MG8TSQyV4kmwszfUluEuqEfO6Jd1E621c0en1EBLY8QWCNeQ
	 k23SFcJsEGbp9cMi7uMnRNnWGnbbHffPUsV93Ut/jEERdKo7/gJ/OSYQPIQKeE0FAY
	 pO5TsMH9sW7ou0cpeTiBhLCcx9Hxo7kBCeFWUUkZ9CbVAXXk6BrB5NgPhu+3njsUFY
	 9T49/kX29GdaqxU6883udzfvlpVJ/FGjsp7tWsTHD9k4IYae8C8kgd+4ybhXEwOX/w
	 XfLbYcICa8f8G9QM9zV6ubHNu9kd4CWVMVbxkwlIdenYYceObHkCKsw7OnQMZH4Op/
	 iWBCxGhFhZXmw==
Message-ID: <sashiko-outbox-279549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 4/4] pinctrl: Add TI CDCE6214 pin configuration
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sen Wang" <sen@ti.com>
Cc: mfd@lists.linux.dev, linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219144030.1613133-5-sen@ti.com>
References: <20261219144030.1613133-1-sen@ti.com>
 <20261219144030.1613133-5-sen@ti.com>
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
Date: Sat, 19 Dec 2026 14:52:11 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] pinctrl: cdce6214 writes hogs over I2C before clk driver
  deasserts reset
- [Medium] pinctrl: cdce6214_pinconf_set_cmos_mode() does not disable
  LVDS/LP-HCSL
- [Medium] pinctrl: cdce6214 getters ignore regmap_read() errors and
  read stack garbage
- [Medium] pinctrl: cdce6214 setters ignore regmap write errors during
  pin configuration
--

commit 7ea37a7bbf1ea6b6b9588b071521236ab55f2b57
Author: Sascha Hauer <s.hauer@pengutronix.de>

pinctrl: Add TI CDCE6214 pin configuration driver

This commit adds a pinctrl driver for the TI CDCE6214 clock generator MFD
child to configure reference inputs, clock output signal standards, CMOS
output modes, and crystal oscillator load capacitance and bias current via
pinctrl hogs.

> diff --git a/drivers/pinctrl/pinctrl-cdce6214.c b/drivers/pinctrl/pinctrl=
-cdce6214.c
> new file mode 100644
> index 0000000000000..d1bc437106be6
> --- /dev/null
> +++ b/drivers/pinctrl/pinctrl-cdce6214.c
> @@ -0,0 +1,599 @@

[ ... ]

> +static int cdce6214_pinconf_get_iostd(struct cdce6214 *priv, unsigned in=
t pin)
> +{
> +	struct regmap *reg =3D priv->regmap;
> +	unsigned int r24, r57, r59, r63, r65, r68, r70, r73, r75;
> +
> +	switch (pin) {
> +	case OUT0:
> +		return cdce6214_iostd_cmos;
> +	case OUT1:
> +		regmap_read(reg, R57, &r57);
> +		regmap_read(reg, R59, &r59);
> +		if (r59 & R59_CH1_LVDS_EN)
> +			return cdce6214_iostd_lvds;

[Severity: Medium]
Can these regmap_read() calls leave the stack variables uninitialized on
an I2C read failure?

The parent MFD regmap has no cache, so regmap_read() performs a live bus
read and leaves *val untouched when the transfer fails.

Here, as well as in cdce6214_pinconf_get_xo_cload() and
cdce6214_pinconf_get_xo_bias(), ignoring the return value causes a failed
read to branch on stack garbage and return bogus pinconf values (such as
in debugfs pinconf-pins) instead of propagating the error.

[ ... ]

> +		case CDCE6214_IOSTD_LVDS:
> +			regmap_clear_bits(reg, R57, R57_CH1_LPHCSL_EN);
> +			regmap_clear_bits(reg, R59, R59_CH1_CMOSN_EN | R59_CH1_CMOSP_EN);
> +			regmap_set_bits(reg, R59, R59_CH1_LVDS_EN);
> +			break;
> +		case CDCE6214_IOSTD_LP_HCSL:
> +			regmap_clear_bits(reg, R59, R59_CH1_LVDS_EN |
> +					  R59_CH1_CMOSN_EN | R59_CH1_CMOSP_EN);
> +			regmap_set_bits(reg, R57, R57_CH1_LPHCSL_EN);
> +			break;

[Severity: Medium]
Should the regmap write calls in cdce6214_pinconf_set_iostd() check their
return values?

If a regmap_clear_bits() fails over I2C, execution still proceeds to
regmap_set_bits() and can enable a second output buffer while the old one
is still active, and the function still returns 0 to pinctrl core.

The same applies to the regmap_update_bits() calls in
cdce6214_pinconf_set_xo_cload() and cdce6214_pinconf_set_xo_bias(), which
discard the error and unconditionally return 0.

[ ... ]

> +static int cdce6214_pinconf_set_cmos_mode(struct cdce6214 *priv, unsigne=
d int pin,
> +					  bool p, unsigned int param)
> +{
> +	unsigned int reg, en, pol, val;
> +	int ret;
> +
> +	ret =3D cdce6214_cmos_fields(pin, p, &reg, &en, &pol);
> +	if (ret)
> +		return -EINVAL;
> +
> +	switch (param) {
> +	case CDCE6214_CMOS_MODE_LOW:
> +		val =3D en;
> +		break;
> +	case CDCE6214_CMOS_MODE_HIGH:
> +		val =3D pol | en;
> +		break;
> +	case CDCE6214_CMOS_MODE_DISABLED:
> +		val =3D 0;
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	return regmap_update_bits(priv->regmap, reg, pol | en, val);
> +}

[Severity: Medium]
Could enabling a CMOS driver here leave LVDS or LP-HCSL enabled at the
same time?

If a DT node sets ti,cmosn-mode or ti,cmosp-mode without specifying
ti,io-standard =3D CMOS while the EEPROM defaults to LVDS or LP-HCSL, this
sets the CMOS enable bit without clearing LVDS_EN or LPHCSL_EN.

That causes output driver contention on OUT1 or OUT4 and makes
cdce6214_pinconf_get_iostd() report LVDS or LP-HCSL while CMOS is also
enabled.

[ ... ]

> +	ret =3D devm_pinctrl_register_and_init(dev, &priv->pdesc, priv, &pctl);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "pinctrl register failed");
> +
> +	ret =3D pinctrl_enable(pctl);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "pinctrl enable failed");

[Severity: High]
Does pinctrl_enable() write the pinctrl hogs over I2C before the chip is
taken out of reset?

The MFD parent does not manage reset-gpios and uses an uncached regmap,
while the sibling clock driver defers until this pinctrl driver finishes
pinctrl_enable() and only then deasserts the reset GPIO:

drivers/clk/clk-cdce6214.c:cdce6214_probe() {
    ...
	if (IS_ENABLED(CONFIG_PINCTRL_CDCE6214) && !of_pinctrl_get(dev->parent->of=
_node))
		return dev_err_probe(dev, -EPROBE_DEFER, "pin controller not ready\n");

	device_set_of_node_from_dev(dev, dev->parent);

	priv->reset_gpio =3D devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_LOW);
    ...
}

On boards where reset-gpios holds the CDCE6214 in reset at boot, the hog
writes fail over I2C (either failing probe or being silently dropped by
the unchecked setters), leaving the chip with EEPROM defaults once the
clock driver later deasserts reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219144030.1613=
133-1-sen@ti.com?part=3D4
