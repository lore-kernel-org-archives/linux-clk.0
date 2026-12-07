Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676141;
	b=Cwbd+EeaqC5qzKHqCx3MpY+QT6Vdd2bt7REZRhV4rzG97yn7/bqffkmnvCLGJvd447F6
	 k8ylbTo4m91IVzdoZ9TjvXXd/bVqoX8bok0j066fxm+Dtz+T13IHiOFJspfF5N1ZmLHL6
	 5GIvsfC5XqMVhzoz9OQKf13XbSqV2AKLyKwovrvZafRUPZGxwcUakOBoyMOIhhVxT50kP
	 TVJGbUB5IOoIQKoz0hs4Lt3+F+C0jhc4XratrFEsBuJjmTovJj/ywGKghdII/Jk/wT/5K
	 6VoLg84uBelEGi8byJm4sm8mrtyRbL4Y+lC4cXzOfnK0S7nT1CTX9UhKEkDyKYoCHew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
	b=bGsM14Nl+fE0nFVQRYH6/LOHhZ6EbTOqUEK9P8K5QKOZS+jrysklo9xQxKoESPE6d5o2
	 66re6HMSE1IuF8wqKa2lkW9U5fzeMhtuH4BFsmIt0aPn5sdnp4gw0ZnSdsM/6CT0+v9z8
	 6QbNdOF0ky5OTyZIJuqHySMgTw2Oe4dLXVPNYjD8TzzFQaghU08hf+sEMwfACcaY+kSHB
	 uKib4hSF9xMVPNUp1X1UOecKebpqK25S9U5uFgBwSTZBg5fVj3SeRl5JEH6aTva3N+vhY
	 5mKm0gGPQ6peqUuhrkHx+MWb9lfLT64+ByVHUuyhcSbwKp5khNG2axYw5ePWYAtfSHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gDFm9WJ/";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9610D606A6AE
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 20:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9610D606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gDFm9WJ/
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04f61282dso22762905ad.1
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 12:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676138; x=1797280938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
        b=gDFm9WJ//4q82TXn0MWys5Wkdr9b2sa+uYdSlfCt70a0u4k/94AKnqKU97PCFRJeYg
         cwg2DzYzSsweUDDTnz2gjttoPJVCrkPfrjBaLG6F3bloG6rDrHXwHXUXTBP4gC6qARRp
         rqhI7qsv+pSX6tv8RqXFWe1h+gk55/uokcYOwfCcXjlgpFG3O2oRTpP4bqN9VP9us2bZ
         Dlt7+J24R6STWFuLSVkhs+N2QAMhtE65Cmg2LRw/FuOj9jtqNaVJzcjsKWbiTl2+4veC
         10Xu7mBqqKMhZ5ZNiTrqqCzpIPlGGC1tM0PcKnGIOGb4Zf6ElzjtwGOwSoBwa3MWZfpU
         0UEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676138; x=1797280938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
        b=OTB9TpbtFf5vTE5p1hocfyzFsP4vdJ4w502pkJGiv+8zFNP3Q5ysWw0+KifYhL/KRr
         DsXbo8t8m9VwN80qCyaj3o+xxgX8JkHDnPbK/73gAG/o8c1YkotvLe0nWTbBuVCCcXnh
         EKrL2kxVkj/ZTtGmGqb02W3aBQqABqqbL3EwiAFY2DZAywXYNNk2Nu3nS6bIKNF+y5eJ
         4Sz4Yp5HdpMKbmHYFZAUTZZ3xuho+Aj46KzvZXKXV1/IJQeLT2OX9H5DDvWIs3kHrHxU
         Vc6gccecfoIFBvxWqvViIwUeiCFRPje/brc2yhBKCsmG4UIroxz7MVGHTbGMZE3q6Nq8
         rrEA==
X-Forwarded-Encrypted: i=1; AL+hErGMQDMgSuafDi20L46NOoD8uSMUR/bH5CEOQQXLqDWUGvTYUM9m3HIWZupLR5uE8Rs4/Ytnqrm5YOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/kJI6K19QqIk1EqTaw6jP0bmbqESKkKa6mhfnDlqJIEnFAEXH
	q1rtRHNxPS8taQrFIgzXkZu2OOBpYKb9lHHopekE+9HG103Blnexb7nj
X-Gm-Gg: AZFdTZcJ/Mso2k5t7EXkYzGJ4JlCLFn7OXejbY11TDhPAPSSKDEqrFs73ujKX9gkFaE
	HPeIXt+vPUQGCLvingQZMcePWz5chEov10ZzRjdaLlGNVVrOENseBUSl4Od9cR19FoKpDJEn7/P
	yW8v3yh1gkPSgcIgZENXmvAOBuAI61YbbUAQocwkVqpC+f0CLzExC54yGFLfYCOf3zsp5PMnrMC
	qjytdxym8iQDZy8Gc3v48FdaC/D6nYOjGLT/nF7ykLdD5K964tazB7ZAJBCa+JB8K3Oae5ieJeY
	/8l66yUG9tgEVhIvskXTRaHhgsA+DuBawSRbs/buN9wzG+4p2R4LTjKGFkoSORs3f9OanPuXsIR
	x0U4GLFfey9AeyJiscNMyvAxY+PzuBxuKqOm9L3d8F/4mjdfwJuNO8i5Q5wGjbxbtLGanpQ7RLY
	HNLFzFjMzY8VAp86vXUtPYGQ9L1E9RnJ0eoelhmeBkj6HW2wX4SACA85txvUZWfD/hwIiRc9QyV
	hUkYDy0zIfz+AYtRfgNAKx8OileAd3ALg9I0k3WeMwn1epow9cdI3hXzg2wDO0XiX2GytYHxbb2
	G3tQhs+p9pEtWpdCy/9P6xRSN7CsT0lCyNqAPn2xDCT2PsOd/KHbBXCCN3ZlVC/++DtXJLUn57n
	blyXmoaffSKtG3kmzM8R96mgf+KSdWIHJeHgLwQjjfGvfle1IfFgQEIa1Isk52X8pzq6Y018oko
	U0tQ==
X-Received: by 2002:a17:902:c403:b0:2ef:f3ce:1e91 with SMTP id d9443c01a7336-2f1ba148da4mr111749065ad.9.1796676137928;
        Mon, 07 Dec 2026 12:42:17 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm56224865ad.29.2026.12.07.12.42.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:42:17 -0800 (PST)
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
Subject: [PATCH v5 4/7] dt-bindings: clock: ath79: drop ATH79_CLK_END
Date: Mon,  7 Dec 2026 12:42:04 -0800
Message-ID: <20261207204207.55818-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207204207.55818-1-rosenp@gmail.com>
References: <20261207204207.55818-1-rosenp@gmail.com>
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

