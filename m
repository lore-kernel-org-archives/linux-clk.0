Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329441;
	b=f3/diOd2v98f1EQj8z0q/yVkl6BzoRZhCjlQSnam4/wycWFcp7Dxw+jno4xs0jMjsVly
	 a8/e0bYxdom0o4z7In8+NvUKVbKbqsTg/5Y8gZC3hcIFGiXU/V1BBFU4c8zWu1uXe7yO/
	 4k/4RPDKCjDxNo2OdRAlIBkwKKzPmZELs5XQ3xR5pEYr/UxwOGrUW7JYinjfFP4Ck3MKh
	 0oRnTqNZoqA5NPh7HZ0EYX43VUMKxNDz9KIX9/JxY3GHIFVbLlxv1nWCQSMqpvZ1b/0fr
	 Lo8YGn+pjv1Dn5NDG0LhIXh8B3W6sEMwhi/OndFg3ogjA7+YDxZkjYBkegutA1sZa7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329441;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=37oVKcoKLBJoIZsmWi4fcKJeq0nFWSndYCL9QftLChw=;
	b=a4i8ESqscCkG2hX2glyNMDuNoKYg7iiYcY3gCjcLFIjmB7Gmz3+X3j9ofrKMkn5/opH7
	 h6PeylhbDkNodXWVWUcoAL1rV0CVYmJphnRlhBpdfOhCiVj3JN/uWbkuVLhOaXZYyFoBV
	 C3VyqANGfr4GdBkLU5Ytpy0yLbZB8Z/AJYDdzUMjyeMLd0SL+vbZfUZyBIKD/orl5IVZp
	 TLrB5xN8j+PHcFHJF8ugVLF4G+Oitb1/VrfTFtASgBmmKb96RX4RoZh62xV7Wx1BkjfCE
	 UR8Piy/PmQTeQQT5JSvMr1y3fcAYSwKFck/Bqy6Z9KaW49SbeV6AHfuYxS0vZMm/piQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZE1BD7RJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA12660A2608;
	Thu,  3 Dec 2026 20:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZE1BD7RJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A93D1F0093A;
	Thu,  3 Dec 2026 20:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796329441;
	bh=37oVKcoKLBJoIZsmWi4fcKJeq0nFWSndYCL9QftLChw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZE1BD7RJvMEVH4LeyxLim4j/B1wc2tssU1lfpfcHI7ROzx3M/zpdrGtFdLscqQr8z
	 lhZsi8bBLpbFqLTQcg69Ufs8KWCZecyY6RBCnEmRaMIskCIssQ7GsOP4ncTCOXTmg8
	 9KDf5nGi7YQGurZJeRo50wyB/Oevi7sIbIGC3h9EeUYWH1AYf+8DMGgDqToyafHUeC
	 921Pip75x64xCgnRYmZ0Ed+Y7+HqM6iLtCvhjM17fAQGGxI2iJra9PnB8xRffJ1rVS
	 cdKLvj5TtyT1kVXpMcLIHOoSoK4ZOQwVI3NewPZP4KGJIh1GxP2nzQ1UaFwBndfiO9
	 hKBkCnQu0O+bg==
Message-ID: <sashiko-outbox-248627@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/4] reset: toshiba: introduce a TC9564 reset driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Elder" <elder@riscstar.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203200948.1595470-3-elder@riscstar.com>
References: <20261203200948.1595470-1-elder@riscstar.com>
 <20261203200948.1595470-3-elder@riscstar.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 20:24:00 +0000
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
- [Medium] reset: tc9564: missing readback to flush posted PCIe write in
  reset_update()
- [Low] reset: tc9564: .name =3D KBUILD_MODNAME duplicates auxiliary
  driver name
--

commit 6f848968fe16a18419ce4578c31fdc5a7780f95e
Author: Alex Elder <elder@kernel.org>

reset: toshiba: introduce a TC9564 reset driver

This commit adds an auxiliary reset controller driver for the Toshiba TC9564
SoC, using MMIO registers mapped and passed as platform data by the TC9564
clock driver.

> diff --git a/drivers/reset/reset-tc9564.c b/drivers/reset/reset-tc9564.c
> new file mode 100644
> index 0000000000000..218be6dbbb2a3
> --- /dev/null
> +++ b/drivers/reset/reset-tc9564.c

[ ... ]

> +static int reset_update(struct reset_controller_dev *rcdev,
> +			unsigned long id, bool assert)
> +{
> +	struct tc9564_reset *reset =3D dev_get_drvdata(rcdev->dev);
> +	const struct reset_init *init =3D &reset_init[id];
> +	void __iomem *reg =3D reset->regs + init->offset;
> +	u32 mask =3D BIT(init->bit);
> +	u32 val;
> +
> +	guard(spinlock_irqsave)(&reset->lock);
> +
> +	val =3D readl(reg);
> +	if (assert)
> +		val |=3D mask;
> +	else
> +		val &=3D ~mask;
> +	writel(val, reg);
> +
> +	return 0;
> +}

[Severity: Medium]
Should reset_update() read back reg with readl() after writel() to flush the
posted PCIe write?

The reset registers are on PCIe Function 0 BAR 4, where writel() is posted.
Returning before the write reaches the hardware can shorten consumer reset
delays or let subsequent accesses to XGMAC 1 on Function 1 BAR 4 race with
the reset update.

[ ... ]

> +static struct auxiliary_driver tc9564_reset_driver =3D {
> +	.name =3D KBUILD_MODNAME,
> +	.probe =3D tc9564_reset_probe,
> +	.id_table =3D tc9564_reset_ids,
> +};
> +module_auxiliary_driver(tc9564_reset_driver);

[Severity: Low]
Does setting .name =3D KBUILD_MODNAME duplicate the auxiliary driver name?

module_auxiliary_driver() already passes KBUILD_MODNAME as the module name =
to
__auxiliary_driver_register(), which formats driver.name as "%s.%s" when
auxdrv->name is set.  This registers the driver as reset_tc9564.reset_tc9564
in sysfs and logs; omitting .name registers it as reset_tc9564.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203200948.1595=
470-1-elder@riscstar.com?part=3D2
