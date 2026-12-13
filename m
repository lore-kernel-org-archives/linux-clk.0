Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797195763;
	b=JuRYSMYLyqRcUp/u4HsY4rQVEBsaJkomrBiPNiyl9JBDZLmri4IRgXns2NV1OLhbtnu7
	 hKboeaQprVZUiqDgzQ4W/8NvI1/RH04+fj8QEaecfZZBJfxNoS6WLijhu9KriKNYG+Vma
	 9ghKcFNeRiX8Nz/nGG0L8psftOERQI32mR770jMeS0kKe+v5DpWYKpLhoEzUOntQc10Vi
	 GuxRsXA0m0h3omQ0QR+lYPBUHQXXpNetS5PD8mrIRAi3+JfJUSAgeIoprvBfVBqMYSsRP
	 Rz7x6N2UbP5u8nNpmWNKOcRH60sK4c8RUZq/UoiJycbLSV/Hg0TpwkupjSLBMlSNjCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797195763;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=zXmLWH+q95toggwDG5P63x7o++Z+/D7D8flQ1vwBfD4=;
	b=LtxuH2q79uF5Grs7eHdQijtp/9oBSk5+fDIfdfVL1JNpPYuzgbv//XjzWBncMd6SfCNL
	 N7h9gDwp3YR5xbGGf0Ihcq2eu+Ckk6J74EJdQ3H1CBqIrVw8D7UoYOnZ4x9mf+KXVkhlO
	 7VadWlrbJNJ04a11RBnleNXYW7KAGfSziltBDf+J2tgLQNcappDlBJWw0xqzDNlk+k7t+
	 q5LZ/pRzlYUBbmrUPAQbIVfaCzpwViz0jNqZ/v0smq3b+gn2cJswOV8nDmhxoA6+/dREu
	 Txx0njC+3QcZrL+iye9+Vt8tm1gz1bo5XvWQBUMIJxmADyIjnPtuLquVBCNBFo5RB7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Flbl90EH;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F80B606A693;
	Sun, 13 Dec 2026 21:02:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F80B606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Flbl90EH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=zX
	mLWH+q95toggwDG5P63x7o++Z+/D7D8flQ1vwBfD4=; b=Flbl90EHj5sASB9P4O
	8l5P131lWgmjAd56wsRBxb4/4IBqh4gmTY4LxDSUv3NTHrMO06aDkaohd9M3D7DL
	+FWNM7EWZ2d7QCvY19/1hbIiASkdLm8fDgWTjbO07ljzChh+2Me7cWVOdfke+p5G
	IXbWsioqAOxghU48w8937btD4=
Received: from localhost (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgBXspXeBx9r0X6yLg--.41208S2;
	Mon, 14 Dec 2026 05:02:23 +0800 (CST)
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
Date: Mon, 14 Dec 2026 05:02:21 +0800
Message-ID: <20261213210221.26570-1-zy349931@163.com>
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
X-CM-TRANSID:PygvCgBXspXeBx9r0X6yLg--.41208S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfUY2NuDUUUU
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6h+boGsfB9+ZzAAA33

Hi,

This patch is withdrawn.  The DSI driver now prepares the PHY PLL clocks
around the mux update and the rate changes itself, so the byte and pixel
RCGs no longer need CLK_OPS_PARENT_ENABLE.  That also removes the
probe-time and clk_disable_unused() problems pointed out here.

Yong

