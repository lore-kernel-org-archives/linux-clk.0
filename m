Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796821714;
	b=N3X5V3UWAwG2fnZYFHYhInLtMv6gnYsf9CxG2IIAsi/ZTInjRigx/P0i1JsNZAUoLCsU
	 5CKuLKLRN18a1Aqh8vOwr0lj/UjXHPW6spQZnjFpibIilFO0b0fyjWjyYYareVt1+UOIU
	 q1qPulvg1QlObW+yhnEtreajkBl5jHtBDmpa5W5IzkzFeXE/hiYb9OSeaQcqRoxGay8ZD
	 D+VC0tnLiZeVu6FmeaxhVJaICk9vSbGSftlPF4HwSox/kUppKavIPy99/TXM4USLnQpei
	 hkxEv4ba4vckSETu/17Gz2ShzPWsNjRVPAjbrGN0swC89120uboVlEGeVfp7iwp3/FA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821714;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=JA4rVgxjg01riH203uQzzksaR0rU7Y5ba+3eBB6bEn0=;
	b=U9uWkHJksuTpImREZvSxwWrwuwcK1POcwZQ31ixOpKjshRglFt67KGyqblY2Ss/hB0wN
	 vCEMKBTrRDl+AHIceK1rshNGDbFWnmY42LaJLpdbhVFMg1SxIyLeSgKnBu6K7S0gzRisZ
	 FEd6rAvUMXMf7Goll7zYPhY4MPHdlKCjgWbdKBjjULtRHWa3URZIyLfPrCT6tz9LvnqSY
	 ixA45Fk5O5Az6A9Ut9YdOVjhSYQeY6DPaZiMSC/owubr8bGOAxY91EZXjZiSkv0cwR74R
	 u7EWMOm4LdTDsqF8EOIlb8Hlky1EiTOU7bcaHR8ToaCV6DZQb+5NXSaGOhbHPB90Kzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UHRXRPyI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E9B606A32D;
	Wed,  9 Dec 2026 13:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E9B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UHRXRPyI
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id CFE7220013F;
	Wed, 09 Dec 2026 14:08:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796821710;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JA4rVgxjg01riH203uQzzksaR0rU7Y5ba+3eBB6bEn0=;
	b=UHRXRPyIiP3dfWgbaukT/doXZIzKb9A7LtQmE3YPbmrTomKh5Yz6VX1nImovHWvcnUzFw/
	XiXQbkFuyXAXC0Hy9QSXNEXf6GZ6Htwy2DbU+1FnCNaiZ5YZfAxvrJGHj5Fm7bOndCWent
	aFMndJzCuDE2WXeB/DJ+8Sy8ylRZCC8ZLAr/E+srFNhEyYrtxxkrgaODETWUmpdjxAOdwl
	G1mabKfWUjONFQRv3kBCQj3oNiURYYoef/ARXdgn/qmVyyyZslcAt+ZnrdkfsZ/yT7dr7j
	f1RFe9oJEPbIfalPkVK1hpmGPjKRJrwnqEVeY9Rw6DblmG39+G3LQ2dypQcD/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796821710;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JA4rVgxjg01riH203uQzzksaR0rU7Y5ba+3eBB6bEn0=;
	b=CIxWYVhLmrWraHdfqRCYwVOnEFcVqbrQnUyTXf+2MOsv8b1Sa3ahsQTdG+FSBJznjli+Gr
	SJ1TwjC7UIX6VHgjDAFvzk9qF8SWOI06x4XSsjBrxS2oKP49MziMloUQdi4ZtluLv6Z69N
	MCKTc68NPwWjsEDi8rMrSUqXVtQc3cj0EZoEb9zF9NTKuousavUcQvNgjHdNXrW9hxtWrg
	tjoELWpbMFgk9ARwvymGzxgk7/h92g5P2/2k0Un9VHVifqDyOWIomZUI3DtM4ap++0nGVq
	CQJnNgBMiSpmWEkMnYIJS4JLDoRPhwGzldO3cjO1riXECzHuOulvzltt+Wh8/A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796821710; a=rsa-sha256;
	cv=none;
	b=aTZI0fHqDbuA4XiwHbKfsSwmho5rzBa+bQHXf/tchpCxjzdhPs5jBiYLkasXQx12+v/eba
	n4eiMPIh7WBezx7M5e7Vv9fzPn1xDhs/qbC2Fm+4HTgA+oL9jTqOYFsqtIKUTvL/Hq5hcm
	QWBxId1vaGOwJMlSYObqnXwakg6vqbG6gtYKBFoYE1O6KX30vN2WyBjmzxaNUmwP4Jt83M
	jljKK4jA+h09ScemwH+4jsw278gxgXL2yLSVmIjg2WjKRMPM9lG3AR8YAkIMBwkFmMT8Cp
	8EP1t3hN1+dggRT1cdqIXeFX/Vnr/60keVSGHMykmEPA3dwPutgAq/Klzod6+w==
Message-ID: <9aae27518dced240b9bc4264c7fff88856043300.camel@pengutronix.de>
Subject: Re: [PATCH v7 4/6] reset: Add Cortina Systems CS7542 global reset
 controller
From: Philipp Zabel <p.zabel@pengutronix.de>
To: filipp.dunsky@gmail.com, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Stephen Boyd	 <sboyd@kernel.org>, Brian Masney <masneyb@kernel.org>, Jerome
 Brunet	 <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Date: Wed, 09 Dec 2026 14:08:30 +0100
In-Reply-To: <20261208-cs7542-syscon-v7-4-94bc3b586968@gmail.com>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
	 <20261208-cs7542-syscon-v7-4-94bc3b586968@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Di, 2026-12-08 at 21:33 +0300, Fil Dunsky via B4 Relay wrote:
> From: Fil Dunsky <filipp.dunsky@gmail.com>
>=20
> Use the shared syscon regmap to control three PCIe and seven network
> engine reset signals. PCIe consumers supply their own assert and
> recovery timing. Verify level transitions of the network resets before
> the consumer releases DMA buffers. Expose the flash reset on its
> own line and use the reset core translation for contiguous IDs.
>=20
> The clock provider registers early for timers. Match the platform
> device for the same syscon when reset consumers can probe.
>=20
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  drivers/reset/Kconfig        |  10 ++++
>  drivers/reset/Makefile       |   1 +
>  drivers/reset/reset-cs7542.c | 118 +++++++++++++++++++++++++++++++++++++=
++++++
>  3 files changed, 129 insertions(+)
>=20
> diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
> index eda9c698a95f..544cb79fac33 100644
> --- a/drivers/reset/Kconfig
> +++ b/drivers/reset/Kconfig
> @@ -73,6 +73,16 @@ config RESET_BRCMSTB_RESCAL
>  	  This enables the RESCAL reset controller for SATA, PCIe0, or PCIe1 on
>  	  BCM7216 or the BCM2712.
> =20
> +config RESET_CS7542
> +	tristate "Cortina Systems CS7542 reset controller"

	depends on ARCH_CORTINA_ACCESS || COMPILE_TEST

same as the clock driver?

regards
Philipp
