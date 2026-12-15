Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375648;
	b=bKGbRir2EYftpeeZJpuhrkvxpUY9PhyjXbXwrGKlbwG/9m+wiEXmGVG71ba/IykVrH/g
	 bHfp7Ov6L5p4U1RdVdk28i/HbWlN1ox9nE7eyi8e0LNL6Nv4lL8nQWrU21lHeZ1jO3XOV
	 hI2EAg2HW5eehtK5NIlyFZvApxCutVtj+NCHyLC9RXNEzy51I/HByKOv6kpl2c+7wstB+
	 AE4owsG4vtg4Prq0L7GepCBAC2LhgVAWPq4rbGKxmCqpvi9aVeD94BizXBs+pb7WMn0u+
	 PKdWVvhBeQDiOu2stdJ8ITzefXG1DoVDoj5Q6kghtJ1e99I5BWILlL+eaJVZUgdqagg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375648;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M7lyGFl8L2I5Nlzw0vBZoi0BKSD/7fxqP1R48aifxwU=;
	b=GOWcb4Diih7xUYgcTmx2RK+VH8ZmqDghBVipKrBouZN70rWZszMl3z7ih5/jxOCS4NLe
	 plVuF2rIuNz0jsdA6VBs/mHPSX10+8wUop8ohuE8qK71hgU1pG9nELiut8WLax/JXtOCv
	 FueQMptKlwr7ReYSTQXKDlly8SnDVeBhJTUr2WAvVj2WijKhCl5Z+qVUHEkmwn/MHXkng
	 ByuMHDDRb0XojmYPBYo/1Vsw0xoYkEUmjbXbg3u1qEJD2W8lOni8c3qxwoHGA7qN66oH/
	 n7U7j4Z+HWM27a5dHs8spkmu1NZrUFBkMJpQyyRKZSQ9T2EWZhlyEWy+YJm2VkDxEHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D25DA606A681
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 23:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D25DA606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so13167845e9.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:00:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375646; x=1797980446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M7lyGFl8L2I5Nlzw0vBZoi0BKSD/7fxqP1R48aifxwU=;
        b=YCsh6Zou790wZ2zDzOabhbwyOb0L25GCz2Xu2126R8dO+PHWChbVEuLqlOcNhHGFDD
         KPrLYhmZ0WR4V18IFGI6QoNWMNX5EPQa1NypkXStnpagjNSVS6RaftN6xmdF/DuUTX4l
         hh/E0020cdraZO8uiWD8Xiwc5ITYeymoxHARNgNoA9SQM3MKSq+lZXH+lTm8Tir6uKOB
         GAGsI4B7mAFluqTHscL+Kguq69MuwlZXZE+W8SKGWfNMFm1JhCRO31TEoOVb3tbDsM9Y
         3VpzItM62IuB8Rmsbt4BOZqmuNj48rccsI+RbVl51bGldAyForSpnigUMpBEjduW4cvy
         PQxQ==
X-Forwarded-Encrypted: i=1; AL+hErESC8uCGa85iwB8OEmC9+9hP28dNzS0C1PGktX44Io71nvUbUPf4FGI+A0z/ZFp0duefJN6A8OYum0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeukSYFUbroGpPOFxhtpVb6DYMfyV4V3OqjfUp/5PJE/ERFxyH
	4MRjqEbTOeTpleEy6p056KlT3CSGpGePkie9CBByrLnnHkHD6k3dKpvq
X-Gm-Gg: AZFdTZffbpvrsc3OS8X/mGv79aOA98lznziCstrok+ieO4Sc7w7uXo/y5jSFWvi87/M
	zXHJj2qX9UeRdu4cY0LAhDu2vaQTx+Tv4CQiG+U0HmzW1C603Y55jCO6445Ckutq4p852zFemkR
	Ja5urLM1R267P27dfbcCmjemd7FiMO4AZNj0lqeJJXs++igNhr6Vsa574jcHGW1u+PlL+/k0hfk
	hoJbgrPNLVWF2UpbGYK49kY3X+bT3O0D4dLXayGlobHDTWtRH6WPcsbC5dM5ZKa9APC4KB7o6nD
	InTQg1ZBmEVdCZ3F9rYNir0Qt7rXLa7YTP96s4VDnqJcZUCEei08uGfkrFKirqksu/RNdrdACQD
	CY1QfDZcJ23gCJWTZhPbNVnSr5eSnuFsNDG2SDLW3csAlYcheYKChaPBxydHTitsgs9yCMpOt9z
	E4NTh0jvLowo1ss8tVB/wiXF1b9cq7/NRAJIpzeBLZ6HgNZRjy8liJi+eHPAoz+8TF3FTlVq2DF
	Ho3+n1rFHRW8hSEkCrWFunrb+vS0KFRsonE02MCxyStPJlOMvf2BcOlGTRDX9h61t30yN8NcX3i
	APLyNdJr5dXujFSVXnx5DRecjLBCg+DDPDYcqn8lqbMq0SzVfe8oXT8tOP1cCIMiBgkTV7Hpfwd
	7xzvGhjXpv2nRGK97DOBev1ONZg==
X-Received: by 2002:a05:600c:3496:b0:4bd:8c0a:316c with SMTP id 5b1f17b1804b1-4bd936aa38cmr7370055e9.7.1797375646306;
        Tue, 15 Dec 2026 15:00:46 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:45 -0800 (PST)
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
Subject: [PATCH 4/7] dt-bindings: PCI: amlogic,axg-pcie: add T7
Date: Tue, 15 Dec 2026 23:00:34 +0000
Message-ID: <20261215230037.460215-5-tanure@linux.com>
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

On T7 the memory controller blocks DMA from the PCIe controller,
except into one region that the secure firmware opens for it. All
device DMA must be bounced through that region, so a T7 node needs a
restricted DMA pool in memory-region.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/pci/amlogic,axg-pcie.yaml        | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml b/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
index d67cb7a850a3..7565371cb83d 100644
--- a/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
+++ b/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
@@ -15,6 +15,17 @@ description:
 allOf:
   - $ref: /schemas/pci/pci-host-bridge.yaml#
   - $ref: /schemas/pci/snps,dw-pcie-common.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-pcie
+    then:
+      required:
+        - memory-region
+    else:
+      properties:
+        memory-region: false
 
 # We need a select here so we don't match all nodes with 'snps,dw-pcie'
 select:
@@ -24,6 +35,7 @@ select:
         enum:
           - amlogic,axg-pcie
           - amlogic,g12a-pcie
+          - amlogic,t7-pcie
   required:
     - compatible
 
@@ -33,6 +45,7 @@ properties:
       - enum:
           - amlogic,axg-pcie
           - amlogic,g12a-pcie
+          - amlogic,t7-pcie
       - const: snps,dw-pcie
 
   reg:
@@ -84,6 +97,12 @@ properties:
   power-domains:
     maxItems: 1
 
+  memory-region:
+    maxItems: 1
+    description:
+      restricted-dma-pool region that all device DMA is bounced through. The
+      memory controller blocks PCIe DMA everywhere else.
+
 required:
   - compatible
   - reg
-- 
2.56.1

