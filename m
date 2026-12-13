Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156965;
	b=vweK1JSmtoAZb1rkNbW9MCJGE9MNe/YNXQlypj/4XSWhsO+jf0sPGDx5UXi0+chvEmht
	 oe6knLRnQYHDNAr2dpZr/xjb7dwsFgBW3tpd34y2y5TKXaw+mKsv+4lPuwxn6pvczl/ci
	 8JBI+tRyXw/8bhqbhxrBhDccqMOsRWE4qhWbfPKgM5J/7dKlAyUlwizdAIbfpfu8WrPAA
	 xGkN9wy4yaxwAd9NaVgeMNP8xgvq/rV/WDSJlMHoHl8hsg0Qxry81POlqNHL61bS3uuD0
	 Xu2y75ej7aMxUXgrV4BJMf0iNbamy3am79cLMIh4xJnvuS2CUDd0NPouaEj/ZAg1bnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156965;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vQQTs0i4HN80UudUBHJ+fN2Rl3KLGs1D5gE/hy4UgLo=;
	b=RKwNpeFXX2SFfL5dcJ7emuZYN0xypPOJFL4njySL4U0JQkt7M+VUuntRcoYoKGPeqmhi
	 QGYctvWUHOFquF4bbSAUOMa95pIrQombgyY1PmFtxrND1+fWTWX42g9RauDx2j9i8/WnY
	 8e+LNTJ98SH93RwYPpDCqoCK5jLPCaefMmi3vjFUe8EK5M4LkwOAVuEBrQk45Hskv2kkW
	 D4dTIUotro2qM4bHjefM8GwjcOPChgfc8p+sidftg9s0lw5YCqLrrCtmlH3zjKhgh0/+/
	 PqH8fc85p04rpGdWqNwR0KvM4InzXGmuLzNc8/DGnNQP+/lQffGxiGUZ7Sr3HDrFmMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+Lx0Wcw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC56606A68D;
	Sun, 13 Dec 2026 10:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+Lx0Wcw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD7AF1F00936;
	Sun, 13 Dec 2026 10:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797156965;
	bh=vQQTs0i4HN80UudUBHJ+fN2Rl3KLGs1D5gE/hy4UgLo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K+Lx0WcwvoR3u1wkL8A9/Af+WnNg7QVhBwmi3ZBWeojZHHg8KHjYEbLsKZoq/zy8Y
	 t9dQXWVqSLlfH1MtEFQr+wce6DYIQmw7UCyUXnCw6k7GA41NFyNOFgrRGdjsWH6cIZ
	 R++ImHmEaaQI1jrmMUzDTW7EdOG8394s0f89Khdp2wpg8t3zNkwxLPkQdkCtuyVFMK
	 XVCUiPIioxRaRAXPsY/Idjilv5H5LFhYFIschnYgw6GOI4Iaz1/yswEy+zmA6u5apB
	 9BYxd39LPiSqByp4iOSxNqO0JDqEeaAsMUZXP9EMMCwReoIn/H9RB7GMQy4TAGv4vM
	 OprhLiNVOe6Iw==
Message-ID: <sashiko-outbox-266620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 16/22] arm64: dts: amlogic: t7: describe the video
 clocks of the peripheral clock controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-17-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-17-tanure@linux.com>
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
Date: Sun, 13 Dec 2026 10:16:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: amlogic: t7: <0> placeholders skip hdmi
  fw_devlink
- [Low] arm64: dts: amlogic: t7: commit log misstates unmapped clock
  regs
--

commit 722fb3a60f1779c35a70b6ccaff7302a2fc4d9ea
Author: Lucas Tanure <tanure@linux.com>

arm64: dts: amlogic: t7: describe the video clocks of the peripheral clock =
controller

This commit extends the register window of the T7 peripheral clock
controller to 0x208 bytes and adds the HDMI PLL input clock along with
placeholders for optional clock inputs.

> The peripheral clock controller node maps only part of the controller
> registers, and it does not have the HDMI PLL as an input. The video
> clock tree, the VPU clocks and the HDMI transmitter clocks are outside
> that range, so the clock driver cannot provide them to the display.

[Severity: Low]
Is this accurate about which registers were outside the previous 0x1c8
range?

In drivers/clk/meson/t7-peripherals.c, the VPU (VPU_CLK_CTRL,
VAPBCLK_CTRL), HDMI transmitter (ENC0_HDMI_CLK_CTRL through
HTX_CLK_CTRL1), and VID_CLK0_* registers all sit between 0xc0 and 0x120.
Only HDMI_VID_PLL_CLK_DIV at 0x204 was outside 0x1c8.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boo=
t/dts/amlogic/amlogic-t7.dtsi
> index aacdd0db1ca20..bdc519a49aa22 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi

[ ... ]

> @@ -284,7 +284,11 @@ clkc_periphs: clock-controller@0 {
>  					 <&gp1 CLKID_GP1_PLL>,
>  					 <&mpll CLKID_MPLL1>,
>  					 <&mpll CLKID_MPLL2>,
> -					 <&mpll CLKID_MPLL3>;
> +					 <&mpll CLKID_MPLL3>,
> +					 <0>,
> +					 <0>,
> +					 <0>,
> +					 <&hdmi CLKID_HDMI_PLL>;

[Severity: Medium]
Do the three <0> placeholders prevent fw_devlink from creating a supplier
link from hdmi to clkc_periphs?

When of_link_property() scans the clocks property via parse_clocks() ->
parse_map_prop() -> __of_parse_phandle_with_args(), the first <0> entry
returns -ENOENT, which parse_map_prop() turns into NULL and ends the
loop before reaching <&hdmi CLKID_HDMI_PLL>.

Because hdmi (clock-controller@81c0) appears after clkc_periphs and its
other suppliers in apb4, clkc_periphs can probe before hdmi binds, and
suspend/resume, shutdown, and unbind ordering between hdmi and
clkc_periphs will not be enforced.

Moving hdmi_pll before the optional clocks or teaching
drivers/of/property.c to skip <0> phandle entries would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213100421.9077=
99-1-tanure@linux.com?part=3D16
