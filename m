Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403092;
	b=XhYsKLzdamSGBrQ6U/T1dfeNPzMuLNGJrgVhhXheXW+Or+TlHVe5cCGLNcHm/FuwBfPu
	 dpSYsOZ+kXh8c9N4Tq+HNgG9sCcOqCl5UewEh4rB42nN/xwJz9uQ9bw06eZeCmDI+pSdk
	 VSgsf6lLEcQnIPDsDNuq3oHyzo4CmZVzxvyEUhD/QnsW1Q8Q4KR3/klJwdPw3O3GcvlHw
	 csVc981cmJ1tftmgsRXrvmIUFnJQimdVfFsh3th/EmuTw6niOCR+DHyfz6HbiIePaktwX
	 dTLnkotl1IpTK84P6eD1MYhqzSntZzp5xEtvduZ8RGRgWE9VfVojXs+4HfdGDONCGJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403092;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8Rcht0U8qrCfYvAugAHL8vbA96gRSJ/S7cPD0EtjPvA=;
	b=endBL+Iy+bpJYhl6AHgtgcHHTtLJdfegaoCxyqagmBkSBEkNxukaaQ/4bq+SOye2u1LV
	 uKGMjXcVAL1/X/rhxpH56AYB+q/G0SYl0OJPPJdYVGaed6duu8Be/tjHlrMbQ14D6O9r5
	 YKw3+FYYlr2jY6eioSTeN3ebTNVUfiMdO9I+/HC4sjrWls9yXROx82d6jZ/9W+nCNBtTS
	 inPCf0FVB0MFFBKhjceXHaKjUtiLVSg5omUDYDrR3SQCXdmdzwyjZ4yOoeMq+MYRNcF/B
	 5k0+ZZ10ujxObmWRet0TllLUkqSYbgyO3PjQa90rli39Knxgh1W5z1ejY9ccTYNoD7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDGM6B37;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39285606A322;
	Fri,  4 Dec 2026 16:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDGM6B37
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 847521F00937;
	Fri,  4 Dec 2026 16:51:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796403091;
	bh=8Rcht0U8qrCfYvAugAHL8vbA96gRSJ/S7cPD0EtjPvA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZDGM6B3767TemVDKf81AyAVErxPoJKjLP1M2PAV0m32j4kgYeEylvxmXOHQExXCkf
	 sMeNNCoRc7mEUe7mu5X66jzrM5R/BFzF95r8RhhWWbxBK64VfW2A5QrnRs2aIenRev
	 nac5kUo0N7PKqBPKCicVYogbnkNZOCL4nIDyca7aBBWPZvJ5TfaDpOpzmTRgcHADnS
	 x5gXrXfWDJPP9QCgLDL3YZM38gJTjmpMVzeWS0sqml4GahLadZGPPpghW0xY8Cj3/7
	 90LRbySzjEPRIZzq7Mg0oBzoF90EHfdK/4cEgdE7VRAF9X4y9BkHLyjjMJoyZFQFbn
	 C35AMu7ggN3Ug==
Message-ID: <sashiko-outbox-250237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 08/13] pinctrl: berlin: add Synaptics SL2610 pin
 controller support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jisheng Zhang" <jszhang@kernel.org>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261204140732.31223-9-jszhang@kernel.org>
References: <20261204140732.31223-1-jszhang@kernel.org>
 <20261204140732.31223-9-jszhang@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 16:51:30 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] pinctrl: berlin: UAF on sl2610-pinctrl unbind or module unload
- [Medium] pinctrl: berlin: memory leak on error in
  berlin_pinctrl_dt_node_to_map()
- [Medium] pinctrl: berlin: unsafe parent node reuse in
  sl2610_pinctrl_probe()
- [Low] pinctrl: berlin: berlin_pinconf_group_get() returns wrong
  unsupported errno
- [Low] pinctrl: berlin: PINCTRL_SL2610 Kconfig blocks isolated pinctrl
  tree builds
--

commit 4f61b6f2c7486fb1374b1521f40ce612d38b00ad
Author: Jisheng Zhang <jszhang@kernel.org>

pinctrl: berlin: add Synaptics SL2610 pin controller support

This commit adds the Synaptics SL2610 SoC and MCU pin controller driver,
defining their pin groups, mux functions, and pad configuration registers,
and binding to the platform devices created by the parent system controller.

> diff --git a/drivers/pinctrl/berlin/Kconfig b/drivers/pinctrl/berlin/Kcon=
fig
> index abb1c912b9ba0..0ed25151caf41 100644
> --- a/drivers/pinctrl/berlin/Kconfig
> +++ b/drivers/pinctrl/berlin/Kconfig
> @@ -32,4 +32,19 @@ config PINCTRL_BERLIN_BG4CT
>  	depends on OF
>  	select PINCTRL_BERLIN
> =20
> +config PINCTRL_SL2610
> +	tristate "Synaptics SL2610 pin controller driver"
> +	depends on MFD_SL2610_SYSCON

[Severity: Low]
As reported by Linus Walleij on v2 [1], does this hard dependency on
MFD_SL2610_SYSCON prevent PINCTRL_SL2610 from being enabled or
compile-tested when the pinctrl patches are applied in isolation?

MFD_SL2610_SYSCON is added by commit "mfd: synaptics: add SL2610 system
controller support", while pinctrl-sl2610.c has no build-time dependency on
it beyond syscon_node_to_regmap() and platform_device_id matching.  Allowing
COMPILE_TEST here (for example, depends on MFD_SL2610_SYSCON || COMPILE_TES=
T)
and splitting the pinctrl changes into a standalone series would let the
pinctrl tree take them independently.

[ ... ]

> diff --git a/drivers/pinctrl/berlin/pinctrl-sl2610.c b/drivers/pinctrl/be=
rlin/pinctrl-sl2610.c
> new file mode 100644
> index 0000000000000..90b2538597cc7
> --- /dev/null
> +++ b/drivers/pinctrl/berlin/pinctrl-sl2610.c

[ ... ]

> +static void sl2610_pinctrl_clear_node(void *data)
> +{
> +	device_set_node(data, NULL);
> +}
> +
> +static int sl2610_pinctrl_probe(struct platform_device *pdev)
> +{
> +	struct device *dev =3D &pdev->dev;
> +	const struct berlin_pinctrl_desc *desc =3D
> +		(void *)platform_get_device_id(pdev)->driver_data;
> +	struct regmap *regmap;
> +	int ret;
> +
> +	regmap =3D syscon_node_to_regmap(dev->parent->of_node);
> +	if (IS_ERR(regmap))
> +		return dev_err_probe(dev, PTR_ERR(regmap), "Failed to get syscon regma=
p\n");
> +
> +	device_set_node(dev, dev_fwnode(dev->parent));
> +	ret =3D devm_add_action_or_reset(dev, sl2610_pinctrl_clear_node, dev);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can reusing the parent syscon node with device_set_node() and clearing it
in sl2610_pinctrl_clear_node() misreport the device modalias and race with
driver binding to cause a NULL pointer dereference?

Because device_set_node() leaves dev_of_node_reused(dev) false,
of_device_modalias() and of_device_uevent_modalias() report the parent
syscon OF modalias instead of platform:sl2610-soc-pinctrl on probe, and
clearing dev->of_node on a live device during unbind can emit "(null)" in
lockless sysfs modalias/uevent reads.

In addition, of_match_device() matches sl2610_syscon_driver against the
child pinctrl device while dev_of_node_reused(dev) is false.  Because
bind_store() calls driver_match_device() without device_lock(dev) and then
attaches without re-matching, racing sysfs bind on sl2610-syscon against
unbinding sl2610-pinctrl hits a NULL dereference:

CPU0                              CPU1
bind_store() [sl2610-syscon]
  driver_match_device()
    of_match_device() -> match
                                  unbind [sl2610-pinctrl]
                                    devres_release_all()
                                      sl2610_pinctrl_clear_node()
                                        dev->of_node =3D NULL
                                    device_set_driver(dev, NULL)
  device_driver_attach()
    sl2610_syscon_probe()
      data =3D device_get_match_data() -> NULL
      data->cells  <-- NULL pointer dereference

Calling platform_device_set_of_node_from_dev(pdev, dev->parent) instead of
device_set_node() and sl2610_pinctrl_clear_node() sets
dev_set_of_node_reused(dev), takes a balanced OF node reference, and avoids
clearing dev->of_node on a live device.

> +
> +	return berlin_pinctrl_probe_regmap(pdev, desc, regmap);

[Severity: Medium]
When pinconf map allocation fails for these BERLIN_PINCTRLCONF_GROUP
controllers, does berlin_pinctrl_dt_node_to_map() leak the reserved
pinctrl_map array and any previously duplicated config arrays?

In commit "pinctrl: berlin: add optional pinconf support", the error path
frees only the temporary configs buffer:

drivers/pinctrl/berlin/berlin.c:berlin_pinctrl_dt_node_to_map() {
    ...
		if (num_configs) {
			ret =3D pinctrl_utils_add_map_configs(pctrl_dev, map,
					&reserved_maps, num_maps, group_name,
					configs, num_configs,
					PIN_MAP_TYPE_CONFIGS_GROUP);
			if (ret < 0)
				goto exit;
		}
	}

exit:
	kfree(configs);
	return ret;
}

When pinctrl_utils_add_map_configs() returns -ENOMEM (or
pinctrl_utils_add_map_mux() fails), dt_to_map_one_config() returns
immediately without calling dt_free_map(), so *map and earlier per-group
config copies leak unless the error path calls
pinctrl_utils_free_map(pctrl_dev, *map, *num_maps).

[Severity: Low]
Does berlin_pinconf_group_get() return -EOPNOTSUPP instead of -ENOTSUPP for
unsupported pinconf parameters or groups without pinconf registers?

In commit "pinctrl: berlin: add optional pinconf support",
berlin_pinconf_group_get() returns -EOPNOTSUPP when conf_bits is zero and
in the default switch case, but pinconf_generic_dump_one() only skips
-EINVAL and -ENOTSUPP:

drivers/pinctrl/pinconf-generic.c:pinconf_generic_dump_one() {
    ...
		if (ret =3D=3D -EINVAL || ret =3D=3D -ENOTSUPP)
			continue;
		if (ret) {
			seq_printf(s, "ERROR READING CONFIG SETTING %d ", i);
			continue;
		}
    ...
}

Reading the pinconf-groups debugfs file will therefore print error messages
for every unsupported generic parameter on SL2610 groups and for all
parameters on legacy Berlin SoCs.

> +}
> +
> +static struct platform_driver sl2610_pinctrl_driver =3D {
> +	.probe =3D sl2610_pinctrl_probe,
> +	.id_table =3D sl2610_pinctrl_ids,
> +	.driver =3D {
> +		.name =3D "sl2610-pinctrl",
> +	},
> +};
> +module_platform_driver(sl2610_pinctrl_driver);

[Severity: High]
Can unloading pinctrl-sl2610 or unbinding its platform device via sysfs
cause a use-after-free in bound pinctrl consumers?

Because sl2610_pinctrl_probe() borrows the parent syscon fwnode after the
parent has already claimed fwnode->dev, fw_devlink links DT consumers to
sl2610-syscon rather than to the child pinctrl devices.  In
drivers/pinctrl/berlin/berlin.c, berlin_pctrl_desc leaves link_consumers
false so pinctrl_link_add() adds no consumer device links, and omits
pins/get_group_pins so pin_request() never takes a module reference (and
berlin_pctrl_desc.owner is built-in berlin.c's THIS_MODULE).

Running rmmod pinctrl-sl2610 or unbinding via sysfs therefore runs
pinctrl_unregister() -> kfree(pctldev) and unmaps the module data while
consumers remain bound with dangling setting->pctldev and dt_map->pctldev
pointers.  A subsequent consumer unbind (pinmux_disable_setting() or
dt_free_map()) or pinctrl state change deterministically dereferences the
freed pctldev and unmapped module memory.

Setting link_consumers =3D true in berlin_pctrl_desc ensures consumer device
links unbind consumers before pinctrl_unregister() runs.

[1] https://lore.kernel.org/r/CAD++jL=3DTE0pF60vR-Y=3D=3Dz2LDfs4n2rvfZ5FMOu=
EoFsD2PwMXhw@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204140732.3122=
3-1-jszhang@kernel.org?part=3D8
