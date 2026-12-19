Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680008;
	b=PdD7wg4c6OFxSvdA+zeQNUuy9meVK9eVzs4asyotI3B+lCYm3wZcQGKbaU9TqO7nJVia
	 YYAWyb1fombrF4rWTlY7LvwJyBeQgy2uROwM0JFQHrM3HFnf6RrkKyCu83HY+8gUwJCY6
	 TBVlMHcFjjSbO6OROEGthEUEprbZr6KW6uq8bjwj53QhwcmZmf4PhsddRSCSZiv3L1kKZ
	 xr+48EmEIbnwOuIyCHX8cm6PgyWxBo76LVCKK+3/1iQ2H1GNf37sm/K3HidCPTQPHxJFK
	 akjvs0DDYYa2Z5gsEaMpCRGrDy3zQVajM3UiIYHsV/64c0edE85GXlPMlsiStSPcoqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680008;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=T7T/5km8GBK/00Eqqorf8WKGAaR4yz8ycn3oMlcDPw0=;
	b=fqkN6zBX6khvTJ64WQAqGYBjs5l5qbMaxRnqL1ONMuqaHkG+zY6ogbQ3FgUhjvt+MJHM
	 dkvbIakMh/w4Ysf6RiX1ByfB+etAwJ6ugcMEFFp1++3cmjyDM1qvP/ZDAPrPeI9HG/W/j
	 dCJXydIUvh4JBWV13ZgYY1H8+XdZv5ddcII5xth61ODMgRSuy0FkJCfbiwcgnWBIINz+F
	 FtoHHssCNSvs0qxveLpxMTr0auQYGaRSLddoA2KTKa1reR/5aeH7c9sBZCxz0l7kqxPFf
	 3UjLMoavRsaXWAV5LxBN2yrvM3OPY2v6mZw8ZXyP5tqApguc4Ddqu3p22jC5nymGL5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=iqJdSHSN;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A791606A32F;
	Sat, 19 Dec 2026 11:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A791606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=iqJdSHSN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680124;
	bh=T7T/5km8GBK/00Eqqorf8WKGAaR4yz8ycn3oMlcDPw0=;
	h=From:To:Cc:Subject:Date:From;
	b=iqJdSHSNG69KxkaOrVCRma/Fp18Nv0YmC5jQRH+d48KpO4cKkk0yxLXHi23Wlu/yz
	 eN5oy2pZCJZFXsEpJq8IeFWcWRG6352dj377PJY5wxEoSBNLYDM39lgNxrJUuyApYJ
	 wa1u7WTQZLAMKgRTI1ROVY2L647C1E9IBkus9dxB+FqFS46c7O7FJTcyCzsXhIVdk3
	 UE2/guXhHSOtW1vndWdpmZuoY471sddY2FDPgWOGKRmEyDVWekk6+3TJYiddBmndp1
	 l+bUIc3peJ8mAXdRVHr/iX2wfqFTO6dzMgfsyB6kYML6/PK4KarteKnpm1xSV6Msjb
	 hVh+do0rCY6PQ==
From: Jelly Jia <Jelly.Jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	tglx@kernel.org
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jelly.Jia@cixtech.com,
	linux-clk@vger.kernel.org,
	joakim.zhang@cixtech.com,
	radu@rendec.net
Subject: [PATCH v6 0/6] soc: cix: Add the Sky1 AUDSS DMA-350 interrupt path
Date: Sat, 19 Dec 2026 19:33:13 +0800
Message-ID: <20261219113319.2901444-1-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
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

Hello,

This series adds the CIX Sky1 AUDSS DMA-350 interrupt path through the
audio subsystem CRU and restricts DMA channel registration using the
optional dma-channel-mask property. No audio client drivers are added.

It depends on the companion v9 series, "dmaengine: arm-dma350: Add slave
support and Sky1 integration". Apply that series first.

The CRU gates eight DMA channel inputs onto a shared GIC interrupt.
Implement the irqchip as an auxiliary driver under drivers/irqchip/,
following the existing reset auxiliary device pattern. It shares the
parent regmap and the same CRU DT node; no new hardware node is needed.
The existing reset driver is unchanged.

INFO_AP_IRQC contains per-channel interrupt enables, not pending status.
Dispatch enabled children and let their DMA handlers check the actual
status. Level flow handling with IRQ_IS_POLLED retains masking for
disabled and oneshot-threaded children without spurious-IRQ accounting
for the expected IRQ_NONE returns.

The parent interrupt uses a regular non-threaded IRQ handler, allowing
disable_irq() and free_irq() to synchronize with an in-flight handler.
The domain's init callback sets the IRQ child as its PM device and
requests the parent IRQ before publication. Its PM callbacks quiesce the
parent IRQ around parent CRU power transitions, with noirq ordering for
system sleep. Shared clock, reset and register context remain with the
CRU driver. On removal, the domain's exit callback frees the parent IRQ
before disposing child mappings, then the core removes the domain.

Changes since v5:
- Replace the removable chained handler with a regular IRQF_NO_THREAD
  parent action, requested from the domain init callback after the child
  domain is ready but before it is published. Failed requests never
  expose the domain to consumers.
- Use normal IRQ-core handler tracking for suspend and teardown.
  The domain exit callback completes free_irq() before disposing child
  mappings, retaining the unpowered teardown protection.
- Drop chained-handler and IRQ_DISABLE_UNLAZY bookkeeping.
- Clarify the gate-enable register and retain the requested-child module
  references without claiming they protect all mapping lifetimes.
- Apply Thomas's struct alignment and one-line unmask formatting.
- Collect Brian's Reviewed-by on the unchanged two CLK patches.

Previous version:
https://lore.kernel.org/all/20261120053529.371923-1-Jelly.Jia@cixtech.com/

Jelly Jia (6):
  dt-bindings: soc: cix: Describe the Sky1 AUDSS DMA IRQ controller
  irqchip: Add the Sky1 AUDSS auxiliary interrupt controller
  clk: cix: Preserve Sky1 AUDSS interrupt and reset context
  clk: cix: Register the Sky1 AUDSS IRQ auxiliary device
  dt-bindings: dma: arm,dma-350: Document dma-channel-mask
  dmaengine: arm-dma350: Honour dma-channel-mask

 .../devicetree/bindings/dma/arm,dma-350.yaml  |   3 +
 .../bindings/soc/cix/cix,sky1-audss-cru.yaml  |  31 +-
 MAINTAINERS                                   |   1 +
 drivers/clk/cix/clk-sky1-audss.c              |  49 ++-
 drivers/dma/arm-dma350.c                      |  16 +-
 drivers/irqchip/Kconfig                       |  16 +
 drivers/irqchip/Makefile                      |   1 +
 drivers/irqchip/irq-sky1-audss.c              | 281 ++++++++++++++++++
 8 files changed, 389 insertions(+), 9 deletions(-)
 create mode 100644 drivers/irqchip/irq-sky1-audss.c


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
prerequisite-patch-id: d19a15bf5a6aed8ab078eab07594dbdfd81bbcaf
prerequisite-patch-id: aad1bc3c30a4825048143a3e0395e696201548e9
prerequisite-patch-id: 2e9d1a314d10e25bcd4e2285b36471200a9f17e6
prerequisite-patch-id: cf5b4f0b15f7e217ded422fa78c169653004d70b
prerequisite-patch-id: 605f858ce360c5ed803d86313418bf51ea1c412a
prerequisite-patch-id: f9f40872b004a62f7df69607a1e27f0c2400c9f9
prerequisite-patch-id: 16f5ca5be725c58b33a32c7d79f9620dfbc9fb1b
prerequisite-patch-id: 35a131120417085bead01cd84fe7ef2830057b63
prerequisite-patch-id: f966319777627fd51add1c4383b174c472b3c18d
prerequisite-patch-id: 7fad1a8ed3e6ea6c8d36f87f40ad673838c64900
prerequisite-patch-id: 573e6337b7f73118f81d5e594d55613331e97e97
prerequisite-patch-id: a3ef2f6535d9a5bb48895b8568a6c736a1d25efa
prerequisite-patch-id: dc25252b6e71a166c0e5a802a380bb4edf1bb757
prerequisite-patch-id: 62385082b538a0f354f44a70c2c251771238e047
prerequisite-patch-id: 446cb4e8d81df316f1a752fdb34dc1feb5ea7768
-- 
2.54.0

