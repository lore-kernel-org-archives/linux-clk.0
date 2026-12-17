Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480213;
	b=SPT+10G4nYgCIO6Y5gyGbJuTwB+4nnYMR7aN/AeCJ9yMvkbSVZ4nqgnevbZoqqDB2xWW
	 biXJT9iLM+R5TGrL4jdpeyu47Kj0FwiXij+hN2Tue8G55PKDBXnY/kneqAfHmAZy4Xajj
	 0N9i4WryUeSLEzxf99/yVHL8MIf45WZwtzfNkRQKIRa9zzA0tOlhXEdoI/o5T7cPwoRqq
	 gBzGA3kACJFeHYfj2TBHbT0PYJ6bE9wiNs5iJqCiD+k+o8X/uvraGxjbY2x31fn3ShA7i
	 kMCzH6cFqjOee6rlIklK3IMcXAKfpDcrJWoQlQe1z12jUYpAIriSsmg2DmcHAIky+jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480213;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hHI3Gjy1aiG3XdZYaatLmA7WISUQr7NR4yD6NJ7l1ms=;
	b=mZa428KAfyykGNU0GD6WWrPUifp/FW+Tyv0/7ZXWW57foY9BQcL/Zj3hzcDAKs2M1+Qu
	 usCml4P8sknfDAgA0N9C7+IR06pkNuawjk1ozJfgwF4NRw93NbsTGmnL+lyopet07dBK/
	 to6zNKWtiGN7kxz2Wf18Gg0xxS/DMImipIbrxDR1AREmjErR/9cZMgL0it7JmjshgoHRT
	 XYgIJkeQyjR6caL9Ql+Ut2HiQTe77SxRZ5+gFUJ9hW3fzL0d7+SMwYDfI4HEA0JpN+RrG
	 k3cSAsHuU8ZjWlunhqz/ih3lg5PsfM16FeGVuOYyc046FN1wUOuT+r3ybxTMN4MxMxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4u5ziXu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C4E606A681;
	Thu, 17 Dec 2026 04:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4u5ziXu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 543991F01565;
	Thu, 17 Dec 2026 04:03:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797480212;
	bh=hHI3Gjy1aiG3XdZYaatLmA7WISUQr7NR4yD6NJ7l1ms=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W4u5ziXunkc5OCv83LRvUI2/3rPN/QRgA3gWHJgVpUl/qFUE3QVmBRfSNaZf2YUFT
	 71F8jQYU/C1xLnPnysU7DTKWoo4WPU4o6JgLlWlb/bCX16r2BuwbFosnABKYT9aM+e
	 0UIftuHbFZ5O9tJy+sMAmgW7/N2e8icucDttUtnGRi5EA6eQEUxQ5xhQHOtlp9DlJe
	 ThxLEQ9B2mt3JPAwsLBJnr1KEeMubcuZxHndzzHVL9oJK+DDbdUWcvgUtAsP99SVjt
	 AFg2Y5AinEh9UiIJzF6NVdJqiULavd93b6RU12KrHdk4cH43dkIMPPBMevopGfStKy
	 FkHgMI+xs5pAA==
Message-ID: <sashiko-outbox-274440@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/12] dt-bindings: clock: qcom: Add Seca display clock
 controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taniya Das" <taniya.das@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-seca_clocks-v1-3-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-3-9ecfc2684fc9@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 04:03:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: clock: missing Nord fallbacks for Seca dispcc
  compatibles
--

commit 1e962d9fbae770a1e40bdf0b8f97bbdfd7eabb7b
Author: Taniya Das <taniya.das@oss.qualcomm.com>

dt-bindings: clock: qcom: Add Seca display clock controllers

This commit adds the qcom,seca-dispcc0 and qcom,seca-dispcc1 compatible
strings to the SM8550 display clock controller Devicetree binding.

> diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.y=
aml b/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
> index 61f58fbd5bd21..b9a3514bc599f 100644
> --- a/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
> +++ b/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
> @@ -29,6 +29,8 @@ properties:
>        - qcom,nord-dispcc0
>        - qcom,nord-dispcc1
>        - qcom,sar2130p-dispcc
> +      - qcom,seca-dispcc0
> +      - qcom,seca-dispcc1
>        - qcom,sm8550-dispcc
>        - qcom,sm8650-dispcc
>        - qcom,sm8750-dispcc

[Severity: Medium]
Should qcom,seca-dispcc0 and qcom,seca-dispcc1 use qcom,nord-dispcc0 and
qcom,nord-dispcc1 as fallback compatibles instead of standalone enum entrie=
s?

The commit message states that the Seca display clock controllers match Nord
in register layout and clock topology.  Per
Documentation/devicetree/bindings/writing-bindings.rst, identical hardware
should use a fallback compatible or explain why it is incompatible.

Listing them as standalone enum entries prevents Seca devicetrees from
specifying the Nord fallbacks without failing dtbs_check, and stops existing
kernels with dispcc0-nord.c and dispcc1-nord.c from binding automatically.

Converting compatible to a oneOf block pairing each Seca compatible with its
Nord fallback (as in qcom,qcm2290-dispcc.yaml) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-seca_clock=
s-v1-0-9ecfc2684fc9@oss.qualcomm.com?part=3D3
