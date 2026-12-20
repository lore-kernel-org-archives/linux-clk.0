Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758014;
	b=DQaucGmmx0+HPFkjliU1NWXdzQNn6qMYWMsBQwlsDfO34KjlpHad8M6Q1yVoxrXinF3N
	 MgeDJ344LafPWx4It/9MqkWV1Q+Lb4qX0m91tlchNiQ8qSjkNprP7rK7j/sXaDklYBa/o
	 l5LLma0gFP+EeZ9/PRE8aGMrsYmY4sFEdXARAK9cIjSePrTJoq9GqzEP6Zk7OiqlUN4sW
	 Zas8xipTockEvAzTGOGyDCayFAcclxNUNraL9cxrl5LbVnh2yp2iKH8fTaaPBS3cAemRA
	 LT8eBgHG3mq6pQ3MVwKgRxYqDsl0XGcRA2W0Y+Fe8hhOjRvd3slgLwNMqjMs/SahupQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758014;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QJFEnZeF51jFwvZNnHk4cMmTotC6Gh+spbbs3WURABA=;
	b=xStjJUWIRe2meodhiq74gKcu00oVCN2wP9ar2GicSbR35FJiOzh35WnWF+ZrK8Qm81yW
	 ZDowcOlj5/M+zqlXgHySR1nxflWdd7PqPd661RpCJwOFTQbf8EfVdv23oR1rnyoIzy55c
	 7BG+6XsiWCXUebUzvHD3F25hK722Ufdd8wRJRq2FMc2lYXDRR6xoH6jwZXx5LahlJwR51
	 o1fvcU/cxhB5eP3rpnGJZBr/5GZomdtpnMVNf/5qf2rno0c+FTRgF0wpb0I7G6WkZVg20
	 NhQlEtX8UVV4SmgG39OCVv9Kg4Un1d1jMN3Lalr0yUjGiBDpMw8OHQhcHQV864xOB5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZlVe3tFc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8286606A31A;
	Sun, 20 Dec 2026 09:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZlVe3tFc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EF491F000D9;
	Sun, 20 Dec 2026 09:13:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797758013;
	bh=QJFEnZeF51jFwvZNnHk4cMmTotC6Gh+spbbs3WURABA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZlVe3tFcPfop3gSz8RfI8nninHjH5b5zp5P46NYB7tQ8KbqwCyP5I2xFOrqIsVesL
	 zOOAq5Dtvj2e0gBtUthSr6mUZj2LA7G8wwKFc6vKwbiilVPNeIjiQJwHvuYJ+z67fX
	 rmM3ns2oFLdUvqqKMwQOPSRBItA2LJswGp5Z6348N33wG+Laq22ffYOY0urh0NQATf
	 N0rCiB8eoKSzzPfH+Y3EVKwBWWVQ2Zgdn36b+ohgC2AL90vBYE/103KZ2U74gmMMsp
	 MfOwg9EiEnOq2Mbnq2C6CX2wVgEfejcwU3c1u1Tt+lsIM3lRm3cnqmAcDGigL09qJO
	 SWc0bt2lSQCew==
Message-ID: <sashiko-outbox-280201@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: clock: exynos7: Add FSYS0 USB host and
 HSIC IDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-1-42e5517ef001@gmail.com>
References: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com>
 <20261220-phy-samsung-usb2-exynos7420-hsic-v1-1-42e5517ef001@gmail.com>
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
Date: Sun, 20 Dec 2026 09:13:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: clock: exynos7: mutating FSYS0_NR_CLK breaks DT ABI
  policy
--

commit 00bbf70a774436c9b33033796f2b05f8f7271e9c
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

dt-bindings: clock: exynos7: Add FSYS0 USB host and HSIC IDs

This commit adds USB 2.0 host and HSIC clock IDs to the Exynos7 FSYS0
binding header and updates FSYS0_NR_CLK to match.

> diff --git a/include/dt-bindings/clock/exynos7-clk.h b/include/dt-binding=
s/clock/exynos7-clk.h
> index fce33c7050c85..79fddc2f4b9fa 100644
> --- a/include/dt-bindings/clock/exynos7-clk.h
> +++ b/include/dt-bindings/clock/exynos7-clk.h
> @@ -138,7 +138,18 @@
>  #define OSCCLK_PHY_CLKOUT_USB30_PHY		8
>  #define ACLK_PDMA0			9
>  #define ACLK_PDMA1			10
> -#define FSYS0_NR_CLK			11
> +/* USB 2.0 host and HSIC */
> +#define FOUT_HSIC_PLL			11
> +#define ACLK_AHB_USBHS			12
> +#define ACLK_AHB2AXI_USBHS		13
> +#define ACLK_AXIUS_USBHS_FSYS0X		14
> +#define ACLK_USBHOST20			15
> +#define PHYCLK_USBHOST20_FREECLK_HSIC1_USER	16
> +#define PHYCLK_USBHOST20_PHYCLOCK_HSIC1_USER	17
> +#define SCLK_USBHOST20_48M		18
> +#define SCLK_USBHOST20_HSIC_480M	19
> +#define OSCCLK_PHY_CLKOUT_USB20_HSIC_PHY	20
> +#define FSYS0_NR_CLK			21

[Severity: Low]
Does changing FSYS0_NR_CLK from 11 to 21 break the DT binding header ABI?
Headers under include/dt-bindings/ are shared with external DTS trees and
other projects, so existing macro values should not be silently changed
(the commit message also does not mention this update).

The *_NR_CLK macros are driver array sizes rather than hardware clock IDs,
and fsys0_cmu_info.nr_clk_ids in drivers/clk/samsung/clk-exynos7.c is the
only in-tree user.  Consider leaving FSYS0_NR_CLK unchanged and defining a
driver-local clock count in clk-exynos7.c instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-phy-samsun=
g-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com?part=3D1
