Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669427;
	b=MKqyTQZJTQik5B2kDVGfZSnv5WS4nAeI8GVr/w2YIfDtzCftXXEXM5M1X1OpXDhmgz9j
	 wYho7SdukD0nwcm8+RPJhgh6ZxGmMTQfhJgwwehILRNZgIkCthVVio4JKedrTGetJMC85
	 Z6nJ2/UfoHJSfzUsU0TauspvBXG0xbvqz3fDtJYIBZ/kIV5gHpFCSzYDIYwMA916ChDhg
	 kDvIZpQXOFZWar+O7eDKHctG8dyAnVkxF/6vqQ/ogGBNnFI+Zy3ZHWxbC8EqevVoGWL/H
	 Dx1Vno7dKTLt2173EWr+H/nGc2lw7bkBuKjslhDobiSZPuwp5U9ueomNCOPC42JW1fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669427;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=kMzf7FlpMlYFLDn+ZZEn8ewIkhW4TIFDzWJCv688P7Q=;
	b=EeOnrcXqvqsVCNV3OXNQdLEmsq1l9Jhf9FOua5Feoq/Odi9Iz3rspt2at3tqnfRP1IBd
	 +iWl9bAnh+YA9NYk7jdvwNG2cdb2yji7intCnUhrsHMMdARCdgJxZoaobE7Z0y+C/pvyX
	 c1T1usaigimsFlO+Zwym707F9gxzwZ2r/7BsbMgbRy/ENorJdElBbEDu2sMDzDDmuSWzg
	 aHR47jTuE+DO4WMaPGE8CIT8poqTwZjnzr3T9MdeMDWbau3STATcW0bitK8MzHL+2c3ce
	 IXRrPCJSgxJJvjhyPg2vhqQ2W+AIMQpRGhYPq1UGloBvUdjglbibOunntbdzSAp/sfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AV7pfot6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8293F606A31D;
	Mon,  7 Dec 2026 18:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AV7pfot6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE20B1F00936;
	Mon,  7 Dec 2026 18:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669427;
	bh=kMzf7FlpMlYFLDn+ZZEn8ewIkhW4TIFDzWJCv688P7Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AV7pfot6P1wh/K6CAUf0YqLIst1I7tikPl7S4YCZpWMe28H2NjnBSsBPB7KzkOMR/
	 CfJrdHfK1/NxmIPbpbnBMNb3AUaJ2ahDNKKzsDBbleBHm4cIg4/80jm24WkXcBT3cw
	 EemWte4NjElVAkBsLxhO7eLgjdqWeZ/Llp8/uHz4ByTYBIudzzmUediJ37fvbcJgex
	 QaEvGrDg7GqpGUL1SXu6cFLjPqM8hf5ClI1gY0vF1CmPBrlOp+1XNOFNC7sAZ1TRAk
	 ZaHEgaUPIOka1t+4lWHFTQP+b26QMJgdvAi965FBd5EDRDagdsnF5LTdvgF+YjBiXO
	 bZdemfyW3GPCw==
Message-ID: <sashiko-outbox-254784@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/19] clk: mediatek: Add MT6895 apmixedsys clock
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Letuchiy" <asalde.le1@gmail.com>
Cc: linux-clk@vger.kernel.org, mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261207-clk-mt6895-v1-5-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-5-50b3bea13c96@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:50:26 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: mediatek: circular module dependency between clk-mtk and
  clk-pll
- [Low] clk: mediatek: COMMON_CLK_MT6895 selects MFD_SYSCON without
  HAS_IOMEM
--

commit 9662741e943cc700fff6ff431281d76d5ac10f64
Author: Alexander Letuchiy <asalde.le1@gmail.com>

clk: mediatek: Add MT6895 apmixedsys clock support

This patch adds the MediaTek MT6895 apmixedsys PLL clock driver along with
its Kconfig and Makefile entries, using the hardware voter ops for the four
shared PLLs.

> diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
> index def289c1d8c16..8ea40f08a24fc 100644
> --- a/drivers/clk/mediatek/Kconfig
> +++ b/drivers/clk/mediatek/Kconfig
> @@ -373,6 +373,16 @@ config COMMON_CLK_MT6797_VENCSYS
>  	help
>  	  This driver supports MediaTek MT6797 vencsys clocks.
> =20
> +config COMMON_CLK_MT6895
> +	tristate "Clock driver for MediaTek MT6895"
> +	depends on ARM64 || COMPILE_TEST
> +	select COMMON_CLK_MEDIATEK
> +	select MFD_SYSCON
> +	select REGMAP_MMIO
> +	default ARCH_MEDIATEK
> +	help
> +	  This driver supports MediaTek MT6895 basic clocks.

[Severity: Low]
Can COMMON_CLK_MT6895 select MFD_SYSCON when HAS_IOMEM is disabled?

MFD_SYSCON sits inside "if HAS_IOMEM" in drivers/mfd/Kconfig, while neither
COMMON_CLK_MT6895 nor the enclosing MediaTek clock menu depends on HAS_IOME=
M.
On architectures without IOMEM (such as ARCH=3Dum with COMPILE_TEST=3Dy), t=
his
triggers an unmet direct dependency warning and fails builds under
KCONFIG_WERROR=3Dy.

Adding "depends on HAS_IOMEM" avoids the invalid configuration.  MFD_SYSCON
also already selects REGMAP_MMIO, so "select REGMAP_MMIO" here is redundant.

[ ... ]

> diff --git a/drivers/clk/mediatek/clk-mt6895-apmixedsys.c b/drivers/clk/m=
ediatek/clk-mt6895-apmixedsys.c
> new file mode 100644
> index 0000000000000..753650e17fdac
> --- /dev/null
> +++ b/drivers/clk/mediatek/clk-mt6895-apmixedsys.c

[ ... ]

> +static struct platform_driver clk_mt6895_apmixed_drv =3D {
> +	.probe =3D mtk_clk_simple_probe,
> +	.remove =3D mtk_clk_simple_remove,
> +	.driver =3D {
> +		.name =3D "clk-mt6895-apmixed",
> +		.of_match_table =3D of_match_clk_mt6895_apmixed,
> +	},
> +};

[Severity: Medium]
Does building this driver as a module hit a circular dependency between
clk-mtk.ko and clk-pll.ko?

Both COMMON_CLK_MT6895 and COMMON_CLK_MEDIATEK are tristate, and
drivers/clk/mediatek/Makefile builds clk-mtk.o and clk-pll.o as separate
modules.  __mtk_clk_simple_probe() in clk-mtk.c calls mtk_clk_register_plls=
()
from clk-pll.c, while commit "clk: mediatek: pll: Add ops for PLLs voted
through HWV" added a call to mtk_clk_get_hwv_regmap() in clk-mtk.c from
mtk_clk_register_plls().

With CONFIG_COMMON_CLK_MT6895=3Dm and CONFIG_COMMON_CLK_MEDIATEK=3Dm, depmod
reports a module dependency cycle between clk-mtk.ko and clk-pll.ko, which
prevents clk-mt6895-apmixedsys.ko from loading.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-clk-mt6895=
-v1-0-50b3bea13c96@gmail.com?part=3D5
