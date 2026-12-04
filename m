Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392228;
	b=OWe2CjKF6rAtRy66UCAhUyMFPp/zdt2pAoebC2E2VkEyFneb/oqz4R/qQzl3a+rx+GLh
	 ZzEgVl092BFpOjunc/QOVTuzAjC8aDYwE3iWZhrDUI3QdzVmAL0KbYuo2OtRDVSgHitf1
	 agkUbyLleBt8yC6un3ZrhdzVEVDtvba16cfrhD3MwYbveb2eR9ce4UDbA3DKEJ3SvfeDx
	 nZBa0HvqUJuAYGSCH4yVuF63TylLV0YGY5eXJSvc9tPMUXtiFHH3SDks0dewVsRlbG6l1
	 v6Qce7dm4RToIfp7FKaINIPHk6Pi2kyV/L7otDT3OqFGBGLQ+eHdsT1uTXNBGsp5IJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7LYhrgWg5Uvrfd1BPhTtnO5rtsHm3Mjc9XbrCznNXDg=;
	b=Wn8RhIW9YhSrgGL55fpRHDih/eAkGw91vAMeu4B+hhuADit+tYbxjyb1mLMB6p5fGjG3
	 0CpCSA/V1CKXqWu2VDW9ujHstZx8yQkqRUDuzRiVIV+TyjTEum1ry9QshuWiVuP3KomhN
	 6YZLMUCnJ+af9zDK91MdAu7EGdAeKVJeGgH/MOZYgVz/zNbviRgYqh2uuviu5c36jyNHB
	 svsX732ZsolHobgGJ97AklOVhYbaOVNogL1phrcO0AXz6vrjd4IMDqRRucreYK4EllRCp
	 0AHXHMavjtdo/jOuQdHq86ExrQxgrgck9wXZwBGO7FPwCj1lxAJuHXDRsyE2CG2oVxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGLBy0K+;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873F9606A682
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 13:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 873F9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGLBy0K+
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b0e0e65adbso484121a91.3
        for <linux-clk@vger.kernel.org>; Fri, 04 Dec 2026 05:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392224; x=1796997024; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7LYhrgWg5Uvrfd1BPhTtnO5rtsHm3Mjc9XbrCznNXDg=;
        b=GGLBy0K+sLUDRo9mRHXffL7WupoSqL74XBDYUi/SGiW2iHzDGzYAMZpP9IsMw3ECA0
         1e2nz30oA0P6pJohMDK9s9fVHLApMLAN1ZSi69bJfC6wYqa4lHB168p5LObtnhi4v+Un
         e/nAMbmaVvCpKM3kGdTQhmIYcEcg8xUP7Yx7ExRHGOv6FaGZ0iZvN9Coi5gKD0M/DoTM
         K+UnEobvy3O4pe60nsJG8FKSztSqelGxx7RQaayRrcJVtkQec+MZq26ZfiVi6wby10kg
         7zAY1SXZovQF8ZJnFqxfMoA8MOHqlzFbR/cPaiyVRRvbNXCgKvZ+Siu6ftcYxgLp7OTZ
         k0eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392224; x=1796997024;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7LYhrgWg5Uvrfd1BPhTtnO5rtsHm3Mjc9XbrCznNXDg=;
        b=gQQKofapSrr1pro3N4jNQDRlqWmmNHcWoI++3myhf7iuOMRkcUUkUy6dVN7mk1voI5
         LcP/UTS22xgNgDfX4vcyq9ZVYQfnELFfP8o33kTI4rHd7JvAB2UrjLYZbId0Kbx4xQqx
         sC7GHEaF9IUCVlQUOmNqlNUGZ1bPDnoPYXmd6A7UXQCOcNHYTBnNfNztpuj8mpmYrnKd
         zkSYQA/ZBgRaKXUOb7qGOhvTvrqKRAAZ6q6NndZCOUVaJCT/jEAD+oED0Mt0e+CIFfc5
         D6CFWaHA66C+/w5Y5svXlEB26gdBwU2M8mRGxERCgDPS2QLIWe1VB2TcITZYLlgB7bTf
         4K7A==
X-Forwarded-Encrypted: i=1; AL+hErGe5GA4WEJfk5TWXuByHmirK1Y2nNtuIV+tH7fCE3V3f732+gLuuwxi1TGgsOI672icS/b1ghRocho=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLxpyIMgSpHEoFP5V2imEjSV45/Gl2468dFCvWaDrxwUr1VjsQ
	xeF2H3hl0fQGC/Gob503CNqjl3qyw2cybhUfFm+/B8G0CGRV0/NP9w1X
X-Gm-Gg: AZFdTZcm8pOiq5NRxRtIg4MeuS4c0LyweHVCWdFX8WiL5MnCW+q1cvwZV3PrCtfZESa
	YkHZhndqSjwoW9GQe2EqzTlr4ZcXjrkO8gAwE2sO4dIkezxI9/c7gX3UqKwTXQn6JnO6WWvWi4J
	+lDBR6xgqNNa23uB7z3JPPEtKCdVz+V37De0Zm89bgaXfERh6t1m1+ORr6CeK8pXOXOCWbDLISH
	zq/wBhDQFoflfszQ/vw5MroUK4YR4jMl9/gsq1r1LKCHx9p84ecLbAbc/cBukZjY59ANUPC7Wd8
	fQWqS19L0wk3eDagR+vLlUE1w3mhdbca9q4i7cLOiwbEc8N6XJ81sw/1iLkzF72eFy8y/Lm2eGA
	TXQvsvVKYJQrfGkBvK2Ydl9oRAt1CQVILF6DQYdKkBob0mEj98Cbf2vzooss2rJC26Hw60nNPbI
	mqWGv9Y7FWwgZJszHAKZJbRgjuJDVcHATunSvM8fGurNtGXTvqL1SXojUykcg/WXPP9Iuf3JD2B
	DaGn3dSNY4FAYPJjKp8S0nBgIw+B6i9SVMPwrea8FvaPjEKLfS1eW+UH2QV2mGXp9YNjrute4+v
	v8hoHFyuz24o/vV3WNbiTMEq/RzOjExIxfd1eTXvQ7En4FAsZMl0HNI=
X-Received: by 2002:a17:90b:3990:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b5e0687e3cmr1783297a91.63.1796392223731;
        Fri, 04 Dec 2026 05:50:23 -0800 (PST)
Received: from [127.0.1.1] ([2404:c0:aa07:ccec:f361:9a05:2119:fd16])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm1588796b3a.48.2026.12.04.05.50.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:50:23 -0800 (PST)
From: Hikmah Gumelar <hikmahgumelar@gmail.com>
Date: Fri, 04 Dec 2026 20:49:53 +0700
Subject: [PATCH v6 1/3] clk: qcom: gcc-msm8953: fix csi_phytimer_clk_src
 100MHz parent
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
Message-Id: <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>, 
 Tuan Kiet Huynh <huynhtuankiet33@gmail.com>, linux-arm-msm@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 Hikmah Gumelar <hikmahgumelar@gmail.com>
X-Mailer: b4 0.14.2

The 100 MHz entry in ftbl_csi_phytimer_clk_src selects P_GPLL0_DIV2
with a divider of 4, leaving gcc_camss_csi0phytimer_clk stuck off on
MSM8953 platforms.

Switch the 100 MHz parent to P_GPLL0 with a divider of 8 (800 MHz / 8 =
100 MHz), matching the downstream MSM8953 GCC clock table and verified
on MSM8953 hardware with CAMSS CSIPHY enabled.

Fixes: 9bb6cfc3c77e ("clk: qcom: Add Global Clock Controller driver for MSM8953")
Signed-off-by: Hikmah Gumelar <hikmahgumelar@gmail.com>
---
 drivers/clk/qcom/gcc-msm8953.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/gcc-msm8953.c b/drivers/clk/qcom/gcc-msm8953.c
index 8fe1d3e421440c42e50fdee1ccfc8cc91794707e..8aec5600e8375752a7882f15fb978bad5309da28 100644
--- a/drivers/clk/qcom/gcc-msm8953.c
+++ b/drivers/clk/qcom/gcc-msm8953.c
@@ -964,7 +964,7 @@ static struct clk_rcg2 csi2p_clk_src = {
 };
 
 static const struct freq_tbl ftbl_csi_phytimer_clk_src[] = {
-	F(100000000, P_GPLL0_DIV2, 4, 0, 0),
+	F(100000000, P_GPLL0, 8, 0, 0),
 	F(200000000, P_GPLL0, 4, 0, 0),
 	F(266670000, P_GPLL0, 3, 0, 0),
 	{ }

-- 
2.47.3

