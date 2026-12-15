Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375649;
	b=UTa53/0X35NPobm/QGtanZt1xsZEMp79BZymAjp8FUKs2aL9clhJAa/MZ1a7fIeqPJNk
	 nZd1xx0MCYkgdBWcHh/jVz1YL46r6B2bRaUQWLn8C4u6q9j1Dzgpc6kLNk+G7B2JugJQP
	 uOJNyBM7zKFbl4hVNGz2aoVCTUY0c7Luj8aljPc26Jc7piU7melRt51fIlU5vgQBFuAbw
	 ZwCXmB2ofI0b5ojI8WTQfbDCWQJ8uCVZJOcvI0JryC9ArLUdXijNptf93i6oPx3Wnqfcn
	 yEiWt37NN9XjTXIftUn8KMbVD2Ij5BYhaZnkTmAt3JEjU+R2jDVFS2uwHDrA+NbYakg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375649;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=47qeDH69pSG1MWw2GdhMIwzMPgE3ResUhRjW/a9ZJxc=;
	b=g790Nek/Z6CfjO1LqjDGg9plx73wMtMmGo0IGtrf33ATBzwnGBaPAXnI9rN28eIa1GLn
	 5goXLjHo4cqlPwjNNJOxEGnG3GQEBK9iCtwssjmZNJfGIFsywjDSx/LLtess/kQroJAwP
	 r5QyMNHZKQtdqEm74jlSm1I5luWfv9i7qgaptbd4hcK1qUgYF4+6ByGJVbK7vyDfHxfDy
	 SNh3gJAysDt+85lAZLv5fsNHLnJeIOOf5cdxDvxEp86izl1i0cPVhldu3M1YXpZnVD26B
	 CE2DfIDn3eLRtr0VuZ4RZu7R8cUUQEmNbn7sz0OYB4wfLQxUu6dn3Xexf7RcX/umBbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C37AB606A680
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 23:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C37AB606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso8151805e9.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:00:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375647; x=1797980447;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=47qeDH69pSG1MWw2GdhMIwzMPgE3ResUhRjW/a9ZJxc=;
        b=c6/PHvUDDmQCfMquF7Vc9s3CEKZWMggPsl+5Tx4IsaO4yXXBvd/8DoLHp4P70EJxqS
         7Jmj2e/npJBXbZnqZIqoFD7mQbhpAizuSi3fxV+ewea50DVBkaCYFyWr52nmQN8qiJS8
         CCvfIxkeOFk1CjZGffcGn7SRICGpdiuGy9415E/KwFUFPvbit0tgkKInWTCI8JLCjABy
         T82IL45J1gWgzltfMFGgN+9GVd+wWaMoIoCS88Sb8U2sS+wKNjUZHGTj/jCpWYPoJ3s1
         Uu04ctV31Si2ykWuyKW0QB1dGDjHe15jmQJDjZ1lNYzo/NJ/L/jqeXhW15tjA7qLVTTV
         Aw+g==
X-Forwarded-Encrypted: i=1; AL+hErGXZav/gi8wxIJKmTJvaf3DDmxsEUhQmTns4K/Eh553rxI6gOKxlDDCYwvNqbC9970F2EYk3ghiVjY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXakt3mFfK1kNuwWM/MRhUYSvK4lFzyI32vhTiu9Psm2l1Zbvf
	6frU7aB+RJa3PxBUGblEw8XK8kuGAN8frdyu4vjdIzn1FYQkIo3TJCRs
X-Gm-Gg: AZFdTZc63jb1xcXtpiZYZ1HUBViHge1UkjnM41r1XpcYcqnoKljNb1X1DUemajGe9ZV
	f+7BO0sLV7dGsO8IX7/mraRoSaQEXD+Nddv70uvxTLIf95Nz87ef8thy5jeZff9ZpKvpwZ3nb+O
	XlpU3Vt8V5SR0SlPZBXsc482o3THk273XJKBmGMDtFlL6bRcZ4PNI0tQkOZZ/6WEusnRCjADjY9
	sBbFZVPj7i9J6PrcXn8qwP9BrAEFZlSPjuCKVp51xkrDdZe194dG4YqJuC0QIRt7sHYE+nXQhZI
	1qSnoghzb8l3goYBvgNZPhsOP4RHy6P2f7lX+3Wr8eSO9TItmpKxHyTtEvX9Me8NbTHAB3LcoOr
	izXercem4jrH2flzvrrgwtzkbiZrlDecPkazmSNqHXNA5SP3fXX/bN94OwGn1IUwyvZ2Z+bkHLn
	NIBiEmt5pRar+zw/7ENDOvgCwm4LwKr5GcWcf/0Nmu4DFoFqNabtEKdS60moocxqpEKXSlYQa/i
	kPcJZwmcXfHdtqMsIjgCEf4WzxE7mWOVUcsZS0B7yrR+CQGsnLJUx3sFm1O8tkSDFApf5+IUTQq
	4r7DVCBjAhI0PGG+gOOmvVDF3K2q12eEb/kI0N301scS83mA0rx3ebcrL3EcXXZKHRHKKqttBbM
	4KqtdVy9u6lmRhhK9UpMvPyXFdRV8lSAs+WIqac+R79Vu9A==
X-Received: by 2002:a05:600c:8284:b0:4bd:7f96:5f0d with SMTP id 5b1f17b1804b1-4bd92d3c0e5mr13894195e9.24.1797375647263;
        Tue, 15 Dec 2026 15:00:47 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:46 -0800 (PST)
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
Subject: [PATCH 5/7] PCI: meson: add T7 support
Date: Tue, 15 Dec 2026 23:00:35 +0000
Message-ID: <20261215230037.460215-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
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

On T7 the memory controller drops all DMA from PCIe devices by default.
An NVMe drive enumerates, but its first command times out because the
data it writes to memory never arrives.

The secure firmware can open a window for PCIe DMA over one region
below 4 GiB. Open it over the restricted DMA pool from the device tree
at probe, and close it again on remove.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/pci/controller/dwc/pci-meson.c | 50 ++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
index edf967078389..eb0fbc9f66ac 100644
--- a/drivers/pci/controller/dwc/pci-meson.c
+++ b/drivers/pci/controller/dwc/pci-meson.c
@@ -6,11 +6,14 @@
  * Author: Yue Wang <yue.wang@amlogic.com>
  */
 
+#include <linux/arm-smccc.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
+#include <linux/of_reserved_mem.h>
 #include <linux/pci.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/reset.h>
 #include <linux/resource.h>
 #include <linux/types.h>
@@ -36,6 +39,10 @@
 #define PCIE_CFG_STATUS17		0x44
 #define PM_CURRENT_STATE(x)		(((x) >> 7) & 0x1)
 
+#define MESON_T7_SMC_PROTECT_MEM_BY_TYPE	0xb200e023
+#define MESON_T7_SMC_UNPROTECT_MEM		0xb200e024
+#define MESON_T7_MEM_TYPE_PCIE			0xc
+
 #define PORT_CLK_RATE			100000000UL
 #define MAX_PAYLOAD_SIZE		256
 #define MAX_READ_REQ_SIZE		256
@@ -378,6 +385,39 @@ static const struct dw_pcie_ops dw_pcie_ops = {
 	.start_link = meson_pcie_start_link,
 };
 
+static void meson_pcie_t7_close_dma_window(void *data)
+{
+	struct arm_smccc_res smc;
+
+	arm_smccc_smc(MESON_T7_SMC_UNPROTECT_MEM, (unsigned long)data,
+		      0, 0, 0, 0, 0, 0, &smc);
+}
+
+static int meson_pcie_t7_open_dma_window(struct device *dev)
+{
+	struct arm_smccc_res smc;
+	struct resource res;
+	int ret;
+
+	ret = of_reserved_mem_region_to_resource(dev->of_node, 0, &res);
+	if (ret)
+		return dev_err_probe(dev, ret, "no DMA memory-region\n");
+
+	if (upper_32_bits(res.end))
+		return dev_err_probe(dev, -EINVAL,
+				     "DMA window %pR above 4 GiB\n", &res);
+
+	arm_smccc_smc(MESON_T7_SMC_PROTECT_MEM_BY_TYPE, MESON_T7_MEM_TYPE_PCIE,
+		      res.start, resource_size(&res), 0, 0, 0, 0, &smc);
+	if (smc.a0)
+		return dev_err_probe(dev, -EIO,
+				     "firmware refused DMA window %pR: 0x%lx\n",
+				     &res, smc.a0);
+
+	return devm_add_action_or_reset(dev, meson_pcie_t7_close_dma_window,
+					(void *)smc.a1);
+}
+
 static int meson_pcie_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -437,6 +477,12 @@ static int meson_pcie_probe(struct platform_device *pdev)
 		goto err_phy;
 	}
 
+	if (device_get_match_data(dev)) {
+		ret = meson_pcie_t7_open_dma_window(dev);
+		if (ret)
+			goto err_phy;
+	}
+
 	platform_set_drvdata(pdev, mp);
 
 	ret = dw_pcie_host_init(&pci->pp);
@@ -467,6 +513,10 @@ static const struct of_device_id meson_pcie_of_match[] = {
 	{
 		.compatible = "amlogic,g12a-pcie",
 	},
+	{
+		.compatible = "amlogic,t7-pcie",
+		.data = (void *)true,
+	},
 	{},
 };
 MODULE_DEVICE_TABLE(of, meson_pcie_of_match);
-- 
2.56.1

