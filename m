Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797807529;
	b=bnUXy9NALLErzBZm+D1Sy8OMCpC2qmHvipG8qT1H+9QlTe15DOqIWuHsTlQ3R/IdWybd
	 b7pO9a997GhT6c2qlXekbuTzZOezf1ZIQiDGhmb+9xKkK2sPgV2bMElawRevpxlc9egn3
	 GvOv4M9yiqg6XegxCnmshTvg9vLXC6ab3pgP7XS48vABjlxAsSqqis4TgO7RFrnrwpBOo
	 b6EfvfHYBG4ilnNfKeppID8NvHYNXvfig8QZXEcDjj1uNOhEn5GoTf4qB69eDHqfd9B/A
	 JztU0qOfgL7NGd8FkNt/FqORu8juqcETjz47vrP4XkvOFfkbxEphjmA96nNoRDHu8yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797807529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uVdPPcPMK5lgLwFqdz2OlsY9peLs3D8PSvK7RM94InA=;
	b=2tFcdQg3xAolh208Ms7M+Z6P6IrFrv57OWCAxCuzf6Spyj/WqA1/V5RcmDWQw2/297Gd
	 +z+cnrdXC6JqWs6LwZwvjoGCXQ8DKr3p0dGwclna+IYSU1ec7/zJEodJHURS/H32WYOQx
	 nVSq0dD1uae+fqBcEhY0HxnJr+O8pCy8hQeMSUker6W02ybGehBpVfti73T52TacXjVWq
	 lmSoleDPQBLT26JIOFSKw07X8feh8IBOeh+CbGi4OivZ8rLDq7Kg5IsqfL1Pn2S3sdvaw
	 u4GUdrsht5/Xx0d4iomcv7eTZIVBHO7I6iHRlizbfbnGoIp8tZBq7/jk4LBHlmI8ukA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEzXDUmR;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 247F2606A31A
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 22:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 247F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEzXDUmR
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso809438a91.2
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 14:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797807528; x=1798412328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uVdPPcPMK5lgLwFqdz2OlsY9peLs3D8PSvK7RM94InA=;
        b=fEzXDUmR0hGzjKLQ39TZtNAQo+OQPlhXsAOKshivH79OjtP4Ouz8mW1c0eERGcQ8zq
         G/Fa5gMvx40tW8m2GS62IQWUXIY6kGV305DtizQFi3D8/iLjf08h6r9rVkqQ/v3Ebzh4
         bbP9ODuLY1jLL/WH48eshCsggMFYdxJgPab+0O36DEyCDKfnAe5U9yXAj4/T5A0ZhHIy
         VWe1GRXKNN6uiqTb73PQdbc2yRUCKm5tmu+zC+RevxL2yq4TkVtbN87EPOLeFOU8qAE6
         gt8obirEtfEO1ZoyTx9Froke88PyRyJ4iobMm3YL+LeOj9y44iKDSkn+WjYpJhcpGVbP
         Rwdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797807528; x=1798412328;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uVdPPcPMK5lgLwFqdz2OlsY9peLs3D8PSvK7RM94InA=;
        b=QNFRfczTatiXhJm0HYHpcxg3vqkwjSRHtOgexgDb1Z20ImL3zsxwWyHHiDBlEIMEqH
         LIHiBOf9CjNvTTcyUGZwtC8ahteOLN6Sp7gGdqa91xbdw5BEJUsxbpuF5RekodQTc23a
         0f4qVejbdG2UAjyDmG5C8alZyA/EFFRi7anXHAzxokU5vgKxtwDvr2weMCRVVdRQxe68
         xsUrp35YZctyniAxRjcpX4MEBJY5MziT//xV1tKnxSKiurLvaxBenyEanJrEOo9oBBeE
         EkdWzjYT7ZpqEk/lDp6zUxsF0UT7K7sxbOKR4TAnEqshdvrY+2ICuPoFlwziVS2ZADU3
         XmQg==
X-Forwarded-Encrypted: i=1; AL+hErF7c9yjySps5EfNE+hIYmPbKIZ1a09uSIDZhx5wM3N865anLP9P6BGtogq88wYEcqJZh5C2tIrhlC4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPJg6HBf3dfGgvypKUhQ8I2miYcszZ3F0BvY908s1IS+lZcJJw
	F32/PkEwT7yNGYpOX5SPt1BjJtnb8VxzAq0GmhaeQzG3fv5vMmczSBc5pdo6Ug==
X-Gm-Gg: AZFdTZenlgDpWhOOji4TQYiJL7I+084RoOM4PfwHNL4Da3lPfMO0PQBtuLshB51CVuE
	xM87EjkOwBBiXv5b0XXbt9RmiH1YOf7IpjaEdvnP3yEYADfO8S6JhJR+MrRyc+IZCHdmHDSpFAB
	Rx0LKDJ08KN/my429MQ3oWRBfXpHrSy2sUS/uJ5mpdSIsNzCUDQIu4q8HBZGk57ynbqV+ciEOB9
	6q1AiNHkuY1OX3Sev4j6avULdS1aQhhJ7HEjDVDzfMqwX0AD4tKpeQqkojbOQr5XeMv/27FC7LD
	Yqgiw5gNO1Kgk7LWjP8tQmTtuE+Jzi0Oit4uyr3qg7pF1lVwVpw+fOFrzJ+pUwtN2IXX/TwZNAd
	MD0TrQTuzuXG1dt2TyyDgm+baGeWxyX/BbPvVkTLKXXLsklzfmCmyoPXXOWuHISaHi4q4CHT5Wq
	eZdoF3rZjqZaDvpr2MKGVKsUpBBF0A+5QN2p7P9yACEre8Lb3rpq7xyKmIrNnqdUrqhoTIpnEjC
	kD721Jeu6dNMuxgf99+OLkIl73CJV8A9kve1LS3FFJont9NtIYY+FJrqBSoFyEAy0gde4vqgU08
	+oAoND0ZCVImFXreL29+MVwwfwrlw+LyYA+WNlgLmLS6shuv55i91FS7qCZhvhLwXlq1Jj5w7hJ
	jDPmVetnkvolECtNJEtHufiPatnUoWsZ3uGA6hMlSApHWQGvw2AqBz5Eq7XnRCuRXMibjGmpQJY
	JOLTD4vjh0cimFpec0CO4ypy7OVCXJRgzoD+I0tJVtU3Wg+yzPOIpKmnI8h+o=
X-Received: by 2002:a17:90b:3c08:b0:3b9:bf9e:f62c with SMTP id 98e67ed59e1d1-3b9bf9ef66fmr3568899a91.11.1797807528455;
        Sun, 20 Dec 2026 14:58:48 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm2806949a91.4.2026.12.20.14.58.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:58:47 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 0/4] clk: mvebu: fix error handling in the legacy clock drivers
Date: Sun, 20 Dec 2026 14:58:35 -0800
Message-ID: <20261220225839.275525-1-rosenp@gmail.com>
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

These fix error handling in the mvebu CLK_OF_DECLARE() clock drivers,
found while reviewing them against the clk maintainers' review
guidelines.

Patch 1 stops the gating clock lookup from dereferencing the error
pointer of a gate that failed to register.

Patches 2 and 3 fix the Armada XP CPU clock provider. It is registered
with MAX_CPU clocks although only the possible CPUs have one, and its
error path frees clocks that are still registered.

Patch 4 guards the core divider and CPU clock .recalc_rate() callbacks
against a zero ratio field.

None of these paths are hit on working hardware: patches 1 and 3 only
change init failure paths, patch 2 a lookup that no in-tree consumer
makes, and patch 4 a register value the hardware does not use. The
series is compile-tested with W=1 (ARM, clang).

An AI coding assistant (Claude Code, Claude Opus 5.5) was used to
review the drivers, write the patches and draft the commit messages and
this cover letter.

Rosen Penev (4):
  clk: mvebu: skip unregistered gates in the gating clock lookup
  clk: mvebu: size the CPU clock provider by the possible CPUs
  clk: mvebu: unregister the CPU clocks before freeing them on error
  clk: mvebu: don't divide by a zero ratio in recalc_rate

 drivers/clk/mvebu/clk-corediv.c |  5 +++++
 drivers/clk/mvebu/clk-cpu.c     | 13 ++++++++++---
 drivers/clk/mvebu/common.c      |  9 +++++++--
 3 files changed, 22 insertions(+), 5 deletions(-)


base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
-- 
2.56.1

