Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710468;
	b=blJGgp1rzXR2JdLIqhdSiAmN+VJD8pH+Mur0waosa4ISOULDOuaUFX6GqYIz/RA93uk4
	 SvnVdBLZvR0DW7OdIaIil+1ECYArpf8H4YL/MLrr8N8zPKjeIlduqJ7Z36c+HahhKGdra
	 JEkFqe5Zd9A8lSV9ECb+EzyGCZRpzlkjjKgDTTA8n6XCU3FiwQTRHANeA1Et9H6npUKE8
	 4DgOZ4V6PHxuZindBBysGfB6L0JzPw2qJNdgIIp7x91EBv235SEXyG32WHUENO6SdhJeZ
	 m4HO2kWVHMgRCgRUyG3g9fJJHJaGrjUsqiwb8hSxqG1XZH6fkdVfgIePWHbA8+2kGWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710468;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CMAE-Envelope;
	bh=1kaX2lmVRra6gtjH9W31vffgG3kfnceFscEd5BW3eS8=;
	b=ss+Z6Q9JLt46V8/9GbzyOiNt8X2qbtvNl8cXVFUmVM4QOQo5nmXCOadqEK4V8mgb+HZx
	 CzSplIw6kJsHwb6L66mu7FparqsH5/yUN8el8VdxsJfqxzTmcjbQV+QrHcUC+tue+zlGP
	 nHpOO6KFVfTF1S3jMaFntEfSmNY7Qnsg8xkiqPSd+WLzASUp2V9eAdE8Y8+Y4cZxRJVDu
	 pNLBrt4keaLs/3XrKARCpIxcN2MF6Xt7/4BYYQb5sThPF3jszpOL3cjY9SUvhh59BthGX
	 1Omim7Sfh3HjPk5YDY2wr3PJnQdQVCSfmcNcN+lwZFZT+mf3HwsaW2pc32qJMfzOuAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=benettiengineering.com;
	spf=pass smtp.mailfrom=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=cCGdAtSd;
	arc=none smtp.remote-ip=62.149.156.147
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E590606A68A
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 09:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E590606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=cCGdAtSd
Received: from localhost.localdomain ([87.2.175.133])
	by Aruba SMTP with ESMTPSA
	id jCl0xwck0ct6mjCl0xe4rD; Thu, 31 Dec 2026 10:47:38 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798710458; bh=86trHPfJGy7b896ppuj0IlqJrnJdyXIn0nRsCJQRgyk=;
	h=From:To:Subject:Date:MIME-Version;
	b=cCGdAtSd9eiZDup8SHAD7WDpH+IS6wxgsB/JshB3PgTqJsZJj5zUHeGq1gctcP11u
	 BEE15C4PK5iYgdLbS3z1Uwp1b6exwX/BFF7erYMvQJZ7k8Fx9IbTsgZluukFzHOosn
	 2jgHB4TSaOwXUyrtfNhSQyB/6G6zF1B/Sh+rJfDvfx5sKlKmcQ4VEPt0ZLcIiBww41
	 e712USFny92hQ/cF3TGp0FlkEHUPJKSbDvNyEOSD9NSfQG0nJcDj0IZgOSBV/UUuQA
	 8vpgicHm6AB9PEFzK+vO7vb2CLazzosApJEUa/B3VyfbOljsYqQgOWhviCE/xzJjb2
	 kKPYkC+mr3GOQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Elaine Zhang <zhangqing@rock-chips.com>,
	Finley Xiao <finley.xiao@rock-chips.com>,
	Jagan Teki <jagan@amarulasolutions.com>,
	linux-clk@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Giulio Benetti <giulio.benetti@benettiengineering.com>
Subject: [PATCH v2 0/3] clk: rockchip: px30: limit the input rate of the fractional dividers
Date: Thu, 31 Dec 2026 10:47:34 +0100
Message-ID: <20261231094737.1916649-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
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
X-CMAE-Envelope: MS4xfHY2rI0+JP48ZFPbDYZgK/jRkZYl3z6b0WEy85oDIPFo4ZApY5pyLvldhUKQvY0kH7uHj9+SZL0QmM481XKf66ZMKQat1p9itAZFGj4crrJF+d1sgN//
 ZFl3Ce+u+qUQ0/0TaeUBkcXOYiFQcRlQFNjKMqhIDm6/gw31mrSJQBcle0WeH/ZPC6qaHdCykEh+eJsPvi9mUMzaw8U0eH7NsID9NNGG2bcrNCFN7wz5uso4
 8EkzMPEW4UQYADKSrKfK+p2/k+DCST0uxjP0BgRKM3YXorXFCmHHO5qB85GW5iumS50fOKWI0yucDK6maOAmEd4i5dN2DwllrP2LA3gbSksCfTExjHLEjHkW
 SchT5US9at83UyAwQucW4QEzfj7ZQoxwNi6VbBn6faIkA9wigQ1j5kmEH1C8rbZan2cp7Xf+Gw+aXS732TpvSxZpbDMHu7vHV7ADnMyS+1rozTfO6XufzhXo
 qNFdSEQjUg4SQjIBdiqD2THZiRiQ5pfzbFvqvWzwag6af4tFGUFL7+HdKLKVXnZxIY9bix8bcpf+50DY0qCnyVXpbrOTWRt6/kIXAyvRDtjaD2G52/luM882
 6MlahYLxV6IrGrQrD7tvcE/2yyBqA7XgzMGrzW+4Hekz3tKBFJ2kNRfOBnOu8sM71Ji4Gfc8c5i5pjlepzE7ut78

The PX30 fractional dividers do not work with 1200 MHz at their input, which
breaks some UART rates. This lets the Rockchip clock driver limit that rate
and sets the limit for the PX30.

Rockchip and Jagan Teki sent patches for this in 2019 and 2020, which were
not merged. Patch 2 is a rework of those:
https://lore.kernel.org/r/20201014022812.6733-2-zhangqing@rock-chips.com
https://lore.kernel.org/r/20201028114259.219698-1-jagan@amarulasolutions.com

I did all the tests on a PX30 Mini EVB, with v1. Patch 1 is new and only build
tested, it does not change the rates used in those tests.

Bluetooth, BCM43430A1 on uart1:
- Problem: at 921600, 1000000, 1500000 and 2000000 baud the controller did
  not answer after the speed change, at 460800 baud the firmware download
  failed. 115200 and 3000000 baud worked.
- Cause: at the failing speeds the uart clock came from the fractional
  divider with 1200 MHz at its input. At 1500000 baud the same 24 MHz worked
  when made from 48 MHz. 3000000 baud does not use the fractional divider.
- Fix: with the input limited to 600 MHz all the speeds work, 20 runs out of
  20 in different orders, 13 of them with 600 MHz at the input.

Audio, RK809 codec on I2S1:
- I2S1 has the same kind of divider, so it gets the same limit. I did not
  see a failure there without the patches. With them, playback runs at 44.1
  and 48 kHz with 600 MHz at the input of the divider.

The board ran Linux 7.3.10 with the v1 patches. On rockchip/for-next they are
only build tested. The other UARTs, I2S0, I2S2 and PDM get the same limit
but are not tested.

Changes in v2:
- new patch 1: handle a requested rate higher than the input rate of the
  divider (Sashiko)
- patches 2 and 3: no changes
- v1: https://lore.kernel.org/r/20261230233053.3819208-1-giulio.benetti@benettiengineering.com

Finley Xiao (1):
  clk: rockchip: allow to limit the input rate of fractional dividers

Giulio Benetti (2):
  clk: rockchip: don't ask a fractional divider for more than its input
    rate
  clk: rockchip: px30: limit the input rate of the fractional dividers

 drivers/clk/rockchip/clk-px30.c | 45 +++++++++++++++++----------------
 drivers/clk/rockchip/clk.c      | 29 ++++++++++++++++++---
 drivers/clk/rockchip/clk.h      | 21 +++++++++++++++
 3 files changed, 69 insertions(+), 26 deletions(-)

-- 
2.47.3

