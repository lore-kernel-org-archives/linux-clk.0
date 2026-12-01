Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116301;
	b=0/Hme9OeWrsUmQJzlabSKSv3tioyQcuq34QubB/ttwfnmOoa43o+li2wmDlwIdnJbJG9
	 fTEbC8IMhKEIh+UXxp+tmJl+5atXlj/v7sGqZ9902mpoqj0DNJAqyg2GD0udDal72/1Xg
	 GS4tYE2dbxbI7GE3HjRloKIXu6JSf+n3V3/HgnhqGLfwQ1hFc1njwtXVWBuNfnR0zX1zh
	 BRLSxYbXK+023OFTcoJ8IWE8FcdiByWHfpYZtFJZVH9CbFLeTr8utuDq2sMHlKl7oLE7r
	 o82rapw3rK+U2V4pjj5OGNQmlM9tmWE3wRVToqug68YtTDj2w5j+fmkVUhMaHR6zUgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116301;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ajH8vvmVAYG9FpB5O3ZrAtnXASTKj9sQDm1uGnhb36w=;
	b=vI6DdwxknycqWoc42U/hY1yV72yjq5T+mg/PrBOGZDcYWlBI0pMWbOwexZffndJzzJ4g
	 odLbJDEcST12VEnSh8KMA9r3laRHf+OrxhXe9nVAOLOUfqpsiAPnGJsuuXqPkBBKT1ZeA
	 0i1pxL9SwLlTPOrUWd3LOMQ+sdJZQoet534kv30Ou709ZPFyWFq8SAxMY7gBe8Jqdn1H4
	 AJK9npxezKZ1uOCAhxwndrvO6++A1BJMyVZKy4obMdlB0XYCQ8pOZMihlOG29WO5BbxlJ
	 VTSzDS9sIY4yqBWfqhSAPxkNxWtmW1V0y9wdmSu0WkoXtSaNp0FoQUWPkMSdntpthkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wdbg2Q+q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C19A606A32A;
	Tue,  1 Dec 2026 09:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wdbg2Q+q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5774F1F00893;
	Tue,  1 Dec 2026 09:11:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796116300;
	bh=ajH8vvmVAYG9FpB5O3ZrAtnXASTKj9sQDm1uGnhb36w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wdbg2Q+qx6qM85kpNIrb4DQV4ifuVJfwT/cEg9MofITxmSUvoz+c4hV72sm+dTIjX
	 KhFCI4627zrtDFbkOpTgXVah6gfjNGJtAGG2fqM0yV6by0U8Iuy0Kln1g1lBH7lvAj
	 yqLZuUwFljCkBx7C6gIjrvx7nTk6vNNNC+Cx37Qqwev8E8tCAaAI/XpJH8PxT5w7Pv
	 Y4nGkqqIGofAb+d8GZ6WLEVe2sPFxlAJZzRf0DqueB0uz28OsXCiNd9dE5H1pFasgj
	 +h++FtHS3YTngg4LfCGaJ/T8Jdy1lEXhfk1F/eDCkAkuuudJeHS+1dvup3p3hXMOQb
	 736cpPSOAbY8g==
Message-ID: <sashiko-outbox-242922@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC RFT v3 04/13] clk: meson: axg: Model the PLL
 pre-divider as a divider clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261201-meson_refactor_n-v3-4-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-4-f85a4460fd80@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 09:11:39 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: meson: axg: commit message names GP1 PLL instead of GP0 PLL
--

commit 7989ff308dcbefe13c9c6a419d2e8d552914382b
Author: Jian Hu <jian.hu@amlogic.com>

clk: meson: axg: Model the PLL pre-divider as a divider clock

This commit models the AXG PLL pre-dividers as separate divider clocks
parenting the DCOs and replaces axg_gp0_pll_params_table with
axg_gp0_pll_mult_range.

> The GP1 PLL table lists contiguous multipliers, describe it with a
> pll_mult_range instead of a table.

[Severity: Low]
This isn't a bug, but the commit message refers to the GP1 PLL table,
whereas AXG has no GP1 PLL and the patch converts axg_gp0_pll_params_table
(used by axg_gp0_pll_dco and axg_hifi_pll_dco) to axg_gp0_pll_mult_range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-meson_refa=
ctor_n-v3-0-f85a4460fd80@amlogic.com?part=3D4
