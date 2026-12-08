Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748920;
	b=FJX3Q0v2QvmSDR0cTOVTeffBFkgOqEeWcpFTYvAnxmufgOZo3GjdZpBaPhj2RkrbV+6Y
	 KNIVIofevKceqFPqTotUoF6Z6tyIFSgp2SFTdRd16BT9fPsJx+9M9uOvfYd8YXtBmggK2
	 Nupl9u/ltEz93RYbvjfGRoO9u6YqwJiKt3DXTYKegeTFmxbS55AhL+qEyViJ6DjU81Rol
	 LlP+5mhgUS+dfWP6CxYq5VC4xPjyX334oN53S1J+lJIvppG40TjnfWV2u9dM/1jggIryh
	 BJqqrfIn3cy8oQeA4oXgu3s1fYQUFiiTR+R9BlC+rolLrms2Y7wZ9ONS5R7K+nXVltw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748920;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EUDnEZlO7Oy/lcCWqw4zlZEh8pPky2z4r4v5Zr9M83E=;
	b=MpTVpEW9g7PaIAmRqno6Up/f7Vd57NAYnAJgyfeXXhQ7TPG0vQl+r9BKSekYNymsypLQ
	 yU6dVbTds9HCtTXnk8lZTEorvd0cEZJZdtSOu6fPbO+pKKb9zpBuFl1gLd5n+jMDYPoBq
	 ujWBrSwrPQvk//sww1lc66cufHwNfCHMstbs3kqabO+FI25tCJ/PijisWh6ifSOXdMigJ
	 t3b9ICcajucAuJt33rae0XP0I3aC/JbNpo7ByBDeyVs26GcPoj4y58W92dP7fHkRliiUM
	 KphUwT7sUFprZvvSGsqRTxnlIUiGlIYgL5INJQ2DNP3gA3Kz6vb8s9wCBvuzZiASJFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZwQjaMm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E13606A31D;
	Tue,  8 Dec 2026 16:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZwQjaMm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 904C31F00936;
	Tue,  8 Dec 2026 16:55:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748919;
	bh=EUDnEZlO7Oy/lcCWqw4zlZEh8pPky2z4r4v5Zr9M83E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VZwQjaMmw6pZgxOPxr9Rd/FCS/CcVxPgMTXeqKllAwfGJiRkS8lbzwsoXz0HuEbUj
	 stZkrlfN/wI+DLAu+eoeNnO5+OKsa0c7vh4S4gZzb01gu+fzyKguQrQTyYnjIwd6gb
	 ejfSaCaeoF/UEb894+byVPCafO2ob/dZKXHsQ7e0pGKiyqaOrNZanGDJWSso0XPmsf
	 nqeYkuQhU7m4xFR6wraVQ8Rw2fFreOcwzK92Zu0Zs/R5WJp6s4tfa9SAhOCPRPi4MO
	 o0rSOZm217/1dsc3mS9/PdRDhe+aPHJ9yXRpIPT2/mJ1HbD9VsvdElc4ezx9dXUNVE
	 C5Hx7g4iWW3ug==
Date: Tue, 8 Dec 2026 10:55:17 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Rajeev.kumar@airoha.com, upstream@airoha.com,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Felix Fietkau <nbd@nbd.name>, lei.dong@airoha.com,
	devicetree@vger.kernel.org, Brian Masney <bmasney+clk@redhat.com>,
	zhengping.zhang@airoha.com,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Vitaliy Sochnev <sochnev.v.74@gmail.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>, Linqi.zhang@airoha.com,
	linux-clk@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Weifeng.xu@airoha.com, linux-kernel@vger.kernel.org,
	Christian Marangi <ansuelsmth@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v2 2/5] dt-bindings: clock: airoha: add AN7589
Message-ID: <179674891698.946710.4740091548985241039.robh@kernel.org>
References: <20261201193657.3072138-1-john@phrozen.org>
 <20261201193657.3072138-3-john@phrozen.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201193657.3072138-3-john@phrozen.org>


On Tue, 01 Dec 2026 20:36:54 +0100, John Crispin wrote:
> Add the AN7589 SCU. Like the AN7583 it has a single register range and
> needs the chip SCU phandle, but it has no serdes PHY. So only require
> '#phy-cells' on the AN7583 and forbid it on the AN7589.
> 
> Add the eight new clock IDs after the AN7583 MDIO clocks and a reset
> header for reset control registers 2, 1 and 3. The layout is close to
> the EN7581 one but not identical. Most notably bits 3 to 5 of register
> 2 are UART3, HSUART and HSUART2 on this SoC. Reserved bits get no ID.
> 
> The PERST outputs in PCIC are left out for now, nothing uses them.
> 
> Signed-off-by: John Crispin <john@phrozen.org>
> ---
> v2:
> - rebased on the applied AN7583 series
> - reworked the reset header, a few names and bits changed
> - the AN7589 gets its own rule forbidding #phy-cells
> 
>  .../bindings/clock/airoha,en7523-scu.yaml     | 22 ++++-
>  include/dt-bindings/clock/en7523-clk.h        |  9 ++
>  .../dt-bindings/reset/airoha,an7589-reset.h   | 88 +++++++++++++++++++
>  3 files changed, 117 insertions(+), 2 deletions(-)
>  create mode 100644 include/dt-bindings/reset/airoha,an7589-reset.h
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

