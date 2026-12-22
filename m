Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938759;
	b=vRcR85NqMz4jpTevtHqBV1M7kFET3srCHZnS5mfeatAvmZZcFv0PeEHM7O6LR3rBlBkC
	 I/8Pj+aqvPG9LYVIYTfru2Ef+tS7mDXMVc7wMWir4khnvsH3hVhzjH1LVESEdTiSMIbxa
	 We6khO/mdo3ciMXtRYnWWMwwOAnec7lCej2Rnt83poiSyNjAVlepjFS408yKlZOiuBx7O
	 9dVNAOwMV/OndWJDIiLG88N4bvz8G+6e8SCmjY0kZPsVuMOr1Jm2mJIk2Ih5HZK8sH4fW
	 SJPJsJpr0NUtdK1gePcX8QeiozcvXJu29fZpCJqudIUSqZKsVXXDyxcrxhNAKlVZM3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938759;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Z4ifOULr0N6Ff01FolgYs9bJXE2W9oy92XZaLkE5Dbs=;
	b=CFMQShFz9H3fL5fapt9Ba0Yqrr6D3CVS3SDSViSZISx+4uncm3s9YU+zXCFTNgdVBzZf
	 BX9KQmBfoWel3+0iYEQk1z/9D2OiDMCRVgZf5kQYgTn9Beb3NdheLsnc78ka5jtw1M33/
	 0aMfiScZ799Xhp9UNkpsFHGRS0mrkaG4p+pUEn9tw3psJ73WZewGTk5ZKX4PPnbFrTEKg
	 jb62W5BcNAcw75U9HE2hwQ2sgMQ0sPnNQ6ZJq9etVfO5EqrQbHQ/ZydqwX9I3FUiietUT
	 nynnYU/XgOjMPQkKmIr2mvuu8J5T3LGuxvCecj4g+2Wk2Xq0hvtenWOVNpQW2i2CE1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NrB6dL8x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B6D606A333;
	Tue, 22 Dec 2026 11:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NrB6dL8x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8FCB1F000DE;
	Tue, 22 Dec 2026 11:25:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938759;
	bh=Z4ifOULr0N6Ff01FolgYs9bJXE2W9oy92XZaLkE5Dbs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NrB6dL8xchXdby/NmNxVG81Q1U1tMDQJVL0etXl48g1ywgzTRkvaa8h0BgbQDgsKh
	 RbgIkil6DgZe+XeU5N+beWGo9D9oEZ9gZffb1WEppSfHlxmEBbeBW0vkpGPqedlIoT
	 bpDK/bHk371wISjA55e5wZrqHmLRu4iQR07ryQCMu95FtERyzJeB3EzkMDms2FS2l2
	 9wbBdpnOGuf6BBjJY1Fe2E+g0lXNLvSJhIZKgjaBldQi6ukvCP3oGWN5pRsJe3luxa
	 jCuIpzBG0ct5TV5D7g8osmm3qvY2SNvpNS/7N3lc2P0KeXOSsETWrrrOr/LDjyPRxk
	 h6m1QQkPDeD5Q==
Date: Tue, 22 Dec 2026 12:25:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mayank Raut <msingh2127@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Kevin Hilman <khilman@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Yu Tu <yu.tu@amlogic.com>, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Jian Hu <jian.hu@amlogic.com>
Subject: Re: [PATCH v2 1/4] dt-bindings: clock: amlogic: Add SC2 PLL and
 peripheral controllers
Message-ID: <20261222-woodoo-merry-finch-9ebdbb@quoll>
References: <20261222-sc2-clk-v2-0-028b71d9e1a6@gmail.com>
 <20261222-sc2-clk-v2-1-028b71d9e1a6@gmail.com>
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
In-Reply-To: <20261222-sc2-clk-v2-1-028b71d9e1a6@gmail.com>

On Tue, Dec 22, 2026 at 09:07:53AM +0000, Mayank Raut wrote:
> SC2 shares the S4 clock indices for common clocks, but uses a different
> HiFi PLL fractional base and lacks the demodulator clocks. Give each
> controller its own compatible without an S4 fallback.
> 
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>

Can you slow down please and actually allow people to review your code,
so you will not make the same mistake in 10 separate patchsets?

My last message here and I drop all your other patches.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

