Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361602;
	b=q0FsRA88WhVwe5Gm5S4BxHhNAUQ9AVlqxrUeVWon99wM8Mb6H49kDEjLZjylA0retglK
	 9m+6Ihlh8U9DQy9dtNAv/nRjrTJRAyD1+jp6a1/vt//4zHhFBSEr6Q7oakDPo3kxvAoaD
	 c36UK93y6TaiO5wqZ8TZuT96PtptLZOhgJM08Wy8nXUz+6s91cJXjHzCAMYoGdrobM3rK
	 PRsO3MdHyyd9SS7ENpc3jMSkcx2g+oxdveqlLdneR2+ckr6KEeMcoLVhEjVmWfzaFT+M3
	 202/w5CDwIrsdPjpcoCUMJXQw6PQm645HvTVOaRiyXp5TIxqfhmSQ8D6Hg71wc2wjLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361602;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QpAOKSbBdeES+Vn0Td2WK1sYnS8sGnQy1EKEihxxvhk=;
	b=kxpeurqcspKmz6ZqsFPnDAhYtB7I3XplUdL1sDIE87Xp2E73Rl1DKx0zE/rWakjgpEdl
	 894dCaQNcRu8vIRIoyZl4BISRcUes0fkjmI9mGqeveB55uxKLjDxljAGbHW5bC+1n8sbo
	 OUSfYCDc4vBgtQdXGdvY6cNVk48w7OfZwWHprJjlV/qOPmrVa/nO/kKUwskaGI6R6maVQ
	 CxvlaxKjzus1n4FVnNDe/FeF9cPEMkcnC0eeBwuqKpRDzrKAlg0jCvb6xXI7TUyyWOo9C
	 6n0f89j6O3lVJL4MjkmW6cOwra/gJIH2rEscdphs5TfaO+yWg4pE4DInrla/ni5tL4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOVeod6C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A07606A31D;
	Tue, 15 Dec 2026 19:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOVeod6C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 696BA1F00936;
	Tue, 15 Dec 2026 19:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361601;
	bh=QpAOKSbBdeES+Vn0Td2WK1sYnS8sGnQy1EKEihxxvhk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iOVeod6CkKD/nS09iu0cBRIaztvGILMKuWWaYhxcbY9lDBeIguoLJUjAZfu2OAqK8
	 ZZRyHRLu7jbAEmz+EApVTshqhEVFZJ1LyW+PUFvSe324Rrh635x0xM7qzuiA2UE2ZT
	 VmdVrm8nj9lt6p5xihaNTGJ/EveFqzE+dUYWeLY5YLhxlZNDdQY82zATb0mPMf19qA
	 USSBO/ofTdUT8eAb0I2Xe9Lf0ZQnXiRmDkVwpnq8wXk8znjCfXFKxeOcR6wqE6E17d
	 DQh7unOtcj3WbC0QDpj0JqZkRpHhRgBQPwLSql5x51QE1CkpucpYqBa2NofVxrI9Dv
	 OBHMCxpfQgtuQ==
Message-ID: <sashiko-outbox-271310@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 8/8] ARM: dts: qcom: apq8074-dragonboard: enable the
 HSIC host
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261215-msm8974-usb-hsic-v2-8-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-8-f0ecf46d43bb@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 19:06:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ARM: dts: qcom: USB4604 hub vdd-supply uses 1.8V pm8941_s3
  instead of 3.3V
--

commit f281fd634af42b762ba46baaccf5d74bf0bb26d6
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

ARM: dts: qcom: apq8074-dragonboard: enable the HSIC host

This commit enables the HSIC host controller on the APQ8074 Dragonboard
and describes the onboard SMSC USB4604 hub along with its reset GPIO
pinctrl state.

> diff --git a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts b/arch/a=
rm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
> index 083fd8fa0aea2..02183b37ddbe5 100644
> --- a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
> +++ b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts

[ ... ]

> @@ -487,6 +495,25 @@ &usb_hs2_phy {
>  	qcom,init-seq =3D /bits/ 8 <0x1 0x63>;
>  };
> =20
> +&usb_hsic {
> +	pinctrl-0 =3D <&hsic_hub_rst_default>;
> +	pinctrl-names =3D "default";
> +
> +	status =3D "okay";
> +
> +	#address-cells =3D <1>;
> +	#size-cells =3D <0>;
> +
> +	/* SMSC USB4604 hub, standalone mode (SMBus config not usable) */
> +	hub@1 {
> +		compatible =3D "usb424,4604";
> +		reg =3D <1>;
> +		clocks =3D <&rpmcc RPM_SMD_CXO_D1>;
> +		reset-gpios =3D <&pm8941_gpios 8 GPIO_ACTIVE_LOW>;
> +		vdd-supply =3D <&pm8941_s3>;

[Severity: Medium]
Should vdd-supply point to the hub's 3.3V supply instead of pm8941_s3?

In this DTS, pm8941_s3 is a fixed 1.8V rail, whereas
Documentation/devicetree/bindings/usb/microchip,usb2514.yaml defines
vdd-supply for usb424,4604 as a 3.3V supply (consistent with
hsic_hub_rst_default using PM8941_GPIO_VPH).

Because onboard_usb_dev controls hub power via vdd-supply, this binds the
wrong 1.8V rail and leaves the hub's actual 3.3V rail unmanaged if
regulator constraints change.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-msm8974-us=
b-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com?part=3D8
