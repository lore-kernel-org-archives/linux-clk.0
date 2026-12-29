Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572728;
	b=hw3sla7TvhpIltiQY21uAEaPoX0Tq5qPm4cCA2+lpoE3rDT/WrhI5rgyW+656nVyEFNJ
	 pORNe0p7Bv8atBb3XjJbE+cOrC1AY6C2nIqkEfZUdTrhMyLy+BAW+VG5mv0mKtqFkFpVf
	 91pliuduZ5psgbTDsWjWFklNnIxgPJ6y8VfnFuHQNC522MbX+zEPnMjtFWUgMbcgy8+N7
	 mmDaxFSLuyrBEgnkjFGjS/O5LuRp9bQ6SBurL7t60/v4jUmu+s48Q5UokBv8vSSyOJBug
	 +BBGRmiWgoivOH58igP2CDxuIgIA/fjwkCUim1v8kH2SgUDuR6EUjgevkiiZSkBJppQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572728;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vucgBn93xsqNkjWJgtZ3A9gr+Shoa6DgQdA0QQ76yTs=;
	b=bsO839VIBn4iB/5sMsKl0H+Cbu9gDVctENrLbO1HuxjxS+Am45wqJndgnmPnaxuMYDdE
	 gDZmfHF1tGErmMyi3SxOgPAmomuCsNFNmWS6Duca/Wf+QZv+evlF1qNlxu8V1Tobjkhll
	 V355svNs4r0nrMVYeIsyABTCuqv45il3MrRer3CHTYaKqyaCXhijL1dqVMdIae9cGIDJk
	 qiQLGQ0dgSycG+TPQNtiDwTGy7Cx8ZEej99q/4rzzFxntSmBpQHMQmkLi1RDp4hZyp+wa
	 weABj9QP9Sj541YlYsK2XPcjNgnsRr/eV5YSxyJoZreSRtcrBSLPbvTC1utFp9IfM6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVXfXJVb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8442E606A31F;
	Tue, 29 Dec 2026 19:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVXfXJVb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 459F81F000D9;
	Tue, 29 Dec 2026 19:32:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798572728;
	bh=vucgBn93xsqNkjWJgtZ3A9gr+Shoa6DgQdA0QQ76yTs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hVXfXJVbsyuuV59+yawiIUwulphdoOXE7M+X1dR/Q7+WlmIWjgstzMPRotQX4P6W2
	 aEiN1FpIKD1BcSRrYHYuieWh4uLsyq/9Ks88AxDgg5KCo04FuZAeylT8Hp4aXfvvXy
	 O1i34U7sewiKPUMNavJEvwHqJOJPs9u3kAugvv1CxO7y5oX2SwHvJMOpdZogeDoLtd
	 svH6S4DeXKt0E38Ha7cfLRE+OJ4WlZpSmgO5LxC9NSkFpHr19tp+ULPpvI0JH1xOek
	 FZMDqE6fpmsSh9cbxk9NfiQZ2GajKEJET0DjGMUgwmV8mrd4kpCG5neqflWCh2oegM
	 Ojr4bPpF5O8Fg==
Message-ID: <sashiko-outbox-292013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: qcom: camcc-sc8280xp: Park camnoc_axi_clk_src when
 disabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Reilly" <jreilly1821@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
In-Reply-To: <20261229192318.19-1-jreilly1821@gmail.com>
References: <20261229192318.19-1-jreilly1821@gmail.com>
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
Date: Tue, 29 Dec 2026 19:32:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: qcom: inaccurate second Fixes trailer citing camss commit
  e7b59e1d06fb
--

commit dd94ae7ca83650a54603105a476facd63f6c2cfa
Author: James Reilly <jreilly1821@gmail.com>

> clk: qcom: camcc-sc8280xp: Park camnoc_axi_clk_src when disabled
>
> camcc_camnoc_axi_clk_src uses clk_rcg2_ops, so it keeps its source
> selected while it is disabled. Since commit e7b59e1d06fb ("media: qcom:
> camss: Add support for VFE 690") the VFE code also scales "camnoc_axi"
> on SC8280XP, which moves the RCG from XO to a PLL.
>
> On a ThinkPad X13s running 7.3.11 the camera then works only once per
> boot. CFG_RCGR (0xc174) reads 0x207, a PLL0 output, after the camera is
> closed, and every later attempt to open it fails:
>
>   titan_top_gdsc status stuck at 'off'
>   qcom-camss ac5a000.camss: Failed to power up pipeline: -110
>
> Use clk_rcg2_shared_ops to park the RCG on XO when it is disabled. The
> register then reads 0 and the camera can be opened repeatedly.
>
> Since commit b3c9799138d8 ("media: qcom: camss: share VFE clock sources
> by the highest rate") the VFE lowers the clock before powering off, which
> hides the problem in current mainline. v7.4 and older do not have that
> commit.
>
> The problem was found by bisection, and this patch was written, with an
> AI assistant (OpenCode with Claude Sonnet 5.6).
>
> Fixes: ff93872a9c61 ("clk: qcom: camcc-sc8280xp: Add sc8280xp CAMCC")
> Fixes: e7b59e1d06fb ("media: qcom: camss: Add support for VFE 690")
> Cc: stable@vger.kernel.org # v6.18+
> Signed-off-by: James Reilly <jreilly1821@gmail.com>

[Severity: Low]
Should the second Fixes tag be dropped?

Commit e7b59e1d06fb ("media: qcom: camss: Add support for VFE 690") only
touches drivers/media/platform/qcom/camss/ to scale camnoc_axi, exposing
the missing RCG parking rather than introducing it.

The bug in camcc-sc8280xp.c was introduced by ff93872a9c61 ("clk: qcom:
camcc-sc8280xp: Add sc8280xp CAMCC").  The camss commit is already
mentioned in the commit body, and the Cc: stable tag already specifies
the target range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229192318.19-1=
-jreilly1821@gmail.com?part=3D1
