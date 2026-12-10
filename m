Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933840;
	b=Ran1OjzM4LIUNguR/vMe7DJdE41l8Zc8JF3WpKktuFlT/LFRVTlUbG2ElhyahMEXXhv9
	 c1DnPoDmpKWfT5GY5q3F0i1Dm7H8aa1/D533oTv0ax9O3IKpX8D6/i5zEgGWRwsvqKuRN
	 L1awlAKFfwFhZSrjiTnFoR/Nt4cOZ6BRreg5/L2eQjODsWtJ1trDFuWm2+alRwO8nGmvd
	 k9oo5bgFCOUurFec7N1q9r5UvAyYTBH6nVYLJzzGw0JoXdIZnYrV1y/dZj6hLxhtdVbIX
	 eZ0384PU1PoPfhNVseDbqivUDIGv23nXCuX1CLF3oY3G8s+UHmZUwQyv9wOHsPYmUFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XYsHkPjzQgIm8rz0/nzpRXGmbbQyC+wUFRqtQMI5oUs=;
	b=C4pibeOl4g15+EX4gTIfwxQ6WMCZZ+8G526kQSrAoH2fvnTo/oI0hSrnD2To7QxKCRmm
	 almY53EIhvp/h4F7jC0Zc9MKmxj1Wxv+RZUgJ2vxDTJRXM2eIgubCss4XMSBUljuHavdz
	 bIsgXY5O6chAy8fSmdn7rvIh1VxbjKWZdtkBO7pp/fduzmxemhqeUUeCK0OfxWGau1aqv
	 gHcm+ELc87g63CHdskixfbHh0HVJSQ08HM1JWC42uX5MURVLZgjCK0Pvl/y6c7UTwPbyE
	 z/Hxm9WMo/Im7yy7CkT1RtSQUPN1GHdEIJ1ACACo4vHRZ1LxXNObL+KDPXDBt/sZxfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hC0ygIPT;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 129AB606A680
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 20:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 129AB606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hC0ygIPT
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f9938cso326918c88.1
        for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 12:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933839; x=1797538639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XYsHkPjzQgIm8rz0/nzpRXGmbbQyC+wUFRqtQMI5oUs=;
        b=hC0ygIPTQTolsQXpsceGuGbG8AVEVRcB18aUk2zu2I8UGuiNsEZVLhLXC/UHmACfVT
         n0PHRQORdlruQWpiVyFyqOLljiTmrW1pGSxgBL9Ac+bJhqFdPrgJot9TvDXAvvIT7i2V
         d34eTpnXutwP57x+L6UwRzkNm9L9HY6YPZzfzAlQuYcrPya7LLsKA6BlpO8ZMZWp91Ft
         N4KvoyE6J78o8CXC3odwfTJ5Jd107v1KG/vt38pwEoaDyszVHmh5+LoMbVXH8RMujEJx
         Rb+C4abnIjiYn1CSbRydoOeYBHNnx9XRTbQ0ZkG91hPP6javuTTBQOKN1cl88galmelZ
         B1uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933839; x=1797538639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XYsHkPjzQgIm8rz0/nzpRXGmbbQyC+wUFRqtQMI5oUs=;
        b=AwBPvcQq/xJkFYgwlAg/ECmlU4sLH4AI/y5taVGSt8LSX1nxannMNebEvII6jpI91L
         M4kO786S1oIhI29t5+bljyHhIaHWZ5O1ZfyqChXP6z0ldkdhC/O8ekpM+q6IkHkLE7bt
         FVArW0xjXmqUfzj1fCKOUL+SiagYDvTBzaBgL1JRTenooEXMnjmZ/IHPINZx494c0g6W
         qFTlQxCu+MKIN3XyCbabj2ZE4JNDR4cgCfSGH0n5MWulKC/di5y18uUTBX6VwhhJGPBX
         jq4D60ym0RcWmdzqoDF51h7tIJ2koflTky4mw/eHZEdoCo/5mqKGX5C8OGjLXQSAFq2/
         P8Hg==
X-Forwarded-Encrypted: i=1; AL+hErELB+0ppSwX1AjM6CRS8JXYAlzw8frif3GEaCwJdOuY4C7MLFZLNvCaWKKqn65yAag7prc694OEYng=@vger.kernel.org
X-Gm-Message-State: APuU4Z8m90a6fjJYSpL8Q9VvQHQwv2Vp7JRdmAkSFrEr9zNTUmleWfkf
	aphc1s1iY98yFnD8KbJDpLi9BxizWGeiKMRpZ8Sj9OBxDBKI3fe0XXgw
X-Gm-Gg: AZFdTZdyvT9Wc8Evm4zM8dVyOMwSzCaPw2ut0Z6qTalFgpC04F2V0Rix3i1YtkByFcn
	7gsd5UqbkCy5xICGFKAdvc7q6GggxW4AYaEVS7ATP18AuSXEKX0O3pTxkKgUPNNm1GoOXUgpDvB
	XOCzTxTl7tMCJGvJChda/y7p+0Q+9NhsVis+6xU717ibGmapn59We1rRz6p7uMBkOq4e2CX+nkl
	U3uD8p0kx8PJ7KfHSxXM7nDbz5cciJe9JTMGumnhVfztY82TK7tZVaZAGkmuVPnIFXfSa5lSisq
	N8MKQovV/vS82WU1Ye1VeiiNEd8Woowjn9I14J5mLHSMh2ViV0Ee3XAnqlFJ0o99pDrls+vXdzu
	d3c3M4WdB5lzpSq8DZzJAoStVA8HgAK0v/1zXBq1V8X5YoHaxOTjwss4OtbFggaYPixlRgZPndB
	tqNaW+6HHHDciN9APLsHFdUzS8Yc9DXrz6IbNQXpf/+zjV/ezPCV9rABcwNB3zLtVcdDMgk/Vcf
	ybSIDFvVs4oG2kIa9iQELtiRvOOkVvoNASuA7pl2Te12bPUPfBxc9F3lMjm0Imxul+BqkL+HTuq
	pwgEWs7+t+/KF+eiY27K9rQGfIz/BXlmdjdr2mxy/TjtV2fF5bVvYxn7zAzaGWetowl7kDJxbcB
	dneF9No7x6cLDhXcucjwj2nZ/NeIK72zHjKy06r0kkkoveNB+kp0J6y7mj5NFwD4CedH1rioWey
	6TmZU=
X-Received: by 2002:a05:7023:cca:10b0:1b5:c7ab:b57 with SMTP id a92af1059eb24-1b614e28aa2mr530525c88.17.1796933839100;
        Thu, 10 Dec 2026 12:17:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61570253csm786758c88.7.2026.12.10.12.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:17:18 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v7 4/7] dt-bindings: clock: ath79: drop ATH79_CLK_END
Date: Thu, 10 Dec 2026 12:16:45 -0800
Message-ID: <20261210201648.76083-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201648.76083-1-rosenp@gmail.com>
References: <20261210201648.76083-1-rosenp@gmail.com>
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

ATH79_CLK_END only counts the clocks for the driver. No device tree uses
it and it is not part of the ABI, and it would have to change whenever
a clock is added. Drop it.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 include/dt-bindings/clock/ath79-clk.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/include/dt-bindings/clock/ath79-clk.h b/include/dt-bindings/clock/ath79-clk.h
index eec8f399b9e6..27e31452544d 100644
--- a/include/dt-bindings/clock/ath79-clk.h
+++ b/include/dt-bindings/clock/ath79-clk.h
@@ -12,6 +12,4 @@
 #define ATH79_CLK_REF		3
 #define ATH79_CLK_MDIO		4
 
-#define ATH79_CLK_END		5
-
 #endif /* __DT_BINDINGS_ATH79_CLK_H */
-- 
2.56.1

