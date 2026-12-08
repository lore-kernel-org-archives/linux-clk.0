Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772200;
	b=UL6Iuu+ia9HaDnNnn7KvwV89fSfsQvxG2tUFUg3C7zIhGNxL1ASfolCQ1AEzLAtb3wUC
	 mKhzEyIp7axjIOSU4TlCvAbQa/T2tpnjhkJ5BBqZUFjf3SL7btZD1/HqKQzbGpLhOixGI
	 UW9RerqnxbHgQ2OCJjQ5jFSGJ6h7BRMRsYxkWEuwHB0sJXk9canfs3D80FtG/DviDIOMO
	 Sqq05Flohz2Saf1UcfK4fqBUYeghN3n0YRNsZA4ay5v98qbFjMgpkufZ+8q88B/eGfsXW
	 kBind+XDZZJlXfDsx/fEe5w8Dj6qqzfDPiDGnz32pSZ8Z6RvzHpeexK/5dlV4xRDk1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
	b=ggSl9kn37bMVvh9uzbG1V8BoTDf2u2VBLz22f904Nfp/EO/oUPhTOXj/Xw0LGxZsh7AW
	 a26wUU93GB9dsgJC+jeXe6F7SlNQcn1zlwZExvcJJ9wTYf1c9+kJcX/xFxIQ6EVL3B8jH
	 aHw2l1iw/upmDxFsCQNXjLituCFq5p7Wd7qJZsP3pfdkdCWBnq1UFKkrc0YKsExWrf8J8
	 9NIBQG1es7eicqak6sSUo7UVV2LSxBK2i6efkhOnhZYOJfYGF70YUhNKYcmO1AjdXO44C
	 gALs8WW/QEUE1GB7clPpZyC8J47VlSjRXUs4flfQlMwfwLdq/jwZa4AHyaVn4X5h+Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFFEsNEx;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2514E606A6AE
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 23:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2514E606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFFEsNEx
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e07f81c279so154236b3a.1
        for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 15:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772199; x=1797376999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
        b=nFFEsNEx+fZlzy5WJuRqZUJQNfO9yWdelhLLjS3MYrZdszJ/HfZQgkF5J78zfCp3yy
         DAlXAP8PxP96dYVPu5ctAUnLHYbWlyZvulcnRqxysDBj3zy/pYdU+L/mv794JYPz2OBE
         5L/4YKBKw2LbE7U23eJVHa9wBhJs+aPI3VZPB3pMei8cwqx9Bp9hjWIGw3GhoD2uKq3B
         d5yYkJ35LvUZt+AE7eaUxZQaQ/S7mimSGbous7nAJr0TM42R4tJml5H6YqcKRJybuzlY
         UdTlGFyWxT9R2Z3knOkbPe0KJgH0pstYHl87O5togFVLnujOoA+lVciPlvaZO21zPWJ5
         wsVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772199; x=1797376999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
        b=WQEtUc8FN50BqcRyK/EjOtNCW4lP6wLAutl4Ex4HjGvTLeAZLwz8xCEdsrgcuVXqxe
         ktN52b0XGTweVyAeWjWWrXrkDk2npoU6u8njwcYgrBWwFy8vsc1sUd/AFDPzSBLXDVJK
         dYxdvGrleTNMQev5YU5HrQ6idlyRkV8+3L6ijQ7kJk26LS+TIlmQvue7cTzhOH4pWAzu
         mpnkmNclHl25+EU/UDxkElWRgNtBat1O8L9jreHM/TZPu9dkV6YJq32OyMCXIEkTuVtq
         7ZpYddAp+6GwUQAqpiUECUs/YP1A02hJTq2ysunRy3X7UVdc4ZqczBItgwDVE1pXjwZn
         a3KA==
X-Forwarded-Encrypted: i=1; AL+hErGn5qx5muQz2akkCL1MAWp2Y1BNTNJ4NDRuUN6UO8TS7pPP+7aq//L8YiZBz2w+fxPbIsdhiyZG+TA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxVPNxPKHSP3kMOQEmswNvflBsHLd2k7ekCJ6bg/n+r5B5W+Xt
	pwSNLIYsky8qg+ZMav393B0tp9pdpDEP5WFiGm71xBoiFKgeWbbbJUpX
X-Gm-Gg: AZFdTZc0zNyh55q62WrNdpzI8yvch3cSzqCl0nf3F/5ETXduKvMuP7gadI2N4JT4tYs
	j08rloWi6dH2yD+RsFjyptEVt7f7QIi14T8a/ow28rL6oUIINaL2TvSIP9mReDjIC1SiJH03bmU
	eurT+O5wSIsianmEWh9Wj0VU7EwYXJFpFFcTyTfbdEnbHJuMK13YZdtI1nApHSfSRfqlf3Jl4Ml
	BlXHk3cvquvfYiDrtS3HqZwYIj84spgGNjfccCqSWDVC6vOkPyrfbJnXWq6Ra4prKKPXurELYXq
	At6TjJXiM1ipwZdOKfbq2O5z+mYth1wCtQAIDRq9fOnrvRr7Hg5tmpp2rXZagcA/Hb7QPcD0apR
	0kBM8ZEGThDl71GnkhSSzB74I2zlCoEbmsedg/9kadvwSAdO1u+e1gKuFwJssIWC4lF8TUBO6ZY
	BX4EddtxZ+/yt6H+GfBHUG1d1XzaSzRGFg5dONOixiJbUf0tzZlEhg142Qf35Vz2k9vHtxEsnxz
	QWkAHPLr1gRc2meABlpHw2pU+uks2ZmGE0gYvE/skPcAgDudd6Fgd//AuUZi6ucWt2xZhn0K+RK
	bW4iMdGHa+BJnqfvMuk/5n/AAucgys79md38uv2U8iFmOpQEw/quOJGtsu5eFD2fWs3wshb9rRy
	/fXRzWpaMg6n5+QZURJhC16KDS9c8dpdSKAkxKGq/W7BxtGJPetTfoCtXUn7PJeJKd9EG3R42X0
	SuaA==
X-Received: by 2002:a05:6a00:b91:b0:8e3:c5fc:8de6 with SMTP id d2e1a72fcca58-8e4ff6de794mr1233225b3a.25.1796772199448;
        Tue, 08 Dec 2026 15:23:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm218265b3a.5.2026.12.08.15.23.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:23:18 -0800 (PST)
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
	devicetree@vger.kernel.org
Subject: [PATCH v6 4/7] dt-bindings: clock: ath79: drop ATH79_CLK_END
Date: Tue,  8 Dec 2026 15:23:06 -0800
Message-ID: <20261208232309.156415-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208232309.156415-1-rosenp@gmail.com>
References: <20261208232309.156415-1-rosenp@gmail.com>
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

