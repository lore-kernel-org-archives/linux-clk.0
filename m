Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149701;
	b=xRmkpIYKZpNgA2N7Rr0OFiY+84du6tVEfxH2L1IhdzU3jwy6LCnSoF5Yqhz5zyfUrW47
	 L1IbA4QArQwFNGEme6z53EcqejPfWzIgjfpjWk3IVmb6/ouF3ONE9T/4LSiVckWcUU9eJ
	 EFzA1XBgKdIyMhgOav6TIXPj2IJExesYDNg9ygDd5NlB1M2x+Lb+vSMeFuFGvprLmj/5A
	 qLgAfQ8MMaP1v0MGEbyXgGhz3XENMmAvgB8VFHZwLDR1dCsKi5PKKMuKdNUKgBvXRP4DM
	 fNoqGnCKktF82ja1xVl2/hL726mE8ptPFxGaId52SeP53X009lrSQ82pLUCLv1BjHVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149701;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=vQAh5rvV+VyWcRwEpgp53VcZSfo8U84EoL9P88UqFB8=;
	b=0mumH8Wso1lSPNTrEiHc6LWAov5kvSdKvh8TsTCzTqED36A6O3hFDxpf2IPZv35pGai8
	 w0umEwP9vFaXSIArkw8GKXs88PBQctcG1Q3iAa72fmYolMb11R283x9vy3aLeDnkEH6U+
	 FuVPUaLZQsXX0lyecsnq2/6leED59Upne5BckzTpd1yZhCiFhddT224ZjmnTfe5RGw18R
	 lH16RwO8aX14mnPK2T6iYhK0xruElyCiYj9TO/aKV1mtTtFsXnq1FlzDrBnpYl7EZ32h6
	 s/jVii9gEdv4vwOUwBIe3lQgTtfZGbuHfz+w9L4K14lL2KMiWwKSDI8wqTCyHN2z0XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeIxd8dy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9B6606A320;
	Tue,  1 Dec 2026 18:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeIxd8dy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 012A31F00893;
	Tue,  1 Dec 2026 18:28:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796149700;
	bh=vQAh5rvV+VyWcRwEpgp53VcZSfo8U84EoL9P88UqFB8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=aeIxd8dyy97pPTUT1eY9T5EobCGOzXZ58QjeUMT84rRzwnJ0e6MIA6v5mH2Gvb+ZX
	 YTYo+G26nIIdydFPOJ7z3O8H2IK3WY53k4NISg+EFG8zH3EgQU/YnV+8KVyM+lMBhD
	 dg3O+0SP0ApMQSICTBTCmSbqyrEIDQhi/odEwHYWVC/ixNxTARe1FzJj0E+xXduGVQ
	 V4gmjxvnwq2aNNwArG9xjKqzhnZOVkkESQkFoCpDBSa8y9ml+0wJ+naNlpOtJSYKbH
	 vnxzQ8T34F5SIaTxDu/a6TqEvbBDEai63bRoApWlZt6xXXcsxgByzagfpIjyD9yAPC
	 NNzo7wDgghGMA==
From: Thomas Gleixner <tglx@kernel.org>
To: Jelly Jia <Jelly.Jia@cixtech.com>, vkoul@kernel.org,
 Frank.Li@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, robin.murphy@arm.com, sboyd@kernel.org,
 bmasney+clk@redhat.com, jbrunet+clk@baylibre.com
Cc: devicetree@vger.kernel.org, cix-kernel-upstream@cixtech.com,
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Jelly.Jia@cixtech.com,
 linux-clk@vger.kernel.org, joakim.zhang@cixtech.com, radu@rendec.net
Subject: Re: [PATCH v5 2/6] irqchip: Add the Sky1 AUDSS auxiliary interrupt
 controller
In-Reply-To: <20261120053529.371923-3-Jelly.Jia@cixtech.com>
References: <20261120053529.371923-1-Jelly.Jia@cixtech.com>
 <20261120053529.371923-3-Jelly.Jia@cixtech.com>
Date: Tue, 01 Dec 2026 19:28:17 +0100
Message-ID: <87ecc0q2im.ffs@fw13>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Fri, Nov 20 2026 at 13:35, Jelly Jia wrote:
> The AUDSS CRU gates eight DMA channel interrupts onto a shared parent line.
> Implement its irqchip, domain and chained handler in an auxiliary driver
> under drivers/irqchip rather than the clock subsystem.
>
> Reuse the parent CRU regmap and firmware node. Retain level/polled child
> flow, explicit disable masking, mapping disposal and powered teardown. Keep
> clock/reset control in the parent. Coordinate the parent IRQ's quiescing
> with runtime PM and noirq system sleep, keeping sleepable power management
> out of hard IRQ callbacks.

My comments on V4 still apply.
