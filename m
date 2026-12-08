Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748426;
	b=IZeeod/PYEaRQWYkeMUZQYZ8tGD5HEXBjSBe9d4IBoKBh3zJSXH83c80z88+7pmqf/fv
	 0pViX6/ctMyb8YAuhIIBFg5GgL7yA4aNNv+s6+oIAvRBkqRWzIC3UTDF7eiIb9+I2GSGI
	 xnuoIzmYxl36nuh6o0pjgutj12Apy6qLFx8EAH+PWIX6cdCoNVLHFKtUPexM1UFxA243q
	 gHI+j8lmTQEXvO51LnUpVIC/AUc0Fc5b33EpYpQ+ZVoBg229qOwzcnM6nG6MorPVAw6Fi
	 N3f63Bswl34uw4B/BswXP6dKPyudDJKcl5CmjV5QaFjQzPGw3HjiFErEQ7tFciDTOlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748426;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KNWl1RQI0xgb3s8uLM1lmmWdK4X8AbL8vi4nOestooA=;
	b=2ENKZcJ0tGim+kb2Mv02wnyzS9/4SurVEw6O7y8dHFC0nWXN/r6p/wEg7Z3SAcwlXLVs
	 qpHjeMkadeXCTqs/47Eht/Qb6hWSZ8WIi8dMkaveEPjdsVc8F8g3DgL306rBNsQwQjzzE
	 S8jcwWn6Ns/KC4tWuGQ+8IRvNKBaA84c5eYDd9m4+WZ/dt9JGqNpnR8h2CD3DbAozLWIa
	 //g4X6+kRbzLpRvfxw+iioiQy6RnMT4V/XypCryubMt8lKy9cZu+9srg/rccH11uxAdhN
	 TjLvwXmp7NGeo+BzXUHTqg2o1oQWGbm+7GswmQar3O/+y7jqBuBFJC7HNf5XP4wIUfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUZZrvnu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752F6606A685;
	Tue,  8 Dec 2026 16:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUZZrvnu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2F161F00A06;
	Tue,  8 Dec 2026 16:47:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748426;
	bh=KNWl1RQI0xgb3s8uLM1lmmWdK4X8AbL8vi4nOestooA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IUZZrvnu/XTfcBUF9zGr3GElmnRdGcfuQuKkVUT2m9CAFOsMcOUJw0rypyQ94V2Py
	 y+qWBRVbI5JsNbJF82A34BMLEn65bdLYDg6EvN1n3ixXMWJxNMdFoSnASbWw1Dp/Wp
	 jdrBAUJrN/Ds9l3HY95VYMBpmDOtkM+KM7rfT4rEJNVEUQvWwNbjC8yk1svOGm5FQX
	 x25tgZSd/aUvjl13YKmEs4g3MIb1nAGrorsQ91goSx2uBzZ9sW636ZVwIhEr6qB7Tu
	 tKoD1ZKk/9lJvVNn4E5H0XF/Z5ZashmDIhx0qNxVpZbKnYfoXYEGWjZSRh6MZdK8+w
	 BLYj/Dq4nQ7jg==
Message-ID: <sashiko-outbox-257082@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT 08/19] clk: mvebu: Pass struct device * in clock
 registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org, wsa+renesas@sang-engineering.com, lee@kernel.org
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-8-c6e928b44ea4@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-8-c6e928b44ea4@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 16:47:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: mvebu: early clk_put() exposes parent_name UAF in
  armada-37xx-tbg
- [Low] clk: mvebu: commit message omits devm conversion in
  armada-37xx-xtal.c
--

commit 2d52629c79d5da69e7b9cc67b32bce5e66abc1bb
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

> clk: mvebu: Pass struct device * in clock registration
>
> Clock registration functions allow the clocks to be associated with
> their provider, e.g. to track their runtime PM state. Pass the nearby
> struct device ptr to enable that.
>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

[Severity: Low]
Should the commit message also mention the devm conversion in
drivers/clk/mvebu/armada-37xx-xtal.c?

In addition to passing &pdev->dev, that file switches
clk_hw_register_fixed_rate() and of_clk_add_hw_provider() to their devm
variants and removes armada_3700_xtal_clock_remove().  This changes
teardown so xtal_hw is now unregistered and freed on unbind or error.

[ ... ]

> diff --git a/drivers/clk/mvebu/armada-37xx-xtal.c b/drivers/clk/mvebu/arm=
ada-37xx-xtal.c
> index 43ec90b391ab4..ca49501c4825a 100644
> --- a/drivers/clk/mvebu/armada-37xx-xtal.c
> +++ b/drivers/clk/mvebu/armada-37xx-xtal.c
> @@ -57,19 +57,14 @@ static int armada_3700_xtal_clock_probe(struct platfo=
rm_device *pdev)
>  		rate =3D 25000000;
> =20
>  	of_property_read_string_index(np, "clock-output-names", 0, &xtal_name);
> -	xtal_hw =3D clk_hw_register_fixed_rate(NULL, xtal_name, NULL, 0, rate);
> +	xtal_hw =3D devm_clk_hw_register_fixed_rate(&pdev->dev, xtal_name, NULL=
, 0, rate);
>  	if (IS_ERR(xtal_hw))
>  		return PTR_ERR(xtal_hw);
> -	ret =3D of_clk_add_hw_provider(np, of_clk_hw_simple_get, xtal_hw);
> +	ret =3D devm_of_clk_add_hw_provider(&pdev->dev, of_clk_hw_simple_get, x=
tal_hw);
> =20
>  	return ret;
>  }

[Severity: Medium]
Can switching armada-37xx-xtal to devm_clk_hw_register_fixed_rate() expose
a use-after-free of parent_name in armada_3700_tbg_clock_probe()?

Previously, armada_3700_xtal_clock_remove() only called
of_clk_del_provider() and never unregistered xtal_hw, so core->name was
never freed.  Now unbinding armada-37xx-xtal unregisters the clock and
frees core->name, which __clk_register() heap-allocated from devicetree.

CPU0                              CPU1
armada_3700_tbg_clock_probe()
  parent =3D clk_get(dev, NULL)
  parent_name =3D __clk_get_name()
  clk_put(parent)
  devm_platform_ioremap_resource()
                                  unbind armada-37xx-xtal
                                    ...
                                      clk_hw_unregister()
                                        __clk_release()
                                          kfree_const(core->name)
  clk_hw_register_fixed_factor()
    ...
      kstrdup_const(parent_name)  <-- use-after-free

With fw_devlink=3Doff and no other consumer holding a reference to xtalclk,
unbinding armada-37xx-xtal during armada_3700_tbg_clock_probe() leaves
parent_name dangling.  clk_hw_register_fixed_factor() then reads freed
memory in clk_cpy_name(), which can corrupt parent names or oops.

Holding the parent reference in armada_3700_tbg_clock_probe() until after
the clk_hw_register_fixed_factor() loop would keep parent_name valid.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-topic-clk_=
chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com?part=3D8
