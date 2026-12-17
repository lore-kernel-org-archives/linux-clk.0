Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540146;
	b=5W+a7wuYwH7MotXqrIsd2HLiK06V+IXFo3kpdq4U1DEhjzHmW3PuquEL4pjUD2h48LTi
	 m5NbSa/a3/CPIaSIUQUnxSrvnrGXtZgmdSRmrp0QXV09Gc0v3GoZxjvR9haOw28Jk9IoI
	 ukDtpDiG+zCJZw8AjdqsK61XT5F2l1mVIFaidoxtJCwK0794h4R2V3I+G3R/5lxa3ew5e
	 Qa4pqugYQIXAYL7YRWkGbLim6eBycy3cbTKCXw/o8+NQNWgwPWGT8UVgcRtxP6Ms1mXWR
	 ziNaHcKUYNrEmijgPZ7ki5qMTbEdBV6BKjfHom4NnndjGtJj35aIW6X/zTaZAX6envA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FnGifZAFZw06lgOCV+T+fCHhgER/6M+F4rjQml9OElc=;
	b=3DhFTwndMOyfal3S0/b/u17w7F4gKVvffUFRNu4ZiulbNK16oy0dJrIIQaZ4+mLSMFhA
	 MdpPmJYXSV108zA9IEPrQNcf8L/kjkyfALKmqR63PnnNN78h0sBxSRlD5STN1OW+SYVIu
	 9z1Adfx7txRt2m4rV0Ysu7cUKN8LLRr6xAYQPZDm+6HRiFsntVpatkdznHfBs3UTHlApC
	 SGoddlHgvNeI/wb8uZxVat9HMjYS70mr2+HJnOpr1jqFWHsAxbrBQrYYTFutfvrl8vVYC
	 qVakMBCPNDinA9ky49pZcIlU+3nZeg12Ne7iAi1l0NnEy9T4FfeKTxm6ILFv7rzMvtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DmVwm/9H";
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5031D606A32C
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 20:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5031D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmVwm/9H
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94c3441515fso132531885a.0
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 12:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540145; x=1798144945; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FnGifZAFZw06lgOCV+T+fCHhgER/6M+F4rjQml9OElc=;
        b=DmVwm/9H48yK8JVwLG4Q/B2cZ/HgPgEwlbTVSoX1HARU8jMQ9WmKd2afCfYF+5Vl6O
         c3H/qNnqTq8YIdFcHvQ27v6rWTSoF/DUsgGMZsOlIV8qIoW512jb7MrbO5wG9e5Pl0cr
         tt4YWaxX9h8JSb75O41i+wQGQE2FiTNmrVa5BPCLKseiEWsUiWHvsUh9h5m44OsEpKvS
         SJTQYUDxf9oqNhN+rPZsVNIIMICYYJkUIafwigzB9Zw2ZswGHS/DeHUeMCgOAfBIuk2u
         K5DBf9ZVIbdAMzIr5MDtOwuwGIsuSowuK8UPscXvoLzVDQGoIAi7dWA6v3WunJVsuuyP
         pGCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540145; x=1798144945;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FnGifZAFZw06lgOCV+T+fCHhgER/6M+F4rjQml9OElc=;
        b=bO9RYiqxV71CwPAzhIwjcQRywlsGpi5XhnhuI3d5Axer6mzy9KFKm2D2RTuZXy29HT
         s7zHbqMB0O6Ng/PWfMnAa6D52PpbJvk4OLr0iQanO+tEaYqMnJ238ZN2SAs0CmA43z22
         5FFq+Vyj1bVGbj4X7XbG14CwQOAS7+ZOGQ5Wiu18e7Vwh2PBg+LyepfPfoLm3s7p1Ond
         x5lfgEAvRVj4RBSITTsMwmfRSvAbwkq1wLGlPP2pjPU2usUkUTwpMFFJytKDu9YBnTz4
         UUO6r0UanX3lH/h0MLhJr4iMLYtMf2X9x94eu3alBCx/hqRWsKnKFc4Cw6MS4/dTm9mz
         hyTg==
X-Forwarded-Encrypted: i=1; AL+hErE9VpqxnPYgMjUs1KApedv0gGZm00Q8bDyHnDlWbB9BvcCzJ/Nov7ODnsj724dIWHz7/cZy6HaMX9k=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9phS21n6KxLdTYyJSJ5v8qKoluO1s5rjKGFh1WiI4HZZtSJNr
	oQkNdOSDjKj8xiRR2acjbqp13Q+FkRIru+SbG7lLgXaMyFUUP0a0RHgB
X-Gm-Gg: AZFdTZe0Os4r4bFe+AKbaXitMMk7y2yEaE5Q11Nv6FreU18u+gVKJ4tzpOu/cuiY2W/
	zfilkViAO8NpX8LtnfuKkKrkhb5DINa3DdY+9b/WWdAxSxD1hINuiRVUWL+46h6LWq3iH/XwODX
	4vTAP9eL81XLjhkRe3MI4a7Lyzdqcb/oK2YC9k3urMot1pkPsGAu8eXtek+TgMvC3LFWgPATLUK
	0TPqsyZKksvfJNgPP/Mv2X1JLz8m2B8gaJYJzjEJ22ZjVRhOYcQIB5VEq5fYPQNe50W/gNw0TDY
	U1ZsssOtbTX/kFaUy/rX2c5sDD4vIfuM6KwCy8bjh7iY5eLKiaf5kWIKpSV2yxa8+ZJeSRCj/Zp
	9sb1nYRI3dQSNsM0c7Va6gLWRUhY1OaVaIOYGb95k3Cz2CCbUYHq+S7+GBe4IhGLLYK0Y/A2MRc
	/MfT4mdPCi4r9c4g8uDzogcSM4vbWo7wRRlCTwAKbHwmdaMQkYqZuhqpm4oQALD0WhcKs46JYwJ
	VGmBzEpcv7Q07udrQbbVSz9B2igVV+RJKANhSXxeLRON+ntIFSjQrjvLDx5mBPGjxeTMcrETVuK
	Y5yCanwceG22/60v6e1dhGKqZgxcKLm/B9N61JiUtUX1WNmTo085T3g0PjjGkpSemZy3ME4DQVD
	eFgk7udsAzeDOOcx+gWPgjaFGu4sEDwkIDjbqTfRLbxxRqq+6YGV+ADOCw8sUT1bYseJT5c8Wv6
	B4VJdfW9idCdpYLJwi44GfSZ9K0MTTKI7Zy5hgetQ+9GPbXFgIs7awlnXIo/DyjBRp/DLAu63Wm
	roJdCg43567XgGIOIUVl8z67nYwd8ApYAhc4FjRPlnfHp+WdGzk3XBjtPy+Z4X4aQ==
X-Received: by 2002:a05:620a:178b:b0:94a:7620:2bad with SMTP id af79cd13be357-94f11ffed89mr536687485a.15.1797540145161;
        Thu, 17 Dec 2026 12:42:25 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5051:1300:ccc9:a930:d3d0:1d4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm448055785a.39.2026.12.17.12.42.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:42:24 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Herman van Hazendonk <github.com@herrie.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] clk: qcom: gdsc: Unwind power domains when registration fails
Date: Thu, 17 Dec 2026 15:42:21 -0500
Message-ID: <20261217204223.54227-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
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

gdsc_register() leaves its power domains registered with genpd when a later
step fails. v1 removed them by hand. As Konrad suggested, add
devm_pm_genpd_init() and use that instead.

Patch 2 depends on patch 1. With Ulf's ack, both could go through the qcom
clk tree.

The failure paths were tested in QEMU with KASAN and lockdep, using fake
registers and injected errors: 32 of 52 cases fail without this series, all
pass with it. On an ASUS Zenbook A16 (Glymur, next-20261211 based tree),
boot and one s2idle cycle show no new warnings, and unbinding evacc-glymur
and av1ecc-glymur removes their power domains.

Two existing issues showed up in testing and are not addressed here:
- Unbinding evacc-glymur prints "unable to remove subdomain
  eva_cc_mvs0c_gdsc", as gdsc_unregister() tries to unlink it before its
  own subdomain. The domain is still removed.
- Initializing the same genpd again after removing it triggers a KASAN
  double-free of the device name.

Changes in v2:
- Add devm_pm_genpd_init() and use it in gdsc.c instead of removing the
  domains by hand (Konrad)
- Rebase on next-20261214
- Link to v1: https://lore.kernel.org/r/20261110173354.41274-1-jesse.casco@gmail.com

Jesse Casco (2):
  pmdomain: core: Add devm_pm_genpd_init()
  clk: qcom: gdsc: Use devm_pm_genpd_init()

 drivers/clk/qcom/gdsc.c   | 27 ++++++++++-----------------
 drivers/pmdomain/core.c   | 31 +++++++++++++++++++++++++++++++
 include/linux/pm_domain.h |  9 +++++++++
 3 files changed, 50 insertions(+), 17 deletions(-)


base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
-- 
2.56.0

