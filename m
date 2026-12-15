Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311770;
	b=tX/s+rN/i9qia5byjmgHUnfNTNRRgJQYE8gj/1GqmAeCpZP9JNWZLZ/baCTahKcSgKU6
	 45rl4phYZxd7gh7RhzYMeT2hFzOu96sMHLK/eH2ew12J8WUgtK/mroEJWC3e4fbR8DKw4
	 fll2IdShYMmyJyWVbck2220du8XXqkBokRsX3BXO+vXotm2l/hGML8Hx6j/e2kkDjvaeq
	 Sopwd1zklt1Er71FyPSBS4AxdmkpNDtGA324vZ3WY30Is92vJoy22n3qLbQpLDGOxNtMR
	 J9BB8q8jiqt9LbYgsCkGHMKrBHFc4ph7HN2+Sc/W+dIMCaaRDe//HCsdpTzlHHIAW8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311770;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=O1UVzPjL0HHWXokMphsE7xHrkGEsKpQZe5vPJm6fk9A=;
	b=3zSDDM2H1X+vnnN8qdeRC3pHIgONwJCBBEhQWHG+MNPMDHIxOHXNL+TQDt4Z+nkKWKwN
	 572s9ER+Ztr2NC57iyegFX3WxwtFVLawK6UK3+UO0iwgn+j56z/Vyqkft6ZWLi1LL50ZM
	 WwXS8xbS8MMpnypbGvsLjvj9zHRmwqykClnV3IV1Kadla5132RhGMhS8oMWXZi9FhTuLo
	 td3zfu2A2VgHEmJPJGy1hN82vPA5wFGEo3vrAo9h8QW819shxZOpkiSdZ2kOpZgkqL0G3
	 t0//gjA6rsjsg8nCMvYRlYDSjI3rlJdqx+4Uir6eSu94ji8BBbrwGgeeGsB7tgwitRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYkkefdW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CF6606A31D;
	Tue, 15 Dec 2026 05:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYkkefdW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9222B1F00936;
	Tue, 15 Dec 2026 05:16:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311770;
	bh=O1UVzPjL0HHWXokMphsE7xHrkGEsKpQZe5vPJm6fk9A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KYkkefdWr9lwpuc8brXJQyXtE5U6XAgQFKHrysPm/5wGcA67MelFiII9JT1NITzXL
	 waeEbYSoCHgmm7iR4Kq3ypfhgkGldCiYwvkkbAAVia4ofFrVsZB6DyrZIRP7GmMMaV
	 rjTy0h4+ik893rvZAo751ZjWTL8wiVb4XdcgMmO/a8IhAfU7+CwYEP4cpHGKytPv7S
	 aHP7nzXgJaRUwfpKiz+BuRFlwBIulw1vYKKYjIBrjMY51EhtH+JLDWMzVjBIth0uXv
	 Lnhyem8rHvxRxSRDLngKR1jQREIDZhM2CESoNGte198PhtF40q5RlkRx7HvImB5CZM
	 lCjZCl68j4Kkg==
Date: Tue, 15 Dec 2026 06:16:07 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Rob Herring <robh@kernel.org>, 
	Romain Perier <romain.perier@gmail.com>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	Stephen Boyd <sboyd@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	linux-kernel@vger.kernel.org, Brian Masney <bmasney+clk@redhat.com>, 
	Daniel Palmer <daniel@thingy.jp>, Daniel Palmer <daniel@0x0f.com>, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 9/9] ARM: multi_v7_defconfig: Enable MStar/SigmaStar
 Armv7 SoCs
Message-ID: <20261215-rousing-gleaming-saluki-69c5b0@quoll>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
 <20261211135837.1216279-10-angelo.compagnucci@gmail.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211135837.1216279-10-angelo.compagnucci@gmail.com>


On Fri, 11 Dec 2026 14:58:37 +0100, Angelo Compagnucci wrote:
> Enable the MStar/SigmaStar Armv7 SoCs, like the SSD202D. Mainline
> supports several boards with them, like the BreadBee, the M5Stack
> UnitV2, the Miyoo Mini and the Wireless Tag IDO-SBC2D06-V1B.
> 
> ARCH_MSTARV7 selects the interrupt controller and the MPLL clock
> drivers, and the CPU PLL, GPIO and RTC drivers default to it. Also
> enable the watchdog driver, which has no default.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
>  arch/arm/configs/multi_v7_defconfig | 2 ++
>  1 file changed, 2 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




