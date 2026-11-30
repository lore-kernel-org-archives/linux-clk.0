Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004712;
	b=zg57kieUGE9HsPnvrPxjMYSs6V4CZov7DtPTadm44FozH/TvIcbU8X75q/DnE0Y8bZi1
	 DfCdXKHCJ8FvO279vpG7GCvObJ21HE0cJdF+1ENPD36Lfznkqt8vpkAwyWu0oDRutY7Ax
	 3GuWmZU8sFQpM9CgJW0Y19XyWeRMQkxePiJNs5CrueXABuEjL5ev2R8ugnlD+oWl5yukQ
	 QKhl6GwL2zTvrpf2Gc/hL1mE3I3keLs3ChvvxnpxVfMyhM+SWoHUDUVdNkqqXOboaTK4a
	 gbaU+f2Cmj3JYeIdIgteqqcvD62yO/oWOqPvzQdffBTEp5SEHMck8PDCCBSLPEc2OUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004712;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ib2lTFi4LUSEevGjw/TS1u+yBADd1kSAdqk10rllzys=;
	b=XjUTkW+yKDWwt6SM0ZWbwK73RqobyGyuN8hjs2GRW/9MOIEmwpi+knB0zuFuXaESyeIR
	 u6xSaz860CRLkCOq8y30LqlsXu0+MYNN3L14HOY8XgU2hJE2wfzlB6MU9SPF32kMw3jnG
	 1ZZVP0hy81VmMXr6KFpGYBDx93nQ0VU3Nb7jCOCER6/p3w32+4WABLO9RcUckaV0p9xdj
	 FVlZ1zcMFbSir7c1TkHTmRXziBZ5+aLJZ/uj1ThPvVwhgmBYySG/8QcQ5eRFt3kIdYPCO
	 A4r+7nfT4n0MzPQc3NIT3adYFvJsJVE5HsTKAG1/GZ+Iwo5msRE6/8wATcSoq5cNcdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYghqT6Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 975D9606A338
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYghqT6Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C9ED1F008A0;
	Mon, 30 Nov 2026 02:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004712;
	bh=Ib2lTFi4LUSEevGjw/TS1u+yBADd1kSAdqk10rllzys=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aYghqT6QFLG2VOHGbf0JSDt3OnF6jC5YvAaEdn7e/oibQt0pPSfVOHbWKel2+csqM
	 IVjvoRoRwW6sYuMean6air9nZQEIi6/ieFWeSJVm9T3UdKzbnN+p+CUyR09S7Ilp2D
	 G0QDcvgj8fV9AypPbwAJjX9Vaq8vQEi7s9t5q4DgOR3CD+1NQDpoeBdnfZnVywXJAX
	 GrvfyzDpdja6DYF3vfqv5jtTZddGuGpGMHtgdzUOOgwmSuZDXT7YRfiRlrUoDe1YaD
	 k15tV2F5zaKqOnC0dmMcSaWSbaTckQFdlTqj9V+x08kAs5KQPdrGBetzz2Lx0q3Z/D
	 Sd3FQuFW0v/IQ==
Date: Mon, 30 Nov 2026 03:11:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: linux-clk@vger.kernel.org, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	linux-arm-kernel@lists.infradead.org, Stephen Boyd <sboyd@kernel.org>, 
	Michal Simek <michal.simek@amd.com>, Brian Masney <bmasney+clk@redhat.com>
Subject: Re: [PATCH] clk: zynq: Check CPU_2X gate registration before
 enabling it
Message-ID: <20261130-crafty-alpaca-of-storm-ae052e@quoll>
References: <179598033627.2.16472253499057832801.pattern-ext-064.6@gmail.com>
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
In-Reply-To: <179598033627.2.16472253499057832801.pattern-ext-064.6@gmail.com>


On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> During early Zynq boot, of_clk_init() invokes zynq_clk_setup() for the
> enabled xlnx,ps7-clkc node. If CPU_2X gate registration fails, for
> example on allocation failure, clk_register_gate() returns an error
> pointer. clk_prepare_enable() passes it to clk_prepare(), which
> dereferences it before the driver's registration check can report the
> failure.
> 
> Check the CPU_2X registration result before enabling the gate. Keep
> the early enable for a valid gate and let the existing registration
> check report a failed gate before the clock provider is published.
> 
> Static control-flow review, an
> ARM multi_v7_defconfig build of drivers/clk/zynq/, git diff --check,
> and checkpatch.pl passed. Runtime and hardware reproduction were not
> performed.
> 
> Fixes: 3dccfecdb867 ("clk: zynq: Force CPU_2X clock to be ungated")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/clk/zynq/clkc.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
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




