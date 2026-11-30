Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042126;
	b=0ecqgBwn1qSi+GbxP8vPCUiZ+JvKApNpjiDexFRMcZfnoOK7MO8FXGhKuAVQfd0o3ThP
	 AH1pSMLwe/5uO4yOY6EEDcBcBTkq+igFPYB8fnBSY7pGhsmfMk8i0iK9bYWboNKBZIaE/
	 51vvKASF6dco9xcJlhRHbxQoFv/N8bYmyrEWC9RECruK7QVdsiVRtNWEzltj4AVg9tHEr
	 tWNd/tB5gdLs1cWIodljTBrWL2kykZwarTSRE2zSDBFIo1NC88vgEDpLm/+fiu3QKJn17
	 U47+Ub0HwP8aSi+eSaQ5dwHfzBFnCDHPgMzoZ+H5TAAPK+a8ck11aJ71ekfKoB+mFIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042126;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=1udAvBta+nfXZukad24dcrkPPSczdNWefvEk68zn1wA=;
	b=5JRKToteEPrfn66ysM8mNJVMMHO37fGQY3ZKHgoy0swE0tfo3oKSqCkkf1BZtgZpNHPo
	 rIClwzxyfAEvShkOlVtOEWSndo7slCQejxtxfZ2xQMEJfQZdUcA7sFR4vWLP88r3POpye
	 Z3kUj/omW0trdavJ8Lx4a+tOAWk5Z/Yyr+FM9Y9yzmO9m0v6IEjkT7uHEOEpSwS6vDybl
	 hBR1KO4lHbz06H4bjZRddZKgZSRXGKYV8Nwm5tr4UQ7XCTyc0vXesW9KE0KjiifCulcVi
	 BadL1JRtP2F+bfx9gXh8FdSjBfn05ibMzfzr9dcN1u9E7tzom/XK7LxOtzrpbUrA3QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bcHDwQ8P;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F54606A31C;
	Mon, 30 Nov 2026 12:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4F54606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bcHDwQ8P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=1u
	dAvBta+nfXZukad24dcrkPPSczdNWefvEk68zn1wA=; b=bcHDwQ8PylcvG+MOBG
	QJ8hNfZwRt0h/JQ+cNtfZplVH+dgvJV4hF43jEJAgdtVISdQy2kqLZG/LwOhbZQf
	iZsU5IJoIuKFEDoKAUFFqm+N082tM+tCV4ElXDkVX2Oi2rCqdaYhH5dW3SbnqGbn
	wGyh0zgzxQKQyMAPbi23idAiY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wDHYzdrbQ1r5rFjLQ--.60542S2;
	Mon, 30 Nov 2026 20:34:52 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	andrea.porta@suse.com,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] clk: rp1: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 20:34:49 +0800
Message-ID: <20261130123449.72565-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wDHYzdrbQ1r5rFjLQ--.60542S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKw4fAF18uF45Xr48AF1rXrb_yoW8Jr17pF
	ZFga4UArn2g3y8tF4jvry7uFyrWanFvFW7tFyxA3sF9r98AFyIkw40qa9rKa4DArs3Gr1a
	qa4DC3Z3JayUC3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRTvViUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gyUXWsNbWwPFAAA3X

clk-rp1.c initializes an MMIO regmap using devm_regmap_init_mmio(),
but COMMON_CLK_RP1 does not select REGMAP_MMIO. The driver can
therefore be enabled without the required register-transport
implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 6486341721a2 ("clk: rp1: Add support for clocks provided by RP1")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/clk/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
index 37a8e35..b005b95 100644
--- a/drivers/clk/Kconfig
+++ b/drivers/clk/Kconfig
@@ -91,6 +91,7 @@ config COMMON_CLK_RP1
 	tristate "Raspberry Pi RP1-based clock support"
 	depends on MISC_RP1 || COMPILE_TEST
 	default MISC_RP1
+	select REGMAP_MMIO
 	help
 	  Enable common clock framework support for Raspberry Pi RP1.
 	  This multi-function device has 3 main PLLs and several clock

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

