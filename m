Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779297;
	b=h5fTax+Vo0cWosMFQDE6gs0GKW6CfzQp31wVbE4jPVsL/s8qsLgcOEDR//VId321l/yk
	 RWCbxWqBZSbbCDm4hFdugacWg9cgzlLNZ/73O4gyL9gOgSw/2qSNHw3ttql9L7JoogD0b
	 pqOl1omV5m2FJVzwvGVp0FZAihyx7K1DXvej2j5rifiQb7/6d9UVSItGnE1eRUxk2QzEx
	 oEVGWL6NIZ/wCOCmfbNZXf74/M1g3RQwNxjzOYUodzEUyWt/X08A1gsJxajJ4bE6RtIU6
	 CVsLAhJdZhFYyZt33F2yBQ79fGOYuBrk/k89P/sXFQD5LxMqieFfTupeqXoaGR4DHTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779297;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rFsP+gTpeLv/Ep/mYHHkCIGxjs0BdVBsYFDBqruec+Q=;
	b=2vWnGUQ+HUKV4AxpeNggQcFT+SV3gR2FQLcp5OVbXaMp8T6cHQG/f8hm/hkOeWKqMMIs
	 gYPFIat4d6kgSskpbVclrHKuAdWwgUShJbA3kgm005BUasD+BZFPQbkjjrQJyVNPvFBti
	 dkQhYcngsrQPvnqM5PAw51mYVDr5XFo44ZVMTSsoyeZdupx2XlNljDqHq8GvSGAq8LnXH
	 /ZCpS1YppORrloCM0sr8UEJ7yupzvVEi49ynEst3InZFjU5pwUHDWAi83bgI7PKsK9Tli
	 VTCtgtFxeO4xYf+c16oefBXS5a5bgpiAk9inylvbSWL4mtP1iE8VjaIXgfnvbHdxwIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kp56REcG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65FE5606A31A;
	Sun, 20 Dec 2026 15:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kp56REcG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9789B1F000D9;
	Sun, 20 Dec 2026 15:08:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779297;
	bh=rFsP+gTpeLv/Ep/mYHHkCIGxjs0BdVBsYFDBqruec+Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kp56REcGsoQzPu7zaBCA591onYqo81yWpxdeNfZdiXFLld+yDa1gzLHuT0xWAz9Na
	 mORQ2tbKk0/INiA0xxJFNggxptVqRtJY3TZJ97jHU8ruaFtHF+KYzIClK/2Ym71sUc
	 0RIUZZyDmjWibcAhla7KYIblUiHvXaBjrTu1lo97LtCOM4034xzylLa0TwpRWp74YY
	 woLfJbkyrjONXkpLlow6mXpvDqJJ6w/Dddb21Tws7ngyhdinfLxNFWg5RysxRYiXOg
	 dBBrQZQIeofD2kqCVXCEhtaIdQt0rim4Q42X4yVI27t9C/GGgFcVcUWeTIFSTsvv87
	 zMdiLKKCUXBPg==
Message-ID: <sashiko-outbox-280480@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] phy: samsung-usb2: Add Exynos7420 HSIC support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-4-54976033741d@gmail.com>
References: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-0-54976033741d@gmail.com>
 <20261220-phy-samsung-usb2-exynos7420-hsic-v2-4-54976033741d@gmail.com>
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
Date: Sun, 20 Dec 2026 15:08:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] phy: samsung-usb2: incomplete HSIC reset in
  exynos7420_hsic_power_on()
- [Low] phy: samsung-usb2: wrong rollback sequence in
  exynos7420_hsic_power_off()
--

commit 544c4a52115ddfc7d28c3e7af13b13fde6369c87
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

phy: samsung-usb2: Add Exynos7420 HSIC support

This commit adds Exynos7420 HSIC PHY support to the shared Samsung USB2 PHY
driver, switching the driver lock from a spinlock to a mutex and adding
extra clock rate configuration and validation on power-on.

> diff --git a/drivers/phy/samsung/phy-exynos7420-usb2.c b/drivers/phy/sams=
ung/phy-exynos7420-usb2.c
> new file mode 100644
> index 0000000000000..00ebc5ff60896
> --- /dev/null
> +++ b/drivers/phy/samsung/phy-exynos7420-usb2.c

[ ... ]

> +	/*
> +	 * Follow the Exynos7420 CAL sequence. Release the host reset
> +	 * before configuring HSIC without a separate PHY reset pulse.
> +	 */
> +	val =3D readl(drv->reg_phy + EXYNOS_7420_HOSTPHYCTRL0);
> +	val &=3D ~EXYNOS_7420_HOSTPHYCTRL0_PHYSWRSTALL;
> +	writel(val, drv->reg_phy + EXYNOS_7420_HOSTPHYCTRL0);
> +
> +	val =3D readl(drv->reg_phy + EXYNOS_7420_HSICPHYCTRL1);
> +	val &=3D ~(EXYNOS_7420_HSICPHYCTRL1_REFCLKSEL_MASK |
> +		 EXYNOS_7420_HSICPHYCTRL1_REFCLKDIV_MASK |
> +		 EXYNOS_7420_HSICPHYCTRL1_SIDDQ |
> +		 EXYNOS_7420_HSICPHYCTRL1_FORCESLEEP |
> +		 EXYNOS_7420_HSICPHYCTRL1_FORCESUSPEND |
> +		 EXYNOS_7420_HSICPHYCTRL1_PHYSWRST);
> +	val |=3D EXYNOS_7420_HSICPHYCTRL1_REFCLKSEL_DEFAULT |
> +	       EXYNOS_7420_HSICPHYCTRL1_REFCLKDIV_12;
> +	writel(val, drv->reg_phy + EXYNOS_7420_HSICPHYCTRL1);

[Severity: Medium]
Does exynos7420_hsic_power_on() leave the HSIC PHY incompletely reset on
boot or across EHCI suspend/resume?

exynos7420_hsic_power_off() sets HOSTPHYCTRL0_PHYSWRSTALL and HSICPHYCTRL1
SIDDQ, FORCESLEEP, and FORCESUSPEND without asserting PHYSWRST.  On the next
power-on, PHYSWRSTALL is cleared while those power-down bits are still set,
and no PHYSWRST pulse is issued after configuring the reference clock.

Sibling drivers such as exynos5250_power_on() pulse PHYSWRST high for 10 us
before clearing it.  If firmware already cleared PHYSWRSTALL and PHYSWRST
before boot, this path never pulses reset at all, so the HSIC PHY may fail
to initialize cleanly or recover after suspend/resume.

Also, unlike exynos5250_power_on() which overwrites HSICPHYCTRL1, this
read-modify-write omits BIT(2) (EXYNOS_5250_HSICPHYCTRLX_UTMISWRST), which
could leave the PHY stuck in UTMI reset if that bit was set beforehand.

[ ... ]

> +static int exynos7420_hsic_power_off(struct samsung_usb2_phy_instance *i=
nst)
> +{
> +	struct samsung_usb2_phy_driver *drv =3D inst->drv;
> +	void __iomem *host =3D drv->reg_phy + EXYNOS_7420_HOSTPHYCTRL0;
> +	void __iomem *hsic =3D drv->reg_phy + EXYNOS_7420_HSICPHYCTRL1;
> +	u32 host_ctrl =3D readl(host);
> +	u32 hsic_ctrl =3D readl(hsic);
> +	int ret;
> +
> +	writel(host_ctrl | EXYNOS_7420_HOSTPHYCTRL0_PHYSWRSTALL, host);
> +	writel(hsic_ctrl | EXYNOS_7420_HSICPHYCTRL1_SIDDQ |
> +	       EXYNOS_7420_HSICPHYCTRL1_FORCESLEEP |
> +	       EXYNOS_7420_HSICPHYCTRL1_FORCESUSPEND, hsic);
> +
> +	ret =3D regmap_clear_bits(drv->reg_pmu, EXYNOS_7420_USB_ISOL_HSIC_OFFSE=
T,
> +				EXYNOS_7420_USB_ISOL_HSIC_ENABLE);
> +	if (ret) {
> +		/* The PHY core retains the power reference on error. */
> +		writel(hsic_ctrl, hsic);
> +		writel(host_ctrl, host);
> +	}

[Severity: Low]
Does this error rollback restore HSICPHYCTRL1 and HOSTPHYCTRL0 in the wrong
order and skip the settling delay?

When regmap_clear_bits() fails, the PHY core keeps power_count non-zero, but
this restores hsic_ctrl while HOSTPHYCTRL0_PHYSWRSTALL is still asserted and
omits the fsleep(50) delay from exynos7420_hsic_power_on().  Restoring
host_ctrl first and waiting fsleep(50) would match the bring-up sequence.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-phy-samsun=
g-usb2-exynos7420-hsic-v2-0-54976033741d@gmail.com?part=3D4
