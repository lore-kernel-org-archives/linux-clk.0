Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314591;
	b=kqVt7/cHU0De2N79155K/y3RBeuulj8k1JN/+qKlmkjK5v8HM30robVLbTYCcltKRkqN
	 LR4JDJzTalCA5BIEuilvmiV0o1sDIn77qtsMlRIbkP5o+P/krUfZQv2srf+CtoxBdMukq
	 NPCZ620N26muc65VUnkzAJWD9iyHe3Vmq0Ti0/MxFf4/UeRhxub5HVjkfk8Y6FZPoMWeG
	 nH+QOeo36cSv/ZhlX+t5K1aQ+nBGE3WH248udpQTbps4kYYsoSjUOtv2hsYgS5GEqEy3I
	 whBpL28yzHtIKUpbAVfMmAkvwY+FVV1LE+t3wGiEinVzFfXYY12XPIlw6Owe+cR6PeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314591;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 User-Agent;
	bh=zkrgRtjWeuuqNjqUnvueUzTK85AQSyYmqAfSjwPcuZ4=;
	b=eDLLXPw2a/2epirJVWK9rN/vH1XMs5ceAL7AZvC9GFrZ3ouy6hwcVBtsqd37K+cKyNbR
	 Paf6Ux+kh55jnTyV8oGHzNpriP1pX+IBMzRsfw2/r0VnpEN9/zCyhGL4i6oDI/vPBMMK2
	 6mxxLOeU38dGhxnbNm2+QqqOBloIhaLoWbPQ27IxyEWapLy80Mr+l8rtWRJgPaDBtVBf+
	 x+R7yl4o68YWZvtu2ZkmKZpLhB8F/QUdXWy2W4X2mu5zPmRmntrIZ4MEYlb/vg3Aq2Ywn
	 qHEruxd9ee11BtPSk/xGVrrCPBLGBnYh7jEH9Yw3GyE5mBOCcqhpxqCQKX8/EDwL+sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbAVoYTt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4623E606A322
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 16:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbAVoYTt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0327F1F00893;
	Thu,  3 Dec 2026 16:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314590;
	bh=zkrgRtjWeuuqNjqUnvueUzTK85AQSyYmqAfSjwPcuZ4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XbAVoYTtZen2gPxnuX6/vrAFziu0sKrq8uMmX4DVlRJL7mgz7w9JsBAoL1y9RDRDR
	 xLNBMqX1JVVBZdxPYQfkKfuQJas7cQi7hZGsUtQo17CtppMEBonsfMkzt6wRkj0TsI
	 ZKDAVkpXS8eA2yWAYUzG7rtVnvwkB0t2W6Acz3zroD5qpWjHSRxmNyKKcE7KrMzPjz
	 Vb1Bh2a3wc57l5obAtKS77fNhxfpimsy8ORJ7Ixa1lKIlL+SrTL0Jvgfpi0sw1Mj7i
	 8RNjJZSW6QBZnYMMlYbxNYHRIVrkbBhEZsV3Vkc63IJ/xYG3qn1VBf+qr2kUhNuLYI
	 TjEO39SmO1V0g==
Date: Thu, 3 Dec 2026 11:16:28 -0500
From: Brian Masney <masneyb@kernel.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, matthias.bgg@gmail.com
Subject: Re: [GIT PULL v2] MediaTek clock updates for v7.5
Message-ID: <axGV3Ed_D_VnzDbs@x1g10>
References: <20261203131104.63483-1-angelogioacchino.delregno@collabora.com>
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
In-Reply-To: <20261203131104.63483-1-angelogioacchino.delregno@collabora.com>
User-Agent: Mutt/2.4.3 (2026-10-09)

On Thu, Dec 03, 2026 at 02:11:02PM +0100, AngeloGioacchino Del Regno wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/mediatek/linux.git mtk-clk-for-v7.5-v2
> 
> for you to fetch changes up to b342aeb8ca35dac427589006174d61667cfa8102:
> 
>   clk: mediatek: mt8173-mfgtop: do not use the clk API from power_on (2026-12-03 14:04:23 +0100)
> 
> ----------------------------------------------------------------
> MediaTek clock drivers updates [V2]
> 
> This adds support for new SoCs, performs some fixes and also
> contains the continuation (from community people, to whom goes
> a big kudos!) of a restructuring of all MediaTek clock drivers
> that I started way too much time ago.
> 
> In particular:
> - Reordering and grouping of dt-bindings for MT8186/88/92/95
>   clock drivers
> - Fixes for the PLL Frequency Hopper Control (FHCTL) masks in
>   MT6795 Helio X10 and MT8173 SoCs
> - Fixes for clock identifiers mismatch on MT6797, MT6779, MT8167,
>   MT8173, MT8516 and MT8196
> - Clock mux source fix for the MT7981 eMMC/SD clock
> - Fixes for memory leak on clock module removal for various SoCs
> - General sanitization
> 
> And also:
> - Addition of support for PLL and CPU-Mux in MediaTek SoC common
>   probe/remove clock drivers helpers
> - Migration of MT2701/12, MT6735/79/95/97, MT7622/81/86/88,
>   MT8135/67, MT8173/83/88 and MT8516 to the common "simple probe"
>   mechanism, providing a big cleanup and code size reduction for
>   all of those, as they don't have own probe functions anymore
>   as they are now fully using just the probe helpers.
>   Big kudos again to the community!
> - Addition of MediaTek MT8189 system/main clocks

I rebased clk-mediatek and pulled this in.

Jerome: Just a heads up that I had to rebase clk-next, but none of the
topic branches were rebased.

Brian
