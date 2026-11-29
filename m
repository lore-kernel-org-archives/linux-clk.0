Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795917518;
	b=hxHtv6NZVfOD3dzoeuIAQr1Jgd1zZk7tNMFTR7f0Palwv7013GTD/pATB26A2X8kOF1m
	 M4/ZyZJ8mSkbJRxMz4YpBBh7JN3AglEaXVC1oT4zdJ2bXb5kceIQSWnmFpG+subYeDsOb
	 bIygQmNRL3zzKtraLTKTSHrzpKbeaDXW2WWAXa6jVJ7WU5YtytnvofSE8FaR3vO0dy8LT
	 ppUoGsQpbeT6W49n/4q+S4J+UFMBrUWPkMsTYndAZt3EMOzFIGjZ455NzrfcnxaUX+gY4
	 CeGRXDI1tXeiNi7PEx8/cIDdl+0E1s+Tjo1a5uvcrissqF6xhnRRL/l/xLXiZT2gE2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795917518;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8BJskFauxMgkGYjBYfyhnCEEwYyZydl6NxD6JMLUluI=;
	b=zR3AFP3a8iWvOCn7TMyrYQkat0bZ1MvCUFMbNHhO/HvWGKhYe2vG6P0uczOejzguq1r+
	 WxJMIJvtNtBMNtLRO5LEoT0YX1Bl8A44z2he2PnO6KDTsAH+mnnWzHYuRnfaq2XerWyWr
	 WQyqEXXcDnKIRDyEd92vkxNv7gE88dOJfg3eP74N67m+WocOzLYF5HZtoSIMJlja8hIbB
	 dKNS+H8Ys4t0tSubOSG6x7Tewgrb42EHv53XBSOQwFtz2wLuVVHS5EgwmiJ8SaAhHAX/c
	 7aFWGYbHl2Dl0BxGLYI3Rci7pjze5oV41YgW/eHyy2tJaVZrnHroStKJ+an9WrA+wdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkkF6P3y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA8D3606A323;
	Sun, 29 Nov 2026 01:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkkF6P3y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CB041F000C1;
	Sun, 29 Nov 2026 01:58:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795917518;
	bh=8BJskFauxMgkGYjBYfyhnCEEwYyZydl6NxD6JMLUluI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hkkF6P3y5wXKGnUjYT2tQB0b8Tz4byc+J2cg+mbgq9QCv7lBaQ5wTjv5rq5OpiNMq
	 JlOMlp3PQHPE3ztxmMZp2HxrOKrx3JfOZF2UVcxaWxT3lL4jcx9wU+2MFiSOHgF/hg
	 6fJXGDcl92vdvlGYIbSarcN4rabWkq6FIqZQRmXbVKI2EmIEf8Ta0v4hNVdodO4ntR
	 OoZ1eb/ukwOdFT1JEWcT7+PIidU0/agIzNnh0CbyzYjOUBY7rqj7iRHDqOr7P0cYWO
	 4ybTzZfwRy54AxFjBU7DV9SyKp6udTcSQCCGjx3gptOVBAfKP2i6qWTrkHQlIWAxY8
	 +UVDdaaD1RSsQ==
Message-ID: <sashiko-outbox-239254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH linux-next 04/33] clk: mediatek: Pass node to
 of_platform_populate() in common probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akari Tsuyukusa" <akkun11.open@gmail.com>
Cc: =?utf-8?b?b3BlbiBsaXN0Ok1FRElBVEVLIENMT0NLIERSSVZFUlM=?= <linux-clk@vger.kernel.org>,
 =?utf-8?b?b3BlbiBsaXN0Ok9QRU4gRklSTVdBUkUgQU5EIEZMQVRURU5FRCBERVZJQ0Ug?=
 =?utf-8?b?VFJFRSBCSU5ESU5HUw==?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261129014745.3375923-5-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
 <20261129014745.3375923-5-akkun11.open@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 01:58:37 +0000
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
- [Medium] clk: mediatek: of_platform_depopulate() no-op when
  pdev->dev.of_node is NULL
--

commit a3e0585e6d66978fbbd84397fc5dd089c06d0bac
Author: Akari Tsuyukusa <akkun11.open@gmail.com>

clk: mediatek: Pass node to of_platform_populate() in common probe

This commit updates __mtk_clk_simple_probe() to pass the node parameter
instead of pdev->dev.of_node to of_platform_populate().

> diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mt=
k.c
> index ab1adcb0085ff..604d3a7d21b00 100644
> --- a/drivers/clk/mediatek/clk-mtk.c
> +++ b/drivers/clk/mediatek/clk-mtk.c
> @@ -612,8 +612,7 @@ static int __mtk_clk_simple_probe(struct platform_dev=
ice *pdev,
>  	}
> =20
>  	if (mcd->populate_children) {
> -		r =3D of_platform_populate(pdev->dev.of_node, NULL, NULL,
> -					 &pdev->dev);
> +		r =3D of_platform_populate(node, NULL, NULL, &pdev->dev);
>  		if (r) {
>  			of_platform_depopulate(&pdev->dev);
>  			goto unregister_provider;

[Severity: Medium]
When probed via mtk_clk_pdev_probe(), does of_platform_depopulate(&pdev->de=
v)
here and in __mtk_clk_simple_remove() become a no-op and leak the populated
child platform devices?

of_platform_populate() sets OF_POPULATED_BUS on node
(pdev->dev.parent->of_node) while parenting the child devices to &pdev->dev,
where pdev->dev.of_node is NULL:

drivers/of/platform.c:of_platform_depopulate() {
	if (parent->of_node && of_node_check_flag(parent->of_node, OF_POPULATED_BU=
S)) {
		device_for_each_child_reverse(parent, NULL, of_platform_device_destroy);
		of_node_clear_flag(parent->of_node, OF_POPULATED_BUS);
	}
}

Because pdev->dev.of_node is NULL, of_platform_depopulate(&pdev->dev) retur=
ns
without destroying the child devices or clearing OF_POPULATED and
OF_POPULATED_BUS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129014745.3375=
923-1-akkun11.open@gmail.com?part=3D4
