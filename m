Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772203;
	b=CYqqmderSeWI1m9ykknUhFxNuqrKSsPY5UUV2QJKjB8/a2MtR9qhg5D5Zv+jiPqBBe1M
	 3i3uG7VGddwaFMgudE3XLmOMoBS+bO17AZAXgYkvVITb4Ku9WomdzNoR39K6aHr4Yx0Lg
	 +LYZeqh6tGtVsuWieqKztDaV5ElY+2PD+5QugoZWAlPDMoPpRI/7nYmpZbXBZtqZob2He
	 jCtq0iUPQy9oc4ysamUftawtufkSqPmcGVnGzZ+t1LTXPpVCV8UiaAD4T4nCG4zgYoA0R
	 mxbObrvjeN/Hjuh7RQ34UIfOqxA5HObQUg8py8F67B0yPpsLIsdidHAOEEfyONmrlfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
	b=UnMexXhtS5V7rOmDGv5xBweEwC9X6VXmh3CtyfTYJrjJ3ZL3Qs6iuz/froNSmTXzqpve
	 vYVBq7YHG9UnM9i8ZHlZcqLPeV7t8aSjkqxIH+Q2k0H+tNVuf12gFV+h+11rZxw4+nUYJ
	 aV7cLgtqYpESvxAzX7b+WFZrYostSTk6/srsykuCLMBKcAYtHHZdj9h617wfee+L/xaqM
	 t5/WcILd+cmzt2mwzFyBmcgKwFaNLiRZ0S9UeSPG3XJ9A6l0Yg8aXWTfEFlX2fqrBL8cV
	 UFzdJfh2wMqiknWHOoZMrU0A34lIiGEOxCJOk4jDZpfbzUR2PysZCkMO69xfU/9hHPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wb+7FNOt;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A5A606A6A2
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 23:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A5A606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wb+7FNOt
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so119216b3a.0
        for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 15:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772202; x=1797377002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
        b=wb+7FNOt6uewMAPCeuTIFQVoVuVZor4MzzA3gzyXRNwokcx06pRAF8c2FJmtUVDmq3
         KqgDGJpr8ejkZvMbUvY/W+XobJB8w1r77VpwnV3Q4lJp2thy+VmfsJRsBBZx7CpcFLWP
         e0Gjw8ZmExm9gQwEIiJqTPUyBOFz7Z20BvknLvXYctjzhgiKiS3SQFQSXaC3HqJg1LoO
         js3jnCdH8In0Kr3iDpktrhWXBQAz2xGdFPrnedLQFZErkPm12zdk+tEX2Aw1h61sjysK
         RqsClZvUaLigvLkGxH6RrYZ71e+jcirayYbNptkPbr1aGNlfToO0gVf+HfWvlXCbsl07
         9IXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772202; x=1797377002;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
        b=SWfh7tSs1yMAKBqy1yqQ3Qra87AdAbJno9fKLBrcHesLJcbUOodb1XBHh5RC6viYs5
         dbK+vF6Nl7hmvVnkyy6gWBsagPZtNEaeqGAeeY63ac2BDnBmrbhosMNHUWDLvroJGZY8
         QnShIkZh+wF/synnqyOy2yzIEcnNPoh24CxjwK2XZ9ypMkKNsObWdyWl6vDwidxnJ+L7
         DBmxkbIAQ0GLmrQs37oh5OJGSHvU94RKQx3J01kU9y7t+g9oE1W+EMwlxh/igaRd6pbv
         irz/gP2xWrTtGP7w0Xa80Yc8Vet8CtuPIXzuerTVK3xo9zxaxSWyXVuby71a3xz4TWMc
         +pmw==
X-Forwarded-Encrypted: i=1; AL+hErH9QxmrkrXFdUnOfnoXzgGPIwJ+jtrlolARhnkXyBSW+uY5ZwYfdOdV7wBRZzEsFof1EyRbLtCG6Kc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGK8oQhLp76L+BzZT3jA+d6MhD1EgSsPuzdHeVXqYwGBk9VjFAF
	lZRe9wMnZEwSBulCsxGo15BK1jsBwo/hhebBzethH+R9yYZ6imGKYUmZ
X-Gm-Gg: AZFdTZd834r7OWKQjYuIatdh495Q97xh0EoW0hc5pEKUCQFaaflQUGjC+kP2BxIJlNN
	R+ptAYyK6wX07CtU/YJunKJv6DpNFXq38Ji/W8uD/CEXb/5ut//fbhPAOpqHejo6uCA0gfjmqww
	PzsE588SG1yxPNAcYUBNJIm1HwtdhS9g6wxy+vux8fnbBgngRG5NA7qXKu3DNLP77e9NUja9cxd
	FdkDP6lBfzrHZG60LnJJYcKvul9LrD8sCRG7m+2AJ6jAocZsb6ZGFy08HmZczS3do7U10cx/th0
	JVdb4jk31BqMmK7i7eLM8PjSZCOY4HKw+D/kVg/vwhlPEDGCmOCBvjw51koaYu2vlJFrNIjtCXj
	6p3GmWI5BA1RIrREkHuKfZDwCzjbTWU+cEsmZCCY/WzmhvviUYfR0bIGuXVa6bBjuXWZ1/Uz3+K
	qrtwfJ8ViFatjC2xNL8BEa5aG4pVwER3XKKJ9jB9/Wuoa1gArBTLYBQBJ5cmzht8OsYNoRADKkM
	EFF5KGtU7kmOTic+cIAxUe9qfTULn2Qq3N+ULwB7BKXAoQIiT8GmsGuILTsEyRQYIsaQiG4Lavk
	rfOHSy9048Ka97CZUzGfxUhGDJv2/JWpO0vd0p21PVHa9PDa4CJbvbGxTDaHehnKH0IpVKNzbjJ
	TkkkKKlrX+BAHj8HARK+bJXsJx6EVYbSI43FifVOrMay0NLW6AhHPTzlRgJrBwHSgNJUxs28tNY
	BKrA==
X-Received: by 2002:a17:90b:5868:b0:3ac:83c1:2c0 with SMTP id 98e67ed59e1d1-3b86f8612b7mr1098872a91.64.1796772201988;
        Tue, 08 Dec 2026 15:23:21 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm218265b3a.5.2026.12.08.15.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:23:21 -0800 (PST)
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
Subject: [PATCH v6 5/7] dt-bindings: clock: ath79: add the UART1 and PCIe PLL clocks
Date: Tue,  8 Dec 2026 15:23:07 -0800
Message-ID: <20261208232309.156415-6-rosenp@gmail.com>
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

Add IDs for two more clocks:

The second, high speed UART of AR934x, which is compatible with the
qca,ar9330-uart one, can run from a 100 MHz clock instead of the
reference clock.

AR724x, AR934x, QCA953x, QCA955x and QCA956x have a PCIe PLL, which the
PCIe host controller nodes need to reference.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 include/dt-bindings/clock/ath79-clk.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/dt-bindings/clock/ath79-clk.h b/include/dt-bindings/clock/ath79-clk.h
index 27e31452544d..57d966ae9722 100644
--- a/include/dt-bindings/clock/ath79-clk.h
+++ b/include/dt-bindings/clock/ath79-clk.h
@@ -11,5 +11,7 @@
 #define ATH79_CLK_AHB		2
 #define ATH79_CLK_REF		3
 #define ATH79_CLK_MDIO		4
+#define ATH79_CLK_UART1		5
+#define ATH79_CLK_PCIE		6
 
 #endif /* __DT_BINDINGS_ATH79_CLK_H */
-- 
2.56.1

