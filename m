Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004712;
	b=1l0MvpWVPIsCQX+zqzdZU++gpmyf3zTQPpMgnnKnXlzvUc52drGNjOY7+tuc+ixVhXr1
	 uFeMmBeN5d9xLEOxmtWPpEMPAGgEdUFFahEULysl5tqPsiQ02IwsX7iUVd+LwqonE+7CD
	 uDR4jz4v142mPU6qUlSwKdhEn2VT2pfbQhHBQaevEa8iYG5MsGRt5AVnHTpzx9JT/nZiQ
	 J+W8eCcrr697WPCX2ll5Jdj7UASIYqoJMtfT44mDJ6A8tuPzQP2vHP4CoPbS/z29koYl8
	 wHLImJWgRf0e601obTaY3mcRH6b9DmrqPKt4zUPXZworFquZWxyPmMmThRVgquMwBAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004712;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Oe42gaI5QGTfgbdVeMa4g0d5zxUPdWOmaHHBNx6ok1A=;
	b=IXbaxWTwPBrwbjHCr0u8srHk10nMOogUxKkFQxD0DKKUWa174UhZuKOg7xJX5UVsHGvk
	 6N0+i3e0XhqxC/bfK0vjoApgeg+T8eCvlFvaeEOsloyzdqbNRTu6HIzKusJWtBmfJELdc
	 B6K7fIBkobfsCumauQyJNaYELsQ58b+5fSb3IPtbNjqzudCj6DbsjXeQrEeNVV1AeRyfF
	 iZYxJpWwMemRTLp/c6I1eNCS38FPQsykojz/kwXxbi1/sRm5Ft5a21ZaBBj7TCuRwMtE1
	 RhdZm1b4I/DjkWwztFqnnm3b8MjUTbU3u/SNseaT5LH0/yViUBdUImbn2ECcVWQ3g8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONhVwUEp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C98606A337;
	Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONhVwUEp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CD021F000C1;
	Mon, 30 Nov 2026 02:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004712;
	bh=Oe42gaI5QGTfgbdVeMa4g0d5zxUPdWOmaHHBNx6ok1A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ONhVwUEpVzt1ym+FKsTCTrtZn/cYu2zYb8n3b44FLRP0W+q72F4OivIC9qIDPSTaO
	 aOAgLPjpi+cir00Fn5xyqhjNTuNYdBvHkIU2YAaMV377xq0RIAvadAJGO/TWCc1vIA
	 dacuzn33pCR7ffJCoZRg7jXP8RZ8MZw9Ne14S5qe4b/PKvDCY7yb+FyBFM3nKAJbyj
	 EI+d6gHR3HTjVtJyli2goloK2QBbSIR3migZ8tKu9K32tjuYOFx57U3LEfv4A3jZN9
	 qXe857DBKPSm7coZ0fibJ0KWMWGdayR3ywUkUo7jdoQhpI6pmv/Vg3GwpWtiszuj7q
	 /+Yur19bR1TVw==
Date: Mon, 30 Nov 2026 03:11:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Abel Vesa <abelvesa@kernel.org>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Brian Masney <bmasney+clk@redhat.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Stephen Boyd <sboyd@kernel.org>, linux-clk@vger.kernel.org, Fabio Estevam <festevam@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, Frank Li <Frank.Li@nxp.com>, imx@lists.linux.dev, 
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH] clk: imx: Drop unnecessary i.MX50 IIM clock toggling
Message-ID: <20261130-positive-complex-kraken-3f195f@quoll>
References: <179598034157.2.12985192856369003609.pattern-ext-123.20@gmail.com>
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
In-Reply-To: <179598034157.2.12985192856369003609.pattern-ext-123.20@gmail.com>


On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> During early boot, mx50_clocks_init() prepares and enables the IIM gate
> to print a fixed silicon revision. If IIM gate registration fails,
> imx_check_clocks() logs the error and initialization continues.
> clk_prepare() then dereferences the error pointer. If preparation of a
> valid gate fails, clk_disable_unprepare() still runs and can warn about
> missing enable and prepare references.
> 
> Drop both IIM clock calls. The revision helper only prints its
> arguments, so it can log the fixed revision without the IIM clock.
> 
> Verified by source and diff review,
> checkpatch, and an ARM imx_v6_v7_defconfig build of clk-imx5.o.
> Runtime or hardware reproduction was not performed.
> 
> Fixes: 7a9cc1ad213d ("ARM: imx: add clocking support code for the IMX50 SoC")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/clk/imx/clk-imx5.c | 2 --
>  1 file changed, 2 deletions(-)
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




