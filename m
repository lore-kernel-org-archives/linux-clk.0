Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975012;
	b=i+aBYD3jdA1q9utCFlYCOM5LjcxHm1bWf5+tWjpbj4k0p8w2AGMu9j4G8qqMjzT5FtzN
	 ptOw3vCEZZp9JHX5qCGofT9yxrnZTl6L1ZH8WG1Bo9CfWFT5I5NJKwQNeB4jhbpJfeVCj
	 xHBoTtSp9lQpgXp/2wQt1ph2lXtJsjIHzLei7lqOa5nLMJ+4SpcARPZ2edOabfwBZB5MD
	 Q5+Tc2FkcfYo5knKLZgJYim+BHV1VBURMnWwNcadvm/lmXfnS/5whoNWB9kwYEksMGKkV
	 60VmlGQohJW8yw8Dq0PIzAJiXZ1pxq85dkdgoLRncNgqlMAVuy0B3I99yo/dDC5LQOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+Pr7QCqlirmvfdpI7hyBjPTch9ToVxRDlhzsSYiyfo8=;
	b=09Fc86J0IYmGDY+Ok7bRGCmqOE6hGAdERrlhvzuX4bovFJj8bpdLpcpR+KoqcA/XxFPT
	 AlsoRmjDqVSTkmAK/uwXqdfwvCW5eGOIY17iCOajI1Qw+KPD+i76j2iL4jSYldHQ7XTRa
	 6B4I02LbNLCfqwe6aqBRurCurKuzUwnA24NSdLIaNgCQblORKuSrYbAI9CDBnuSeBJEH2
	 cHJqXJfXKgBPdi87o5mw8u9z/ZjhnyszvXCAC5NZfwtjKEJ3MhEAtj0BfznQUeXscCX0q
	 Se89ow9jorGnjKOur1WoZU6F9rpH4t7rHQY1nQfNbiyPPwuVPrJW+7GIpm5z19mMbZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="F2hyFA/R";
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AED3606A682
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 21:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AED3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=F2hyFA/R
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so1695311a12.0
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 13:30:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797975011; x=1798579811; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Pr7QCqlirmvfdpI7hyBjPTch9ToVxRDlhzsSYiyfo8=;
        b=F2hyFA/R64VrGl5yS/dGUz4KxQaSYRIvIo6SKeMLJdDI3/mX4HuLNdRLR8FErsZWea
         WjwzRceEYFFiCkE6/NhMdQlTRet69zkyuLbDI3YWHfvnGkUD5M5ybIjgjDqyWNtJlmiI
         LwVSbZrCSaoqmNGlRbZQoclZdmREYTki3GxAKf3KdbRZUe714NOoZcXoAKxO5HucTyZv
         3dcF6O9SKBJHMQ14kN6DT4BJqAgXa0/M/8Dd2DAFmOH0x/tav8uKVu/QncePHMCLMQ7s
         CEz7CHP+9bpYDJEXM0/4hzkV08NfWUA7fu0EiiC+eMY4+iUzX1cOX3FNA0+y6o6cJzvP
         OViw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975011; x=1798579811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Pr7QCqlirmvfdpI7hyBjPTch9ToVxRDlhzsSYiyfo8=;
        b=hhOqcIhyBQsUeJ4sg8d7NuvSssQmRctIjldU1BJXXsPu3Gz2+fVDHWS9ou6g8dAqXQ
         tBs4TAUsLGo9OMvxbTGO+Ty5ESiWBZw8iRTUEkMc/q6nYnVvtdzMX7imv0vaybg8p/tI
         dL+pZAIWrJujCTUAJ2N17R440MBhL8vae5dm1byEOdkmf1IeCUsbErTqLUWqY9olXe25
         vS++JDD4d2AOeoua2IlD77yEMIqqdUYkQ5ECnxTkubVSZr2vabacN4aNp1+OayvlZ8QK
         OKq6LmfP7kndGSk06JhmYm1tM+Y9cBTenuxNVhTlwkZ7wQgkYK0mM9XQxhDrGWcCV/q1
         gyXw==
X-Forwarded-Encrypted: i=1; AL+hErGJcOaRxQIPanmrZ9awB4gZp2MKOW9c+UNsGCASYWWZAjqCGRl8HtQJIoM5qil/VwNqnXHsmcdmQDI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGn5JKOAfkDnHvhYcvRDe0yW1PJRVmm8UDOd6vr4BKrWeE/tRjw
	xV4vNMnk9MnhGRbCC1I1vHvjc7N9fRllsYZorY7y0Nh/tFpNg25j8sSuM7D6TY2NKA==
X-Gm-Gg: AZFdTZckqeKYPBZLP/SSQqroaFwIuwXcUFzdF1ZzAT5EVrLcYEd0PUuoeV5h6VYiAiX
	ArDooL7cZX4umONUttE2bf/xUAYiru1a5YESrRRJ3AB8JcfmRRzZ52Bzkyufh69vIl+Shmc1Jf0
	An5AMYRyO70ApHsGYozvWfb29ai7bM2yB6evAcGY0iXuOnZAglAL1UK+GjAFxAuPyyfrsKhV6Og
	lwoiFYLdnQJx3l09iT6twxlIN1ePherRV7Fa/nmSzYr6Ck/fTkTuNiX+6/GF7sZ4skP/HZBHfVw
	vOxU7WSCH1W2MuTIL4Se2QBmzLGL2rCQ/DmFLD0sCO4fU2cnlUk0qriOsHQ0qeHVRWbMy1spPyx
	iuN6uBOLtOTd4146kQKc894BwdrALvLM8HWK4Ze50ymN0vXzBL78lkqg8vOIkHftM95W7OCJ4sR
	Fd72ky5ao3eMSmlhXvKU+IHBF0UaIk6Hd8jOILKtqmsUVj0iLwB86c0VsIRrdVrDCEjTvv0grTH
	y+RehNmgCrmOjyDkoZWEo3Y5nTA8kbKjj2HgBy9H6BG3iVypioU63mEFtVII8jnUUQdFzQIPgvF
	toxvOERzcmVS6GypUUjvFnlz7LO6lHAUUCtZusniAhp2anXur8WFcjTXs3B1U9AhmppTUX4IUjq
	gvNZtPZPrOt9FmX7bmlpfs6nVvczud5yNQMUKzVe16xZsLciFWROT8rvwmLFUy6erW1rUENwXgX
	nuULcd+QtnakCIBWucQ5CKxIyKW29nDGc7FuLxQg+YMhBnxvhoXjUqRfFiYqhT4d3sPKUqsSlqU
	4iwmSH9Kd9t0+y4oezCeTPphlVJJjcw5KZP3QoYKzXdoOOVZU7kcFsMqXjp1ayUWkTFfRUquIam
	MDb403LJS/+ODUBepvYZbnUM+ylaRKxZajiOUVK0hC1i5fk5gzaz
X-Received: by 2002:a05:6402:4510:b0:6d0:e82f:de05 with SMTP id 4fb4d7f45d1cf-6d2ff5e4d76mr1932315a12.9.1797975010802;
        Tue, 22 Dec 2026 13:30:10 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d077ef6f15sm2202864a12.26.2026.12.22.13.30.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:30:09 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] arm64: dts: qcom: ipq8074: Pass the USB3 PHY PIPE clocks to GCC
Date: Tue, 22 Dec 2026 22:30:01 +0100
Message-ID: <20261222213001.1600696-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222213001.1600696-1-julius@bairaktaris.de>
References: <20261222213001.1600696-1-julius@bairaktaris.de>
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

GCC finds the PIPE clocks of the two USB3 PHYs by their global names.
Pass them as inputs instead, like those of the PCIe PHYs.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index b1093fbbc15a7..ca8f802aa3130 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -390,13 +390,17 @@ gcc: clock-controller@1800000 {
 				 <&pcie_qmp0>,
 				 <&pcie_qmp1>,
 				 <&cmn_pll IPQ8074_BIAS_PLL_CC_CLK>,
-				 <&cmn_pll IPQ8074_BIAS_PLL_NSS_NOC_CLK>;
+				 <&cmn_pll IPQ8074_BIAS_PLL_NSS_NOC_CLK>,
+				 <&ssphy_0>,
+				 <&ssphy_1>;
 			clock-names = "xo",
 				      "sleep_clk",
 				      "pcie0_pipe",
 				      "pcie1_pipe",
 				      "bias_pll_cc",
-				      "bias_pll_nss_noc";
+				      "bias_pll_nss_noc",
+				      "usb0_pipe",
+				      "usb1_pipe";
 			#clock-cells = <1>;
 			#power-domain-cells = <1>;
 			#reset-cells = <1>;
-- 
2.53.0

