Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758128;
	b=vILayNCjkP/g0YretePMQ46I0WG9d/FN4bNoGtISydFTgdWgrPiFPJ4laiJhiyFY4ruS
	 i40KtRY/z1i9uKwRIsrj58cd2tdwDDMnnzARSowYKgJx04yBJ5YrUcnzQGA2c2Xsxke7l
	 aLT81zum/9dvXiaBSgo33DzUIHqXW9G8mN25allVoRrzQAegS69aao0IoyRPTGQHWY2ep
	 FpY0bx/d58lZJo6H7ARBu8Zze9DfjUUTuC8Ntr+i1PTAMFlDhIRGBdDAK/87jEoc2Kbds
	 wpi2kvPyv6OgEz/125EDq/1P95NNnqmOfXop7010wacMzus3/sxOjbuOADnYqXYdEeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758128;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZCPuTh1VUhnfwD0wLn1zJVJjdjuV4FDt0maahSivnBI=;
	b=0gRdK63Ffa+bnORt6pX6wAnQojVTHVnasBZ5vP6Wx+N4lYcwmsaiuuS9yexchOznuolr
	 W/G2mheF8zmlRjjZXUWUkVLjJ4g6i42W+GhBC4JA35LxeKGwd8ge6x5FY3jyx9IkrYIGk
	 cjFZV2XX/DxLpTEKNuP+NT39cSxTSfT+GHu0wl9zGo2Dl0Mb0CGB1awQiKnvYXECJ26B1
	 E08x3anlYUqMDil6lOyRYvyVjPsY+1gflazjI49sHPF1LLb54itzRZpBVYhnpvuv/NUy/
	 a2AzOuTaPDXovqj9pZ7DkAMq8rP9XUInXONnG8jOp04cb1RDF8qNGUxgMDTlJ2ayS7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDge+UMP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB7E606A31A;
	Sun, 20 Dec 2026 09:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDge+UMP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CB671F000D9;
	Sun, 20 Dec 2026 09:15:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797758128;
	bh=ZCPuTh1VUhnfwD0wLn1zJVJjdjuV4FDt0maahSivnBI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BDge+UMPLfbrLEaorGsHZL4QXNmVp5U4V6kOosFLW86eVY9e+Tfw/yY2r4cYablWf
	 6OXGpCZpHngeKnGoHzio1pdPf2NkIzSR6ckPlV0YTQGj0q+MtbAZt9ixfLs44B9Kuu
	 fOtV8xjppoXbv5VIYTzr0TXGvckrn2s4fHtH05ByC+J9gJ4gQ2cnJRcpfh8PmTuHag
	 KY4XacLXAPZI7bnd5ORYA7KP4Hlbna9OS3cmGLzQZWncYdfDOS7KxAr7q6yKlpUZNx
	 TdSoZgoL0rq8aiSKEIEc5IUSJuOJbXToOq5oyOKH37vafPw5+kG4OqMKntolW+2SdM
	 QHBkQP3R37JMw==
Message-ID: <sashiko-outbox-280207@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] clk: samsung: exynos7: Keep the PERIC bus clocks
 enabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220-clk-exynos7-peric-mct-aud-v1-1-a3b2fd8d6c1c@gmail.com>
References: <20261220-clk-exynos7-peric-mct-aud-v1-0-a3b2fd8d6c1c@gmail.com>
 <20261220-clk-exynos7-peric-mct-aud-v1-1-a3b2fd8d6c1c@gmail.com>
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
Date: Sun, 20 Dec 2026 09:15:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] clk: samsung: exynos7: misplaced PCLK_MCT gate breaks build and
  bisection
- [Medium] clk: samsung: exynos7: pclk_mct CLK_IGNORE_UNUSED allows
  aclk_peris_66 gating
--

commit 6315e6e7d59c3e86bfbaa2c761ad918efa0a1b04
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

clk: samsung: exynos7: Keep the PERIC bus clocks enabled

This commit keeps aclk_peric0_66 and aclk_peric1_66 enabled via
CLK_IS_CRITICAL, saves ENABLE_ACLK_TOP03 in top0_clk_regs[], and adds the
pclk_mct gate in peris_gate_clks[].

> diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-=
exynos7.c
> index fe0fa5bdbd4bc..527dc8ebae6e2 100644
> --- a/drivers/clk/samsung/clk-exynos7.c
> +++ b/drivers/clk/samsung/clk-exynos7.c

[ ... ]

> @@ -840,6 +847,9 @@ static const struct samsung_mux_clock peris_mux_clks[=
] __initconst =3D {
>  };
> =20
>  static const struct samsung_gate_clock peris_gate_clks[] __initconst =3D=
 {
> +	/* Older DTs use the architected timer without an MCT consumer. */
> +	GATE(PCLK_MCT, "pclk_mct", "mout_aclk_peris_66_user",
> +	     ENABLE_PCLK_PERIS, 5, CLK_IGNORE_UNUSED, 0),
>  	GATE(PCLK_WDT, "pclk_wdt", "mout_aclk_peris_66_user",
>  		ENABLE_PCLK_PERIS, 6, 0, 0),
>  	GATE(PCLK_TMU, "pclk_tmu_apbif", "mout_aclk_peris_66_user",

[Severity: High]
Does this break compilation and git bisect because PCLK_MCT is not defined
yet in include/dt-bindings/clock/exynos7-clk.h?

PERIS_NR_CLK is also still 6 at this commit, and samsung_clk_add_lookup()
indexes ctx->clk_data.hws[id] without bounds checking.  Both PCLK_MCT and
the bumped PERIS_NR_CLK are only added later in commit "dt-bindings: clock:
exynos7: Add MCT, AUD UART and SRAM clock IDs".

This CMU_PERIS change is also unmentioned in the commit message and appears
to belong in commit "clk: samsung: exynos7: Expose MCT, AUD UART and SRAM
clocks", whose description already mentions registering the MCT APB clock.

[Severity: Medium]
Is CLK_IGNORE_UNUSED on pclk_mct enough to keep its parent bus clock
aclk_peris_66 enabled on older DTs without an MCT consumer?

CLK_IGNORE_UNUSED only skips disabling pclk_mct itself in
clk_disable_unused_subtree() without holding an enable count on
mout_aclk_peris_66_user or aclk_peris_66, and aclk_peris_66 in
topc_gate_clks[] has flags 0.

When no persistent PERIS consumer is active, a transient
clk_enable()/clk_disable() pair on PCLK_TMU in exynos_get_temp() drops
aclk_peris_66's enable count from 1 to 0 and gates ENABLE_ACLK_TOPC1
bit 24.

That cuts off the bus clock to MCT and can hang subsequent CMU_PERIS
register accesses, the same last-user issue described for aclk_peric0_66
and aclk_peric1_66.  Marking aclk_peris_66 or pclk_mct with CLK_IS_CRITICAL
would keep the bus clock enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-clk-exynos=
7-peric-mct-aud-v1-0-a3b2fd8d6c1c@gmail.com?part=3D1
