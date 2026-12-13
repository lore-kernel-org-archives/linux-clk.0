Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194050;
	b=xRYFRYiolpFV8/ZMha5VM0MPiHC29WhbYyZoVVSBhlmFr1lv6RzlSfkEUUIXLOp2vRKG
	 F/lCum4B6SgqxdaNop/HjO/2HPjIZTS6OrsJoefN4+sThXzV+yqW+9dip3EXMyMAGhdZY
	 /OQbNhI30Inh6gvJAaeHARIXr8wndTap6Erf4D3gMUm2SZxZCPDsoTpShMvtzd/lVmcH8
	 RwPCuj3Jsae2wUszD5onuSxdfJL5/NUQinimE/HXjIOcu7laDjRcNsG750TUVqr+SvG2y
	 cUljrFdj08rOMM0BfDm1RcBv7JcAUqeb2hPozHA6Gff1t+8gJdK6fpgMp/WQ1f9h5Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194050;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=pMKXsYaMujNpbe3uZAsVahF7EEp1mONFj8PCSaFB+kI=;
	b=kGH0wNhE1RpbZQu5u3BnMO+Hoz7ExywVDegvL8miTDw20q9C1TL/kW1Um+4OXhiYi/o6
	 eFgqcSqjchBwOfmmprXLJzwekV91a6+JP11it2SkWWaCez0HP9XeQUhxeVbYEi2ONIPJp
	 W6BIr0ShGlxYhHX90fAnrL+6pfB8NTlmb+/cS15OPZ0L9SZDvSk56SM3+RsrWb5AY8w1n
	 kLZ4aGJ4xvunFrUEKwtY0VBYdR/h0GjgvO36OegDwzaq+wlcndFlRZuHQASwBQNmXna7c
	 R4boIKFQb3Ai0E2h92ehgVZ9BtXDbioYAvjXRAhmTNR6S005WSuKioX3GgaFFvGpb9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=o8bBKhkE;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B797D606A31D;
	Sun, 13 Dec 2026 20:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B797D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=o8bBKhkE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=pM
	KXsYaMujNpbe3uZAsVahF7EEp1mONFj8PCSaFB+kI=; b=o8bBKhkEga/wo5KL+N
	nZ1iQiOksN8UPHJZtNsgcIVeWrpupvJZGWq+1H1QJZ1/S0jaRaj/+SnN2qHodRRm
	lVFkexw7GCGXkx/aTE9l3sFfqpNQqPrh8c3camscxSWDDt2/KxdLXTWy03rT3YWx
	uQvB0kexwHju/le8saTTo6QJM=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3nwYtAR9rZTrCPQ--.45733S2;
	Mon, 14 Dec 2026 04:33:49 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org,
	sboyd@kernel.org
Cc: abelvesa@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH] clk: qcom: clk-rcg2: park the no-init-park RCGs when they are unused
Date: Mon, 14 Dec 2026 04:33:48 +0800
Message-ID: <20261213203348.26562-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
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
X-CM-TRANSID:_____wD3nwYtAR9rZTrCPQ--.45733S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur17Aw4ruryDuryDJF1DZFb_yoW8WrWUp3
	y3Jr15KFWDWFZ093Wxuw1UKrySg3ykAayDGF9xG34UJws8GFy0yF1rKa4rZFn8u3ykJaya
	qasYqFyxGF45urDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pi1xR3UUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6g7t8msfAS7ntgAA3x

clk_rcg2_shared_no_init_park() only caches the configuration and leaves
the RCG where the bootloader put it, which avoids changing the rate at
registration time and the flicker that comes with it.  The drawback is
that an RCG which is still running when the clock framework disables
unused clocks can keep its configuration pointing at a parent PLL that
is turned off afterwards, and the GDSC that owns the RCG can wedge when
it tries to toggle it.

Report the hardware state through .is_enabled and park the RCG from
.disable_unused, so unused clocks are parked on the safe source at
late_init while registration still leaves the rate untouched.

Tested on the Xiaomi Pad 6S Pro (sm8550): the display comes up at the
same rates as before, no RCG update failure is logged, and a clock that
is still in use (the USB3 master RCG) is not parked.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/clk/qcom/clk-rcg2.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/qcom/clk-rcg2.c b/drivers/clk/qcom/clk-rcg2.c
index bdeeea09e..8ea80a7ae 100644
--- a/drivers/clk/qcom/clk-rcg2.c
+++ b/drivers/clk/qcom/clk-rcg2.c
@@ -1605,6 +1605,8 @@ const struct clk_ops clk_rcg2_shared_no_init_park_ops = {
 	.init = clk_rcg2_shared_no_init_park,
 	.enable = clk_rcg2_shared_enable,
 	.disable = clk_rcg2_shared_disable,
+	.disable_unused = clk_rcg2_shared_disable,
+	.is_enabled = clk_rcg2_is_enabled,
 	.get_parent = clk_rcg2_shared_get_parent,
 	.set_parent = clk_rcg2_shared_set_parent,
 	.recalc_rate = clk_rcg2_shared_recalc_rate,
-- 
2.56.1

