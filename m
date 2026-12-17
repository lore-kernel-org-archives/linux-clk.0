Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480255;
	b=hcqQ16fFZjCo6FpmmBDDRy4a1xEDxW90d0qpHzsu7IoSwNQ00drsUgc/BvamK3OE1NQ/
	 nwS0BGQVTEzOgu1Izq12kdubpG+wL30uzNOhyFLONLE0+iAfPdsM4ps24SxmGGrgJnv0b
	 2P8xWTsraqvBStbxYcPXHspIIRX1G+PX5cTpo0G/ghc4JBFP1gOn5oQXbwYireyQg+GdI
	 2+tPMXu1gErXjJ5rW4qZDsAorVJZc8i8LRWe0DkcMpswLDhDYBZ3McCffxuMWIOZAa0rN
	 dDlXib+uylQWbZj/dRXdrPSVtA6opSdulbF/OKZFHwcyFhGHl+XmKxtl3FXdPdFqg2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480255;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZHV6buFlvVsxwTwS8EdChkUTlO4W0wHRhgFzA0v5Hbc=;
	b=uXY/6BYNMMy6gkJGYVYVSCDKh75XkBPbhoMa/EVFZZkOTBtxSE9Y56z/lOqtpmIzsA63
	 UMG44aDCYM2rfvgXoFXLi5pNH4LoSs4BD4g9dyJwE3uQzxVECQvFDHmEiVJnHexrjd425
	 EKyk6KnpQbjmo3WvqgsfkCAYe6IM57Aa8+ikUhJxqFK6lgefacKRD1+YQHqmpHqcoyYrl
	 9vhcngvJOtFkUCUyospMjdiyLgehAduuh5KaaLkyWw5968/OGwbfqLx4/aLZ+gcVILwlw
	 B2XCgv+57PbncGOSu2Lpw2ShUkdXO9JsoJEMiLE2g/D2Rtk42eCiyNZa5vmDXeYvj+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RESZSRym;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEB6606A320;
	Thu, 17 Dec 2026 04:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RESZSRym
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7112E1F00936;
	Thu, 17 Dec 2026 04:04:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797480254;
	bh=ZHV6buFlvVsxwTwS8EdChkUTlO4W0wHRhgFzA0v5Hbc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RESZSRymbJ6TDUljuiRQ0NihXnnTVh9JI2B1dHkSCYZptp2RxFQIwdXvjOq8gNS11
	 c7BIMqSF3KD6ETMTMaFPc8tIg/pNNfGM1b8x7Kufv2dyK5+8hlhuF9EC3k4BvhDPwr
	 6R5aoBDKTyu2TpI3Bz8LhgHK+2n2CkFdKSNzvBmQ45dgx3Mq++TwYFzefBGjfNJ2nr
	 lpLxia8lRfYl3c4mUOyW9CnqO3iyjfUVxKZBfOvMPtg4e4mHbDCtjQAxeEW/28/3bQ
	 RG7fF+sb2x1nBx32u5gNiSwOQIweKbbU4xmZUpfCM0qIGIqmbqenlVrK0cuqy6hB0b
	 BLkAmwimKa9eA==
Message-ID: <sashiko-outbox-274442@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/12] clk: qcom: dispcc0/1-nord: Add support for Seca
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taniya Das" <taniya.das@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-seca_clocks-v1-4-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-4-9ecfc2684fc9@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 04:04:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: qcom: CLK_NORD_DISPCC omits CLK_SECA_GCC Kconfig dependency
  for Seca
--

commit 6f39b060d164c7e13662a48f93d1ec183ea2dffe
Author: Taniya Das <taniya.das@oss.qualcomm.com>

clk: qcom: dispcc0/1-nord: Add support for Seca

This commit adds the Seca compatibles to the Nord display clock controller
drivers and updates the CLK_NORD_DISPCC Kconfig help text to mention Seca.

> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index 8f1b4cd795308..0db68115a9ff4 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -263,7 +263,8 @@ config CLK_NORD_DISPCC
>  	default m if ARCH_QCOM
>  	help
>  	  Support for the display clock controllers on Qualcomm Technologies, I=
nc
> -	  Nord devices. There are two display clock controllers on Nord SoC.
> +	  Nord and Seca devices. There are two display clock controllers on each
> +	  of the Nord and Seca SoCs.
>  	  Say Y if you want to support display devices and functionality such as
>  	  splash screen.

[Severity: Low]
Should CLK_NORD_DISPCC also select CLK_SECA_GCC now that it supports Seca?

CLK_NORD_DISPCC selects only CLK_NORD_GCC, unlike CLK_NORD_DPRXCC in commit
"clk: qcom: dprxcc: Add support for Seca DPRX".  On Seca, nwgcc-seca.c
(built under CLK_SECA_GCC) supplies the display AHB clocks needed before
qcom_cc_probe() accesses DISPCC registers.

If CLK_NORD_DISPCC is enabled without CLK_SECA_GCC, probing on Seca defers
indefinitely waiting for the qcom,seca-nwgcc clock supplier.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-seca_clock=
s-v1-0-9ecfc2684fc9@oss.qualcomm.com?part=3D4
