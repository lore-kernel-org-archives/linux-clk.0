Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289553;
	b=zut1nJ84m+Q04BqaabZHKtc3TkUKevEuBkxwv6+cqoeYM1OTEDum+BK9+PG4rHqSsYsd
	 sop+XvQRIaVrDXfHlm0+oj1/l1LNqyrRUdnYuHs3C4NYkCnQJ863GKBAYNrH82odiRpLP
	 ACvJFVbcT5ug5NIr7TdjyAPVGvew9lzL1e++uAoL8vwbHa6AIqpXYnNFxW5Fse2RspgzK
	 yB89dVrqgun1DjivIWQM3AQGl22kZhuG+AzETu/Y1y7K5Aud/f559u88Boff6RxuP+SEu
	 Vqma7Bj3Mbc9xegvzhu51K9ZK3SYl0eZQYa+1J41goVOjq00ShHveQGd3/0/8PBRcZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289553;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ahe7NQbKFcLwfXjpA3m0HMPNLeQxDAQQs793/UTEG90=;
	b=H7swn/zveX7Xqgl1++FVBzT2e3sRUYeO9K4UlbYkADO5gvptGVKY7UyiXEcThTz7Ad/S
	 JevFF47i+PnY+5WOGz4plOsn1gl707gZgzvw54c9moDLxjV9w5w9iYuXgxQ6l/19tnbtK
	 h7xJx0SPg4tlcRzekYcExeVRMWdaQPF+iBez+CAeYgawoG2BQJQEUnijX1kjpteSE09kN
	 y/Y+tWECEV0R27W9+umdtIEye/AFniReyBMcqnc31dAtL1B4840E8HEiEQz34zAb6UJCf
	 MrW/K1BroA8IEhn8g+wBPeCiplf7QK210UxT37tcQnm+bdyuSc/mp54QGu5ipJpdiYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ni/atAxh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31297606A68A;
	Thu,  3 Dec 2026 09:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ni/atAxh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B36D01F00896;
	Thu,  3 Dec 2026 09:19:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796289552;
	bh=ahe7NQbKFcLwfXjpA3m0HMPNLeQxDAQQs793/UTEG90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ni/atAxhpsKwOdLYRXfoY5yfhwS15EuVGqVMYGCrJV7s0BSx8oOLZtQMjqVV/Gc8m
	 ZrYm2cjAn56cm0fg4Nv3baBpVj0nxFG6cwCtWwGxYy8uRomb1o4LuCjA890+F9xQTc
	 qcwdDkigW22+m8rxgMUnqzHKc2LvA9eXG23aKOEthp9D+wc6h4ilBRC0XPCQ+fztux
	 TubWJqpLy7znJfcKngnmgWZ1N0kitjyWhpUS9hcZfLZJ7gfRVBvyPTZMtFnqou5cmW
	 zvIBom1/t3GdYzqVs6DwrRp9T4TC1mSh12fC7ezhR2i5fx3bkw5tH1Jq6ADaCgw/Bg
	 V0ObifyX82bmA==
Message-ID: <sashiko-outbox-247445@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] clk: qcom: camcc-sm8750: Declare icc path
 dependency for TITAN_TOP_GDSC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenmeng Liu" <wenmeng.liu@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203-camcc-fix-v2-1-9c7616480ce9@oss.qualcomm.com>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
 <20261203-camcc-fix-v2-1-9c7616480ce9@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 09:19:12 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: qcom: camcc-sm8750: missing Fixes trailer on bug-fix commit
--

commit 3f8a851585cab497f8ea4a11af7104008781fa30
Author: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

> clk: qcom: camcc-sm8750: Declare icc path dependency for TITAN_TOP_GDSC
>
> The TITAN_TOP GDSC hosts the camera NoC (camnoc). If MMNOC is left
> without any client vote while TITAN_TOP is still on, MMNOC attempts a
> power collapse while camnoc may still be active (QACTIVE high). The
> power collapse then gets stuck, and so does the MMNOC BCM, so any later
> bandwidth request through it times out in RPMh:
>
>   Error sending AMC RPMH requests (-110)
>
> Declare the interconnect path for TITAN_TOP_GDSC, so that MMNOC is kept
> voted for as long as the GDSC is on.
>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

[Severity: Low]
This looks like a bug fix for the SM8750 camera clock controller driver.
Should this include:

  Fixes: f9580bafd39c ("clk: qcom: camcc: Add camera clock controller drive=
r for SM8750 SoC")

Note that backporting prior to bd09d87c55d6 ("clk: qcom: gdsc: Support
enabling interconnect path for power domain") also requires GDSC interconne=
ct
support.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-camcc-fix-=
v2-0-9c7616480ce9@oss.qualcomm.com?part=3D1
