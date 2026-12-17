Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480321;
	b=h+wj15005PZIFLowuE7s/jglvIteNaM0YgHxLLyIGRVfOzWMQcX0UwwLh8jxOQu2VYDO
	 P8j9VvFZCTHq8zV+pNH5hYJcokCpSBglxs7T+hKFyJUZaNWgq7NaWUKKfRFDLCKi1HhsP
	 8w/7YF5577hj1KUC84iNvIdVz/RST0AUB0b3SBVZ/WdldXk8Vo7h+rY2Tvd8pvVmveRzB
	 byPZJ3DIEkAfxqhNMZXA8lwEV/TO0eg0h73ntH0ap0jl6XopIzmnW1V+WL9iaNFet8rnK
	 ly7aidUm19XAtFIp2DFU/2TIl0ergUgz7Y+kyHKdirHXt0nZCv6JumfGaLHuPg8sNxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480321;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4BQtgdK0nmhOgU52/zPoaP2hNbRG/ZE1eARizwFc/CA=;
	b=SWTwSb4layDtDHhTbpZVb2z8TA990D15Fb+Qm6RKHSgDbHA+kZcPA2qUd5NieNUQvSQR
	 KfGNTc57HlG2wYM9wDJVtPvl2tXEKG4SCQ4IP+NybPrVhM4cUsM4fd288+dcp1NSw/nMG
	 rMB7gRETXCdvrOQcffl7iW+zEfruQyN7CuTT06qko/bM0zlkcfYDA9A+V34BVVlhxILXe
	 1vIH24icIMEW26+Dqnsh3G4ynhZV2Vihq7WFGSQvtsBbcPylcSZuCPsslPYMT9NLqUu0g
	 F9fzZqilCZAE3+SoazFEMIn8HAzd88oBNtRdIhYhxFEaimTjXtvGYt4FhdNcFWd3jZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O0GlQC+a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6D2606A31D;
	Thu, 17 Dec 2026 04:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O0GlQC+a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90A731F01565;
	Thu, 17 Dec 2026 04:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797480320;
	bh=4BQtgdK0nmhOgU52/zPoaP2hNbRG/ZE1eARizwFc/CA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O0GlQC+aqQjWTZ5+tvQcJk27x1E2I/rZWcmOSWyCvrotlPyNQPEA+jFXtgemny/4V
	 JNHWyRBaxYcxvaxSdzRlOtXE4MkZma78qQPuB/KcrKKPnxtDE7QXTxcwBlgElgsFxQ
	 78ckL2nzdXucfIFJOqy/tlRQHkINXo33FRE9WRW5RbJY8XsP4jn7iVIalwluc/QPJc
	 64BDPExMqz3EuBAVMDztNrM1d8A6QjrjUVcPULKCxY4iaLL5aHP77XZZl6SaOcH/hh
	 Q1AiMMjicovXO3xomXeH/WylfHh2CljSTi6jYuKpRF++HmWQs+e/WXoDmRL1pILKQY
	 o/ha6Hk2Pmd3A==
Message-ID: <sashiko-outbox-274447@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/12] clk: qcom: gpucc-glymur: Add support for Seca
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taniya Das" <taniya.das@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-seca_clocks-v1-6-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-6-9ecfc2684fc9@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 04:05:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: qcom: Kconfig adds stray CLK_SECA_VIDEOCC instead of
  Seca GPUCC support
--

commit 42f8b2ebd479e925ff6df4a77fcb58af48b85e49
Author: Taniya Das <taniya.das@oss.qualcomm.com>

clk: qcom: gpucc-glymur: Add support for Seca

This commit adds Qualcomm Seca support to the Glymur GPU clock controller
driver by applying the Seca Lucid OLE PLL0 configuration and GMU/HUB
frequency tables at probe time when matching "qcom,seca-gpucc".

> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index 0db68115a9ff4..b728ade0e3edb 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -363,6 +363,17 @@ config CLK_SECA_TCSRCC
>  	  eUSB2 PHYs and votes the QREF supplies of each path.
>  	  Say Y or M if you want to use any of these PHYs.
> =20
> +config CLK_SECA_VIDEOCC
> +	tristate "Seca VIDEO Clock Controller"
> +	depends on ARM64 || COMPILE_TEST
> +	select CLK_GLYMUR_VIDEOCC
> +	default m if ARCH_QCOM
> +	help
> +	  Support for the video clock controller on Qualcomm Seca
> +	  devices.
> +	  Say Y if you want to support video devices and functionality such as
> +	  video encode/decode.
> +
>  config CLK_SHIKRA_GCC
>  	tristate "Shikra Global Clock Controller"
>  	depends on ARM64 || COMPILE_TEST

[Severity: Medium]
Does CLK_SECA_VIDEOCC belong in this GPU clock controller patch?

CLK_SECA_VIDEOCC is unused in drivers/clk/qcom/Makefile and selects
CLK_GLYMUR_VIDEOCC (which does not support Seca yet at this commit), pulling
in videocc-glymur.o and CLK_GLYMUR_GCC instead of configuring Seca GPU clock
controller support.

Meanwhile, gpucc-glymur.o is built only under CONFIG_CLK_GLYMUR_GPUCC, which
still describes only Glymur and selects CLK_GLYMUR_GCC without selecting
CLK_SECA_GCC (whose nwgcc-seca.c provides the GPLL0 parent clocks used by
gpu_cc_ff_clk_src and gpu_cc_hub_clk_src on Seca).

Commit "clk: qcom: videocc-glymur: Add support for Seca" later in this seri=
es
removes this CLK_SECA_VIDEOCC block, leaving Kconfig without Seca GPU clock
controller support or a CLK_SECA_GCC dependency.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-seca_clock=
s-v1-0-9ecfc2684fc9@oss.qualcomm.com?part=3D6
