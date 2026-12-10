Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885763;
	b=4F9GCi9kdRH3UtlHoglD3CYyG8KpSywGWO9DoS222hsuqMHL+NllBta75/S9begBlbRm
	 0bjkVCwVUwBNM8y6KsnwvfMq/7PYUAkMFY2pW7/SQmGtLIVH5O6JtpXrNYA4UqFvd/ru4
	 miu6/3A3yRs65YCnCV0bY69hZ9HJASoeet3Aokt4hedjgYBxhYwZWGoSjPI4gnvSQ0RsB
	 EzwJnuQyPD/kZW9F5lD0POiP5mqHcqG8vxs4hseLKNv0xCM53WJhRhHPAo2cZiSTKkA0f
	 f90NM5BCHEghj1QGQWnkzYqG7PzfOWsQeEw0qWXctWux5eddo5WOfZGhfRMH8zv2y7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885763;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SHHTvPEA+fwTEooKUJPFSm1aCSxLu8vHx+ZO9V5rk40=;
	b=bF3k9OboKVkXud1SYaZp4a/oafeI9hXeA4DIElFHfS9P9UpEaRbImaPqgXBKCXLcB+zt
	 j6LYUtf6R2P8KIzCI8ULRMu4uRHs6fc0u6vnsBsy7eGOuYWql1cpJd/8KmVEk5FZLpv7C
	 3TIh7OLKAB8dGt+W3cZlnBcgyG2wYU44667eKPsxWZ1rac1yo2rcpX4WdoqmCsR6DAHvZ
	 1bRdMj8h3GVooXU6m43kGo1tgW3wJhxCDhz79tX4FToUa0r4+cufi+gpQHfnQv4m7I0OV
	 WN6wH2+7d6wE/zJlInS+GcPgsiI7K9H77aqqgAAY9mtVZ5De9ld6C+ZS0L3C1AngpsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jj5qKWUV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80095606A31A;
	Thu, 10 Dec 2026 06:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jj5qKWUV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBD581F00936;
	Thu, 10 Dec 2026 06:56:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796885763;
	bh=SHHTvPEA+fwTEooKUJPFSm1aCSxLu8vHx+ZO9V5rk40=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jj5qKWUVHe1eB43i7MAvXETstQtZvi5ktahkdL+xerexnMnquGpwTWbvxKMnSJ+kJ
	 o9du7j3uLPHf5DUnJh0Kd6x1R1j+NIGS6hm6wBloH5N5dUje2eOYpubwQhpXMa1fY0
	 fTC6oW47focVwRIuDVAWdrqNngseVXNSsld+iIMGNxt3PHmt8B4nc5WbboZXQrXPOx
	 ABfcO7fvpGlfsQfiGyaNwYl8lOnbmx6v8mV+nekvGBGnlV3wGmuM2kjg83OlqEMQAU
	 FP/UvXPihKlCoDxFP7FYDu3vOPnVMg/PFXHnsTR8bDuVxFDV08fk2w4fD5d2LeZMzB
	 VswJB0osWXA2g==
Message-ID: <sashiko-outbox-260361@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 10/14] clk: samsung: exynos8855: add block usb clock
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Raghav Sharma" <raghav.s@samsung.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210065023.3056582-11-raghav.s@samsung.com>
References: <20261210065023.3056582-1-raghav.s@samsung.com>
 <CGME20261210063315epcas5p35554bcfa7b71c28addbb8a3af48ea8e9@epcas5p3.samsung.com>
 <20261210065023.3056582-11-raghav.s@samsung.com>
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
Date: Thu, 10 Dec 2026 06:56:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: samsung: exynos8855: CMU_USB parents bypass CMU_TOP
  output gates
--

commit aeda887246129a7f122300378247da4312da2bda
Author: Raghav Sharma <raghav.s@samsung.com>

clk: samsung: exynos8855: add block usb clock support

This commit adds CMU_USB clock definitions and registers the
samsung,exynos8855-cmu-usb compatible in the Exynos8855 clock driver.

> diff --git a/drivers/clk/samsung/clk-exynos8855.c b/drivers/clk/samsung/c=
lk-exynos8855.c
> index 1524969b27bae..4f9edfc55f3e1 100644
> --- a/drivers/clk/samsung/clk-exynos8855.c
> +++ b/drivers/clk/samsung/clk-exynos8855.c

[ ... ]

> +/* List of parent clocks for Muxes in CMU_USB */
> +PNAME(mout_clkcmu_usb_noc_user_p) =3D { "oscclk", "dout_clkcmu_usb_noc" =
};
> +PNAME(mout_clkcmu_usb_usb20drd_user_p) =3D { "oscclk", "dout_clkcmu_usb_=
usb20drd" };
> +PNAME(mout_clk_usb_usb20drd_p) =3D { "oscclk_usb_link", "mout_clkcmu_usb=
_usb20drd_user" };

[Severity: Medium]
Do dout_clkcmu_usb_noc and dout_clkcmu_usb_usb20drd bypass the CMU_TOP
output gates gout_clkcmu_usb_noc and gout_clkcmu_usb_usb20drd?

In top_div_clks, both dividers parent directly to mout_clkcmu_usb_noc and
mout_clkcmu_usb_usb20drd instead of gout_clkcmu_usb_noc and
gout_clkcmu_usb_usb20drd.  That leaves both gates in top_gate_clks as
childless leaves with no CLK_IGNORE_UNUSED or CLK_IS_CRITICAL flag.

When CMU_TOP runs in manual gating mode (for example, if a DT reg size
other than 0x10000 makes samsung_is_auto_capable() return false),
exynos_arm64_init_clocks() switches those gates to manual control.

Because enabling CMU_USB clocks never enables those gates,
clk_disable_unused() turns both off at late_initcall_sync, cutting off
CMU_USB supply clocks and hanging later USB accesses.

Parenting dout_clkcmu_usb_noc and dout_clkcmu_usb_usb20drd to their
respective gout_clkcmu_usb_* gates, matching the mout -> gout -> dout
chain in clk-gs101.c, would keep both gates in the clock path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210065023.3056=
582-1-raghav.s@samsung.com?part=3D10
