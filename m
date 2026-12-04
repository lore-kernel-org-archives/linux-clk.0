Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346701;
	b=UfABun2lDrViULN08H3uEsBfwjSWNZxVlZvoRxmiMrvJUKXDs8aIfENW1yRRmRR0Twk7
	 2u7nuj7l1droHmpgSh87WsfJjaJE956wKRbmtCXtJ8t1/LE50Oux9E28wJb9rOLVCjJs8
	 5E7oXTRio/NNo4H1VWJWe18+AXiAgSUzvPXukAgq5ank7o2sUkwcN7kb4V8QYF+WeuJun
	 TQ8INJDbgS1N0ZfpdHwsLeYhKUKiBvScCQwhG3xCEmNL+dLGle/ivrFngZYKJcy24KrI6
	 u8dmvNee8itWz1GERgoseScLJ2vvWM3MJpW85kM+St/tmsWJlxQVAchC96X5j7B2d2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346701;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ELmKobltOEOK7cB/OsqP5tQBZ1lg7CY8WsE/cLzj8lM=;
	b=Gf857yB9X0gu6GMPyNo10/p7/1gXcpTi+gi6FJj+pgzg1OXC3W+1fkaFVk/gVuSxUUx/
	 SyB3RQI+ax9cVMonbLFuVPfoLmFHzQwacy2i+quR3voOfD+Uqqk7/QajscpkQuNqfDCNY
	 HF/rtDaZ5FZPu4Nm0D5VwD+cW4XMfZVV98OXdjOZoxjTffjzxmIz6LStARtWUH72iarlm
	 umv2gDODM0x+HBQb9SfYbWy3xfLvzmcaWCqG5vQhF83dt+56UjpYjQ44YuCRhIq/E7Cw/
	 AJGw3l6kwnnIqCGtFe94OXVJQIgNEJHPBe5i+W+2fPvPCIENQzUOQ7q6wdupgqaLeIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FV9zUkug;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A1D606A32C
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 01:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FV9zUkug
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 735911F000CE;
	Fri,  4 Dec 2026 01:11:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796346701;
	bh=ELmKobltOEOK7cB/OsqP5tQBZ1lg7CY8WsE/cLzj8lM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FV9zUkugtkARzJ7VxQj1v1y+Hg5oHsWYGEGZHhaxaT7liATcodmYntqYE5l7zQmO6
	 k50o/jXX7WfGy2Ii5mQUo1/Pgo+x+j55CLmv4ZLmWQ04qKWW/JfQyiZ9K2gudZRqFH
	 l4JCNdz61HP97iT9qjVbA1Hlvw3rHCMS4tUNsFCSFduJ7gzKW+qdF+WxHzyMGJOXOB
	 LPax6AA1m2u9UyzCc56JUREyW/VoSbikxG8Ho+lZTPTUpZtn50MNPWgYzz0I+KOAB7
	 cPMzrPuahiiXaDauXWOy3CljkqtNtRwOvfhs77JZ/v3YCMfxFz/ZTyLRAweJ/LXNZV
	 GmII72ROh/Xkw==
Message-ID: <sashiko-outbox-248877@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: vt8500: Return the error from
 vtwm_pll_determine_rate()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weidong Wang" <weidongw@illinois.edu>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261203-kbug-l1923-v1-1-590e67d6beaa@illinois.edu>
References: <20261203-kbug-l1923-v1-1-590e67d6beaa@illinois.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 01:11:40 +0000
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
- [Low] clk: vt8500: commit message misstates clk_round_rate() error
  behavior
--

commit 3e95563f4a638d437e597748764ec4139a458886
Author: Weidong Wang <weidongw@illinois.edu>

clk: vt8500: Return the error from vtwm_pll_determine_rate()

This commit changes vtwm_pll_determine_rate() to return the error from
the *_find_pll_bits() helpers instead of assigning it to req->rate and
returning 0.

> When a *_find_pll_bits() helper rejects the requested rate,
> vtwm_pll_determine_rate() stores the negative errno in the unsigned
> req->rate and returns 0. The clock core then treats the request as
> successful and clk_round_rate() reports a bogus rate near ULONG_MAX
> instead of an error.

[Severity: Low]
Does clk_round_rate() actually report a rate near ULONG_MAX here?

clk_round_rate() returns signed long, so converting the negative errno
stored in unsigned long req->rate back to long still yields the negative
errno.

The callers that see a bogus rate near ULONG_MAX or treat the failed
request as successful are clk_hw_round_rate() (which returns unsigned
long) and clk_set_rate() via clk_calc_new_rates().  Updating the commit
message to cite those instead would make the changelog accurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-kbug-l1923=
-v1-1-590e67d6beaa@illinois.edu?part=3D1
