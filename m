Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861100;
	b=cHmCs6kRjyj4tIWvSCVOx1jEo7UufircCxjCWQfdi1rDWpXY1wSV+ZAS3gUUmY1z8Fm4
	 orkIcXCNzIwb6zVejgE+PDnE8WBmtMtSkQgd2AY6q4/vNzmDJrrLzd4fN+jLN/l39wFGp
	 dQ2l+iyIIZxqaoQsutpeR+1guq0vYAZdy9r7MJJPT10uR4dzijypnbYJDQkIr08dLZ7l3
	 vqg+bXoMyWxy0w3uhEygTHIlFsV0kP27MFtUOOQUfFEXPLZbPRxtetMz78mEJfYA/RwgO
	 8XpQwZHZt693pgFujyonCfVVS0F/By424ZzwCmcip0ggR/uwsqCaKFCSbHlQxdFc5Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861100;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e0/zYRlgMxkCz/qCYLDBqCq9wXDtIauyN2Jn3GC6O5U=;
	b=JHlmnY8Vdfjxg1HZ4dVY6fvh784vuMkvUm4CM7tY2lxnzs4MrrUkbRpJ/ZShrVBfJVe3
	 yaa3EhXVc1FeKOmMAT6bUV1eN31wScX6Kv2JSDhe6TSBa0qq02Nnkg50R4TNJtGS7+XWN
	 7iFVVC3qbXaTSMSUY+X38q6N0FPg2WGhdjF8O0UTyUIflODnWhRM2+n7d66+ALhBpzNMk
	 2ADdGNMR/1Sy186q3kPn+AUp+EO/SxE2oJM0tGbMiBO1Fy5x1Fj1evKe3tXvi2bOj59+6
	 ffCd6xsIuOaRQMV13YtRWl56OA9whEVLY+8bh1AC1pcAaIk3gwO0+e2UPYyCoPGDOxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgOGs1cj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107EC606A334;
	Mon, 21 Dec 2026 13:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgOGs1cj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE3F31F000D9;
	Mon, 21 Dec 2026 13:51:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797861099;
	bh=e0/zYRlgMxkCz/qCYLDBqCq9wXDtIauyN2Jn3GC6O5U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UgOGs1cjU7cAAMfZRvgiEz5l3o0gszFkE57S5LaeaZrjtwT2I1dc9le4yAe1Iiy/1
	 M6wmMqucc8mJa6dqXXA710PpcxMYFkVbETlfvQD5nGVJJPWQ8aGcA/4y+jo7YzFm95
	 WcaNw1khJx8dIKdkE3UfqH7lOtKdIZPjKaFai4Nq+HpitzWp8+EQJQus/ftsfDMAMH
	 tFk1yV9Nl/sF3d2f4H0K/zyyrlwwUm4kgXcuqWR8S+XAHdcnEv/29n9FAeliYVtz79
	 ZNGGCX2H8OFxMCdVyQjTNtccXdFraW4OinkrofLVfxfwVj13kMeLL2LxdJFQFAuOM3
	 BzpsHGolK58kg==
Message-ID: <sashiko-outbox-281744@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/18] clk: mediatek: Skip common MMIO mapping for
 PLL-only controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akari Tsuyukusa" <akkun11.open@gmail.com>
Cc: =?utf-8?b?b3BlbiBsaXN0Ok1FRElBVEVLIENMT0NLIERSSVZFUlM=?= <linux-clk@vger.kernel.org>,
 =?utf-8?b?b3BlbiBsaXN0Ok9QRU4gRklSTVdBUkUgQU5EIEZMQVRURU5FRCBERVZJQ0Ug?=
 =?utf-8?b?VFJFRSBCSU5ESU5HUw==?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221134402.3672780-2-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
 <20261221134402.3672780-2-akkun11.open@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 13:51:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: mediatek: Fixes trailer cites non-ancestor SHA 5a5a9ce0c656
--

commit a0a1fd9754d71477e7644fb1fdcbfcce829350d3
Author: Akari Tsuyukusa <akkun11.open@gmail.com>

> clk: mediatek: Skip common MMIO mapping for PLL-only controllers
>
> mtk_clk_register_plls() maps the PLL registers itself and does not use
> the base address passed by __mtk_clk_simple_probe(). The common mapping
> is therefore redundant when a descriptor only provides PLL clocks.
>
> This change was mistakenly added when adding PLL support to the common
> helpers.
> Limit the common mapping to composite and divider clocks, which
> actually use the base address.
>
> Fixes: 5a5a9ce0c656 ("clk: mediatek: Add PLL support to common probe/remo=
ve helpers")
> Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>

[Severity: Low]
Does this Fixes: tag point to a pre-rebase commit outside the branch
history?  Commit 5a5a9ce0c656 ("clk: mediatek: Add PLL support to common
probe/remove helpers") is not an ancestor of this tree; the commit that
introduced the mcd->plls check in this branch is:

  Fixes: 3c4094d77c2e ("clk: mediatek: Add PLL support to common probe/remo=
ve helpers")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221134402.3672=
780-1-akkun11.open@gmail.com?part=3D1
