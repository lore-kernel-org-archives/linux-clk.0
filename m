Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860523;
	b=DWMaooq9pnS1xbtXZDKkIHvF8ItEVl22ateS2HFUkHwJgBf76QvTTx9H91BtUkedNkBV
	 PnPMdxXA9/fl6c3cPgH+J3Qj4xYPhyBWNBtFJv7+CbcmVLpGq+Wo/jaKmlPQOo7QW01FP
	 EXXDyaazjeKLS6k57pgV9vp7HTCiGkAX9OtUVFXmnzJpYsgKZSypH6Cu0nJHIFsf7Bkrw
	 1i3j2oNYO/k02PFF+QMYYgaCv01rzB0NMTaIXjUxKHLJG00gTHCPvAEdZMISpw2qs3vBj
	 pGS1nvb4zR9m3qLdHAVhTrwQPzyVZhohEpu/ueWOfoGX/XBxe3a3NZ+1WqBM1hdJlAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860523;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VK8m7ra6eXIZOUsqxf+sV3pYeGKuMY7T3ElBiavMKzU=;
	b=qejStXQNH/rrwXBHz0vWlsgx6/0jVCb1d6qPAdpx8GmiPpbe3jAr3gYWJhD5ofNDjvry
	 aCfJP0dXJko9oNikjx2BYnvOpIgNGUrOyJoiRzZ/ie9qAlorXQ4z6DhcxeCRH6JmfoT3k
	 1EW5imMkn3cXTSFCmwo1ctj0HU0tOD7qfGQf7LT5vjkuVad2w5Hv1roUlwhGS6cjgiSPy
	 QuDOeh4X2Xo8wNYDQNHECR6lLIRrPHGRsEVs8hxkob++MRRg8OzgBCeh9wKoWGmm06m70
	 71LYQMFFRMfSgTq34v8pbhRtXp/QL2ddFB2wkjQp/P+x8wYal8mpHz+7QIofdnF14vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjgyuBuf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74EF6606A336;
	Mon, 21 Dec 2026 13:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjgyuBuf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8EB51F000D9;
	Mon, 21 Dec 2026 13:42:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860523;
	bh=VK8m7ra6eXIZOUsqxf+sV3pYeGKuMY7T3ElBiavMKzU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FjgyuBufTVmfJTvhc6q82VV/pA0caO0oLMpawlm4rRQYziG4ca/0hznQUL+QrJE6C
	 0/UhTI0Tx/EHW4k9fu7Cp9CzyE2zwh3qH0Ri1/z5QllGCmqBXOyfpq2uYenxLbsl5g
	 rxZeubyxE3hZCTxBRUHO+aOZC0l3thfSHeMLnfHGrqRR1rpz4xAz1YtWXvl0s1MbQG
	 oH2Flz72heKsQ15GkJCJwACMmTFCfrfPELX/ir/h36tGWuLkKc4eIH1zgad8fkqRe6
	 CknUUpErOfIzHVoOhrFJe1D2Lje/Ro+bKxRxzOfvXsZXNUlj9czIj9Xrjb1Womrt3y
	 Cl45ioiLmRV7g==
Message-ID: <sashiko-outbox-281729@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y] clk: imx: imx8mp-audiomix: use
 devm_auxiliary_device_create() to simple code
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261221133051.1013043-1-liguangshuo@mail.sdu.edu.cn>
References: <20261221133051.1013043-1-liguangshuo@mail.sdu.edu.cn>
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
Date: Mon, 21 Dec 2026 13:42:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] clk: imx: devm_auxiliary_device_create() blocks pgc_audio
  runtime power-off
--

commit e84fa9c12c98a07f2f376c6617da73d3a2c84846
Author: Peng Fan <peng.fan@nxp.com>

clk: imx: imx8mp-audiomix: use devm_auxiliary_device_create() to simple code

This commit replaces manual auxiliary device allocation, initialization,
and devm cleanup in clk_imx8mp_audiomix_reset_controller_register() with
devm_auxiliary_device_create().

Link: https://lore.kernel.org/r/20251024-auxiliary-v2-1-a353dc9e6b1a@nxp.com

> diff --git a/drivers/clk/imx/clk-imx8mp-audiomix.c b/drivers/clk/imx/clk-=
imx8mp-audiomix.c
> index 775f62dddb11d..131702f2c9ecf 100644
> --- a/drivers/clk/imx/clk-imx8mp-audiomix.c
> +++ b/drivers/clk/imx/clk-imx8mp-audiomix.c
> @@ -230,50 +230,19 @@ struct clk_imx8mp_audiomix_priv {

[ ... ]

>  static int clk_imx8mp_audiomix_reset_controller_register(struct device *=
dev,
>  							 struct clk_imx8mp_audiomix_priv *priv)
>  {
> -	struct auxiliary_device *adev __free(kfree) =3D NULL;
> -	int ret;
> +	struct auxiliary_device *adev;
> =20
>  	if (!of_property_present(dev->of_node, "#reset-cells"))
>  		return 0;
> =20
> -	adev =3D kzalloc(sizeof(*adev), GFP_KERNEL);
> +	adev =3D devm_auxiliary_device_create(dev, "reset", NULL);
>  	if (!adev)
> -		return -ENOMEM;
> -
> -	adev->name =3D "reset";
> -	adev->dev.parent =3D dev;
> -	adev->dev.release =3D clk_imx8mp_audiomix_reset_adev_release;
> -
> -	ret =3D auxiliary_device_init(adev);
> -	if (ret)
> -		return ret;
> +		return -ENODEV;

[Severity: High]
Does switching to devm_auxiliary_device_create() prevent the pgc_audio
power domain from powering off at runtime?

Previously, adev->dev.of_node stayed NULL, so genpd_dev_pm_attach()
skipped the reset auxiliary device.  devm_auxiliary_device_create() calls
device_set_of_node_from_dev(), copying the parent audio_blk_ctrl DT node
(with power-domains =3D <&pgc_audio>) onto the auxiliary device.

When imx8mp_audiomix_reset_driver binds, auxiliary_bus_probe() attaches
the auxiliary device to pgc_audio and powers it on.  Because
imx8mp_audiomix_reset_probe() never enables runtime PM on &adev->dev,
pm_runtime_suspended() remains false.

When clk-imx8mp-audiomix runtime-suspends, genpd_power_off() sees the
auxiliary device as not suspended and refuses to power off pgc_audio,
leaving the domain and its keep_clocks audio clocks permanently enabled
while idle.

For this backport, either companion runtime PM handling is needed in
drivers/reset/reset-imx8mp-audiomix.c, or a targeted fix for the
__free(kfree) double free could be used instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221133051.1013=
043-1-liguangshuo@mail.sdu.edu.cn?part=3D1
