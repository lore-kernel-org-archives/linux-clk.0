Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679623;
	b=mFUYTZ05q7WRueSSlvbOxk+fWDM5FIMXUg0YgJaUJlInJcTJRId0JtwidFnCBHGaj8Bs
	 jsVejATzeVb4B89K4HUVghutl/X7vlZIpNQ1tMD+sRf1UonujTcHP+2W7myHre9ilAdOL
	 nKy62m6j8xzfiSBKvbnWrj3c64LwjV2DNCiIe4J/N//Hx+47QZX0buzFfl5AP9XcBnEGP
	 TxrrTx9ZY2K74GNhHiRFYc09PZW2pQn23+EiRCjYwUfbhV9205wnqWQKp76u9KidznR0W
	 V10daC2nwOA332K+OyTVApYIsMhVmY1hdknkv04d/TZ7bJKZjpkdVJScUCh+hVon2XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679623;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=swNtQVVbKKKW3WpsK4pLkchY3dokC6r8ZkUY2E3Y/20=;
	b=dJY8jKnxIh+O2cxdR78IKgt5Y0j0bAh9Q+SGOqTooNcWXPhhrlpkfiq+DXZmLgJ4aduk
	 VMPs3dMV7dEfWdLv5h9n4xp/kqJfu9r/KB7VR1jCun2EpPjsLVWbMpbx90s7c91ucmyjq
	 ngrAGWErVuUn9Ve/kdsRvHnsp1uDP0LUv1cpPcmiXKfheNGtx0mMiXiaCeIt85SAlo66G
	 f5Q0m9fksQBTsrPbGmcfhCdYKXkIieg4rP58GFNYC/9fLib4S85Pruuob5Z/1cesHQsTO
	 3MYf2jflDIge3jHxcExlH/Q9npvxm3e/YjXEsCeyyWwyjrIFQLGtFCcIIJCUm9xFeXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Uw/wUFij";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C02606A32F;
	Sat, 19 Dec 2026 11:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uw/wUFij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 779A91F000D9;
	Sat, 19 Dec 2026 11:27:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797679622;
	bh=swNtQVVbKKKW3WpsK4pLkchY3dokC6r8ZkUY2E3Y/20=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Uw/wUFijYgGteZ1K6V46AtT/tYElKA00onc1CN53ttW9kcPTDQr4abHVnSHJlzQd1
	 BBv1vNnodUJl1M9tozJcpw57Vpd+SKawMaN9Ku8tvrMcpqhJxjW06smPIQOrqDQpGX
	 HoZa9noY8XG/ROZ6sxA0wAsNjpeuXtuMzWsvhbFEWrUtNlOpRrAXnxDHSTWPeLZdiz
	 TSEVgMy0dhhalSEGq6hH3Q1WC7yv3McbwmWIv9enHY5zakY45148Nx5SBvujvDhCoe
	 NhHsDVVzpmEBng7ljFLzQ6OYHOfOTpAld7pVJcZY17d52FiSMEIruYmBC0cTuz9HY4
	 Md51KLlsz8f3Q==
Message-ID: <sashiko-outbox-279393@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/9] media: venus: vote the CX corner from the venus
 OPP table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261219-fix-8996-venus-v2-4-ad8a4f82ac14@oss.qualcomm.com>
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
 <20261219-fix-8996-venus-v2-4-ad8a4f82ac14@oss.qualcomm.com>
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
Date: Sat, 19 Dec 2026 11:27:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: venus: leak genpd performance-state vote on remove in
  core_put_v1()
--

commit 5b66d756ebf52533b509166335807ad1f8b5cf76
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

media: venus: vote the CX corner from the venus OPP table

This commit loads the device-tree OPP table in core_get_v1() via
devm_pm_opp_of_add_table(), tolerating -ENODEV on platforms without one, so
dev_pm_opp_set_rate() can vote genpd performance states for the core clock.

> diff --git a/drivers/media/platform/qcom/venus/pm_helpers.c b/drivers/med=
ia/platform/qcom/venus/pm_helpers.c
> index e1a2e8e24428e..d50426b580722 100644
> --- a/drivers/media/platform/qcom/venus/pm_helpers.c
> +++ b/drivers/media/platform/qcom/venus/pm_helpers.c
> @@ -350,6 +350,10 @@ static int core_get_v1(struct venus_core *core)
>  	if (ret)
>  		return ret;
> =20
> +	ret =3D devm_pm_opp_of_add_table(dev);
> +	if (ret && ret !=3D -ENODEV)
> +		return ret;

[Severity: Medium]
Can this leak a non-zero genpd performance-state vote on driver unbind?

When runtime PM is forbidden via power/control, pm_runtime_put_sync() in
venus_remove() does not run genpd_runtime_suspend(), so the OPP vote set by
dev_pm_opp_set_rate() stays active.  core_put_v1() is a no-op, and
devm_pm_opp_of_table_release() removes the OPP table without clearing it.

genpd_dev_pm_detach() then only clears default_pstate before
genpd_remove_device() unlinks the device without re-evaluating
genpd->performance_state.  That leaves the vote stranded on the power-domain
hierarchy, pinning the shared CX rail at the last corner after unbind.

Calling dev_pm_opp_set_rate(core->dev, 0) in core_put_v1() would drop any
active vote before genpd detachment.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-fix-8996-v=
enus-v2-0-ad8a4f82ac14@oss.qualcomm.com?part=3D4
