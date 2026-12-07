Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662569;
	b=qc3Um5o836gsHsCdEBDMsTDeYpbnKNlgE3pHG75a11YHWIKL9KnRXhLKss1MlSx9rVsq
	 Ydfyg7jK0U1hK8x42avjmIFPBm4mPXvmuVlmdyanpXHshsIVYjelPievQYrqybcQAMIrk
	 6ZotcKNFk0r6jQFya6nRaKYpeZW4VpWfTAkI9HdbqRWxRBXB7gl69NBu2KYNgKH30mPj1
	 6/4qhXBXUAzGaAPFATCN7FoB1z9wtfG6GOsfSIZY1SVuLEPIbqWHBtiHYSYVlZQbCnJSe
	 Duj2ZhMtdYcpQiNuY3x/PF7NDwX/SKSfe3Cy9/1lvSrOyFUrwIXnYN9i/seNfaAyY/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=9UBR1AWMWn/bxuwXiX/9i8H/fsu4Tcs3by1OD53Jpwc=;
	b=2Zj7nlOoTCILGZqwM6EaCNIX1qTIFNrRSnZLVyX1GXgR8FEkXpxNpSh2VWpXYT5VMdaQ
	 ENXgoiWlVhEN402BKh/cT0U51RUFzPqXCJeN7uARukf80lAeNRPf5mUmRoCdwCU9J661S
	 R2YNuWWNqSzrijd/U1Ezqr66vIfvcDTk08F/bhP9UUHkt6jEpXf+elo3UF19A2SnKVRNc
	 +Glit49zzIAhCRi789hE7VejEbJvttx2ITzuN7VPE7RoWE4fQJLxnxg2zqz6Uf1+tpEpG
	 z3BQ6IlwFs0mWeMlhM/snEH44ha36YHA9OhsYpqMJmiIipH5CgsI/Kh3zFDT1gU053w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOIClGZf;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D92C606A322
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 16:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D92C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOIClGZf
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-49d05d51553so24330365e9.2
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 08:56:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662568; x=1797267368; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9UBR1AWMWn/bxuwXiX/9i8H/fsu4Tcs3by1OD53Jpwc=;
        b=cOIClGZfzjeP9Bhf+/688WQfTCO5cBX5JNLeA2c7pzH9iZMk0zLWJ0HkhS4Xtj72Zd
         63JrMWPT+5MwXISLc4OiXBMt/wJ0enUNO5z0bGyohVHzneqpT1qNbjpuwnzRYoqj+khm
         86zdI4C4N7LhVVnOue0XRQwWkl1m0UQ4y4mAR+gvgBry+1hgNxD7X/n4np5BPjg/Zjsl
         fNQUK/ZO9ZwWoM8pNFt8sMZf2Uaj3TrZjNi6sr/pJRB4xzUSPCOhBs1t87XQTEbisiUY
         oUXRNCuWv860lyXkai7/+AsLT1BswY+xSGNoBu0VszGJH0OhyDGpCQV5mvWfAuV8CCBN
         PMIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662568; x=1797267368;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9UBR1AWMWn/bxuwXiX/9i8H/fsu4Tcs3by1OD53Jpwc=;
        b=YZjU/GNlxWb1zt0wNPd+kYSFPv+qmnnyRoI16ADLBJuUVNOsgSY3hvbUOjbXAvgFG9
         bmXhjbmghZvH+n8vj55LRLob4PrII452xEcu+H5/Vj5DFp/xQL6i4e5bLcqVDsykDOQn
         LJqft8ctHz8vXeeBb+zO0UVmyFdAaz6HLU58Gle3kcUixCI/SZKuvejpHVZEM/0YRb9E
         HL6aHsAL7JX3vqhZGSkYz6VB6ioZ7NQcdfEK8vuYJ8Vpqtp4sKRxrOveoCHQe8gDqndD
         EHMR0nOIiyS2PIA3+o93B5XFGYIRm4tcT4wXhlXHoeAwWV9+Y4uiFMxFluGHG6ueWOqJ
         E4DQ==
X-Gm-Message-State: APuU4Z+4DWOdnoKC9lBHGxa7Zjim632kqTfBYKLh+E2izxqzDfKSfQ8K
	8h2gMlOmBjKR+VoIUDvW12GpMW0jpUVsiLvWqSxY64Hyq64aBx3UcqgF
X-Gm-Gg: AZFdTZepfQJ0eRfdMXVUHhPS55zPW02tfAP5oHD3b3yDkf9Mnk8mDsbwZm8W8XKxwoB
	uiyqAs1rNitbcV0T+u2RVrzkqDCJNtIdti/c1MSMu5JXFXudmO/e43o889divPpVuxFNN+vmmst
	LPdgTlwIUx7hRUuHFSkHL0nfA53Pg5o+Zd7pJ8SGE8MpzpY7Bvs2lb6bK27KNq7/rzlox9vS4Se
	6PotFQC1N+GlRcbXfoILg+qJkkucSAjETjsLH8FV9e6o/IgV6Lsqq8mxkWb4CqpKVhJmBube2Yw
	Q8BKFkSVovWKgm+nePfCTJ9DMg5T6wtPU3EXt3aDAeMiMHtdUaIWDi0NybziujQDBKfF6drcDBu
	zhrM+FJorgZETJSfrH1sKOM6XdZ/ZKlBVWMJAFCnuKPm7v1t1sIH6GbI5Zi0lY1arKNJHT1nv8I
	vPqNlE6IyzIMmAsX1EU5wecA16L3EPlz5kSYJZRjvL4GIVCvDwZBdnbHbSJAVfMoeGzAC1bvXqW
	ZQ5JP87kpqVjiqaIoLj5KCqu6hhh8halpPg9OeCneoRCVuiDzhyDBz2jbZRrIKHKuBBaNwxV/7l
	Gg4ExnAVbHOB9mTHgahKjGhwIEOkAjMnM1eZKGZzrkNRNwG6B3UorJTuTePHHHmzYJ4i4RbzS+8
	KrhTdkzhNZ2UBsX0n5g==
X-Received: by 2002:a05:600c:4514:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bbeb8d1ff0mr234360235e9.19.1796662568047;
        Mon, 07 Dec 2026 08:56:08 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:07 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:51 +0300
Subject: [PATCH 03/19] dt-bindings: mfd: syscon: Add MediaTek MT6895
 hardware voter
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
Message-Id: <20261207-clk-mt6895-v1-3-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

Document the register block of the MT6895 hardware voter (HWV), which
the MT6895 clock controllers access through the mediatek,hardware-voter
property.

On MT6895 the voter only collects clock votes; the power domains are
switched directly through SCPSYS, so there is no power controller
function to describe, unlike on MT8196.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..85c9f024f23b 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -92,6 +92,7 @@ properties:
               - mediatek,mt2701-pctl-a-syscfg
               - mediatek,mt2712-pctl-a-syscfg
               - mediatek,mt6397-pctl-pmic-syscfg
+              - mediatek,mt6895-hwv
               - mediatek,mt7981-topmisc
               - mediatek,mt7988-topmisc
               - mediatek,mt8135-pctl-a-syscfg

-- 
2.56.1

