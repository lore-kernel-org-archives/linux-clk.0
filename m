Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908153;
	b=KFTVG1jnmuTpLA5tq+bAW+9QasH0wL0osEag/mUm1eL2StcLh70jqdYvx4jV5YGeggZM
	 Kz7y11DKkADKA/S/svrckNFAEtzvobTg6h5YE9ge56hIoowK2qUxnEzRCyOhf7A9AmNBe
	 TBO9vfAFqWbQFDY5EEhi0iMdmAFQAqeRh68zXKR8dHen5bJeKTvTWMd4AgpdbnVJ6jQXV
	 OT/5AfSqjDHyiPAPdRFaWG/Kiky5gsShSzOh2RMuavyK205JsPGvOYLmqyg7gf+OxnOmH
	 Iyk4Xv8vNi1keYleBqjxRmGGHzE8nCB+pq0u2Dz9VTUce1FakY0lzAdMrlqyrvIMvHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908153;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=wUZWsKN2OVI72bANE5Vf9bMn5dUMvFonKuoePQazXzs=;
	b=cn5Kg2+ZdnrqPeFyQjpbZZOYhTNLymP5Crjh1fNidTn9WcekQcfjuahsUpIpo73R3ODI
	 UVOE3BmslhiM71l6IuBFHmTeVL+xJN6paMdI8hOmy0FeUA+lVyWiReGuGka4a3vFwAVuf
	 XBQPxjW5WHV9NCgPY2zegralZFPUxbztvNJuCusRGRbya1iulpLSwopPkiye5t96KdVvO
	 /xeCE7aKp4QnSGnMR1dLJ6G3MKo6hipL1iFxPS1MSqFBwRSjJD+wLc4Uqj2zFDNG5WaTJ
	 2fDvyV4ivk45+NB93Vox28HcGJAamVVOb23rcrTYa7S2oUG2SKTe6CSMKgqGj3DlX+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=UoH9sOvS;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED5F606A334
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 13:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ED5F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=UoH9sOvS
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 707726461;
	Thu, 10 Dec 2026 21:09:06 +0800 (GMT+08:00)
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
Subject: [PATCH v2 2/2] clk: bcm2835: Disable manual unbind of the CPRMAN driver
Date: Thu, 10 Dec 2026 21:09:01 +0800
Message-ID: <20261210130901.211298-3-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210130901.211298-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210130901.211298-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa260125f2e03a1kunmfeb2d5729482b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSUNNVhhPGRhNHklPH0kZGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=UoH9sOvS9hEeID4a07UOc5XWYl/F0WWOSlqvyguAo5Eepam/kTinucofjeEwYwduSGLdl++xQTuBHwvEYitkC8+5qSkRajdLhexHcs1bc70+mKY+8lBOvUYwHojt7m4lyo3awBKERhV70++UB301bRXFQWbakVTDaRYG+fYJoQ0=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=wUZWsKN2OVI72bANE5Vf9bMn5dUMvFonKuoePQazXzs=;
	h=date:mime-version:subject:message-id:from;

The CPRMAN driver leaves the OF clock provider and gate clocks
registered on unbind. The provider then refers to freed onecell data
and the gates lose their register mapping.

Keep this built-in driver bound by suppressing the sysfs bind and
unbind attributes.

Fixes: 41691b8862e2 ("clk: bcm2835: Add support for programming the audio domain clocks")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/clk/bcm/clk-bcm2835.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/bcm/clk-bcm2835.c b/drivers/clk/bcm/clk-bcm2835.c
index ec30ca626cd4..76b0b59d5a4a 100644
--- a/drivers/clk/bcm/clk-bcm2835.c
+++ b/drivers/clk/bcm/clk-bcm2835.c
@@ -2361,6 +2361,7 @@ static struct platform_driver bcm2835_clk_driver = {
 	.driver = {
 		.name = "bcm2835-clk",
 		.of_match_table = bcm2835_clk_of_match,
+		.suppress_bind_attrs = true,
 	},
 	.probe          = bcm2835_clk_probe,
 };
