Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161703;
	b=I2haWB3TrGGcPSlY175B8Nf35yaFtEYlNfI3+0trGjWkWz1T5emL4wDbUxZMNzfSeR9w
	 hBgZP0G85zk63flOf2wKzkKpY2pbCdGuzPclvPyNNmlt8aCXYmoSugtAqwKvJLUnvwSwF
	 5gF/i1//o+W0OkXCNz5oEMwYhY3E6E06i45olkpwvVvKQdmKae1R9s201COWZM5fbpRZI
	 7pqBcxWI+DABFujdXZsoVD0umHQr8HuHpPepLFbZ5i3TlBaqmCh/boyjsFedpqVjQujUL
	 Ey/vzCmJv6+egL2zYqQQxeS9lpLe9qbefav+y5QHYbIm4GzpZHtJDUSAWhuip7QKRHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161703;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=neuMQ8RM+3QFliVYJp1xA6k81G/qRXlEH+YFRmP3rjA=;
	b=B+yd62WoM4shQZzQWa0y7SMG9gsR8FQ/fdIqebvlFwFnbBG2Od78N950lGrskh3tWv/L
	 sqYAzdeWZ2HsCgWkDyf00gtp+jP3+Z90Q/3CUbkmGRJSIGedwY1x90Ta9IrD2QsI/LIq0
	 X70E/Ufm/3vJXOzcGkWC8mvWwjHGqbhgQQngo0mBQ1gXNXt+lYx1h425lNBZG/TYpl/Mf
	 +7Lb/zLTWu87FkKF/4RuUFH57d+L7rbxTozxhI/UlDYNIMUxstHBVnilCxJUOgaHIpq7U
	 I7B+QZCZkb1k0tyyB5zaLX11M6QFBxLNgQRJV7+j/ONnfjozkESGZs1reCFkf607PTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHSfj7zF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C015E60A383F;
	Sun, 13 Dec 2026 11:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHSfj7zF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A9871F0180B;
	Sun, 13 Dec 2026 11:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161703;
	bh=neuMQ8RM+3QFliVYJp1xA6k81G/qRXlEH+YFRmP3rjA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XHSfj7zFWomvbVmoTzXG6BJFPBZDqp346tqNhQQQBsWky2SfKeOMJr0sttIqddQp7
	 EHfV/+cw8m6qQV2L3Qsu+bL53jMN0mQRxhYZDhjbZXEGpiJjQ7Qr6KaSLRRj2fdRkO
	 ZwpT65jLOAvTuxrEsjcUD/6kaP58Sl7+JiXH//7SDCLmhmYBKeykhHv77N5IX7Adh+
	 k6z8Kl7OWzSSivDgIJ7RVVwRxBtSyouy/S8ad4T6IrNAr+x54B97mgptTeZmlfmbID
	 B5gDEJRHyPLrSSChWVGxvdjPxNIt039G/A4JHIzaEWLvCagFtHLRrAO6RobkhQRuq8
	 Hmz5XzZmkHmIQ==
Message-ID: <sashiko-outbox-266697@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/10] phy: amlogic: phy-meson-g12a-usb2: add T7
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261213112510.961141-3-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
 <20261213112510.961141-3-tanure@linux.com>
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
Date: Sun, 13 Dec 2026 11:35:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] phy: amlogic: incomplete T7 unwind on timeout in
  phy_meson_g12a_usb2_init()
- [Medium] phy: amlogic: missing T7 teardown and reset in
  phy_meson_g12a_usb2_exit()
--

commit bb0147e44f75a81fcd1a0c934726b31934a6ee70
Author: Lucas Tanure <tanure@linux.com>

phy: amlogic: phy-meson-g12a-usb2: add T7 support

This commit adds Amlogic T7 support to the G12A USB2 PHY driver, including
T7-specific PHY tuning values, a level-controlled reset sequence, and port
control register initialization.

> diff --git a/drivers/phy/amlogic/phy-meson-g12a-usb2.c b/drivers/phy/amlo=
gic/phy-meson-g12a-usb2.c
> index 5fe9d484d3499..b20156ebf5a35 100644
> --- a/drivers/phy/amlogic/phy-meson-g12a-usb2.c
> +++ b/drivers/phy/amlogic/phy-meson-g12a-usb2.c

[ ... ]

> @@ -178,7 +212,15 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
>  	if (ret)
>  		return ret;
> =20
> -	ret =3D reset_control_reset(priv->reset);
> +	if (priv->soc_id =3D=3D MESON_SOC_T7) {
> +		ret =3D reset_control_assert(priv->reset);
> +		if (!ret) {
> +			fsleep(RESET_COMPLETE_TIME);
> +			ret =3D reset_control_deassert(priv->reset);
> +		}
> +	} else {
> +		ret =3D reset_control_reset(priv->reset);
> +	}
>  	if (ret) {
>  		clk_disable_unprepare(priv->clk);
>  		return ret;

[Severity: Medium]
Should phy_meson_g12a_usb2_exit() also tear down priv->port_ctrl and assert
the level reset on MESON_SOC_T7?

Right now phy_meson_g12a_usb2_exit() only calls reset_control_reset() and
disables priv->clk.  On amlogic,t7-reset, reset_control_reset() emits a
short pulse on reset_offset instead of holding the level reset.

When the PHY exits on suspend or driver unbind, this leaves U2P_R0 out of
U2P_R0_POWER_ON_RESET with U2P_R0_DRV_VBUS and U2P_R0_ID_PULLUP still
enabled after priv->clk is gated off.

[ ... ]

> +	if (priv->soc_id =3D=3D MESON_SOC_T7) {
> +		ret =3D phy_meson_t7_usb2_port_init(priv);
> +		if (ret) {
> +			dev_err(priv->dev, "PHY not ready\n");
> +			clk_disable_unprepare(priv->clk);
> +			return ret;
> +		}
> +	}
> +
>  	return 0;
>  }

[Severity: Medium]
Does this timeout path leave the T7 port control block and PHY reset half
initialized when phy_meson_t7_usb2_port_init() fails?

Before polling U2P_R1_PHY_READY, phy_meson_t7_usb2_port_init() sets
U2P_R0_DRV_VBUS and U2P_R0_ID_PULLUP and clears U2P_R0_POWER_ON_RESET.  On
timeout, this path disables priv->clk without rolling back U2P_R0 or
re-asserting priv->reset.

Because phy_init() does not increment phy->init_count when ->init() fails,
phy_exit() will never run to clean up that hardware state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213112510.9611=
41-1-tanure@linux.com?part=3D2
