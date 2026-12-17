Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489771;
	b=TQhk0VfWl9mw/PRHdy6TCeuTiuV9gocD+nbWDhWFteuR3SdYAc8BYAshDPxLs9EZYFr8
	 w+vcTjAlj/NqUwM6B7b1PUpt7HT+zlIAlaRN0FYJlBXfn6Zh/VOmf43yg9GYcpmWCDv+u
	 fPg0gRnsS1amct01XEi6J+Hmgd2EFwK5nJklhMrLPMoi2ifGw0kzvtErlITfYMqw43thh
	 CWZrOVn4rAag2dzHJY+r/YdPwBbqyyOGsimvx6fFdaaNJT3RTfoFADNtQ9gKS/mGE4ZU0
	 Dbx1NdWw8f4pxSll1ko9GtrSO9onlduTlQWqkj/sjKeWp0qnAk0DrYYMdhbt4nCd9Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489771;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=PuQtufhGUjLsqe98fl4ewGmTjZnlrfc4IQuk25Dq93I=;
	b=JBzatBt1Qi5enJnm/1yJpXneaNAaImKJU4AlWehXlK6M4LH1EJbZv2OPEuiroUuLc8S6
	 3N28Rbm7C84F5KbPNyrmyUfhuJGVEuW9/Wq2TElnfPGhEpv2tr5h/dEACQwZeGnvqaMAG
	 RlIXCbVQZhrr4g7NT+hHIvRHChSyybiw2rGEi13icU268lBYbBNEBnSqE3ONs6O3++5E2
	 4nU9AU1G+jizrXyiYIPLE/Ws+INw5L/XCXnGJcDkobvpU1sOw3z1WYF27LxbMuaUNV3Sg
	 HiXJlo+4J7v8+EqnEjIEIdw3MlWiMYN0MEXRLEB1ebjzjSfSOm7h6T4RJYMxEBVCecQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+OzUhRy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE92606A329;
	Thu, 17 Dec 2026 06:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+OzUhRy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E40EF1F00936;
	Thu, 17 Dec 2026 06:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797489770;
	bh=PuQtufhGUjLsqe98fl4ewGmTjZnlrfc4IQuk25Dq93I=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=d+OzUhRyRkEr+HQhtq4xCUNhX6JIzOvevwweuBF2J6YUCcbrpsb6Wq1P+6UMe7VS7
	 Ed2AsYmfeNgofCIVAQYZYTdEgjLouXlKKRX02lo0lcexbSSlAP2WTyZxyzPIN53l2c
	 epAc/r5l0CZcC0U1PKTHhGJoXj+5AyLypbPkEyevxe6DX0dwMMRhIrYxnQt2M/5Q0y
	 OHWH8xwJQJJJjNZWx9TxNqjOhZnrPQdVyLW7WISgAm8uX+XI1nCWSoUAYNlhDgVeIJ
	 t5R9QpiAZdvqolS7WDcfgkAVToX2xtbxVR5/ZkbjaX0Gd0g/+lUd1vpRkeYYw6amOS
	 MovyPia+KEAlw==
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/4] dt-bindings: clock: mediatek: Add MT6983 clock
 controllers
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Eugen Hristev <ehristev@kernel.org>, 
 Chun-Jie Chen <chun-jie.chen@mediatek.com>, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 phone-devel@vger.kernel.org, Roman Vivchar <rva333@protonmail.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261217-aries-clk-v2-1-812507bed2a1@yahoo.com>
References: <20261217-aries-clk-v2-0-812507bed2a1@yahoo.com>
 <20261217-aries-clk-v2-1-812507bed2a1@yahoo.com>
Date: Thu, 17 Dec 2026 07:42:47 +0100
Message-Id: <179748976721.16237.14142335855575691752.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-17 01:05 +0530, Venkat Yadlapati wrote:
> Document the clock controllers of the MediaTek MT6983 (Dimensity 9000):
> 
>  - apmixedsys, topckgen, vlpckgen, infracfg_ao and pericfg_ao provide
>    the PLLs, the muxes and the infrastructure and peripheral gates, like
>    on MT8186;
>  - the three imp_iic_wrap blocks gate the I2C controllers, and the two
>    ufscfg blocks hold the UFS host controller gates and resets. The
>    gates are not described by the MediaTek kernel, so only the resets
>    get indices for now;
>  - audsys gates the audio front end;
>  - camsys, the two vdecsys and the two vencsys blocks gate the camera,
>    video decoder and video encoder subsystems. They are only accessible
>    while their power domain is on, so they get their own binding, which
>    requires one.
> 
> Add one clock index header per block, a reset index header for
> infracfg_ao and one for the ufscfg blocks. The display subsystems
> (dispsys0 and dispsys1), whose clocks are registered by the mmsys driver
> like on the other MediaTek SoCs, get a clock index header too; their
> mmsys compatibles come with the display series.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

<form letter>
This is an automated instruction, just in case, because many review
tags are being ignored. If you know the process, just skip it entirely
(please do not feel offended by me posting it here - no bad intentions
intended, no patronizing, I just want to avoid wasted efforts). If you
do not know the process, here is a short explanation:

Please add Acked-by/Reviewed-by/Tested-by tags when posting new
versions of patchset, under or above your Signed-off-by tag, unless
patch changed significantly (e.g. new properties added to the DT
bindings). Tag is "received", when provided in a message replied to you
on the mailing list. Tools like b4 can help here ('b4 trailers -u ...').
However, there's no need to repost patches *only* to add the tags. The
upstream maintainer will do that for tags received on the version they
apply.

https://elixir.bootlin.com/linux/v6.15/source/Documentation/process/submitting-patches.rst#L591
</form letter>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
