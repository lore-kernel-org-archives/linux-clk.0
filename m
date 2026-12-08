Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755410;
	b=oP+GH+nguQ5rEfyW/Bkxiqlnpv7NxyTqGiXB4xw+F9SY7VOYvg77FaR9GYEClKuzPIuG
	 GSyMQxpV1D7BcidZMKi9yIiyBB/iR2H1d/UKcxwEr1dGIEf6SfpGUKH1jvO0J1zDZeC+h
	 lK2Pmh1T+aeJaqFfr7rIUzIRefrTZyPmNbjJfJq1OBYCu1CrvQwT3JVsjcTJ1cW+EJW01
	 DRwh/G2lj8l+UPmrZm1YTw3XI5dg8QiSGBodqy5jXgB9PeqBIbCtjP8VwRl1Wn5Zf2N93
	 T0Jrlu8xMbfm7JkwwADA1vMncA6SbVfE0bbUnn/plmMPMesN1ytVs8u6sXhOgg0P+xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755410;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bLLSihsP0WO20mqMv++1CwBr3ihOBd/ySptP8CpqBQE=;
	b=bkJfdzIMeo/yGeNe1OfdAE3JerJILV4S0LdrNDv16ixpBiYGbZil1sCeD0hZIHrej7tn
	 hlgDMvXJRr3k6ThkLXv15OazNatiRK1NlsoJZuAimDFL2pgg+x/Z+WR+yOKWZ/PDL9C5/
	 Gn+2dhavJ+pJzFCZdCOXCeuWmcyrmqyz4CDOy8BY0N0/lBWu80MmM+2ytPeNauJaonRKW
	 Zlv915UeGLGXWkaq4X35lnygu37Ne2ZEvzeF7g00z84guK7aaOfDTc6yxiLq5CPtsd/iC
	 yO9Uv8YH5oe+kU4jQ7qwQB050/7qKiz8auQAN/DwE6XT8wXL/S+TyJDw/K0Eihdbmrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSxuwc9n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4DD606A699;
	Tue,  8 Dec 2026 18:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSxuwc9n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D7411F00A13;
	Tue,  8 Dec 2026 18:43:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755409;
	bh=bLLSihsP0WO20mqMv++1CwBr3ihOBd/ySptP8CpqBQE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mSxuwc9nXyE7H+9HLaGHNJQElgP5+yvStqYKTCCxm5atUQmqjfHGrmOREbDTEVitU
	 VCM1YMBdtcEde4kOQ0E5Z/0DQtQQUiH1fB59Iio31w8z1wBCSR6OgK71CNdOjHhsfh
	 pKUgUvSOHtYDXs+Bd4qtNltiD60RlsrfwZszTvls2snzwaP9/2Q1hP6ARWM5voC3Th
	 Ydv+W5y1EZF+JDLC2NVlyK+QNBx/K/2AAjuWR+6qa4xso7KbOBtVfBW/yluvweCrKE
	 DnatIPYST2yzMZ+1z80PvtrntbdCjLDxY6OI/78Dh8ELngJTwj7nGR7w6mklJZZbNn
	 xf/ckEFbjhU/A==
Message-ID: <sashiko-outbox-257266@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 5/6] pinctrl: Add Cortina Systems CS7542 pin
 multiplexer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-cs7542-syscon-v7-5-94bc3b586968@gmail.com>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
 <20261208-cs7542-syscon-v7-5-94bc3b586968@gmail.com>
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
Date: Tue, 08 Dec 2026 18:43:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pinctrl: cs7542: unchecked dev->of_node deref in
  cs7542_pinctrl_probe()
--

commit 047bb723a820cbaaddda46c240a08c06ee68bb2d
Author: Fil Dunsky <filipp.dunsky@gmail.com>

pinctrl: Add Cortina Systems CS7542 pin multiplexer

This commit adds a pinctrl driver for the Cortina Systems CS7542 SoC,
supporting GPIO muxing on 160 pins and UART muxing on pins 72 through 77
via the parent syscon regmap.

> diff --git a/drivers/pinctrl/pinctrl-cs7542.c b/drivers/pinctrl/pinctrl-c=
s7542.c
> new file mode 100644
> index 0000000000000..748682675cdee
> --- /dev/null
> +++ b/drivers/pinctrl/pinctrl-cs7542.c

[ ... ]

> +static int cs7542_pinctrl_probe(struct platform_device *pdev)
> +{
> +	struct device *dev =3D &pdev->dev;
> +	struct cs7542_pinctrl *pctl;
> +	struct pinctrl_dev *pctldev;
> +	unsigned int i;
> +	int ret;
> +
> +	pctl =3D devm_kzalloc(dev, sizeof(*pctl), GFP_KERNEL);
> +	if (!pctl)
> +		return -ENOMEM;
> +
> +	pctl->map =3D syscon_node_to_regmap(dev->of_node->parent);
> +	if (IS_ERR(pctl->map))
> +		return dev_err_probe(dev, PTR_ERR(pctl->map), "cannot get global regma=
p\n");

[Severity: Medium]
Can dev->of_node be NULL here?  Because cs7542_pinctrl_driver is a platform
driver without suppress_bind_attrs, platform_match() can bind it to a non-OF
platform device via sysfs driver_override, causing a NULL pointer dereferen=
ce
when reading dev->of_node->parent.

Reading dev->of_node->parent directly also skips of_get_parent() refcounting
and locking, and passes NULL to syscon_node_to_regmap() when there is no
parent, returning -EPROBE_DEFER instead of -ENODEV.  Using of_get_parent(),
returning -ENODEV on NULL, and releasing the node avoids all of these.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-cs7542-sys=
con-v7-0-94bc3b586968@gmail.com?part=3D5
