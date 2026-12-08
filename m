Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748428;
	b=4zMEOPKn+n9C2/znuSxbxNc+RSU3eSmMot8EsJlYzPt1WTMmbQIo7N0PAuoS+R3soM5b
	 3myZkbWGyoeEkB8wi6yo2Rl2VPgWmezT6CksT6ZULnSeDAEZKZyI76vTQAeHAytyouTbc
	 i+g1m3FhizDI/2Agyshj8qmsfFYE3hb2n+5aH/+L+WbxwdFf43/mmvm51wNpAmz9mwbKM
	 ppAsPwyVDJqDCEh5QYHKwMxenBzHMuzTITxGdnCXIlFVFmhXKWXroDlpLqPfKsks7etHI
	 /W3z09pfA7wR0juFl3e5kMbRTo+lpVyLAD3uwJTdwAR7UM9VRigk2o8I/n5D8Qi/JfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748428;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YHPcGJgyi26xZ86yxKpYiLIze7FGMhBTUm1rFp+Gjqg=;
	b=pzbCc+7qE28wKUkPwGhqujzp/mHZj64ldYGc6RHktjL6RKtUVq3Jvt3YMCMAf+LNKeqU
	 aT5PwKFZbhi8s4pwduAE5H0hoRyRjEOpAhKSyrAjlRVlpb+IGZJweCbuD9wTuxDKd0/C1
	 8rKUNPcN8tFQ70GlCcztFg7jr1lv4VAic1GpHimlv9pKPKNZD6fUli2gU0m+4RdhPjBOV
	 OmUeOsZy24Lr+OGeCAzdMq3pr9BAkuvX/mmbIAfCzXW23nz6tVexoXDNzcCxpgzHDMNPr
	 xuM5ufYqJUPQyFwMaGZmxMm0+W1lJ01PFYDSChHGCrUFwXxFVo8Y2VjnbjLrU2Zaq7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CsrUTYe4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5623A606A689;
	Tue,  8 Dec 2026 16:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CsrUTYe4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C57F01F00A06;
	Tue,  8 Dec 2026 16:47:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748428;
	bh=YHPcGJgyi26xZ86yxKpYiLIze7FGMhBTUm1rFp+Gjqg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CsrUTYe4F4RgicU4KuinDjQ3xcPQ3MFjfmT1Gd4yNy1eIr35sBaGrZEg/7oLpIvy1
	 Ybguj64E2nv90H8CyvhwII0VBfHRTwk08W7OA35FyHNjC7E+zmVtcveGVj3JiPkcpg
	 mHiMRvf+Z2UcrqPNeHY5Ev+SVPjtSvFSOtfwRIR+HCor9nN+wYrhyGephS8MTWryE/
	 GIbElgz3pgxkgK4wHU4fqgCwiSSiBM2IUoVu7dYZEdvL9nEadWY6/YGMzzwfCYWk66
	 I57uZlDn7Ss1OhJuht5es5HX4+wk33hnvThwtN8zx1k0GkNtfyh78pfd0Cql/92/n4
	 KSF0ScNZELqJA==
Message-ID: <sashiko-outbox-257084@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT 10/19] clk: x86: Pass struct device * in clock
 registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org, wsa+renesas@sang-engineering.com, lee@kernel.org
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-10-c6e928b44ea4@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-10-c6e928b44ea4@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 16:47:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: x86: commit message omits devm conversion in clk-cgu.c
--

commit 9ff48ec26b76fba36327f5185e91c2d929f237dc
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

> clk: x86: Pass struct device * in clock registration
>
> Clock registration functions allow the clocks to be associated with
> their provider, e.g. to track their runtime PM state. Pass the nearby
> struct device ptr to enable that.
>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

[Severity: Low]
Should the commit message also mention the conversion to devm clock
registration in drivers/clk/x86/clk-cgu.c?

lgm_clk_register_fixed() switches to devm_clk_hw_register_fixed_rate() and
lgm_clk_register_fixed_factor() switches to the devm variant even though it
already passed ctx->dev, while drivers/clk/x86/clk-fch.c keeps non-devm
registration.

Documenting that devres lifetime change in the changelog, or splitting it
into a separate patch, would keep the commit message aligned with the diff.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-topic-clk_=
chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com?part=3D10
