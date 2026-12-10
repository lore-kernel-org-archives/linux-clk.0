Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900176;
	b=C4D4yaFGk0zac/Aw2gksEh/ABkgDv2Q80eKmYckqFIUMLZH8sj2tLdZXj6WaOlmFKki6
	 ZHvZ4iNlJCH45ZDBrr4NkWsuuhu9ckvZ+5iib+3ayDzd6GXrSdiBo9DBVAQ2VTaSakgIr
	 xQBZgpahhVp8X6YGg0hRqktyjjOVyrxuljDKjdPNIHoXhpajHnaxFM5eZFAg9FKCI9ifW
	 897PrdX1FdyOWcj2q6ayH3Leq14QeuZ4Vw46HUbxQNSfuS2gCiKiaom7iclMMFhbCBg57
	 sKXdUpckzSfKYNSdJX0Ec+ttHrEFBxlZ9mBVWe6kcW3jzXbyzCh6zzc5rkQGewfBdVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900176;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FaJgYzO2kX1P2ZYzhbm3G9voZe9kyK9EOPsQ/rZLahI=;
	b=k9iuzB8FcXCyYW1+BLwtSGizOrVhL2gJjXvF0D5mxIetHG1fS2ftYGFB0sQSlhaCoQgR
	 YpfTMHS7a4RsEflVyW3NpkopWFvY/zUHrDi/LJCTQomZKGKDMNKIGp47eW5ZVeIlDSKr2
	 PNC3FYkyB6KvwRD4XncVe6bEDpnjedHPLgad5hyIm2ZubvmWC7t2/l6uN3dp29W91bbDj
	 3WZTnEDbrCqV/Esdv8i51CJcu9bniWmxSNnyyMog8W97jELonZpkGkAvxdQn6iriW8MTL
	 GGNSO7uMd+EL+82jDi3GPmO/QT7MbaNJAVKlGaeVjOTY+sDaFOmiK3CoEzzIVdo8Axg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIVgf6CE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE433606A31A
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 10:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIVgf6CE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8808B1F0092B;
	Thu, 10 Dec 2026 10:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796900176;
	bh=FaJgYzO2kX1P2ZYzhbm3G9voZe9kyK9EOPsQ/rZLahI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lIVgf6CEhxFfzD/XcAsaU6+kyJ4OeR7RsqaD2LisEmRHYl/uBcpqcM+xpeMVz+Y+I
	 g1iyQCsWgaOdeaUAHipK5y4jrotDT2SrP2K3weAC+nh8MrN2ft8KlAziJzYY1ca2+I
	 PPI0KQQS/+2zNpofoF+G8QZ8u1suFWlPU9Kmv2qKIfXMaLeul8YxCho8H1bXr5l6HQ
	 eWNjX6wMpKzaYYzS+zMxrkNhRfZnUFY/X3t4Q8cCeY1xN52mCIGLwTqIWRXu6uI8w6
	 6nsCvIgcjlVJUq1WqRQqdPTF9hc1lkbLsecjV5yGz1BBxk2ajn1Fte3irJtmO4XCQK
	 vtWyleEP0zFEA==
Message-ID: <sashiko-outbox-260857@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] clk: tests: Add tests for vetoed parent changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261210-submit-clk-parent-abort-v1-v2-2-5f2e80614941@gmail.com>
References: <20261210-submit-clk-parent-abort-v1-v2-0-5f2e80614941@gmail.com>
 <20261210-submit-clk-parent-abort-v1-v2-2-5f2e80614941@gmail.com>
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
Date: Thu, 10 Dec 2026 10:56:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] clk: tests: clk_hw_get_clk_kunit() outlives clk_hw_unregister()
  in suite exit
- [Medium] clk: tests: KUnit child outlives parent mux clk on test exit
--

commit 8ec35027b4ed2d4d89f63be6b74e837d179904d4
Author: James Hilliard <james.hilliard1@gmail.com>

clk: tests: Add tests for vetoed parent changes

This commit adds three KUnit tests to verify clk_set_parent() notifier
behavior when a parent change is vetoed by the mux notifier or a subsequent
notifier, including notification of a child clock.

> diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
> index 0505ed357b20f..3df29847f30a7 100644
> --- a/drivers/clk/clk_test.c
> +++ b/drivers/clk/clk_test.c

[ ... ]

> +static void clk_mux_notifier_set_parent_veto_test(struct kunit *test)
> +{
> +	struct clk_mux_notifier_ctx *ctx =3D test->priv;
> +	struct clk *new_parent;
> +	int ret;
> +
> +	new_parent =3D clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[1].=
hw, NULL);

[Severity: High]
Can clk_hw_get_clk_kunit() cause a use-after-free on parents_ctx[1].hw.clk
during test teardown?

kunit_run_case_cleanup() runs clk_mux_notifier_test_exit() before
kunit_cleanup().  Because new_parent still holds a reference to core,
clk_hw_unregister(&ctx->mux_ctx.parents_ctx[1].hw) frees
parents_ctx[1].hw.clk without unlinking it from core->clks.

When kunit_cleanup() subsequently calls clk_put(new_parent) ->
clk_core_unlink_consumer(), hlist_del(&new_parent->clks_node) writes to
next->pprev inside the freed hw->clk on every run of all three new tests.

Using clk_hw_get_clk() with an explicit clk_put(), or registering the suite
clocks with clk_hw_register_kunit(), ensures new_parent is put before its
parent hw is unregistered.

[ ... ]

> +static void clk_mux_notifier_set_parent_veto_child_test(struct kunit *te=
st)
> +{
> +	struct clk_mux_notifier_ctx *ctx =3D test->priv;
> +	struct clk_mux_notifier_child_ctx *child;
> +	struct clk *child_clk, *new_parent;
> +	int ret;
> +
> +	child =3D kunit_kzalloc(test, sizeof(*child), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, child);
> +
> +	child->hw.init =3D CLK_HW_INIT_HW("test-mux-child", &ctx->mux_ctx.hw,
> +					&empty_clk_ops, 0);
> +	ret =3D clk_hw_register_kunit(test, NULL, &child->hw);

[Severity: Medium]
Can deferring child->hw unregistration to kunit_cleanup() leave a dangling
pointer to the freed mux clk_core?

clk_mux_notifier_test_exit() unregisters ctx->mux_ctx.hw before
kunit_cleanup() unregisters child->hw.  clk_unregister() puts child->hw on
clk_orphan_list and frees mux_core without clearing ctx->mux_ctx.hw.core,
while child->hw.core->parents[0].hw still points to &ctx->mux_ctx.hw:

CPU0                                    CPU1
clk_mux_notifier_test_exit()
  clk_hw_unregister(&ctx->mux_ctx.hw)
    /* child -> clk_orphan_list */
    kref_put(..., __clk_release)
                                        __clk_core_init()
                                          clk_core_reparent_orphans_nolock()
                                            __clk_init_parent(child_core)
                                              ...
                                              parent =3D entry->hw->core;
                                              __clk_set_parent_before(...)
                                                <-- use-after-free
kunit_cleanup()
  clk_hw_unregister(&child->hw)

A concurrent clock registration in that window reads the dangling
entry->hw->core in clk_core_fill_parent_index() and passes the freed
clk_core to __clk_set_parent_before() and __clk_set_parent_after(),
causing a slab use-after-free.

Unregistering child->hw before the test returns, or registering the suite
clocks with clk_hw_register_kunit(), ensures the child is unregistered
before its parent mux.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-submit-clk=
-parent-abort-v1-v2-0-5f2e80614941@gmail.com?part=3D2
