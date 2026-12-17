Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515022;
	b=g3PWS6/ICQ/68Q+5v1Vl+4nHuK7vDdx/XwFgxCGAW/8ViRYBQfmZrkhs86MRgMghibu5
	 ehAVVi08exKbjQ+oeAw4LwZWcOxPyB51f6exxQZB9N8rOHNqXeweFGm+SYyx5AxkxzJzo
	 bm7oXWa24GWVoUpc39cUZbX8R4h232OLPhEoNJs+VnzWDi30pXxgFQitjruQ+o14rB2l2
	 ZSQLK4e+0LwoDexxZcVVnOXkg+AcnVDyx7MTaWUjKdOUo5OFtpqqIw6I8pz29aprSdGMM
	 ZQh0B4MyEmmzF8NUmEVR0qT/qFS9LagY23vsIJ4eGYs3dllzt6iWvSn0+PB4ul/PtVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515022;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=84SHwj+oHkALLnMuLp4Iom7X9Ge6cOU9JwxHWdOBItY=;
	b=0Ujxe2oFL4UpGKYddtTsYWVxW7gTMNQHSepPiBehok0LIbv+FLzd9kzmBvIsOkzSVp/d
	 69+H0aGe5WCuIx5iEznlbXyRRrgZUVcQhJuDovKSIdonYt3Nmae3VA6gqxAfx9BmRu+kx
	 tEkhuBVkTVpns0Hk1U6grRHCjednf0So940UKQJriCNMRcmup0lEXRrS9xkWzIR06mt48
	 By/ZlqXpiLKcLNno7Vz172XbQwhqiHjZD2rsPCFJWVszODHHFIs9JAHESDiQOZLu0pmYe
	 WSJqiNc0/AXZFtUZqfpigczaOMR/9cV9Z9sJjDHSzVQYtaoLVf8lMQi+RIYzgcBJU2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fo1lIDIf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA3F606A33C;
	Thu, 17 Dec 2026 13:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fo1lIDIf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE64E1F00936;
	Thu, 17 Dec 2026 13:43:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515022;
	bh=84SHwj+oHkALLnMuLp4Iom7X9Ge6cOU9JwxHWdOBItY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fo1lIDIfDbEUVBjFfkAEXjQkrWRh7xee3rWvOg4T0OjGgpGG9IE3sE0VXRaD4re1t
	 bWqSMhP2wJUtkGGNKqSS+UozZVdtcd/EoCeocD3sJ6jcIVGOz2r37L4KvGzoPHHVQM
	 h9JTFpLDEvaIs/M9wtAEmN74e+EBTxe8aCUtUwwL4KwyQ4WSRBMCeiwcrP8/6eSecV
	 prtXeq3zY17b6OvQLMLTIgkIRbFxgnJl4IDsk3H/31f2peiUPCP7i8/adbzagA60bv
	 8nJ7wgBn7I4Jk1aUhoYRFWEFh1b2b18d0FMUQPZtSQaRH3xChUYrPAv8cz2DtuVrE6
	 KgtBBrmV1S5Iw==
Message-ID: <sashiko-outbox-275390@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] dt-bindings: clock: qcom,mmcc: allow the CX power
 domain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217-fix-8996-venus-v1-4-f84dc98cad59@oss.qualcomm.com>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-4-f84dc98cad59@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 13:43:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: clock: qcom,mmcc: unnecessary single-entry
  power-domain-names
--

commit 9e3eeb5a79ea4c0f1d2f5808133cccfcb77a526c
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

dt-bindings: clock: qcom,mmcc: allow the CX power domain

This commit adds optional power-domains and power-domain-names properties to
the Qualcomm MMCC binding so multimedia clock controllers can reference the
CX power domain.

> diff --git a/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml b/Doc=
umentation/devicetree/bindings/clock/qcom,mmcc.yaml
> index 53ceec9673a81..664e5af643539 100644
> --- a/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
> +++ b/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
> @@ -42,6 +42,14 @@ properties:
>      description:
>        Regulator supply for the GPU_GX GDSC
> =20
> +  power-domains:
> +    items:
> +      - description: CX power domain
> +
> +  power-domain-names:
> +    items:
> +      - const: cx

[Severity: Low]
Is power-domain-names needed here when power-domains only takes a single
entry?

Documentation/devicetree/bindings/writing-bindings.rst recommends adding
-names properties only when there is more than one phandle.  Neither
genpd_dev_pm_attach() nor qcom_cc_really_probe() looks up power domains by
name, so this adds unnecessary DT ABI surface.

Because both properties are optional with no dependency constraint between
them, the schema also accepts power-domain-names without power-domains.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-fix-8996-v=
enus-v1-0-f84dc98cad59@oss.qualcomm.com?part=3D4
