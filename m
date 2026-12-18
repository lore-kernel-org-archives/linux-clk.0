Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591640;
	b=vxTrI7OfL28TGZYcsXQJhKQZMdxgQsHW8DNU41UzvOYGL8CcZG+BESHN+9WsM2NYtQsi
	 pHxF49h7dkEXokYw/x4S2+TvoWapwpimSShqKyeVZSZ4wnXH4ifupc4qq6tnCJ7z+ddmi
	 xcLt0019S0jS7TsEjbMv0Lw1Yy5Urd52IkgjafhONedQu4Jh05UgYmkqgtQfEIk6r2G6b
	 cg7/XAnrUUknxfRaA+ZS2gnoUEg9E2kYODGxLww2kwhJbv/b+RUM/RHeQ9K2Le8SE5g0/
	 BqIJQZqCaB30PqGVmPa4NNiOx2y90qz72/TtsuiKRLo3I3wccu6wyIJHP7KGUugWz3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591640;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ktpoQ6FE/3D1J1Ca+CSew/THfQ69gA9awkYNm+m1MxQ=;
	b=ECxr2Kg/v4AFV1pGUI2If9QU4RBfN0gpVDnAvgG0FtcDAMqrluDozTkYrvdf7sclAHIR
	 wA4E13qOPibY0vZ/3V8Uu39NvT46aIrwQN+OLvvMBnXZRHBVLKKYR0Sh1zapdwqyIf5/u
	 brOJbAAGQ2552H0QO3NwFY+nzLZWJjEwqVmhwvoHDIxkFozLKSTiVvELap/pAjGFLq3Hi
	 FPwInKCnck7FV0wUNLj+gozPiVYTptbrAkbIw8qDXtilxO6QOpuyGdaxukrW83uPguZ7Z
	 Zo7S7vd15FPa12Bd7IVWFyg62D9JZF/HozjfVXllrKUNcGqGquSjzg5I6g+r+k8LKlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHBGzBHY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE52D606A32D;
	Fri, 18 Dec 2026 11:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHBGzBHY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 580E51F000DB;
	Fri, 18 Dec 2026 11:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591639;
	bh=ktpoQ6FE/3D1J1Ca+CSew/THfQ69gA9awkYNm+m1MxQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KHBGzBHYqhKvLdI1+FOo2y4MKLLjbjAYZzsBRVt5fifAlJ1pY5v+7jML0LG8OeLCB
	 ii8T+AMHkA+O/nA2gygkFdWUdYTnBKn4agKUWg3JWgU8DpSG8EzTOQXocZz7fni6Wz
	 JIetw9mY7EBt4i4B9cslQJW70LsRaZBhQLaF9QVhb9ZWWVlZIxKPMFilOKMM3LL361
	 3UGAXhdgRWzcQNAYq4/3RxRjsFAiT3nW/h9yYYLZdSYEIfQd4YN4Z7va99zlHGgIYT
	 GHT4+ta1Ep6S8rxnjok6Rlaa6QWvMHHu9dSx8IxLdpk4V22/d+45V2R2ywGzDYq46B
	 jnkz0jy441iGQ==
Message-ID: <sashiko-outbox-277397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/8] clk: qcom: camcc-sm8650: Add MMNoC voting for
 camera titan top GDSC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-3-b4865dc93199@oss.qualcomm.com>
References: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
 <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-3-b4865dc93199@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 11:00:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: qcom: camcc-sm8650: missing Fixes trailer on bug-fix commit
--

commit 7af0350e86bc68dd19a16f1bd68ff0ae7a90ce10
Author: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

> clk: qcom: camcc-sm8650: Add MMNoC voting for camera titan top GDSC
>
> If MMNoC collapses while the camera titan top GDSC is still enabled,
> MMNoC can get stuck, causing subsequent bandwidth requests also to fail.
> Fix this by explicitly voting for MMNoC bandwidth while the camera titan
> top GDSC is enabled.
>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

[Severity: Low]
This looks like a bug fix for cam_cc_titan_top_gdsc.  Should this include:

  Fixes: 09ea421652a8 ("clk: qcom: camcc-sm8650: Add SM8650 camera clock co=
ntroller driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-camcc-tita=
n-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com?part=3D3
