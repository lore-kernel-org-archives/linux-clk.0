Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686309;
	b=n8jneb+nQRb3bOsAI5w6rSsMS8ko94F/fZ6qfo8dgVN7XyjEcZ7P2muUxaxDwICFDs86
	 93ZuRGzpftcY2s3Y40Fo8PheoCtrV8tn/CR2mYyt4FRCWXG5jf0nIG22YD9KfFMu7Dx6e
	 toRRz3ltxavSOnv5CFIFOoDqPwY/2yCTq5ktId2X54H1BOFZl+JCYLYSCU63AUxe4Y07h
	 /9Ed7xOHGfN6WFVgol1wnAx5MoCuQBh8ngQoOU0wHiC0w1xcbe0LGk0Dsf4VZhEto8vYN
	 nS2sCG/tnQ1Aj82gR2lHC681VAauevjAozfcLyyESZOQoeJNnPoca2KGD+ozmrNqy+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686309;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ofp8nLwKckzdXoXNeChLTRb8XnuLHIsADIcUqQzJWYM=;
	b=YdyT3xDP/piEszIPZUIT4bLXFxtyAtq6qBP5XD+RnWoK1pnF1BpOjXlEGFQob3YDEaRm
	 /Dz1Wla5Tn+ggGqDH0hiWruIb0z8+hWGMatZ+CIXcCcgP0L9DoEg73NBDxi0ldOTmowqZ
	 3uNyq9Zowsyxt9XXUYHEKwCfygAELsoZ6tXfqc/ttPXBF5XGwSbl4+P9M+M/cTAAyaUza
	 YriylIkrG+fMIAoseY8AR/rklccqO5fKC075tmaF4+rv8l3/0q4VhsrjjAJEXqEQk4Jam
	 0qGK/t+/Wh19vaxHE3+0HFKKvbEnq4QJmkpGTaajbTsYIBneWRz6P/cwz2ndDaB+UHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POeBGMci;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70CEF606A32F;
	Sat, 19 Dec 2026 13:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POeBGMci
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 990D51F000D9;
	Sat, 19 Dec 2026 13:18:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797686309;
	bh=ofp8nLwKckzdXoXNeChLTRb8XnuLHIsADIcUqQzJWYM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=POeBGMci8yk+c7pYqGbBaxtKeonk9h1wKbIuVnWmg+FzBdaIlmwGsH7jlSKlIK/0b
	 8Qfpj6t0/mtsi9xYhrcLOByoVhbVa5Pa13LUI3nPmd5AP5rHygHwkAdV+/TncUGr4h
	 PZwF2151JzxryKp/v69c3YaJhUeHNQtwXlrK5LLGGORHzbnPcAAEYy8fsLpctV78sK
	 kS8FdPxWg/vrEUdv7sZF3ZhRma/cbG9PFc3Lq7G+Fo57lvB/1xYU+mVGbb86iHl4QL
	 Z8RSs64VlyWBrvrLqTOFyXL/JGlGDdHvbQyhDAZ7Wp4yi/7IOWJF4dDPfk01R+xCtE
	 +ABCJCztsERGg==
Message-ID: <sashiko-outbox-279470@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 6/6] dmaengine: arm-dma350: Honour dma-channel-mask
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jelly Jia" <Jelly.Jia@cixtech.com>
Cc: devicetree@vger.kernel.org, dmaengine@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261219130336.2909371-1-Jelly.Jia@cixtech.com>
References: <20261219113319.2901444-1-Jelly.Jia@cixtech.com>
 <20261219130336.2909371-1-Jelly.Jia@cixtech.com>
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
Date: Sat, 19 Dec 2026 13:18:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: arm-dma350: d350_probe() registers 0-channel device
  on empty mask
--

commit 7351cbd10457fc83ac0ebf1547104661512a269d
Author: Jelly Jia <Jelly.Jia@cixtech.com>

dmaengine: arm-dma350: Honour dma-channel-mask

This commit adds support for the optional dma-channel-mask property in
d350_probe() so masked channels are skipped before accessing their
registers or registering them with dmaengine.

> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index 421685818d486..946c1accf3f0b 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c

[ ... ]

> @@ -1344,6 +1346,15 @@ static int d350_probe(struct platform_device *pdev)
>  	dmac->dma.device_caps =3D d350_device_caps;
>  	INIT_LIST_HEAD(&dmac->dma.channels);
> =20
> +	/* Firmware-reserved channels must not be accessed or registered. */
> +	has_chan_mask =3D device_property_present(dev, "dma-channel-mask");
> +	if (has_chan_mask) {
> +		ret =3D device_property_read_u32(dev, "dma-channel-mask", &chan_mask);
> +		if (ret)
> +			return dev_err_probe(dev, ret,
> +					     "failed to read dma-channel-mask\n");
> +	}
> +
>  	reg =3D readl_relaxed(base + DMANSECCTRL + NSEC_CTRL);
>  	writel_relaxed(reg | INTREN_ANYCHINTR_EN,
>  		       base + DMANSECCTRL + NSEC_CTRL);
> @@ -1353,6 +1364,9 @@ static int d350_probe(struct platform_device *pdev)
>  	for (int i =3D 0; i < nchan; i++) {
>  		struct d350_chan *dch =3D &dmac->channels[i];
> =20
> +		if (has_chan_mask && !(chan_mask & BIT(i)))
> +			continue;
> +
>  		dch->base =3D base + DMACH(i);
>  		writel_relaxed(CH_CMD_CLEAR, dch->base + CH_CMD);

[Severity: Low]
What happens if dma-channel-mask leaves no usable channels for Linux,
for example when dma-channel-mask is 0?

d350_probe() still sets INTREN_ANYCHINTR_EN in DMANSECCTRL + NSEC_CTRL,
which can disturb another non-secure processor sharing the controller.

Every channel is then skipped, leaving memset vacuously true and
dmac->dma.channels empty.  Because dma_async_device_register() does not
reject an empty channels list, d350_probe() advertises DMA_MEMSET and
registers a zero-channel DMA device and OF DMA controller.

Checking that chan_mask enables at least one channel below nchan before
writing NSEC_CTRL, and returning an error when
list_empty(&dmac->dma.channels) after the loop, would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219113319.2901=
444-1-Jelly.Jia@cixtech.com?part=3D6
