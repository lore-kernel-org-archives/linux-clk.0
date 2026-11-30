Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062386;
	b=Cq1DejmLiIpLqmBzvxRUysnISrtR4m/70a35VgjfL6ZCy5Be3AEYTKelNMPAlwYFLcZF
	 XwTfyr0ICH/nW+HApYF5vHLZFIVrmD80FW2TZm0vDPWDnJ9aJetfQxwZZ4oTLhWRtdyay
	 YAWfIuIzdjwmyc9HxNW5bS18yfSdo96HFDL5xgsiOc8pZVYtDfJIoG0xAtKIUa+4eUtwV
	 ZP79iYK5yoY5JlZduNxDVuqPOIyybEtK8NOgnuIGT/1YDyuH23YAdHUQQ695Ic78oJFw8
	 796/O3AEAfUo2Q2g86lK98mCcTnJGDnZkVciCZTt1iM48KgGXv7e/xMjtvv2UUQc5xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yRMvcT55qpHLyD6UviEjW0Nxvon9BiSnKWA1bF2az2Y=;
	b=XB5+Nq9yv+Jh4XPpLf1miBQoFj3EBeUJsjrQCPW9P2u02Pl9lSZLU02FnwvdERLZMOno
	 5bPtIndWq/nG0o319O4uKz6daMAohvd69tUgB7obMO28u3U0Dkq0gJNbbNUSFUe+5RjfB
	 3TBJRmhuU7BQzeWIjyjAd9lWoRdh4ijRgZSKTaxnO8TMWY1BkoTgrWY5tF9ANeJdRFKdN
	 jf1W2ZtLCIIzO0PuoaUkVJpqQNYyIHCeCRZjcDNzMSJ8/O0RZypuqPkMHTi+ohB1pfPd/
	 oA/QM+hnfBGGwA+ldmr0ylVATgXZxKfOgY2hI6DmAGOn/Flswfc2auxMpo6fZ+S+kQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DC+SnVFt;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5634C606A330
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 18:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5634C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DC+SnVFt
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso99880425e9.0
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 10:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062384; x=1796667184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yRMvcT55qpHLyD6UviEjW0Nxvon9BiSnKWA1bF2az2Y=;
        b=DC+SnVFtb/f3RqkKRSJW1imlu09sI6PXHb9y/iJIODGd8NlR6sKoRYBjzRQVlVfpuu
         4Q7NDZHE82YPoUipmkNwQF2Vl2RrOUDwT9P+M7HVhvS5kGexmovLjZRui0FQzNIbj0Y7
         o2sevOttb3J6KCwgwLnmObi/TiMbhC7sYKKij9NKLBEuFEsWHhglovJLXZG1JOcGzW2i
         UWh8PvBopnYorSlduH5CFCPFD/JZHlbVh19b4I1U4KPHeMhH+I52q8KNF+/jpue0evqU
         +UO+UGv1hv10EkbBr4NwVxmG4UFc7rnc1wEFAvu/f6+Bs3I+ROWjOffywJYT0rwxpVb2
         itDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062384; x=1796667184;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yRMvcT55qpHLyD6UviEjW0Nxvon9BiSnKWA1bF2az2Y=;
        b=199JwlN8yGOdkJW4CkC5+oMzREysOpsqI/Fw+aXzQDzPTrN5hA+gnh1lqSu+XPvhUE
         nTRZ9XlGEcWycFMf9xmC21O01TQXMjDJZv85yrS2X//rOztxeAkYW/HF2xBaoDamPh1Z
         qWRUEx5bPPtn5dXytJK1jQzco7YWmvVU1Ow5D7+QpUFEp8LBhxY/J4BZyMO20WM+YI1Z
         SronHuXBU4kK52CW/cpYaLkFkVhxmW48EYPeDm3eWP4gZxNTSeE4pT8Uq/vS3pfXu3r5
         YPl2ViJfLd8j2W7yLROflfgtEt56Mikx3iwecM/ZFpBs3C098FZWnbpazWPeDP6Y7swH
         BTxQ==
X-Forwarded-Encrypted: i=1; AL+hErHdnCS9Z+WzUjoCW5HjBR0WhAR4gchncBlbxc07Pi+L5QByLudqqKgWsHXcdnZCh+inBor/mouYRZQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EwYvyS2ziLndTXLt9m4bb1mNBbL/EiQqN5uVeigv7DHijqegh
	aYR9hnbHA/DkGCkP0DaZld06PLeVDPKBbLt+MNKxdC8Y9tk7+YSIG9tm
X-Gm-Gg: AZFdTZf203lzOLfP6HXM8+IgqzVG9qbJBAouR1STs6OtoSOHm8BiLMKgpTciYgQXOVO
	0nI14y995QQ53kF5F0SEThFU0bCD2WjcwpyTGyugKzmMRtT7j9IU3GMbOhIFcPfTD5JbqaW0PLO
	9wRoDja3NgbnCxme0HWOROPbwPBypoCM5yQssCQFWdeRdHwY7SS4uH0gZ/cTQbWWlswC+mP9wf1
	Yj9/+HgRchSxxOMuGwucdwmUECw+ZwGbyTqRNqQWc5scevIXcApMiF+u9s8JWWJdKOId4ttCiaQ
	cTZOBDMGTtNOQUVa1RVAKgNkKX6FdXOR8ZnnZ3VbTVFRKmqUhTOI78AyiwJ0ew7FfvtK8Q5s0wQ
	21VI35vpFuHjAj7wPMc8IQA/hcL8f6ogHTSnTYZoq+24AnodG/zgt39sNFgst38HJgGNOwmPpph
	a4E8kD7dTVOqdiZrgjrWMfrmpnFI1brGJw77YDmKNYxsBkx5kzorltr3vrX5lk1uAjW+YjUro1u
	Nj/nJk6D8/f8Z5zguVVq1OZG4k2ZD8R4i/OGyUq/A1nNWeuYBUDFFubLLQ9cK/w1GjNIooGt0W2
	0llSnBvJQ4XpjbUHsZa5YcqDwPzZTXo6TCFhAOMg3xubrvnw+4HRS5kncQ2rw/6PVSSGCtR5nq3
	ftFMqLdxuryBfAbzFuiEZH5+qBu1dJXvtkQ==
X-Received: by 2002:a05:600c:4f10:b0:4bb:60bd:5398 with SMTP id 5b1f17b1804b1-4bb88804d35mr782517045e9.10.1796062383420;
        Mon, 30 Nov 2026 10:13:03 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm881685715e9.12.2026.11.30.10.13.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:13:02 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Felix Fietkau <nbd@nbd.name>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH v17 0/8] clk: add support for Airoha AN7583 clock
Date: Mon, 30 Nov 2026 19:12:45 +0100
Message-ID: <20261130181255.693022-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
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

This small series introduce some cleanup and support for
clock and reset of Airoha AN7583.

The implementation is similar to EN7581 but AN7583 introduce
new reset and more clock divisor support.

Changes v17:
- Check return value of en7581_register_clocks

Changes v16:
- Add num_base_clk extra variable
- Add .set_rate patch
- Use dev_err instead of pr_err
- Use dev_dbg in hot path
- Better organize patch order

Changes v15:
- Fix num_clocks with new implementation for AN7583

Changes v14:
- Fix wrong definition for chip-scu
- Use scoped guard and guard API in reset
- Rework for better num_clocks handling
- Address some forma impovement suggested by Brian

Changes v13:
- Use guard API
- Drop spinlock on read operation
- Use enabled/disabled now that they don't sleep anymore
- Rebase on top of linux-next

Changes v12:
- Fix dereference on pcie early unprepare

Changes v11:
- Move to global spinlock
- Move pci ops to sleepable prepare/unprepare

Changes v10:
- Fix whitespace in include patch
- Add reset and phy cell as required
- Add additional patch for devm variant
- Add additional patch for lock for clock and reset access

Changes v9:
- Fix compilation error for priv (again) (this time fixed)

Changes v8:
- Add ACK tag by Connor
- Fix missing priv->base assign

Changes v7:
- Add further info for DT patch
- Add serdes selection support
- Rebase on top of linux-next
  Link: https://lore.kernel.org/all/20261009070725.13196-1-ansuelsmth@gmail.com/

Changes v6:
- Address bot suggestion for DT patch
- Add further information on chip-scu phandle
- Add dedicated PERSTOUT reset and PCIE_HB reset
  Link: https://lore.kernel.org/all/20260819221458.30040-1-ansuelsmth@gmail.com/

Changes v5:
- Rebase on top of linux-next
- Drop even more patch to reduce patch delta
- Make chip-scu specific to AN7583
  Link: https://lore.kernel.org/all/20260528190000.9164-1-ansuelsmth@gmail.com

Changes v4:
- Add review tag for DT patch
- Fix clock patch to use en7581-chip-scu compatible
- Drop PCIE SCU SSR write

Changes v3:
- Drop .set_rate patch (will be proposed later)
- Drop chip-scu binding and related patch
  Link: https://lore.kernel.org/all/20251106195935.1767696-1-ansuelsmth@gmail.com

Changes v2:
- Add .set_rate support
- Rework DT to EN7581 implementation (clock driver is parent)
- Add additional cleanup patch
- Merge binding with schema patch
- Add chip_scu phandle

Christian Marangi (8):
  dt-bindings: clock: airoha: Document support for AN7583 clock
  clk: en7523: use devm variant for clk_hw_register and fixed clock
  clk: en7523: don't call PCI clk OPs for early unprepare
  clk: en7523: protect concurrent access to reset and PCI register
  clk: en7523: convert to full clk_hw implementation for en7581
  clk: en7523: add support for .set_rate for en7581
  clk: en7523: generalize register clocks function
  clk: en7523: add support for Airoha AN7583 clock

 .../bindings/clock/airoha,en7523-scu.yaml     |  26 +
 drivers/clk/clk-en7523.c                      | 808 ++++++++++++++++--
 include/dt-bindings/clock/en7523-clk.h        |   3 +
 .../dt-bindings/reset/airoha,an7583-reset.h   |  65 ++
 4 files changed, 810 insertions(+), 92 deletions(-)
 create mode 100644 include/dt-bindings/reset/airoha,an7583-reset.h

-- 
2.55.0

