Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156750;
	b=YfN48QucpoolI6b2C+AeGoeScj0iz0bXrr5ayCCOHiaBIoaiv8I8ZgDbGKRIbxLNU/aU
	 WCKQ3BjP2InQuvwOo7NBp3y0s/3lBsbBiW8I2KK27T1yJPVXaqPsn6fXcfFYZ3bvfWYAS
	 CPZPvBT7BR1dEL6/7BV5pBMvTN6Od2Ve3jOqlr8UzPhpXoVJE/l/WS4TIrvxMTWtFqiMJ
	 YDZKp6lgd1TelCw5BGLQh6cuON+DkbQAlRz/JXhUgzY6iQrCY1Rq++y/cHtvFQmCgBvZo
	 CMqQ23tvRFI1ODGLGrKhFf/gJCA4QjXHk3tG3gEnd8NWvlPyDmzTq2hyIZdcuU25NSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156750;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9OjorjxI0fLQSFAP0JQgHfRNFEcbWeIO26A9RvlP6og=;
	b=rU0zNfT5atakoPFC6czgs4ZMm5yZxgAs+Aeb/pCYK1tpIhFNUCerzqG+VCfUr20wyYKG
	 tbooIjyVdcLoNHyf9Q8FKTKlS1YazUA1uU8VtSzoVFdjMO9IFg/w6tPiKLFKNSd/SgtKu
	 fZjdxB9BrAT1EulPT8SN/wohf7uaITcSCRIJNGAI/cD2wWLCnQOlDvYCXZUwNtYnFV5Z7
	 J72u4nZ58TtjtCrGzpq4Uf/+LzaKezezKyGwaQlCXQMVkely9bWT5Y/FoSDWqKYmVw+pw
	 fypqAdfCKXrK4OqTAPB6fqPWcGXl5893Dx1psAbjZrJfklDK04cJWipBrNORQKRBg+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6oL70nw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A47606A6AD;
	Sun, 13 Dec 2026 10:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6oL70nw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FE6C1F00936;
	Sun, 13 Dec 2026 10:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797156750;
	bh=9OjorjxI0fLQSFAP0JQgHfRNFEcbWeIO26A9RvlP6og=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y6oL70nwKLR4vUOqQvxbt7/pK379VX9ejBNI2sbeIOnNKVKBuWf1eI5EIlQzoB9tk
	 Q1mNKjX2VRQFzbqxRXxqmUGsKKbo1vrrh13TvsCnTFq368rXJZQExUxvw+CtciFefh
	 Cg9qL2FmD4cRASkFKcWV3azfxtf9Ay0CNBB2BHmaVlt6VVPYQmQozjyKj96/7Qry1W
	 +fee5rzMMgv0/adqSxVGj/SiT4ReSJFuM6czX1/0xsRu1VnbRqFtKAv2/Bckyfcjsz
	 d87oaBTwI55diCIN8K19b7Akx1XCmfa5KgcCRl4EiU7n2RRJHBWUHXBI7awLdWvFUk
	 xLFRBxSl68ENA==
Message-ID: <sashiko-outbox-266613@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 06/22] phy: amlogic: add the T7 HDMI TX PHY driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-7-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-7-tanure@linux.com>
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
Date: Sun, 13 Dec 2026 10:12:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: amlogic: phy_meson_t7_hdmi_tx_power_off() does not clear
  CTRL1
--

commit d94fb4fea1bfac81e4c586981763700de125824c
Author: Lucas Tanure <tanure@linux.com>

phy: amlogic: add the T7 HDMI TX PHY driver

This commit adds a generic PHY driver for the Amlogic T7 HDMI TX PHY to
power the TMDS transmitter on and off.

> diff --git a/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c b/drivers/phy/aml=
ogic/phy-meson-t7-hdmi-tx.c
> new file mode 100644
> index 0000000000000..687823adb97e8
> --- /dev/null
> +++ b/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c
> @@ -0,0 +1,132 @@

[ ... ]

> +static int phy_meson_t7_hdmi_tx_power_off(struct phy *phy)
> +{
> +	struct phy_meson_t7_hdmi_tx *priv =3D phy_get_drvdata(phy);
> +
> +	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL0, 0);
> +	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL3, 0);
> +	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL5, 0);
> +
> +	return 0;
> +}

[Severity: Medium]
Should phy_meson_t7_hdmi_tx_power_off() also clear T7_HDMI_PHY_CTRL1_ENABLE
in T7_HDMI_PHY_CTRL1?

phy_meson_t7_hdmi_tx_power_on() leaves T7_HDMI_PHY_CTRL1_ENABLE set.
Without clearing it here, phy_power_off() leaves the PHY digital clock,
FIFO, and FIFO write logic active while the analog registers are zeroed.

In drivers/gpu/drm/meson/meson_dw_hdmi.c, dw_hdmi_phy_disable() writes
cntl1_init back to HHI_HDMI_PHY_CNTL1 to clear bits 3:0.  Writing
T7_HDMI_PHY_CTRL1_CFG_ON or 0 to T7_HDMI_PHY_CTRL1 would complete the
teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213100421.9077=
99-1-tanure@linux.com?part=3D6
