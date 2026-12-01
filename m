Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093828;
	b=2MT0UeVD3ALZhhkzS8Iu7tqfr184a0TNmzjkFO1Lsn36z+NT0/hcuBjmU586GRELNHvx
	 pCOXb32+i8MRvdPmdQiPS+gIQ3Cy7RRMs5xa1ZRe70Oa3KvuftJSNYWLU0GLt1GC9qQj2
	 kjKE4DMD2GSvjd7Q2jV+zKxwNVPivxKfdFJKxbDMeq3DZQryxN11YzMWFwUpx0Lrpl3/v
	 e556xeCR3cBL4Fbg/W+obvyQSHk/yyG1ko/YbtYDoSUK9tbvFh/B273weskTLDl9QyEx/
	 H8122c46Hsp6g1ps+xTHxKaIcF8GhYDGmzxPigqrH6WRdBJSp/tkY2RP/2z5/ZEtz4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093828;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NEwtklIgfdMOQHcr9xqQccDe5zXa0DFidwMvSMGN328=;
	b=D1aPuC77PetRAwKtgLeL7CcMCPpb+B51X4IIxtJ34wJWxrllFbslLKfSvU0zsgk+fTpr
	 L9w8JIlQO7uS0R6qpWyAx2Wt8jawh7XYuVOqGjzhoVVhtxUUVawln8mzsMl+RFnVHoQN1
	 HlCw+WJA5JbKTRPBYjkQih2pWd2getlaCCocuevkHZTJVr+ASaOPg0856IsXqbSUxn99E
	 9gQ3MEsI6HIEiRosxJWfNA7VHrsYU/aZcNUt3BOAifpL9r1R8yWOcO7mVWIbOyFUesKqH
	 7RKDbv6zewqkJZFvIJZR2FDuoKS/XdgJaTk/A4X2B5GLoJRz3dEPPg1WIEG2hDcCtHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhvwlE19;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BD9606A31A;
	Tue,  1 Dec 2026 02:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhvwlE19
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77D991F000C1;
	Tue,  1 Dec 2026 02:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796093827;
	bh=NEwtklIgfdMOQHcr9xqQccDe5zXa0DFidwMvSMGN328=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=LhvwlE196hVKOOSzUF7Ttm/+cwpT69O9XQeyt93J/IRkfne+5ajbzNZG1Sda06L0o
	 Sfz6F8hi1hgNl4J3ryMvVMnv5yaxyFb/IOg9CWluWC0X6IMU4JqPJq4o6z5spXOrSM
	 UtzPWhjyzHYJ38/MfF1MYtYHnZPSJhf51fIbjdtykOlNGlr0MIfes59rcHvsbJfAyF
	 o3qL1Qv1Q3I+d1CbNtLR2uFWJTqM5f9AmCmI7GoSEJIxD2kmLBt6fcDiim6MdSF6W5
	 pbcrKSk9/NJykqsjt+S7y10RacI/BgZLblvxIhwHQD6DjwZGNmTbxFPAIGj+8q4u0r
	 YzWWvkpMTdXog==
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 0/3] clk: allow a clk_hw to be registered again
 after unregistering it
From: Brian Masney <masneyb@kernel.org>
To: Joshua Covington <joshuacov@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <masneyb@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Andrea della Porta <andrea.porta@suse.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, linux-clk@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261124231751.83938-1-joshuacov@gmail.com>
References: <20261124231751.83938-1-joshuacov@gmail.com>
Date: Mon, 30 Nov 2026 21:56:46 -0500
Message-Id: <179609380637.336569.6085936274710300499.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=2588; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=GexwsdDbXQsZmVe4HP5YQTOJz6rEAOwOGGz4V6xAOEA=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLL5zPMbZGd1/Znsfl6Wk33D1fCJVo6Lq7m7Th0zD7qqH
 N+VMftmRykLgxgXg6yYIsuSXKOCiNRVtvfuaLLAzGFlAhnCwMUpABPZ48jIcFXR22ml7IrZgjWL
 Z7fvSDV/P68wuuGEdUZfeHp5xkShLEaGm/cWSh9wNjFY96pezsXJ6GxyGdPvtH+pGx890nnoxs/
 GDAA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

> Drivers with statically allocated clk_hw structures cannot register
> their clocks again once they have been unregistered, e.g. when the
> device is unbound and bound again. __clk_register() sets hw->init to
> NULL, so the second registration has no init data and oopses, and
> clk_unregister() leaves hw->core and hw->clk pointing to the clk_core
> and clk it releases. On the Raspberry Pi 5 / CM5 this is hit by
> unbinding and binding the RP1 southbridge, whose clk-rp1 driver uses
> static descriptors.
> 
> v2 worked around this in clk-rp1 alone. Following Brian's review, v3
> fixes it in the clk core instead, so that the other drivers with
> static clk_hw structures benefit as well:
> 
> 1/3 keeps the init pointer in the clk_core and puts it back into the
>     clk_hw when the registration fails and when the clock is
>     unregistered, and clears hw->core and hw->clk on unregistration.
>     Init data on the stack of the registering function is not handed
>     back. This is decided at registration, as object_is_on_stack()
>     only looks at the stack of the current task.
> 2/3 adds KUnit tests for this.
> 3/3 resets the cached rates of the clk-rp1 descriptors on probe, which
>     is the part of the v2 fix that is still needed in the driver.
> 
> Testing:
> - CM5 hardware (arm64), 6.18.64 backport: the new KUnit tests pass, and
>   repeated RP1 unbind/bind with all RP1 drivers loaded runs without an
>   oops.
> - x86_64 QEMU with KASAN: the clk KUnit suites pass (138 tests,
>   134 passed, 4 skipped as before), no KASAN reports. Without 1/3 all
>   four new tests fail and KASAN reports a slab-use-after-free in
>   __clk_register(). With init data on the stack handed back on
>   unregistration, the stack test fails.
> - arm64 defconfig with CLK_KUNIT_TEST, MISC_RP1 and COMMON_CLK_RP1,
>   W=1, GCC and clang: no new warnings. checkpatch --strict and
>   kernel-doc are clean.
> 
> Claude Opus 5.5 (Anthropic) was used to help write the tests, the
> changelogs and the clk-rp1 change, and to run the testing above apart
> from the CM5 runs. I have reviewed all of it and tested it on CM5
> hardware.
> 
> Changes in v3:
> - Fix this in the clk core (Brian Masney), with Brian as
>   Co-developed-by
> - Do not hand back init data that was on the stack
> - Add KUnit tests
> - Reduce the clk-rp1 change to resetting the cached rates
> - Add Fixes: and Cc: stable tags

This version looks good to me.

Jerome: Can you take a look when you get a chance?

Brian

-- 
Brian Masney <masneyb@kernel.org>
