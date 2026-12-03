Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269366;
	b=nSWzBU6CVHlj6gPKw9PHKT9KU8lNeWxy09tNyo6uJTisKMQB7TVL6ADRoNIVKvC/lDM/
	 fozOLv905qZ7SCSlgvz5PESBQzlkyvq/+RjrokN207+77ty9zonAtrPTyZc5EEbCCvwwR
	 WqOJuN28FFZgyh0+qKwwj1MXctM1tbH0zbzUrHRL8AdHqXVcQhvXLRWX4U2YUfICbGgsy
	 RN7yRacVCi+ysig+vmFrF/5SyipI6lDbs4kkwITxBjSlX6Zawt4yxT8AG3d/Up134Ya3b
	 OtwAbQyB7w1I1oPwaBtEJQ934qvpYQkqATet9EZbvRkVuBJ2KdvV6CFyFkPZRTF5Fqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269366;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=OTkNosmphpQdzp+hIQh1vfpLVUonZZ7j7ROWmWCFEkQ=;
	b=EkACZR+yKtyYk5IUzWrW3q4STb13ZRW8Wvg46A1DcCROwCZYbEbmS6Rln9ULEcE8Qp8U
	 6raVRCgPANXnaY7VGUtiZbbP/wEjSNNJ6DweUo0s50hvV8LU2O/U74QjAnyT5gKKd5cmh
	 h9vmon2YYzqkg3ssCyLnok7byWC9tDAzwFUdWvQVEX/VXgf+ggWyo2y94f2hMtMIuHjZW
	 YaO09q84WZUxv4S+Vp7Tx732iwmzVkkto1oJGNS0nMb3CA1sRjB/zhwh0bbdFpd6GZ7kc
	 E4U7FyKl2fxtKjOrE1veoJeGVUcyAq1ReC4ECQCvU//ar2+L2MAM7/0b6ZfxbAwHo8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="EoUa/Lbj";
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD08F606A322;
	Thu,  3 Dec 2026 03:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD08F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EoUa/Lbj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=OTkNosmphpQdzp+hIQh1vfpLVUonZZ7j7ROWmWCFEkQ=;
	b=EoUa/LbjqJ11ERkuoaiKC6suxjmk8+qPru1VIsoyMtHibdQVKa0GVVYjt6bSfc
	d+wFdZJAWEgjxUI/g857alfrd9jdaMTNdIv6gCpLRszyXcKvs906Rr2OrUiS5b9n
	eLkr7DKEr2uObK8O8GRdS7oXEmKDGwMjVXrBolNMnCQUQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgC33ywG5RBrgo8kJA--.36499S2;
	Thu, 03 Dec 2026 11:41:59 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Stephen Boyd <sboyd@kernel.org>
Cc: Pengpeng Hou <hppiscas@163.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>,
	Chen-Yu Tsai <wens@kernel.org>
Subject: [PATCH v2] clk: sunxi-ng: a523: export the main CCU OF module alias
Date: Thu,  3 Dec 2026 11:41:56 +0800
Message-ID: <20261203034156.61689-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:PSgvCgC33ywG5RBrgo8kJA--.36499S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KrW8CF4fur1kKFW8Wr15Arb_yoW8GF15pF
	sFk348Kr43GF48ta1xJFn7WFWFgas8XFyjgry7Ja15Zr9rXF13ZF1rKayjgrn8Xr93CF1Y
	vrnrt34fJFWDJwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRCtCOUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gdZImsQ5QcggwAA3o

The main A523 CCU driver can be built as a module. Its OF match table
works once the module is loaded but is not exported for module
autoloading. Export it to provide the matching OF alias.

Fixes: 7cae1e2b5544 ("clk: sunxi-ng: Add support for the A523/T527 CCU PLLs")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
Changes since v1:
Use the author's full name.
Previous version: https://lore.kernel.org/r/20260905133452.64544-1-hppiscas@163.com

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 drivers/clk/sunxi-ng/ccu-sun55i-a523.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/sunxi-ng/ccu-sun55i-a523.c b/drivers/clk/sunxi-ng/ccu-sun55i-a523.c
index 0714090cc3b08af800fed56f45c5f009a638a7ba..a812add654118f78c9c393cfdee247e9210cb7b1 100644
--- a/drivers/clk/sunxi-ng/ccu-sun55i-a523.c
+++ b/drivers/clk/sunxi-ng/ccu-sun55i-a523.c
@@ -1671,6 +1671,7 @@ static const struct of_device_id sun55i_a523_ccu_ids[] = {
 	{ .compatible = "allwinner,sun55i-a523-ccu" },
 	{ }
 };
+MODULE_DEVICE_TABLE(of, sun55i_a523_ccu_ids);
 
 static struct platform_driver sun55i_a523_ccu_driver = {
 	.probe	= sun55i_a523_ccu_probe,

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790

