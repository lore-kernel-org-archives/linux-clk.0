Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221235;
	b=ElKHGpv/Bb2Giu4TXmS2JXBXwJQcVHIzBp/3NDH/i7qLmWhQnvhwDad7nqnRz5snkocp
	 5CUUkuKOf8h76aqp4nU1DXvUqwTVFejpA+nx9Gw45+vaUokjrAFYoAydVGlZdU9y0lZIa
	 v98oOnuQenmS2Ngj4rQ++pCxDO9B2yZXRca69Y+ofvF57N+u0JxNCJq5toZ5kenA4J6xe
	 FRhw7Fgu0czyOXjxJtfkeyz8krKUWpN+9MHMzEjeUwboJHicdpvLoETKYuX57LLW4EfCR
	 ZGsi8HfScCDkhR8yomJkCS/hglgPwGWAXqIuIKDKoWp6aMHodo/lBvQtKSZZNHgEyiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221235;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:Subject:To:Cc:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=aITgGFHb7vqFRIWncBPxlw+PNWmfzQsE8DvJ+GZ0rE8=;
	b=rhr0GvQB1R8NgFdaxtBqC1QewfNLBSCTmZBSp0xUkDB945qxiYPOnK5b7l5+Cshdn3Ke
	 UrIK6szz7W14ZVJ+qU5mfRWgIsEFdeSjBynGK4qskafkXJX+3zJ7CDYHVrauEekZtuUFp
	 042yYoC2/b5pwOCl9lY6iXR6uvsrfE8EE1qElUs/ehHxTbwWgZukkpyipzoP2GrrxCvdp
	 nil83NyMt4uz7Ni4fba0ohGkeTMw99T8AqmF2/hxxcGBp7dmc2zRv/pLImVjn/M6YH6sT
	 M4es1S6e5Yk5HtC5NcM2umk7W/Teet0CO0C37MBatrUv9NJzI/kXyMrb/fOpVHv9Xjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.net;
	spf=pass smtp.mailfrom=posteo.net;
	dkim=pass header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=VYxq3jkn;
	arc=none smtp.remote-ip=185.67.36.65
Received: from mout01.posteo.de (mout01.posteo.de [185.67.36.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC37606A31A
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 14:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AC37606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=VYxq3jkn
Received: from submission (posteo.de [185.67.36.169]) 
	by mout01.posteo.de (Postfix) with ESMTPS id 97F18240027
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 15:20:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.net;
	s=1984.8680eb; t=1796221231;
	bh=aITgGFHb7vqFRIWncBPxlw+PNWmfzQsE8DvJ+GZ0rE8=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:From:Content-Type:
	 Content-Transfer-Encoding:From;
	b=VYxq3jknRPQ1E1AJmMw980fhJRdibSerBDQG70ags/WixroT+0dQkcbdgoiyMfFEj
	 iWjs3szWxi7vK2my41ylrJCJUxEkVSafr39Ww9cXG9nhg+UoVIA7fC6n58aIkcvQfI
	 jP6U1gesdWfKCNmoaN3sXJZ4nPNn4zSLbdsePr21ARXJQE4HHfuSalV/sH2KcaayBY
	 NSxqDgaa7nEYLx995ypz4Db/kWRJNQPuujtUnFx3RjKwjZdWJ+m6xsmA8eV0uIy44d
	 sdA8uSY3RONa4eqQkG+8Wd8IDHnDpKcdHq8l/hAKkv2k1B+BHgTPEeqGHV6b9NaI0g
	 cce+OXPqAZtpg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jffzx0xFsz6v4F;
	Wed,  2 Dec 2026 15:20:29 +0100 (CET)
Message-ID: <7e0b5ab7-8422-4953-90de-6e70a1f05f70@posteo.net>
Date: Wed, 02 Dec 2026 14:20:30 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 00/13] arm64: add Synaptics SL2610 SoCs and RDK boards
To: Jisheng Zhang <jszhang@kernel.org>, Rob Herring <robh@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org,
 linux-gpio@vger.kernel.org
References: <20261130170352.12853-1-jszhang@kernel.org>
Content-Language: en-US, fr
From: Richard GENOUD <richard.genoud@posteo.net>
In-Reply-To: <20261130170352.12853-1-jszhang@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Jisheng,

Le 30/11/2026 à 18:03, Jisheng Zhang a écrit :
> Add initial support for the Synaptics SL261X SoCs and corresponding
> RDK boards.
> 
> The SL261X SoCs include five pin-to-pin compatible SoCs: SL2611, SL2613,
> SL2615, SL2617, and SL2619.
> 
> Only reset, pinctrl, clk/pll, uart, gpio, i2c, spi, i3c are included in
> this series. The support for Ethernet, USB, SDHCI, CAN, DMAC, XSPI will
> be submitted after this series is merged.
> 
> Since this series may be split once got acks from maintainers. So a
> consolidated MAINTAINERS update will follow once the subsystem series
> have merged, avoiding overlapping changes to the Synaptics entry.
> 
> Hi Linus Walleij, Conor,
> 
> I didn't split the series in this version, because the same syscon node
> exports reset, pinctl and clk, so I want to collect some acks before
> split.
> 
> And query one question: the reset IDs, clk IDs header files are
> needed by both pinctrl/reset drivers and soc dtsi/dts, so I'm not sure
> how to split the series, any suggestion is appreciated.
> 
> Thanks
> 
> since v2:
>   - fix a typo in "GPIO54" offset, 0x887c instead of 0x87c
>   - adopt Philipp suggestions into reset-sl2610.c
>   - put sl2610-syscon.c into mfd/ instead of soc/synapitcs/
>   - dt coding style fixes
>   - Drop bootargs
>   - Split the binding file
>   - move i2c timing properties to board dts
> 
> since v1:
>   - rebase on latest rcN
>   - drop some patches which have been merged
>   - let the "gbl" node export pinctrl/reset/clk devices with
>     MFD_CELL_NAME()
>   - use <linux/platform_device.h> instead of <linux/mod_devicetable.h>
>   - adopt some coding suggestions from Uwe
>   - Use 0 and 1 to select normal and strong pull-up on 10-bit pads
>   - collect Acked-by tag
> 
> 
> Jisheng Zhang (13):
>    arm64: kconfig: let ARCH_BERLIN cover Synaptics arm64 SoCs
>    pinctrl: berlin: use u16 instead of u8 for the offset
>    pinctrl: berlin: enable module build support
>    pinctrl: berlin: add optional pinconf support
>    dt-bindings: soc: synaptics: add SL2610 system controllers
>    soc: synaptics: add SL2610 system controller support
>    reset: add Synaptics SL2610 reset controller support
>    pinctrl: berlin: add Synaptics SL2610 pin controller support
>    clk: berlin: add Synaptics clock controller helpers
>    clk: berlin: add Synaptics SL2610 clocks and PLLs
>    dt-bindings: arm: berlin: add Synaptics SL2610 SoCs and RDK boards
>    arm64: dts: synaptics: add SL2610 family SoCs
>    arm64: dts: synaptics: add SL2610 family RDK boards
> 
>   .../bindings/arm/marvell,berlin.yaml          |  20 +
>   .../synaptics/syna,sl2610-avio-syscon.yaml    |  44 +
>   .../soc/synaptics/syna,sl2610-cpu-syscon.yaml |  58 ++
>   .../soc/synaptics/syna,sl2610-mcu-syscon.yaml |  97 +++
>   .../soc/synaptics/syna,sl2610-soc-syscon.yaml | 104 +++
>   arch/arm64/Kconfig.platforms                  |   4 +-
>   arch/arm64/boot/dts/synaptics/Makefile        |   5 +
>   arch/arm64/boot/dts/synaptics/sl2611-rdk.dts  |  16 +
>   arch/arm64/boot/dts/synaptics/sl2611.dtsi     | 476 +++++++++++
>   arch/arm64/boot/dts/synaptics/sl2613-rdk.dts  |  16 +
>   arch/arm64/boot/dts/synaptics/sl2613.dtsi     |  12 +
>   arch/arm64/boot/dts/synaptics/sl2615-rdk.dts  |  16 +
>   arch/arm64/boot/dts/synaptics/sl2615.dtsi     |  46 ++
>   arch/arm64/boot/dts/synaptics/sl2617-rdk.dts  |  16 +
>   arch/arm64/boot/dts/synaptics/sl2617.dtsi     |  46 ++
>   arch/arm64/boot/dts/synaptics/sl2619-rdk.dts  |  16 +
>   arch/arm64/boot/dts/synaptics/sl2619.dtsi     |  44 +
>   .../boot/dts/synaptics/sl261x-rdk-common.dtsi | 137 ++++

I don't see those files in the series.
https://lore.kernel.org/lkml/20261130170352.12853-1-jszhang@kernel.org/
It seems it stops at patch 10/13

Is it just me?

