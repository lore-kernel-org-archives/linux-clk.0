Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839989;
	b=iQZJySuk3OtANukgj5agwqfbhzZINR7c/7Eoeh0vJHtlnYvZWu1X9EHWupDfR2aeAjoO
	 8F0WEdo363wZMZWVs+r6qyYr5SAWzfgJrJB8zH7zx271mHGQWUiqj6th1165l6Apkxk1y
	 dBRxuWc3wXyRT3fboEwzXgN/ycZUqPNsAZVDNKiwFPgCCmuqvZK3ALhz0F08846hcSiZP
	 /DfpkOlgQGaiiLB/ylbOqyy47MIJdUUSHwVPJqHMd+Va6Pvta1JnrDW/w1bLneLaah8/X
	 5PPtMHSQbzZMpwSkN/iNkPctud2GsgnghA1qbVfP4yq1W74riqrs5o12qFoYtBkgUvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839989;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9oGXhzvzUk/Cc30d0rbFjbLiOqzB6Fj1BQ7YuG3v4zs=;
	b=w6aq2aeSX+zbsKSa07OD2iZueCVr6cP7ZedDA88X1HhSAUTDYoXDBTmj1QSnZbomC3HG
	 WGb1Q4158lg4jt6rwyFvOp92zLVEonqfaR/uT1G9PTD+2YFEH7oXbrGQTcQh/3Z/mM7Xn
	 erWrrlRuHYjq6RRNO6ws4iw6iItxwjrMscd0YU7YqrHwcTmaKYiLwoV0kGpURMVycT9X4
	 NAs6gO6Sd8lYPWCSM2Vrb4jQiUs+oMJESsMqGE/YslubXl/iOQYgtoWN0Jp/oigA1QjmY
	 TH9erpI+lT3HzF86PeCOg76w4tlhMcCwrJqlDFmhp6LUyOaBDdnjfDK4Bh+Y6nkiTFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1SMxyND;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D21606A338
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 07:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1SMxyND
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3EE81F000DA;
	Mon, 21 Dec 2026 07:59:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839988;
	bh=9oGXhzvzUk/Cc30d0rbFjbLiOqzB6Fj1BQ7YuG3v4zs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C1SMxyNDGieOZqYnesymP7sL9FmS30s+ies7wuQx1Eu+LpFsfjmHjCGnJFwg7mKd5
	 LuFPmiAE61DNm1mIrdlsyi4JFqBWisx1BXKxhS7Mi2Rna21vYmTV/lH3HLBqnYEpdz
	 FZuwAnbmEtQVwghtZdfweV4zK0hzuD2E0VQ6SkjcxgB0IgJ84MV1x0QxCh4+vGKyIG
	 Zd9cSlVTOl+x15bABC+UttsWT8Kkv2s/Y77o/dDpL67mqhNn0amiCfz24zBeHc61qW
	 MdP0a2A02/uW0hQ6jkgtnH7Oq7+YR4Bj3PaHVIubJ714MTqadMJsChHZgWuvYI55lU
	 axQU3UYX4Tulw==
Message-ID: <sashiko-outbox-281164@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: qcom: camcc-sm8250: Keep the GDSC clock on without
 registering it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Peterson" <emcp@enser.io>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261221-b4-camcc-sm8250-gdsc-clk-v1-1-999d287f8fe5@enser.io>
References: <20261221-b4-camcc-sm8250-gdsc-clk-v1-1-999d287f8fe5@enser.io>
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
Date: Mon, 21 Dec 2026 07:59:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: qcom: camcc-sm8250: missing Fixes tag for cam_cc_gdsc_clk
  suspend fix
--

commit 608a8cfc53ac2c6faa9ebd21054410ea61ca42e7
Author: Erik Peterson <emcp@enser.io>

> clk: qcom: camcc-sm8250: Keep the GDSC clock on without registering it
>
> cam_cc_gdsc_clk is registered as a CLK_IS_CRITICAL branch of
> cam_cc_xo_clk_src, so the clock framework keeps that RCG enabled for as
> long as the system runs, whether or not a camera is in use. That holds
> the camera clock controller's bi_tcxo vote, which keeps CXO from being
> released in system suspend.
>
> The other camera clock controllers of this generation (sm8150, sc8180x,
> sm8450, sm8550) do not register the GDSC clock. They list it in
> clk_cbcrs, so qcom_branch_set_clk_en() turns it on once at probe and
> nothing holds its parent. Do the same here.
>
> Tested on a Samsung Galaxy Tab S7+ (SM8250). With the cameras off,
> cam_cc_gdsc_clk is gone from clk_summary and cam_cc_xo_clk_src is no
> longer enabled. With the cameras on, all three sensors bind, and the
> rear and front cameras each captured 20 of 20 frames with no camss, CCI
> or GDSC errors.
>
> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.
>
> Signed-off-by: Erik Peterson <emcp@enser.io>

[Severity: Low]
This fixes a bug where registering cam_cc_gdsc_clk kept the camera clock
controller's bi_tcxo vote held during system suspend.  Should this
include:

  Fixes: 5d66ca79b58c ("clk: qcom: Add camera clock controller driver for S=
M8250")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-camcc-s=
m8250-gdsc-clk-v1-1-999d287f8fe5@enser.io?part=3D1
