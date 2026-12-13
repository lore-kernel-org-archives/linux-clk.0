Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194101;
	b=FWL2Uak4pxFBlWPBRHcurGNcjCaJlYP7T0hiYcuCbSbhVvcCf4MBa9xTA3bDJygiftjr
	 c2saYzv4Cw8M9pWJaLuNY3u5VooWT9BQsI8209dnFv5kURvzifel6frRdygZKvzrkWEN6
	 FRW2HCNw82OUFTBYsxRJlYZE/oZddobmKwRtlF0zFuUxLWUcEbcDVAaMWzhbodP0ivU37
	 p2Zpqe+HKwB/J97hZamBWzeuuuNF3DBZnetZ8knfKm6ysIVk9bV2cZBl8L8Bz3DhqKMSm
	 mgZc7d3kBf3/3k0xG2Fk2r6uIXHKyF8dFwQSbukc4REEHs29sKvjF3s4sE4GMTO7Vfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194101;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=zXmLWH+q95toggwDG5P63x7o++Z+/D7D8flQ1vwBfD4=;
	b=x43m3LO+KRkXNkmoDeKakHmW6RqCXU9znpDfT++MTyMf+k1DfHmC8mrjMFVqrwsv3dDd
	 MVxZsdJyRf/yScJsY5eXLD5LGthRoTryi21qTRJQtrTE8jdipxJMBNfK+UmQiATbim6Ug
	 ptVc2XyypltMqZyCWboTA8QXIlFhuQuVFtmnXsMBkXWs3TXjb81msgKGHobGjwrzMNhWL
	 5vQv3iYuBKy7EpImaqal5SYbhp80K/9+/yxrNHslqnHdJ70f6UOmpnJMl3o8N2Su/bk9Q
	 yK3yJiMe8G4r4JgELZOPQsQDl4tiKpBt9W4ccNAtrmxaSrkC1bLhyK2vLpSTFB+PwKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=P8uVWKs8;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E91A606A338;
	Sun, 13 Dec 2026 20:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E91A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=P8uVWKs8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=zX
	mLWH+q95toggwDG5P63x7o++Z+/D7D8flQ1vwBfD4=; b=P8uVWKs8uHkrOMG97q
	dRW2LEAT53Ufb/BNugxkpo7erJ7YwkJYxMHaziJJFpZb4fE+lJMihelpwHyT/rgP
	R4f9CQRFxWr3xekOL38BVpESxQ1YR7SppQJVgaajuU8zV9eLvt/txGScdaCYAFfW
	cDVgaAhm6Fr9rLYoN/ohNXus8=
Received: from localhost (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgAnfkFfAR9rwYcaLw--.49081S2;
	Mon, 14 Dec 2026 04:34:40 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org,
	sboyd@kernel.org
Cc: abelvesa@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: Re: [PATCH v2] clk: qcom: dispcc-sm8550: enable byte/pixel RCG parents
Date: Mon, 14 Dec 2026 04:34:38 +0800
Message-ID: <20261213203438.27395-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-267192@kernel.org>
References: <sashiko-outbox-267192@kernel.org>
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
X-CM-TRANSID:PigvCgAnfkFfAR9rwYcaLw--.49081S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfUYvtAUUUUU
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6gD6AGsfAWDtXwAA33

Hi,

This patch is withdrawn.  The DSI driver now prepares the PHY PLL clocks
around the mux update and the rate changes itself, so the byte and pixel
RCGs no longer need CLK_OPS_PARENT_ENABLE.  That also removes the
probe-time and clk_disable_unused() problems pointed out here.

Yong

