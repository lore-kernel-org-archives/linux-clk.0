Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290148;
	b=krSH7VovKd1AJMZ0VU0Z/sWUrHz23Rpx/nuB22uYmVqj/t1JkJy6Iz26sEdaXZeQ2kLy
	 YCnTv1XPoEL0D8vfK+kNp6YbnuXirlel0hEK0gwJJwvXNJtlc+JutGoA0hhIlHFCO++CM
	 DgVrN1gk0Bm49g4HUAcsEtag/rxTmfzFxBA49BplfPEi/zsYQWXjntUobyqFnfRK+2Cfs
	 IZkbJq+sXyzVTDyZgHy1sk90HSGZq6GJXgM2RzuKY/S/TWEexcOt0jC0GVGkds+eCK3ey
	 Zn5+dMorZuSeF+lS6D1Kwt3x5A11Gz0fevObSgIV1YcX8zPJ0CPLyXN8HCxQyFCVY/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290148;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jdtKKpSohFsmZRGA1jmk9ksqbcZ82nnE0K+rtZhHKZA=;
	b=YQEk0xVcY8Oo6wpiom8hn2xwmQeK8meSHvGw3AIPdRsC61NGWWkI9lVr15R0+qKq/SzH
	 /MxjRMDFIRxApDted079FazyMmL3tnJX5Q6Na/8r57GuB6n6ZnaFYt4FDxFl5hVlhcWUF
	 lsRschpfgUgOzG0LRw6ThdE8aF+TC/R0h/pkstWQ3NO8xBpX+Nr4maWQAb3FXhr1Gsadz
	 f4GqxcHUEotbcxH8asUqq43FI5OIwb68XxRlcMwk1eOI+3vDuZnCp0E3ZZezx1cFQ/SBJ
	 pFEDBJh0Xpe3WPVkwngoHt0Y9vsYQhNE8gBFFsY637nmw12C/MMYKGCtMPK1F4oRWow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QosPYz/y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1348606A322;
	Thu,  3 Dec 2026 09:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QosPYz/y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F8D61F000C1;
	Thu,  3 Dec 2026 09:29:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796290147;
	bh=jdtKKpSohFsmZRGA1jmk9ksqbcZ82nnE0K+rtZhHKZA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QosPYz/yGH9KH8axntvzBBWErg9EZ+IpoNBDLMDlHjEIlBRCm1qrrvG7xtjzCt3aL
	 Y+ivPyW/HqLrvTX6umbvKQlYyBZvvve15BoEVLtSszt88MCulsYtptVdOZkS45Utnq
	 zkFge7J4H9wQ7Xyav/neKz/KeJ15Rs/oBy8sHZoGEQXMaumNieWWtEFglwmfgJaCro
	 nxcaA6vuh8nPYyE+wnMbZ5WTLeRDJpsGpGExLeArhc/3jVQu8MZaQ/R6rn7TrO0/yu
	 UFFDiRQXDJhWun8p1pzh5d41BckVQ3QJHkv8i4ubuu/dwhtrLOU/46TynYKrp/Hm1u
	 gTDXp+C8R7Ynw==
Message-ID: <sashiko-outbox-247462@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] clk: qcom: camcc-eliza: Declare icc path
 dependency for TITAN_TOP_GDSC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenmeng Liu" <wenmeng.liu@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203-camcc-fix-v2-2-9c7616480ce9@oss.qualcomm.com>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
 <20261203-camcc-fix-v2-2-9c7616480ce9@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 09:29:06 +0000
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
- [Low] clk: qcom: camcc-eliza: missing Fixes trailer for TITAN_TOP_GDSC
  icc fix
--

commit e866942ba234b159d381a2344a22ee56bb4e7d38
Author: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

> clk: qcom: camcc-eliza: Declare icc path dependency for TITAN_TOP_GDSC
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
This fixes a power-collapse hang on cam_cc_titan_top_gdsc, which was
introduced without the interconnect dependency.  Should this include:

  Fixes: 115631176f8a ("clk: qcom: camcc: Add support for camera clock cont=
roller for Eliza")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-camcc-fix-=
v2-0-9c7616480ce9@oss.qualcomm.com?part=3D2
