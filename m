Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997534;
	b=zl6hVl9kxYgBgAhJjosU2dVaRec6qtrSZZFQin0YVv9611uwUcB5MA373xyLfTzectOC
	 W0YHAlDl5fqjZn/Xcv0xppdk/zdzGtzQZUW60d/VHG80h+b4SHLbTO0hzGPqbpZN2xGF9
	 0f7DvQwPMWGlJRW9JRiWIbrRQ99KyCRmAAYHDpRZzRuy+8TT5+LQNYHmuVpQ7XK+5UYi6
	 7uf+cxh66L9fPLf+D7AoXik/cIZ95lX9Qgh6dD0mYIVJfzNmwontmW3/wJzR+Wv6JR/qY
	 Pw4SjLEd7IGvtO8a3VqulMlalqGTFenikA8GI2WUr5MQI/3oWqYBh0dneXs++5N2d3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+rQJPCkn9nxI9T9N4XHQUnDmwxg08o2uFo2bcLt2VFc=;
	b=nZqBYvN0Tj9VytF+a7pHYL35NyOlnW/x9gALMtPcfwCjrM0lGwUFpqoOZ/pki53fW9Y0
	 MxI5ws1bbg9FGnet9QKrLVLypmTkiI+9hPNlP5mIDzFbmKB1tbI5VA2cr+v65kG0546Z6
	 kTpm/XOuYcpEz6YPxONAFw1bE2DV2JGHdHd/dhWGJCJDeO6ST9VmhUOPtJzv59XMC8gKT
	 TAB2vgJgUz/VQT0zaLvY5o8IceCoJqcZzEUlbJDNjtvvn3t0uMp5/tKnMJVQJkvSdKG5P
	 JwAl9aYdiGdiaQjs2ZtNbbMlo5qyFmOe+HTiGeCnGziJUurE+5Q9ZaSG3ka4T9FBkCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmA2k2bu;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD98606A6AA
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD98606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmA2k2bu
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso10119295e9.0
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 05:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997533; x=1797602333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+rQJPCkn9nxI9T9N4XHQUnDmwxg08o2uFo2bcLt2VFc=;
        b=zmA2k2bu8fpj3QA5Pwu+imcrupYRz8b9zO9VFb4k1DB2PmxvzkwlCvn6iXYBrDXBWW
         HS8JU3W1rIYbVUnMJenABLVWcrMRsi0dOSU/ZOdDuThCmYxz33nFvXuj12clo2n/OiBZ
         QESLa7mDE+Ktzqa4jmqD9/DX/wPrOkEJeMTwySm8NskDTfwjnEizMXYn/Vlv1/AI9bM6
         ZLAnhz9MxC55yprJWnq58LMV7RXoI4OJ9uqDGzwuL7nxLAWVbzbfgkWtp5QPaD+nKGDX
         AmMqJ7EbWO5a0y7Mm90cRl7CT/9PsOCAtjji0m2cLKHBN/ne+JvQhrNgYIt88IajQU7o
         t/2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997533; x=1797602333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+rQJPCkn9nxI9T9N4XHQUnDmwxg08o2uFo2bcLt2VFc=;
        b=ZYjtVx3W+lKP9ShwRZTf1Ilu0iYsIt49hq3tqKFGg0O6zrCvKAomlqtt/fo+XUKGpj
         l+we9u0VJ+0kcRJPlR9wQrdaCVa9I+RrnET+Pp2V7AmytIcRt/wUQ/aPkDe6NqtnlOvx
         pQhcbIfRjtykXxpLzky5lQLOTF06NkBMHEw1/L1aGkoRiumzing/2IUSUy/ivuUeixke
         Dh621SCSmosk5uXb1BrJtLFVVq6KM89nadI/VF8e5mAqR25rGRrR6ryTOebbwR4bqKYm
         bZA7BycFoPaWps/+7PsNaEN23mIPNZvOzZFglYVyMs9iUDqsuZ56fb4DGgfT7sRZ+RHF
         VI/Q==
X-Forwarded-Encrypted: i=1; AL+hErEUZcJQHeSqsQHpfEoXUTkIISFY/qCYJe95H3uUAOo8IIhsrrfXFjSIePE/AbqkaGdpi2aNqYaLV+E=@vger.kernel.org
X-Gm-Message-State: APuU4Z//fCHrpb8ZvO2HHE4CD33oU0xa0GgSy+z+4fuzF0YLbLKnaSkZ
	k58BFd3RpOB162iqSQBVJjLK3fPNPGX96p7896nY8BMh3D5Eo0+VDVZ5
X-Gm-Gg: AZFdTZdJAZyl3Niy+YG8GQDGu0k3FgFHFAJp4MyOjN0uYyZvHGFSptWvzrSfLyc5BaT
	5f/M9liq0Yt0A1BX8FbcClYLOvbf76iGzaER0I3y5RUaBQaVrtB1YdOQAPBX1+7+3g29oOeJ9j3
	xZDdCEURBFfPgRcbuOtRXWeyzaihxAbzkafHRziUhrb9B2UYIRLGyC1oVA3pZKC/YMDiOcxjaQ/
	cFRFa1ok1Dmu9Q3gI6BVsrvXme3mq6tc6rIuh4+3jvl0cGGafmQAi9Ap5DfrK04GluiHAQUjkAt
	OfN4ui7rssEW+Uqb3rXbxdG4oFTUDfZd/8FjUbxNij7yDhIpoVNTfB1tlAex94xwI7vvd9mpSgQ
	4fNwJH+Wzw2cRoGOZS2iA3yOmkWQFOQhcXlDDieYNJ2c1P4HVkSBE4Uut5yR0gNj/+eCfhN0g3B
	udJ4Z1dh0VwdKttsaj2luwfi8kJ3HaMxi+E9Ib34u7mGFcQqUmnvrmn/Ul5cVrHlrR9En2xhgBW
	AH6hR9mieeTlGB0cR2kCT76esNrVyxX+I8xshuL3nybpBTLYyF1v4QtWoDCWIg/yYVjaQfpc2bA
	gnkOGx3cIv3GYYbnTLd97maO/rbqiaKHo2zanSX5QCsmL9Jnom0=
X-Received: by 2002:a05:600c:548d:b0:4bb:f744:73d5 with SMTP id 5b1f17b1804b1-4bc27a20102mr51804225e9.18.1796997532854;
        Fri, 11 Dec 2026 05:58:52 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:52 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 7/9] ARM: dts: sigmastar: v7: Move the reboot node
Date: Fri, 11 Dec 2026 14:58:35 +0100
Message-ID: <20261211135837.1216279-8-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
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

From: Daniel Palmer <daniel@0x0f.com>

The reboot node is currently inside of soc and that makes
the dt validation stuff complain that it wants some properties
that don't exist for reboot which is just some glue and not
a real device.

Move the node out of soc to fix the warnings.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/sigmastar/mstar-v7.dtsi | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi b/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
index 3eeafd8c71212..db661e189eec4 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
@@ -73,6 +73,13 @@ xtal_div2: xtal_div2 {
 		};
 	};
 
+	reboot {
+		compatible = "syscon-reboot";
+		regmap = <&pmsleep>;
+		offset = <0xb8>;
+		mask = <0x79>;
+	};
+
 	soc: soc {
 		compatible = "simple-bus";
 		#address-cells = <1>;
@@ -105,13 +112,6 @@ pmsleep: syscon@1c00 {
 				reg = <0x1c00 0x100>;
 			};
 
-			reboot {
-				compatible = "syscon-reboot";
-				regmap = <&pmsleep>;
-				offset = <0xb8>;
-				mask = <0x79>;
-			};
-
 			rtc@2400 {
 				compatible = "mstar,msc313-rtc";
 				reg = <0x2400 0x40>;
-- 
2.53.0

