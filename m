Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566986;
	b=NayDrCHqdn5DVtbjdkH/8aKV613QPmQpsT+HnurZoO8ALqIB6axdVFgjPjPMgMxNnw6G
	 X5nl5ox3UHdKmTNzA6gD27xVcqwxJKQOCEjxW3ZICBd9K90smfe3suilOTgf70CDwQyVd
	 MqdD/HU4rcyLHAvUWBaZRUa85R2VRZWUVtYLZjE/gb4RNWYzEtXzLD3i8RFrPOf4GOxyZ
	 SaPu9RK9vbbpleQK2GWD11g1yKIJKlJLPccV33JL4ufJXnajfU2gDq6EnM5a9oAancBIw
	 ik1TRVLd/pp8Lu57KjqGhj1U2m1RtVmqel4PUoz3HzpcU5Kyi1zxhvFjUwAiNpRTBnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tqqMRwKqp82F5cY/WSS8YRdC9LmVkykOis2KJAK9K7w=;
	b=Ies06+X+F9D5k3X88s7iQ+GECjGjie1VSqBnV4uvG6cbsfE5QsitaUSMqc45wxgREhRY
	 W5p4Xgptd0nF1zxCM3fHyb1NHlz43ON3BXQ3bavVOSPTa0NZSPMlix2h5zOT9IXljPA5+
	 w5/0VICGbMabNmt4Pdtfyg9JNUow0ay2AWlRPc4Eoo0qfWYyfXjBWbQsjOsyxafydHLoM
	 gpBLhG6ZV/ti7LdeJSYaSv8qVC60cVe0ik/FFYYX2Lb8NRKkpR0oayU7psfkJgxLIMwq9
	 5j55GD5TmhXbcOWsGVN5bCsm8hFCU4VktRiP3Ou44Ph4gZbXdTBwSJOJwbcsul/Q5VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GViZsvx6;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54277606A32C
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 04:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54277606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GViZsvx6
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-490d838b425so867552fac.3
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 20:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566985; x=1798171785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tqqMRwKqp82F5cY/WSS8YRdC9LmVkykOis2KJAK9K7w=;
        b=GViZsvx6NfywEG9zThrzGW8YF62B2+dxFZHw0/MQrgJD9xoUPiJKGls1g4+vDVT9Gw
         gJA4O5xsqgfO1Ercq4I0Gi6pJiqRMvETFhSThnTLcdYyzch1aq6NZwlr8DUSu/fQnmZ9
         EEz5cxawC+7D3Dnwxn7nRkCHNvOZRvcAnf2l8yjoaaTU/oDZeLVymYHN6ST73C2g4euI
         v2fYaKA8F6v50GnpmKHuoF8UixFeHZXuUX2L9uN8E4bz39oOGkl1WRayQu2Wcdwb1ZB9
         qSIUIVLrss1dIzr8Fx0AdfBHnfpDk+/9W0UMjSbiIALxnvPEA3I1uE/6JgeXNL/74pyh
         UTsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566985; x=1798171785;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tqqMRwKqp82F5cY/WSS8YRdC9LmVkykOis2KJAK9K7w=;
        b=XfEvROLjj1OFqLRD17druaK3fM3Sa9nrpJqYHyPMbcCy3mAnVrDF+Jdg3j6IoW+Sd/
         2Yk1MPvk4BC54c3EzbIJ+Eqe4Dh550+ttf1oNlAOrDpiA/jEE5ikDd9sIQEnwoZUYbol
         kIMv0v/QGyM9oNET+AbbE4G9lXxGDidfvRI2Q9JgGF9N4eNnNKW8YAlNLNW28Vv8aY9R
         Gq2GMs/lgicy420Knp9lMFaw7iYRFOxEMl61TnJUWHVLflUV23uELxnU8h/KIucdTTo0
         Yr+KsX+UN/9EGIAYIHh/Q85Cq89ktxM92vgJ7cVrbnU/UjNMUKxnSFKNB/dScjQhUI70
         eu4g==
X-Forwarded-Encrypted: i=1; AL+hErGZCU/iBvk7XswgToCzvA8oUadwown6agjRmXUEl8i+6GWWRbE0TvVawO9B96B/R3wedWO31lPIMmQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8V40KR6e2ZcnGzBI4ZZ4TeFGOIaWy4Aktj2RRm5tLoI1HhTKC
	pIYlCJ5iZLSGooSJUbruKKFKIOgl6yBnDphGuutOdOtQ+Fx0tvzRICoi
X-Gm-Gg: AZFdTZeN4dDlojWoqJksWehOJ0aozMdg1YRYtGKCgVNiOb0QqYeJ2ro2yqidx/mvLn6
	PPa1IyMFE+PeqYBvSoAIjUVSJbqiTeYIy8BEw6VkBJByqhI+SMoXED8LIIdjfPa0aSceJGRF95A
	QI1c8M6e9slKSiKwd5DPBAUVOxhRFQE37qeUXFUAI0NnAUNn5Q5t/XnXJ9spz3TXWtEVoXQse95
	VJgbcAisKOAhkRx13lpBrMY/7vnZFWYEboW1TxRlwq2KLjds3ahlPCkrkRHFrO6lvf2gERGBjJS
	kIozDAT17VUfx5XiPYkAqwm7RD7Oqjn2Wa0MG6EuZNVulTHYvWHZYq8gM0f5BzP2BzHRnfPhGhj
	ScWfLBihDb8xFRP1OseWPF9SdF5oksDGpIW3639N62/X2u/Cfzre/AD6NyD66snikjAIqKDBTgg
	MqSVtCw81ws5aLLf/902nzhUudwWHAyk7zF1PXj8jwmRHcuG30apUz/JjK0VbJQGTJaOnLqcg3B
	1IGrbKaidbSSpRO08/YzLDoxjVC9GO9f0gPM/e4u/ZePa6tEGkq84Y6MTv+v6cQdnk10N/9ZXD2
	L+qy1nBO/Aw0VgGQl1UjnobSA8/6WwZgVUrpbsxEmOR5zhlpzNmkHFlLC2wykLCZWFaiAf1mPYj
	fH5BvuU3HWy6nCAc8v4iznw1PefIhYlAVkmjHazV4XvqmDTpNSN7QZp/vScviBS5OYJem7kwxHn
	gtG3C9LghhWvUeGQ==
X-Received: by 2002:a05:6808:c23c:b0:582:4d0a:2538 with SMTP id 5614622812f47-582730c951fmr3112414b6e.37.1797566985220;
        Thu, 17 Dec 2026 20:09:45 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.09.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:09:44 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 0/7] clk: ti: Put the clocks looked up during SoC clock init
Date: Fri, 18 Dec 2026 04:09:18 +0000
Message-ID: <20261218040941.1617552-1-oss.patchbox@gmail.com>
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

The OMAP2/3/4/5 and AM33xx/AM43xx clock init code looks up clocks with
clk_get_sys() or clk_get() to set parents and rates, or to print the
boot clock rates, and never puts them. Each lookup allocates a consumer
handle, so every boot leaves these handles behind, still listed as
"deviceless" consumers in debugfs clk_summary. This series puts them,
one patch per init function. dra7xx_dt_clk_init() looks up clocks the
same way; it is not covered by this series.

On OMAP4 and OMAP5 some clocks are only used if the step before them
worked, so a failed lookup is not caught before the put; those puts
are skipped for an error pointer, since clk_put() warns about one. The
other clocks are already passed to clk_set_parent(), clk_set_rate() or
clk_get_rate() before the put.

An LLM helped write these patches and the reproduction test, and run
the test.

Tested on clk-next b8fd42bc9aa0 (multi_v7_defconfig with KASAN, QEMU
"virt" with a Cortex-A15). QEMU has none of these SoCs, so a test-only
initcall called one SoC clock init per boot (AM33xx, OMAP3430, AM43xx,
OMAP4, OMAP5). For the clocks it looks up, the DT provided fixed-rate
clocks and fixed-factor clocks with the requested rates and parents
already configured, so each clk_set_parent() and clk_set_rate()
succeeds. This checks that no consumer handle is left once those calls
have succeeded; it does not exercise the real DPLL or mux programming.
Before the series, clk_summary listed 5, 6, 2, 4 and 7 extra
"deviceless" consumers on these clocks, named after the clock. With
the series there are none, and there is no new WARN or KASAN report.

For the OMAP4 and OMAP5 error path, a second DT made the first
reparenting fail and left out the clocks used after it. The patched
kernel prints the usual "failed to configure" errors and no WARN; a
test build without the IS_ERR() checks hits the WARN in __clk_put().

OMAP2 (patch 1) is build-tested only: its init also needs OMAP2 PRCM
state that the stand-ins cannot provide. W=1 builds of the six files
show no warnings. Not tested on hardware.

Changes in v2:
- v1 was the OMAP5 patch alone. Patches 1-6 are new and cover the
  OMAP2, AM33xx, OMAP3, AM43xx and OMAP4 init code.
- omap5: skip the put for the three clocks that may hold an error
  pointer there, as an automated review of v1 pointed out.
- Link to v1: https://lore.kernel.org/all/20261215165546.3025356-1-oss.patchbox@gmail.com/

Yuho Choi (7):
  clk: ti: omap2: Put the clocks used for the boot rate message
  clk: ti: am33xx: Put the clocks used to fix up timer and WDT parents
  clk: ti: omap3: Put the clocks used for the boot rate message
  clk: ti: omap3: Put the DPLL5 clocks after locking DPLL5
  clk: ti: am43xx: Put the clocks used to reparent the CPTS clock
  clk: ti: omap4: Put the clocks used for the DPLL setup
  clk: ti: omap5: Put the clocks used for the DPLL setup

 drivers/clk/ti/clk-2xxx.c | 18 ++++++++++++++----
 drivers/clk/ti/clk-33xx.c |  5 +++++
 drivers/clk/ti/clk-3xxx.c | 21 +++++++++++++++++----
 drivers/clk/ti/clk-43xx.c |  2 ++
 drivers/clk/ti/clk-44xx.c |  5 +++++
 drivers/clk/ti/clk-54xx.c | 10 ++++++++++
 6 files changed, 53 insertions(+), 8 deletions(-)


base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
-- 
2.56.1

