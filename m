Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998243;
	b=1sw5TuCsa8JL+vNXXuDScLuuaZO+9M+zN6RidNCa8uJbS9V9bTxa/AyWrfUcQAmYGhQy
	 IxYrbjFtNyas3nbnXxnX56MTDNdTDvw7ROmK2NsYER9A6dXsP6hNWg9l4KLXD9963YL+m
	 B84xP+ydcwNrF8TJwaE95ziN4JTz/JJ8aQ4T6nIpLTbNkxb0gifknWTL7dNK1ntaimyi1
	 G7Ulf28gEq4M3YOp335eGdPoBJO91KxA+Gos30ceBGhGHrdNUTVyXLrNbgMRx7azHJ1e9
	 WIrwoMOlRIixrazGCD63yiKRz6gXq25hU8Cz1Zmw+IU6UXkL6e5IPKfyrAgYbn8aYhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998243;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aWa+eTUQ1ip2jCKk7wpGQMPCtujYtEAQK6C8NzQT5Dk=;
	b=mSpl/kB6AEAAUsJO+yjJYgdn7VL3hR6rd+9r0X8PJGts5F51+bM6fxksLrjFqCfQ5Ukm
	 Gf2vhplqnnYt2h2QsPqU+uTCvjFPjfcypxBeX5ix1+YYwr+//ZWEdzxTTs8mxg4WDy6Xv
	 v/sH0lgivNNlIjwX/6vp4h+hLYpdEHMfwH1Vj6dWT6qy3V/XokXWHy+AzR4JKTHcNCRGf
	 xTzH80QMzI3xjPy+UfIqB3ntG7VccspRz7+lVWN+/+Q1iXfoj8ITB2PAm+wKoTx1LJoDE
	 jc4vCu3OsaaAin8OjqhldZQPcBCWgt55+T0SD7WrJcXGsj4JswF4qsfCxtiLCOyyD3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FE9VHOuN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC73606A33C;
	Fri, 11 Dec 2026 14:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FE9VHOuN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3504D1F00A04;
	Fri, 11 Dec 2026 14:10:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998243;
	bh=aWa+eTUQ1ip2jCKk7wpGQMPCtujYtEAQK6C8NzQT5Dk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FE9VHOuNQKgCUO5l8B+2z7UUM/Gbo2hWG04pbb5l2y4nY0HRuTRq1tZsnuioecaaE
	 3DRsWFGS6fzqdOhcRoroPVjhSCqK4dp/VYj57QNxh0sm9JfBltwFmFTZmYRGMmHbmY
	 ZEr5c9svgymSj1UMFWNcmUYvpHQiRlzb2hHOZDY9nZYBt0AnSSPiIqrmlcKZQzuFeC
	 /OA/BlWk6YtZv6MWxAb+2VXpCt0b2qN1oAxpEXeqS95gcIloeezjb8eKdiJBYGkwF9
	 +yI0jx9Cmfm7QjjeQ3CgYum7IcF0e050zhUcjcvbr399OVv8n/avtWBwE3NPJf3Npt
	 JfmD8/b6iGjqQ==
Message-ID: <sashiko-outbox-263625@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/9] ARM: dts: sigmastar: breadbee: Correct LED names
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211135837.1216279-4-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
 <20261211135837.1216279-4-angelo.compagnucci@gmail.com>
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
Date: Fri, 11 Dec 2026 14:10:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ARM: dts: sigmastar: LED node rename breaks userspace sysfs
  ABI
--

commit 08c337e0bdaeb4bd7431a0255237cdcddd18fde5
Author: Daniel Palmer <daniel@0x0f.com>

ARM: dts: sigmastar: breadbee: Correct LED names

This commit renames the gpio-leds child nodes in the BreadBee common
devicetree include from "red" and "yellow" to "led-red" and "led-yellow"
to satisfy devicetree schema validation.

> diff --git a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.d=
tsi b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
> index 99f5a5603dc7d..71da10d9228f7 100644
> --- a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
> +++ b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
> @@ -33,11 +33,11 @@ vcc_io: regulator-io {
> =20
>  	leds {
>  		compatible =3D "gpio-leds";
> -		red {
> +		led-red {
>  			gpios =3D <&gpio MSC313_GPIO_SR_IO16 GPIO_ACTIVE_HIGH>;
>  			linux,default-trigger =3D "activity";
>  		};
> -		yellow {
> +		led-yellow {
>  			gpios =3D <&gpio MSC313_GPIO_SR_IO17 GPIO_ACTIVE_HIGH>;
>  			linux,default-trigger =3D "heartbeat";
>  		};

[Severity: Medium]
Does renaming these LED nodes break userspace expecting
/sys/class/leds/red and /sys/class/leds/yellow?

Because neither node sets label, color, or function, led_compose_name()
falls back to the node name, changing the sysfs paths to
/sys/class/leds/led-red and /sys/class/leds/led-yellow (and the GPIO
consumer names) on BreadBee and BreadBee Crust.

Adding label =3D "red" and label =3D "yellow" preserves the existing sysfs
ABI while satisfying devicetree validation; otherwise the commit message
should note the userspace-visible change.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211135837.1216=
279-1-angelo.compagnucci@gmail.com?part=3D3
