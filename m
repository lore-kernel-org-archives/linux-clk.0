Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588068;
	b=QwmgKIk4L3d2Q0XfVJAzYNlEbTxHaBAd5kVi6MRCPIw/n4L/duy3Ir8FKMRN3e8wyFVc
	 4SmSZw+tpEfogt3rcSJDWuIpKLujB/N3KZvbmJpKEcTlS1QElF/kVUsYq6zedqRZVfW2D
	 R+e0+N112EmZyK5R8Ly9q6bXY5eqqcujRC6ssUAmp3VZIap0Fb3g9PkEr7y3d193qw14C
	 qrT/I5GjeE4eh+IanXb6oM3Pwxz6KX0FhnONv6ZwnS+fbvTySJ99FFQeFtA7v13Yz2VZ3
	 G2QN0FLuWLvIHb5hHz9BE2pnsG1/HJO5gNiG4QcB6Ig/VK1Kpu9L0kwIFQvmOciTK4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588068;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+Xdgj8tR/Fle3rtXo81PrlhcndwYOvRhISunHn/0H1I=;
	b=4yM9DPLUHmSlAhaKhptvckv/FQLcxJEEN5c0E84hQhxSHbpCHTrFJw/pEo+x/Y3qV1ho
	 q/8jd5B+qg/hSJNrRjlDBPIBBT9xpPmbk3KhCjEF9AAHWpf5m+1UDrqo2Fx6ThDl5uEbJ
	 uD5e1WDqS+9ajep2t3qj+eZQXy982eQ5Srl1XmWikY7msdVvvicnmczBqefYOHL/+hyey
	 V/odNZ0SQutsHMtpyxnBlp/7Wn27XJAgTwdOn1ghS3ds+WSajwCBfduKbSlEivgNTz0pX
	 3KXqFq9JajnR8EQavxhmJuOZ1hTc3jGVJLAiG46R5OpYQJhtqA8ZgSpK4vtPr+iTv+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvNYkeA4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4881B606A32D;
	Fri, 18 Dec 2026 10:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvNYkeA4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BD8A1F000D9;
	Fri, 18 Dec 2026 10:01:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588067;
	bh=+Xdgj8tR/Fle3rtXo81PrlhcndwYOvRhISunHn/0H1I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dvNYkeA4S9dKge3Gpnna5NwlKZIxenTRwTskvk/sdp22p+UftCivsyCN43nBMeA3c
	 sCdQ5/9MSst7KT8PnlwPasHZaVW5JNTawFID/93oXt6dlnJ458PsCMDhmjN2KRRJ4s
	 JRPZd3N1ndyBIHVOwhEjmiy5YzMYVJ1PCWeCsbpbCbEjOlxa4XpUg/W5xASN8HlDa7
	 fE4M2lgjo1umuI9+QeDIQhK0BgM4XaPAORa4jP4NCHQuzTAE/tbyXo6xDGqeZe9dVd
	 t24vNOMIQ2ntMeVdhrxmIQ8wMWVySI2h0Zpv6UCQ2kYZ2gNB4+h82897tmH+KLlZvX
	 j+2yRJ+rUbtOQ==
Message-ID: <sashiko-outbox-277252@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] clk: metanoia: add MT2824 PLL driver
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVub8OudCBNb25pbg==?= <benoit.monin@bootlin.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261218-mt2824-clk-v4-3-e0b6d7f79c2f@bootlin.com>
References: <20261218-mt2824-clk-v4-0-e0b6d7f79c2f@bootlin.com>
 <20261218-mt2824-clk-v4-3-e0b6d7f79c2f@bootlin.com>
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
Date: Fri, 18 Dec 2026 10:01:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: metanoia: module_platform_driver() allows rmmod of
  critical PLL clocks
--

commit 0cec9550ea373dc66a2495b38d4ea547e64f7b63
Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>

clk: metanoia: add MT2824 PLL driver

This commit adds the read-only PLL clock provider driver for the Metanoia
MT2824 SoC, exposing pclk, pclk-div2, pclk-div4, and pll-out3 from the
boot firmware's hardware configuration.

> diff --git a/drivers/clk/metanoia/clk-mt2824-pll.c b/drivers/clk/metanoia=
/clk-mt2824-pll.c
> new file mode 100644
> index 0000000000000..7b845d559e76c
> --- /dev/null
> +++ b/drivers/clk/metanoia/clk-mt2824-pll.c
> @@ -0,0 +1,210 @@

[ ... ]

> +static struct platform_driver mt2824_pll_driver =3D {
> +	.probe =3D mt2824_pll_probe,
> +	.driver =3D {
> +		.name =3D "clk-mt2824-pll",
> +		.of_match_table =3D mt2824_pll_of_match,
> +		.suppress_bind_attrs =3D true,
> +	},
> +};
> +module_platform_driver(mt2824_pll_driver);

[Severity: Medium]
Can rmmod still unload clk-mt2824-pll and unregister the CLK_IS_CRITICAL
clocks even with suppress_bind_attrs set?

Because CLK_MT2824_PLL is tristate, module_platform_driver() emits a
module_exit that calls platform_driver_unregister().  Child clock providers
referencing pclk-div2 or pclk-div4 via clk_parent_data do not pin this
module in clk_core_get(), so rmmod succeeds without a direct clk_get().

Unloading runs devres teardown and calls clk_unregister() on pclk,
pclk-div2, and pclk-div4, which emits prepared-clock warnings, reparents
downstream children to the orphan list with rate 0, and leaks
prepare_count and enable_count on pclk's parent reference clock.

Using builtin_platform_driver() instead preserves modular builds and
autoloading while preventing rmmod.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-mt2824-clk=
-v4-0-e0b6d7f79c2f@bootlin.com?part=3D3
