Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161904;
	b=DXAou5m7W3hORPVl5cXeuSwdErVlCwvH4Msxqid30jbHLCaFiEkZ/MjnL/AkGokKPna8
	 rbuCVNLvlOyRfHdviAgFZsh1hOnjnTK8CKZtvOiW2u44B7+aBOG42CzSfYT2zGGS0tAzV
	 I0x9aA5pi+OM+NqfcTjnXyx717oetuNqn/LKw/iBTsjYAx3fShED9AnWkfoYfiPtKJMgU
	 v4GDdIHC2RfVqHKskB3Xsp3aD+ZhFsSm8QbyopgOPlY3JfGJjZpcBT/WgKKxNlT7O7R88
	 gZeBJ/YkFOqQa0nuYRYI1UqPXgFsiy7sW7XQnufxKGrG6W/ddmWrl4PIsgbYau1fUcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161904;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cgMSw6Q6IWCw7G2unX3gDCDuHJx8ZVAziG8tfsLwtKU=;
	b=t42UW+mOVGkxDxJbcBbQL89UH9QLhqO92ccc4dxYMvrq76B1OAMkECNzEZtw3X8ZFZFW
	 Is5f3Ld+OcTkNO56j/rRc0xbvchwVABvNGmpYtsN0fJClOW3wMSFFVr0uNh2aXaimjMO7
	 H2PgTJGv0GZVwjuwgAgRJe2EaVitLfILISWR6bH/gNxkUJxmNxAp9rt49XzUTes1oi4uV
	 WX5XYrtQyaEjFximu6QYHl0tJjZTSxrbKPWZhWZgOxLAirlfx5Zv/JY/h3YlEFF4BGC7p
	 LCzEzJLLV6dZPxyZLiAOBf59IywKuhk+dW4pFcW6jUXv/tOVHQSuOA7t1SCUFFydZIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUWyh2AJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F58F606A31D;
	Sun, 13 Dec 2026 11:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUWyh2AJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B11631F00936;
	Sun, 13 Dec 2026 11:38:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161904;
	bh=cgMSw6Q6IWCw7G2unX3gDCDuHJx8ZVAziG8tfsLwtKU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UUWyh2AJQZMUY0X/FtuGG6nxtyiCmzRQuNKGv0Mqpjk7n8GZSu+QSA0awQvBKogoh
	 X5ClUIw2JwjbT585OqlPdq0nxdm7lvFRAf8XQ7ihcxegUYQ3cpJSSHWOsLxWQ0IpNC
	 IJ4Jba9b+mGiIPNbL98lwjE5ROz2rFaD779Z4xyBmvMajcAiOGkpjVrNoGb1768C+f
	 5f/05oOi/Yp2oJcJh+PFI7zLXgV+fyk57nKlKcIyBMbYKJUTybRsDl9XU8GnN1Soow
	 /8tD79530CVukvn/VqyK1QA+zomWhZSpPjRMkUIY1sNsZJGyygS7sI6BqBEOLGbgU2
	 XLs+uobpPZFhw==
Message-ID: <sashiko-outbox-266720@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/10] arm64: dts: amlogic: t7: add the USB
 controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261213112510.961141-6-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
 <20261213112510.961141-6-tanure@linux.com>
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
Date: Sun, 13 Dec 2026 11:38:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: amlogic: t7: USB2 PHY reinit broken on
  xhci_plat_resume()
--

commit 3d5baf6a6756cdc18a04ab3872ad025e9204f64e
Author: Lucas Tanure <tanure@linux.com>

arm64: dts: amlogic: t7: add the USB controllers

This commit adds the two USB controller nodes and their USB 2 PHY nodes to
the Amlogic T7 devicetree.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boo=
t/dts/amlogic/amlogic-t7.dtsi
> index aacdd0db1ca20..5e82e736db5c3 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> @@ -247,6 +247,32 @@ soc {
>  		#size-cells =3D <2>;
>  		ranges;
> =20
> +		usb1: usb@fdd00000 {
> +			compatible =3D "amlogic,t7-usb";
> +			reg =3D <0x0 0xfdd00000 0x0 0x8000>;
> +			clocks =3D <&clkc_periphs CLKID_SYS_USB>;
> +			interrupts =3D <GIC_SPI 131 IRQ_TYPE_LEVEL_HIGH>;
> +			power-domains =3D <&pwrc PWRC_T7_USB_COMB_ID>;
> +			resets =3D <&reset RESET_USB>, <&reset RESET_U2DRD>;
> +			phys =3D <&usb2_phy1>;
> +			phy-names =3D "usb2-phy";
> +			usb2-lpm-disable;
> +			status =3D "disabled";
> +		};
> +
> +		usb0: usb@fde00000 {
> +			compatible =3D "amlogic,t7-usb";
> +			reg =3D <0x0 0xfde00000 0x0 0x8000>;
> +			clocks =3D <&clkc_periphs CLKID_SYS_USB>;
> +			interrupts =3D <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
> +			power-domains =3D <&pwrc PWRC_T7_USB_COMB_ID>;
> +			resets =3D <&reset RESET_USB>, <&reset RESET_U3DRD>;
> +			phys =3D <&usb2_phy0>;
> +			phy-names =3D "usb2-phy";
> +			usb2-lpm-disable;
> +			status =3D "disabled";
> +		};

[Severity: Medium]
Does system suspend and resume leave usb2_phy0 and usb2_phy1 uninitialized
when xhci_plat_resume() restarts the controllers?

On system suspend, the child root hub suspends first via hcd_bus_suspend() =
->
usb_phy_roothub_exit() -> phy_meson_g12a_usb2_exit(), pulsing reset and
disabling the xtal clock before genpd powers off PWRC_T7_USB_COMB_ID.

On resume, the parent platform device runs before its child root hub.  Since
xhci_plat_amlogic_t7 sets XHCI_RESET_ON_RESUME without a resume_quirk,
xhci_plat_resume() -> xhci_resume() resets and starts xHCI while the USB2 P=
HY
is still exited and clock-disabled.

As noted in commit "phy: amlogic: phy-meson-g12a-usb2: add T7 support",
starting xHCI without reinitializing the T7 PHY can make xhci_start() time
out.  Even if it does not, hcd_bus_resume() -> phy_meson_g12a_usb2_init()
then resets the PHY while xHCI is already running.

In addition, T7_USB_COMB in drivers/pmdomain/amlogic/meson-secure-pwrc.c
omits GENPD_FLAG_ACTIVE_WAKEUP, so enabling wakeup or runtime PM still powe=
rs
off the domain while usb_phy_roothub_resume() or hcd_bus_resume() skips
usb_phy_roothub_init(), leaving the PHY uninitialized after power loss.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213112510.9611=
41-1-tanure@linux.com?part=3D5
