Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795948859;
	b=eL0x9s4h1TchhqNZZDSYiR24bAwPHosOeRU0bO7PpoWYBYrgdhNpQcDZ0tYI2k8ryfpq
	 0cBuLg2LOyra1ypvAkRh6TbR9z6TSKL4pWwDdGWHu8JoYLVuhrHiPmuQFKWgzhNPKCeP/
	 IHS2Jv1Qb1QKfTshxZ4YlGAOZUI1UNmlFaHHM1LabjxJpF8A75JRsyZ+Vz3eB+CnsWQtE
	 WcRgiLcoKE4EDVHGlgjr2LscMfVKxcfekd9GdxUgOL0cFtar6WWKVaIljeMpAG8apzq9B
	 UCMkLMIo6tyN4LK8NhMhQYYrRtzJz0iZs1egH0QMHL3l2FH8Q+zAaMnrQbcUPtGxVZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795948859;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tYv/K/IN9UtswazjBRrlj5SxDhDpLWzOxwKu4Jm6iTM=;
	b=FSRbdCflQn3zfENk3teoJWH+wspQ6EDhPImLaNi9EWhAxK0qeCJEsF7I4AnsEHdiD/Jk
	 mfuXT1vNS25pl0cCMuRbtev5SqTneaZ2CBa890/fXG53YXnMsK/F3V+c6dAMXykKrFH8l
	 g08cHDS290nexbXBk6Xr2xHKOxs8Thf1XFm6Nw98srvltwNRsIkRvw0SbM9dGl+Qt5YHg
	 TxX2yMDXwxvi/UUoMAOcZc63JkLkI1Vnxke3sq3jO0Jp4INd+PAgmWRnK6V1HqLFkHfGZ
	 IWcmZep8qn00gYSSsmkRwRha8XDHDsvr5ziYevZhC9vE/ITnH3PtcnlRSgiHJ2hqvdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYfD7xR5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D7EC606A323;
	Sun, 29 Nov 2026 10:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYfD7xR5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B97A41F000C1;
	Sun, 29 Nov 2026 10:40:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795948858;
	bh=tYv/K/IN9UtswazjBRrlj5SxDhDpLWzOxwKu4Jm6iTM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SYfD7xR5qgRQ6ap2Pg71F+30PAkWRj9RwVuLoLMkbqowEr8eJFHgmJz0MUWzqCkL1
	 FiPSkzwK0k6SRwym12bJ7pzVaHJ5OURjq7X+uhNqNgYFHDRK+qcP2gqxKNMtX4eKvm
	 7HMg14FQs7tuhAUdQBPVZxLOHUmYwnbp7uJh5HglvchCFx+PGU9Kx1MfIfBQ6ZyAeU
	 L6W3cIr7IkQPPHO4gi496zl5I6g7IHYha889QjBw4E5uQUy+n1RuK1IXPQEaOJeS1v
	 fz7ZY0REJoM6sO7hudav6nP6NUKO3Y1gYNWRr36z7+E6L3pl7KmlLr8Ndm5DpYf2iE
	 H/x3hCvUkZ9bA==
Date: Sun, 29 Nov 2026 11:40:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yu-Chun Lin <eleanor.lin@realtek.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, cylee12@realtek.com, 
	afaerber@suse.com, jyanchou@realtek.com, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-realtek-soc@lists.infradead.org, james.tai@realtek.com, 
	cy.huang@realtek.com, stanley_chang@realtek.com
Subject: Re: [PATCH v17 1/9] dt-bindings: clock: Add Realtek RTD1625 Clock &
 Reset Controller
Message-ID: <20261129-hypersonic-copper-panther-bfe1d3@quoll>
References: <20261124023558.4088635-1-eleanor.lin@realtek.com>
 <20261124023558.4088635-2-eleanor.lin@realtek.com>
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
In-Reply-To: <20261124023558.4088635-2-eleanor.lin@realtek.com>

On Tue, Nov 24, 2026 at 10:35:49AM +0800, Yu-Chun Lin wrote:
> Add DT binding schema for Realtek RTD1625 clock and reset controller
> 
> Co-developed-by: Cheng-Yu Lee <cylee12@realtek.com>
> Signed-off-by: Cheng-Yu Lee <cylee12@realtek.com>
> Signed-off-by: Yu-Chun Lin <eleanor.lin@realtek.com>
> ---
> The reset IDs have been accepted:
> https://lore.kernel.org/lkml/1e434e5ab047b503e02e9ed9f3eb0aeb173d5602.camel@pengutronix.de/

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

