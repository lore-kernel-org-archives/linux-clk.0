Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437966;
	b=TcAuSsSXNim1eV/W/P/CC7hOztF2xFyhXI16DpRZpZXZZp/Qg/cNySAIX2XJlAEIHPND
	 dC3uYbRyQE4i7NdN+06YWr7LO3ulycDsPlIDDGNr3gi1zRVG8ekyHUPgzTHasC0DV/K6F
	 EOpJ/dbrldEydImsmImKMbYcLG7kW/6960od9giaRK9wd9OhGiL2Tju0UeRwdIBmtflZ5
	 wDf7xhi7nuRXa7bAInFf2RmYun99UyOx4aVzz62Tvlq7h6qco61uOC86GIi+gdc7oI0+2
	 Dq2O+QDVB8fx9Ia7m0HxhMgjQ7M0UjyXoW+gKE5y3iiXVD2uvQTCUh06TjvBmuZHypg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437966;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WrQmCOrVs0Wyxz4p+iZ6iiCBcSehspjqIvlfzBetrh0=;
	b=EKu458avX3j6e1bMHggs/1I7oQClj3JtC44ZP4TtcsOyeD1qD02/F4K6ipqu0vSoM/Uy
	 QiB8ZJtFhXRO79vS+3emJJDY4tDr4EMiAR5TkjKcYkxC1fbm5Aag1kki3et1Pem6SiQBO
	 SSbYJ8swtgaOLoxl+752UjlXf4xf+giAFqw7JakIShlrZQ8rnFyCaT9evvMGdd+ZAL3it
	 c6sEfUhN2csRRTQfFeG94GSYgMLIH+5PZD3WXalnJ1iyqCdZafKBCByYynw0dF0P5qlMF
	 qlnA4RKFes7oaVmh/M+LRkHLfjaCN0HExnBbXSC2l9LrnPd3p01ykUMtABe5yYmB05Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QuOo2FMa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9153606A329;
	Wed, 16 Dec 2026 16:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QuOo2FMa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54D031F00936;
	Wed, 16 Dec 2026 16:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437966;
	bh=WrQmCOrVs0Wyxz4p+iZ6iiCBcSehspjqIvlfzBetrh0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QuOo2FManwpt1PnkSW7Xn+k+4bKNWAo5O1pkEL878ncmlsk4l7EyJwdwAB50Etg7r
	 KeAV/aegtW1JuLMQjpcW+VunKeWrQ4PFJMI4nmDWvtcsDZGTAMHG4JbB2KlQyqxB+d
	 tW6Rk9AOH0N8cTgWPjafFEg87ZYfR7gYntG8S6FtGGUXReXanCJa/j1CFvhfO9QIOR
	 SSFiqG44OZ/7GnRwTGDE+56e2sWQ9OuHRP6NPszKN+zdbECM/PGBz5MXXSlX6Z0S6L
	 9wm15vjOOpVWxPGwrL5FzZmNHme2TGs5uFXIxv9nTWjx0VbR4Kmv7T6LH2kZmkfKQN
	 FFXPyA7xpYI2w==
Message-ID: <sashiko-outbox-273451@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: clock: qcom,sm7150-dispcc: Add
 SM7250
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ishu Brar" <patches@brar.si>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-dispcc-sm7250-v2-1-ce189b9695a8@brar.si>
References: <20261216-dispcc-sm7250-v2-0-ce189b9695a8@brar.si>
 <20261216-dispcc-sm7250-v2-1-ce189b9695a8@brar.si>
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
Date: Wed, 16 Dec 2026 16:19:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: clock: SM7250 commit message contradicts Lucid PLL
  layout
--

commit 031cb2b86b8f4f64bbb3163a15ec67d8f5901ee0
Author: Ishu Brar <patches@brar.si>

dt-bindings: clock: qcom,sm7150-dispcc: Add SM7250

This commit adds the qcom,sm7250-dispcc compatible string to the SM7150
display clock controller binding schema.

> Add the display clock controller (DISPCC) of the Qualcomm SM7250 SoC
> (Snapdragon 765/765G/768G) to the SM7150 schema. It has the same register
> layout, input clocks, power domain and clock, reset and GDSC indices as
> SM7150, so the existing header is reused.

[Severity: Low]
Is the commit message accurate about SM7250 having the same register layout
as SM7150?

In commit "clk: qcom: Add SM7250 display clock controller driver", SM7250
DISPCC uses a Lucid Alpha PLL (CLK_ALPHA_PLL_TYPE_LUCID) at offset 0x0,
whereas SM7150 DISPCC uses a Fabia Alpha PLL (CLK_ALPHA_PLL_TYPE_FABIA) in
drivers/clk/qcom/dispcc-sm7150.c.

In drivers/clk/qcom/clk-alpha-pll.c, Fabia and Lucid (Trion) PLLs have
different register layouts (for example, PLL_OFF_CONFIG_CTL,
PLL_OFF_STATUS, and PLL_OFF_OPMODE are at different offsets).  SM7250 also
uses different MDP and rotator clock frequency tables.

Documentation/devicetree/bindings/writing-bindings.rst asks commit messages
to explain why devices that look identical in a binding diff lack a
fallback compatible.  Noting the Lucid PLL and clock table differences
would document why qcom,sm7250-dispcc does not fall back to SM7150.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dispcc-sm7=
250-v2-0-ce189b9695a8@brar.si?part=3D1
