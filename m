Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216869;
	b=f7CZFab1gnsGBfamauEkglwB8Slxh9qD2IvPBc0TBmwJAz0z38upAUmn7Jr8ch7Yy0fD
	 1yLTunPpDAdh9luyrotZAZ1TpoctH4UIFcdgADLacSQWjXwBR3Hc7OUwncWxUdr9lhtgB
	 VFHWw3KBugnM2SuB/6dkkifq9qxNZ1aOv5A2yl62XwqopGEM1xrSo+8hCsYcOBVXovEpe
	 XTvSYoNpII4CAwvrz33SrsSHqNkbSphKF8DYHLT6JkmIiJHQ+4Z+LPyZxYdP7X3aJXTXZ
	 eQ+9/HfP3cyyNCtAiNPpncTWUE/quZLzogIL0ytVZSUynyPRoBO/9qo931ggAXzr6Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216869;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wGTDfROGbIHLVoKuuiNJSrgdAWqVW3RjKtqj4pVLWB8=;
	b=B/Hh0cosu5ImeGSLpkDZyUTlCvE73JWBF70cce/hJpzCK6iCNRLDyQGGDU+lIWYH8JHT
	 7kbpwnT4A8CaDX16Xma0GQI0/3W73JrrSZw3rNzj3LjkIr/ux74EIwvmfplbiY2WOQsHL
	 S2TXvSIj31JpQlbAGGMb8D22VgKkREzhkY4et+lcO97hPkduvnRebkWg1gEkB7XlvJTSv
	 EdLJuV49H7X3kl6rgft10gc9C1db4aEflmKiMi+sVpr++wHjLcdreszI9+hIyLXPjI1Y1
	 74LDCgkvsCBKMDQ8GVIccj+EGgJcGBwMwRXxkSkAa4bfmWrWfR5K9YgWNHkYLKHb8OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0IV1dpD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B897606A31A;
	Fri, 25 Dec 2026 16:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0IV1dpD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89D911F000D9;
	Fri, 25 Dec 2026 16:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798216868;
	bh=wGTDfROGbIHLVoKuuiNJSrgdAWqVW3RjKtqj4pVLWB8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F0IV1dpDaW5MONXYQekvHBQGMq5xVhnH7LRBmMWERlzA912Mbgi2R+okUgsknSrib
	 ChQVRVn3VI1+i4QP4m36ZNiAfVE1GxoxXIAp6GvmFIuUDfCqWFRa0VrVhAW3lqxgHJ
	 j9WJIL8Ux59V+idFqr1OEnGCTGbnyIH20O1J8Mfhe1GKXcgFgYjffzrcIxD4sbrRzt
	 Tj7K+/l42blQJJlhDyh8wr+CtS+xGZypN4aEMZEC4eGz8orp75KFv+b8kJSBpiGxXW
	 zwx10KOmGAOwGqsLp/OZPeTn0abBhORrOqGcJC3LtWt3ag27oxbex3rWHks2jIKyjB
	 G2z6GxlxCIMUA==
Message-ID: <sashiko-outbox-288343@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/11] dt-bindings: clock: qcom,sm8550-dispcc: Add
 display CESTA support on SM8750
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-2-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
 <20261225-cesta-sm870-dispcc-v2-2-236c24399aea@oss.qualcomm.com>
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
Date: Fri, 25 Dec 2026 16:41:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: clock: qcom,sm8550-dispcc: restrict qcom,crm to
  SM8750
- [Low] dt-bindings: clock: qcom,sm8550-dispcc: order qcom,crm after
  #*-cells
--

commit 605587c96176d775ceaab62196e7d7c47bdf61c9
Author: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

dt-bindings: clock: qcom,sm8550-dispcc: Add display CESTA support on SM8750

This commit adds the qcom,crm phandle property and an SM8750 example to
the SM8550 display clock controller binding so DISPCC can reference the
display CRM node.

> diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.y=
aml b/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
> index 61f58fbd5bd21..ce77dc946cf37 100644
> --- a/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
> +++ b/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
> @@ -63,6 +63,12 @@ properties:
>        A phandle to an OPP node describing required MMCX performance poin=
t.
>      maxItems: 1
> =20
> +  qcom,crm:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description:
> +      Phandle to the display CRM (CESTA Resource Manager) node, used to =
communicate
> +      with the display CESTA (Client State Aggregator) hardware.

[Severity: Low]
Should qcom,crm be restricted to qcom,sm8750-dispcc?

This schema covers eight compatibles, including platforms like SM8550,
SM8650, SAR2130P, and X1E80100 that do not have display CESTA hardware.
Without an allOf rule setting qcom,crm: false for non-SM8750 compatibles,
dtbs_check will silently accept qcom,crm on platforms that lack it.

[ ... ]

> +      qcom,crm =3D <&disp_crm>;
> +
> +      #clock-cells =3D <1>;
> +      #power-domain-cells =3D <1>;
> +      #reset-cells =3D <1>;
> +    };

[Severity: Low]
Should qcom,crm go after the #*-cells properties in this example?

Per Documentation/devicetree/bindings/dts-coding-style.rst, standard
properties without vendor prefixes precede vendor-specific ones, so
scripts/dtc/dt-check-style --mode=3Dstrict flags #clock-cells as out of
order after qcom,crm.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-cesta-sm87=
0-dispcc-v2-0-236c24399aea@oss.qualcomm.com?part=3D2
