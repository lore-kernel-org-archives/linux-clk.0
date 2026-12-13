Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173255;
	b=DD73DexpWu1sP1F+BcoGeGG65LIGGkxsMgXAVixDnhyHFIfEw/cM9a5fwoAaQChtOgCG
	 07z7fjYP7OVvAtR27HeIHHngNjLoH6QVjfEuTLZZ6cCCiLIYEhAKUt+Hf2Z7OnrCJERte
	 5HyzGbLoxmNAeG+EOgOtihy+XOAePEU+R2JHgTiGT88D5EzFU9MKRmARjTd3poRXgrWyZ
	 Y3wLlowgh6qe0nIGAGpeADhPc1aYUZfnrUFGYL1WojIOJR9zpmaw3X/asbRBP/RlTLODf
	 arGGtO+4a75A3a8LQu4mn57G+O6b3VEMrLmWkMnhTzaHb8jvuyqYHw0wxqeRIuN9b/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173255;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=hD9pCM987/GP3fx7KrSklWT73+6HJBsT/hXAMdJH1v4=;
	b=l+1QRk5+Y7WjtYtJOGOqr+ow/gcan0qbVhCVIuFTyUynKvc9jabUwDj/tZtphY1efJeS
	 WaSlmadbiTzX7cl3fYn1z7lwHRD2PGrMUH0mlxU2BPd42iNKL5gG/fNgMyNj+5jiTNtqG
	 S6w30tsnVV1wf/izHeBAVdbTBDUy8XT822XGubEgw16JPKykIA8WHmFhlr7b0Ermwq9N5
	 JvoPALpKpyRkbwes5M0mix+qnTmOO4aBCaEs2Xc0CCEQr11e6bNdYCzCHXWFsL2/aihKt
	 zU+cEIGD4te5aHrgS2xPEhjaDW68C1DCigiamE/4nwZmfyGp80EPcgVTCUjo1LhH+Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=fO3NBofZ;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45221606A32C;
	Sun, 13 Dec 2026 14:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45221606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=fO3NBofZ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 21ED3C0A2A5;
	Sun, 13 Dec 2026 14:47:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 45C9660887;
	Sun, 13 Dec 2026 14:47:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0507511ED0448;
	Sun, 13 Dec 2026 15:47:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797173252; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=hD9pCM987/GP3fx7KrSklWT73+6HJBsT/hXAMdJH1v4=;
	b=fO3NBofZTMKXzdcPx9jRdHJOVkeRrb6lgBaF3ToKKlBTxhY5lk8EpVSCgIXJNlQmTBnmhf
	eQ9Fq7Eg9MnFZ7+CuT2gVjJKtl4TZCY5uGzgBsutIddOmA4xthrCv9ciHHMtmtNk5fNYqs
	CkvRaHHoc7LkL4W8x67+8q6s7dqjKoevP+fIRVKRAssai9C/TY6uUvDYIfmq+PfE3oSGRN
	s9rhhnJ9/vaO77jZlw58SnQFuDw5JP1xrkghqzXbd/uMxPFsSnAHOit0MZVQkx+w9b5dUQ
	EmDtc//h3IkYNTNhVnEVZ/E296dD7Xp7YSlrPTUdGIxCUVdcxn03b+O/02JEZw==
Date: Sun, 13 Dec 2026 15:47:25 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org,
	stable@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v4 0/6] i3c: renesas: Add RZ/G3L support
Message-ID: <179717319993.226480.13456053664651974909.b4-ty@b4>
References: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com>
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 09 Dec 2026 11:36:58 +0000, Diogo Ivo wrote:
> this series adds I3C support for the Renesas RZ/G3L (R9A08G046) SoC and
> enables the controller on the RZ/G3L SMARC EVK.
> 
> It starts with a driver fix, which is independently applicable and
> marked for stable: on a pure I3C bus, the I3C core leaves the I2C SCL
> rate at zero, and the driver used to derive a zero-width open-drain SCL
> from it. It now falls back to min(1 MHz FM+, scl_rate.i3c) limit instead.
> There is also a small cosmetic patch removing a comma after the sentinel
> in the compatible table, for consistency.
> 
> [...]

Applied, thanks!

[1/6] i3c: renesas: Fix zero I2C SCL rate on pure I3C buses
      https://git.kernel.org/i3c/c/545e1e531bab
[2/6] i3c: renesas: Drop comma after OF match table sentinel
      https://git.kernel.org/i3c/c/a4e742e0dfd1
[3/6] dt-bindings: i3c: renesas,i3c: Add RZ/G3L support
      https://git.kernel.org/i3c/c/4fdd9e7d0050

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
