Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151671;
	b=TZyhuuVOr1ZOeeoZ8IiM31CTl3i3ZpMue2vLrK+G9NrgFk9sknf7Jo+6STqJU9ZXbnfy
	 Sxi0JcHxRfbYtisOJ33MkXV+76hw8jcoNODK/B13P03NB9CrNk+YTef/6I4vUPb6B3Dwc
	 FaqUZhNrRK/NoohOyujtV9enJ2MVA4+ReMQbLt8AboEd9S3trZiUYwZNpID+jqfEqnja7
	 55oKqB8EkN91+74AzPtOh8CGQaRSjP4UhCxRUQHIzUDFJ0PB3cLWeI2MrntMejxp5qe2E
	 YoUPEb1UOJQo2DroOGQrlTOWllESKPmr3UpZGOtsvC5YW4r0mo2kGdhAQkI739KAKUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151671;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p5mQVIAoCGDNDDTGcgpwNPGT89VX6+6cxRMxcF8vReY=;
	b=VDnQ+Guwps8Au5T36czyIebPbLjJSAsQ1wo98x3cKmoFJaoGiEkQ/QNWyvzXM3sF4hGW
	 12ZmvsD6Uv4PW1y/kgWQE61TAjrl8KjYTA66soQWik9lYlATkZbJOnV8xDI7xQwA2TWYi
	 zdkJqas/EJ/Qs5I5GIbLwq9K7jxYxCqgs+JWU0VdRG30MnWGd/qA+50P6A7B4Yc5mgQpT
	 mX3ixriV3hAnGwgzoFEP0HwtOFGZZt8tV5oE9juBb45Il9B5+lsyh9ixmdZKmCoNqgFGt
	 i0aNAoGApqV1zFhq06lcRXrXSBWnfJC8fFGvANDUzexmwTLV1ZQYZ8m9U8Zy3cF9I3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P60ju3FR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9214D606A31D;
	Sun, 13 Dec 2026 08:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P60ju3FR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEA551F01563;
	Sun, 13 Dec 2026 08:47:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151671;
	bh=p5mQVIAoCGDNDDTGcgpwNPGT89VX6+6cxRMxcF8vReY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P60ju3FRz0ijFL1mJyr0lQayyK5pLgd9HEhrRBBXItMzr+zMo7ASLAABLoA7YkyMg
	 duCfclwNthXZHuTJmm7ZyYhSL1YigCT3tyydzsXQl6uNRJZa8Vpo17zTAsgexfcOII
	 qu13pVufZ8nxWd2wzRzrtlpDRPsnPFs8+mpXi4w8zXAQu3Boc2pxj+d4b7J1x9XmaW
	 nNXrCrXYm+PLiCIZnghMuf43VlOhPd/SDqFzWC+lAree6sabN8b2E5XxpUAroCNz4S
	 LZi1rt1dTKWj+OLRGftrAfTqvTny5ZHwNwxcnFwgF47l9asP58zcnovy6wpn5WQhr1
	 CjRZjq2HGiW7w==
Message-ID: <sashiko-outbox-266474@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] clk: mediatek: Add MT6983 multimedia clock
 controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-clk-v1-4-040b3aa93f07@yahoo.com>
References: <20261213-aries-clk-v1-0-040b3aa93f07@yahoo.com>
 <20261213-aries-clk-v1-4-040b3aa93f07@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:47:50 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] clk: mediatek: mt6983-disp CLK_IS_CRITICAL causes unpowered
  MMIO writes
- [High] clk: mediatek: mt6983-disp bank-2 gates use wrong
  disp0_sel/disp1_sel parents
- [Medium] clk: mediatek: mt6983-vdec probe fails without
  PM_GENERIC_DOMAINS or genpd
--

commit 212c79fa804c30e3c8da76a3ed8b0121d4304443
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

clk: mediatek: Add MT6983 multimedia clock controllers

This patch adds clock gate drivers for the MediaTek MT6983 camera,
display, video decoder, and video encoder subsystems, including a genpd
notifier in the video decoder clock driver to keep its LARB clock
enabled during bus isolation.

> diff --git a/drivers/clk/mediatek/clk-mt6983-disp.c b/drivers/clk/mediate=
k/clk-mt6983-disp.c
> new file mode 100644
> index 0000000000000..aaba12744deff
> --- /dev/null
> +++ b/drivers/clk/mediatek/clk-mt6983-disp.c

[ ... ]

> +	GATE_DISP_FLAGS(1, CLK_DISP0_APB_BUS, "disp0_apb_bus", "disp0_sel", 1, =
CLK_IS_CRITICAL),

[ ... ]

> +	GATE_DISP_FLAGS(1, CLK_DISP0_SMI_SUB_COMM, "disp0_smi_sub_comm", "disp0=
_sel", 20,
> +			CLK_IS_CRITICAL),

[Severity: High]
Can marking these APB bus and SMI gates (and the matching disp1_clks
entries) with CLK_IS_CRITICAL cause unpowered MMIO writes during probe?

Neither disp0_desc nor disp1_desc sets need_runtime_pm, and
mtk_mmsys_probe() registers the child clock device without resuming the
display power domain.  During clk_hw_register() -> __clk_core_init(),
the clock framework immediately prepares and enables every
CLK_IS_CRITICAL clock, writing to disp_1_cg_regs.clr_ofs while the
domain (such as DISPSYS1 on single-panel devices) may still be powered
off, risking an AXI bus hang or SError.

This also keeps disp0_sel, disp1_sel, and their parent PLLs enabled
permanently and leaves CCF enable counts out of sync with hardware state
after a display power-domain cycle.

> +	GATE_DISP(2, CLK_DISP0_DSI_CLK, "disp0_dsi_clk", "disp0_sel", 0),
> +	GATE_DISP(2, CLK_DISP0_DP_CLK, "disp0_dp_clk", "disp0_sel", 1),
> +	GATE_DISP(2, CLK_DISP0_26M_CLK, "disp0_26m_clk", "disp0_sel", 11),
> +};

[Severity: High]
Should these bank-2 gates (and their disp1_clks counterparts) be
parented to dsi_occ_sel, dp_sel, and clk26m instead of disp0_sel and
disp1_sel?

mtk_clk_register_gate() unconditionally sets CLK_SET_RATE_PARENT on
every MediaTek gate.  When mtk_dpi_set_pixel_clk() calls clk_set_rate()
on the DP pixel clock during modesetting, the request propagates to
disp0_sel or disp1_sel instead of the TVDPLL-backed dp_sel mux,
corrupting the display pipeline bus clock while leaving dp_sel
unconfigured.

Enabling these gates also leaves dsi_occ_sel and dp_sel disabled, and
CLK_DISP0_26M_CLK and CLK_DISP1_26M_CLK report the dynamic
disp0_sel/disp1_sel rate instead of 26 MHz.

> diff --git a/drivers/clk/mediatek/clk-mt6983-vdec.c b/drivers/clk/mediate=
k/clk-mt6983-vdec.c
> new file mode 100644
> index 0000000000000..f6c52df57e2c0
> --- /dev/null
> +++ b/drivers/clk/mediatek/clk-mt6983-vdec.c

[ ... ]

> +	vdec->notifier.notifier_call =3D mt6983_vdec_clk_power;
> +	ret =3D dev_pm_genpd_add_notifier(dev, &vdec->notifier);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "registering power-domain notifier\n");

[Severity: Medium]
Can mt6983_vdec_clk_probe() fail when CONFIG_PM_GENERIC_DOMAINS is
disabled or no genpd is attached to the device?

COMMON_CLK_MT6983_VDECSYS does not depend on or select
PM_GENERIC_DOMAINS, and ARCH_MEDIATEK does not select it either.  When
CONFIG_PM_GENERIC_DOMAINS is disabled, dev_pm_genpd_add_notifier()
returns -EOPNOTSUPP (and -ENODEV when no power domain is attached, such
as with CONFIG_MTK_SCPSYS_PM_DOMAINS disabled), leaving all video
decoder clocks unregistered.

Either COMMON_CLK_MT6983_VDECSYS should depend on PM_GENERIC_DOMAINS, or
the notifier registration should be skipped when dev->pm_domain is NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-clk-=
v1-0-040b3aa93f07@yahoo.com?part=3D4
