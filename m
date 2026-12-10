Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908150;
	b=TS3RWbQFhw6RtWzw2seP/fBHw8gmM0SLd55L7cLw8qSuPejKAo5Vm0enG+JIV43Ywk2x
	 ekS35TT/arxeSl3vcHQzN9gN8iggXmFrBLGm5MDYJKvow8GmKrxgy6wh+UeWiA0AOLN9d
	 zMZhDklclXmQSxONeu/bJcrQRIL8WDYyvJNcNgNo8ai1vUIYeqWPZMt4tWjYuBD3z2sVT
	 D5KW2s+ug63HHPFqnNSfT29ZDTH77INpdLyz6HIQWXe0Z7HfZSLFuQMEZbOSunkrN+pc0
	 D5cBHkJWv37e0xEdh4M7zGxrqhUPcusHhvuvDPuZzOERS9ftSiPU3vmHh1kbw9vVxnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908150;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=rOeC+d9AHx8yTviIgillKwMxcBlQh4SZVCw6cMonf2g=;
	b=T/yVZy8We209E6zQZKvw4EYJZntE8er54i6fqNuPA8Jt7W3Au2AZI+sC52s842Kj4J3p
	 nBKMzb6H60dvhgFMDFItRUZR1hByzurFSEXzKPUI7fGEj+CQBDPSuneMEZGouUv1f3Wov
	 GByFg5T03TvgkI8mryUZqxbc5DNZUqhXXrD2t/oSYMmKKAJDkJqTPwHh13rlghvcaYVj3
	 HdH8HNR8poW/vvUJdRDE1hhUl5V7/Ww5nicUN6QE3psEkS5ENmP051w19PbJTi2lJ9wHf
	 3uCEgahT7EBS+5OmzJW7LihUkbJhsxecvY6fIK3DBv21w9oBqtdtHFV8Q5/YVvPxazQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="HiZuC9/Z";
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC510606A327
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 13:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC510606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=HiZuC9/Z
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 707726ce8;
	Thu, 10 Dec 2026 21:09:04 +0800 (GMT+08:00)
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
Subject: [PATCH v2 1/2] clk: bcm2835: aux: Disable manual unbind
Date: Thu, 10 Dec 2026 21:09:00 +0800
Message-ID: <20261210130901.211298-2-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa26012586803a1kunmfeb2d57294816
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDT0kaVkxLT05DSkNJTUJCTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=HiZuC9/Zy4zRrvg6HWBZvpxfOxOFhM95gjDZoDowgtoyfVilR/aexhwL40goKG+B4+fdXuGZW4pMNXd6AvdnQ+nLwTymmlInqt9xjkkpLF/agRQGeWe/3uFwdYvYt0XaLsaa7mKH1W8Ht2I+uBESgkps5tdvNX8JB9NtPwQ5JGE=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=rOeC+d9AHx8yTviIgillKwMxcBlQh4SZVCw6cMonf2g=;
	h=date:mime-version:subject:message-id:from;

Unbinding the auxiliary clock driver releases the register mapping and
onecell data while the gates and OF clock provider remain registered.

Suppress the bind and unbind attributes for this built-in driver.

Fixes: 5e63dcc74b30 ("clk: bcm2835: Add a driver for the auxiliary peripheral clock gates.")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/clk/bcm/clk-bcm2835-aux.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/bcm/clk-bcm2835-aux.c b/drivers/clk/bcm/clk-bcm2835-aux.c
index 351a63e5cdfc..81193fccd821 100644
--- a/drivers/clk/bcm/clk-bcm2835-aux.c
+++ b/drivers/clk/bcm/clk-bcm2835-aux.c
@@ -59,6 +59,7 @@ static struct platform_driver bcm2835_aux_clk_driver = {
 	.driver = {
 		.name = "bcm2835-aux-clk",
 		.of_match_table = bcm2835_aux_clk_of_match,
+		.suppress_bind_attrs = true,
 	},
 	.probe          = bcm2835_aux_clk_probe,
 };
