Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480315;
	b=kW4hnmQJIzAGoyfW+nKqYkYom0hzD8tGu9U8TF4kx/NtpoSBfivm6VY3WizF34jmb43n
	 nkUa6dJw8jSy33O6IBc4xWYn1958rVYJOVFknV54xboJ7VFFFg6+nh5VzEm6uTLbR5fkV
	 PhLToxzGhKog6t3OZYaDhCNlXjUPtvnaaYG4TM25IPZuxUbRbUmK7WmEzwuD2Mk/6/mBs
	 a4fvQxAVlaeysfiPn5/74HlST4rPY2S5LwjDoGpox+g42JPcKKusnemsNqec40DWrMga/
	 +IroL5KB4CPEgin0Orc+LaMvH48M0hwY6xuZkXQdgzP8qPCBMip7fNlpUSeLb+Jedqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480315;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wq6t2MJZfCG7t7A25+Lz9eDHFNJHKVFRJHtwwr9Bn2Q=;
	b=M74VPmqQ66L0C8VzTTWthVsKJexEWwISyQ9iUy5TlBXSouvvF3+fgAR4tmsxxTwGqSBs
	 8F+cLYsKRH+JW57S8saE8guDGDNXw7a835qGf+t+hJjrrskTRfrDANNWK2vnFP2dsbKPY
	 GhRX2ARhotSwlNPdQkfEZEEnzGTWtxeMiZ6VkyvBM14F6h0RGm9eOv/NpOHS5itTJGgYe
	 HcZvhk+T+Rst2lFjaSXE9DCJg5Iqau7yZC0UL/qeeMCa5HdCRK2r+/gxi4OW9dmOljr6/
	 KkB/H/EpE/8sEXHK5u1PgTige+z6whMxa/EJhBU33VHmjuSqsWvzbl5WBHkB75dBHrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjsSSwZo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83418606A31D;
	Thu, 17 Dec 2026 04:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjsSSwZo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D364C1F00936;
	Thu, 17 Dec 2026 04:05:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797480315;
	bh=Wq6t2MJZfCG7t7A25+Lz9eDHFNJHKVFRJHtwwr9Bn2Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UjsSSwZowbyDdkTEwpk+eyo6vpp8Ar/NBj7/SuJqjkxlTS40OI+bCddHefB25WUzK
	 PpdBBw0DlwQBVwLk3wdLwOTF10yJ2qsKPj5ulkUueY1B8ArlV5LRx6n+9ElHVRrYDh
	 mqX0nbSLYD+HN+I+Oo3BfHfSjs6+qbnhOvw6C6nMMTShm44TZYmGUUrfsSNW1O7iwk
	 JVx0C4E488yROtI7DVVxHVypeMNbODmRZR+qe7R50BlGFpEirighYbjCFmnHnArYbE
	 v9SDJPZul3j7LidtpLGdb2D5YRrH6rmoBTRubxRrNz74wL+AqeOsMwRDC1KpTaHFnx
	 A/OZzmCiVZXzQ==
Message-ID: <sashiko-outbox-274446@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/12] dt-bindings: clock: qcom: Add Seca graphics GX
 power domain controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taniya Das" <taniya.das@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-seca_clocks-v1-7-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-7-9ecfc2684fc9@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 04:05:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: clock: qcom: qcom,seca-gxclkctl omits kaanapali
  fallback
--

commit e58c3f78585cf7b55dedc8a81c46705b19888816
Author: Taniya Das <taniya.das@oss.qualcomm.com>

dt-bindings: clock: qcom: Add Seca graphics GX power domain controller

This commit adds the qcom,seca-gxclkctl compatible to the shared
Kaanapali graphics GX power domain controller binding.

> diff --git a/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclk=
ctl.yaml b/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.=
yaml
> index 94f84d5294c6d..29e018a9ec04a 100644
> --- a/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
> +++ b/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
> @@ -24,6 +24,7 @@ properties:
>        - enum:
>            - qcom,glymur-gxclkctl
>            - qcom,kaanapali-gxclkctl
> +          - qcom,seca-gxclkctl
>            - qcom,sm8750-gxclkctl
>        - items:
>            - enum:

[Severity: Low]
Should qcom,seca-gxclkctl be in the items branch with the
qcom,kaanapali-gxclkctl fallback instead of the standalone enum?

Since Seca is register compatible with Kaanapali, placing it in the
standalone enum forbids DT nodes from using qcom,kaanapali-gxclkctl as a
fallback like qcom,hawi-gxclkctl and qcom,maili-gxclkctl do.

That breaks DTB backward compatibility with kernels that already support
qcom,kaanapali-gxclkctl and forces an extra match entry in
drivers/clk/qcom/gxclkctl-kaanapali.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-seca_clock=
s-v1-0-9ecfc2684fc9@oss.qualcomm.com?part=3D7
