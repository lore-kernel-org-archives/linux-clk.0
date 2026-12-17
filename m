Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502325;
	b=hyYdjTKW8oKKsCo3diBROy3o8HXTZnIQgilvGAhdpwhADejHUbJK/dXZoNdDcuH8k3k/
	 E1xNJcHeh5gdHrM0MFy4mZYK/IMq/NW+5wcFyyyeFqvmuRdU8zQ7Yqg0oDQu0Tgq8auhW
	 m9MkKWjA+8pJCHXoy58dsGGJ6Pq1aG/VVEO+EDv0yuAe+sC117GlDM+GDVELDNAsf4Ndc
	 RDTO9HsflTRyPOrbvRo1PlkFyQMpJ31nDchkTIFeZvQK36BgyfeO/0Y+wm9U6Jic2uOgP
	 uy2E5NMPzUxQT+RRWaJZBny9DqEPWH2OmzEZ4q2JmHjv2XAu2PMxw9d20RGjP1YiAQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502325;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XDcnTpzkFl9rmi8XzXhqBg/pfSVM87VukZV1EbUxMtQ=;
	b=uhb5sJqjqWFfOlmxvyTDnYbD8zo26PTwi2s1CiuSO+h/fHDcSHmaRu+ZqurkfziqMJgf
	 kcPn1ScCDby5ud0zbXaimwfopfqK6de2qs3HenxI8WBwaAwNvsU60jDzMnGCmofFf0S/x
	 Z4q3UuiSXTThTr5gs0xzk/JBmy5zMiwLQ6R9gHSF/YqmLpNvZbQ5yJ5Dz+aCec4ft0k+8
	 XMxRYfDzXK2oDBhy+ZJzfpz0Me1QeuAJz+rfT3+flIzcI6DUEAoHJb810qIl6EeI2cGAX
	 Hpvb8lKnVrlAEmsqKsfWbJ8jv13ni0mEIQsS3JcGzfm2rLgBvpdb/DMcbL8HMIwFlbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ik349z4+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 791AD606A31D;
	Thu, 17 Dec 2026 10:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ik349z4+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B38801F00936;
	Thu, 17 Dec 2026 10:12:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502325;
	bh=XDcnTpzkFl9rmi8XzXhqBg/pfSVM87VukZV1EbUxMtQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ik349z4+cmvoKjLJ+8fcSrd3HFEHimYGpfS77zClg/vq5xRiFI7NVbQHcTn7ODyRG
	 R1qik30vLKpfiH8hmWffrBr5Uq7RrFHYK+udmcTMti6WNBvCU9CdGWjkQJHMRXc8Fh
	 wWcUzkeg6CHdAWghwy8YZ28w6+4wDhx1bzAgqszQTeHNUU06SWOfGUc7SMjliAZDyF
	 0uHZ5Fivsw6XOfU8D5d1sZx8+6xiATsb9pbh7tOeDkT0B6JeaqN3Jkf6vpt+DWw1tj
	 98VojK6xx9PSf7Dd33RU+CAYxVJnwXn9r1c2onA/q/Z1ngz8bKw1tPHqyBJWIVlUi8
	 enhcIE21kV66g==
Message-ID: <sashiko-outbox-274960@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] dt-bindings: clock: qcom: add SM8650 LPASS core
 & audio clock controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-topic-sm8650-el2-clks-v6-1-1007373cf031@linaro.org>
References: <20261217-topic-sm8650-el2-clks-v6-0-1007373cf031@linaro.org>
 <20261217-topic-sm8650-el2-clks-v6-1-1007373cf031@linaro.org>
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
Date: Thu, 17 Dec 2026 10:12:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: clock: missing per-entry items descriptions for
  clocks
--

commit 68311d2522706c7d926344d2535dfe074d895db1
Author: Neil Armstrong <neil.armstrong@linaro.org>

dt-bindings: clock: qcom: add SM8650 LPASS core & audio clock controllers

This commit adds the Device Tree binding schema and clock and power-domain
ID headers for the SM8650 LPASS HM, core, audio, and AON clock controllers.

> diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscor=
ecc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.=
yaml
> new file mode 100644
> index 0000000000000..deb51ba4c7e8f
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml

[ ... ]

> +  clocks:
> +    minItems: 1
> +    maxItems: 3
> +
> +  clock-names:
> +    minItems: 1
> +    items:
> +      - const: bi_tcxo
> +      - const: iface
> +      - const: tx_mclk

[Severity: Low]
As reported by Rob Herring on v2 [1], should clocks define an items list wi=
th
per-entry descriptions instead of only minItems and maxItems?

clock-names already fixes the three positional inputs (bi_tcxo, iface,
tx_mclk), and the allOf branches only narrow minItems and maxItems, so the
role of each clock entry is left undocumented in the schema.

[1] https://lore.kernel.org/r/20261207151122.GA4062722-robh@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-topic-sm86=
50-el2-clks-v6-0-1007373cf031@linaro.org?part=3D1
