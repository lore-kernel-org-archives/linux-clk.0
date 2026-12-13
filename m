Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161873;
	b=3LOXrxLvFkmRPzmhSVx2dnJ4Rgkpu0XUHNAfIl+spIyT/Ouy+BcVOWLUEPmuCEMEddhN
	 jCj6aycCJcMHW3/68c8ZZ7+zhpSzV7NNCOeI98hBM7jREztsUeDI8XUXY5j67CqceM0Nv
	 cg5CMsB+Y9M/btrwHNo+1V/9bvqOEZduaN/oGFZhUvk15xrTTWsPgZY8DE25BVuDFTqsd
	 Uv1DrH5dH7bvBv4BD835pjmCR6NMZkODVPiAF3BYlNUkpABz3lKYJD+lpX4hNpo0Le3mN
	 KlmEL2wSIpXc9TamcbkA2q3oK4lU4dKF92uhaec+mfHfMJE4fiRWUZL2ytG6LR6/ZOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161873;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rn2qQHk7JiYF7iQa/Gjgkzj7p0AjH1zC0VQ1vHgHauc=;
	b=AaHSSq034Pq6gC1csFaWkhrJg3abps+lMDwZKjx/mPWvTIHKxvQYCNa178yfyifU3ZaA
	 Epd5idDHXQX44CRP6oo4tiz12Nh6pk0Nwz8bnIJIlVbngPJuJDJBwsXBIxslOHyjcnflv
	 H+ESinQPPeFLth/kO1IvVuS+EFY5iHzTzYOnyHU1td5KKZgLJDTa0dUdlAG0BnAjQRmwB
	 qR7G6Wuvj7gs0CImriWP4wDYvll1VAd0DCuXwJMic3AhzYA8vk4YLUqyHMeJ+oG0jLOeU
	 UdWwPB2DxMY0Nmql/RsU5O35yzYDtCelIg5BfWyDsT3qG5j9DaJJdzxgHhWyrQOo9og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LjggbMfs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E11606A31D;
	Sun, 13 Dec 2026 11:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LjggbMfs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B004A1F00936;
	Sun, 13 Dec 2026 11:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161873;
	bh=rn2qQHk7JiYF7iQa/Gjgkzj7p0AjH1zC0VQ1vHgHauc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LjggbMfsZ48M0U0hyBNDKSTZVM33qXnimf1wP3cWSByAfm6G8rZy7Rfovrs2sO5rL
	 0m75cURkUNlp4dsSfDmAEZZukBTywCldiEi4w/38j/FkJnfv5WAsBwR3wAiwDgsR1Q
	 AaL8Hx3NQjAcVG35yY6QHI/z+LH8imIyh/v5y7BsjMaPyrcO4SvP1BjbmZ9TbErDgx
	 P17AfdukQhe2huv8O8vJ2j3c5vxMFm6RODyen02aRXfjzs9UUwNUfBa+zP94F2muWO
	 PW98LiZYPBhQoRrquzYQHZwMsDabk1iqjDIJczRJiUepTheb7h103z0DbI4NE0H8Pa
	 xSQycUctLrR/Q==
Message-ID: <sashiko-outbox-266704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/10] clk: meson: t7: add a rate table to the PCIe
 PLL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261213112510.961141-10-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
 <20261213112510.961141-10-tanure@linux.com>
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
Date: Sun, 13 Dec 2026 11:37:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: meson: t7: missing Fixes tag for t7_pcie_pll_dco rate table
  fix
--

commit f9d26e009a133d8b4f65e521d9893c3b1a68e8ef
Author: Lucas Tanure <tanure@linux.com>

> clk: meson: t7: add a rate table to the PCIe PLL
>
> The PCIe PLL of the Amlogic T7 has no list of the rates it supports,
> so every request to set its rate, or the rate of a clock below it,
> fails. A device tree that asks for the 100MHz PCIe reference clock
> with assigned-clock-rates gets an error in the boot log when the
> bootloader left the PLL at another rate. When the PLL is off at boot,
> the request is ignored without a message.
>
> The PLL runs at a single setting, written when it is enabled.
> Describe that setting, as the G12A PCIe PLL does.
>
> Signed-off-by: Lucas Tanure <tanure@linux.com>

[Severity: Low]
This fixes the missing rate table on t7_pcie_pll_dco.  Should this
include:

  Fixes: 140f074c3127 ("clk: meson: t7: add support for the T7 SoC PLL cloc=
k")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213112510.9611=
41-1-tanure@linux.com?part=3D9
