Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975006;
	b=w9ZauGMxwHknCCdVCJG6fNHd+S0dTVKFyxXHweDjHqIa0nV0iG/nimYQ/mx2df5lwlaW
	 ydfch4QG6WGvnPiTDi+kufzs428i1D7zHPBiRFQBEMYrc7JL+Ga+Q3VBlM/HXZkyZB8eg
	 SKmBoVKRHKnTAdAhK8zKmTXeFLCwAVnnIGKggu44N1I0Zmhl0GRWkNmiGB5wlJzNaIjo2
	 q+0uDcU31ZOI7fBH4OBELq/V2GKA3GsSvPWGA3ubVSTh9ylctOXfJ0leou+2Lhps8iHEt
	 Z94Eqz1ODOKhd71CPnd3t6SXDSh1nPY+Dei2QlV5IBDKTZN03Z4AsoBq8PQH4dRHp/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uwSkUvnW8DCqSl5KUlHPbkOgDrcUozj0eJGV4v4Id9Y=;
	b=vHKrDDIbsSgp+8SM7pnkAIBD9rS3UCQyXafuKDUTGVij5GIyDXyz//cr61z5OvsIOLCT
	 UaUb9svPgmputc5OaU7t9VpnxoKYPHgP2zk/fIPIsfKwHEP+VHPbwa8vrASR1lJTUxWtR
	 KjhYMINB7UdV7FBjNa31wlUviy2rw/MY+3lSJTkdOaFT4VIozfDbPQ9XEu+oGgxyRuiHR
	 1W8V1NhwBaF6Afu2Errn+xQ7rNnkAUr2i1xH3F4IIP4V/Ah8GauBvjrRaY6bI3F3pCF6C
	 wXbD2+DHgPT875sp4Iuqlq2dtrbFVspV228bZdeCKZXAgU1UiW5sUXlYbsjPxiQ36hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="f73C/+ev";
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E468C606A33F
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 21:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E468C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=f73C/+ev
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so1490364a12.3
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 13:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797975004; x=1798579804; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uwSkUvnW8DCqSl5KUlHPbkOgDrcUozj0eJGV4v4Id9Y=;
        b=f73C/+evJMzKAVm9tbKrMIj9yF9xjxoSlznP51/2kD/fEANH3wLdRCDhj4Dt67TNMr
         3QUfF3Agp0v5MFNkoyfk0oizjoMmrMBGSGm81YPUiZ/pxHHz8jCO+KUr40ShcSkje2jW
         yLKeC0c6nSPGztrkHIQI0C6TqiUVbA5Q/WvEVRq3a3srbzP0HMI5fyqDORtfEAO7kS/E
         KitQpX0yuwJviMh2FoDGs+9dozi/C83Sx47obv88RRUfWNRGPpdb5BlNR24or+QbwH1H
         xQBbgkQhq8s6p6zbQCUZzSLeTa8V86uq+L7ggFsz1nQNCRqHPpMwDs0xaIwufJ2r4NdF
         ZLgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975004; x=1798579804;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uwSkUvnW8DCqSl5KUlHPbkOgDrcUozj0eJGV4v4Id9Y=;
        b=rzLJUXwd0/Vsh8Pya/MFTCpYa9xJ99gNyr+L0D4LPtKFw1UXpbJFi84mTJbiaEVsWE
         QTclxCAqEQk2K5AIVi/l4APmp4+N2gGou15CTV85FW+ZPA57akQcl/fJoxXKF113r9mY
         fBgNgw5kOpnjD15crO8miE1QjZ9gYArKRQuFQWiS/ZmNehIeb8ZBjujjkKElYZ4CXg78
         EL/ND3bKTiXZolEvhXgHwRUkkWnzPhV7lS++BWjOHL8xmHzc4lMi4yIml2cUACkx7ZPG
         sLiInySDyBZBZoRaVRW7Xu0sWIXCLNFYx52kY2UI3tY/cLV62XyEU8k0EI/U8upvePF1
         etUg==
X-Forwarded-Encrypted: i=1; AL+hErHRSPSGl2aI9Ge+XQw7Ci2VJsqz3/y2kdy3lGFO0Lv/Hm/+z+o/NEmfqltjbdSQqLxgwGesaMnV+hA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHS8KE9juFCfy25swQgZ/RyN85pMijhSMrqeV57PGkDOnTP/LEN
	rLkfrPbhAG/Z8HlQ2wGI716+e8fTmEw/zkwr6pvwjLkq0HFu0HzyxUJMTXm6xZz6ow==
X-Gm-Gg: AZFdTZfqva2cRqM9pZcjUsnQ2d/3/D6WGLs2nVVy6Tr8okOoSGLU5A8WhDks1eUg5yp
	W9vUF1rE5RRIPDn/nWeClo9U8Ceqq+TcWC4sIPIzcjxuGc153Mvo4yUKc2W5fU3UAE6HLGh0kZD
	y3d1FNUYlFRZuMQuJisALWuN/UxPuaaor2JGeTCBdwnOCGHWRk5/dwEbxufHqrZy9ZQ51kF6NFJ
	0Pxf4Q+hT9SW5MB4R7QJf5Tnil4sV5piVvmAYAtzEjM9Ev6bjfriJlCErCPckuerVNXgg6/G0Nx
	jgp3/CHe5JdwkBfItcPPE/WK94b6mQzNx+LCba9Cq0G1FiLhXFF5vSPzUq5EXkrrXgwjj5RZckb
	ng6E1MLT8mF/MT6apctWhwCfyaoWkIz4lHlAPs1cQUbczC9lgulChTPLHre+sJFd7uFaMBQjOjf
	3Zs/PZ38Zf/mMamORlCXHVUIa8F+wGwbAvroIyutklKEQn1XAj0DRB0dCpMjR/32FWNnqVjnBBb
	IIqV57OZ5GU8Yff9CpACVmAioTj75kLvGjdH2IwNxz5NTBJnabndRehS77hzZCZ/jsezdiwKQs1
	1YgojQ3cS3/1vwu8kelaso6NyD1f63wMdh8qyJKcRal2m+2fD18CJEAjBcbvuGeE8244PzW5Jwt
	sIf0f98HA1SqezCmN5GFbM6MQydgZZJakO4O8qnMLXTjRPH8HAJlejvOgjvKO7IwKx/EIaV92L1
	1J99GxMOt8MfZOQp2gGRic+1WTO2lvrIJ/q215xTFizINvArbc3lKnvbVip0+iN0w9yu2VvhTpx
	B7I7k8ck/lsB8WzydVR4fERugiGudsqIRtYa5X4Ox477aN83jxsFhL6lsrkx7oYQdhegfWOQ45R
	cAuc9o7HNrBWnEXdQaxgtevnP9MgupU=
X-Received: by 2002:a05:6402:cd8c:10b0:6d1:c8a5:cadf with SMTP id 4fb4d7f45d1cf-6d2ffda18d9mr1461082a12.37.1797975003966;
        Tue, 22 Dec 2026 13:30:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d077ef6f15sm2202864a12.26.2026.12.22.13.30.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:30:03 -0800 (PST)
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
Subject: [PATCH 0/3] clk: qcom: gcc-ipq8074: pass the USB3 PHY PIPE clocks through DT
Date: Tue, 22 Dec 2026 22:29:58 +0100
Message-ID: <20261222213001.1600696-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

The two QMP USB3 PHYs of the IPQ8074 feed their PIPE clocks into GCC. The
binding does not list them, and GCC finds them only by their global names.
The PIPE clocks of the PCIe PHYs are inputs already. Do the same for USB3.

GCC falls back to the global names, so existing device trees keep working
and the patches can go through the clock and the DT branch separately.

Tested on a Xiaomi AX3600 with kernel 7.3.10 and both controllers enabled:
clk_summary shows the PHY clocks as parents of usb0_pipe_clk_src and
usb1_pipe_clk_src, and the first xHCI controller registers. The second one
stops earlier, because its USB2 PHY gets no PLL lock on this board, which
has no USB port.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  dt-bindings: clock: qcom,gcc-ipq8074: Allow the USB3 PHY PIPE clocks
  clk: qcom: gcc-ipq8074: Align the USB3 PIPE inputs with the binding
  arm64: dts: qcom: ipq8074: Pass the USB3 PHY PIPE clocks to GCC

 .../devicetree/bindings/clock/qcom,gcc-ipq8074.yaml       | 4 ++++
 arch/arm64/boot/dts/qcom/ipq8074.dtsi                     | 8 ++++++--
 drivers/clk/qcom/gcc-ipq8074.c                            | 4 ++--
 3 files changed, 12 insertions(+), 4 deletions(-)


base-commit: fe13a9e3e62e03e2d6daa2754c77a6377b1b12da
-- 
2.53.0

