Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004712;
	b=R4/DJhRqnmQvunIxdxr4ivGElkPPrb+5hzMil2U3rB4D8aDf7Ht6gI2kXF68rJa+DV2b
	 MLUeEiim2b1SYgib5GjOKJqDKSGpvdYVk7T9tD+nWuyt/NmKJa1L43JJRB6X8nIa4j3xS
	 dGQCXudKJRjKqVIOFd7miupIRp0A7Rz3dPYbmpG+eJHHjDd7Zc6a03+yItaZgjpdUAO7V
	 oYP/pFi3zstM52uvXN7izvblCPIRa4Ak8G1guRFaiQgq205bi8snF8uVyq2pm7zKBAtZg
	 sM4argyIFGCpRz384FYyKxK2jUiwPfMR/vIdULHb9Vfg1/1APrZk+W5RM48P71JYBzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004712;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=npIUxjq1jUWwONZ2IWbIAM5DTw7cwqbCk+mqGoTy5Gw=;
	b=ZURYSck3eQSJ3NcIoGRLP28RiOVFvIVJ4sU+BnCcy0n73DJ4BEB4izqwkfbzWue+zZCF
	 LvFL+DlcOqtOlR+OWNXCMoUsuCyHzLckBvXAE8q4JoJ048OgxgemVhEtGv03RNaty8pKU
	 AnarLAKtbxycDGZ9u1hS5O40OoldgtopUHGr1XReXCFvRCozVDG0J8jt1MQ8+8+7N19gv
	 Yak6FklVVdK4JwDjsy4tVKAexc/GquDrCG0xO8PNVtnoNt82nXzUIkPWKG0vs2cU29cUI
	 GSTRrudeBYK0j0Xt9jUWBZ1FGn17Dncz/CXiJGAHzbUli/kq0D7dYhsiNo2wlzMh37Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOkMdy0W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9633C606A336;
	Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOkMdy0W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62F461F00919;
	Mon, 30 Nov 2026 02:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004712;
	bh=npIUxjq1jUWwONZ2IWbIAM5DTw7cwqbCk+mqGoTy5Gw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cOkMdy0WgOHEa2q9Dtd0gTjYrbJ/s7AYJJ0VqL7Td1MwXO72jw5elPcZJ5zEin7Af
	 hx3N7bi/UrqNEMAlzvA8QvLfkCH8GfRY+9dPcJ3aCdECmUgwJ3o3oFY7Ne3AEOLppX
	 JSD6rB5EmNt0Uzb55D9vO86fJnsM3LjrMDUEOfnesm20+rH7NKtLSNGqoIrdL/pNBw
	 k8qfTO7E9lYDfLGIqM90GtbftGhkm0b3E9vtmkpCr9oDfTxGBMf1cTMjg70wbIPTyf
	 eP3aJts3f+TxPCo4tSlO//KEa8wlerLdFqJxI5M5sPeVVHpfxEx1CbvqWD/Br1HgaK
	 oH1UWJMivdNIw==
Date: Mon, 30 Nov 2026 03:11:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	linux-clk@vger.kernel.org, Fabio Estevam <festevam@gmail.com>, 
	Brian Masney <bmasney+clk@redhat.com>, Peng Fan <peng.fan@nxp.com>, 
	linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev
Subject: Re: [PATCH] clk: imx5: Check the IIM clock before reading the i.MX53
 revision
Message-ID: <20261130-screeching-unbiased-earthworm-d758d5@quoll>
References: <179598034195.2.4863762640537317638.pattern-ext-124.21@gmail.com>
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
In-Reply-To: <179598034195.2.4863762640537317638.pattern-ext-124.21@gmail.com>


On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> During i.MX53 device-tree boot, mx53_clocks_init() reads the silicon
> revision from the IIM after calling clk_prepare_enable(). The IIM gate
> registration can return an error pointer that clk_prepare() dereferences.
> If a valid clock fails to prepare or enable, the callback still reads
> the IIM without acquiring its clock and then attempts an unmatched
> disable and unprepare.
> 
> Use the existing registration diagnostic and skip the revision read
> when the IIM gate failed to register. Log prepare or enable failures,
> and read the revision and release the clock only after a successful
> acquisition. Continue USB and UART clock setup in all cases.
> 
> Verified the control flow by source
> inspection, cross-built clk-imx5.o with ARM imx_v6_v7_defconfig, and ran
> git diff --check and checkpatch. No runtime or hardware reproduction
> was performed.
> 
> Fixes: b8d4176fa59e ("ARM i.MX5: implement clocks using common clock framework")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/clk/imx/clk-imx5.c | 15 ++++++++++++---
>  1 file changed, 12 insertions(+), 3 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

Best regards,
Krzysztof




