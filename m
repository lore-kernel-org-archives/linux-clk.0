Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142401;
	b=2MlekkWVcQgAvmhjtpwEh/GZd8iI3F2QxdZb2lKKk5hURQpuDjPfGE92Cxqwv8ZBXfPf
	 B5w2roq/TCix/eJG0+f1sA34eRH7ry0mNbC5TxVBZbgeFyi1tlVhfZMiPCw5AkHIUyF64
	 0hEgcLUoL3Sj5u5p0PZbTIGFuDxOJqPWmK/QvZ+8ByGqEwv0Bc1zLQj4uJKwWhunTv2yw
	 Tj5t3C/qVEy/aYW+h0mG9A4IBognEz500KYWLDiivhJH8cLGnxx8IdsSWlrOpPV3rLLZu
	 joE4G1g6sRRGzTruTeDaTQV/jI1QiIkTeIdqyq+vj/MUCfHtV151bV25tfOCBCfXkKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142401;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 User-Agent;
	bh=76q1Leges2te+tmK6iwXPA1jt3YkAxLTBVH+/47O0Bw=;
	b=rpVnqCCOcOSu/Qb1IueIzVcAITE3OXWIHy0gCpYb0iqcZJ2Q2GruRn4dZ6RZO6umD7Np
	 YrPdCTOeeU3nd3Xc+tC5R7x2RJ7Ht/Q6D/vm997hQXJmlmxMR303yng8gXY7+0Kzej7Uu
	 Q/mNRB3EhoGku+lUPKCEqyxaEwTUhj6/fL8q/G6DEEOHb/oRCpQzp8hU1K23gixALLcxH
	 42cP5G4inhdMaKBs6SXKC7zG1Fx4Yem0IENjCBHzomz6NUFawlAtFR7zugAj0l7oNgn9G
	 aexX3Ogt2mWnAwaChqlCwHzTX+arNYnDR7fievvkj+kK4DJx0yRmrpNVk4oEOrnPtCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cb2d2ShU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F59606A33B;
	Tue,  1 Dec 2026 16:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cb2d2ShU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7467E1F00893;
	Tue,  1 Dec 2026 16:26:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142401;
	bh=76q1Leges2te+tmK6iwXPA1jt3YkAxLTBVH+/47O0Bw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cb2d2ShUUZ+hz+r8uWRI1uRwZ7/JCd4ZU7U9OcoIHBIUj/Tcp5uU63IBrdR1wmlPW
	 m1dYlWUKFfPiqnc9IzuTNldv6b+yfVFq2/xYTqAMV7CiE+lNA+zIw/YZpsKLoelGm+
	 VwlGOEGTGCQA5//K1a+D38sQJgwGbIH/DQQ5xENPPwT/4Tow4RbAzStaqo43KZLo09
	 TmJXi1aHSvOIg1pianLI3kF8Vty1hZlFthCORVuYo7VKb3mU0kCf+Ge/+f30bkCOk2
	 9yzIhzUEexhozki3kNAdZmRvwdeMamaz3yi6NXeWcTercHL6h6MN9iiTS1SO6MUW5o
	 4NNIoIeGoDJhQ==
Date: Tue, 1 Dec 2026 11:26:30 -0500
From: Brian Masney <masneyb@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Vitaliy Sochnev <sochnev.v.74@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>,
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org, lei.dong@airoha.com,
	Linqi.zhang@airoha.com, Rajeev.kumar@airoha.com,
	upstream@airoha.com, Weifeng.xu@airoha.com,
	zhengping.zhang@airoha.com
Subject: Re: [PATCH 0/6] clk: en7523: add support for Airoha AN7589
Message-ID: <aw71NgK5pSoAOWl1@x1g10>
References: <20261124101220.3888170-1-john@phrozen.org>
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
In-Reply-To: <20261124101220.3888170-1-john@phrozen.org>
User-Agent: Mutt/2.4.3 (2026-10-09)

On Tue, Nov 24, 2026 at 11:12:14AM +0100, John Crispin wrote:
> The Airoha AN7589 SCU is the EN7581 one with wider mux fields, new
> base rate tables, new clocks and a third reset bank. This series adds
> its clocks and resets to the en7523 driver.
> 
> Patch 1 adds the compatible of the AN7589 chip SCU. Patch 2 adds the
> binding of the clock controller, the clock IDs and the reset header.
> Patch 3 lets a SoC have fewer clock descriptors than clock IDs, which
> the AN7589 needs because it has no GSW clock. Patch 4 adds the AN7589
> clocks and resets.
> 
> Patches 5 and 6 are for the MDIO controllers, which live in the SCU
> register space and are children of the clock controller node. Patch 5
> allows the child nodes in the binding and patch 6 creates their
> devices. The AN7583 MDIO controllers use the same path.
> 
> The series depends on the series "clk: add support for Airoha AN7583
> clock" v15 [1]. That series makes #phy-cells required for the AN7583.
> The AN7589 provides no serdes PHY, so patch 2 moves this requirement
> into a rule for the AN7583 alone.
> 
> [1] https://lore.kernel.org/r/20261121212738.170775-1-ansuelsmth@gmail.com

I applied the Airoha AN7583 series and this patch set no longer applies.
Please post an updated series that applies cleanly.

I didn't do any kind of review yet of the series. If you use a LLM, then
you can grab the clk.md file that I posted [1] and use that to do some
additional checks on your patch set.

[1] https://github.com/masoncl/review-prompts/pull/123

Brian
