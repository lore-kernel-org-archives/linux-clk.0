Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970068;
	b=IHkWCUwwjCXRHqaoZRUQJ8QACIeFxMSVOmHU+zmyglUECiZwgetOLTcI220q8uAORe6n
	 r6pGflCHY3LwU1Ze+yPMEhRCc1lAYsGr6iV3sdAcA2bVMB81e2/lv0935bx+avITXoRL+
	 Ua60hSfT5cjBlYshFX2fRWSUQ6fVbgZXYFp+5117GL3CR0/Ln1iKkHy+lqDtyVJJy2UXC
	 z+GMchquO1MbeWbeB7hUlU5zcBhsw3i6QSX4O9fxoc92zFoxB5a+UmISX0w+TBQQVDI/V
	 NCf5GQ3u+UiFcur3XoeRUgpf0zslf9ucEvZHVHZFBop1oOqjoTkXmjGFVHshlpHHjjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970068;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Geu6KxGMWZrimgk1XNkTqzGu4YYKJMEjaw5egqNHmqU=;
	b=0uRbdUXANb3kmzT7XNqXdCj5w/4qCeYoXjiSfNrS+g6xxSIem3293wfX7C9mAwWk4Y2U
	 nCdAFSm9uEIzy9e48budSa3GyztfP9Sp5DECc/JpXbMqQI2Jlhx69HXULmVEgsqN40cB+
	 AK576qrrh+7B2ERyB0LFSzZezog4sMrWr4Z3zASGEj08dGq5ipo8lf0TYsqExDk5/BrHK
	 BF3lGq+Xnn/n2qTrBj3N8CSk7VlaEl8/8e7HoqCjlGW917qPU/mfXoF3wysAE1JICekNx
	 bc0boJffB9wIRnsVFqSOpo9LBCPseXBadkCB3Ll1ZvBGwitZTij7lQ2ilsF7/CnPNeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dczY7jo+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC096606A31C
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 16:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dczY7jo+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59E121F00896;
	Sun, 29 Nov 2026 16:34:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795970068;
	bh=Geu6KxGMWZrimgk1XNkTqzGu4YYKJMEjaw5egqNHmqU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dczY7jo+VCOqswu5N3BJEp+VU9yzpTHGvBSoN9+lpQFJ2d0G4OeFKVjsnqXKkehRh
	 Ale85OKfGlxBIxvIrWdrz3iocUDtwrcoFgKvoVPvEcVw7hVxlUzBw/XJncY9Gb3r5u
	 8lC8ZnPiGWPosIkR3Lizn7Iov/FLroDvrpeGbdn0gFoGdl6eMmN2dVqciostVt8YM3
	 dFgBIFYn+lrtc+SxM0LI9swMUaJltGiAsox9IYWRGK8wub//Vq5uOwhQHp48pvB0oY
	 VNLiineG465uvwJIbNV/O5tfGdgWs4o/frd7FcukJZpQxqy8atGTp/+8mwFEfGAAkl
	 rWZmNU4EFgKeQ==
Message-ID: <sashiko-outbox-239796@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] clk: qcom: kpss-xcc: Fix potential use-after-free
 on unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261130-7242f82796-u09-1@mail.sdu.edu.cn>
References: <20261130-7242f82796-u09-0@mail.sdu.edu.cn>
 <20261130-7242f82796-u09-1@mail.sdu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 16:34:27 +0000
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
- [Low] clk: qcom: kpss-xcc: prefer devm_of_clk_add_hw_provider() over
  manual .remove
--

commit 1a6b29b537b5fcd215d2bf131f69a050eb457d4d
Author: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

clk: qcom: kpss-xcc: Fix potential use-after-free on unbind

This commit adds a platform driver remove callback to unregister the OF
clock provider when the kpss-xcc device is unbound.

> diff --git a/drivers/clk/qcom/kpss-xcc.c b/drivers/clk/qcom/kpss-xcc.c
> index 97bfb21a5e5ea..568a290551dbc 100644
> --- a/drivers/clk/qcom/kpss-xcc.c
> +++ b/drivers/clk/qcom/kpss-xcc.c
> @@ -60,8 +60,14 @@ static int kpss_xcc_driver_probe(struct platform_devic=
e *pdev)
>  	return of_clk_add_hw_provider(dev->of_node, of_clk_hw_simple_get, hw);
>  }
> =20
> +static void kpss_xcc_driver_remove(struct platform_device *pdev)
> +{
> +	of_clk_del_provider(pdev->dev.of_node);
> +}
> +
>  static struct platform_driver kpss_xcc_driver =3D {
>  	.probe =3D kpss_xcc_driver_probe,
> +	.remove =3D kpss_xcc_driver_remove,
>  	.driver =3D {
>  		.name =3D "kpss-xcc",
>  		.of_match_table =3D kpss_xcc_match_table,

[Severity: Low]
This isn't a bug, but since kpss_xcc_driver_probe() already manages its
other resources via devres, could it call
devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, hw) instead of
adding a manual kpss_xcc_driver_remove() callback?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-7242f82796=
-u09-0@mail.sdu.edu.cn?part=3D1
