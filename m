Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975102;
	b=cqF24urIzrV+HasSWoAImT7dEuFBQV3tr2IETmgrV0p3mCLG7Wwnq/dZ1p2+lH6Aah+t
	 EFO3sEC+r9edHwqhDnDvet71PPIVKbK0PE9MKBXl6ZlgoYFLSCECmvFtqBVNOcsG07fu2
	 QywyODZTu26FFFTzlWCpm3R9Rbm+THRPHMq5RcFzhBpUMPZa6wsrFddb8Vhul4kzJx9a1
	 LxMhC3KMYSbN3Li1pBX91KUXAecypAcT49x5meEbcuCSIOhwh1SCOrFjYx4v9/hhraevG
	 MxUPvcXYt0CnP/QDQsnRc4t3uhKgf+1xzR5J0gChDVHserEWUQuJSmID9WDmaaYjjyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975102;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DyUSgQg+y+xqtcBTVJjeh0VFrFQaspzlk10c9vPUBO0=;
	b=O7ubiKnKeiILLVLSZ4RPQsbwlrAl8VzK2AmGSExtFnJ1Zj7ODGR/0PNW8RXDwf93eKtc
	 EjckGyhvaossMib9KfLm/9WasOsvo40LAU8c+zP7gbh81ZETCShl53yzaJb6CXzLYOIoR
	 smpvoaXNRhst0ysDaUvbLhKWYjlwmKffJbfnzibBFz1wSbVA38l8ul2sH0W9T4lzFNKnQ
	 Y7toC1z8qpli4cmUvbEhN66q9KeoE9xZWVyIjjxklUfPcv002RY6PolWLij+UpnVPy3Ih
	 bd2MFAr8ruCfc+xGAf6Q9pzrlHzCBMzGtzgqwOTUz+JKlyRvDoJ0fBtsOKrMwZOwkIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E532C606A327;
	Fri, 11 Dec 2026 07:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E532C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1402:71fc:9235:72b9:7188:4cc5] (helo=bertha10..)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xbvJB-000iU9-19;
	Fri, 11 Dec 2026 08:44:49 +0100
From: John Crispin <john@phrozen.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Vitaliy Sochnev <sochnev.v.74@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lei.dong@airoha.com,
	Linqi.zhang@airoha.com,
	Rajeev.kumar@airoha.com,
	upstream@airoha.com,
	Weifeng.xu@airoha.com,
	zhengping.zhang@airoha.com
Subject: [PATCH v3 0/6] clk: en7523: add support for Airoha AN7589
Date: Fri, 11 Dec 2026 08:44:38 +0100
Message-Id: <20261211074444.1685895-1-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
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

This adds the clocks and resets of the Airoha AN7589 to the en7523
driver. The SCU is close to the EN7581 one, with wider mux fields,
different base rates, a few new clocks and a third reset bank.

Patches 1 and 2 are the bindings. Patch 3 moves the clock registration
of the AN7583 into a helper and patch 4 is the AN7589 driver side,
which uses it. Patches 5 and 6 are for the MDIO controllers, which sit
inside the SCU register space as children of the clock controller: 5
allows the child nodes and 6 creates the devices. The AN7583 needs the
same.

This is based on clk-pile (25716b8a2178).

Tested on the AN7589 EVB.

Changes in v3:
- new patch 3/6, an7583_register_clocks() holds the steps that the
  AN7583 and the AN7589 share (Brian)
- the AN7589 uses the helper and num_clocks has a comment (4/6, Brian)
- the MDIO child nodes are limited to the AN7583 and AN7589 (5/6,
  Brian). Dropped the Reviewed-by of Rob on this patch as the schema
  changed.
- added the tags of Rob on 1/6 and 2/6
- v2: https://lore.kernel.org/r/20261201193657.3072138-1-john@phrozen.org

Changes in v2:
- rebased on the applied AN7583 series, which made "decouple base clock
  count from clock ID count" obsolete, so that patch is gone
- reworked the reset header, a few names and bits changed
- the AN7589 gets its own rule forbidding #phy-cells
- MDIO2 reset is bit 12, not 13
- dropped the SSTR/PCIC writes at probe
- fixed the commit messages, the chip SCU has the clock source and
  divider registers, not the PCIe ones
- v1: https://lore.kernel.org/r/20261124101220.3888170-1-john@phrozen.org

John Crispin (6):
  dt-bindings: arm: airoha: add AN7589 chip SCU
  dt-bindings: clock: airoha: add AN7589
  clk: en7523: factor out the AN7583 clock registration
  clk: en7523: add support for Airoha AN7589
  dt-bindings: clock: airoha: allow MDIO controllers under the SCU
  clk: en7523: populate SCU child devices

 .../bindings/arm/airoha,en7581-chip-scu.yaml  |   1 +
 .../bindings/clock/airoha,en7523-scu.yaml     |  39 +-
 drivers/clk/clk-en7523.c                      | 366 +++++++++++++++++-
 include/dt-bindings/clock/en7523-clk.h        |   9 +
 .../dt-bindings/reset/airoha,an7589-reset.h   |  88 +++++
 5 files changed, 485 insertions(+), 18 deletions(-)
 create mode 100644 include/dt-bindings/reset/airoha,an7589-reset.h


base-commit: 25716b8a2178093b15071a0989e9c3afbf1e1ece
-- 
2.34.1

