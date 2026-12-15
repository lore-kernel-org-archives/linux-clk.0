Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311614;
	b=k3OIFvZjIoa1AgFGByI0G2mYoDoOdgGJQ42ToN+M3SBypjLJyypx+QJfG8bk2BXXdYs/
	 gI4P2Dy50VALDuoirR3JACgFYJJL7T7xsQESBMOl+YPf+PqqzcfsBTgwAytgGO2+/cbbh
	 b+mxyb+cFxD2z5Y6LiVTWWgjyvRPlRdgGCHR+gGFAZ+e96Mb/psHP05/Mc7yluu+JnnUO
	 Fb2XEljLBrDg14Q7TXM3u9TR3uGoVJPrG/Z1EEKoTmzNBR5F96zHVNUdAxSvsHQC8p6p6
	 g7mRiKgEz2/Ltv6pZJKdy2L9heiwV4d7ucf70+QHzr28gHNU+MyzfYLs7o+WasxT61A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311614;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=X/meyPS3xp98nrqHw+eaY9CSvQ16KSp4SuV5ABzJ+9E=;
	b=KcJkBufQD6jewE5N3zgyLA7LzN3QiDpbsLP4uE8kiNww8RzdskMPUc8nmVLjk35iBHK8
	 TM0q6kd2Y5PuEHBVMDIxIBs4sX6YUxYB+G0UJqOkEsvC8egjrG7xjfUE3Rs1whGjMbdrs
	 IivpeCfMUIld3vqFmKNNjrDh9JWgk5aFJCc/0GqV5x8SgF9o2Ys2mhLqAq5XokEaJq9SF
	 bvEFNssIxt7uxKNB1RJUgl15CmpppK0b8siEcX7SLGNQdnyqytcWqSvELOL168ap/1Zp0
	 qPSt2A8kXmd7NWFhesv5iJN7Br+muQUjZA2cG7E4esyl9Z/grL9HjeMJOMA9/KbO/ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KuL55YKH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A67606A31D;
	Tue, 15 Dec 2026 05:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KuL55YKH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BAFC1F00936;
	Tue, 15 Dec 2026 05:13:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311614;
	bh=X/meyPS3xp98nrqHw+eaY9CSvQ16KSp4SuV5ABzJ+9E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KuL55YKHHKhInandKsrskMCYLKK+1AZIbJ4gkR1/zBol/Z1BhFfm2SoY9XbiEFW8B
	 Hx/i+pcoW47yAbP/8plu+9eZ9OxcvdMdEeLPcbIQZGsJHy+FyC0JGGhiAZ8fnw9ori
	 MASeOZOY3mxi8z8mEduI1JT4isV1T1DqoJWtDnaMI4jxb2NAKhW6LUgNEyo2Ihera6
	 ja9lDgFia/yL7LKSQaAo4o6CoTgUSLWHUbTR+pVSDoVbeLmigV/Hf9zWcKBQdzLRsH
	 fLWjlf4iMra8jiyDGeOXHNfEkzrOmmkX31bP+batmuw9KGyfWyzAUvDeL+k8+4ytXO
	 XiwgVv93Quusg==
Date: Tue, 15 Dec 2026 06:13:30 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Romain Perier <romain.perier@gmail.com>, 
	Rob Herring <robh@kernel.org>, Stephen Boyd <sboyd@kernel.org>, linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	Daniel Palmer <daniel@0x0f.com>, Conor Dooley <conor+dt@kernel.org>, 
	Russell King <linux@armlinux.org.uk>, linux-arm-kernel@lists.infradead.org, 
	Daniel Palmer <daniel@thingy.jp>
Subject: Re: [PATCH v3 1/9] dt-bindings: clock: mstar,msc313-cpupll: Fix
 #clock-cells
Message-ID: <20261215-portable-fluffy-narwhal-73abb6@quoll>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
 <20261211135837.1216279-2-angelo.compagnucci@gmail.com>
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
In-Reply-To: <20261211135837.1216279-2-angelo.compagnucci@gmail.com>


On Fri, 11 Dec 2026 14:58:29 +0100, Angelo Compagnucci wrote:
> From: Daniel Palmer <daniel@0x0f.com>
> 
> The CPU PLL has a single output, so #clock-cells should be 0.
> 
> The driver registers the output with of_clk_hw_simple_get(), which
> ignores the clock specifier. The cpupll node in mstar-v7.dtsi has used
> the value 0 since commit 6979b5fedb92 ("ARM: mstar: Add cpupll to base
> dtsi"), and its consumers reference it as <&cpupll>. Only the binding
> says 1, so dtbs_check warns on every MStar Armv7 board.
> 
> Changing the value breaks the binding but not any user of it:
> - every in-tree DT already uses 0;
> - a DT that followed the binding and used 1 still works, because the
>   driver ignores the cell.
> 
> Fixes: c952e5075de1 ("dt-bindings: clk: mstar msc313 cpupll binding description")
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
> 
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




