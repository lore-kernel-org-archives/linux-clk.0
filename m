Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798684096;
	b=c/lBNsugOx2yn/KrYSyOmHJcbnk+uUhJ3oCMBfSnRYuyxWEB8I32PrEjoXVG1mVvenqi
	 O1ZKiCdjQ1Py3GL1WpMo81AGO8FF7Letva8RvXO9zn63StBSkgnzAZCPKLmSxM+MmJ7qE
	 W6p3gS3yCrjbm5ad5ykQB5W5iSTXxUzjLnII9b7nE8H3ulmLT+qutcUiAXdBpyQSRF4oW
	 Zw5TTfMgS92/pHOFeSplZ0OfScq9/ZZoV8GpO47HrMiSzOQ9eSs/6hjvnEiynQrx7AJvM
	 oEgbMd29isUu0IxgEfYO0yjwdBWpW6d+2jUabCMFzRxEOLYu86ccfdA7o6rMCgrEPkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798684096;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1qUsmgMazF3vwi5eA78sCR9liCjqvmodyWYoxkPI8DU=;
	b=acCp4z5Z0dqyVlpP+EhwYNrhM3HVKyP4jsWjFpw4evblKo4VDFlrF8NpUrQzNlU12nB+
	 nhCk7IcfTjfiLuqD+5o4xoOILBGgbrIAAhe7/B9jFd3Yw2uGJpLsb9c7TtPdmTk7dY1IX
	 X7ZcSBxFYp3+VS7AWF3rxO8RSnZK/MRKN9Rw+slU0IDwxT86hOIHdvDKPdCuQu/C1ycMw
	 Sv/bXIacuMe68GG6wj8+cvo6j+tFU1T4xV9Sxvdg2p4WyGzF3P3KdlFiH0QKpmD6qejOG
	 paTrTBy2LVy4N/I2lP8xEPPv5FNGuQA6aQxQvMv2pq17Cp/hUCROWds63l9Yho/k/FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nut/ZExJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12AF606A31F;
	Thu, 31 Dec 2026 02:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nut/ZExJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 600231F000DA;
	Thu, 31 Dec 2026 02:28:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798684095;
	bh=1qUsmgMazF3vwi5eA78sCR9liCjqvmodyWYoxkPI8DU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nut/ZExJQ/rtS74aE26uujrIJvIyGiNRGUgxAVjD4YLLE5H2WOHEdOlI/td2qdNiE
	 c+hv6xBnghxI4UJjNtOSySIUr81GdRc8ot1uzBVD9Ug6/jHhzp8E4mVwbLN0CWFR96
	 sg6vxP8ZENKLs+6A7MJodh17g8VUYG6JE/mIoyXdHduTy+vB25mHulm93UP6ZPnQV0
	 OlelJwT4hqe0eQDcrlyHqFL/VDzGDWZfuqTD2v8cF4vjkYYhqq+3I//3IDBLjxL2+4
	 /AKf/guhDR8Vagf5kQLoJ08jWKOLzOOjZn6urPV7yFxdwvBT36+vRSewExC4TYf8UZ
	 nLA8XXKAEOP6g==
Message-ID: <sashiko-outbox-293496@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] power: sequencing: Add support for the Exynos
 Modems 5300 and 5400
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trijal Saha" <trijalsaha2012@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231021553.365721-4-trijalsaha2012@gmail.com>
References: <20261231021553.365721-1-trijalsaha2012@gmail.com>
 <20261231021553.365721-4-trijalsaha2012@gmail.com>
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
Date: Thu, 31 Dec 2026 02:28:14 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] power: sequencing: S5910 clock buffer skips low-power mode at
  shutdown
- [Medium] power: sequencing: missing mutex across pwrseq, reset, and
  shutdown
- [Medium] power: sequencing: unchecked device_link status in
  pwrseq_s5300_get_regmap()
- [Low] power: sequencing: pwrseq_s5300_reset() lacks VSYS and powered
  checks
- [Low] power: sequencing: dump_gpio stays asserted high in
  pwrseq_s5300_power_off()
--

commit 8ec49068c5a5c122b9f906a93b65c76e4455d9de
Author: Trijal Saha <trijalsaha2012@gmail.com>

power: sequencing: Add support for the Exynos Modems 5300 and 5400

This commit adds a power sequencing and reset controller driver for the
Samsung Exynos 5300 and 5400 modems, handling PCIe power-up sequencing,
power-cycle and crash-dump resets, and SPMI clock buffer configuration.

> diff --git a/drivers/power/sequencing/pwrseq-samsung-s5300.c b/drivers/po=
wer/sequencing/pwrseq-samsung-s5300.c
> new file mode 100644
> index 0000000000000..68526c7819c80
> --- /dev/null
> +++ b/drivers/power/sequencing/pwrseq-samsung-s5300.c

[ ... ]

> +struct pwrseq_s5300_ctx {
> +	const struct pwrseq_s5300_pdata *pdata;
> +	struct reset_controller_dev rcdev;
> +	struct device_node *of_node;
> +	struct regulator *vsys;
> +	struct gpio_desc *power_gpio;
> +	struct gpio_desc *reset_gpio;
> +	struct gpio_desc *warm_reset_gpio;
> +	struct gpio_desc *pmic_reset_gpio;
> +	struct gpio_desc *dump_gpio;
> +	struct regmap *clkbuf;
> +	bool powered;
> +};

[Severity: Medium]
Does struct pwrseq_s5300_ctx need a mutex to serialize the pwrseq, reset,
and shutdown paths?

The three entry points hold disjoint locks: pwrseq_s5300_pcie_enable() and
pwrseq_s5300_pcie_disable() run under pwrseq->state_lock,
pwrseq_s5300_reset() runs under rstc->srcu with no mutual exclusion across
exclusive resets or different reset IDs, and pwrseq_s5300_shutdown() runs
under device_lock(&pdev->dev).

Because the power and clock buffer sequences sleep for hundreds of
milliseconds, concurrent callers can race on ctx->powered, interleave GPIO
transitions, or drive the SPMI bus while the modem is running:

CPU0                              CPU1
pwrseq_s5300_shutdown()
  gpiod_set_value_cansleep(reset, 1)
  pwrseq_s5300_clkbuf_write_seq()
    regmap_write(0x215, 0x0f)
    fsleep(USEC_PER_SEC)
                                  pwrseq_s5300_reset()
                                    pwrseq_s5300_power_cycle()
                                      ...
                                      gpiod_set_value_cansleep(reset, 0)
                                      ctx->powered =3D true
    regmap_write(0x20e, 0x04)     <-- SPMI contention with running modem

Adding a mutex to struct pwrseq_s5300_ctx and taking it across the pwrseq
callbacks, pwrseq_s5300_reset(), and pwrseq_s5300_shutdown() would prevent
these races.

[ ... ]

> +static int pwrseq_s5300_power_off(struct pwrseq_s5300_ctx *ctx)
> +{
> +	int ret, err;
> +
> +	ret =3D gpiod_set_value_cansleep(ctx->reset_gpio, 1);
> +	err =3D gpiod_set_value_cansleep(ctx->warm_reset_gpio, 1);
> +	ret =3D ret ?: err;
> +	err =3D gpiod_set_value_cansleep(ctx->power_gpio, 0);
> +	ret =3D ret ?: err;
> +	msleep(MODEM_OFF_MS);
> +	err =3D gpiod_set_value_cansleep(ctx->pmic_reset_gpio, 0);
> +	msleep(PMIC_OFF_MS);
> +	ctx->powered =3D false;
> +
> +	return ret ?: err;
> +}

[Severity: Low]
Should pwrseq_s5300_power_off() also clear ctx->dump_gpio to 0?

pwrseq_s5300_dump_reset() drives active-high ctx->dump_gpio high and only
pwrseq_s5300_power_cycle() clears it.  Powering off via
pwrseq_s5300_pcie_disable() or pwrseq_s5300_shutdown() after a dump reset
leaves the pin driven physically high into an unpowered modem.

[ ... ]

> +static int pwrseq_s5300_reset(struct reset_controller_dev *rcdev,
> +			      unsigned long id)
> +{
> +	struct pwrseq_s5300_ctx *ctx =3D
> +		container_of(rcdev, struct pwrseq_s5300_ctx, rcdev);
> +
> +	switch (id) {
> +	case PWRSEQ_S5300_RESET_POWER:
> +		return pwrseq_s5300_power_cycle(ctx);
> +	case PWRSEQ_S5300_RESET_DUMP:
> +		return pwrseq_s5300_dump_reset(ctx);
> +	default:
> +		return -EINVAL;
> +	}
> +}

[Severity: Low]
Can pwrseq_s5300_reset() run either reset sequence while the modem is
unpowered?

PWRSEQ_S5300_RESET_POWER calls pwrseq_s5300_power_cycle() without checking
whether ctx->vsys has been enabled via the pwrseq unit, which leaves
ctx->powered set to true while the supply is off.

PWRSEQ_S5300_RESET_DUMP calls pwrseq_s5300_dump_reset() without checking
ctx->powered, driving dump_gpio and active-low warm_reset_gpio physically
high into a powered-off modem and returning 0.

[ ... ]

> +	/* The device has no driver of its own, so depend on that of the bus */
> +	link =3D device_link_add(dev, sdev->ctrl->dev.parent,
> +			       DL_FLAG_AUTOREMOVE_CONSUMER);
> +	if (!link)
> +		return ERR_PTR(-EINVAL);
> +
> +	return regmap;

[Severity: Medium]
Can device_link_add() return a non-NULL link while sdev->ctrl->dev.parent
is unbinding or already unbound?

When the supplier is in DL_DEV_UNBINDING or DL_DEV_NO_DRIVER,
device_link_init_status() sets link->status to DL_STATE_SUPPLIER_UNBIND or
DL_STATE_DORMANT and device_link_add() still succeeds:

CPU0                              CPU1
pwrseq_s5300_probe()
  pwrseq_s5300_get_regmap()
    spmi_find_device_by_of_node()
                                  __device_release_driver(ctrl->parent)
                                    device_links_busy() // no link yet
                                    dev->links.status =3D DL_DEV_UNBINDING
    device_link_add()
      link->status =3D
        DL_STATE_SUPPLIER_UNBIND
  return 0
  device_links_driver_bound()
    WARN_ON(...)                  <-- activates link to unbinding ctrl

Returning 0 from probe triggers WARN_ON splats in
device_links_driver_bound() and device_links_driver_cleanup(), and leaves
ctx->clkbuf pointing at an unbound SPMI controller where later
pwrseq_s5300_clkbuf_write() calls can hit a use-after-free.

[ ... ]

> +static void pwrseq_s5300_shutdown(struct platform_device *pdev)
> +{
> +	struct pwrseq_s5300_ctx *ctx =3D platform_get_drvdata(pdev);
> +	const struct reg_sequence *seq =3D pwrseq_s5300_clkbuf_off_seq;
> +	size_t num_regs =3D ARRAY_SIZE(pwrseq_s5300_clkbuf_off_seq);
> +	int ret;
> +
> +	if (!ctx->powered)
> +		return;
> +
> +	ret =3D gpiod_set_value_cansleep(ctx->reset_gpio, 1);
> +	if (ret) {
> +		dev_warn(&pdev->dev, "Failed to assert reset: %d\n", ret);
> +	} else {
> +		msleep(CLKBUF_RESET_MS);
> +		pwrseq_s5300_clkbuf_write_seq(ctx, "shutdown", seq, num_regs);
> +	}

[Severity: Medium]
Does returning early when !ctx->powered leave the battery-powered clock
buffer out of low-power mode at shutdown?

If the modem is powered off before platform shutdown (for example via
slot_pwrctrl_power_off() -> pwrseq_disable() -> pwrseq_s5300_pcie_disable()
-> pwrseq_s5300_power_off()), ctx->powered is cleared without running
pwrseq_s5300_clkbuf_off_seq.  The same happens if pwrseq_s5300_power_cycle()
fails after clkbuf_on_seq and jumps to power_off.

When pwrseq_s5300_shutdown() runs afterwards, it exits early and skips
pwrseq_s5300_clkbuf_off_seq, leaving the clock buffer drawing battery power
while the device is off.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231021553.3657=
21-1-trijalsaha2012@gmail.com?part=3D3
