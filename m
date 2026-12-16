Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390232;
	b=PbYfKL0SU2fBwWrFKzqikw5qWBHt2mzfB/twRhr0G4HjboSKHiIfdMwwjCOzVq1ozAjD
	 vlVT7LCIQXRMRylYnSxneY66AUL53hf6jxO/Zh9HGww2igwdERuU+OJvJs8AfP2CrC9lA
	 +dO+S6brcw2A9CyahqioNkyU+eg7NQ4Bm5xZY9N5WrrpDEkOz4cBIQqlj+RZ57Xhd6hrw
	 9iUl5wIpqfo9tTen4haZIuuu4Pm2nmfeapSwbz+p8mKfPRB4ubdTQWYPoB5+2uA9MNu34
	 rvHITRRZmw6VJT1DcOCe2xGDSWNy3rWKfYABvqYRcpPFooxDfvoMS1qFzvmXMQe0YCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390232;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zHpfqfY8tXdYytQ962xGzRvuU+QVbdLMLnIGaK98pyw=;
	b=NrhzbBg2OM6P2q0a1UBkh1R0xYnwadGEBox/ZQbjKaDs/FVcFuQ7NdaIrpP7TybteVKQ
	 vxAbS6Tyw6ERwspVS7vkn3lzbOl4v6HKzP8vj20/hmTL1JS3aqi3J1su9KsHOoDlFEjKz
	 kpQLI0wCNADDEECwDKpCafRAiMUlScAu5o2kTJETWhRNAazSnN0zGHhwvIM60P9x9z3lT
	 PNT2zu9lSj+9tzTdLfwGD5DYGEcmuMukgl+wV2qC4h6ij6t7LtCKejjHukLRMZr6jrPJv
	 l8cCJQod9U6Sd1a/Nd2aVEeTvQEvecOZCvo15abtF+lUxRhuneOWnQxj6AWcz75sCLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzcS9nrQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59467606A31D;
	Wed, 16 Dec 2026 03:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzcS9nrQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2E601F00936;
	Wed, 16 Dec 2026 03:03:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797390231;
	bh=zHpfqfY8tXdYytQ962xGzRvuU+QVbdLMLnIGaK98pyw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DzcS9nrQwtWS6HvAEThdDjJHIck4wRKbddxh1HM674eu9SdjPLtOFyeFVC/6UniG1
	 eqxHLRwuUAUCBsS1b+TNH5pKkGzsruNswLspfJ/Vu6OYyAY2tNSPhcGwDL2oUEcC7i
	 DQWv7/40tsOHmpo2+iBDox4njPSnIMh4oJ79SU4ZPAhs26BVyS9AQEIMw2evk4zBxV
	 t+x6ycCIUa+cXA3Cb1m+YUhlDWNgfkGgQR3rFSLTDCF1IAShIpjref+DsIdxdUFOC5
	 pZ2kqB6Fbzvi0Ph47Y6qq8RJOOv/CyIc+xMYkyYhKAnNYNk87F2LRQHRr3UZCfJ5oq
	 Hbz20ooMOqInw==
Message-ID: <sashiko-outbox-271928@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 8/9] clk: realtek: Add RTD1625-ISO clock controller
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yu-Chun Lin" <eleanor.lin@realtek.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216024639.3411373-9-eleanor.lin@realtek.com>
References: <20261216024639.3411373-1-eleanor.lin@realtek.com>
 <20261216024639.3411373-9-eleanor.lin@realtek.com>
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
Date: Wed, 16 Dec 2026 03:03:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: realtek: static clk_hw causes NULL deref on
  rtd1625_iso_probe() retry
--

commit 39c9043a3b4b50956a0d075b2610ee9600049517
Author: Cheng-Yu Lee <cylee12@realtek.com>

clk: realtek: Add RTD1625-ISO clock controller driver

This commit adds the RTD1625 ISO and ISO-S domain clock controller driver,
defining the gate clocks and registering them via rtk_clk_probe().

> diff --git a/drivers/clk/realtek/clk-rtd1625-iso.c b/drivers/clk/realtek/=
clk-rtd1625-iso.c
> new file mode 100644
> index 0000000000000..f7fd346ea9641
> --- /dev/null
> +++ b/drivers/clk/realtek/clk-rtd1625-iso.c
> @@ -0,0 +1,140 @@

[ ... ]

> +static RTK_CLK_REGMAP_GATE_FW_NAME(clk_en_usb_p4, "clk_sys", 0, 0x4, 0, =
0);
> +static RTK_CLK_REGMAP_GATE_FW_NAME(clk_en_usb_p3, "clk_sys", 0, 0x4, 1, =
0);

[ ... ]

> +static int rtd1625_iso_probe(struct platform_device *pdev)
> +{
> +	const struct rtk_clk_desc *desc;
> +
> +	desc =3D device_get_match_data(&pdev->dev);
> +	if (!desc)
> +		return -EINVAL;
> +
> +	return rtk_clk_probe(pdev, desc);
> +}

[Severity: Medium]
Can passing the static clk_hw instances in desc to rtk_clk_probe() cause a
NULL pointer dereference if probe is deferred and retried?

rtk_clk_probe() registers each clk_hw via devm_clk_hw_register() before
calling devm_of_clk_add_hw_provider().  __clk_register() clears hw->init to
NULL on the first attempt, and devm_clk_hw_unregister_cb() does not restore
it when probe unwinds.

If devm_of_clk_add_hw_provider() returns -EPROBE_DEFER from
of_clk_set_defaults() (for example, when an assigned-clocks phandle
references an unprobed provider), the retry enters __clk_register() with a
NULL hw->init and dereferences init->name.

A second matching device node would also overwrite the first controller's
desc->clks[i]->regmap pointers in place before crashing the same way.
Allocating per-device copies of the clock structures in probe would avoid
both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216024639.3411=
373-1-eleanor.lin@realtek.com?part=3D8
