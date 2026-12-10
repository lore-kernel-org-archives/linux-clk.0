Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908148;
	b=MdAYSgBjNsus73BEk57B5XEfAEtR75B7z1VgFpsuwWO1sacdegx0syzD9diKlZiMn+kF
	 ebfQ0RXNLKwQIOcQRr3w3mNoPGhzE4U/iMaQ0yI5226C774hKtZogxgaWfwTHXDwTpsGN
	 Orft7WaKKjj6icmaMfq0Tc9qz7OVKNsy12L/oSNravAPaOy8yf05BEyrLQNYB9u0hV/m/
	 z/+GRtqc2tRaMB2kiJyQ35D3j7IwYg749V9hGzQo3iVbLMBgKXcfGCI2HbgfIFZ8QZiaT
	 6GMHofC8c+2LwOlOZa+EtW0qhjGukFa6NGGspHJuGwKoR+uKXH6W4PmLF2R/t8m/zdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908148;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Qm//gGINMqb/Gg5DoEd4VEv3Ef10VbLT6R6dHTHTP7M=;
	b=jaaC9GhJP+G2dkuatekASleiHgqoY7Ji9MrSF39SqAkdKbnXyPPB0qgfKKfDZ/dvWK+W
	 NTIv6aSJMSc78P2AxzSPYnz32QzxntrpenoLnYZ+R58kXibH4R7/jfwO8+AedUlj8Vp9V
	 1dctm/KYV4HskUh6X8VVlChuuK4sA5K8uOqyeQUCn6OdiyA8VRV/3PcUfduEcObNJsYSR
	 wW2PvSqMag3qf/pNoDuWBFcPQNNQO505h59GmrPYfAs9w6HTqxpYZ0yaBTHsuiDVG93co
	 0lF7WM9iLfkGvMMD143R+fCoeNwD/5c02isZP3trwJ8+Mr2Y1FIwIz/FQfc9NbkcmqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="CbGdT/za";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF2C606A31A
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 13:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=CbGdT/za
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 707725941;
	Thu, 10 Dec 2026 21:09:02 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	florian.fainelli@broadcom.com,
	rjui@broadcom.com,
	sbranden@broadcom.com,
	mturquette@baylibre.com,
	eric@anholt.net,
	swarren@wwwdotorg.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	linux-clk@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	masneyb@kernel.org
Subject: [PATCH v2 0/2] clk: bcm2835: Prevent manual unbind of the clock drivers
Date: Thu, 10 Dec 2026 21:08:59 +0800
Message-ID: <20261210130901.211298-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa260124ffa03a1kunmfeb2d5729480e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZH04YVkpNTRpDTU0ZSxkdGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=CbGdT/zaW9BA5LEtpnIzifaM2NDa5EVM72Kx7id7+w7su9Fw7p5Rl8qZyxYhfhA79nYe1XubJE4UFkBQdzVjJgvVhIKvSv3LSQwNeV2sycyJQ9EMAqd+nudWZy7cBL99jPgK7k+B9pGkop7oOPDlniJqeET3IK3nt6mGAC2z608=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=Qm//gGINMqb/Gg5DoEd4VEv3Ef10VbLT6R6dHTHTP7M=;
	h=date:mime-version:subject:message-id:from;

Both built-in BCM2835 clock drivers leave clocks registered on unbind.
Disable manual unbind for both so the clocks retain their register
mappings and provider data.

Changes in v2:
  - Suppress manual unbind in both drivers as suggested by Brian.
    Managing the OF providers alone would still leave gates registered.
  - Link to v1: https://lore.kernel.org/linux-clk/20261128-f81b700d6c-u05-0@mail.sdu.edu.cn/

Guangshuo Li (2):
  clk: bcm2835: aux: Disable manual unbind
  clk: bcm2835: Disable manual unbind of the CPRMAN driver

 drivers/clk/bcm/clk-bcm2835-aux.c | 1 +
 drivers/clk/bcm/clk-bcm2835.c     | 1 +
 2 files changed, 2 insertions(+)


base-commit: 32583cd2cd3f53ce140e72e1ec33ac2d355ee83c
