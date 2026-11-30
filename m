Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004713;
	b=iMrqT7suFPthLDV2VPHkv18lnA4dhCDSrk50Lf1tllJCN3OmvsPX/ows8aYLhZZj/+Oq
	 aXsGfru1GDOFGE5d1o4trxpB9sp6U9YAMTnAWOOrPqy1HXzfrwFDFXGcYsZRNdnFBgf/j
	 jg7+2RRO1HBauPq58dGoRCcSZqA0Cu8o6BH2PBZqp6LuDCEwM01RoJoYKPG298qcBU0Rm
	 vYmNDmu0IS3wCePfG7rEj9Iwv5dIR8t8432+kHqSXoMsDUSZkT9yGOcmHZZBMTBNBTiHc
	 4PZfBaQtOIcAeNlOUJT6ekg4KaGcaNVhkFEuTqUYXsCGhyjbBfmm27BWQCB2YvawgvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004713;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=L79MHChIfh/3AU8Mv31RE5HUu2ZaeZBErlKHhXDrKn4=;
	b=0NIoW9bKPLKmQ7KhZahT/gNDJ1o08PFE2yNHW1pdDFxaEzJ0/CYDt4aCy+CVohUDwjDg
	 i5zs+gw+Ed9PVRhMpMJVQ6ZOTKP+2ECYgw+d/RzcDdT7giaYDwlykAo2QZfPrBR1tUoMe
	 pM+11JjCBTZTP4kH2h7i9OwqmJr83GVWfSkjZkypiLbKj3K5xgUD5zcnbUjo35C2i8kP1
	 mUBvGuh6gT+v8r7Oy36lHnYMar+vY64vHkRY/U769J/i8af/Cm0RKNUEj6gLwVfZJb8h5
	 8OX1cB5VDqmC9s0Mb/G3mrvki0+TDWj1x43Ujk7zKPc6i/GMVHU2T5/c/1AF3XDxXtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WBAJwgWo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 652D5606A695;
	Mon, 30 Nov 2026 02:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WBAJwgWo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 435731F00929;
	Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004713;
	bh=L79MHChIfh/3AU8Mv31RE5HUu2ZaeZBErlKHhXDrKn4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WBAJwgWomFCiKd0o3V2eCA3B3Gc3O0U6kwPMBHDIJO7I3PTSqxCzp5S2VPWoMCHhk
	 h+msJm/varyGRBqFq4nfQdPsP7LDscXzIRGdA6d0wnl8L11rnItGp3Utyi0p9xsW2L
	 tMtVkzXhNgzMRGR+H0OZgMsGqMph/odDGkhMiSZS3QAJ6cFMvszEFHyOK6YbT9xoCo
	 V2U/TlWtVUgTaWCxEGdkgIj6aMrjmOojz5xFGmWDMnViNG/5uRdaoGhhe/voc6tWvU
	 NXSmJS9qYH9ZaFYSm4GvrM0+QJ4mGUI2+4V3sROkR3tK1DGB4ygY/wUcVsFdabD0fY
	 rJCBZy4X29ELw==
Date: Mon, 30 Nov 2026 03:11:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Fabio Estevam <festevam@gmail.com>, Abel Vesa <abelvesa@kernel.org>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-arm-kernel@lists.infradead.org, 
	Peng Fan <peng.fan@nxp.com>, linux-clk@vger.kernel.org, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Brian Masney <bmasney+clk@redhat.com>, imx@lists.linux.dev, 
	Stephen Boyd <sboyd@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Frank Li <Frank.Li@nxp.com>, Russell King <linux@armlinux.org.uk>
Subject: Re: [PATCH] clk: imx: Check the i.MX51 IIM clock before reading the
 revision
Message-ID: <20261130-degu-of-utter-courtesy-5a00a3@quoll>
References: <179598033589.2.9243721461155150068.pattern-ext-063.5@gmail.com>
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
In-Reply-To: <179598033589.2.9243721461155150068.pattern-ext-063.5@gmail.com>


On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> During i.MX51 device-tree boot, mx51_clocks_init() enables the IIM
> clock to read the silicon revision. If IIM gate registration fails,
> clk_prepare() dereferences the error pointer and can fault during boot.
> If preparing or enabling a valid clock fails, the code still reads the
> IIM register and releases a clock reference it never acquired.
> 
> Check the clock handle and cache the revision only after a successful
> enable. Release the clock after the read. On clock failure, leave the
> revision unknown and continue CCM and UART initialization. Make the late
> NEON fixup use the cached revision and disable NEON when the revision
> is unknown.
> 
> Verification included source and
> ARM object inspection, targeted ARM builds with CONFIG_NEON enabled
> and disabled, git diff --check, and checkpatch. Runtime and hardware
> reproduction were not performed.
> 
> Fixes: b8d4176fa59e ("ARM i.MX5: implement clocks using common clock framework")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  arch/arm/mach-imx/cpu-imx5.c | 41 ++++++++++++++++++++++++++----------
>  drivers/clk/imx/clk-imx5.c   |  3 +--
>  include/soc/imx/revision.h   |  3 +++
>  3 files changed, 34 insertions(+), 13 deletions(-)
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




