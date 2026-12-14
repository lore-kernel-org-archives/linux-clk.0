Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260526;
	b=lvX0PdkTPNv1/whfLFTfhrQ1YHQeI1mpJ8Qj4B1Q4afU0LxkPvY4b/A/ZT8BGACBCTm0
	 2q8qvx7F4PLftorvvWH4/g4nv2tTdRTFLZztkPxrXxUjlyijykXPFN3QKUqNLfBS3VbMI
	 ZeSn2XHi26/0gK5xUnK7+1LycWnkz4XM8OInMqkg9BKn4CK6+jLB45aMw8zQ9HCCx6OGU
	 HTtTiCV0uD8D9BygXJmscNM/y+CCWt1ryT88wAyb90YvFRUZ4STjKIUTkMZ0pWjWuqym6
	 N4mEhRBNAOBkZQlcB8ZNfDsGk3uPgDx6DFHk/4L6ywMH7SpcgkEFbUVullCF4Nc+7jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260526;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N/Sm3wp+9tux6myEIhBHZreMC8b43/8MPySLqa18f1I=;
	b=hgw63HFtoyZTlgrvRZwhS5HHCzLaPsz2zk6gqW7yY0GNWiNN2nkwoO/P0p7o3DRc6gdQ
	 VPeLz3X1YCzH1kijm0oOhTkVzbSXkt7eyCBwCCHF3ro+sSuOOFAG8s6QZo1KtsQ7fY9ld
	 Hl/mLBPM9F7y6KAHt1NL4F9DvV4bqV3k4GftLhDAwqeCGLI9fpHmmbIEWAqpp8xRUkOw4
	 PWSAJ3v+M+XcVRSlKHP2KSw1/QB4tvE0bDL+nryZOwhZcS+sD5HpaCvtaSEiHINvcBIdD
	 J/w9T2rj1+RQZz6ipzHqCQZnNrS7BtpKf7wbSyV96+g+iCT96+TJQIx8GVRhVwe9D4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IlPap9ni;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE2E606A68A;
	Mon, 14 Dec 2026 15:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IlPap9ni
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5C9A1F00936;
	Mon, 14 Dec 2026 15:02:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260526;
	bh=N/Sm3wp+9tux6myEIhBHZreMC8b43/8MPySLqa18f1I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IlPap9niQ5bvksw4WPLx3fC6nkIXYgt5oBz2nsCa2gilT9fs3819aBRr3Py5DNK9L
	 kw/fXD+2GHOFpLamWJ9jvxFbJXct9G/7Xsd3tYu34jWpGkTlUmy3Iwwf4XG1OGsNoi
	 YBFukG4CghD1uHh0Bs1VQ9T05r2Fe9xeZ4NRw+RFFRhWs73Gv/JR1zZ8X7THXO8zS8
	 y9sEbDOKa4LkhczOVzqmxBokise2yh3PZkHXIucE6LadzHiEAVvN9/P+oLNgYM0hVk
	 tU2vQG99lFM1lLceSGzscF8c5N6HRnzOrpQVlWm1T47mV6deMW2RwRidnrYAQqppLM
	 BGdLmhC8sp0XQ==
Message-ID: <sashiko-outbox-268800@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] clk: imx95-blk-ctl: Fix runtime PM and APB clock
 handling on probe errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Laurentiu Palcu" <laurentiu.palcu@oss.nxp.com>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261214-imx95-blk-ctl-fixes-v1-1-7470d3fd7879@oss.nxp.com>
References: <20261214-imx95-blk-ctl-fixes-v1-0-7470d3fd7879@oss.nxp.com>
 <20261214-imx95-blk-ctl-fixes-v1-1-7470d3fd7879@oss.nxp.com>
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
Date: Mon, 14 Dec 2026 15:02:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: imx95-blk-ctl: imx95_bc_probe() leaks clk_apb when
  suspend is blocked
--

commit 7d13ff079835c17de27334b7046ca6fbbf10486e
Author: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>

clk: imx95-blk-ctl: Fix runtime PM and APB clock handling on probe errors

This commit checks the return values of devm_pm_runtime_enable() and
pm_runtime_resume_and_get() in imx95_bc_probe(), drops the runtime PM
reference on the cleanup path, and disables and unprepares bc->clk_apb on
all probe error paths.

> diff --git a/drivers/clk/imx/clk-imx95-blk-ctl.c b/drivers/clk/imx/clk-im=
x95-blk-ctl.c
> index 84b6609343b15..d377273f2b6d2 100644
> --- a/drivers/clk/imx/clk-imx95-blk-ctl.c
> +++ b/drivers/clk/imx/clk-imx95-blk-ctl.c

[ ... ]

> @@ -462,6 +473,11 @@ static int imx95_bc_probe(struct platform_device *pd=
ev)
>  		clk_hw_unregister(hws[i]);
>  	}
> =20
> +	if (pm_runtime_enabled(bc->dev))
> +		pm_runtime_put_sync(&pdev->dev);
> +disable_apb:
> +	clk_disable_unprepare(bc->clk_apb);
> +
>  	return ret;
>  }

[Severity: Medium]
Can this error path leak a reference to bc->clk_apb when runtime suspend
is prevented?

pm_runtime_resume_and_get() invokes imx95_bc_runtime_resume(), taking a
second reference on bc->clk_apb.  The cleanup path relies on
pm_runtime_put_sync() to run imx95_bc_runtime_suspend() and drop that
reference before disable_apb: releases the first one.

If runtime suspend is blocked (for example, power/control set to "on"
before probe), pm_runtime_put_sync() returns without suspending.  When
probe fails, device_unbind_cleanup() calls pm_runtime_reinit() without
invoking imx95_bc_runtime_suspend(), permanently leaking bc->clk_apb.

With commit "clk: imx95-blk-ctl: Don't take prepare_lock in runtime PM
callbacks" later in this series switching the callbacks to clk_enable()
and clk_disable(), disable_apb: will also unprepare bc->clk_apb with a
non-zero enable count, triggering the warning in clk_core_unprepare().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-imx95-blk-=
ctl-fixes-v1-0-7470d3fd7879@oss.nxp.com?part=3D1
