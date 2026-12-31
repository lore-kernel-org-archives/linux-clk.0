Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730973;
	b=sBwc9M1tFonPnXCOCfj0SWiDlDRb/fiqNcspTt1yXECLwU6Ch3dlTbn3SSbMP0mpltu9
	 SmhOMq9qAs2P7xFF+wXr3uY4UA1NOIWvn1nHa5NO37f3qxRZ6yZNFCYQMouxiC6babTsi
	 AHB3wDH679+SAlAiVN0k9LFFSefXC3pQHzH90DyD1cm8D+stggT+SMVXMF9i+qIM1Ou7B
	 ZFwbB1/5H/ofe8nizS34wVY1v2MolgGCqW2cQN9SOz3A3otZzPfHihFN41oowdyBKEvyK
	 A4xzxOqJGGD8U9c7Zse69n4hupBXsmUP2dDSk9vmfFItHABzKzpxm3AhQp3zfO75OcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730973;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LjHeVQWvKXtR1a/fvCc94RDEe2ayi5hT31aOrFvnSVg=;
	b=flROaGpQ88+N7+QiRMNbY9dy5Y0jwtKPIOwQTZ3QevR/olAr4booCcDg+Wbzch7NEHiG
	 qOfhvHR7X7lCfal9E/N8g6vMgtOXkBkOpg9pQGQhYztuNt3HG1sdfPSSEIG8qAop0FPxp
	 XlxyZiommNb7vfPeY0HhkP/2enKfI2NyBZVwJdsAkWTQLbLXeH7DVMJGKOuu2Cj6eJpYU
	 UUu6BIR29PFoNwql4uFW6Smpmrbn94xSygNbKU/hzlH1uCY4rk8BXjmz8r5M1sVSUMlAT
	 8iUsyDG4l5zi2J19G11ubUfeMT9oCoTGoV57Rr529GtENf40KvJctNZXDCmzIo2KuXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nln0m40B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0687606A31F;
	Thu, 31 Dec 2026 15:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nln0m40B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1F7F1F000C4;
	Thu, 31 Dec 2026 15:29:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798730973;
	bh=LjHeVQWvKXtR1a/fvCc94RDEe2ayi5hT31aOrFvnSVg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nln0m40BYNo0pVT7epE4f0crcIF/aY1sZmQVQtBMaIe1aJPYa8/D9sT/wDoNbmTb/
	 EwD7jzBRkaBsm/JyXdrKdXtBD8Ztj40clVEqPO/PSZk3zxXPm0ZVHn0ascsMKhecGl
	 NF/rpOlqWm2bY99ujiz8BzOUoVchx40KRZN+1Cb//qdGk91xMAsjvTCk1Cr7dLwb2W
	 6jdzdLJeUpH9fp3at4FsI+RmkoGIDAOnzecJtj0UW+fO+RVaXte4qvmS6TSRPnXOk6
	 U9W5PRsD66QZq1x2Lhu5NhnI6GBEhQFCFRPE/9ZiL5qv837NCRJDei9qrpY2VBBL0i
	 a+EGVBhE7Bm3g==
Message-ID: <sashiko-outbox-294063@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 7/7] ARM: dts: qcom: apq8074-dragonboard: enable the
 HSIC host
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261231-msm8974-usb-hsic-v3-7-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
 <20261231-msm8974-usb-hsic-v3-7-d48dbdedb45d@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 15:29:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: dts: qcom: missing bias-disable in hsic_hub_rst_default
--

commit 2463543da1459b7ed140debd21346e4da81f6f6a
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

ARM: dts: qcom: apq8074-dragonboard: enable the HSIC host

This commit enables the HSIC host controller on the APQ8074 DragonBoard
and describes the onboard SMSC USB4604 hub along with its PM8941 reset
GPIO pinctrl state and power supplies.

> diff --git a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts b/arch/a=
rm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
> index 96d8f7eb6e862..acf1bca818f6e 100644
> --- a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
> +++ b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
> @@ -208,6 +208,14 @@ &mdss {
>  };
> =20
>  &pm8941_gpios {
> +	hsic_hub_rst_default: hsic-hub-rst-state {
> +		pins =3D "gpio8";
> +		function =3D "normal";
> +		drive-push-pull;
> +		qcom,drive-strength =3D <PMIC_GPIO_STRENGTH_MED>;
> +		power-source =3D <PM8941_GPIO_VPH>;
> +	};

[Severity: Low]
Should hsic_hub_rst_default also set bias-disable, like
usb3_dev_reset_default in the same pm8941_gpios node?

Without a bias property, pmic_gpio_config_set() keeps whatever pull
pmic_gpio_populate() read from hardware, and pmic_gpio_direction_output()
does not clear it.  If the bootloader leaves a pull enabled on gpio8, the
push-pull output fights it, causing static leakage.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-msm8974-us=
b-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com?part=3D7
