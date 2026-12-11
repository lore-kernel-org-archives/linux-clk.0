Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962106;
	b=fM5GrzaPxki0Afj/jumCrhpTgebpJ5DCym8X3KnlAb5cujRKRwKQX84nGnCXAqh3JXvi
	 2Ye1rim3oNM54YTl9sdDq9eXkmDdLsHk2ubdJ3+OQLmTUkAY863BZPJXRb1uaHlD5C01Z
	 7B/wpQPSTY5abQmQGFaTgrwemSeiQd6+eWvvgoCFDUfbGvH9inSzoySC64BUgeaOCQnPk
	 VNJ92ymPc300s0n/QjT3i3WB3a4Ap3BWrIW7wZ6WYnQuHFRx7IcU1CeU0+zgrNzCYucVB
	 dWjXd3UR4QjwvCbn0+QMSif6x1x4RKizZ5nNtFqGvpye2nQy3/78bLJOFIZH2Qrlspg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962106;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D+Pg7ccsw3rmoKBM4mO/mXZlcu01G9HL2B20loHHmgw=;
	b=t4UmaaWtynbTCvW9R9X1+1yz7nLD43/NQkcOUWBw4Uvvu4V9FsuFXnLaOCIBk32EEnCU
	 epcJKuTskL5PbOLNcfMhZicEHmzkWhZOM4AoKs/owgaEKfIlycfuwILo8Zq1npvZdzDsr
	 kBaqXrBqF6rVRsVSgED+578TOfHLD9+sGAtt1vmgNwjkMGfrvSqswAChWpYl9iuPf070E
	 tLT1GKLxPunmg7rC1JugOgupyjK+9GDEv2GDA25mG5ogGNUaxTrpmHFnq7eOYMtNGAzhu
	 0Vs3Z+M4X9oWy4KvBcCsjKfeb54m2JG76FMlQQbzfAZApeCZJf9bGZlvGpKPZI2HzqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsajrLTQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F7E606A31A;
	Fri, 11 Dec 2026 04:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsajrLTQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A712F1F00A04;
	Fri, 11 Dec 2026 04:08:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962105;
	bh=D+Pg7ccsw3rmoKBM4mO/mXZlcu01G9HL2B20loHHmgw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jsajrLTQuZB8dBdUGK4G9jkbPxnQz0vEfb77kpGkss7jWfoft0EfH6itZmZIt3zCY
	 DLlLYalAqv73UWthwQTb1FzzHPY7tPcroVf1LPI9ktDI3mq96oFZjZgRkoxFJGVFag
	 Bf1RTnXTzmGNDcWhDRi+vW1PKqhLMleTAxC8ncMbZuJhKSmH7yVzsx5lr9cNLtbNpd
	 LYPWmRQ/9bCidqAkSFqRRDdSEq9hIfQ6VGlTNfONVHDDW4pPdf8dcZ5+e1WIaOjTXC
	 xIFVhUKo4PZpSlO7MRKRGLN/jqpy5d99SqvC8ofg2N1YwG9OLDzL4fzWGW1aASovFm
	 9B5PdIldkL5gA==
Message-ID: <sashiko-outbox-262549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 5/6] clk: siflower: Add SF19A2890 peripheral clock
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-sf19a2890-sysm-v7-5-5a360dda8091@telaak.dev>
References: <20261210-sf19a2890-sysm-v7-0-5a360dda8091@telaak.dev>
 <20261210-sf19a2890-sysm-v7-5-5a360dda8091@telaak.dev>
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
Date: Fri, 11 Dec 2026 04:08:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: siflower: unused select RESET_CONTROLLER in Kconfig
--

commit a5061cc0e35dcf27696e0301ee684429f5bb6bb6
Author: Joseph Telaak <joseph@telaak.dev>

clk: siflower: Add SF19A2890 peripheral clock driver

This commit adds the peripheral clock manager driver for the Siflower
SF19A2890, managing peripheral clock gates and bus output enable while
spawning an auxiliary device for the reset driver.

Link: https://github.com/981213/linux/commit/37c81bebaf54

> diff --git a/drivers/clk/siflower/Kconfig b/drivers/clk/siflower/Kconfig
> index ad1b04b4bb9b2..590f266ca68d6
> --- a/drivers/clk/siflower/Kconfig
> +++ b/drivers/clk/siflower/Kconfig
> @@ -9,3 +9,16 @@ config CLK_SF19A2890
>  	  and the muxes and dividers that feed the CPU, the buses and the
>  	  peripherals. The GIC timer runs from the CPU clock, so a kernel
>  	  for this SoC needs it built in.
> +
> +config CLK_SF19A2890_PERIPHCRM
> +	bool "Clock driver for Siflower SF19A2890 peripherals"
> +	depends on MACH_SIFLOWER_MIPS || COMPILE_TEST
> +	default MACH_SIFLOWER_MIPS
> +	select AUXILIARY_BUS
> +	select REGMAP_MMIO
> +	select RESET_CONTROLLER

[Severity: Low]
Is select RESET_CONTROLLER needed here?  clk-sf19a2890-periphcrm.c does
not call any reset subsystem APIs and only creates an auxiliary device
for the separate reset driver.

RESET_CONTROLLER is a user-visible menuconfig option (intended to be
enabled by platforms via ARCH_HAS_RESET_CONTROLLER), so selecting it here
unconditionally forces it on and prevents users from disabling it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-sf19a2890-=
sysm-v7-0-5a360dda8091@telaak.dev?part=3D5
