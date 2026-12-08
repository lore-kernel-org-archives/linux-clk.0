Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773604;
	b=yIHOn9X12SlaO5udmmo318qa/kb17q3d+8tZNG3lkX3bFC0E70NWb6D+NTM97z7+g6oO
	 UeRy9vieQ3fGwkP7zq6Od/VuHxiHv2fdSufoYyx0HRE3+XQadF5rr6xgGbPf13Sd797JL
	 U52ysftB+T9dMnmpPMYhfvR6nuTjMge0L/PEDZ2czeZBG7C+JTNKOL0fpvBKNZ0T2VO9c
	 ViNwCbq78voOrMvNDHAS/DDs5WAW0PIG5BpH7fifUTpCMBh7vELODztDW5lpiFnEp+m9o
	 l66a4XwW4BRvyNbFWhNPyTblWaccJG/af1ZMRydNRGBv8koTlv0lKNViAyijVuyVn0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773604;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sWM7DAkK4AqxvnkItoXLe5gg/dSMpn39dqsKQc+TCXU=;
	b=cZRpmDRrBkv5/6LpIU2QqoQ4m7Dvgdx35gZ2RQUbCJsFvlSqt0Y2TvxPJvS+11ykVx/E
	 ktd44CV5S6z8DQjHAOQi+19Dwspt35snCJD/O/eU8z4y4rw6eX8VG8aSHtn+/tE4jBBus
	 Ren0FwS6FiO2hENoPBuJSweiXm95Z60qtGVBX+iWxGOQqTf751xgYZDsKgCSBBWfTq/GK
	 NiG4tfn0f7a3EDk0qQW0AvkKpxOxoU8n8KM9Hdw37LMtS5GJE/NcDk3w3i4ilQbehsCq2
	 Dn1oqqRaWVVK6jyGslzq0U6j0pIS/yPBIxQ6j3eHFhgT6J3JSOFG4iGSBbJlVaijI5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Hj4Q86//";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD6B606A31D
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 23:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hj4Q86//
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74E771F00936;
	Tue,  8 Dec 2026 23:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796773603;
	bh=sWM7DAkK4AqxvnkItoXLe5gg/dSMpn39dqsKQc+TCXU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hj4Q86//osioo6VWEK3Okf46Ssv6TR7SpQwE8664o73tJ0kALghwARdY9+Zm5G5MO
	 KpFEzCwsIlMAC5eX7nK00RvwG/RxdwEfcb+IeR+OM4JOi+1PEniJ6ZprAU4n/6z6OI
	 xLvURIaAlfxP5VCvgER4oaFCnn9JA7FDUzstsNsu5M5KTI4PqAqIhmvYzDczDycZV/
	 cu99BzAFW1e4WldbXhZn2dC5erWSlxIM361bA90i7fkMI9zfep6vgY5Fr6C2FdWfDS
	 QkOTbDqIoiq5xUjtThyvCaRvLwDeH93kl8eF9CYidAKZwuGZOKkiAFFlgg5z6BMPpG
	 4PwiDndxFu4Ew==
Message-ID: <sashiko-outbox-257686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: renesas: rzv2h: Select generic PM domains
Reply-To: sashiko-reviews@lists.linux.dev
To: "Linus Walleij" <linusw@kernel.org>, linux-clk@vger.kernel.org
Cc: wsa+renesas@sang-engineering.com
In-Reply-To: <20261209-b4-mali-c55-renesas-clk-deps-v1-1-d96c96d266f9@kernel.org>
References: <20261209-b4-mali-c55-renesas-clk-deps-v1-1-d96c96d266f9@kernel.org>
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
Date: Tue, 08 Dec 2026 23:46:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: renesas: selecting PM from CLK_RZV2H breaks m68k Kconfig
  dependencies
--

commit 17bdaa54c0f88b652f8b41cb9120e8336d8dffdb
Author: Linus Walleij <linusw@kernel.org>

clk: renesas: rzv2h: Select generic PM domains

This commit makes CLK_RZV2H select PM and PM_GENERIC_DOMAINS so the RZ/V2H
clock driver can register its generic power domain.

> diff --git a/drivers/clk/renesas/Kconfig b/drivers/clk/renesas/Kconfig
> index a02ca6b096c0d..1257beca7aad6 100644
> --- a/drivers/clk/renesas/Kconfig
> +++ b/drivers/clk/renesas/Kconfig
> @@ -274,6 +274,8 @@ config CLK_RZG2L
>  config CLK_RZV2H
>  	bool "RZ/{G3E,V2H(P)} family clock support" if COMPILE_TEST
>  	select CLK_RZV2H_CPG_LIB
> +	select PM
> +	select PM_GENERIC_DOMAINS
>  	select RESET_CONTROLLER

[Severity: Medium]
Can selecting PM from CLK_RZV2H break Kconfig dependencies on architectures
that do not support PM under COMPILE_TEST?

On m68k, PM in arch/m68k/Kconfig depends on !MMU.  Enabling CLK_RZV2H with
MMU=3Dy and COMPILE_TEST=3Dy triggers an unmet direct dependency warning fo=
r PM
(failing builds with KCONFIG_WERROR=3D1) and forces CONFIG_PM=3Dy.

On parisc, arch/parisc/Kconfig defines a promptless PM stub to keep PM
disabled, which select PM likewise forces on under COMPILE_TEST.

Should PM and PM_GENERIC_DOMAINS instead be selected by the ARM64 platform
options in drivers/soc/renesas/Kconfig (ARCH_R9A09G047, ARCH_R9A09G056, and
ARCH_R9A09G057), matching the other Renesas SoC families?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-b4-mali-c5=
5-renesas-clk-deps-v1-1-d96c96d266f9@kernel.org?part=3D1
