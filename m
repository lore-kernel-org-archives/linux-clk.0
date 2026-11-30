Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796012167;
	b=goCr0eMhr08OGOST4UyEsNwPrj+8WzDinkW+xCTJ9CMp2M92ToftalftgFsPzddKYzAD
	 UFNaX2k+OribWzeMvA6kAUEaxD5aUYrs1rds/AriPAIebneiHNVJbpiyweVgkspVH9laA
	 wjDnHbxSyM6rHMdvrrKaDPB4J7v6AW/oT6t2I/LzCvXKR8/n8kKElTO9IW1LMEq5ezstX
	 zXwjyidjJCQUyELjsgSsHg91Os0b7y6G2eWtrtJFSVqenvJmBiqg30MJ0WLFP4su1W8sU
	 fVHl2z1CZ52oVgF0PH3uXlCaDyuKo7P3Z80wExLQ/P7yB63xgRf15kFmf83HtGsCL3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012167;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=VDUWMTvwyF9Jd8bfojgbYjUpn8VpBiDIx9tzGsRKHjs=;
	b=S1GLsGRSR9L4UTZyQe12dtDviWcHW1XAgkvKuF81RQmfhdxVulBjaQUlbPDbp+7NpaYB
	 v6ukpCBNNKxSw4f90OdSKi17Qck2uofRdg84jdxgj0dsNVthoPHNC10FTcBfvOsxDsMTF
	 12wtynkdLVRd+EklP25tik+J0TpNTY62/+qYC+lu+qyaocX0XD6TTHUwu86xXbqShY6QR
	 /aQJaGM3j8ju29UqgRx9EHPVUyaSbo9Ns6OljvBteDzY/R2O/Jx7mKdvSYM8VTR2S4sZB
	 uWVJfurpFugmfaoKnJcCtwLz+/BI+D2wSFFxOZhlahmIpB4BxFSA3XkO5Kd5zjwIOqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJ+AJy70;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89F1606A31C;
	Mon, 30 Nov 2026 04:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJ+AJy70
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B57CC1F000C1;
	Mon, 30 Nov 2026 04:16:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796012167;
	bh=VDUWMTvwyF9Jd8bfojgbYjUpn8VpBiDIx9tzGsRKHjs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UJ+AJy702S9LS19Ia4sVPvkW5JRXWzeGTV6HElfiOHgJ9B3jfZ7rEG76kxq0+9qZ4
	 tzJh1/x/NggnD9v/t3suugYZdd+8OpCWiXFRyMd5ny/mXtSFtKtRTST1GOAkDBUGRu
	 LTitqRknFQtOy+/exeJe95U6lOv4Db3C2kKX44aEn1c7J0tyLCfFbEbnvDeV0RdOlJ
	 zJ+aHKjnFzAjFW4hw3PGbZEaoAxr2JMgLuGk8VIskNxNyRF5YwZWfEYqbw2aZ9T4/k
	 c0igzueG/6Hl0n9ua+8EztRv83wssk53A+ytZLBw+cqsF1foSxZg7HTUqgv05abWac
	 etPHil+WTlosA==
Date: Mon, 30 Nov 2026 11:55:44 +0800
From: Jisheng Zhang <jszhang@kernel.org>
To: Richard GENOUD <richard.genoud@bootlin.com>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v2 13/13] arm64: dts: synaptics: add SL2610 family RDK
 boards
Message-ID: <awzzwBi7pYStA1DA@xhacker>
References: <20261115102401.3520-1-jszhang@kernel.org>
 <20261115102401.3520-14-jszhang@kernel.org>
 <0828126f-54fd-43af-94ee-35d1047378db@bootlin.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <0828126f-54fd-43af-94ee-35d1047378db@bootlin.com>

On Thu, Nov 26, 2026 at 09:16:45AM +0100, Richard GENOUD wrote:
> Le 15/11/2026 à 11:23, Jisheng Zhang a écrit :
> > Add device trees for the SL2611, SL2613, SL2615, SL2617 and SL2619
> > reference development kits. Share their common console, memory, pin
> > configuration and regulator descriptions and enable the populated
> > peripherals.
> > 
> > Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> > ---

<...>

> > +
> > +&sm_uart0 {
> > +	status = "okay";
> This will be needed at early boot, so please add:
> 	bootph-all;

AIUI, this is uboot only, I didn't see any linux kernel code to parse
and handle this property. What's more, only some imx and renesas
board dts added it after greping all arm64 and riscv dts. So I will
not add it.

BTW: I will send out a v3 this night. Spilit this series into
smaller as maintainers suggested.

Thanks
