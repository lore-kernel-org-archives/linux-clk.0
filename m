Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636405;
	b=iQz243kumrtlkYpige7dmeqmDrakfwDwYGv+XTWU55fcyAIUrpTzDkB3zWocc6KiGdgT
	 SiQfJ8VSE3hDiDcrh857snNts9mZnILNY/WEG0nNmaa+el8aILbKeH0wkFKOdDp+YNA1K
	 aInmI0ygWSYixGB0uaggqJOZBgZJbI8NumtJRe91bXEHUsCUPjTXbS3+W70qMrWRP+5iu
	 rUlWZo52FhRiUh59XHwtgrl7RyxFNLFuDUKGDItcETX99TKReMKzP8liBrLXBaOPW7Zzn
	 SvmfpNHr6Y1v8EhOvDHMtPgX9ZZGI40sunPYpJ78n+rrdvwEogyYH88ySFiERT5Y7xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636405;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3DvLa3fLoh716nwJvbTWGQAQ003Ad+l5v9Rlr/Oef+o=;
	b=sYBNNJihAPGbKIDiqluI8EoHInJthVuljaU0xF+w+RWkYBcgcS9X6CUohCaTndOoDyJ0
	 9rOT7BsVX6HB8/5brTYn2ctuYsMSbrr+VVu08Havbn/KBvB0DeVgF9kqmmKHggCqebiUV
	 47ntNr3r+m9MoI1QWkoUkDh70YXdg7fV3PD8uMoXaTd5mXInmCPf/ucHGNiBa7g1bMB1p
	 TS81xSLs6RbZZMO49QUE+ghc3am2KTOIZgZNBOOvuakxniYPHKdWv1BEy7hyAWho/0DFj
	 9TS0eOhT+oa5ZmJXuc/E5iY9JxVsg2HQpnqub/VGuNgGIt1shpxZVGc0P/kL3AfDOvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5orfaoo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096F3606A32D;
	Fri, 18 Dec 2026 23:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5orfaoo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53EC21F000D9;
	Fri, 18 Dec 2026 23:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636404;
	bh=3DvLa3fLoh716nwJvbTWGQAQ003Ad+l5v9Rlr/Oef+o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N5orfaooaEx4wM2uT2rWa+LgLwNudz1ax9M+W39TAyiN7Z6A9FEMVSOfitquuLA2h
	 ckLsPJy2M0z2R19hwU71x8uAhggtDIqWvfcMfVBmCEr5wBPo0a5cgyQL0u4iJ8AcxX
	 +coVgeKV4ny5r/vH47C4MFNMUF5FfCP/9WZXX/rPxZkHvq+8uUEPZeE+8qO6aFyEOf
	 Nl9U6PcZyIcAJzKoHAjquXw6bz5zxSe7jJ9ftrfDFU8B3nVvUJBTNVXMgaKudc9L7R
	 zk+gQPmKfW6/SSlq+nvk8gpPYdoZ7/+fCTEQVc47cpkDOO2YJsc8AzMWE/nqLM11Ne
	 vOvqr4Vs31bJQ==
Message-ID: <sashiko-outbox-278777@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 02/70] dt-bindings: display: msm: gpu: describe the
 A5xx GX and rail power domains
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-2-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-2-34de6f321794@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 23:26:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: gpu.yaml nested if/then omits power-domain-names
  minItems
--

commit 549173104e11c0d122ad9470eb45d9ddcf14fdf1
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

dt-bindings: display: msm: gpu: describe the A5xx GX and rail power domains

This commit updates the Adreno GPU binding to allow A508, A509, A512, A530
and A540 nodes to list up to three power domains (gx, cpr, mx) and requires
power-domain-names when more than one domain is specified.

> diff --git a/Documentation/devicetree/bindings/display/msm/gpu.yaml b/Doc=
umentation/devicetree/bindings/display/msm/gpu.yaml
> index 3c90a09febe70..4142c78d5160e 100644
> --- a/Documentation/devicetree/bindings/display/msm/gpu.yaml
> +++ b/Documentation/devicetree/bindings/display/msm/gpu.yaml

[ ... ]

> @@ -297,6 +302,40 @@ allOf:
>              - const: core
>                description: GPU Core clock
>=20
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            pattern: '^qcom,adreno-5(08|09|12|30|40)\.[0-9]+$'
> +    then:
> +      properties:
> +        power-domains:
> +          minItems: 1
> +          items:
> +            - description: GX power domain
> +            - description: CPR performance domain of the GPU rail
> +            - description: MX performance domain
> +        power-domain-names:
> +          minItems: 1
> +          items:
> +            - const: gx
> +            - const: cpr
> +            - const: mx
> +      if:
> +        properties:
> +          power-domains:
> +            minItems: 2
> +        required:
> +          - power-domains
> +      then:
> +        required:
> +          - power-domain-names

[Severity: Low]
Should this nested then branch also raise minItems on power-domain-names?

Because power-domain-names keeps minItems: 1 and dtschema validates array
lengths independently, a node with three power-domains entries and only
power-domain-names =3D "gx" still passes validation.  Any unnamed performan=
ce
domains beyond the length of power-domain-names would then be silently skip=
ped
by a driver that looks them up by name.

Pairing matching minItems constraints for two and three domains (for example
via separate conditionals or oneOf) would reject truncated name lists.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D2
