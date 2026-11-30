Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045247;
	b=Z9JxKbfzOau7O5fLS/oZNY40Jw9+WG7heY+xBKj8r3w7CLqno2A6wBhMSooqiJOqe2+c
	 QYsj4o1KKEHOhgtrxitafKSrFKEYTsmgZd6YefUlzRdhmC0OqRuyRCLdZ2fGhyYWjQXsF
	 soxayY4wSIoIRQmoBGOaMvkMOD6uviUxjbXCiOxEWTpmwF5iFW0GEo2DoMNQlXWoRepjP
	 LT+5v4fKHfyW2Vrc99iMKf6/+dlzaF+H0zVJHNSh4w2fCgr+r4T3SHq0XyZpXzCMYOf0b
	 C6nOLJZS1wxir0smr0qThuS10SyhtDaeIGRvPgVrRfysqLzRLKvwrNZqHPctw1q1jNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045247;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=VZBJ22aRkzNrzQN6Z0LogRA/f88wP6LwLIR5KXtVJ4I=;
	b=FpmJnhbU2hsllvRr+SfJjU8j+wtJ3eU0pBHkYA1RvoS7ZUHuZpSGgJ87rwMQS6ETzcvy
	 4VWezSMMUEeUIN+eSW+xXVQDd0sbH9/1eIN8bv7EgSgkVCTGxmri9qGKD5HaUhY5zgZ5u
	 gLuY2g6PmQJboAEN5YNzu4slfsxB0r3nzMfKqs9TiYeXAPNtbaYkEg82AafaJ/JgQeDka
	 WsdO8xkKLY7Hf9H1udWDHdFHpKxtbcibCUuzgpJ6BcDf8383eIJtfVhHhIc+H8AmnVZ/h
	 Y12AEXyaaOJRdD9zrrlgJXqQNq1IDWx8LqAoq111AJJD2iXDFs//uyR7Z2n/9FciJTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NKbQzaGn;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59757606A320;
	Mon, 30 Nov 2026 13:27:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59757606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NKbQzaGn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=VZ
	BJ22aRkzNrzQN6Z0LogRA/f88wP6LwLIR5KXtVJ4I=; b=NKbQzaGn1bwiFvVBA0
	G8vZ7T+8ChWP6i1nPwNYQwJNfaGmMx+1LRtslawFx9Jb1GB0t1GOwBEObKobhyV9
	tf/KDLqLEF+6p1jjf05cLzgxUBKlTcaQJGhHFYyu+RFkhh1wNmCH7Vx0Y3XnavOB
	w4EKx8acLB6xNAnLfHMtQlIcU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3X9SQeQ1rm5RpLA--.61143S2;
	Mon, 30 Nov 2026 21:26:41 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] clk: sunxi-ng: r40: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:26:38 +0800
Message-ID: <20261130132638.83998-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wD3X9SQeQ1rm5RpLA--.61143S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKryxWr15GF4UJFyfKFyxAFb_yoW8Jr4kpr
	ZrG3W8AFn7WFWYy3W2yFyfCFWrW3ZIqFWUCr9Iqws093Z8ZFyS9wsYga9Fg3s8Ars7Jr45
	t34q9ayfJF4DAa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JU5HUhUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RGgaWsNeZFG6QAA3U

ccu-sun8i-r40.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but SUN8I_R40_CCU does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 17de4c857b1f ("clk: sunxi-ng: r40: export a regmap to access the GMAC register")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/clk/sunxi-ng/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/sunxi-ng/Kconfig b/drivers/clk/sunxi-ng/Kconfig
index 6af2d02..82e7322 100644
--- a/drivers/clk/sunxi-ng/Kconfig
+++ b/drivers/clk/sunxi-ng/Kconfig
@@ -122,6 +122,7 @@ config SUN8I_R40_CCU
 	tristate "Support for the Allwinner R40 CCU"
 	default ARCH_SUNXI
 	depends on MACH_SUN8I || COMPILE_TEST
+	select REGMAP_MMIO
 
 config SUN9I_A80_CCU
 	tristate "Support for the Allwinner A80 CCU"

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

