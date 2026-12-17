Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480467;
	b=tDYJLdiXpA3ISMnQoa7X+rAm3hdUuZz+OrqMTNwW0n4I7AJXtYCKhQL7I127dxIdmTk+
	 QUrARh5ZrhD3a7L7M0z52I95cWsWTDGd8iXiDXRuooj4Ip+gvhYbaNjJOI1wmtrWvzwdc
	 s7EiZ4Hvjb9h6nUM3wyDzopOBqkVCkheLsPugilJB6sntkGDxVifIeYqpG1k06/kNVObB
	 Kdm1uTSUiah5BzsdTqf6x4JXoXJ1YuuKSD4i6fjRFi8Vy2I7A+fqV/4PHxo+cf3wJFAwO
	 FWUzN/kifNRvGviY4vJBFPLicAFkr2T82kdUqp5VfqySD5J0oJqa4pLXkL6b0VMOSUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480467;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mbdCL/xCB7PQ7/cHi+fQNvZEX8KB/bRA5YasKeHF0XU=;
	b=1KsbTa636td2hISMImTmVix7Ri4QizVbXECtfy45v9OMarML6PE/plhG8o7Gdi8/G2rU
	 NJXAdWOUcHgS+AjshNSxIZY5n4Y4PsAe7t4H/dzJlgIBv0nYRPue/rlTEcd4socJ2fECC
	 Ss9cvqHzA3UFNBNprM2D+xYRrPqK1gNzT82baeebeA+89CqPj4pPaNjgfjkJ3HdLY1yeQ
	 dU/VmBhpx4Vzc3Ajk2NLJuK8t16ckH+CriFeaAMOtBXAxFdYAaNqaPbmFWznAJPr+JTEl
	 KYZ/y+mv470Qu+6vzaHhs4kLRx4wuMvzWDh9nN1z4ZkBoTzDQ9RL2rQSXP3gP8Da3mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EXyKSM1/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C4AB606A31D;
	Thu, 17 Dec 2026 04:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXyKSM1/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC8C71F00936;
	Thu, 17 Dec 2026 04:07:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797480467;
	bh=mbdCL/xCB7PQ7/cHi+fQNvZEX8KB/bRA5YasKeHF0XU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EXyKSM1/MQFiBEqHTqmckNG1tAMCrQ5UiDDi+/Bv2fwWdYzq1HYc6N2JSn0wuYg4+
	 mDz5Kdbdq3e28AZyIbV1GrXZwJRlT5Z8vePRpxLDKbsgiPOF0/uzLX5+w9wjTT8cDv
	 yKIcAWLG2bugi2CbP1ZtM7ffHaDe0PaNqI7AZKUmVKGwdgLOumqF6ftj2LuOpMVcRs
	 KJhLF6F59eBwSj6Vy4+r1M39K7Y9PdnF7UBR1MUsZAf7aZMleDCJyh1nXZJWUz+N45
	 g5SVh1jntnEP4TZDCD/8wJYhtWuyaU9Szr3LwSGWQQqJeemTztHEqsID+ESHBf/5fJ
	 WkdAVptFUbLZA==
Message-ID: <sashiko-outbox-274449@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/12] dt-bindings: clock: qcom: nord: Add Seca DPRX
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taniya Das" <taniya.das@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-seca_clocks-v1-1-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-1-9ecfc2684fc9@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 04:07:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: clock: qcom: missing fallback compatible for
  qcom,seca-dprxcc0
--

commit c64141b5f587e1ead1cea3844c878d0b9fe1adad
Author: Taniya Das <taniya.das@oss.qualcomm.com>

dt-bindings: clock: qcom: nord: Add Seca DPRX support

This commit extends the Qualcomm Nord DPRX clock controller DT binding
to document the "qcom,seca-dprxcc0" compatible string for the Seca SoC.

> diff --git a/Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yam=
l b/Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml
> index 1d5d6f8911488..4f14fab80d743 100644
> --- a/Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml
> +++ b/Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml

[ ... ]

> @@ -21,6 +21,7 @@ properties:
>      enum:
>        - qcom,nord-dprxcc0
>        - qcom,nord-dprxcc1
> +      - qcom,seca-dprxcc0

[Severity: Medium]
Should qcom,seca-dprxcc0 require qcom,nord-dprxcc0 as a fallback
compatible instead of being added as a standalone enum entry?

Since Seca uses the same DPRX IP block and programming interface as
Nord, writing-bindings.rst calls for pairing the SoC-specific compatible
with a fallback.  Without it, Seca devicetrees cannot bind to existing
kernels with dprxcc0-nord.c, and dtbs_check rejects the fallback form.

Once merged, the standalone compatible becomes DT ABI.  Using oneOf to
keep the Nord compatibles in enum alongside an items list of
qcom,seca-dprxcc0 followed by qcom,nord-dprxcc0 avoids a redundant
driver match-table entry as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-seca_clock=
s-v1-0-9ecfc2684fc9@oss.qualcomm.com?part=3D1
