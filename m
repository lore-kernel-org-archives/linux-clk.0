Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375642;
	b=Syt2WVhkofvagxbFhKLFRHdIZSZBRibb6ThRHDB0DQiB3DDEk2zZPsifVDEHda7uGxei
	 3r5a68CDTInTmhQb95EBaAgRF14oB/MhduuDKEG8A1HtP+0FsMwuudl6+zqmE+lqBAM56
	 QPUEIWrshjdOFWO7jlOxm7Gq68RvW2SfJGmv+UYUwO15/6wVUGh02jeXjFTYqhvMjhbNC
	 l1x8FtfWdcuZujTMrmRf4cAgFxsXe0EztnAn3cVz7dV6Za/ssBLn1b0j8ZvNUvw2cCL6+
	 10lhVMUfANPFsoyj2lOc4xxH6VJDS9/i7j14/2sHEykAYYVh/M7WFDdZ3q+X7ZWm2+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375642;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=B7rpA7njQKURl44FQQwpfathblfyZgfxFzYH4IMuW3Q=;
	b=H6GLN20IaExYhhkz/jveQGYcjDR/oTDEJG3qxn4jgUbI38svoSD063szXcQs4FB9tLlH
	 aJpz8hDlv7OfomQMFsI0ibh14o1yUNBgsKKNwTBV4dOcWe76urylSBq55NK1B6WZrUjDH
	 38T6pzMsddaER12PauIuFBctev0QMtlw6zTcJjTzcT8B21/lduGFm/lCXalxzW5dOjueX
	 Lv8XQbTrvqEl0wh9w259Ioda6p3f60M9ao17iEdvlkmMb4av0aGqTn+1yYnR/01YDdQde
	 vke/DtHnIoSgpXQM+hLXKjWunFND15MVORNuuZ0oWbPPhADlO8hfVtPzHhnUPeZ9xig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C33606A31F
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 23:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C33606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso11790385e9.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:00:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375641; x=1797980441;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B7rpA7njQKURl44FQQwpfathblfyZgfxFzYH4IMuW3Q=;
        b=AMTVekec72qt1Uq5ZHH7VdJBNR8b0GeQXaunyVLf4Dp6wmnuIcbK2SpSbWey2ZZxaK
         /U9wQ43jH2fRSLGcGXIpYJEaKSvLrfNmfobkrEFgpJTDeSE1K5jIm7CSzZSTtiqNDtvG
         jIOn5pdzCRxzLv3ooK8AFm7LXIZrr5hJ9foIL4v1aMPC5HhHGKKo/QG8DYAHgINfVfAk
         TfyhvUMaWtNZTooPm2PI5SXF0KRNIK4kqKpU9Tz+i+DfDe7/rmYekfMFaGRriHAMXm2l
         P63O8YzkaWJwCfKg6bomSPTXx8LPYnuN9xQ0xvKvKyGD/0hGAPK/CCYFWMzCUIrINB+X
         b8Jw==
X-Forwarded-Encrypted: i=1; AL+hErE3q5nVK65X1TMxbzIT1ENIkdVdXY0nsLTJQTRAD13/DyYzxSPoBMlK33C+tx23YwtZXJBansxYr14=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgEsV+rp62T+cKO7h3fQP/ZafKegOMY+X+/jO9x2iwUqXN4wkr
	08A1Ijdk5Ptuq4h2O8V0PQhmZ/veKVeQXOx/5TjxuLywtShO2dl8V2VU
X-Gm-Gg: AZFdTZfIwJCjoLdF0X/HCOXn3y9/JY9S1RdafCPZHY8I7i3xdxB/FAZNz4monXjtwDo
	fhn9Un9wywVryLQSbkRT7SXvTR0g6BKhqC08cvEYjtTRIgOzG9rBgB8xF5daMpMUhb5Esv2JdCv
	sUjDEYyGg2aiNkwBEbvBbQlotC4qYRDcnnyGPn2th8kD84XQ+Y/ofWU3/44qXjo0/SOsBMZHj5a
	FSmNlCCLNli1E+g0g2XLA3h1iNRh6mpdJVXZno3fzjbdqHODUIqJFA6EVGbwzGttm1VbPKfufyl
	rVUyI5f0iaxqXErA05MiU+OeYt7a32XaNLrg9ypE3D0tRQRctnwtX0guefcv6x8DR9QAxuqY8BV
	8O9vqMj8Lw2jesKkWPbXKFjuFlnEmGJ99jhODjWn3fq0FVhNpfJAppYASvp+KCeY45ufdXT/6P6
	9+NxbMwuHiFOikV67ElISEo9NyjRRoiKFPs/HNsECBxjBdzRLy7LEFLi2Epg+G3xfN1E7/Sd1BQ
	HMKN/CeSZurpvhRrDjko+4kAwC5emMcasp2q/nWy3nUl2FVAQAaW7vKa+ddaSRSY9tkD0YUilGD
	5XCpKJQUOFXNRtWTOXGVhP0NnAUEtjInW5zsr5x/OHoiAQ4gZD9Whl6ddImjFNLsu+V7BOAyvQq
	NwR72TQ+dZEqA6jXkKGRd9G4A
X-Received: by 2002:a05:600c:628c:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bd936c957dmr7782205e9.28.1797375640813;
        Tue, 15 Dec 2026 15:00:40 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:40 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 0/7] PCI: meson: add PCIe support for the Amlogic T7
Date: Tue, 15 Dec 2026 23:00:30 +0000
Message-ID: <20261215230037.460215-1-tanure@linux.com>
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

This adds the PCIe 2.0 x1 controller A of the Amlogic T7 and its PHY,
and enables the M.2 M-key slot of the Khadas VIM4.

The T7 PHY has the AXG registers but no separate analog PHY, so the
AXG PHY driver now treats the analog PHY as optional. The controller
is the AXG one, with one T7 difference: the memory controller drops
all DMA from PCIe devices by default. An NVMe drive enumerates, but
its first command times out, because the data it writes never
reaches memory. The secure firmware can open a window for PCIe DMA
over one region below 4 GiB. The driver opens it over a restricted
DMA pool from the device tree at probe and closes it on remove, so
all device DMA is bounced through that pool.

Patch 1 is needed for this: the firmware reaches the memory controller
through its APB clock, which no Linux driver claims. Once it is
switched off at the end of boot, the firmware call hangs the board.

Open questions:
 - The window is opened with raw SMC calls (0xb200e023 and
   0xb200e024), not through the meson_sm firmware driver. I am not
   sure which way is preferred.
 - Legacy INTx interrupts get lost, so the driver relies on MSI.

Patch 5 conflicts with Igor Velkov's "PCI: meson: Add system
suspend/resume support" v2 [1], which moves the PHY power-on and reset
from probe into the host .init callback and removes the err_phy label.
On top of that series the resolution is to keep both new includes and
return directly when opening the DMA window fails:

	if (device_get_match_data(dev)) {
		ret = meson_pcie_t7_open_dma_window(dev);
		if (ret)
			return ret;
	}

I can rebase on that series if it lands first.

Tested on the Khadas VIM4 with a Samsung SM951 NVMe SSD on the Khadas
M2X board, at Gen2 x1: the drive and its partitions show up at boot.
With Igor's v2 on top, system suspend with pm_test=platform also works:
genpd switches the T7 PCIE domain off, and after resume the link trains
again and the first 64 MiB of the drive read back with the same SHA-1.
The DMA window survives the domain power cycle, so no T7 resume step is
needed. Suspend prints "Timeout waiting for L2 entry! LTSSM: 0x14"
(the link stays in L1); I reported that on Igor's thread.

linux-next does not boot on the T7 as is: since 5b07c36129e7
("firmware: arm: scmi: Add centralized detection of truncated
replies") every SCMI clock fails, and the SD and eMMC hosts then fail
to probe. The tests above ran with that check reduced to a warning.
This is unrelated to the series; reported here:
https://lore.kernel.org/arm-scmi/CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com/

Patches by tree: clk 1, phy 2-3, PCI 4-5, Amlogic 6-7.

[1] https://lore.kernel.org/r/20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv

Lucas Tanure (7):
  clk: meson: t7: keep the memory controller APB clock running
  dt-bindings: phy: amlogic,meson-axg-pcie: add T7
  phy: amlogic: phy-meson-axg-pcie: add T7 support
  dt-bindings: PCI: amlogic,axg-pcie: add T7
  PCI: meson: add T7 support
  arm64: dts: amlogic: t7: add the PCIe A controller
  arm64: dts: amlogic: t7: khadas-vim4: enable the M.2 slot

 .../bindings/pci/amlogic,axg-pcie.yaml        | 19 +++++++
 .../bindings/phy/amlogic,meson-axg-pcie.yaml  | 21 ++++++--
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 17 +++++++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi   | 39 +++++++++++++++
 drivers/clk/meson/t7-peripherals.c            |  5 +-
 drivers/pci/controller/dwc/pci-meson.c        | 50 +++++++++++++++++++
 drivers/phy/amlogic/phy-meson-axg-pcie.c      |  5 +-
 7 files changed, 151 insertions(+), 5 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1

