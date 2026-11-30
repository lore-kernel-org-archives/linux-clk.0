Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045349;
	b=E6ilRR/DrYEWYfZRf8lAq7r5u8Lbuzas5NSw/GXAbfisP0A7G4/LdAtA5Y1epBakWObv
	 jHMggPoxkAgWCVvkkZ7lQK6EfS0F5e72HvZBjv03946gAdnaw4hNF+b6H5oxAS6PTgT6V
	 7gc9ioIn/0iVC067dgwfEzuQbqJxg8ykcSwIX4vutN5vMvZYW1DVYvjlMrBu/F4rRiSra
	 vU3DtTlG/TyJRAUr5AUwHtMf1hMy22GwHKWn1uahltnHiIJHRi/nGrFVoQ+g8a0Vsn+yb
	 A6xJ39Dnb4HesYJbvBmu31x2rwsDwGJ6mEw0TUqnzNKg2h9juFEWmOwhIPCNxL+yhnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045349;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=8+bLbk25x9n9Uu6iUqdvcN1ytNOHrEJw35ZeXKgvqjU=;
	b=avvvArVmIOoNGJeHJkYuWIjA9FIgi0i0Ly39TaxSyOu8p3TvD20dxamoDPye2pAyjjrO
	 ID0lwCzC2HVwUcQcFZtwpsUxLO3N2BWtpMqGLWYA2FavcnQZmZdvrhIT0RmtsiMPCpKcC
	 b6K+6Cj7A9jAMF+YvuS3b+JudaDhRs5oDCUBAbKImgO3RJFSH1/GtFm4GkfYqDuWt5hxA
	 XMPQTlMUF8dCt35GtRNElrCCxyUNMSCoeHHBvcOCEb7qQXalCrfojCQdh6yeRjalSxj0G
	 4ri54ujcgXYjhkV0iwCDtYTBKEoW8ugyLmHTpUD6Uba1KOSKBTCoL87jJ4Wl8XpTqPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NbhJhb+J;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2F2606A320;
	Mon, 30 Nov 2026 13:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA2F2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NbhJhb+J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=8+
	bLbk25x9n9Uu6iUqdvcN1ytNOHrEJw35ZeXKgvqjU=; b=NbhJhb+J8ozx/5WMu+
	zAys7zHKeLBfV3mnln+9RRQGhiIJIeb0ZSPWckaoZQ9eVbtnTszL2V5i/FQIhcDQ
	oinyYitYEQXca1Ity/92R76AXNeG869Unk197hlJNpJ8ZNV8TWEawWNT1ysV9CzA
	MfOXnf28Km58ty3p8wmzDKkqE=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgAXIAcLeg1r4d8nIg--.36907S2;
	Mon, 30 Nov 2026 21:28:43 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: ssantosh@kernel.org
Cc: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-kernel@vger.kernel.org,
	linux-clk@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] clk: keystone: syscon-clk: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:28:41 +0800
Message-ID: <20261130132841.84436-1-hppiscas@163.com>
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
X-CM-TRANSID:PSgvCgAXIAcLeg1r4d8nIg--.36907S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CryrXw4kuF15Wr45Ww13CFg_yoW8JFyrpr
	WkKa45Arn2gFW5KFyjyFWUuFW5Wa4qgFW7Ary8A3929F98AFy3Cw48tayjgFyDJrn5Gr43
	Xw18Ca1kJF4DAFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRmZX5UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7Qu+h2sNegtaZwAA31

syscon-clk.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but TI_SYSCON_CLK does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: a250cd4c1901 ("clk: keystone: syscon-clk: Do not use syscon helper to build regmap")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/clk/keystone/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/keystone/Kconfig b/drivers/clk/keystone/Kconfig
index e64d672..89a39ac 100644
--- a/drivers/clk/keystone/Kconfig
+++ b/drivers/clk/keystone/Kconfig
@@ -31,6 +31,7 @@ config TI_SYSCON_CLK
 	tristate "Syscon based clock driver for K2/K3 SoCs"
 	depends on ARCH_KEYSTONE || ARCH_K3 || COMPILE_TEST
 	default ARCH_KEYSTONE || ARCH_K3
+	select REGMAP_MMIO
 	help
 	  This adds clock driver support for syscon based gate
 	  clocks on TI's K2 and K3 SoCs.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

