Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162207;
	b=HGEeK3WBS2Ws5jFJhe9aFgS1xPiITtdxKI9vOJ9iDLEto3gLRpJuj9ivXb2azo9KGJTu
	 YaRkju8xovpWLZnxBkkpnSr8rgA6bXp1LS9M9gbCDpm+uNgL+2XxAO2TmbRJl00Q94dNB
	 ChNlGQIXCg7WMAVX3NjcnKDLHAFrm1wpiciYouRv7xBjkpv9r+3l3q3VlfxkJAHtckiv8
	 Z8QdUGjDkn5mWu7ArnJ8dzAE5eGi7noCg0n3Ce1ofhuyfhdrnYnSfD242lX8bUpSKEAJm
	 8oKGOiq5lIjjldxSk5LojQoL5xyxMKY75vHcN2q29RzVGYGHhvuOcxS7PmXsmx3wstQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162207;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=43crA3tCfk/wQ6ln4tVZsPYSjpQbm9QC/A33DE2TDJo=;
	b=5dmc4hsCqpo5CSAq5h73W1hnli9Dooq6OmvD2S6bjJCBFtwKrJ+441wO4+We0L9/uOgf
	 b4738dVTu3ixMj7D5LoZB/T1ctZGhv0FJ3r/lvEgnSWmFQAiPuTnl3xlsd+gj/RASBH2G
	 Kesn7Ar9KqvYUCTBmpCRvDhABnJWxyIZk3xYI4SFhSRajNbNmbW6JIme8yUgNk0meLjd5
	 Ye7njQy6QGfEhckqmKHoFyGOEI5IXO/2NqxGIdGsz8EDs44C23tYfjLg24LD70ENCUZAM
	 S5COobergpVSt4JSfK3IXjKYZKne3dhuR2q2+RVcWj8X0myzUz3fR4ZYyZzx/dpznmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGprOLYp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69417606A31D;
	Sun, 13 Dec 2026 11:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGprOLYp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1F0A1F01562;
	Sun, 13 Dec 2026 11:43:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162207;
	bh=43crA3tCfk/wQ6ln4tVZsPYSjpQbm9QC/A33DE2TDJo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LGprOLYpciCmsAPZe8g/3ntUxSUK57XjRYAy4B+8mSdyeN4mMObnoE+RU6acSFmtt
	 u7Pt+dTpHLuiEZuyK4pTDttCvRQOlt13ni8v7Z3vdf5Lmr2KdzEh9nYzeqH7tTvTmi
	 qLYOYxwnSXSfW61Us1nQ7Ef3M7CDt6+2CMAQSHg2PkdmectCPnozzlY8Ce60O/lLYi
	 kSN7qsV5c9k0qp8c4icM9FDf+maXO2eZ16Zea0eKY7EsQblYNdxjrTePjg4d+cwVvx
	 0HWOMZVvq8w9w6mDMKS/BtBZ55wVkpxZqxDiCoaGdrHsAqSxrmAUYiz9OWpDlrvq7m
	 ySL8Hppy3D3nA==
Message-ID: <sashiko-outbox-266736@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/10] arm64: dts: amlogic: t7: add the USB3 PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261213112510.961141-11-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
 <20261213112510.961141-11-tanure@linux.com>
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
Date: Sun, 13 Dec 2026 11:43:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: amlogic: t7: unclaimed CLKID_SYS_PCIE_PHY for
  usb3_pcie_phy
--

commit b5f5236834ffb62cc526a371496f9279decc49bc
Author: Lucas Tanure <tanure@linux.com>

arm64: dts: amlogic: t7: add the USB3 PHY

This commit adds the usb3_pcie_phy node to the Amlogic T7 devicetree and
wires it into usb0 as its USB 3 PHY.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boo=
t/dts/amlogic/amlogic-t7.dtsi
> index 5e82e736db5c3..32e41c14b3aee 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi

[ ... ]

> @@ -672,6 +673,20 @@ usb2_phy1: phy@3e000 {
>  				#phy-cells =3D <0>;
>  			};
> =20
> +			usb3_pcie_phy: phy@62000 {
> +				compatible =3D "amlogic,t7-usb3-pcie-phy";
> +				reg =3D <0x0 0x62000 0x0 0x2000>,
> +				      <0x0 0x3a080 0x0 0x20>;
> +				clocks =3D <&pcie CLKID_PCIE_PLL>;
> +				clock-names =3D "ref_clk";
> +				resets =3D <&reset RESET_PCIE1_PHY>,
> +					 <&reset RESET_PCIE1_APB>;
> +				reset-names =3D "phy", "apb";
> +				assigned-clocks =3D <&pcie CLKID_PCIE_PLL>;
> +				assigned-clock-rates =3D <100000000>;
> +				#phy-cells =3D <1>;
> +			};

[Severity: Medium]
Does usb3_pcie_phy also need to claim CLKID_SYS_PCIE_PHY?

In drivers/clk/meson/t7-peripherals.c, t7_sys_pcie_phy has no
CLK_IGNORE_UNUSED flag (unlike g12a_pcie_phy on G12A), and no node in
amlogic-t7.dtsi references CLKID_SYS_PCIE_PHY.  clk_disable_unused()
will therefore disable this gate at late_initcall_sync.

If CLKID_SYS_PCIE_PHY gates the APB register bus of phy@62000 on T7,
MMIO accesses in phy_g12a_usb3_init() will fail with CR bus timeouts or
bus aborts when phy-meson-g12a-usb3-pcie probes as a module after
late_initcall_sync, breaking USB 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213112510.9611=
41-1-tanure@linux.com?part=3D10
