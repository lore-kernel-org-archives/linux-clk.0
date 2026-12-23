Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047211;
	b=kz3Mco02VyoZhHiwjIkVtKt6yM/mF2EhCbnqqNdiJBVcgljWlMCGljGfPrEVg8fReryH
	 l0iujTA+kNmjxsOiULr2fQSJ7lekEj0GIWvz3oGPpezbIlK3WlMC9E7O6C7Jlei4XhnR0
	 yyz0wsqkPcRV6V/LhK48PVHNRP05KZlz1UcL6al0VUzXDy81Rk+vCiUFe5QbruwGzIkGC
	 C0099I87w+5LqdLWDXn6sFityQklDfBAPExibflmaBl8PtXzbCWC0ypWw8WkK41b6hFDH
	 49KsAOvxvqiaWGwFsGPZ5EuJx8LSSwN0Hwjve73/vB7uqvvq/s1NUuxTgFjRVNCyhqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047211;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bkJNySNvRP2haFbCZCzBDWTfF/pO9tXrfPreJK7Osh8=;
	b=Ty51lvZCHdi6yjv4G65b6erXQtxF00slCXQEROH/9Wq7LOqwGTQFn5d0FFzSuulIcyX4
	 JHRH/waOBr1XKKTCr0NrMBPjc+MYhvAqdrTC4G3X2jJMDGkRA6kQV4jlQi099Ffbd0ktk
	 PMMTmYSqKGR9VYp8+b+kXjkE155vGPCREwr7OXugD+RKY/4LktDzrmHQflRgHqCHofgIm
	 p8UBGebSBC/bOYnAZmYeglLC4pbNwGNgWy0kYyRDq3uQ/TrGev850zGFTq2RpNS1fTEyG
	 sEaCieZTu3Jd01IDH71zmoAwL1X5cUBRFb1ifF6lCtbcQXO2v35npoHULCPIqxezA8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxJuhZsP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F69606A31A
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 17:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxJuhZsP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E2B71F000D9;
	Wed, 23 Dec 2026 17:33:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798047210;
	bh=bkJNySNvRP2haFbCZCzBDWTfF/pO9tXrfPreJK7Osh8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VxJuhZsP8Gy/kdQMirRF+YV7gnuO5VOwbT+U5q1B61+uW+FC8XCvSsqnFYgAJPHC5
	 VDQxAwc5CVoPovQ/hqmYk+nGuKoi6vXxAdeekrGaj59vSXy/QBbHBv8LGqKTV2EQLx
	 j5MmVF1DUzbHGfh3tAMRY8xxXUmCKuFgFtFptYdnZXnrwTyy38s+5l0JkvbNMvw/gi
	 RHDuDLXEsS5tJAV8+jTs+8Bv8Sq9OIGGs2dbnDEoLWzUeLExCUmLNzKRYPkXP/Ypyu
	 W6jyhl+pMCDoBcA3iGgADSgQLGvTqmq4o0BpmaJzwGgHLMEQm6nak5bmJyQpbC10E4
	 TrI7wBshA2pMA==
Message-ID: <sashiko-outbox-286494@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] clk: aspeed: ast2700: Fix orphaned BCLK and MAC
 clock gate parents
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mo Elbadry" <elbadrym@google.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <1798046763.series_2_clk_ast2700.v4.elbadrym@google.com>
References: <1797372954.series_2_clk_ast2700.00.elbadrym@google.com>
 <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com>
 <1797378648.series_2_clk_ast2700.withdraw.elbadrym@google.com>
 <1797531294.series_2_clk_ast2700.ping.elbadrym@google.com>
 <1797617040.series_2_clk_ast2700.v3.elbadrym@google.com>
 <PUZPR06MB7874918CEECE8D6FFC9333586FF258A@PUZPR06MB787491.apcprd06.prod.outlook.com>
 <1798046763.series_2_clk_ast2700.v4.elbadrym@google.com>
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
Date: Wed, 23 Dec 2026 17:33:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: aspeed: missing Fixes trailer for orphaned BCLK and MAC
  gate parents
--

commit 77509989767da497611b28987554dfd2ea444861
Author: Mo Elbadry <elbadrym@google.com>

> clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock gate parents
>
> In drivers/clk/aspeed/clk-ast2700.c, SCU0_CLK_GATE_BCLK ("bclk-gate")
> and SCU1_CLK_GATE_MAC{0,1,2}CLK ("mac{0,1,2}clk-gate") are registered
> with parent_id =3D -1, leaving them as parentless root gates that report
> 0 Hz in the Common Clock Framework.
>
> On AST2700:
> - SCU0_CLK_SEL1[22:20] (SCU0 0x280) selects the P-Bus BCLK divider from
>   MPLL as MPLL / ((div + 1) * 4) (divisors 4..32, default 0 =3D MPLL/4),
>   gated by SCU0_CLK_STOP[4] (SCU0 0x240).
> - SCU1_CLK_STOP[10:8] (SCU1 0x240) gate the MAC controller bus clock
>   (SCU1_CLK_MACHCLK, selected by SCU1_CLK_SEL1[31:29]) for all three
>   MAC controllers (MAC0/MAC1/MAC2).
>
> Register an internal read-only "soc0-bclk" divider using a dedicated
> ast2700_bclk_div_table ((div + 1) * 4) via
> devm_clk_hw_register_divider_table_parent_hw() parented to
> hws[SCU0_CLK_MPLL] when registering SCU0_CLK_GATE_BCLK, and reparent
> SCU1_CLK_GATE_MAC{0,1,2}CLK to SCU1_CLK_MACHCLK. The "soc0-bclk"
> divider is kept internal because no consumer needs it directly. Since
> ast2700_clk_hw_register_gate() is already devm-managed on clk-next,
> LIFO devres teardown unregisters bclk-gate before soc0-bclk,
> soc0-mpll, and clk_ctrl.
>
> Signed-off-by: Mo Elbadry <elbadrym@google.com>

[Severity: Low]
This fixes orphaned BCLK and MAC clock gate parents that were registered
with parent_id =3D -1 when the AST2700 clock driver was added.  Should this
include:

  Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798046763.series_2=
_clk_ast2700.v4.elbadrym@google.com?part=3D1
