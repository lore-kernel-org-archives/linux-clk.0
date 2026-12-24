Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121858;
	b=sIfaXTgq1j4aaRQ9i94HelWEz4Lx22UsxOHt14PhnaWmh8ZkUvFsugaS9k+QbQYrsfgx
	 ktJ/Yq8+vllmiNWQ3GeBZyB0MWkraE8QeAX9bRp2LmfaCe864t76OvhdLVdJeKTmBwX1A
	 FO5/7cc74EJKygXnwIdNeHWtmd6fg2A6BbkWW6f5J02WlVbucMNWXHyGj2dR2VwhIE+EJ
	 bJG5QdyZaRmU/pNGlzTORjdOdcNfOVa3nNxQeLW7mkHeLgHs8f4zwmTs2GeHpu/wTb5rM
	 r1SZg0M/G/P5fJuwS1JZxcdL9cA/ifj7BFPw+PhBX0bEqJ3R1+VRoHIqo67Lcd6cyNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121858;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=pKIchq/jg/TxTCjJffBhSW+n92cybcXMQJkcSAbipaA=;
	b=ZF/uNW/V9hzYi2kOet7CxJCnxPn0oM+JlVKE9bHTlskPfveA8MQbC5rLj7U4Cv5LxtwM
	 eyIPJq34Q46BF9C8yUoQQH+u9h7HLQA5lShZqjSyibNF70ezz36K13EOUKBDfHQnvNfjA
	 J8KZqBQhtrSLOhdMbnTPBJwxIlF4ZjWgSfjgamld30ophTCnPfekhO8tg3AMmuVI6vfqj
	 AeJo0IMwvjyHpDVj3J0bmIigjqgOe8+BJX5gNOrkzOsB87v5NEDOLaUPfgF+rZjwwU9xH
	 bMHgsqrhcP7XQDCzg8VoSSzDLJ8V1LaDTafxR/U0WG96mGEYJ1/WvlVKgaJgfIDQ2CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=t0rS821R;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FDD2606A31F
	for <linux-clk@vger.kernel.org>; Thu, 24 Dec 2026 14:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FDD2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=t0rS821R
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 2812BC0D61A;
	Thu, 24 Dec 2026 14:17:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C79A2604ED;
	Thu, 24 Dec 2026 14:17:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 47F61102F1ED1;
	Thu, 24 Dec 2026 15:17:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798121853; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=pKIchq/jg/TxTCjJffBhSW+n92cybcXMQJkcSAbipaA=;
	b=t0rS821R2Ov96t/N4YpaMwatWLsq8AXr5n+Oez55CAvDI5mzcvEEKMSeSRZFhg1dzBSbF6
	MdNKMNb1VC9XUFLD7hO0Ij+AQVjyQuv/LM6Xxsz/PWqTOgpndTT/5vya1CTdyMCZX+nUqP
	MnqOd+um3UQQRYXHNDYDZ0lmEPpGj0f9Zt7juik2F+xwdTqp0Ehb1XLCCYGQRjYbM2hUO+
	4ZOVwJdenA57QZkwkK5iPBL8g0djEjFFxm+bh2JVvrGjm33hlk75E6jgQm9UMyQflGjftm
	dyDMMmz6acmVjHLBet7RtB+veZdPJri6tydJrsyDW4srb5d9fdotFuob8SSmPg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>,  Brian Masney <bmasney+clk@redhat.com>,
  Jerome Brunet <jbrunet+clk@baylibre.com>,  James Hogan
 <jhogan@kernel.org>,  Mike Turquette <mturquette@linaro.org>,  Michael
 Turquette <mturquette@baylibre.com>,  Krzysztof Kozlowski
 <krzk@kernel.org>,  Marek Szyprowski <m.szyprowski@samsung.com>,  Ulf
 Hansson <ulfh@kernel.org>,  Sergio Paracuellos
 <sergio.paracuellos@gmail.com>,  Heiko Stuebner <heiko@sntech.de>,  Neil
 Armstrong <neil.armstrong@linaro.org>,  Kevin Hilman
 <khilman@baylibre.com>,  Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>,  Jonathan Corbet <corbet@lwn.net>,
  Shuah Khan <skhan@linuxfoundation.org>,  Randy Dunlap
 <rdunlap@infradead.org>,  Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
  linux-clk@vger.kernel.org,  linux-kernel@vger.kernel.org,  Stephen Boyd
 <sboyd@codeaurora.org>,  linux-arm-kernel@lists.infradead.org,
  linux-rockchip@lists.infradead.org,  linux-amlogic@lists.infradead.org,
  linux-doc@vger.kernel.org
Subject: Re: [PATCH 9/9] clk: warn about pass-through clocks with recalc_rate()
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-9-3c515a04a7f4@baylibre.com>
	(Jerome Brunet's message of "Fri, 18 Dec 2026 20:05:15 +0100")
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
	<20261218-clk-ccf-range-fixups-v1-9-3c515a04a7f4@baylibre.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 24 Dec 2026 15:17:27 +0100
Message-ID: <87bj6a4vbc.fsf@bootlin.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3

Hello,

> --- a/Documentation/driver-api/clk.rst
> +++ b/Documentation/driver-api/clk.rst

...

> +A clock without ``.recalc_rate`` runs at the rate of its parent, and a
> +rate request made to it is passed unchanged to the parent if the clock
> +has ``CLK_SET_RATE_PARENT``.

Isn't this colliding with the existing definition (clk-provider.h) which
recommends to initialize the clock rate to 0 if there is no
.recalc_rate? Maybe this kdoc shall be updated as well.
