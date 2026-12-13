Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156287;
	b=tMyVSMQsntK5mKGqjk5u88DrVWssolhKOkUSLgeYZ3Pw6wUtxjTsDYbz4i1loziJW/AG
	 bJyBX/Ym3+ihGNO2d2XGm55NbJwHiEIK3eZs+TMwfn6Ya5nR094eaIHgp/JBTI38iALCP
	 0buLVRdnjF3Fsy9eTm0BalmuIWQsv4RMsEy+KAoCuBCvlccx/s4GuShHyiiyBkCKWEAVn
	 +rjOF2Wk9W9giYVoabI/pxQYMnwuBiI4JSTnOc1OIf62xxk4lV+ibXmzItOLJ4sJf6+p1
	 vqcSSzdqv7pqDR7ac97xkjvsoryogtvbg3rjAukqU8+Gkr3VnIm1qGdjzBMIyyz/PcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156287;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v+kR2qnNxLT1aoW0eongongq3PsthQbYu/MNujujT48=;
	b=m3++DV/BHhxMszeLZSQcn9vG3TgJycqGLY6aM+lmh6f9ekq5OtB5Oynm4CENnpHKH9uF
	 SZxZ8KmvJbtXrMHrr0eAjvbGgLkAOzZTwErfa0hCak2DdQVT7UV5xHPgX6kFKyQYkHw+w
	 FADH4q9734MbBVVs7xsbpyS63kAF1D19P9/WAf9iRXckdPxbmJNuZhTqrs/3k1Y7lS9K2
	 oKEJJ2Zf/XS6o/S8NSLa9MyhnsIgquzZR5P7R6k4r6cE6jvbFSULRpT6ZB/qZ1T/E1bVq
	 cPoR9XSMZ7vPT5sD3beF/nKY2PtgC+LQaExMj65WHZczzAtjG0biYyOgVKiwYsuh4Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1636608692A
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 10:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1636608692A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492690dd5daso1743916f8f.1
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 02:04:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156285; x=1797761085;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+kR2qnNxLT1aoW0eongongq3PsthQbYu/MNujujT48=;
        b=Kpv8sn2CgCQ3DBmcXFkUbcKH8sducrNmEyGxy3chZPBVqs6t3jgWnruuN5NCKuKLB8
         NSM8MmsROloXg/278tox02udnKWadyAHYz8jYHius8j7cIo4DgEVVho6iP1Mmaa76py8
         5mu04VuU3JnpjujiAEvw6jjEBtouO9Lz10fKWWlFyyhQc7w5f+q5JlfpB/ZYvUWE2mi3
         XSOkdRdYETjxs0c+Gz0OhVap3XQpu06FhxS49GuqSTJoUm8N8lRa621wPsPpMDd+G4Iw
         XSNWOr/8DSQRP26598QQvP+d/EhyBEzPmUDCRdZDL6JhvP7Wz/QllsESRasdvC+dAjhJ
         m2Iw==
X-Forwarded-Encrypted: i=1; AL+hErFU4C6+f1GlHagr58NXKepubMbcX7LNLz8Qdsko2054L6txHUT2m75ODm0iWlhZndjhVKarexFnQbQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ufrKm8KQJ1uQtOK/+LkkooVgP98qz4zF0CIx2pOpnkljctaoU
	/4pix7plHmH5QcbxVm0Xh6St+oof+B/gZ8pPE1GBr7n0ChMcKEBZGLLC
X-Gm-Gg: AZFdTZfjZWOky+2qg5SNVQd/ajvzc61WOLtlrzG/5pEGwSHqMJY5tXlX8QC2KldemVo
	ZBLHFy10BxsfYFZIdKszDElUuIJ3ZP9vG1hJjnmcd6c3CjS9lQpJZXVhuiAcePVEzJErOme6Gyu
	Ou1jUAkB+6/rQ9XC1Lmv8TE5J+1HJS1pne4KJkRtLVYrs+EhZmx8KMhB2KVNPsagJpSSVMZOtYZ
	+Q/+uHHdR6lwVSRqOH0PbD+n+40ZY/fWpzrdwonMnSH1TP0C7flkLHuMGTdhmW7vlVThBDeIA7v
	Wm1USNC7/9JuWw9bA4hegB+jetINEhWr5rCQPQZBsRcgBBLC2kW8xnejhVXqurVIConHZts8o/p
	dib8Zk0MT5hwtsVjMGzGjBpt/UrjGvGxA5E771K2KxeFNNvY1iMQ3ZreaWNgZC6BMEShSac3NIC
	ABYp6GQggbwXm3vggs1eVcYhO6Y5G93Q2HkrlI0rssN24dFays+i3HgZ2Z71sI/LsTsd432SDid
	xMWDwTtvP9IPcJfjzYLF9DKOOsFF/jD66DnsXv7fX/uqcdi6D2ollcilJbyLEUD6z+0y//DuVYc
	RfD5EfoQDeoNhAJZvCpSV6ghZeS17YfKpjj/EiVpRJKBXpvf9CslgJ6Pwus5zIpxm66S7my24hx
	JypiGcw5y0AO1jHPJz1h/MYc0
X-Received: by 2002:a05:600c:3b09:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bc368d1299mr57301385e9.32.1797156284932;
        Sun, 13 Dec 2026 02:04:44 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:44 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 18/22] arm64: dts: amlogic: t7: khadas-vim4: enable HDMI
Date: Sun, 13 Dec 2026 10:04:17 +0000
Message-ID: <20261213100421.907799-19-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

Enable the HDMI output. The display allocates its buffers from CMA,
and the default 32 MB is not enough for a desktop, so reserve 256 MB.
Keep the pool below 4 GB, where the default CMA area also is, so that
devices with 32-bit DMA masks can still use it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts   | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..7409f3b51d89 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -43,6 +43,15 @@ secmon_reserved_bl32: secmon@5300000 {
 			reg = <0x0 0x05300000 0x0 0x2000000>;
 			no-map;
 		};
+
+		linux,cma {
+			compatible = "shared-dma-pool";
+			reusable;
+			size = <0x0 0x10000000>;
+			alignment = <0x0 0x400000>;
+			alloc-ranges = <0x0 0x0 0x0 0xe0000000>;
+			linux,cma-default;
+		};
 	};
 
 	dc_in: regulator-dc-in {
@@ -475,6 +484,10 @@ &uart_a {
 	clock-names = "xtal", "pclk", "baud";
 };
 
+&vpu_hdmi {
+	status = "okay";
+};
+
 &vpu_thermal {
 	trips {
 		vpu_active: vpu-active {
-- 
2.56.1

