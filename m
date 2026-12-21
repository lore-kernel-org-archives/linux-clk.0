Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881072;
	b=Oi05jl6XHSnhq4ypM7zdwBUNVJQVAu+q4h81Pz/fKp9S8C6ksQNFKc+F3WApD+AxAfpp
	 QXizZdWw8y7i5Hp6Vr0AqsUU8iMl+wX2ZVrq2kWWDe4hYyr1b/8/SuPS2ekMvEhPoNz/w
	 /B7kYxgg758BRuRK/EQkjccEygDy8ro7gKMwSlyfYEP8eR2s2rW5HGU0ZYiOFwHQmknfi
	 bHq6ACgbZwSXizxMXcA56cJZewSRWcoM+FGmWl7tRKYeXtT8K/qGzhpzpb3RwoA6M6Q03
	 7+wW3psRLE+SuTxqtKZXVWebaaY5oGge9tZJmRvrG5EP14HSzXnQ96rVmp0BRpo7tJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881072;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bAh6IT6pG5c5Y2Ey63xO1GadFHM+cQUpVDDrJWfJRRI=;
	b=nxfRr2T858UFQfRzGDe6jzGHo7xz2FirLEjyLhe5lxPqO1NSCCgPz1cMfeiAa9Z6ZLCs
	 nb6GmSepCSCngimP/IyLop6IDy9QdKRC1qD0MSogWdnY8g8Ps9eFH1f0FkwRaIq7s5UPn
	 ncYwJzV1XSMJlgAFJAXawKizFOBdqRNXgt7shz1QVK2Ki6d+XakpeATU8jh9SYmSLn2T7
	 jntsSIEDkLMnVN8X2W7tDMRDCVeXdvabhMudUT74enyvgqn6NGm83bb5HXblPcOalRu9x
	 OWISmO5BAkAb5g0RCf1AWqfpnzkirVXzjboqYUkVL/thhJb9ssp7WkQr8OlujKwc/Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrYlb53m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B63B606A31A
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 19:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrYlb53m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACF681F000D9;
	Mon, 21 Dec 2026 19:24:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881071;
	bh=bAh6IT6pG5c5Y2Ey63xO1GadFHM+cQUpVDDrJWfJRRI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RrYlb53mIXBKJs1awKKsTWaJIwhZBNHtRaMG7OqExWM44MLy5jyLH059M6SiwP8e6
	 GxTYNprauu5+NKbn9z9w87qNq75amE/aONp1i/TD/nw8WAKlXR7FuDCzRVD/wNh7QK
	 X2Mcb2TTiXjf8mpZc/+NhM7am/m+EpEnqYuNvjo7HVxMNA6kRkvB8DBtbbTYcotcRP
	 zm4rxx6EGEqx6IBrw6JRUHKbA84G2uJhjTwtVB+1TuvclDrcmoDwIdmrS6zUzHcgZ4
	 gwU6HJ98GEfL83oieOBHsU49MzojeMw2McroFqTvqny8bu5rqKGBzmWsRKJK+PFohr
	 d4fdBWdGgHU/Q==
Message-ID: <sashiko-outbox-282847@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] clk: qcom: gcc-msm8917: fix vcodec clock parent map
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261221-b4-gcc-msm8917-venus-clks-v1-1-3ce1fb96cab8@proton.me>
References: <20261221-b4-gcc-msm8917-venus-clks-v1-0-3ce1fb96cab8@proton.me>
 <20261221-b4-gcc-msm8917-venus-clks-v1-1-3ce1fb96cab8@proton.me>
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
Date: Mon, 21 Dec 2026 19:24:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: qcom: gcc-msm8917: missing Fixes trailers for vcodec0
  parent_map fix
--

commit b9356f752444b9e10c8a19ef37bc2f0aa2b20f0f
Author: Barnab=C3=A1s Cz=C3=A9m=C3=A1n <barnabas.czeman@mainlining.org>

> clk: qcom: gcc-msm8917: fix vcodec clock parent map
>
> On MSM8937 and SDM439, msm8937_clock_override() and
> sdm439_clock_override() reassign vcodec0_clk_src.parent_map to
> gcc_cpp_map, which maps P_GPLL6 to selector 3 instead of selector 2 as
> used by vcodec0_clk_src in gcc_xo_gpll0_gpll6_gpll4_map.
>
> Add a dedicated gcc_vcodec0_map_msm8937 parent map with { P_GPLL6, 2 }
> and matching gcc_vcodec0_data_msm8937 parent data array so GPLL6 rates
> select the correct clock source for Venus.
>
> Signed-off-by: Barnab=C3=A1s Cz=C3=A9m=C3=A1n <barnabas.czeman@mainlining=
.org>
> Tested-by: Devon Openheim <devopenm@proton.me>
> Signed-off-by: Devon Openheim <devopenm@proton.me>

[Severity: Low]
This fixes the vcodec0_clk_src.parent_map overrides introduced for MSM8937
and SDM439.  Should this include:

  Fixes: 6be1f55f33f6 ("clk: qcom: gcc: Add support for Global Clock contro=
ller found on MSM8937")
  Fixes: a6df111d55ff ("clk: qcom: gcc: Add support for Global Clock contro=
ller found on SDM439")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-gcc-msm=
8917-venus-clks-v1-0-3ce1fb96cab8@proton.me?part=3D1
