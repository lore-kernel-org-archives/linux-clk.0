Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659560;
	b=Ns6fiXll+wdvQx5o4GI1mKITmhGcSeNCIfNvpEhYudNejqFrPCq/jEkTllHm6fFQIueg
	 FCBQ9K4tNDbxgMmUaR09dCuNy1HAc2PRzGw8grYgCoMl/DbN43izqUUJJlXR7kWKcNa0p
	 5I3e5oBYA3VmQXCWhFHF/9+h8eeH3MZFgEaGFCwh14ZrhVP2J687VrLzesJUIxrpkJl7z
	 s+aLClVmb5vBnqbU1f8GqUVgFWld/qroFhvyIO5vF1kEK/vXJ6NFXYqhdy1hQs5mCGLBe
	 bBO+vd6U+vavX3M8fokCHoh0XtFjIBN3jLiUp6fZy+IoYPUIBhlY0prtlriQheESR7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GQg5an8jOFSe/oXs6y72QzBN9a+UH4ryun1Z7vM2pFQ=;
	b=xm21y0d+XK8MfS7Frfl7FN2Mbz2hOBri0nHkmOnfrFPldWJV7zWc4VgsuGQ2DsPBKVO/
	 qNWFj9IbqEKXp4X9Vpg6vUnZWppQQfjOo5mqsMOUCMQlNiHmOw4hz7TUTrLDJepb92F99
	 Lekd+m9ylafmZ9QZdlPErIq7vIzEbzd3jzEujc0G6xMDpEoO3T579N/V/snq7cgQ2hS2K
	 NnXc4v3G/22f53NsQViWFPLpJgUP/FqPEfsKMnr91efQ27pcI4DXJLFpEzKLdBhayDeRq
	 NHIfOROxD29jsQiKAYw9go2CZr8nlHEGHezd0oKeBxCZ1d9NlfD/fCudeuHn3q6Bumg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TcqnTfyG;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDAD606A683
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 19:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DDAD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TcqnTfyG
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so3712453f8f.1
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 11:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798659558; x=1799264358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQg5an8jOFSe/oXs6y72QzBN9a+UH4ryun1Z7vM2pFQ=;
        b=TcqnTfyGOYlb78hdP9ZYqQ9U8TiTx13DEIi4BtsUBPZaUM0q07/9p6chImPc5H8ZbG
         ALjHlIWCl/3BIrlsVRJarxQnsnMgqrLK4d10vab3Kgt1dZXRMroDo1NDHGpwnhmS/ON7
         0IpjVJl6kbWsURCK4ttoq0CQn9HZksQHzb2LUduOd9WSsuaN0XQzkPAfT4o4h1uqej+R
         n2VKrHg8AdAaH2wPbGtIDtjtQI4dq4uCNitLaWeGfZZY16wu6xo16ibaPA/VW3Qz3h9I
         tSfcauQQlnzyCmMwFOY6nMppeOv38JR8/Ym+KGgMcgBBXwOsX7wTcd1BeHBz/hjQvXHV
         cyDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659558; x=1799264358;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GQg5an8jOFSe/oXs6y72QzBN9a+UH4ryun1Z7vM2pFQ=;
        b=VKRTRp3thgEVg5uHcedH93/mGoST49t3IqWh1DcMsPdbCakNIctbcxyeXYYtGPwZqf
         PaYpkERxMuC6S2QzwHRe2BDVftGX/bWqKhCNQiZ0LpjUNl19QmTr+78m1T+XD1zbvY6s
         ZLq5+M5nRgjLEgFSSKkgD7Dqb4ugB8h92s1qTLGCzLylIxOnv+Ec9cWa5O8m7Hn4c0NF
         F5dv+zRXssi2yy55UZJ43uc7HVNQkEvzeOyOGWmRiewldyWBN2TkAwEZoGvsiWEh6Q5u
         5y4S4WUZk2uXMbzJcWpDJmlFzOLvGX6F+UgHdqEOdPqXyzpJ5DHVFeHL9n8CJVIbJvHJ
         JMWw==
X-Gm-Message-State: AB4q+uGbo0LiQw03bAyD7H0aXBr+jifXLaheU518A/a/2+XEfKJil8SD
	wejBqRbTbJwnVcOycEhByzsu7W4ILvl6cFis2WZiNnnoDhFo5z51X48Yr8rgROcRR/2P8IhxK2B
	v6QbyAqM=
X-Gm-Gg: AZFdTZcC/EHlPKce9d8cEJNJxKAH3xABdAgdQbRXLUrYO2+JH9ijc9V5Amzr0YkKp7y
	AwSBjb/CzbiwqAFHhH/WlMdG4Uc7PELFSw5fbv8ftHphWfXHAlHQmffJbXOtT8i2upcGo6bEsmv
	t77rc1P766pGhegidfit3HwX3JwYHJGcdfHjdfjIYMHQNpggYrNAjfEVThOHrNWB/aC6ODXDISZ
	1Zzn0SPm4v6c0ZuUa4WzZ8IJdhztrrLTFBKwJOBylx7PTO5zmXaWCjVpUgUqaHxvGbVolD/20iH
	wcrnDBn8MJVd+CF1zQvX/gde3IskoHfzKxZBobMv8rugtHEJRjtelMdZwW7dJRa1F7+GvABPzMA
	PXaRHQ0cGVOwgHebVNyWTVTZoEdr4C0PqL0/w300VVFNtCK/WWf/M0h3VHo3FQgqMT4HH6u6Yt1
	M4PghLI37mRHCKUNGmYTDL+2UvaJTney2tpZpVvyTBc40HoPFQ8inmZsCKv6NmnqIyyw30Dg9QR
	UIaKRddj3HE0l02fuQ7/UYUGFE/huV/imMEMl6pRPXXbxzG5IVhcUrAbck4tpJWacpfKgGXstoL
	vMyRaU6wDXpDvzSMWjtgf9nO7pzHhwWgdYvRHldlQpvBPy49ii7S2ER5h4M60fQ0b+HI2A==
X-Received: by 2002:a05:6000:2f82:b0:4ee:6878:e2ea with SMTP id ffacd0b85a97d-4f00dbfda41mr41239531f8f.31.1798659558506;
        Wed, 30 Dec 2026 11:39:18 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm66381291f8f.38.2026.12.30.11.39.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:39:17 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
Subject: Re: [PATCH 5/9] clk: move the protection a clock carries when it is
 reparented
In-Reply-To: <sashiko-outbox-278489@kernel.org>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-5-3c515a04a7f4@baylibre.com>
 <sashiko-outbox-278489@kernel.org>
Date: Wed, 30 Dec 2026 20:39:16 +0100
Message-ID: <1jy096r21n.fsf@starbuckisacylon.baylibre.com>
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
Content-Transfer-Encoding: quoted-printable

On Fri 18 Dec 2026 at 19:15, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] clk: test: early assert abort in orphan test causes teardown
>   WARN and UAF
> --
>
> commit c42fc9cc9a135a47bbcff3b40dea8bffe92b63d1
> Author: Jerome Brunet <jbrunet@baylibre.com>
>
> clk: move the protection a clock carries when it is reparented
>
> This commit moves clock rate protection from the old parent to the new pa=
rent
> in clk_reparent() and adds a KUnit test for an adopted orphan clock.
>
>> diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
>> index 26fe5ab4a876e..d31ab87a5147f 100644
>> --- a/drivers/clk/clk_test.c
>> +++ b/drivers/clk/clk_test.c
>> @@ -1613,6 +1613,63 @@ static struct kunit_suite clk_pass_through_test_s=
uite =3D {
>>  	.test_cases =3D clk_pass_through_test_cases,
>>  };
>>=20=20
>> +/*
>> + * Test that the protection of an orphan follows it to the parent it fi=
nds:
>> + * once registered, that parent cannot change rate, and releasing the
>> + * protection releases it on the parent too.
>> + */
>> +static void clk_protect_reparent_test_orphan_adopted(struct kunit *test)
>> +{
>> +	struct clk_single_parent_ctx *ctx;
>> +	struct clk *clk, *parent;
>> +	int ret;
>> +
>> +	ctx =3D kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
>> +	KUNIT_ASSERT_NOT_NULL(test, ctx);
>> +
>> +	/* The clock is an orphan: its parent is not registered */
>> +	ctx->hw.init =3D CLK_HW_INIT("test-clk", "parent-clk", &empty_clk_ops,=
 0);
>> +	ret =3D clk_hw_register_kunit(test, NULL, &ctx->hw);
>> +	KUNIT_ASSERT_EQ(test, ret, 0);
>> +
>> +	/* Protect the rate of the orphan */
>> +	clk =3D clk_hw_get_clk_kunit(test, &ctx->hw, NULL);
>> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
>> +	ret =3D clk_rate_exclusive_get(clk);
>> +	KUNIT_ASSERT_EQ(test, ret, 0);
>> +
>> +	/* Register the parent. The orphan moves below it. */
>> +	ctx->parent_ctx.rate =3D DUMMY_CLOCK_RATE_1;
>> +	ctx->parent_ctx.hw.init =3D
>> +		CLK_HW_INIT_NO_PARENT("parent-clk", &clk_dummy_rate_ops, 0);
>> +	ret =3D clk_hw_register_kunit(test, NULL, &ctx->parent_ctx.hw);
>> +	KUNIT_ASSERT_EQ(test, ret, 0);
>> +
>> +	/* The protection applies to the parent: its rate cannot change */
>> +	parent =3D clk_hw_get_clk_kunit(test, &ctx->parent_ctx.hw, NULL);
>> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
>> +	KUNIT_EXPECT_EQ(test, clk_set_rate(parent, DUMMY_CLOCK_RATE_2), -EBUSY=
);
>> +	KUNIT_EXPECT_EQ(test, clk_get_rate(parent), DUMMY_CLOCK_RATE_1);
>> +
>> +	/* Without the protection, the rate of the parent can change */
>> +	clk_rate_exclusive_put(clk);
>
> [Severity: Low]
> Can an early assertion failure here trigger a use-after-free on parent-cl=
k's
> clk_core during KUnit teardown?

This needs an allocation failure, in a test that has then already failed. I
left the test as it is.

The cause is in the core: clk_unregister() ignores that a child can refuse =
to
leave its parent. This predates the series. v2 adds a warning when it happe=
ns.
A proper solution is a separate topic.

>
> If clk_hw_get_clk_kunit() fails and KUNIT_ASSERT_NOT_ERR_OR_NULL() aborts
> before clk_rate_exclusive_put(clk), KUnit tears down actions in reverse
> order, unregistering parent-clk before calling clk_put(clk).
>
> In clk_unregister(), clk_core_set_parent_nolock() fails with -EBUSY becau=
se
> test-clk is still protected, but the error is ignored and parent-clk's
> clk_core is freed while test-clk->core->parent still points to it.
>
> Teardown then runs clk_put(clk) -> __clk_put(), hitting
> WARN_ON(clk->exclusive_count) and calling clk_core_rate_unprotect() on the
> freed parent clk_core.
>
> Note that a KUnit cleanup action registered right after
> clk_rate_exclusive_get(clk) would still run after parent-clk is unregiste=
red
> due to reverse-order teardown, so clk_rate_exclusive_put(clk) needs to run
> before parent-clk is unregistered on error paths.
>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-clk-ccf-=
range-fixups-v1-0-3c515a04a7f4@baylibre.com?part=3D5
>
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

--=20
Jerome
