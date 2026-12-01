Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133738;
	b=NcLOrHPVx0gJ71eif1IsKMy6dRcKxVqiSTKoAhhTIeA0Jd5luYsWWt35PXodrsOqJX2B
	 n0ForBzqmpMBgDz3t6HBuQRwyKFAbpXtQGzifiTxOVDISaPL/jlKH6HCSGxKF/7CgZSYa
	 0bG2WwxBThOqPHjN9n2KqekZ0Jlpn0z8kSuwAsXyX+RujJE0wWnasAfBccSaK0yCWb5wk
	 PunK3ONu2wQOcXczDxbwD+2jP6G8mdYhcba7Xp2kWOLleVCdbKwOnFAnZHLG4T5lX3qKU
	 vu1Yd+uBj2lj5F8CjOBE7Q+GY3jmirm3Cn0Cu8JwV7mc7vB6ipXxk9xsdupplMxdn+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133738;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=uheP7JTkRXPH5ln5+m+55Xwd9D+CKmIXBgfrJ5ZU7gc=;
	b=oVwsnM8xFCJWB7aSToAesIL+aTJsp8cpiIYfFaj3UDvJiZ0kBZHGU+5v48dFvp3IJBk6
	 mEdlmjbWJua7forF48V5e+Ms7OjklZvTh60RfaTbkpgEQZ5ehwTQgv4w/dXx4M6zFA92E
	 Anpt77cmZkaP+L0In9jXb5SLEabmds/Bne2b1o/GW9kITHg7w3a4y2pXPyAJjfMaB3HFU
	 ZCoyo78s62AXCkjqAAwQ8GISSKGuF2UD0Rhevv02S8+omMV8/cUMfSz79kEDndxPt5OU+
	 NbS5nP1oE9r5uMsELUIauXXIZyFwsX63YhTNmoZL3Zta2B29bjAY55yr8o6MbwXJ/hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=asprLWpM;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA90606A31A;
	Tue,  1 Dec 2026 14:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEA90606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=asprLWpM
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56b0815f3;
	Tue, 1 Dec 2026 22:02:10 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: geert+renesas@glider.be,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: p.zabel@pengutronix.de,
	niklas.soderlund+renesas@ragnatech.se,
	linux-renesas-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	biju.das.jz@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com
Subject: [PATCH 0/3] clk: renesas: Unregister power-domain providers on probe failure
Date: Tue,  1 Dec 2026 22:02:06 +0800
Message-Id: <20261201140209.3318099-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa231e9b94603a2kunmb1509dbc487bef
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGh0aVhoeSBkaGhoeGRlPTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=asprLWpM6MCHo7aL7dijcp8XLA5zFCZrng5yPDiwEwRY8jjVp58u/sc9Vw4fJZARx8erl2ImTPet1x7bxA0wmZ3K/2rsFW1uZrCQHvArJ93Dr9skp34BUksmZy06QPoftVJ1hUHJRo/wPNcuF4BtbqwPAhj+ixgvExVwnq69PZY=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=uheP7JTkRXPH5ln5+m+55Xwd9D+CKmIXBgfrJ5ZU7gc=;
	h=date:mime-version:subject:message-id:from;

These drivers remove their managed power domains after a later probe
failure but leave the OF providers registered. Withdraw each provider
before the domain and its storage are released.

Tian Xuechen (3):
  clk: renesas: cpg-mssr: Fix potential stale power-domain provider
  clk: renesas: rzg2l: Fix potential stale power-domain provider
  clk: renesas: rzv2h: Fix potential stale power-domain provider

 drivers/clk/renesas/renesas-cpg-mssr.c | 11 ++++++++++-
 drivers/clk/renesas/rzg2l-cpg.c        | 11 ++++++++++-
 drivers/clk/renesas/rzv2h-cpg.c        | 11 ++++++++++-
 3 files changed, 30 insertions(+), 3 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
