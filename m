Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992998;
	b=L5eE/7gUpuUe53mWrIccbh5UGQAy28NBsY+rjuA+uywwrTaTVppKAt+3SMcHjeNKrEYB
	 ea3IXsTaNH5I8DjwkCa/etr+nYU67ASwlenydL59KYaQhMM+z9DmSBJuFTpJyt+p5+wFu
	 6utWo7/gnofuArVDuPFOha3LsZOWlHBGLYvD9zJSdAEzNofL9/n3NoSbdcv9SODhPuaEM
	 dNn+jMpl5XseaZtcU5c/RJfYYSLDfVz7qnuNN51FOe7SZXDddxCypLhc/aIHeTxHfZ+zo
	 NJSiyfI9bd73IDGUI6tMv6SriKQHSbB9VdPe0AbUBk7h9vRumvs+ng4A9dj/upE0Oyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992998;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MgTunn6OetlB6cI2H0n38DJDbuHHFi0W1dsGTx+XS0k=;
	b=LwvL3xAUj7YmYKTkAw0EA1dYggcfQ5YgVookVoyyXVzl744wsHc++ZGMZK8e6yun22EZ
	 pI1V2gRQxQIYm92UpstjWMnb0ddo5IVgRpc1MQZSRcJ7Vfn3sotY/N/yRsMTm9ztHcZW9
	 iuRy632nx+YvUPCx7UjDQ74zGgnBayl2ZLrHP5m7tI+kqgRFnJH/Zee+9Dx2MJM+LE1lK
	 zK/sYw8a8/fmaeKB+M8ILzzj4CUQ48aHf/PvJmvluscxyz8ObY52TxkIZiSzZOkRayblx
	 +7KeVQMAPel0JT/Omrru/on/NZZN6vL9dT63gAguVRVH8MHs8D0Ib6TfqauwFUkn6Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnSsQrwO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F81606A32E
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 12:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnSsQrwO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A33671F0092B;
	Fri, 11 Dec 2026 12:43:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796992997;
	bh=MgTunn6OetlB6cI2H0n38DJDbuHHFi0W1dsGTx+XS0k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nnSsQrwO4wE2EeJknScYL1WtCcIQXrnDZwOms1437uCvU7sscqu+20wSSPSAkAyHr
	 wWezjpiaZeiisO53VBEg1jSBMnFkFSCX2cfcruVQoSu5Ulhbr3iftNmwzMu+MsuThs
	 NECAkBOy35mMPuHXuJKwf45fMypsLh2Xd2EWP5gkVpIbUExFQlTGULF59mFSgW2H18
	 s1piT6OH7o3QgQk/OPcIUjWOvLeQ/I2wGekSL59e8+lHZw/3ZLj0OZMoxVx6UWBsG8
	 fiaB0z0Gvn+q53KxlzRnhNhWQccdRUCBqPvKNSi3lylEWfCa+K4JlJWZz0ANDyVHY8
	 8i02gO6tztaJA==
Message-ID: <sashiko-outbox-263422@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 4/4] clk: Search clocks of ACPI device with its
 companion device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Cercueil" <paul.cercueil@bootlin.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261211122620.106367-5-paul.cercueil@bootlin.com>
References: <20261211122620.106367-1-paul.cercueil@bootlin.com>
 <20261211122620.106367-5-paul.cercueil@bootlin.com>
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
Date: Fri, 11 Dec 2026 12:43:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: unguarded strcmp() on NULL dev_id in clk_find_hw()
--

commit 816b43b9c959c34c99622c362215b520fcd4fe5a
Author: Paul Cercueil <paul.cercueil@bootlin.com>

clk: Search clocks of ACPI device with its companion device

This commit updates clk_find_hw() to also pass the ACPI companion device
name as alt_dev_id to clk_find(), and skips wildcard con_id entries when
requesting "acpi-clk*" clocks.

> diff --git a/drivers/clk/clkdev.c b/drivers/clk/clkdev.c
> index 8e0afe03f7be9..acc5af8e8dab3 100644
> --- a/drivers/clk/clkdev.c
> +++ b/drivers/clk/clkdev.c

[ ... ]

> @@ -78,11 +86,18 @@ static struct clk_lookup *clk_find(const char *dev_id=
, const char *alt_dev_id,
> =20
>  struct clk_hw *clk_find_hw(struct device *dev, const char *dev_id, const=
 char *con_id)
>  {
> -	struct clk_lookup *cl;
>  	struct clk_hw *hw =3D ERR_PTR(-ENOENT);
> +	const char *alt_dev_id =3D NULL;
> +	struct clk_lookup *cl;
> +
> +	if (dev && has_acpi_companion(dev)) {
> +		alt_dev_id =3D acpi_dev_name(ACPI_COMPANION(dev));
> +		if (!strcmp(dev_id, alt_dev_id))
> +			alt_dev_id =3D NULL;
> +	}

[Severity: Medium]
Can strcmp(dev_id, alt_dev_id) cause a NULL pointer dereference when
dev_id is NULL?

clk_get() passes dev_name(dev) as dev_id, which can be NULL even when dev
has an ACPI companion.

For example, amba_device_initialize() ignores dev_set_name() failures, so
amba_handler_attach() -> amba_device_add() can reach amba_read_periphid()
-> amba_get_enable_pclk() -> clk_get() before device_add() validates the
device name.

Guarding the comparison with dev_id && alt_dev_id avoids the crash and
lets clk_find() handle a NULL dev_id as before.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211122620.1063=
67-1-paul.cercueil@bootlin.com?part=3D4
