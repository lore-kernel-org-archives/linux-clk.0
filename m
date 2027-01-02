Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798855594;
	b=ofrKCpbO+km2OI07fV4TM+8uwTQT87m86dhzTairY26MNdpWbFsuZYHJjZphmxgTa80i
	 heGH307ZC8nWcR/a/6ydE8Q/WuI1i7ct2NKq7KzCqcbC21wgD2MsI3eUS9UkQfnmHnkWn
	 ZTvt22pw8yDuvF9Irvt/wHBryjIRzO+zldS3NmQ+i0KEYYDPymoa7dve1SrL6QMJ3dR9v
	 SjBlRA/Sfp5sTaNa/7BMLPOjJ48YPgKZVQsaXlon/MqZiT3LXYmuveSR7/eaRpKLQQ7gZ
	 BuIVJ6aEmpYwUFdlpesBtmLN6n/npYD92ZqHOvBf73Wcve1o2lfQWa6eqDpvHHFnVzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798855594;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=GTT8VYrHUJc28bn9GzoQs0uhfN9YIhiKhYGsPCr0qp8=;
	b=2H6aNywFGaldJw7sfSocREzpOdGL24ISSrlkrwbR/QX/mzcIXRlxO8U7RK44VazRB1wv
	 3ifHNzu9XRofqa+q32jUQ9gKtAvCuisFiXO0+bY1ySUuBGImFChS6Y2zCKgYK8XHnzAYJ
	 wK7vEUbqJPSlcwbZzXOM4htr9LmkQZwvRaeXE3akf3lWF9ORpxYJWnUbmSnELjbV+WTpq
	 WDoBDEVjoGwZ6dUdeYjmlNuH6Q/nhiDw5JI2rOJEnFQS/IATWvHCOdQtRCsvhPVlJjyzm
	 rTpEttBAKX7KOwR8TOME0BP+CUDzxLkXAfnE/95hbTzvowNn7hKbEVkaKSpMWLj0D9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExRAiQvE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA8F7606A31F;
	Sat,  2 Jan 2027 02:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExRAiQvE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798855594;
	b=NZtJ3vbSYtVleMoZjmA/L7qtoe0+30FQOU7BfETca+VP3YQgLbPrXX8mwiG++jjGdPln
	 uioj1CuuwPcA1t9UiWnf2AMFOGvyZOAfPZ2mRxbiVqve8ELx9FnqAhWRtDlCxwRf1Mtju
	 3M9HO8788YbT65mazCIhnOEL7zpJdRbuuyTpl+DbS0DXxtQ5MRuhKPAPbxx04zrPNE6l4
	 IUFrYBv4L9Si2N+A1NYFnPKxRfc+C/zTD7S8D6IUCoFkrADdjR+ZsERibtPE3B1JgEDz6
	 uX7ySiRR8pM8n11gdhky/q52zCwxcTDvVoGsSrhooxqTWXiaLFejgzcpRE2I9X/IoTA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798855594;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=GTT8VYrHUJc28bn9GzoQs0uhfN9YIhiKhYGsPCr0qp8=;
	b=BR1dlm7qhm8n6Lfr9sqwo/gXN53ZAUpuypyQEfGr7jLtuENwyZUIKItNZePgHo0xeYiK
	 wakL46LCVmsaWhCKB+idfVaPHsVdet7OGp7Xy8vk2bnthfS1L9ZFpC0Ej8z+/caoxkQzJ
	 WUMSdiU0XSXck7PH1CeP4S+d8jhqyl+lyxiDISJTRpO1N4xFQ63+pTBoWdx5bnwQxR/GA
	 6R6+SKmt7NorBXJvKFCWD9q4VV0Y2yeqyrV8YrFp/lfLjeYEkt3F5wQBOUwZbes9QQRof
	 B+z3bGp7owIzW4GWZvmjQOgloA/SGWaAmF3fgFI1MqZH0rSuGL7Vv+uE8AEcpsnNa0w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 157B31F000C4;
	Sat,  2 Jan 2027 02:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798855594;
	bh=GTT8VYrHUJc28bn9GzoQs0uhfN9YIhiKhYGsPCr0qp8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ExRAiQvElwizr+8tEZ7oDGjYZn2oCgx+qGgCdkI26XXy57/oh99aurxU0buoJqyYH
	 EbWuRAZ7qJz939a0Zw8fy1teQAvdkhy3X5oNb4blYTjthIClPnOFfuMb4Shk1z8q7U
	 3qD0mKemFzeiBVIeCZH6sygIb0YZmj5esPQL9g3XNwmRnG+w+hbhx48+KrqMcVuZP0
	 RlGOhe24EOiQFSd0k4li4bzUzP0OC9cH5ly5Ozf6JkZqJ8Ao20ewCeHB5Va2X3bYUl
	 rohRAiVCTo7dZO7m7ZPF6QwbB3/bkXYDPefZ32e0sVuCH+Jn+h4FlhOJfOaGWtWk6R
	 IKBTzYNO5LGxg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 67799593DE;
	Sat,  2 Jan 2027 02:06:33 +0000 (UTC)
From: Liu Yufei via B4 Relay <devnull+lyf98405.gmail.com@kernel.org>
Subject: [PATCH 0/4] ARM: hisi: Add initial HiSilicon Hi3516CV610 SoC and
 CRG support
Date: Sat, 02 Jan 2027 10:06:31 +0800
Message-Id: <20270102-b4-hi3516cv610-soc-v1-0-266fddf12163@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAKdbOGsC/yWMQQ7CIBBFr9LM2kmAWpp4FeMChlHGBTVMbUya3
 l3Q5fv57+2gXIUVLsMOlTdRWUoDexqAcigPRkmNwRk3G2scxjNmGSfrafPWoC6EY7Ihkp9Smj0
 08VX5Lp9f9Hr7s77jk2ntpf6IQRljDYVyn9KqcBxfixbsW4wAAAA=
X-Change-ID: 20270102-b4-hi3516cv610-soc-3d1abc65dd76
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Wei Xu <xuwei5@hisilicon.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Liu Yufei <lyf98405@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798855591; l=3159;
 i=lyf98405@gmail.com; s=20261028; h=from:subject:message-id;
 bh=w/CvyHtlMibMSggZbNkspq9n9hXfUiIPMBwb46cpcdw=;
 b=GuwShIjPpq48AjHQtnUkHqNqTIWcnFtLSGrNqHbmaVpDKCnBjJQ/2IOkE7o/MIIpxUjTLGBv8
 HLpNvMrKWyPDazTwqQ5SmPPrOxMb5GG8Ugc8CxtZBjhLuYgk4O7H8VG
X-Developer-Key: i=lyf98405@gmail.com; a=ed25519;
 pk=lc+pS6pGKgsSIrWd9Plh5gs4dnZRQT6qkyv+hvAy7hs=
X-Endpoint-Received: by B4 Relay for lyf98405@gmail.com/20261028 with
 auth_id=1873
X-Original-From: Liu Yufei <lyf98405@gmail.com>
Reply-To: lyf98405@gmail.com

This series adds initial minimal support for the HiSilicon Hi3516CV610
SoC (dual-core ARMv7 Cortex-A7) and its DEMB evaluation board, together
with the Clock and Reset Generator (CRG) bindings and driver:

  1. Document the Hi3516CV610 SoC and DEMB board compatibles.
  2. Add Devicetree binding schema and clock/reset ID header for the
     Hi3516CV610 CRG.
  3. Add the Hi3516CV610 CRG clock and reset controller driver.
  4. Add minimal SoC (.dtsi) and DEMB board (.dts) Devicetree files
     enabling CPU0, GIC, ARM architected timer, CRG, pinmux, and PL011
     UART0 console.

Only CPU0 is enabled in this initial series; SMP bring-up for CPU1
requires dedicated smp_ops (since the SoC does not use PSCI) and will be
added in a follow-up series.

Patches 2 and 3 supersede the earlier standalone clock v2 series [1] and
are now submitted together with the minimal SoC/board Devicetree as
requested during the Hi3516CV610 I2C review, so that the SoC DTS and
clock bindings/driver can be reviewed together and the clock binding
header can be shared across trees via an immutable tag if needed.

Changes to the clock patches since standalone clk v2 [1]:
- dt-bindings: drop the osc24m fixed-clock provider node and redundant
  soc wrapper from the example (Conor Dooley, sashiko-bot).
- dt-bindings: order #clock-cells before clocks in properties, required,
  and example for dt-check-style --mode=strict.
- clk driver: no code changes since clk v2.

Tested on a HiSilicon Hi3516CV610 DEMB board booting Linux 7.3 via
vendor U-Boot FIT image + BusyBox initramfs:
- Boots cleanly to PL011 UART0 console (ttyAMA0) on Generic DT machine.
- Verified CRG clock tree in /sys/kernel/debug/clk/clk_summary,
  pinctrl-single probe, GIC/arch_timer/UART interrupts.
- Verified dt_binding_check, dtbs_check, and W=1 dtb build with zero
  warnings.

Public TRM (SoC User Guide, currently in Chinese):
https://gitcode.com/HiSpark/Hi3516CV610/tree/main/docs/zh-CN/overall-architecture

[1] https://lore.kernel.org/all/20261217-b4-hi3516cv610-clk-v2-0-f51053c3d8b1@gmail.com/

---
Liu Yufei (4):
      dt-bindings: arm: hisilicon: Document Hi3516CV610 SoC and DEMB board
      dt-bindings: clock: hisilicon: Add Hi3516CV610 CRG
      clk: hisilicon: Add Hi3516CV610 CRG driver
      ARM: dts: hisilicon: Add Hi3516CV610 SoC and DEMB board

 .../bindings/arm/hisilicon/hisilicon.yaml          |   5 +
 .../clock/hisilicon,hi3516cv610-clock.yaml         |  54 +++
 arch/arm/boot/dts/hisilicon/Makefile               |   1 +
 arch/arm/boot/dts/hisilicon/hi3516cv610-demb.dts   |  30 ++
 arch/arm/boot/dts/hisilicon/hi3516cv610.dtsi       |  90 ++++
 drivers/clk/hisilicon/Kconfig                      |  12 +
 drivers/clk/hisilicon/Makefile                     |   1 +
 drivers/clk/hisilicon/clk-hi3516cv610.c            | 458 +++++++++++++++++++++
 include/dt-bindings/clock/hi3516cv610-clock.h      |  84 ++++
 9 files changed, 735 insertions(+)
---
base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
change-id: 20270102-b4-hi3516cv610-soc-3d1abc65dd76

Best regards,
--  
Liu Yufei <lyf98405@gmail.com>


