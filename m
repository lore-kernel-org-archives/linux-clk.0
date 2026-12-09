Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823204;
	b=yxvMaN+sjogEFXP7FWOz8pad3cEGosLKjvfSckkT/crxFGUjLcd5dFRpRADNsd7fMt5f
	 WWoQzuQDyQJb9HvVuGjnNgzoGtJ7hw2h3jQDvEQItvPmlB2s81wbC6BzoOz2f0YtedZew
	 DWON9TEVd2RvEOO9MIu8Fp4rESjXeCeNh4laKfCeBDR2Qtha1XJjpcFmX9BPoZ86qXEYm
	 6ve0mkICUH6l4j42qCF4F8gB3DmeMgVJLQJCBpEJC3htVxJjtX/JqvQnUyZEM4W8AfPXM
	 WHlX9wj7Ct5lRxzm7k32pkJjuWGoMAiXm6Mjp5pRJ67nNuH9MQRNwvI5sjfVLCPl+XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823204;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XQUUfYowhPcvoqkwJuGYFI6OJNz0FcFKhYLx6LLuT8w=;
	b=DOwh8E2yJq0MZxOeSjfSef+QMr2u266KjpkQBWwCbEHq6Lhi63Y6br3PaFuWFf2FpLwF
	 Z4lXGukIMDx5Y+gif8pLJGk3OKvQhGLALHEf7G/CPpvuOVU+7Slf2R2DshzixV3/SzUx2
	 0Ms7iq2aIXP3Ss/WrM6y5APWnDPno0AgC1DMSKL7Pw2B1ytJqAkK451MHW36qDfa3a5uD
	 +Omk8WOZiMEQqCpI3t8jsjUFHsBGIdDcDYWtOHnZOBLTwIFcZgNKm3rfWPMv7FelOz3zn
	 sEE/LWjh9+ghV5SUwJVtsRHFexHVNCW4KLFNZpWWsMR4VA2joH9QjThte4GineOG/hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGbUIfzG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48D34606A682;
	Wed,  9 Dec 2026 13:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGbUIfzG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B2E21F00936;
	Wed,  9 Dec 2026 13:33:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823203;
	bh=XQUUfYowhPcvoqkwJuGYFI6OJNz0FcFKhYLx6LLuT8w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MGbUIfzGOixEyjXa+p/Vx3SEU5Qk4lJCbFEOvKCaBrqY7FGTWh1J9NgC63vX3kJmJ
	 Gi8jZEBqVpThl+6rXAgtdRMYoOLKUVLFx8c5NEXudDWtY8JIFrSZRUios7hIDx2J4P
	 GPCTjI3j2D98vtupi5YV1hSC5nDFd54V2FwjvrGtQY/yzyJ/0+7Ig7nDPojArJss/E
	 ZxZpGHbfZ90j8kEfGu5QWbF3OyUMgAqs9KyYyWjptPf4ZuemNdhYM2LWBmOxuZhH8K
	 Jy0JYnYpXN90QqlfaJ7Nfj4uBV/9rwjti/N3ounVIy+/jDxIdqEm658It7Fs5r68qz
	 /Uu31FgJdUiJA==
Message-ID: <sashiko-outbox-258812@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/4] clk: toshiba: introduce a TC9564 clock driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Elder" <elder@riscstar.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209132001.1163105-4-elder@riscstar.com>
References: <20261209132001.1163105-1-elder@riscstar.com>
 <20261209132001.1163105-4-elder@riscstar.com>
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
Date: Wed, 09 Dec 2026 13:33:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] clk: tc9564: uninitialized adev and UAF in
  tc9564_reset_auxdev_create()
- [Medium] clk: tc9564: leak of parent clk reference in pll_register()
--

commit ec2143b74bdc0d4a9cbc79447e7978bcf2432968
Author: Alex Elder <elder@kernel.org>

clk: toshiba: introduce a TC9564 clock driver

This commit adds a platform driver for the Toshiba TC9564 clock controller,
registering its PLL, fixed-rate clocks, and gate clocks, and creating an
auxiliary device for the embedded reset controller.

> diff --git a/drivers/clk/clk-tc9564.c b/drivers/clk/clk-tc9564.c
> new file mode 100644
> index 0000000000000..b9c0bcb0d92ef
> --- /dev/null
> +++ b/drivers/clk/clk-tc9564.c
> @@ -0,0 +1,341 @@

[ ... ]

> +/* Initialize the PLL (parent is the input oscillator) */
> +static struct clk_hw *pll_register(struct device *dev)
> +{
> +	const char *name __free(kfree) =3D clock_name_alloc(dev, "pll");
> +	struct clk *parent;
> +
> +	if (!name)
> +		return ERR_PTR(-ENOMEM);
> +
> +	/*
> +	 * Since we're looking up by devicetree index, we can't be sure the
> +	 * parent clock is registered yet (it might be an orphan).  If we
> +	 * look up the parent clock first we can proceed safely (we'll get
> +	 * -EPROBE_DEFER if it's not ready).
> +	 */
> +	parent =3D of_clk_get(dev_of_node(dev), 0);
> +	if (IS_ERR(parent))
> +		return ERR_CAST(parent);
> +
> +	/* We assume the oscillator runs at 25 MHz, so make sure that's true */
> +	if (clk_get_rate(parent) !=3D 25000000)
> +		return ERR_PTR(-EINVAL);
> +	clk_put(parent);

[Severity: Medium]
Does this error path leak the parent clock reference from of_clk_get()?
When the oscillator rate is not 25 MHz, the early return skips
clk_put(parent), leaking the struct clk and its parent clock provider
reference.

[ ... ]

> +static void reset_adev_id_free(void *data)
> +{
> +	struct auxiliary_device *adev =3D data;
> +
> +	ida_free(&reset_ids, adev->id);
> +}
> +
> +/* Create the TC9564 reset auxiliary device; called by probe */
> +static int tc9564_reset_auxdev_create(struct device *dev, void __iomem *=
regs)
> +{
> +	struct tc9564_aux_data *aux_data;
> +	struct auxiliary_device *adev;
> +	int ret;
> +	int id;
> +
> +	aux_data =3D devm_kzalloc_obj(dev, *aux_data);
> +	if (!aux_data)
> +		return -ENOMEM;
> +	aux_data->regs =3D regs;
> +
> +	id =3D ida_alloc(&reset_ids, GFP_KERNEL);
> +	if (id < 0)
> +		return dev_err_probe(dev, id, "failed to get reset id\n");
> +
> +	ret =3D devm_add_action_or_reset(dev, reset_adev_id_free, adev);
> +	if (ret)
> +		return ret;
> +
> +	adev =3D __devm_auxiliary_device_create(dev, TC9564_CLK_MODNAME,
> +					      TC9564_RESET_DEV_NAME,
> +					      aux_data, id);
> +
> +	return adev ? 0 : -ENOMEM;
> +}

[Severity: High]
Does devm_add_action_or_reset() pass an uninitialized adev pointer here?
adev is not assigned until __devm_auxiliary_device_create() is called
afterward, so reset_adev_id_free() will dereference an uninitialized
pointer on probe unwind or driver removal and crash the kernel.

Even if adev were initialized, __devm_auxiliary_device_create() registers
auxiliary_device_destroy() after reset_adev_id_free().  Because devres
runs actions in reverse order, auxiliary_device_destroy() frees auxdev
before reset_adev_id_free() reads adev->id, causing a use-after-free.
Passing the allocated id directly (for example via aux_data or
(void *)(unsigned long)id) avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209132001.1163=
105-1-elder@riscstar.com?part=3D3
