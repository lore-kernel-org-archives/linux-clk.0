Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329099;
	b=HaSYPEDjjTfGURgqyGCwI1QWhS16aXRH5DBFRQCVxqygCJuScFeRXf0nOS23jidwhsGi
	 Bcalj/uEhzn/alvkaePscqTSsdHbZozi4DdNHYtob0qAQAuDM9I1uV0MteG7B2tKgGsbL
	 hw47GBO6UZa8H5ObDyhaTG1ejSecMt13UNxK8lj/NAoXVQ29KpWIPzH7ntnhbLzbJ4fHU
	 3B+fnSKrM4QDsz+zkHSM6dKOJvOxs31urqfPSzxLPxhbrunlmXyEEF3Px85cKLCIe1WOZ
	 DwfAswp6PMhxAT3ZhPPN51niCm+YrbLr5qLBGWjb2m/o7rtMpPUzP+9Bv9Y3yHsuWIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329099;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ApSxbJ3Y1yueRbn1zIDLhbZFiuHBz/aQJKoZJ+F8vkI=;
	b=WuV2pCfZpe5/ir2ox4+hyv1hbhhG6V9CqCodKE8a90IhZohXjX+JUMr1ZRqHcNrQjD9j
	 nE2I7iBzerQEbO2Zm1oANMiv3nKCgdokeEgQSd0AB/P17jY3UFNJsnToOiKnTnvFB5KF1
	 xfmKS5//FUgxqpGRwHdHGQa8jMe3Hx59Y1qHsYMS+jJckJ3OqrLmDMvN79I5SDTseYQr8
	 4Sf3cm+VZrNcAVqb3zPvSsN2fe8lIELhl/5H/m/a1r1umek18AdxgjraZef+5WxXaxUSF
	 WjgezgT4JYL1JuX2/cNzAo+kigXCYwxTZBTvbRglcUC5wMq2IvtuZFjUvQ/1AsXL3jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K2NyDdYx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A471606A334;
	Thu,  3 Dec 2026 20:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K2NyDdYx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62B5D1F000CE;
	Thu,  3 Dec 2026 20:18:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796329098;
	bh=ApSxbJ3Y1yueRbn1zIDLhbZFiuHBz/aQJKoZJ+F8vkI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K2NyDdYx9S+iO4j6Fg9NJ7R81gCn+rKXqmKgAMlm5pH8TlauwBESZx95qnoKwCjmW
	 6jJhIEHSV9/MacMWCBfWYbvIwbUfqn03UJlPeU65OaehuJG2c3ouu5KBabZAY53LbK
	 3kAFjseG0VTEVCuNpWjj17B9jEYDNtPX+uAaFeRqgp/LiD4FUzrwBkpCqx+zvAwE2k
	 qQ9GCWCqFKNsYK/KCGR0VlcazqyT6Saoh3ibQ9DgvpogIU+MnzokqflPgdrONi+/ut
	 AafwZ6Tgw9ftddcrboz0Nm2pnViERCD2QNxoA/yBlr+fTs8e2C24F/jq8NTY5PhbVF
	 MZowQHcKk7fdA==
Message-ID: <sashiko-outbox-248615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/4] dt-bindings: toshiba: introduce
 toshiba,tc9564-clock.yaml
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Elder" <elder@riscstar.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203200948.1595470-2-elder@riscstar.com>
References: <20261203200948.1595470-1-elder@riscstar.com>
 <20261203200948.1595470-2-elder@riscstar.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 20:18:18 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: clock: stale critical clock claim in
  toshiba,tc9564-clock.yaml
--

commit 4d0e4fae8599dbb4b32f9fb34cb179cf3508509a
Author: Alex Elder <elder@kernel.org>

dt-bindings: toshiba: introduce toshiba,tc9564-clock.yaml

This commit adds the Device Tree binding schema, clock and reset ID
headers, and MAINTAINERS entries for the Toshiba TC9564 clock and reset
controller.

> diff --git a/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock=
.yaml b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> new file mode 100644
> index 0000000000000..2217eaea05e21
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml

[ ... ]

> +  The clock controller exposes a set of simple gated clocks, which are
> +  controlled by two registers.  Each is derived from one of the internal
> +  fixed-rate clocks.  A total of 21 gated clocks are implemented within
> +  the chip, but support for enabling and disabling only a subset of them
> +  is provided at this time.  Two clocks (I2C and PCIE) are marked critic=
al
> +  to make it clear that they should never be disabled.

[Severity: Low]
Should this last sentence about the I2C and PCIE clocks be removed or
reworded?  After the v5 update, neither this schema nor
include/dt-bindings/clock/toshiba,tc9564.h marks TC9564_CLK_I2C or
TC9564_CLK_PCIE that way anymore, leaving the description stale.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203200948.1595=
470-1-elder@riscstar.com?part=3D1
