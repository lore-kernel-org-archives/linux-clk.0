Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413586;
	b=MOLqMpj4B1DKkAVhVBndzSnDV9yjBdgOuQstgJoVWddZut+HetwtU290Ff+RgTSxwKio
	 p/9r4U/jSx8+NWrrl5lxRkkXemNMOakiB58yg1gjmD9Hui/ukuucwKes+tQGMX//o7C9b
	 0PHsFlsvcvGfID8W06sn+L4/4Mxz373E2+gimhLoEWDfHg8y8venj3RqTq7AqQV9TYsZl
	 XwyRWJ32X7UtlVSJ+ZiZ7GgL6F23qroCJwdKW+C09o+wARapDkZ7DAbZA9A4AIoAz7baM
	 cNVWO35CLpul7gDrNqNBCglpBHtcgJtU46GEklvBw79QGI1QU80HNqKY2bakF5i+vTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413586;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TJ+oYUUshIiJvFieuPTTOdBJomhW02u8U4DlVMLTbMQ=;
	b=1sQEm33tfADnV56qszA1GP5ko96Nb3xDpXgPUoRokZu5DAzvZTmLqNke24NUZnJvur8i
	 Ap1qncIp8v4LWx+NEhXmPXqQaHHmBHo4udDKha+b6f4L3gM2ATBX95YpE6gmBU86ARwiA
	 p4VC205VRmAB/+IR9shF/T7ygvbC1cP0KFd0475a4o2raPlhfErol6aJiv0FsYZituPCM
	 j2zrsQmHDJHwlKgB4GTW6bxx+UL6DtLBGQt6P2meLsV4nixcnLvpk/uRgTPu/AAbB4zUl
	 /ED8Lu32NWGGNDSCNzxiLfqbnrEJe+o09xUuFNKVKwobu5cBXYCdAI2L7Hx7Ryqrbzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nLU8F/Ps";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC25A606A322;
	Wed, 16 Dec 2026 09:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLU8F/Ps
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EDCF1F00936;
	Wed, 16 Dec 2026 09:33:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413586;
	bh=TJ+oYUUshIiJvFieuPTTOdBJomhW02u8U4DlVMLTbMQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nLU8F/PsMO+AZU+hymbz9khlH6gvj4quh9bLgMzlOxNY4zxWKyNJY+vibMnFz6m1+
	 edO+fTUJ7nVy4J+CreOAZQQ+81nek5THwkxXS17HfhOwObry4+pSwqIadovf3OT5OZ
	 wtNiGqGpjf/SnarKEU2inYjy37zf8HG4supGPbQkbZin7r9HUAKXWdx1Scoe2zwyZZ
	 vhSfWqDPPfXEHh7b4z96TsouKlYcfCqn32/1vRCW53cAN6ihttrM77N46qQow9gKsE
	 a7Jle+UPLLJhlgFwohyWdCodhA74YgFZc/YM8j+I2uj0Pj9e+56Z7PUVOOMFVxg2Rj
	 2bQ9oKSMbwDDA==
Message-ID: <sashiko-outbox-272646@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] clk: mstar: Add SigmaStar SSD20xD CLKGEN driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216092127.1096401-3-angelo.compagnucci@gmail.com>
References: <20261216092127.1096401-1-angelo.compagnucci@gmail.com>
 <20261216092127.1096401-3-angelo.compagnucci@gmail.com>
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
Date: Wed, 16 Dec 2026 09:33:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: mstar: ssd20xd_clkgen_probe() unconditionally sets SPI
  mux enable bit
--

commit 7d48046bffdc053dfa25a49ee34fec8536284bf3
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

clk: mstar: Add SigmaStar SSD20xD CLKGEN driver

This commit adds a clock driver for the SigmaStar SSD201 and SSD202D
CLKGEN block, registering fixed dividers and composite mux/gate clocks
for peripherals including the SPI flash controller window.

> diff --git a/drivers/clk/mstar/clk-ssd20xd-clkgen.c b/drivers/clk/mstar/c=
lk-ssd20xd-clkgen.c
> new file mode 100644
> index 0000000000000..89409228aaf5a
> --- /dev/null
> +++ b/drivers/clk/mstar/clk-ssd20xd-clkgen.c
> @@ -0,0 +1,222 @@

[ ... ]

> +static int ssd20xd_clkgen_probe(struct platform_device *pdev)
> +{

[ ... ]

> +	/* Let the mux drive the SPI clock, as the register layout assumes */
> +	writel(readl(base + SSD20XD_SPI_REG) | SSD20XD_SPI_MUX_EN, base + SSD20=
XD_SPI_REG);

[Severity: Medium]
Can setting SSD20XD_SPI_MUX_EN unconditionally here switch a live 12 MHz
SPI clock onto an unconfigured or overclocked source?

When bit 5 is left clear by reset or the bootloader (such as when booting
from SD or eMMC), bits [4:2] are inactive and can hold 0 (216 MHz
MPLL_216) or an unused encoding (5..7).  Asserting bit 5 without gating
abruptly switches the SPI clock onto that source, risking overclocking.

Because SSD20XD_CLK_SPI omits the 12 MHz reference from its parents and
sets CLK_SET_RATE_NO_REPARENT, clk_set_rate() cannot reparent away from
that unintended clock later.  If ssd20xd_clkgen_probe() fails after this
write, SSD20XD_SPI_REG is also left mutated with bit 5 set.

Modeling bit 5 in the clock mux (for example as a two-stage mux or custom
mux ops covering bits [5:2] with the 12 MHz reference as a parent) would
preserve bootloader state and avoid mutating the register during probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216092127.1096=
401-1-angelo.compagnucci@gmail.com?part=3D2
