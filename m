Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755508;
	b=Tbkf+QkKc6Bvdv/EdfjM3+0+PUOyznsuXLi02D7Sw1jk22TVhKaivd1eRprx6DxKdkoL
	 6UP/k6uF7gF5cYyh6ag5IyPNePl6J8nCWfPD6o7gRR28Y+1ATHyl06GPrM2uQNis4rTbG
	 HNda19Haj5kyQgU0WSEz3ZcRcmLlXcNEFH9lv7VLGrQtSTmZfSNu4QVbnjK06pfF0v5Qp
	 qfVB/i+pBv5sl/tKNI6kY5Q1gzq3JUQp+84123aMBVSdbVHpPxQ3UXzrQuB5HtRoVcx8t
	 HuxJ3lGoSa9gQ8/yQxyXZE8MOtzmRqPLu7Wil2SUP+uCllhcgx5EEH7QDmL03DvaJUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755508;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PlTf/yWMLzmTf1uyFJrPHtpFeDtMKSxBLEHbVj5GHvI=;
	b=cfS/bj2EZ+CSLTDl9Hu8c7ha0D6rMToWHn4l87BLz/2yOe2XD+oOpgT9kHDVqwmpyKxY
	 /o5AspO3ID+KmQ7i6oB3+CRfV6khPg/ZugwGeSE7vsDcj8Tt0QANVtYR9/y06Al8TsYXG
	 jofhfTyAAYk4Egh2uGOTvkWlUOdS31qbkqhybr4VpbGs9dMxI1pJMKj8n6KLVxSIEvZqi
	 Fk+9Qd2kZL/9WvRoepU9Lnat9Pp7uNWYaGoxAlayBOpzN5Fl0Fc2S790Zi391Gn7DjZjR
	 UNdRtawoEC7JCgCf/yuA8bijetH715ONFkjAkqJtZY7GKRYm1UDJ0FZ9rMgFRRfdNsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dFmn/ulb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D0E606A32D;
	Tue,  8 Dec 2026 18:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFmn/ulb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02B7D1F00936;
	Tue,  8 Dec 2026 18:45:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755508;
	bh=PlTf/yWMLzmTf1uyFJrPHtpFeDtMKSxBLEHbVj5GHvI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dFmn/ulbs8Db/0+UEwy+lVIFMHg99D5LLjJ1I3b85s1brzdJe5LbT/tNTukrGq68H
	 DUvMpBlU625/Fhco/7gPNmOn2R7LwtswRMaB0E22Xkw4GcaDU3hgWvcaJg7uYYAIQy
	 X/RaaX10/9XdyfLk1LhI5UnUA5FWEtXKuBeDVrKbrahvg5NokCgP6Hjivf3VPdyePM
	 bcgSBuw+1UO2lch9k8Td1VvawXWJ5mpzoTlr0JfH0WMG5hMZpGTahU6GhX02eFsX4I
	 ZEcRqhOzB7dZk/Eh4pdV1/etAKl16axicClCe3KtEAm2FrJpVyBosCbbqSLKI5d2Zj
	 aWfNNwftZIvQg==
Message-ID: <sashiko-outbox-257268@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 4/6] reset: Add Cortina Systems CS7542 global reset
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-cs7542-syscon-v7-4-94bc3b586968@gmail.com>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
 <20261208-cs7542-syscon-v7-4-94bc3b586968@gmail.com>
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
Date: Tue, 08 Dec 2026 18:45:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] reset: cs7542: missing architecture or COMPILE_TEST Kconfig
  dependency
--

commit 1994828b4e428f502c98dea9ab9f441e3c054609
Author: Fil Dunsky <filipp.dunsky@gmail.com>

reset: Add Cortina Systems CS7542 global reset controller

This commit adds a reset controller driver for the Cortina Systems CS7542
SoC using the shared syscon regmap to manage PCIe, network engine, and
flash reset lines.

> diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
> index eda9c698a95f3..544cb79fac336 100644
> --- a/drivers/reset/Kconfig
> +++ b/drivers/reset/Kconfig
> @@ -73,6 +73,16 @@ config RESET_BRCMSTB_RESCAL
>  	  This enables the RESCAL reset controller for SATA, PCIe0, or PCIe1 on
>  	  BCM7216 or the BCM2712.
> =20
> +config RESET_CS7542
> +	tristate "Cortina Systems CS7542 reset controller"
> +	depends on OF && HAS_IOMEM
> +	select MFD_SYSCON

[Severity: Low]
Should RESET_CS7542 have an architecture or COMPILE_TEST dependency?

With only OF && HAS_IOMEM, this CS7542-specific driver is exposed on all
non-ARM OF configurations even when COMPILE_TEST is disabled, unlike other
SoC-specific entries in drivers/reset/Kconfig (for example RESET_INTEL_GW).
Since ARCH_CORTINA_ACCESS does not exist in arch/ yet, adding
"depends on ARM || COMPILE_TEST" would keep the driver selectable on ARM
without exposing it on unrelated architectures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-cs7542-sys=
con-v7-0-94bc3b586968@gmail.com?part=3D4
