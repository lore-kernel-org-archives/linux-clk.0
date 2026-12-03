Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310782;
	b=sF5uled6BBimM/HQEootPBMBeKBYAAH2WzpiJp0EtNKWaxHmyc0CyL20Ovl+7GFb9ch0
	 IBWXyC4p7S7vNYAEPAebdRFhClMzDluSA910S1QR7JXode1ad27di1JL4Tt8AiDwiRMBF
	 m997rYCjzSu71QhDpb7a3eK4kNcCZ36xp+EKrjAqdRFbE9aLbbDUroEH3zUkF+WZCPZnB
	 cOpkkIcXEjJd1kpnsqsnWNNNN/ZMcecX2mtKt+W/0HsTPLf80bVwYY0kV/1e+gpvpYVZO
	 SumZS3cU2LobAhfkZCD/bkrOLti9zK8Ca1pASqvTOZ7zt/Po6WrEIfY97B1P/YEYimg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310782;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=HgRL/vMhOivarHpPIEl4njU3J0hMqPSLpl5yZ3aJb/k=;
	b=1xg44BlDnLg737ZLB51a1+CA0jkSV/8wVswAp84Xnqy7lIHf2HAIZTE1gUBS/zgR4Muz
	 ytraWsAAzHMonfhLFRYo5N2N0/qEJ/MYVs/6Xtj1Cj2IMu0W7L/c46mhcNNiQ9PGJzr61
	 UZLDXP6M/dKG1wdPS8/myrFvUQJEn9OGLgy2PX+uIaJDAomOXRoaskPmQdlatGlmd1ePD
	 znCC+/NUH2xb0Rz7gm+/VhrRFB4+AXyupI5eNk3wmEo3LATOqZ7oLZsjauQcZphir0pWw
	 /GVHqtj3Ncrr04+WzK7Mky63lTwzoI/pdMMtCpOV2AUTDqKx+KNLSfSfD5J6VW0Bw8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XskFlzfL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6139C606A680;
	Thu,  3 Dec 2026 15:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6139C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XskFlzfL
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9F8EF205AF7;
	Thu, 03 Dec 2026 16:12:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796310776;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HgRL/vMhOivarHpPIEl4njU3J0hMqPSLpl5yZ3aJb/k=;
	b=XskFlzfLzN2urknHvh+pTtvQBOrlJm8cUOGuWqtS+O7yiGI9J734IQSyzF1B6ORkZjwRjI
	KzbG7sA94m9JdSKERGRU4iwrzArw0t/EFChs8g/pNTVxQ+9t2hRk3QkAist/S8oFHy499f
	Z+5Kp53Lyw6SEmNA7zzJt3K6sj1yQ8jW3F3XBRgrZa96JteiPYfij2grLiyMtVa8oucv5J
	OxIv0jnWdcZXNihSPapO3E6+JJps2Ok626DKn2XMbwteM9+kbPNE3B1K8QfsOFCeT1H84T
	13kcZQaG7X/H6t6lM5Kzv12X9Ki2K4TwH9h4NvrCUGQ35293Ob6uz1dHxZ793A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796310776;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HgRL/vMhOivarHpPIEl4njU3J0hMqPSLpl5yZ3aJb/k=;
	b=I+z4Fmri2hIvzZgpof8jcGtgmYEHdjXCf0a80HkNADOrhuAgkwEzbSXpKEsd/HQepmlpPH
	oNgKEwFWu63mbP2I5F2A0xi3LNjUr1ei4Rnr7T9j7HvSLeKBYi5c4P2pt3/h9C6NoljXdr
	4jG9lg8co6ILlu1Ur04rakpFtVfAsZ2LDpMURf6aqQGAwXROEyW/SSjxa34cj8Cbqj9FUe
	3+aOYPz0CA+lToVaKfHKE+BSbKLpV7gR6bw4Jyr26Xgio+POq5agYdplm0nUcnMiZ3b7Vo
	hMCs9rpQGnU/RMrssRCT/NkVZyRmxZZTxOi8mLkS9zvFNMEJ4tZ4ZFycMqmTqA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796310776; a=rsa-sha256;
	cv=none;
	b=Lp4fcKvAkfnUsTmzx+3K8wVCDDwuNrD15LBD7yxv0///Q5/zOJNcbzgLNCwjzpWrZ5I/+H
	TGOCJY78lfnTmF/PHuDoZEjAfCUwXa9kknESpnsZ+cTFPoazryoOlJe9uyvRmOtpcNZ4pf
	94Us7iluJK9IyJ6WQ69/uwcql6LkOyu6buFmTx22hiH2QGDUq2CWndU16Om5HZHTvCNj9S
	8iU7g1RTMHxbY53+uw+wtxlgYayOea/25K/wsRBQwz4XniuBwzEbR8ZxUTUQwAPMHW2r8M
	c0862vr/bmVxebwi4qe40JS0wCJxid5Ht59aJfe1NMPS3gxAxGxLiQUKbVw9uQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
Message-ID: <1bee7e96f479523462498c698d9341f1f006f246.camel@pengutronix.de>
Subject: Re: [PATCH v3 07/13] reset: add Synaptics SL2610 reset controller
 support
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Jisheng Zhang <jszhang@kernel.org>, Rob Herring <robh@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Catalin Marinas	 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland	 <mark.rutland@arm.com>, Sebastian Hesselbarth
 <sebastian.hesselbarth@gmail.com>,  Stephen Boyd <sboyd@kernel.org>, Brian
 Masney <bmasney+clk@redhat.com>, Jerome Brunet	 <jbrunet+clk@baylibre.com>,
 Linus Walleij <linusw@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Date: Thu, 03 Dec 2026 16:12:56 +0100
In-Reply-To: <20261130170352.12853-8-jszhang@kernel.org>
References: <20261130170352.12853-1-jszhang@kernel.org>
	 <20261130170352.12853-8-jszhang@kernel.org>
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

On Di, 2026-12-01 at 01:03 +0800, Jisheng Zhang wrote:
> Support the SoC and MCU reset controls exposed by the SL2610 system
> controllers. Match the MFD-created platform devices, use the parent
> syscon regmap and register each reset provider against the parent DT node=
.
>=20
> Handle both pulse resets and sticky resets with assert/deassert controls.
>=20
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> ---
>  drivers/reset/Kconfig        |  13 ++
>  drivers/reset/Makefile       |   1 +
>  drivers/reset/reset-sl2610.c | 224 +++++++++++++++++++++++++++++++++++
>  3 files changed, 238 insertions(+)
>  create mode 100644 drivers/reset/reset-sl2610.c
>=20
> diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
> index eda9c698a95f..981d3ec29595 100644
> --- a/drivers/reset/Kconfig
> +++ b/drivers/reset/Kconfig
> @@ -358,6 +358,19 @@ config RESET_SUNXI
>  	help
>  	  This enables the reset driver for Allwinner SoCs.
> =20
> +config RESET_SL2610
> +	tristate "Synaptics SL2610 Reset Driver"
> +	depends on ARCH_BERLIN || COMPILE_TEST
> +	depends on OF && HAS_IOMEM
> +	depends on MFD_SL2610_SYSCON

Why does this depend on MFD_SL2610_SYSCON?

regards
Philipp
