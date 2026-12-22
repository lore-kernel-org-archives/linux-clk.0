Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975008;
	b=YCvkyL9fqLNmbG4uvvm46F4U3YWZAD/+RMn0McQOIe65QwRX1fykFR3CZSwo19qXZoY1
	 dmoCNyHI4HYRiGsJjqmfibn0Zzryx/7iNFGrp+9/CQCj8ePnkAIoyFZQ+4gzQEr2fUNf8
	 sAWpsAHliM9Ae8h6ahvWvyN6+r6MXn4XFCPpmS1KdWDTvYhSEKkw07sMd7r0oZO2QERm3
	 EQaFA7aCbjvU02vA4l2o+bP2ZJ5pQtIJHMl3qIpXqY9ftbBpr+zhBaohsuZq+rkhLYVpP
	 zsGJNWnYfxfo7nH58iyBepCkwmYac7YVtB7KroJqf2jv4dhk/apG19NrLoiwvDq2RcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gc+vuTvgrU60Y1vtx3T9i99PLyVOM9lmI6WU4diLJAE=;
	b=loZK0A4A5soBK28CI+Uoe+GjRZ0lOLb8qNKFv9iIq2zbgpJWbAJ5AyTP2vz2eJML7ucc
	 NMsxSviDLGECBIr/76RSAz1JcEhTM0uY9XITN2IDgRSvYOpZV2a/LV5qZL6TD84DpHRhd
	 f8D/Qeg/Rqc6REc/KWdlTDtgnLfWPo1uvVpzXFUkIIc2FYNVoxG/8F8wakQ2APsdHAefz
	 q/z2YHmcvwcwqJTR4WjEggyzjxiJjqIs5n2cAKmE2ldKR7u1zMtXRuO3fxTvaE8erkYoK
	 G6n4+Nm4FJLAGpRZ+N++SbShdm/4r4hQhg7e4QKsWBbxhHp7y2s2PwmercFJAn0Q7xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mrqs8pAs;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFED7606A681
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 21:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFED7606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mrqs8pAs
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d353b3a710so1269514a12.1
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 13:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797975006; x=1798579806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gc+vuTvgrU60Y1vtx3T9i99PLyVOM9lmI6WU4diLJAE=;
        b=mrqs8pAsfeE06rh110BSY0nBGoJlbApaHj3CXFuloWGxgl6cQbdUG+048+vpNdQEeO
         TplB7kQju46RP2hy4gMKzFxzHkKfA4SoUfajYMb8iBFr99RogkDBXC+Fi6OHK6N1hijH
         pYgO3j7qTMKvq7i+QnCwzYQWtfM7CmT6948QGcpMMRDBnp8n0uP6JWngfsfGf5fKtAUc
         g724wHncwHjyAV5oCCRuWCmPj/b8amSyCOZ3QqlpmdUjex4XHdAqtlChtLOk6Woc7o+n
         hq393+MNrdZgyecPVXtKwVLjyudMvI4KIMH78Mwj50McALEHDRGDRZ1vnI8X8J8eOqF+
         dwZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975006; x=1798579806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gc+vuTvgrU60Y1vtx3T9i99PLyVOM9lmI6WU4diLJAE=;
        b=S0HGsm3R12c40P9lwAj/reHPE4geyAns6H+hjv7H3aSWH1QYxyAZvw5aOoIZxqD4EF
         LabHTJ1KTqMgEB4Y1P0VC6wWkPlOkVfxtQkYwmDtD5Gp3Jzsa9d26IJIidwHAPDU6lw3
         Pi8j+Ua9Ao9h6rkcQPBfPeki07tNrrhASRsWvlSCSpfD71sjUU2brpYdQ2kOnWXvd4EV
         gCTSC7P74CUMtaYnO8i1whMa+i58k6BI1UhrfRvR+6H9JqNuGbkDHFSbvjbnnqIu80FR
         GmykBHguOGX0IUWwTdskPEVmbsB7iuw9lficg4kQM0LT5ztzHicN/zKqeyNmxCdCAF/Y
         UHDg==
X-Forwarded-Encrypted: i=1; AL+hErEFyK3YDXNj68HNH3uGXQVl30+hp0OtzhD31sYDyFtw21/I//jEvX6WBLpAW7NRbSN/MVDm0hMGBGE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE63gGn0xDEOGh60T0sQYV/VYHLGE9NLNodykHcbIwK7BVmqEtf
	Atyja17g/vrCTa+HcVWRRQnKRMWzjFiLF5QUMhQIt7olv55lqdc0q88gqTTywLZ+VQ==
X-Gm-Gg: AZFdTZeASGYYKU4mDRVxha4AwdTIzUEoJS6eaQRyxLIT69Bd/aoF4hRshikQREaj6MW
	4yV66LxkxP9Hai3jl298NkVtXyMBaIi0MGojVcYrulTOrQdOwtsBDlQC0bXyBKxJnXLq0lAq2TE
	MmM4t/H/H3vA1ceddjqlCvZUw4/CDI9klGAdjtFHmwoZ3zrGY2pH/4HXh+XvRysnCRXlV2QuonO
	eNsFhZxCJQEmm7vwLcbd0I1xQ02qtq0XnwfPfqF3IGNnJkJzDdhm66dofCaAmGmxHY7XJvkg5l4
	eLmJCGgaaoddi0gBx76W0h4YigpN6PK/LHnzYX3b1LIpBq5BdZYbOI7WQ/rSAm8Rns7OZYoI/wt
	VteGL9/DBJKvKi/XvkcLJRCQEeoqef0/WoP5mMJyiri9+QU1phtmey5Jguo9b2FTsFeo5QxvzT2
	rUhcN4xWfrdfUDG4K3FTpWvJu0W0vkksVZAFSFDF4bS+2G5drKUXlH/PG8Kgm+Lwc12syw8wUHq
	NpBnjqGU8QMV2IQhdt/Pq4vIFEn9/kr9OzdyV7i0h178otEAOPvPzMrfU/iF0zV5WzUpgnzsglF
	Yzlvu8stbh/5FMIuGQZfa0dz7pdZ24ejnZpV81OTn4BHXXCaH7voMuo1HIrY7QpiXh3n//BrgcZ
	1mKIvYZeTWYSxSEgl5B/XIu9KM2QcYFF46wziuHB4qore+QAZr5+e+5Z3xgJiILiCaEwJIk/ihB
	lQCzBxxvF/MiK/b3B4Cn7vJLcbim+CAWaWcKYihaVCMCZxyAtNlvdqnVGRJQac1UMIBVdd8hCQ8
	OWA6x80UoVcRkeLm69C7eoipYL3YUodprlZSywzZKBh70F2EMgpknvek9IeLxSp1XUS3eDHd90E
	bA08WfMdx0vAzYu93tKrgnBN/9PQJe4=
X-Received: by 2002:a05:6402:f07:b0:6d0:fd2c:af60 with SMTP id 4fb4d7f45d1cf-6d2fa0cb5bamr1397621a12.0.1797975006207;
        Tue, 22 Dec 2026 13:30:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d077ef6f15sm2202864a12.26.2026.12.22.13.30.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:30:05 -0800 (PST)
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
Subject: [PATCH 1/3] dt-bindings: clock: qcom,gcc-ipq8074: Allow the USB3 PHY PIPE clocks
Date: Tue, 22 Dec 2026 22:29:59 +0100
Message-ID: <20261222213001.1600696-2-julius@bairaktaris.de>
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

The two QMP USB3 PHYs of the IPQ8074 feed their PIPE clocks into GCC,
like the two PCIe PHYs, but the binding does not list them. Add them as
optional inputs after the existing ones.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 Documentation/devicetree/bindings/clock/qcom,gcc-ipq8074.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,gcc-ipq8074.yaml b/Documentation/devicetree/bindings/clock/qcom,gcc-ipq8074.yaml
index 1c9854a5c5720..75047c00af317 100644
--- a/Documentation/devicetree/bindings/clock/qcom,gcc-ipq8074.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,gcc-ipq8074.yaml
@@ -32,6 +32,8 @@ properties:
       - description: Gen2 QMP PCIe PHY PIPE clock
       - description: 300 MHz bias clock from CMN PLL
       - description: 461.5 MHz NSS NoC bias clock from CMN PLL
+      - description: first QMP USB3 PHY PIPE clock
+      - description: second QMP USB3 PHY PIPE clock
 
   clock-names:
     minItems: 4
@@ -42,6 +44,8 @@ properties:
       - const: pcie1_pipe
       - const: bias_pll_cc
       - const: bias_pll_nss_noc
+      - const: usb0_pipe
+      - const: usb1_pipe
 
 required:
   - compatible
-- 
2.53.0

