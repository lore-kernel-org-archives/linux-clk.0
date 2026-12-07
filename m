Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660517;
	b=GaE+Lf3EZE1Jg7NLFcPSJrjUAVgwvyGjeEaJPLinxXkMIiraQHyz/KXL32XrrmByk8b3
	 pSTtZX2u9KyryiN3rLHGdpN24W6/qIyR9S3NW4mjQGHNXzwdv5kMWXYNx2EDTaVPX5y5K
	 6Xn5bSWrktJYEQbB9ZnTZ+XKa3eevEGlRwieKkpc7JukOhcNVJafPOHjMPWrqn0dHoNT7
	 ymrxsl43Z8Ob3XLINWKq2c80mRwlcuV0HTQ1M/6r7bsfsniq+oRC627tEIVMxsUljsKac
	 yqmd+vtYoPpe3QPqsbq2rqC54PqD9I59+iGu11aaecWK8mD+TWWUeQG+JbXruj+AGkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660517;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=CPgZXnvClCgJWsvSQREY6UqGrF3LenswKBnnyO7d96Q=;
	b=DyU8ZvKw3+a/3Xvii4hXnVwNflmYShKDxG7xjEiDBGVQsle6YjE3IGRGkD3BrcbjEG5W
	 pDFjSwhEfIrMCj0sXoEP82VhPGqvRC2+3xvbXZ/99rnPXK4Uu7cdmmqA631rAsjOraPLs
	 Z3NI0eBJIEWPc0em3ERpegnMfDyKA69ohgu5Dwp4J7nklAJiuo26dSAj1RJ6KM34CpY3q
	 GQfAkADFfkQ5KwcDmYNH4YmsxPJr8K8WAbg8aXZu171KEv8uHq6bry6ZbJ7Wr4MTnFYTL
	 9qyZEjYNP/v5qsjGJpPH9sJUxH7BMebSWTW0vO8Zzxz8FZqvfBCpUTl37vMgDExISBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaZczrBU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D39606A321;
	Mon,  7 Dec 2026 16:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaZczrBU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 157951F0093B;
	Mon,  7 Dec 2026 16:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660517;
	bh=CPgZXnvClCgJWsvSQREY6UqGrF3LenswKBnnyO7d96Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IaZczrBUvW/6GxiE08bvMtvAR2JKMpPu6erEDupUH1ebGQJ4cuubKndSF5/M7LOEx
	 ydTIRx7EGxgb0JCz5lb6x+TVLWT1vqBsjSZKBceAytmgPWrGP5TahdVULg+zAIqBxB
	 NGEEjR6Ko6W6eD8iDy0miH5352ixB4eZUA+Xd59qnv13oTtHZil+ronbT8uBlz1+iO
	 zQWpdM4JOoOMERbHNULKIPwreZHCEQcGaL+cGCqsveiONnt0Fc8M4TXpIzKE5BR9Ws
	 p3JnnJznq5CHJmPEJGbuxyduwdguFFEHX1ryyKj1po8470JVsUNYPlhIPs6bY23cwl
	 4/2w1HfHCliSg==
Date: Mon, 7 Dec 2026 11:21:54 -0500
From: Brian Masney <masneyb@kernel.org>
To: Geert Uytterhoeven <geert@kernel.org>
Cc: Michael Turquette <mturquette@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [GIT PULL] clk: renesas: Updates for v7.5 (take two)
Message-ID: <axbdIoAoT1eIzimV@x1g10>
References: <cover.1796654143.git.geert+renesas@glider.be>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <cover.1796654143.git.geert+renesas@glider.be>
User-Agent: Mutt/2.4.3 (2026-10-09)

On Mon, Dec 07, 2026 at 03:59:00PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> 	Hi Stephen, Brian, Jérome,
> 
> The following changes since commit 63d68515ade81cf78d67206da7b4c906155b62b8:
> 
>   Merge tag 'v7.4-rc2' into renesas-clk-for-v7.5 (2026-12-03 16:41:07 +0100)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-drivers.git tags/renesas-clk-for-v7.5-tag2
> 
> for you to fetch changes up to 10ce7c0efb1374a7f6b0cf13c0375ed353ca3d60:
> 
>   clk: renesas: Convert to of_dev_clk_get_from_provider() (2026-12-03 17:09:01 +0100)
> 
> ----------------------------------------------------------------
> clk: renesas: Updates for v7.5 (take two)
> 
>   - Add SCMI remapping support to the R-Car X5H Clock Pulse Generator
>     (CPG) driver,
>   - Remove unused clk.dev,
>   - Add and use of_dev_clk_get_from_provider() in the Renesas clock
>     drivers,
>   - Miscellaneous fixes and improvements.
> 
> Thanks for pulling!

Pulled into clk-next

Brian
