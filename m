Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796119758;
	b=oWP0UGPPYznpUefTwwAViO/KO1h5yCXd7ZEcdXwpXYZvcC5VLBiEnDJkhRYEIUbDQeRh
	 QrdKZyP/gjoSOucoAujSx628FCCQDk3C2oKYGrIgFPuppXLswt7BAfbrVDWuIDt1olU97
	 k+l57OLE/eIhbteUi+k5DBgyfsTIwzw9Wpb9H1fiavk+AaGQbyjRKP0QOTk0EgWzyA/C2
	 YFXYpRwo1dwlwtEDyfTulWrInd9mTrA2WqbMs0xz1nKxxXG6YB1CXoGfsBxZJ2MG1VIXG
	 fJF1D4d20t5ulO4aTnKshDvfqIEa5sTWGj6xokqwSN9oPQkUDgPwEJceIc4Ghu9tYXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119758;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=udgMrJCTw6s/Yi+kWOhHQ2DfhEMQFIdzoKDbcrKeQIM=;
	b=sB+hY0+tcleHXDcsZyuITTAiyKza5QtR5z63DRgtCRqh/5Tc++9M8Sxatnee0+p5V17t
	 KwWzLevqANoYUZgGmpJZn8Wiguu3UoyXVohceYeEBz1o5wqeRkAr2ycE1DuG5ejfL8c0j
	 PcmRBIqQB2J0+HBiyaOKvL/qeffRE3Zit7KkAdjp4IFBDIvHByRo2tYmxLzLoQ4ALvVhU
	 JdaGKESbIlADgy1GzHk0jvoX42BA/OgzkJlLPe0epN8rqgPkvpE/ZJrD5ZVUnSl1UMfwX
	 nD410Ax6LywH4pjI1sb2ualdZDIhpCEaoRt5weJGaeTQ7yReBzLr5KXk8VoLqDrhxPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=GKuRV5S6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BDB606A32C;
	Tue,  1 Dec 2026 10:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22BDB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=GKuRV5S6
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 185E7200EA6;
	Tue, 01 Dec 2026 11:09:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796119755;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=udgMrJCTw6s/Yi+kWOhHQ2DfhEMQFIdzoKDbcrKeQIM=;
	b=GKuRV5S6Zvkk6KuZquCY3grintWIDiAdhTadTtFW3tzx2BLCcU0skaWEaWQrX01ihLGfQ1
	CXr5MCe6ZLUjk9l4OSPOiaPEc8ruMUbyfsJknbDFnCPknAUaE6eQCe2U9wFklUbc31R+Wr
	Rb0GztU+AiG9wiZVVMz4KIWW35FgrWNSNOMn4xDOYZEGftzFmdZ8kat1gWF8Oiyn9ZbBR0
	JNZVasQiZEi0aQ6D7Io24wWl2S5qwqoJZpEg52T9Ij7deak2obg3m8I8SMM10A5ZTRGCUU
	NZN9FxP5JpUSo9aYxfMKa38GQ8FsEZDSX+n3G2jj4YI+B3LSfJI4tObIYjOHyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796119755;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=udgMrJCTw6s/Yi+kWOhHQ2DfhEMQFIdzoKDbcrKeQIM=;
	b=Wrg2kmW2w9GTM0YSp4pGAEMZnRsjSMUDNuwp+Id5Hiqw4CeSkJ1+5CcEzJs2GaIxhK705b
	sZ33pqdnQyrIz5guWu++tHoeQGeMzvIkymhznauMrHdK1/1Yo1n0vtflhwE7umU/hIrP9i
	HyL7ne7V4v+WjPD2792hNYLLh7IB3WMsi31iE9NRbQlOFmcn7dvS6Oark6IYEHyA3PlZtZ
	22pCSNun8qVVXPt2gEfCYLOGEDuQoSTD5jeEUOLCzl4HoDTMDVD8lk6T1FY1JMlkrF8SeX
	ibZGFcotXOgbtPBtQOsCX1RlA3IxxjfxDTQcwk33BZK4ewvr+XfItjY6qqseHQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796119755; a=rsa-sha256;
	cv=none;
	b=NCgahtfpJVYA3NU26ltMGB2RoMwCA5NMxfQuDERMKtv+AWKA6lYEtLptjf6v0aOCwS31iY
	DpYwgZQGWHMPf6nZ2NV/eV0eUg86BT9dKaae0uTdObKbBCF2oSemrreNCZwr19jaGAnErn
	zGZoeeuPK1z+l7kR05eonh+GJW9Zq4sJ1+jRTlViIJhustyGcU/5KJGHLSm8aWpnPGSsv/
	YontjTXBM2tkzLF9fa3LkBDgoUi6Y9cD+eNSjtKKptRjy1mLIXyGgMbPIH3Yemd5Mhd0gJ
	Emv55BqIBg9+7QjrKI/rOjgR6hSNTKoNhtbI4Z4spIK24n+8b1XugqlQjlvg0A==
Message-ID: <dc8e2ba48d182c8ff9654611d61a97299b7a5856.camel@pengutronix.de>
Subject: Re: [PATCH v2 06/14] phy: allwinner: Add Allwinner A733 USB 2.0 PHY
 driver
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Alastair D'Silva <alastair@d-silva.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam
 <mani@kernel.org>, Rob Herring <robh@kernel.org>,  Krzysztof Kozlowski	
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai	
 <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel
 Holland	 <samuel@sholland.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>,  Stephen Boyd <sboyd@kernel.org>, Brian
 Masney <bmasney+clk@redhat.com>, Jerome Brunet	 <jbrunet+clk@baylibre.com>,
 Thinh Nguyen <Thinh.Nguyen@synopsys.com>,  Mathias Nyman
 <mathias.nyman@intel.com>
Cc: Andre Przywara <andre.przywara@arm.com>, Enzo Adriano
	 <enzo.adriano.code@gmail.com>, Vinicius Pedrosa
	 <vinicius.eduardo.pedrosa@gmail.com>, linux-phy@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-usb@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 11:09:14 +0100
In-Reply-To: <20261130053428.253765-7-alastair@d-silva.org>
References: <20261130053428.253765-1-alastair@d-silva.org>
	 <20261130053428.253765-7-alastair@d-silva.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mo, 2026-11-30 at 16:34 +1100, Alastair D'Silva wrote:
> Add USB 2.0 PHY driver for the Allwinner A733 DWC3 controller.
>=20
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  drivers/phy/allwinner/Kconfig            |  12 ++
>  drivers/phy/allwinner/Makefile           |   1 +
>  drivers/phy/allwinner/phy-sun60i-u2phy.c | 232 +++++++++++++++++++++++
>  3 files changed, 245 insertions(+)
>  create mode 100644 drivers/phy/allwinner/phy-sun60i-u2phy.c
>=20
> diff --git a/drivers/phy/allwinner/Kconfig b/drivers/phy/allwinner/Kconfi=
g
> index 7518c4b5c379..f8dc4931378b 100644
> --- a/drivers/phy/allwinner/Kconfig
> +++ b/drivers/phy/allwinner/Kconfig
> @@ -68,3 +68,15 @@ config PHY_SUN60I_COMBOPHY
>  	help
>  	  Enable this to support the SerDes ComboPHY controller on
>  	  Allwinner A733 SoCs.
> +
> +config PHY_SUN60I_U2PHY
> +	tristate "Allwinner A733 USB 2.0 PHY driver"
> +	depends on ARCH_SUNXI || COMPILE_TEST
> +	depends on HAS_IOMEM && COMMON_CLK && OF
> +	depends on RESET_CONTROLLER

Drop the dependency on RESET_CONTROLLER, this is only needed for reset
controller drivers. The consumer API functions have stubs.

regards
Philipp
