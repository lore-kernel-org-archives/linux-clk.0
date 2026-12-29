Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507406;
	b=UBA/ueEuTxumZFwQBDez6JtR9+J/AxK1kzHUWYzknGwOsE0H7OC7GTiIBKtM8PBU2+qH
	 kv/V0nS56axgt5nOaf1KTpoX1jrmSeyWFWEjR6UmjR5rRupNuN9yC0m4l2esCcaJSuU+4
	 Yzs4xrwy9iAIcn4yWuXzG75Os6DzkT0Gj9tTAr74wvJ0crSj8bo/dYAdynIiXljw1N3+k
	 DU7x18O/r/t/0cksDgCxadIU1IDTlXIG9596T907qKINtrRpZblmwokuGK+jVSAgJgEAc
	 LKtTlFgh5Jeu/QShcU73biI9FRFi1J2hqkGcSe1a8d4Oxj7sAU8G1ij/eREbBTHExcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507406;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=30UPjRKb1aewpNt8LnOYjCV8VcMybJpUypYzr3CEWk8=;
	b=msbGs9RsoGiLO5MJFzQhAdMory9Q0JkbLYFkhYbcZ+o7/x65bJwINp0iX4pvkoLCDrF+
	 +F54OI+H0wGkm2AEDbiuHhPEv1NmYLTjPioG3dsYmQLWZYriMtGGnKiqcNB86P2KCzNA5
	 aFdT3r8bk23Cye3Bpx0ChbjR47ZF6XiMq8gsdAV4aNzUGyMGu6tJFo0F1Pk8Nol/7vAvC
	 ClWYIJN61N4ElRO88aNxJYxKPvhUpuqyhWglyGkvmOCgeDNUjdiuTZhXL5JCFnPJdvVCt
	 zCod+JhyO7OpJy/NQLC3EiKwhG4DDbECPgHhMjyQjy21B8E5hNe6wqAJ1KV7bmjokKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFTiqko6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9B0606A31F
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFTiqko6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B48111F000DA;
	Tue, 29 Dec 2026 01:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507405;
	bh=30UPjRKb1aewpNt8LnOYjCV8VcMybJpUypYzr3CEWk8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nFTiqko6TcpDRiqAv/dSflys849oQ+gBy/GWWdZBsddHeKHLLO6SImaawJ29yWAzG
	 +92gIu6/q9aG5hVR+dA67RtOnYpcScjAqfdOn+x2gUCAGpua8xGQM3KvuRwPLMRNpS
	 In6yir+78YGD3DQnbAY/V2cnY5v8btDCsDzk2vUVh6BVTLAu9GijtawMNmJyDq8wqG
	 Rj7UN5LSrfSzXku4yYJ5rdZ6v8NSYHCK6xuOAIniqPbYrfxYQk2PKOfuNA7H2F7qHx
	 idjqYelRjrUWiq/kA9wx/5myqEBl21vitwWxw5VFVxR2IMtHHuIs8SaDE+sPCewI6G
	 2iO2o6tYKpSSA==
Message-ID: <sashiko-outbox-291032@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 25/25] clk: tests: Check rate change completion and
 runtime PM errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-25-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
 <20261228-submit-clk-parent-abort-v1-v6-25-711ca1c55cfa@gmail.com>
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
Date: Tue, 29 Dec 2026 01:23:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] clk: tests: parent_clk outlives clk_hw_unregister() causing
  slab UAF
- [Medium] clk: tests: CONFIG_PM=3Dn build failure accessing
  dev->power.usage_count
- [Low] clk: tests: KUNIT_EXPECT_FALSE() sleeps in atomic enable/disable
  callbacks
--

commit 41851beaa958eca41ceb0dbf358545358a4b47f7
Author: James Hilliard <james.hilliard1@gmail.com>

clk: tests: Check rate change completion and runtime PM errors

This commit adds KUnit tests to drivers/clk/clk_test.c covering clock rate
change notifier completion, peer vetoes, nested rate and reparent calls, and
runtime PM error and unregistration handling.

> diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
> index 0e6fea042f154..ca5eb8a404a51 100644
> --- a/drivers/clk/clk_test.c
> +++ b/drivers/clk/clk_test.c

[ ... ]

> @@ -2643,6 +2740,605 @@ static void clk_mux_notifier_set_parent_abort_chi=
ld_test(struct kunit *test)

[ ... ]

> +static int clk_unregister_parent_enable(struct clk_hw *hw)
> +{
> +	struct clk_unregister_parent *parent =3D container_of(hw, typeof(*paren=
t), clock.hw);
> +
> +	KUNIT_EXPECT_FALSE(parent->test, parent->terminated);
> +	parent->enables++;
> +	return 0;
> +}
> +
> +static void clk_unregister_parent_disable(struct clk_hw *hw)
> +{
> +	struct clk_unregister_parent *parent =3D container_of(hw, typeof(*paren=
t), clock.hw);
> +
> +	KUNIT_EXPECT_FALSE(parent->test, parent->terminated);
> +	parent->enables--;
> +}

[Severity: Low]
Can KUNIT_EXPECT_FALSE() sleep in atomic context here?

clk_core_enable() and clk_core_disable() call .enable and .disable while
holding enable_lock with interrupts disabled.  If parent->terminated is ever
true, KUNIT_EXPECT_FALSE() enters kunit_fail() ->
kunit_alloc_string_stream(..., GFP_KERNEL), which allocates with GFP_KERNEL
under the spinlock.  Recording the violation on struct clk_unregister_parent
and checking it in clk_mux_notifier_unregister_pm_test() would keep these
callbacks atomic.

[ ... ]

> +static void clk_mux_notifier_unregister_pm_test(struct kunit *test)
> +{

[ ... ]

> +	if (!IS_ENABLED(CONFIG_PM)) {
> +		kunit_skip(test, "requires runtime PM");
> +		return;
> +	}

[ ... ]

> +	KUNIT_ASSERT_EQ(test, clk_hw_register(parent_dev, &parent->hw), 0);
> +	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, clk_test_unregist=
er_hw,
> +						      &parent->hw), 0);
> +	parent_clk =3D clk_hw_get_clk_kunit(test, &parent->hw, NULL);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent_clk);

[ ... ]

> +	pm_runtime_disable(dev);
> +	kunit_remove_action(test, clk_test_unregister_hw, &parent->hw);
> +	clk_hw_unregister(&parent->hw);
> +	pm_runtime_enable(dev);

[Severity: High]
Does keeping parent_clk alive across clk_hw_unregister(&parent->hw) trigger=
 a
use-after-free during test cleanup?

clk_hw_get_clk_kunit() prepends parent_clk onto parent->hw.core->clks ahead
of parent->hw.clk and defers clk_put(parent_clk) until kunit_cleanup().  Wh=
en
clk_hw_unregister(&parent->hw) runs, clk_unregister() calls
free_clk(parent->hw.clk) without unlinking it from core->clks while core->r=
ef
is still held by parent_clk.

When kunit_cleanup() later runs clk_put(parent_clk) -> __clk_put() ->
clk_core_unlink_consumer(), hlist_del(&parent_clk->clks_node) writes to
next->pprev inside the freed parent->hw.clk on every run of this test.
Unlinking the provider's clk in clk_unregister() before free_clk(), or
releasing parent_clk before unregistering (and checking
provider->prepares/enables/terminated instead of parent->hw.core afterward),
would avoid the use-after-free.

[ ... ]

> +	KUNIT_EXPECT_EQ(test, atomic_read(&parent_dev->power.usage_count), 0);
> +	KUNIT_EXPECT_TRUE(test, pm_runtime_suspended(parent_dev));

[Severity: Medium]
Does this break compilation when CONFIG_PM is disabled?

CONFIG_CLK_KUNIT_TEST does not depend on CONFIG_PM, and the runtime
IS_ENABLED(CONFIG_PM) check above still compiles the rest of the function.
Because struct dev_pm_info only defines usage_count under #ifdef CONFIG_PM,
referencing parent_dev->power.usage_count fails to build on CONFIG_PM=3Dn
kernels.

This also reaches into an internal dev_pm_info field when
pm_runtime_suspended(parent_dev) is already checked on the next line.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-submit-clk=
-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com?part=3D25
