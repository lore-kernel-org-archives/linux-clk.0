Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429688;
	b=QSS17TL2bF3G+Icg8HArvsJs7CbP0vqyhKyfwSTgxNpXkom6XWdCrUWIIkXpL+bmbvZs
	 5AympUF4P2i8AT85U4jZBCo2GZEOYO7OBS3uOp6RymiUh86kzNDpYkHLO/oqUHuubN5Hq
	 h1mZISrhTARqKIRrp7VMf88TPzkX3x6QC4FsfGiovYAeC/jqdEiXJU3k5XR+ZBEyZJDtL
	 tO4yB4JOtD+s1XlNNr0vC3ZILM+jkCsvbrXiu+UFKcJLxf4wSjX2Qbmv8fujU6ZyynPFO
	 G6M2+HeKZZp0wRe9VZSbcu+Z0kBAYFJzcAkcgbFGoQNAMygQjxfgjMbqOVNu6Pa8ewg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429688;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8BQlVtn0eNFrjc9g7mopKYg8mQKeS+G+gMOUi8uwOEM=;
	b=G6tro8QtNh/3fKkwOb9EtO4mROUxf+X04bPxEirdC6ruOJsQnVWimVVTGd7TJ0ckKWhO
	 PXlMBclyznGIyiHdZZz5MiPokGokgL4wAxq/JypEx2/xAykDNFVvUv1jUbTvlfV3d7XI3
	 bjxYjFKi2DOuC976QVJ3cbASj+G/rrrbeS0OdVDb6/wlSF3h8GsdmnQIQr/v2wfB9M88s
	 ev1EUTx/DDoipzniwm11vZOvYizpjhyNlGo1k/gm7SMn+C3Cmwk46s2zZ9Zy4uIdkDwkM
	 Z82WfeagGAtayb70OO+R7gyu4cOh55Pco8I0/ZlnO+umDJQlzrDxO0DdQwpB0USuQaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1RpZghC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BF6606A31D
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 14:01:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1RpZghC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BBD61F00936;
	Wed, 16 Dec 2026 14:01:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429687;
	bh=8BQlVtn0eNFrjc9g7mopKYg8mQKeS+G+gMOUi8uwOEM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j1RpZghCLMTxHRbSuu+PS68o8UO3djp9TK5n+Silkyvv5451dXyz+ZR0mLv4QapgY
	 Nqz3GrYR/cm+FryW6x2wJx8SPmTEMd/hR5uDOVDLlFvO8SS39z3jbhocWNYOEj1uTW
	 pngoqmWAMsagzppvQwsKvKi7HJFHESC6q9xSUb2BxmPEg3hCiUsmWB/aWX9g0M37hY
	 TAX7ZJIgKOVM4K6rxyj2wY0rq2Z/MI1dkiILYoX0VdbOClhNogsQyawgPzRjRIbJz/
	 6drpfU0dXHY8xqcwlkdMZ4w/1QDWl5jZzuGG0X4ovFjuQgurl2qAUlPJrl918vw44T
	 B6Ls2Bd675TYA==
Message-ID: <sashiko-outbox-273142@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: hisilicon: Release the Hi3660 stub clock mailbox
 channel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minwoo Choi" <binast.c@proton.me>
Cc: =?utf-8?b?bGludXgtY2xrQHZnZXIua2VybmVsLm9yZw==?= <linux-clk@vger.kernel.org>
In-Reply-To: <UYXNgzb_eVHtPrpHNW9-qQIuWT5GDw1P7RKkpmSPO46m-f5M0pZsTbNjNyXKkx9g2NiVmSZ8yRHahrLoTJbowQBPG4O3EEt5tUYSTnXyzvQ=@proton.me>
References: <UYXNgzb_eVHtPrpHNW9-qQIuWT5GDw1P7RKkpmSPO46m-f5M0pZsTbNjNyXKkx9g2NiVmSZ8yRHahrLoTJbowQBPG4O3EEt5tUYSTnXyzvQ=@proton.me>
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
Date: Wed, 16 Dec 2026 14:01:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: hisilicon: NULL dereference in __clk_register() on
  rebind or re-probe
--

commit a78bd402eea9f653160561efef2773230e7c143f
Author: Minwoo Choi <binast.c@proton.me>

clk: hisilicon: Release the Hi3660 stub clock mailbox channel

This commit registers a devm action in hi3660_stub_clk_probe() to call
mbox_free_channel() on probe failure or device removal.

> diff --git a/drivers/clk/hisilicon/clk-hi3660-stub.c b/drivers/clk/hisili=
con/clk-hi3660-stub.c
> index d28118f4cfb84..abecafee5a81e 100644
> --- a/drivers/clk/hisilicon/clk-hi3660-stub.c
> +++ b/drivers/clk/hisilicon/clk-hi3660-stub.c

[ ... ]

> @@ -128,6 +133,11 @@ static int hi3660_stub_clk_probe(struct platform_dev=
ice *pdev)
>  	if (IS_ERR(stub_clk_chan.mbox))
>  		return PTR_ERR(stub_clk_chan.mbox);
> =20
> +	ret =3D devm_add_action_or_reset(dev, hi3660_stub_clk_release_channel,
> +				       stub_clk_chan.mbox);
> +	if (ret)
> +		return ret;
> +
>  	freq_reg =3D devm_platform_ioremap_resource(pdev, 0);
>  	if (IS_ERR(freq_reg))
>  		return PTR_ERR(freq_reg);

[Severity: Medium]
Can releasing the mailbox channel now trigger a NULL pointer dereference on
hi3660_stub_clks[i].hw.init if the device is unbound and rebound?

hi3660_stub_clks is a file-scope static array whose hw.init pointers are
only populated at compile time via DEFINE_CLK_STUB().  On the first probe,
devm_clk_hw_register() -> __clk_register() sets hw->init =3D NULL.

Previously, stub_clk_chan.mbox stayed bound, so __mbox_bind_client()
failed any rebind with -EBUSY before clock registration.  Without
.suppress_bind_attrs =3D true, sysfs unbind and bind now reaches
devm_clk_hw_register() and crashes on init->name in __clk_register().

Allocating per-probe clock state or reinitializing hw.init before calling
devm_clk_hw_register() (as in drivers/clk/hisilicon/clk-hi6220-stub.c)
would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/UYXNgzb_eVHtPrpHNW9=
-qQIuWT5GDw1P7RKkpmSPO46m-f5M0pZsTbNjNyXKkx9g2NiVmSZ8yRHahrLoTJbowQBPG4O3EE=
t5tUYSTnXyzvQ=3D@proton.me?part=3D1
