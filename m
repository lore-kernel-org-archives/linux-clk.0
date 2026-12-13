Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150820;
	b=ah/1LWN//F9IYJnnSs84ZsS8Ip10n+a4zIf9rhAgEoCshHFgIkr+Em9j+jtP4/n31jE7
	 kYfPimjRt5HEnBWC3+Ae0WJElxXG6jkbC/0/Iqd3A7AKEiIMbs/HeYOHPJ5IwYr4C2deC
	 B6Og8duGKJhHC1zwd6cLPMNcXOyo42wYa2MIZ5q8FPQKO99QfBBK3wNFDa8xdnnqS3qS6
	 mY765EwSgFJ1IZeE9AN+51HEDZ33GhwaWKRLBmVYR3NynAYPkSQ9BTbJYDAL9Zwlaqmow
	 NEkWWtZ0dvuNzHQ7hN1qCEYwruTZEH1FGT11bbqfuTxgmrCDuQyqezujffLFKQJvsGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150820;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=2dzaBliXARTcyz0rXgRUIU9ke5HVEcbbOq/+VshZ6fI=;
	b=ePL0FcAc1VGxkb1foZ62u6HDQOmyaFJ+MS40WIW/NBRq0CdTndumnJYObJPm8YDxG8qu
	 AtgXLgwGZQhqBxc4zKna4sQUkDMLwS3UGUqA91oUu7olXetkIU+JoG2m7smxr6U1u3Wdz
	 uJVNjF8hWE5+quFB7hoEnEIPFn8dYtb4g9QuXxyUE9UHh0tmvpY9+xM74xC8hRUJzLOUQ
	 wdMNur+49uOUKHH1bK7lRJK0MQbjxUrltdO3nsiDq8XcN58aK1sOHvRn4oofVIOCrhJAK
	 0VRGm2x2Fm96veYy3+4rUV1SKbHCLI+H/VNpJs3URtElqQsv+IrGxTmKEQ/LlbKZ22w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACdL3fqP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907B4606C22D;
	Sun, 13 Dec 2026 08:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACdL3fqP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150820;
	b=pHoW8NdPrC+2enXIaPWB4m3bPNjR1A1Rss4iVlqi7wRrGybejb34p8e5weYPzxwxBjj/
	 6LAwoUNzwTjcjrpT8jcrSY978RkW72bAzGUadyoW0TW+1oHOiYw77zfv8DLrboTmCF1UT
	 hYWJzSZgUUkjKKFrX608+aOfs/MPvQIgnQyXg7P7Two7iFu1kG5WzbTM+49N06bbamTl8
	 ngRrq+suqfRnaXm/xGgVkJOrA3aZF4w+v8mBTQUJrbtWBtxrTVtRzoqxqJBU1QkC/9Tap
	 y02nn/mHIqLM6TIHUCYaHS14oV35EhtnNzRLAVJFRldxaGo2MbXTndISlFE0zEpKgfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150820;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=2dzaBliXARTcyz0rXgRUIU9ke5HVEcbbOq/+VshZ6fI=;
	b=1nUUn4+RSosjLvjZe6zZuOc4k7/BqjPV3zQ2LmcNVHmpB9ezeVeMY8eCdbUeQHfJ7GAA
	 FSb0H5p97TcKjUchKpPFkF82xTgvspxEuovN0ECCOyvqvjfdLqttC1domt8HA9igvnppM
	 yA5tBfdhRqVwCTKteY0IFnFt0qU/aS8TyADE7ReMMQg+uoH30Cme+WQ6p563HHGpN1GQU
	 O+JzGSJy6sd0vBMNZQsNqAnfLKFtSebhFS/Bs/I2ff0lWT0XV0G3Ttv2L0cCIy8I/zFDh
	 r525zo7RYboIeuLK06V/NL+l8303Ps9FUhIyS7MSe/H+oF4n4FqF439JZBUymG+tTEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AC1811F01563;
	Sun, 13 Dec 2026 08:33:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150820;
	bh=2dzaBliXARTcyz0rXgRUIU9ke5HVEcbbOq/+VshZ6fI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ACdL3fqPhAPqKFGSa6HGTW+98DlpGC3Ich1zH2w4EOm7vBwhFhHAQAgQpVkm5UdII
	 Bu/J3ZnZF7g794UtWYvkY3k2drHsLNfJwdy0iw5/gV8xmFbU/8exxBuAsrkMmMXIAD
	 Gvt+V/vqxbcehS/231+B+TQoA690TOVA3vGmDdg/CY8lSsG2fidqvstjFsTgXCcnrd
	 9TTvKDVwhavMh53r++sSejWlcMuWpjmyJbvy2giCZDo3DQitR84Q3GiRu3844OtOxS
	 wH+pU+uEO0b9QGXLIbQvqOzj4vb11WaY0L+2sLXPE9jum2jDHjv4yoIfw1jNBuqd1r
	 QDmCBByMtVOgA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 364F0532BF;
	Sun, 13 Dec 2026 08:33:39 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/4] clk: mediatek: Add MT6983
Date: Sun, 13 Dec 2026 14:03:37 +0530
Message-Id: <20261213-aries-clk-v1-0-040b3aa93f07@yahoo.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqAIBAAvyJ7Tkijgr4SHVLX2goLrQjCv2d1n
 GGYGwJ6wgANu8HjSYFWl0BkDPTYuwE5mcQgc1kJKQrevznXy8yNULUpk66shdRvHi1d36vtfg6
 HmlDv7wBifAC3mkElbQAAAA==
X-Change-ID: 20261213-aries-clk-d1b7d52616ff
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Eugen Hristev <ehristev@kernel.org>, 
 Chun-Jie Chen <chun-jie.chen@mediatek.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150817; l=2311;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=PbS2vVxyjkJhn1qB/iqDHqYj9L2quUmAJNi5t3RxK0g=;
 b=BgrUiYFYo7fCjBdP4IO+m69JXRmB7FklmHNuKs1UHdYKYTwxXy6XI0NhFu7ARTypvJvXLsMGl
 1zGpOWLYJX8AHM9yNK2RPudMpul0jeWhLRieFN1z7Q5q4GptL10WOZZ
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com

Add the clock controllers of the MediaTek MT6983 (Dimensity 9000): the
PLLs, topckgen, VLP and infra/peri gates, then the I2C, UFS and audio
controllers, and the display, camera and video codec subsystems.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (4):
      dt-bindings: clock: mediatek: Add MT6983 clock controllers
      clk: mediatek: Add MT6983 basic clock support
      clk: mediatek: Add MT6983 I2C, UFS and audio clock controllers
      clk: mediatek: Add MT6983 multimedia clock controllers

 .../bindings/arm/mediatek/mediatek,audsys.yaml     |    1 +
 .../bindings/clock/mediatek,mt6983-camsys.yaml     |   33 +
 .../bindings/clock/mediatek,mt6983-vdecsys.yaml    |   37 +
 .../bindings/clock/mediatek,mt6983-vencsys.yaml    |   46 +
 .../bindings/clock/mediatek,mt8186-clock.yaml      |    7 +
 .../bindings/clock/mediatek,mt8186-sys-clock.yaml  |    5 +
 drivers/clk/mediatek/Kconfig                       |   82 ++
 drivers/clk/mediatek/Makefile                      |   10 +
 drivers/clk/mediatek/clk-mt6983-apmixedsys.c       |  130 ++
 drivers/clk/mediatek/clk-mt6983-aud.c              |  131 ++
 drivers/clk/mediatek/clk-mt6983-cam.c              |   60 +
 drivers/clk/mediatek/clk-mt6983-disp.c             |  173 +++
 drivers/clk/mediatek/clk-mt6983-imp_iic_wrap.c     |   84 ++
 drivers/clk/mediatek/clk-mt6983-infra_ao.c         |  162 +++
 drivers/clk/mediatek/clk-mt6983-peri_ao.c          |  170 +++
 drivers/clk/mediatek/clk-mt6983-topckgen.c         | 1416 ++++++++++++++++++++
 drivers/clk/mediatek/clk-mt6983-ufs.c              |   73 +
 drivers/clk/mediatek/clk-mt6983-vdec.c             |  152 +++
 drivers/clk/mediatek/clk-mt6983-venc.c             |   73 +
 drivers/clk/mediatek/clk-mt6983-vlpckgen.c         |  247 ++++
 include/dt-bindings/clock/mediatek,mt6983-clk.h    |  501 +++++++
 include/dt-bindings/reset/mediatek,mt6983-resets.h |   20 +
 22 files changed, 3613 insertions(+)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-clk-d1b7d52616ff

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


