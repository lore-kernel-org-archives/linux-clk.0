Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010065;
	b=Cf7XvHF9/EI2v5pMwv6Uaip2Ak/QANqRInXbkyQMVxGASTKmAjW4U2aHkN2Z8Qzdb2F7
	 AIt2IWcWsXJmBEwQ4QNfc4dx07iloaQ2BGoOuXRGLGd5TgRu+nKxHWG10uOk/nTJi/weC
	 CXEQp/H7g3qxVYGj+e/vVT17L1vVJwwY1tTd3q1yJQxKtVrh+qwygHTm8Cv8Q5bE9NfgI
	 yueiLb0bMSE32WLBCUkYjyGu2Gvx6TXu1qZhhVy+IU4fp6oZBFT2Fs9gHsrVDQtVtV1nA
	 whlSe2pWG1WXdXdWkkIIK/icbVCL0jnfDgr57yxmhORVDvAOnL9dkDZGAF35vuz+2xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010065;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2fObs21JqtukHx18Fmnz976fptTLQmZeNsrY9gi2Yb8=;
	b=WyveI1xdwowggtH4u+5A6LTsXdOwHto8ckjJ+5Y32vkIoL2TgjqclT2Sn8j6wlIC7TUL
	 lhmWHn4/Zh7LR8IIvgF0aU0SrHHLIOPxUJE+ErsVq3fkv35q6D/PQ9DBikiozmnjwp6XE
	 G3DHGN6HKA4bDp4xIV3aaBrzbeVa5U8/awPJxIKiz5ywcKk2xZrsRBVYNJ4ezYSbseWfS
	 jjBHQjhKZOiKqZdfVqXg/gc1GunZARMAU6KaYbRdQ0uEa3gJzga2lVm4HoZNyScQeq/Ep
	 oSWwwFxmEqgh6YV4pgH2WD0DKyFODp0SLyeWQge62MowYIrfqCfDJd7mzZQcB1/R90w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fSM6wBhF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF309606A336;
	Fri, 11 Dec 2026 17:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fSM6wBhF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 449BC1F01565;
	Fri, 11 Dec 2026 17:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010065;
	bh=2fObs21JqtukHx18Fmnz976fptTLQmZeNsrY9gi2Yb8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=fSM6wBhFDQ773kCy5EF927DuEUCC7bsJU1QsLJZI6omH9s1E61mYRcAeLDEaQ4aX4
	 zV4aJUMVGKCFBIxDIOB4dqiuI9EUOkLf4tysPUxBGEIHbjA/BWCjyHLtDqQLddoG4r
	 2f5p/l5iS9tK54h/QvsjebLYbHENYuj7CMpf2htKxvJ4iiAJx24co7fSpO6Xeu0R27
	 II3uFLQcqqYIDc6pzD+BVncR2RX/Qb9DnIOwr7KLXlI2TxUqy0oxwseO+TD5/bCI2i
	 hTtGsbDh5U/GwckU+JKcwgS6AClt6Fq3btHcoNgkKvTvc8TQy8I0KlfhXQvbWpl/b+
	 0XoB3XX4eFIhQ==
From: Brian Masney <masneyb@kernel.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, John Crispin <john@phrozen.org>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Christian Marangi <ansuelsmth@gmail.com>, 
 Vitaliy Sochnev <sochnev.v.74@gmail.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, lei.dong@airoha.com, Linqi.zhang@airoha.com, 
 Rajeev.kumar@airoha.com, upstream@airoha.com, Weifeng.xu@airoha.com, 
 zhengping.zhang@airoha.com, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261211074444.1685895-1-john@phrozen.org>
References: <20261211074444.1685895-1-john@phrozen.org>
Subject: Re: [PATCH v3 0/6] clk: en7523: add support for Airoha AN7589
Message-Id: <179701003017.65042.1978040369076910049.b4-ty@b4>
Date: Fri, 11 Dec 2026 12:27:10 -0500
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
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=1441; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=+nPEQc+Ri7/tr4HzogZfvMxUn9QZSDgCW9Lkum1zgd0=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJljLrXRX6ccK3s2JnHzw+fignca6Lya191Rh/jfsW1x
 dfun06P6ShlYRDjYpAVU2RZkmtUEJG6yvbeHU0WmDmsTCBDGLg4BWAi038wMny/X+E96ZXOxUmb
 vrP1MSfui1+qeXixUCfX4dBMdqYFq78zMsz8OOn+t1D95RPeSzyMuLja2upEtXip2W5f2UCpq2z
 iTPwA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087


On Fri, 11 Dec 2026 08:44:38 +0100, John Crispin wrote:
> clk: en7523: add support for Airoha AN7589
> 
> This adds the clocks and resets of the Airoha AN7589 to the en7523
> driver. The SCU is close to the EN7581 one, with wider mux fields,
> different base rates, a few new clocks and a third reset bank.
> 
> Patches 1 and 2 are the bindings. Patch 3 moves the clock registration
> of the AN7583 into a helper and patch 4 is the AN7589 driver side,
> which uses it. Patches 5 and 6 are for the MDIO controllers, which sit
> inside the SCU register space as children of the clock controller: 5
> allows the child nodes and 6 creates the devices. The AN7583 needs the
> same.
> 
> [...]

Applied, thanks!

[1/6] dt-bindings: arm: airoha: add AN7589 chip SCU
      https://git.kernel.org/clk/linux/c/865292ed0b2e
[2/6] dt-bindings: clock: airoha: add AN7589
      https://git.kernel.org/clk/linux/c/81ecee41ba3d
[3/6] clk: en7523: factor out the AN7583 clock registration
      https://git.kernel.org/clk/linux/c/27bb6b05140c
[4/6] clk: en7523: add support for Airoha AN7589
      https://git.kernel.org/clk/linux/c/10c33ffe29cf
[5/6] dt-bindings: clock: airoha: allow MDIO controllers under the SCU
      https://git.kernel.org/clk/linux/c/250abca0ae98
[6/6] clk: en7523: populate SCU child devices
      https://git.kernel.org/clk/linux/c/caff890fe7bb

Best regards,
-- 
Brian Masney <masneyb@kernel.org>

