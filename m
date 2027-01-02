Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899026;
	b=PpYaBzNp753d5mh8QiP7GyEknhWqDLkn7lHVKtkcipF5vqWhc8ay9kedHbDaB5DR09Zf
	 QlRa9e7ijTl8ZdWQbxB7WyNgBbgAVeWjXuGyFoO7F/opBJ0wBPoBbdGL/Zyu5Zt2cAGUf
	 0UKJiO+iwsIwJkLmDO9v8VSnC1cFi97lhElHfIf0LVpR//v4fkRL/DvoTybKLt6Pw9O5R
	 etIQIpZ8eTjxh01akLOLA5rtRj/B8oxriYDZeWzxbDN+6jMbCfoiiR7I3JmKRYOVgditS
	 y7+hGciWKa214DhDWOb9jIaLO+74BwYLhtnUKa60hoo6yFtpJNS3BuEe9Bnlb89YDFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899026;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=woZ/I30Ac733ZFMd0hkaPBhb/rxaD3QXGT+1xAeyiJE=;
	b=u7TyQElNMrGiWLX5+i9i9AAweNqubY4Lubu40j3KI3UHElPwybAhFeSIG1Rqo2e8usTE
	 Hob3c5/GQieEsmuEfkzP5niijm0kD4Tu+5ktuvrj6hER4Us+9jtjEAaBpMBDJcgTwW+aB
	 3PUtjtLpjoHsLzDXJGPpmJ5Osi3Yu/DGRKJYyPEtR7P5W/mExVgAntZpCHKBw8RMKjcvU
	 WpoLFD0KQw+NKvZnBHAeRxciRzkG2uqLoLWxs0MartVkgWTM9mQFu4oAlH224ilzy/FgB
	 c7Vu2Ga+HQ7LQh5WBkwqxi0lOk/saU5MhAj+jK/oelkZ2rBhAFRwjuqZnr6v+aOqfYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6F0mNxi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E183606A683;
	Sat,  2 Jan 2027 14:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6F0mNxi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA1C81F000CA;
	Sat,  2 Jan 2027 14:10:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798899026;
	bh=woZ/I30Ac733ZFMd0hkaPBhb/rxaD3QXGT+1xAeyiJE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k6F0mNxiAxNW20jJ4gKMMMvoD+9QbqYQC1cgyLeZB0P0wkB9N/MC7bNg+Y+edUimu
	 yOP0xp+3C6/0V9Y/WLaLHqpaJGYLjn1/EQ/gnixbm66Y9GPFq1qpzhxbufT2itsmb2
	 Sc6lAR5Z8pC3TCSKMtx22mRJBbfUF1yJgB9Obf21banvyttUiry22RsQPM8REd2j0G
	 4C+0QWp7RzRIVCvYBuc+PWeK4q7GTlHsM+d9BkCpgEPI4qBNQkglNNygYc/imC77Jw
	 1cJ2ygtbBwQwPRKGcx6GjlMNmxxgRHLzOaRKdu2pLjLigcLjuauJ1ikZv4UjnThhQj
	 YI21Q3J4kOH1A==
Message-ID: <sashiko-outbox-295502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/7] mfd: bcmbca-pmb: Add BCM47622 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ho Jie Feng" <hjf3108@gmail.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20270102140417.1204477-3-hjf3108@gmail.com>
References: <20270102140417.1204477-1-hjf3108@gmail.com>
 <20270102140417.1204477-3-hjf3108@gmail.com>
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
Date: Sat, 02 Jan 2027 14:10:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mfd: bcmbca-pmb: avoid passing mfd_cell arrays via
  of_device_id.data
--

commit 939df8ee4d166d47627cbba1470868bebf53ffae
Author: Ho Jie Feng <hjf3108@gmail.com>

mfd: bcmbca-pmb: Add BCM47622 support

This commit adds BCM47622 support to the BCMBCA PMC3 PMB MFD driver by
moving the MFD cell arrays into of_device_id match data and adding a
compatible entry for BCM47622.

> diff --git a/drivers/mfd/bcmbca_pmc3_pmb.c b/drivers/mfd/bcmbca_pmc3_pmb.c
> index c49bf3de8d481..f25b6b8bfc2d8 100644
> --- a/drivers/mfd/bcmbca_pmc3_pmb.c
> +++ b/drivers/mfd/bcmbca_pmc3_pmb.c

[ ... ]

> +struct bcmbca_pmb_data {
> +	const struct mfd_cell *cells;
> +	unsigned int num_cells;
> +};
> +
> +static const struct bcmbca_pmb_data bcm6846_pmb_data =3D {
> +	.cells =3D bcm6846_pmb_cells,
> +	.num_cells =3D ARRAY_SIZE(bcm6846_pmb_cells),
> +};
> +
> +static const struct bcmbca_pmb_data bcm47622_pmb_data =3D {
> +	.cells =3D bcm47622_pmb_cells,
> +	.num_cells =3D ARRAY_SIZE(bcm47622_pmb_cells),
> +};

[ ... ]

> @@ -272,7 +303,8 @@ static int bcmbca_pmb_probe(struct platform_device *p=
dev)
>  }
> =20
>  static const struct of_device_id bcmbca_pmb_match[] =3D {
> -	{ .compatible =3D "brcm,bcm6846-pmb" },
> +	{ .compatible =3D "brcm,bcm47622-pmb", .data =3D &bcm47622_pmb_data },
> +	{ .compatible =3D "brcm,bcm6846-pmb", .data =3D &bcm6846_pmb_data },
>  	{ }
>  };
>  MODULE_DEVICE_TABLE(of, bcmbca_pmb_match);

[Severity: Low]
Should bcmbca_pmb_match[].data store an enum or integer chip ID instead
of pointers to struct bcmbca_pmb_data?

MFD convention for new code avoids passing struct mfd_cell arrays
through of_device_id.data.  Storing a chip ID in .data and selecting
bcm6846_pmb_cells or bcm47622_pmb_cells with a switch in
bcmbca_pmb_probe() avoids the wrapper structs and matches subsystem
expectations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102140417.1204=
477-1-hjf3108@gmail.com?part=3D2
