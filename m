Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201472;
	b=nOyGetBO1l3eTdP6I1AZHy9TcL+Rsd6a+aU94HL/cKa8ApTv+BxuQCu5NMKs1mhFdKo/
	 oiKKZANypljJPD2M0dU7FeSL06bKK2PtgVWdlTJl0EIEM9y8Y4ZSx9VQasKXh41ASx7iK
	 hLDQXTslCK52rt6yrPTxw8/V6255uPgvDe+hWwVO41Ubf3q2XysM1DXMz0tZyn6j6SqHV
	 Q03abh5yxhcX54JfdaaGDOambodtmZCDa9LRMBSRfdqS1SuEFfovqnAElj4JviI70ZWoL
	 dwXAgUtBY3beEEP3x+60bbzhQHF7WDAE3RjgAHkgfealuTN1IW30vsIEwn/rtD3NFrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201472;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=srC0SHKPvEZNZzQ7w0BOdsc+ZOEwb3G4FupJSDQeb/c=;
	b=akUiRj7c0rgwJPIqM3x7/iUH6Bx5BKF1J5U1TvNDLMrYI70Le/nKTTsXmGExffeS/rxN
	 UXlV5GLHiCsgqhQgFtTefWUW0xuUtmrJUyuBguh1tXIx73KicWErS0fTAH6YbWejsxGy4
	 sAs5M8JbXcUPTZCLmT+F+fOCTWWkZDTVxVHTcOZVn5MHk7O/S+1zRz8a1SliTjHQWfDvM
	 tSqi/rPHKaK+77A7+4XmJQvBjhktTx+n4XVLIjcmBr7sVb8Vdd16j0L6BUEjKVhsaVENG
	 g0qa4H0J4ICt0n7ugI+ZQBysRCvTkZ5OxT8rJRUNte2IxBbeMCo7eHxxiXFPDAs6ULg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mKI6QLXo;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EAD7606A334;
	Sun, 13 Dec 2026 22:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EAD7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mKI6QLXo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=sr
	C0SHKPvEZNZzQ7w0BOdsc+ZOEwb3G4FupJSDQeb/c=; b=mKI6QLXoELpd1KGmFm
	Vydoe6rX0Pucum7G5m9iW99JG9+lqJSAuykNMze7K488q+KgBv9HobSqg6lSxdy8
	kDFbYkQnNmXl51vAcF4C1NMd21Xv6780Nf7bOV6WCE49NMG/8j6P+6q92es3oj8g
	49vyi2hS6XFLvPacvAfTqlNQY=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3v9X8HR9rE49_Pg--.65338S2;
	Mon, 14 Dec 2026 06:36:45 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: robin.clark@oss.qualcomm.com,
	lumag@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	sboyd@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	airlied@gmail.com,
	simona@ffwll.ch,
	abelvesa@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH v4 0/3] drm/msm/dsi: reparent the DISPCC link clocks at runtime
Date: Mon, 14 Dec 2026 06:36:40 +0800
Message-ID: <20261213223643.15250-1-zy349931@163.com>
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
X-CM-TRANSID:_____wD3v9X8HR9rE49_Pg--.65338S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFWxCFWDuFWxur1DWrW7Jwb_yoW8Wr48pa
	y3ua43trs2kFyagr17uF4qyw1rC3WrJFW3KFnrJa48J3Z8Ja48JryfGas7KFyDJFyfXayj
	vF4Iq3s7GFs2vFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zEiiS9UUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6R0pLmsfHf3t5wAA3t

This series makes the DISPCC byte and pixel RCGs reparent to the DSI PHY
PLLs at runtime instead of through assigned-clock-parents, which cannot
work because the mux update needs the PLLs running.

Patch 1 moves the reparenting into the DSI driver, after the PHY has been
enabled.  Patch 2 drops assigned-clock-parents from the DTS and passes the
clocks to the DSI hosts; a bonded slave takes the master PHY PLL clocks.
Patch 3 marks the RCGs with CLK_OPS_PARENT_ENABLE and CLK_IGNORE_UNUSED so
the clock framework enables the parents around the mux update and the rate
changes, and leaves them alone at late_init.

The three patches have to go together: the driver cannot reparent without
the platform flags, and the flags would reparent at probe time without the
DTS change.

Tested on the Xiaomi Pad 6S Pro (sm8550): the display and its clock tree
work, and no RCG update or PLL lock failure is logged.

Yong Zhang (3):
  drm/msm/dsi: reparent the DISPCC link clocks at runtime
  arm64: dts: qcom: reparent the DSI link clocks at runtime
  clk: qcom: dispcc-sm8550: enable byte/pixel RCG parents

 arch/arm64/boot/dts/qcom/sar2130p.dtsi        |  32 +++---
 arch/arm64/boot/dts/qcom/sm8550.dtsi          |  32 +++---
 .../boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts |  15 ++-
 arch/arm64/boot/dts/qcom/sm8650.dtsi          |  32 +++---
 drivers/clk/qcom/dispcc-sm8550.c              |  12 ++-
 drivers/gpu/drm/msm/dsi/dsi.h                 |   1 -
 drivers/gpu/drm/msm/dsi/dsi_cfg.c             |   2 +-
 drivers/gpu/drm/msm/dsi/dsi_host.c            | 101 +++++++++++-------
 8 files changed, 144 insertions(+), 83 deletions(-)

-- 
2.56.1

