Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141790;
	b=scGsjV8wJVKqUx75VusJEOY6HfGCCsEP/Y2kj8N5H+N27XXlyqDcTlvWxigZe8jshveG
	 RvJYjWVmN4jKkkfjrgwSOt+0y5NV5DTa1iTGaw4I21LIzO/y6HpUF5V+yzDMgw4xQN+ld
	 adTAJ6piE/gtZQme7KSHCUWW+XVcI8G0+oOgrGZzdxxvx/Yupe7Y9Sx/yFu70Oayq9HmP
	 4/raaCR8gVdRyNtBC9kr3yk0KHZiXJdtfJZRL9/msFUgAWeooHiJ1J+um8JB/hsZm/dtq
	 qTp1KJhl4ze80q2aCBVvSw1ySCVEaClFDcFUL/UVydVAUFy5+sdmNW9UsMqtHD5Ne4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141790;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=y+FsH2WoUFLARVfmb/1Ny10RSa/6T9xlEthJgbyzzVs=;
	b=WpCgZHnfhcgdtbtXHJ5+rI7r0lCvof/jXPnrY1PYbH6wbdS2Xzxw2ov3NQdvzxDqa4il
	 1ZzcxWam81/sevjI3XAfPdw03zXh9p4WkSV7e2RPVFMvLwxYDI3HojMPTadWe8kByNp26
	 1oT9SZ/SQ0baZWklZZ46oKRMGu4GD9rpHaOZaqA2Y12daKAAeDFBdmK2jVJVLBHm2D6Q9
	 LNs4H93bP/Qla0tmulVHl8Gab5zXuGXGZLMMmKh/bLl13WImduoOsE9G+B4vpwjkJFGR6
	 YKZQLDpxFtreMw6XUn2Y5zbT+XCQm+Sd/BbgVjivedve3aVnd6UOHAg3nuwKN0YO8RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CpPpcncm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D003606A31A;
	Tue,  1 Dec 2026 16:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CpPpcncm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC01C1F000C1;
	Tue,  1 Dec 2026 16:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796141790;
	bh=y+FsH2WoUFLARVfmb/1Ny10RSa/6T9xlEthJgbyzzVs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CpPpcncmSzMbAbIMC0i0uyzHj33mRseNanUI3YwveB8gXaGoJgq0VjZXeXfWQOAjh
	 YEK3w3nCfKBb98AlCVY7XnVmJSpjGSAOw+TDGMlDj4WtCAsAzwCzdnOc5ih18c260/
	 HLmji2OONlWWNftJFDnZInj+NUFHZoOzpIoTT4t/l9CgqdcOoMj9YlmtNM4o+Dinus
	 jxc/05POgTWBkHqEGIdAm2OcGSiI29IqGAI8uR3eMMvP5Q8XSVtVO0KVrgzXlppvMO
	 Th9w/Md3JYmJNzc6OLp3sV1XDEBWKPHU9XF+hvugZuyDeoHHvgga8ki0afqT6kco+4
	 76Rlli0yz/07Q==
Message-ID: <sashiko-outbox-243665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] reset: toshiba: introduce a TC9564 reset driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Elder" <elder@riscstar.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201160810.2422466-4-elder@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-4-elder@riscstar.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 16:16:29 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] reset: tc9564: missing select AUXILIARY_BUS in Kconfig causes
  link failure
--

commit ddbbc3eed2e024c35658a17b6bfba3123a686580
Author: Alex Elder <elder@kernel.org>

reset: toshiba: introduce a TC9564 reset driver

This commit introduces an auxiliary device driver for the Toshiba TC9564
reset controller and adds its Kconfig and Makefile entries.

> diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
> index 673bca1e594e0..fe46877ea1cda 100644
> --- a/drivers/reset/Kconfig
> +++ b/drivers/reset/Kconfig
> @@ -369,6 +369,13 @@ config RESET_SUNXI
>  	help
>  	  This enables the reset driver for Allwinner SoCs.
> =20
> +config RESET_TC9564
> +	tristate "Toshiba TC9564 reset controller driver"
> +	help
> +	  This enables support for the reset controller embedded in the
> +	  Toshiba TC9564 SoC.  The device is created by the TC9564 clock
> +	  controller driver as an auxiliary device.
> +

[Severity: Medium]
Should RESET_TC9564 select AUXILIARY_BUS?

reset-tc9564.c uses module_auxiliary_driver(), so enabling RESET_TC9564
without another symbol selecting AUXILIARY_BUS fails to link with
undefined references to __auxiliary_driver_register() and
auxiliary_driver_unregister().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201160810.2422=
466-1-elder@riscstar.com?part=3D3
