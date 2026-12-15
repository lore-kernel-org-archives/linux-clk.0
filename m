Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360446;
	b=cWamW0aEprMUno/KbP6/3CykKkLzlhkvVKuWKWyQuju0pBFZ+MYXJKVn3YpU1xze5wyG
	 p9A/TnJRE75Z10H4wXLxvvYuNARhTjFz/hq+EJ07S8cTLYjwjL1Khg4SAAVpwhPqQt4lx
	 VlVOj53ZXfe67fHtIQYszb3JKfGY+4PRqX54x3ksurQJNHDe6AKyE7k3bLO0IsMSnwOME
	 SfCA+RxUEY++4a9J5BIzcM6Y3iaHr4k0wI5vDpTVkKfsUabJGpkygwnkgPPKDXhVCOV1k
	 ktNBSXBaUQJTPwxl4o/+ikuv+LIbPS6uPipPRwHIYZiiwOUWZWK7Z24C8dyyPCjl2mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360446;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ab77g/MLe19/GQcqxK+HrqEYCz0WrxVx4r/2m+c3idk=;
	b=U1Knot5m27J8iTQwvV3gh9vROd9FTmfcD9caguyVEUm6sR+raNFEwk3UME3I7adZ/sq3
	 9fH061OhTPWvKXTmwQlYUZ0Ghxpvqp25bgOo0q/209m9KBRU+HnYzBKaEWqyXQbK+Nuej
	 iPEJmkRW1VxnMW989B1/2NGemeX05APaaKagBHhmnccYgw8PjebZBcQl9q3i7HxNgp1ZS
	 1237+dRZEeUwPkYJBq9zEmSdtzcKnhSU3itprMKgTLey7ciPtCisq4lSJPPb+Ntw2xR4n
	 2Cva7j2Actksj4K2/KZZ2VLAY0ZnEtZX+xAIt/QUAwSk9mtGIoyPxpVQALT7nDNiDlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjTOARcC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8766606A31D;
	Tue, 15 Dec 2026 18:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjTOARcC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 730B01F00936;
	Tue, 15 Dec 2026 18:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360445;
	bh=Ab77g/MLe19/GQcqxK+HrqEYCz0WrxVx4r/2m+c3idk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kjTOARcCCdRtp2hiugiSymZUGGuJw6UYoCJ0Wi+/wQTqqxgxhb3LQp7GzZP02TvcD
	 seVCY2a/Kic82Qe+1M0alG8MCFapug2s0CVDeug1Z6usDA4PyFBK2MjaRvJCI8YjqI
	 +AOHmO/FB+a0mMQ/PWKQ6RYj2bxn6PCVLvuMlzbPLwvUn2+BFXJfO5B5RDStHUfHFq
	 tp3ewXdTwTBOkGPgptsD67E1PfRM3WhEsWMGBSZhRXIJcRn/3+ufCvm+1V3NeRBvMc
	 uG6b20rN5+EEW5WEqVHrSJhj7KXU/Hw7Gg8AwaNPkzodkxqjvhIXcEAXY/52d2E8QR
	 ua5l+ga9k70iQ==
Message-ID: <sashiko-outbox-271259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 1/5] dt-bindings: sram: qcom,imem: Document MSM8952
 compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muzaffer Kadir" <muzafferkadir@mainlining.org>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-msm8952-initial-support-v10-1-47ac8807958b@mainlining.org>
References: <20261215-msm8952-initial-support-v10-0-47ac8807958b@mainlining.org>
 <20261215-msm8952-initial-support-v10-1-47ac8807958b@mainlining.org>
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
Date: Tue, 15 Dec 2026 18:47:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: sram: document qcom,msm8952-imem in sram.yaml as
  mmio-sram
--

commit ee4d1099bc06deffcadca5b05cdab2a199067509
Author: Muzaffer Kadir <muzafferkadir@mainlining.org>

dt-bindings: sram: qcom,imem: Document MSM8952 compatible

This commit adds the qcom,msm8952-imem compatible to the Qualcomm IMEM
binding schema.

> diff --git a/Documentation/devicetree/bindings/sram/qcom,imem.yaml b/Docu=
mentation/devicetree/bindings/sram/qcom,imem.yaml
> index 2f120376a8f47..5d7b226cc5879 100644
> --- a/Documentation/devicetree/bindings/sram/qcom,imem.yaml
> +++ b/Documentation/devicetree/bindings/sram/qcom,imem.yaml
> @@ -19,6 +19,7 @@ properties:
>        - enum:
>            - qcom,apq8064-imem
>            - qcom,msm8226-imem
> +          - qcom,msm8952-imem
>            - qcom,msm8974-imem
>            - qcom,msm8976-imem
>            - qcom,qcs404-imem

[Severity: Low]
Should qcom,msm8952-imem be documented in sram.yaml as mmio-sram instead
of in qcom,imem.yaml?

IMEM is on-chip SRAM rather than a syscon or simple-mfd, and new Qualcomm
IMEM bindings use sram.yaml following commit 33cd898a0f06 ("dt-bindings:
sram: describe the IPQ5424 IMEM as mmio-sram").  Adding a new SoC here
locks it into the legacy ABI and disallows properties like no-memory-wc.

qcom,imem.yaml already forbids reboot-mode for this compatible, and
qcom_pil_info_init() looks up qcom,pil-reloc-info directly without
needing syscon or simple-mfd.  sram.yaml already supports
qcom,pil-reloc-info and *-sram subnodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-msm8952-in=
itial-support-v10-0-47ac8807958b@mainlining.org?part=3D1
