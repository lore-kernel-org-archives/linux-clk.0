Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700787;
	b=LmpsoW874kR4uII+CgQFJ4rNtrYflKvgOqTOIPL4t52wC+4IgTgBKeZW1xTTOEGaJMio
	 Me9gDoQHXdkcFcYzYdFf0iKbBfX7EZdWm2Zcdcju7Lqx1QK3YtPCi/ndguuUoT1Cv7Nic
	 Jjyrxu5Fe/diiQkqLVd34Sk+wDOK+v1ECqmTOSgq8USYNJNTKCZHqSs5xM0UN8ajfc0Rw
	 xBtcoklxso8/g5PeRgpwW085S5F6zDBzYusDuA0Vsn4ok9gskLfWIWH9gHHmgEY1GisIo
	 z0f0shFzSoEp7TaDU1JOkI8Tyc2Lmilx5j34q1AYMzU4+3ufoe3GBzgokAompWCUASQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700787;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GSH/Hu4d1CDsm+TzhFo7pw05Kyr9QbTrGKYltzXt+Mw=;
	b=VGj1+AcWkfFyk8iE93xxoFCNwRwvyYkv2Y+2IKIzSvZ6va/txnPYDSMxE6RaoFXa0ElA
	 lrRmLpxTe2Ayhl4n2EN9kpvjBqzyCdrEfuff/9o72KrKZ1m2I2w6NuPUEQON3WXxz9ba+
	 2ovMOSayG6Qr1BFIzG9lD1tDtAbEtvz0r7vPoFQMd5hRmgnG1X4mWIlChMCgHutRmgepE
	 MpuMP027WXIOVHTV3zdGubsOLhuVIbU/78YqdmzzYB6Zqd2S/zhvkJRRr6gwZelTNhMfn
	 NwaIHNQB7ulca/piTj5VztxD6hVcVht8YbO7iv+Bc2oiY/iv+8OYXBQfdc4h1jiuORQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKp6nfMx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A13606A32F;
	Sat, 19 Dec 2026 17:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKp6nfMx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BBAE1F000D9;
	Sat, 19 Dec 2026 17:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797700787;
	bh=GSH/Hu4d1CDsm+TzhFo7pw05Kyr9QbTrGKYltzXt+Mw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iKp6nfMx42TYSrL+DA0jI1q1FVa54kmPQjM+egNdmA7kDBMngJRM5kt3bow3+JA8u
	 NfGDQFHdRmZcnFWLGrkiwsGXmIuYPrMfbrC/WpliK1pmgCgJA2UPk1J2FivbzxHHAV
	 rj/unydVej3BtdRYx6qUC3YD6yNG4ameL5aY2xOOl8tRGsYnvnHlNSsj2ecqVk6e9R
	 SrdhZ7vpIwiIOs1SJmq6aR3Axw33a5p3AeL4buPEapittIq79Yj7MBrvBI3Kv+0viH
	 9UdzVYnQ68VC7T6Hp0reF3EeQaBD+x8QbIuiWZBjt2JxrRzUgted+84kaJsYGFDviB
	 ddgOWe05NGZug==
Message-ID: <sashiko-outbox-279701@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ARM: dts: allwinner: t113s: Add CPU OPP table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219171015.1332043-3-angelo.compagnucci@gmail.com>
References: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
 <20261219171015.1332043-3-angelo.compagnucci@gmail.com>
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
Date: Sat, 19 Dec 2026 17:19:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ARM: dts: allwinner: unvalidated 1104 MHz OPP in
  sun8i-t113s.dtsi
--

commit 6843d4167700c30d0bad77946ba2617935c16064
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

ARM: dts: allwinner: t113s: Add CPU OPP table

This commit adds a shared CPU OPP table (480 MHz to 1104 MHz) to
sun8i-t113s.dtsi and connects both Cortex-A7 cores to it so cpufreq and
thermal throttling can run.

> diff --git a/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi b/arch/arm/boot=
/dts/allwinner/sun8i-t113s.dtsi
> index 3ca0897353bec..766c1b4557dd9 100644
> --- a/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
> +++ b/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi

[ ... ]

> +		opp-1104000000 {
> +			opp-hz =3D /bits/ 64 <1104000000>;
> +			opp-microvolt =3D <950000 900000 990000>;
> +			clock-latency-ns =3D <244144>; /* 8 32k periods */
> +		};

[Severity: Medium]
Should the shared SoC OPP table include opp-1104000000?  Without datasheet
or vendor backing, 1104 MHz rests on a single-board test where the next
step (1200 MHz) already produced data errors, leaving little margin for
silicon variation or higher temperatures.

This also affects boards that omit cpu-supply in DT, because
_opp_supported_by_regulators() returns true when opp_table->regulators is
NULL, allowing 1104 MHz even on hardware running VDD-CORE below 0.9 V.

All mainline sun8i-t113s boards (MangoPi MQ-R-T113 and the Nagami boards)
use a fixed 880 mV reg_vcc_core; 0.9 V is only in sun20i-d1s-mangopi-mq.dts.
Every mainline T113-S3 board will therefore reject opp-1104000000 at boot
with warnings from _opp_supported_by_regulators() and _opp_add().

Capping the shared table at 1008 MHz, matching U-Boot and sun20i-d1s.dtsi,
would avoid both the unvalidated frequency and the boot warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219171015.1332=
043-1-angelo.compagnucci@gmail.com?part=3D2
