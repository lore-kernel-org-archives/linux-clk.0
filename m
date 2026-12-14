Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247869;
	b=y73N2wGLndJwuOUZcy0QQbJ0kT2XCV5xMHttQ6xdnAGMsYkO78Kv2plYC5lNe/UekJHN
	 Cw1Rqf13Z47EIE2ZI3ftZXeb5Ytnjtr6GsJj2oAc4xxLY8dkCzMXqNeTjaThw1eFKDLj1
	 wifYXhsQntsEWMxEpT2MjqaWT/fQTXpqc+3/4lLH+BKMh4xviwsHKAVQqSEEpDlMDyGLU
	 bO93IRbH7NuUGACtgYd8VwXBlA0rDQvq4HDUKteNhL+VsPF58FHd9R8wjvooEKyVvbkl4
	 wbeLgHorL7xJdyI6k8j8ZkeFlCzS0Kk16tCzQKcigtEZ9bPAiRq3xjfftpgEZWBWdZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247869;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PeyJeupPs0Yjpyd3SoFygsZTsFeF4kEF+j3ookYa0Tc=;
	b=nP06BM9h+y+L62H6QMbeIWhQtuxxfV8cVjvwd4KHe3lZ5Cr2r/iMRYaIKGMtmUctguTD
	 a5kowKFjQsNzDnHMO5ZXYaMXGk7JmVw2+a5X+84qFIaF9ZlNWGa4l9dGPzOnzlNuhrs8p
	 FyA0vbqIahvcJvm90U4RUhmXPIIUimvUZH7giix43o0eFMz/aQjpjd9m18yPtpLVLpCBP
	 TeZsmKffaVJ+yTbujUgFhVmqS+j7ZMKgIgi3XwjuMaMebCD/1DEg+XZDviLXzo9b8PCcb
	 aAV+dV2ykdBaDBkVW3Ktvn5FTpreiFBV3y/NpW4ZBDAI2CF05CFpxabftNKBCSbRG/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4RpWQ65;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49B2606A33A;
	Mon, 14 Dec 2026 11:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4RpWQ65
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CA121F00936;
	Mon, 14 Dec 2026 11:31:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247869;
	bh=PeyJeupPs0Yjpyd3SoFygsZTsFeF4kEF+j3ookYa0Tc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I4RpWQ65LzJ2ksukMFBQojNLQoSKSs9XjfheHwHRFEH7aKtvG0lCP5n3W7pRY+yxN
	 QunqPsjcmm9JaxnphQBJCmw6ovNrD0rRZk06ytOjxeH6LOVUUg/PGrJdqzjXepwS7k
	 yrOkoX3CDxw/vRSs6rxLnl18D0eTrgNBMSJZ3/SYKTPa2TSRE3Hiuo/Kelzhe6nDXe
	 hZogKB6p/o0Zhy9gEak+He69nGzZ37bzjvbA8cgyQlZ758u4hYUs96iPE7SOEHdBnh
	 rIW6NZw99sFrKDeGlnKtFtCJ6zAwyOtMgNYAlVnwTPT6h1zILSt8Py7+NFYFIpiur2
	 w8kzdpqtirkjw==
Message-ID: <sashiko-outbox-268442@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] clk: hisilicon: Add Hi3516CV610 CRG driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liu Yufei" <lyf98405@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-b4-hi3516cv610-clk-v1-2-037f7a57bbb3@gmail.com>
References: <20261214-b4-hi3516cv610-clk-v1-0-037f7a57bbb3@gmail.com>
 <20261214-b4-hi3516cv610-clk-v1-2-037f7a57bbb3@gmail.com>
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
Date: Mon, 14 Dec 2026 11:31:09 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] clk: hisilicon: static clk_hw structs cause NULL deref on
  re-probe or rebind
- [Medium] clk: hisilicon: mmc0_hclk and mmc1_hclk parented to variable
  card clock muxes
- [Low] clk: hisilicon: missing select COMMON_CLK_HISI breaks
  COMPILE_TEST builds
--

commit 07d51dcd4d8dfff6ea2610b83d4525592eb992c1
Author: Liu Yufei <lyf98405@gmail.com>

clk: hisilicon: Add Hi3516CV610 CRG driver

This commit adds a clock and reset controller driver for the HiSilicon
Hi3516CV610 SoC, providing fixed-rate PLL outputs, clock muxes, clock gates,
and peripheral software resets.

> diff --git a/drivers/clk/hisilicon/Kconfig b/drivers/clk/hisilicon/Kconfig
> index e70bcfa9105bc..5e9c4235dd69d 100644
> --- a/drivers/clk/hisilicon/Kconfig
> +++ b/drivers/clk/hisilicon/Kconfig
> @@ -12,6 +12,17 @@ config COMMON_CLK_HI3516CV300
>  	help
>  	  Build the clock driver for hi3516cv300.
> =20
> +config COMMON_CLK_HI3516CV610
> +	tristate "HiSilicon Hi3516CV610 Clock and Reset Driver"
> +	depends on ARCH_HISI || COMPILE_TEST
> +	select RESET_CONTROLLER
> +	default ARCH_HISI

[Severity: Low]
Should COMMON_CLK_HI3516CV610 also select COMMON_CLK_HISI?

drivers/clk/Makefile only enters hisilicon/ when CONFIG_COMMON_CLK_HISI is
enabled, and COMMON_CLK_HISI defaults to ARCH_HISI with no prompt.  Under
COMPILE_TEST with ARCH_HISI=3Dn, clk-hi3516cv610.o is silently skipped unle=
ss
this option selects COMMON_CLK_HISI like the sibling drivers do.

[ ... ]

> diff --git a/drivers/clk/hisilicon/clk-hi3516cv610.c b/drivers/clk/hisili=
con/clk-hi3516cv610.c
> new file mode 100644
> index 0000000000000..f1905f08c8be6
> --- /dev/null
> +++ b/drivers/clk/hisilicon/clk-hi3516cv610.c

[ ... ]

> +HI3516CV610_CLK_GATE(mmc0_clk, HI3516CV610_MMC0_CLK,
> +		     0x35c0, 0, CLK_SET_RATE_PARENT, &mmc0_mux.clk.hw);
> +HI3516CV610_CLK_GATE(mmc0_hclk, HI3516CV610_MMC0_HCLK,
> +		     0x35c0, 1, CLK_SET_RATE_PARENT, &mmc0_mux.clk.hw);
> +HI3516CV610_CLK_GATE(mmc1_clk, HI3516CV610_MMC1_CLK,
> +		     0x36c0, 0, CLK_SET_RATE_PARENT, &mmc1_mux.clk.hw);
> +HI3516CV610_CLK_GATE(mmc1_hclk, HI3516CV610_MMC1_HCLK,
> +		     0x36c0, 1, CLK_SET_RATE_PARENT, &mmc1_mux.clk.hw);

[Severity: Medium]
Are mmc0_hclk and mmc1_hclk supposed to be parented to mmc0_mux and
mmc1_mux with CLK_SET_RATE_PARENT?

mmc0_mux and mmc1_mux select variable SD/eMMC card clock rates (400 kHz to
200 MHz), while mmc0_hclk and mmc1_hclk are AHB bus interface clocks.
clk_get_rate() on them will report the card clock rate, and clk_set_rate()
will reprogram the shared card clock mux behind the MMC driver's back.

They should either be parented to the fixed AHB bus clock or use
HI3516CV610_CLK_GATE_NO_PARENT with flags 0 like the other bus clocks here.

[ ... ]

> +static int hi3516cv610_clk_init_plls(struct platform_device *pdev)
> +{
> +	int i, ret;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(hi3516cv610_fixed_clks); i++) {
> +		ret =3D devm_clk_hw_register(&pdev->dev, hi3516cv610_fixed_clks[i]);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +static int hi3516cv610_clk_init_clks(struct platform_device *pdev,
> +				     struct clk_hw_onecell_data *hw_data,
> +				     spinlock_t *lock, void __iomem *base)
> +{
> +	int i, ret;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(hi3516cv610_clk_muxs); i++) {
> +		struct hi3516cv610_clk_mux *mux =3D hi3516cv610_clk_muxs[i];
> +
> +		mux->clk.reg =3D base + mux->reg_off;
> +		mux->clk.lock =3D lock;
> +
> +		ret =3D devm_clk_hw_register(&pdev->dev, &mux->clk.hw);
> +		if (ret)
> +			return ret;
> +
> +		hw_data->hws[mux->id] =3D &mux->clk.hw;
> +	}
> +
> +	for (i =3D 0; i < ARRAY_SIZE(hi3516cv610_clk_gates); i++) {
> +		struct hi3516cv610_clk_gate *gate =3D hi3516cv610_clk_gates[i];
> +
> +		gate->clk.reg =3D base + gate->reg_off;
> +		gate->clk.lock =3D lock;
> +
> +		ret =3D devm_clk_hw_register(&pdev->dev, &gate->clk.hw);
> +		if (ret)
> +			return ret;
> +
> +		hw_data->hws[gate->id] =3D &gate->clk.hw;
> +	}
> +
> +	return 0;
> +}

[Severity: High]
Can registering these static clk_hw structs trigger a NULL pointer
dereference on rebind or a retry after probe failure?

__clk_register() clears hw->init to NULL on the first registration and
unconditionally dereferences init->name.  Because hi3516cv610_clk_driver
does not set suppress_bind_attrs, unbinding and rebinding via sysfs re-runs
hi3516cv610_clk_probe() with hw->init =3D=3D NULL and oopses immediately.

In addition, mutating static mux and gate structs in place leaves dangling
reg and lock pointers after unbind and corrupts active state if multiple
instances bind.  Allocating the clock structs per device with fresh init
data (and setting suppress_bind_attrs if unbind is unsupported) avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-hi3516c=
v610-clk-v1-0-037f7a57bbb3@gmail.com?part=3D2
