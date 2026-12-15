Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342266;
	b=QEBpkhcbqXzUT1pAhiQ5dZEpygrIbLR2sgnFO+HXMbN7pNukUoEYAOlsxAezlGqtCvs4
	 xJUJuAkq64Pnp73zFjFYpQIjBnwIIEuuG5iT6Oa/N6P1xjGKFEjH9ol6VvfuOLsUK/3Dc
	 Snuy4f6a4ad6XxScEcd3xTXd2devx05MQnTFgBoTOQdq1dPJhTsCSB5gLbfFsm8TdONMb
	 0DLq13Wso/S+oZLp5bVUSDq4CNBXnjVPYsT92WJzZIMWy7d6wAYRYdSPQ+M85N8IAU6ht
	 AVaOW8UrXZ1a0p8qACVzxtvRbr+12404/cU5CWgJbbkPzEtz6/3r9K+DR/j621QcUZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342266;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2yww/2oLmgHLHKHVjcxy0dzA5iGUZycb/mofCRtdh9s=;
	b=ZgJwj3BaUnDgYLEgkDk+mQTkjRluN3ufv041EGab7A4NWs3tMCjJGD9wzQzO2smeMYIB
	 RoDNuGXQyu6kyjkLTYdow0uj+cpQSLiI4RLsKMx6CUic0xaAol4DZUTZapx4hvvagO+F7
	 p+I8hFkF4aEg8fmX5NbwKTmzxZgXl7WXnsmNlU+Ejf8TygOYWFlU7IMqIyMnNC3q80mUA
	 uqkIKLhNS01TeyTYbWGe1C/j5EM6iNLWTeF2Romq7VDfJAScebcEmwk7zJzNmEKLMf8+H
	 31l2ug2j4sweSCWGmw8YGhxnwTYJKF2aa021HvMAZjjeMXa+EkSt1yXbdw7kvCdsjRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLiXPmUe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329E5606A31D;
	Tue, 15 Dec 2026 13:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLiXPmUe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C8221F01565;
	Tue, 15 Dec 2026 13:44:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342266;
	bh=2yww/2oLmgHLHKHVjcxy0dzA5iGUZycb/mofCRtdh9s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MLiXPmUe9bR2bz9weQg3Nkkbx1Rt9gTyNJPfPH/oAcviKlwWV1Em2eU4HFmlrlBdg
	 M4OMvBxsTC+EQqe6TJrHpNEZjaozB1TBDKCyKUfSAJIGtAf7JYqAeCsTOoRYdt+KhV
	 2rDgmTGvu7eqA7QodeiYqx2TM/1LHhXnE8zO3BgUZ3+F8U7Wi1H13fF3fSFu5B0niz
	 HTbq//cnw3lV0vSasvGFhVPmiB0+E4s0Oi9W/1zlpPH37/xy1ucpF/03X0o8tbdrbp
	 +/gP/r+gXBXD+4kaNZ1UPqU2ooP/r5mNnpHa9dsMXYAUdJFNchx3gwJHA6H07Or9FN
	 4YgVkroFrWYeQ==
Message-ID: <sashiko-outbox-270710@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/17] clk: qcom: Add Hawi GXCLKCTL support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akhil P Oommen" <akhilpo@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 13:44:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: qcom: missing NULL check on match data in
  gx_clkctl_kaanapali_probe()
--

commit b37e1f7f07432b84b69e5f880c59dbe7bf3af4a9
Author: Taniya Das <taniya.das@oss.qualcomm.com>

clk: qcom: Add Hawi GXCLKCTL support

This commit adds a Hawi-specific clock controller descriptor with the
additional GX Malu GDSC power domain and selects the descriptor via OF
match data in gx_clkctl_kaanapali_probe().

> diff --git a/drivers/clk/qcom/gxclkctl-kaanapali.c b/drivers/clk/qcom/gxc=
lkctl-kaanapali.c
> index 8b71dc66ebbd6..5a66d2161ea65 100644
> --- a/drivers/clk/qcom/gxclkctl-kaanapali.c
> +++ b/drivers/clk/qcom/gxclkctl-kaanapali.c

[ ... ]

>  static int gx_clkctl_kaanapali_probe(struct platform_device *pdev)
>  {
> +	const struct qcom_cc_desc *desc;
>  	int ret;
> =20
> -	ret =3D qcom_cc_probe(pdev, &gx_clkctl_kaanapali_desc);
> +	desc =3D of_device_get_match_data(&pdev->dev);
> +	ret =3D qcom_cc_probe(pdev, desc);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Can desc be NULL here?  If a platform device is bound without an OF match
(for example via driver_override), of_device_get_match_data() returns
NULL and qcom_cc_probe() -> qcom_cc_map() dereferences desc->config,
causing a NULL pointer dereference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-hawi-gpu-v=
2-0-25da554ab8bb@oss.qualcomm.com?part=3D2
