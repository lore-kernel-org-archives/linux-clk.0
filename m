Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247216;
	b=se6H8VR90mVxZRgFkfeQr0iMljAwQDTJ49L0ytPE6y8bOXxZQZQLebicOKvscyzR3ctR
	 zdYmPKfACDtHd9w1VBUJDHGrdYdUqqPy3zYiIUIA4HGOiw0ZMqpFQ8yJ0tcKUGuZKnqiz
	 i/gTIHxjV9Tz/S8SiX2FFPYoQzYdpK7ae/x+3r0OFoHX22AI1FiHcOrWJWvFyl9dgPYMu
	 AOr0IHbab9ovIhPzO1k917Rw3/89gK15pemRQisWs+aH50vLy15Po1TWfNVSyQN/p4yPJ
	 eb9chGNWvMgIOoUd94WBk91rjxZgWhFxuIbD2106rEy8QRCuEAbOrgCw9wb3GdjPMGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247216;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=63YGjAZgpoCwu8J7aPkujb04QFMsRAXogGAmpGWqvbQ=;
	b=NMQFdw2UaiedRh8E96GCuAETtbkafRYjy1LyVY3qAYdXcPaKxhv9aT4crOV8hhOrB7a6
	 IZpj3gTkz30GCPzbUQp7bG9OfU/7uYWgm2LZMCP7sTrILjtogtMvdtY0sgzDgX62L3xbe
	 jVtK2SnC1op3U03a6vSr4YZWHrC6f+ZBZTcirHPM/ry9X9lpQ7JgIszBnNWrSxxyVWvg7
	 DvwT837QfDveeVvTrqyO9lPfddWoTWIFDwW1KzmSUBzpZkKy+57IUmCfce0qNj4JAK4JG
	 bZpGmG9vohWwU7xajzj1H9jrbgtVLf0uxEqgA84rprnANVAx0UrQ00cgluLXeBBO7RA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLXI11Iz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA841606A6A7;
	Mon, 14 Dec 2026 11:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLXI11Iz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797247216;
	b=I0lRqsjYboyT+fcIdmtsTCcPAvDFVOHGP7NfgHXXt1iVBBUojM1HeXZWWOYptsLC0EYj
	 9OyRrycXExHgq+ALoqi5+WcEPHGfCJwHzNI3tQ/sdUgkEgs5UDA9nhsJvvs9PsYai3LUS
	 EFQPwSgtLhX+XH89NJDMPBYmHuopmO2akb7T0XvX4Z4mo1wJnHvzWsbvxaiwVGOmRl3p7
	 cOYyjEPYhkWP5uDbwqTE0uhrx/TkFOxff2JKnGQNld9gGt+Sn0kIc6haqhwq1M2jJMdSO
	 wgojLe0TACpFa8Lh1OzpHO8TPQXAEPqCVoghvhggl3z3yXscoFwbrG6A5eQ21vsVOMA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797247216;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=63YGjAZgpoCwu8J7aPkujb04QFMsRAXogGAmpGWqvbQ=;
	b=ITvvaN2SuwbOS6jrrsyu5I/yPJt88G4Am5TZ2YOpGkJhqvM6pVfdcoCxk9xaoJs6UGiR
	 DmiCxklT60azJLYGIQQjLZVxdqMkSmbjMib/n0OwH1uk1EGmZ/o/agbmWrxmQTAZGdErJ
	 Z2xpZosu7tT5hCWJEUHMlhcHT/uFN49A3g/EmO2rwkqJdqZMoAO1dkLo5vnY3KVIhCoKp
	 cua4BxFpKWwHW+HzU99sy9FVGrQm+cl3vEKRKXh4iuM7S5vGcHYzi8mqPbkgkeMerxtGK
	 20pmURwApbvOEP8bUTURIMbDBW3rFqRD8exIEbuCgFqOo8dzXJyehbnjM5D9H2P1dvg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3FB161F00936;
	Mon, 14 Dec 2026 11:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247216;
	bh=63YGjAZgpoCwu8J7aPkujb04QFMsRAXogGAmpGWqvbQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=gLXI11IzcUiV1BEoiGcrxvTrCrjQ+m5kTQwCgJ9Zk1RDm0ewRC5TbB2PpyyPCM5iF
	 lknYrnQQWCU3ilA75DZxjcgCfIAGojd5kFmdKN2SQC8J6si+KJ9+NR5vCTBPDPseVa
	 7TUu13uYk1QBQfItB7/GCvmQYWPkWsXhqhlUINqjd2uFheXzu6Y7jiL975FXc5fRWJ
	 MtA26m0HOL8Z7qVjyO6WzSfDgf4TSQ2aA7QJPtqOq5rNgOF+WBio0GCVsrhEPRbOlj
	 uEfxqvo2xQseoYbETrcJrO/eA+tVN5hHTTl7A9keABSKGXJG4SILSiqK6th76emQfL
	 +ElMdE7mKZdcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BD09653B30;
	Mon, 14 Dec 2026 11:20:15 +0000 (UTC)
From: Liu Yufei via B4 Relay <devnull+lyf98405.gmail.com@kernel.org>
Subject: [PATCH 0/2] clk: hisilicon: Add Hi3516CV610 CRG driver
Date: Mon, 14 Dec 2026 19:20:14 +0800
Message-Id: <20261214-b4-hi3516cv610-clk-v1-0-037f7a57bbb3@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAO7QH2sC/yXMQQqDMBBA0avIrB1wYhqsV5Eu4jjWqUUlaaUg3
 t1ol2/x/wZRgkqEOtsgyKpR5ymB8gx48NNTULtkMIVxZMhia3HQ8kaOV0cF8ntEtv7uqRLTVyW
 kcAnS6++aNo+/47d9CX/OE+z7ASkO99V2AAAA
X-Change-ID: 20261214-b4-hi3516cv610-clk-c4a9a18e2f83
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Liu Yufei <lyf98405@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797247214; l=1227;
 i=lyf98405@gmail.com; s=20261028; h=from:subject:message-id;
 bh=6wBw8pABhlt7FGQ6ATMOw2Ie7YZsJmHu2TCuhqWUBt0=;
 b=n0PF3adLNdl2SPKQj7O5lsSG/1u5P0KFhMnbOZHIczRaRkozurv9ptXfLi7IcbOJM2gpmBYyS
 GfWa/3V+x/yBtmnEfTT2ryOk+0PY9yvcSXrz7h/IWenecXYfYhjKooT
X-Developer-Key: i=lyf98405@gmail.com; a=ed25519;
 pk=lc+pS6pGKgsSIrWd9Plh5gs4dnZRQT6qkyv+hvAy7hs=
X-Endpoint-Received: by B4 Relay for lyf98405@gmail.com/20261028 with
 auth_id=1873
X-Original-From: Liu Yufei <lyf98405@gmail.com>
Reply-To: lyf98405@gmail.com

This series adds the Devicetree bindings and Clock and Reset Generator
(CRG) driver for the HiSilicon Hi3516CV610 SoC.

Patch 1 adds the CRG Devicetree binding schema and clock/reset IDs.
Patch 2 implements the Hi3516CV610 CRG clock and reset controller driver.

Tested on a HiSilicon Hi3516CV610 DEMB board: booted Linux 7.3 into an
initramfs shell over PL011 ttyAMA0 wired to the CRG clock, and verified
the clock tree via /sys/kernel/debug/clk/clk_summary (CPU at 950 MHz,
UART0 at 24 MHz).

Signed-off-by: Liu Yufei <lyf98405@gmail.com>
---
Liu Yufei (2):
      dt-bindings: clock: hisilicon: Add Hi3516CV610 CRG bindings
      clk: hisilicon: Add Hi3516CV610 CRG driver

 .../clock/hisilicon,hi3516cv610-clock.yaml         |  53 ++
 drivers/clk/hisilicon/Kconfig                      |  11 +
 drivers/clk/hisilicon/Makefile                     |   1 +
 drivers/clk/hisilicon/clk-hi3516cv610.c            | 537 +++++++++++++++++++++
 include/dt-bindings/clock/hi3516cv610-clock.h      |  84 ++++
 5 files changed, 686 insertions(+)
---
base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
change-id: 20261214-b4-hi3516cv610-clk-c4a9a18e2f83

Best regards,
--  
Liu Yufei <lyf98405@gmail.com>


