Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201206;
	b=4cVR9jGp8RYlB41kYxbeakqnhs8Kyujs+Gn4Kdeg89VmDKLYQTD+cxVjXsSEy6zBbFPe
	 TWcwueSVZjPB6OoJEqOi0mkBTFM45XSN0EjIOmYJTm9b4oJxMeC5iOy16dbBB1Cs/TI1Z
	 rPotvceSvyidn/5ITUFwtekH6bEAF/zRgwFxQ2eNb5l3x7Q+nQp1dQXzcxfNpdr0aGV1b
	 1nmZSwItYKcGgRL6KjXW1Xgi05xfgRFAjnrVvrv3q0olPmsOUhys8WWuxiairlcPn2O/g
	 YvCeaC3ftxgeu+ciyoRDQr935SpNSli4HRvvzyq095c4hpkGO5NHWz+r0Nf4VAJKeeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201206;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gvlqexggzZ7q/yWlM3k4ju7rSG8hH0J23Fte97UvCMg=;
	b=qHQo2yJA8qzW8F8jGIXN1eFD09wj4vbs/Oiu2HWyk6UASnnzXhqRc6htcbcjVpFZ4cQe
	 ZhCMJx0BEzxBDqFMu6cTHsl41RJ9TY47gt+qDTfoSwZ/AMIB/pb8bL2kqbfksUBxtUFNo
	 PeZhQK+izx5Jk3Ci7TB5FpRFl3G9SFj+8V84+pzO573/bmM67ObJT/WVHx0Cq2Fh8frk4
	 w85lCXPVz7CRA1eG2kZW9KmLImtvGrTg13wvazlhGZWAq5vN3XabWw6X7ENOENkAOI286
	 HB7maaQMsFCZ4w9NNr6T/cLt4vWC1Ld6rQ0hGBKu8S7H0BEPJSLOH2lMLd9hoQYo5PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itWXkn0O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B200606A31D;
	Sun, 13 Dec 2026 22:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itWXkn0O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D61A51F00936;
	Sun, 13 Dec 2026 22:33:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797201206;
	bh=gvlqexggzZ7q/yWlM3k4ju7rSG8hH0J23Fte97UvCMg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=itWXkn0OJFrO/o3YOxF8yw7yxPtAE+WaJDe+tntK4w5tHJIGVkLKBNTlB8xIIXody
	 TvRs2DTN3ADfhXY8yiuNxS9VD0gzcjrmL/8enNoOlXuTsHtNxblgX+lmh65gDPk5MV
	 zvWKB0/Hsq9F9JG6dkY2b8qsdK8Y05GTxMQWLjR9qJDcayT4NjXXt1lkMiWk2VdwBI
	 UFdyMEz854HYEVAIO1QQHfFN09uWp6e82CoGMqP9P2j2TLCMfl7jxojoCKQrcBf6Cl
	 Z/xbXvEM00i+W39mMHoDs102aGk8dOenML7R2kNHNEhN0RwP0U1coT0vVhPbznHJ/N
	 Vh7Agp6MqoPQg==
Message-ID: <sashiko-outbox-267356@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 6/7] clk: siflower: Add SF19A2890 peripheral clock
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-sf19a2890-sysm-v8-6-7a111a28557f@telaak.dev>
References: <20261213-sf19a2890-sysm-v8-0-7a111a28557f@telaak.dev>
 <20261213-sf19a2890-sysm-v8-6-7a111a28557f@telaak.dev>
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
Date: Sun, 13 Dec 2026 22:33:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] clk: siflower: static clock names fail with -EEXIST on
  multi-instance CRMs
- [Medium] clk: siflower: dedicated peripheral gates omit
  CLK_SET_RATE_PARENT
- [Low] clk: siflower: unused select RESET_CONTROLLER in Kconfig
--

commit cc7e6d937fa05389e459bdc9eed62ceb565ee801
Author: Joseph Telaak <joseph@telaak.dev>

clk: siflower: Add SF19A2890 peripheral clock driver

This commit adds the peripheral clock gate driver for the Siflower
SF19A2890, managing each block's clock gates and shared bus output
enable while creating an auxiliary device for the separate reset driver.

Link: https://github.com/981213/linux/commit/37c81bebaf54

> diff --git a/drivers/clk/siflower/Kconfig b/drivers/clk/siflower/Kconfig
> index ad1b04b4bb9b2..590f266ca68d6 100644
> --- a/drivers/clk/siflower/Kconfig
> +++ b/drivers/clk/siflower/Kconfig
> @@ -9,3 +9,16 @@ config CLK_SF19A2890
>  	  and the muxes and dividers that feed the CPU, the buses and the
>  	  peripherals. The GIC timer runs from the CPU clock, so a kernel
>  	  for this SoC needs it built in.
> +
> +config CLK_SF19A2890_PERIPHCRM
> +	bool "Clock driver for Siflower SF19A2890 peripherals"
> +	depends on MACH_SIFLOWER_MIPS || COMPILE_TEST
> +	default MACH_SIFLOWER_MIPS
> +	select AUXILIARY_BUS
> +	select REGMAP_MMIO
> +	select RESET_CONTROLLER

[Severity: Low]
Is select RESET_CONTROLLER needed here?  clk-sf19a2890-periphcrm.c does
not call any reset APIs and only spawns an auxiliary device for the
separate reset driver.

RESET_CONTROLLER is a user-visible menuconfig option, so selecting it
forces it to y and prevents disabling it even under COMPILE_TEST.

[ ... ]

> diff --git a/drivers/clk/siflower/clk-sf19a2890-periphcrm.c b/drivers/clk=
/siflower/clk-sf19a2890-periphcrm.c
> new file mode 100644
> index 0000000000000..c41d214d9621c
> --- /dev/null
> +++ b/drivers/clk/siflower/clk-sf19a2890-periphcrm.c

[ ... ]

> +static const struct sf19a2890_periphcrm_gate sf19a2890_gmac_gates[] =3D {
> +	[CLK_GMAC_BUS] =3D GATE("gate_gmac", 0, 0),
> +	[CLK_GMAC_REG] =3D GATE("gate_gmac_pclk", 1, 0),
> +	[CLK_GMAC_TX_REF] =3D GATE("gate_gmac_byp_ref", 2, 0),
> +	[CLK_GMAC_TSU] =3D GATE("gate_ethtsu", 3, 0),
> +};

[Severity: Medium]
Should the dedicated peripheral gates set CLK_SET_RATE_PARENT?  Here
CLK_GMAC_TX_REF and CLK_GMAC_TSU (as well as CLK_WLAN24_PLF,
CLK_WLAN5_PLF, and CLK_USB_PHY_REF below) pass flags =3D 0, and
sf19a2890_periphclk_ops implements no rate ops.

Their upstream muxdiv parents in clk-sf19a2890.c implement rate setting,
but without CLK_SET_RATE_PARENT, clk_set_rate() on a gated handle such
as CLK_GMAC_TX_REF silently returns 0 without updating the parent
muxdiv, leaving the peripheral at the wrong frequency.

[ ... ]

> +	for (i =3D 0; i < data->num_gates; i++) {
> +		const struct clk_parent_data parent =3D { .index =3D i };
> +		struct clk_init_data init =3D {
> +			.name =3D data->gates[i].name,
> +			.ops =3D &sf19a2890_periphclk_ops,
> +			.parent_data =3D &parent,
> +			.num_parents =3D 1,
> +			.flags =3D data->gates[i].flags,
> +		};
> +
> +		gates[i].crm =3D crm;
> +		gates[i].idx =3D data->gates[i].bit;
> +		gates[i].hw.init =3D &init;
> +		crm->clk_data.hws[i] =3D &gates[i].hw;
> +
> +		ret =3D devm_clk_hw_register(dev, &gates[i].hw);
> +		if (ret)
> +			return dev_err_probe(dev, ret,
> +					     "failed to register gate %u\n", i);
> +	}

[Severity: Medium]
Can static clock names in init.name fail probe on multi-instance CRMs?
__clk_core_init() rejects duplicate names with -EEXIST, so a second DT
node sharing a generic compatible like siflower,sf19a2890-i2c-crm fails
devm_clk_hw_register() and registers neither clocks nor resets.

Qualifying each gate name per instance (for example with
devm_kasprintf() and dev_name(dev)) would avoid collisions.  Separately,
SINGLE_CRM(i2c0) hardcodes the instance-specific name gate_i2c0 for the
generic siflower,sf19a2890-i2c-crm compatible.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-sf19a2890-=
sysm-v8-0-7a111a28557f@telaak.dev?part=3D6
