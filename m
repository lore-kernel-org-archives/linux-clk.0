Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341671;
	b=N2ch7bl4BKcbH5zopAOB6Anr2/V6jeo1NJPgOA9AH/71PLbXZ1A6PO5ZttGQ4jqBsome
	 SaQ5feawEokjODO6+EIN3T4w8xP0dvZE3Z4OU4Lsm1/dnPuyDx6yLuA3V3qbgFWpIy32k
	 yKfW/fo0wuT0wIriy0/jb4LPPYtOuBTABhROw+jUvunGQ1p2m2VEpGeBq9kHWEQ52u2Yh
	 9ItTWuAA6o+j3nKCcFgSIZWlXZBjOrEabbnW9ClcESCkXOKDVaOorY/XJwxEZtR+vo0h+
	 TcdRfx+w+Iwyc1Yt72bToMeIAz+ltc8TkHRz0+AqSJ/T7WGwnkZYlKbJK5Z2klfsGvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341671;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=02ClVHeji0JRjeZZikIuFnI23idvJqm1ZfBQtXs5vdo=;
	b=t0zp1FKhauJykZJONReI0VUrNlTzj4zQscW3179dldm+blZoK8QW3AoyyTNSC8GddKzF
	 4JJb1CWLNjhXkmUqn0ylGRMBc+9Az1jBUao4KTqIPI0256eIwtpY98FyvJgm060lWlSqJ
	 sppJyyUoCCCQxnkpF3AiQKdweH56hrcybPNVEX33YEdJyR5v0OfhN9Nqkw1cdtib5GYMo
	 i6j8lzEp+AKeo3Ynm94qHOUhyIiVQh/dsqMx4yT/EdC1tFDNbO9kjZB6nVZaW5+w9NRew
	 g3wzLV6x/5pNsymG6yM4szknSsxwgCJniCp3hpmmlJP1ffCKxWIpvDl/CN1mWFPi4IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cDV1Kbev;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86168606A321
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:34:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cDV1Kbev
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07BC51F01564;
	Tue, 15 Dec 2026 13:34:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341671;
	bh=02ClVHeji0JRjeZZikIuFnI23idvJqm1ZfBQtXs5vdo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cDV1Kbeve1C0x3FRgU8132MZrLq05FJAT++FHfCMA4P+Sc/ce/XwvvLy5XIke6wCv
	 EMLU44M3dwJkbWBJH5K+bNkEMnFeSheNhWvHACr2wK5Pa1mwoBUnqQ7jlQPAAcQSTu
	 ssler0uMNJjLAg6scFsb+W0i2eDjeX3CGl0PdmJqWwAv2OExVXY8WlpwvgrrcwiPn0
	 wFYdHQ2ms8BHbMgeOdt+zYB42c6Y1wlx3zcLBFIj92TbjO2lxSySfQscFpKsA1H0eY
	 UhRdCh4EFwLrGe4H/RzUwqYgAwtD/arn7JtqncM4zQSoUwclXCMBM3x65ucEz+4IKc
	 iRG13eR8MWbIw==
Message-ID: <sashiko-outbox-270677@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: qcom: gcc-shikra: Mark DISP HF AXI clk as
 CLK_IGNORE_UNUSED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imran Shaik" <imran.shaik@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261215-shikra-splash-clk-support-v1-1-fa343661a749@oss.qualcomm.com>
References: <20261215-shikra-splash-clk-support-v1-1-fa343661a749@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 13:34:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: qcom: gcc-shikra: missing Fixes trailer on bug-fix commit
--

commit 2fccb5cf370cae3d9b9cb135c4494a7f8edcf2e3
Author: Imran Shaik <imran.shaik@oss.qualcomm.com>

> clk: qcom: gcc-shikra: Mark DISP HF AXI clk as CLK_IGNORE_UNUSED
>
> The bootloader enables the DISP HF AXI clock to drive the splash screen,
> and it must remain enabled until the display driver takes over display
> management. Mark it CLK_IGNORE_UNUSED so it survives unused clock
> disablement.
>
> Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>

[Severity: Low]
This fixes a boot-time bug where clk_disable_unused() turns off
gcc_disp_hf_axi_clk, which was introduced without CLK_IGNORE_UNUSED.
Should this include:

  Fixes: 01cf3e27824d ("clk: qcom: Add Global clock controller support on Q=
ualcomm Shikra SoC")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-shikra-spl=
ash-clk-support-v1-1-fa343661a749@oss.qualcomm.com?part=3D1
