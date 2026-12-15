Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375652;
	b=HET7xe7rLeL7IfNpuD0dkhZ+G40n8thK+Taz8j+qSybBkEztfRe0v16EKUj6dDJF4SCF
	 K0C6OEM7/2MvdFrHAQO3OvlGPwnsa8+PXGFgDF6DBsPMrV6DFu5schjRkmJBHezQoQ4/I
	 UtGcuy/OU4NFpwB0lpeOLjhor/2eWtvAlruvc1QVlMGmvBqZdN1QZqhFRQzwLbyQmy2Hc
	 iPyb21kL/w0T50e3VdT14uP5DX1SS7OQwVUtaw2zVMKDxyzCX7Wttrbo4iiUaw9o7w07K
	 oaI0bLA7rv5w+RqHro6dzZLhAK3SMJyqb/y5nkRb7tyAUzai4e9gSXRVH4jAveF+oCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375652;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4SXNv4M4VQoX7mdg1ZOsSS8EKUw3jk1oqMolYQMcpxI=;
	b=0LSFoy7ZdmG+EQNjfLjARKveZEHuhmONnhoGRZTBqSqsceV4CKTkTpzUqydo00AUBtov
	 FPEpqsKfJtaNN5QnX5cKVgqykVX66zujjYUht9IMVkrcZ5nk+WTO2RXi++XGkrCgTKCC8
	 OUsjZevOdcCGCjy4bz9QmlWdPnIkH3CNaC1BaB9PcWQ+Smo+mzsrPzoinllqPMyXfVAek
	 3F66xR3hQAlwJPOhADcwn87510fP7Gd+D2I1Ef8VBUXiaCAl+3JkTZlhOz2aaE4rdGwdm
	 BK+ayz+meqHt5CGGLzb+XLiV0MKNQgWp6BRXTkS1ubOX9+tkd5THvXNlEr3QVNKKrLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6270606A682
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 23:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6270606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd84544573so9785285e9.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:00:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375650; x=1797980450;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4SXNv4M4VQoX7mdg1ZOsSS8EKUw3jk1oqMolYQMcpxI=;
        b=cMgipKp1M9Ee35Oow7qLokNflycOLVIgtA8QyJioUBn6GkvnvGIXdg7Bf1AXy3n11T
         Bbyo3xnyIATLDYdrFnQaZD7zoQBD6i/bWupjGAlpnQjCnS5paEWKteD6pazpXxqGjzI9
         kV0JQwtP3YABB1UM7Qo3WZD+J+8JYgfOC3TQbkRNYJIJoPmZD67OTlhj/ggcAY12OthA
         a9J1C/tzh7r1ZaC8ftCNAo3scii3duFONwqQxKv8Nrsr/ih7X2PGqXPfa9alj5fBoohV
         O/wdF7QeQc3PoZK5ZCY+Dpq2V5vvnFtFa2wvBi+e5sHcDG4z4ub/hQM+a4O/XdwUDUAw
         Agkg==
X-Forwarded-Encrypted: i=1; AL+hErF96/P0qYR/vcMdA3GCj97dOJCK26ba2ohBYnvydUJxNcIIZJrEfsoV6KKD5c3aKGOio7AUSOWmKgg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHF2ixTtyZXFd05VBfFk1Sf6eVQomVhYhdXzkuYdUJthIYFZMca
	dZCHBwR99yf+yokyXB1m2B380cxP+zWnTYvwWEzOW7SuHvmgqwh4Jfr4
X-Gm-Gg: AZFdTZcNFfqL+FrOJ9qafgjNCvvthlkZQfyuXiERgZhl5hgf1unnerntWSDjkjV+7YH
	73schxlzRNe65HZI+F/zI5a1f8CRT0Zeh8wBXkLlHevnZ098/ziu9tX41oI6x8Os9TMLkMxbVTp
	tC2mFD/irKS0qhvY8Zfbm9nXJH/bpMD/xXBLq3mcu9heLARfwcNF/c6aL2TEFTwUU7m0KtVNnZo
	omv+4W6vPgfsuKPGmzgYGOhtoMTPxk0TSHWjavILt2I00k3ERKlM5DyTTImldJxIL/HqtmBn60c
	j1eZO0XiP42eXYss6TPC4nnilYwTJr2hSh77jbLMdRzUxuH98R8DiPWKLChFeaWWMIgtvtyRonG
	1tbZXkWundqXoih4i95zcnHsub8sqAumCozqhNsTvGTTzoFkNcoiqwCj0aQ1M15wjW0Bn72x0/e
	4IdtuDJ7fPHZq2Ic0Tm48ZRTDElVpTQHPn9TBgn9j/PDaOxG2rKw95mH6cZz0uO65JOcH5GQ89a
	Lbmv3imhM66lEVAGj3jXskziH5UMTCbDd51d7YPmcRmz3s6eiggB/itjskYJxjr8UWAjOCsWnnZ
	W33TiFqW4ZaObWNqV8cUAgynhNQIB+WSS0uboJPdEZx3eiYdoU8Y0CrYOpF8R/WXn2Ksbq+JfiO
	y5OHoFu1AqaqMtWnIuDfEm43N
X-Received: by 2002:a05:600c:4e12:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bd92d2f8c9mr12003985e9.19.1797375650037;
        Tue, 15 Dec 2026 15:00:50 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:49 -0800 (PST)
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
Subject: [PATCH 7/7] arm64: dts: amlogic: t7: khadas-vim4: enable the M.2 slot
Date: Tue, 15 Dec 2026 23:00:37 +0000
Message-ID: <20261215230037.460215-8-tanure@linux.com>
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

The M.2 M-key slot of the VIM4 is wired to PCIe A, with PERST# on
GPIOH_3. Enable it with a 64 MiB DMA pool below 4 GiB, the range that
the firmware call can open.

Tested with a Samsung SM951 NVMe SSD on the Khadas M2X board.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts   | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..99f442599737 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -43,6 +43,13 @@ secmon_reserved_bl32: secmon@5300000 {
 			reg = <0x0 0x05300000 0x0 0x2000000>;
 			no-map;
 		};
+
+		pcie_dma_pool: pcie-dma-pool {
+			compatible = "restricted-dma-pool";
+			size = <0x0 0x4000000>;
+			alignment = <0x0 0x400000>;
+			alloc-ranges = <0x0 0x0 0x0 0xe0000000>;
+		};
 	};
 
 	dc_in: regulator-dc-in {
@@ -354,6 +361,16 @@ map {
 	};
 };
 
+&pcie_a {
+	memory-region = <&pcie_dma_pool>;
+	reset-gpios = <&gpio GPIOH_3 GPIO_ACTIVE_LOW>;
+	status = "okay";
+};
+
+&pcie_a_phy {
+	status = "okay";
+};
+
 &pwm_ab {
 	status = "okay";
 	pinctrl-0 = <&pwm_a_pins>;
-- 
2.56.1

