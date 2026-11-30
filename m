Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059462;
	b=PG7H94f3NJQohUUuEH8aE8aMIiDFTMd1ONN3AESnGddRig6yfsxbWGNBu+/GUzFpKZJn
	 G7m5JFMjeE1s5HYj47dARdc89WBH/H9sSHUnHUHZlFpd0r3ahtLFAcRoQ8wY/sfTiXJ+T
	 qKvlZMxOKBxdBfFeDYw238sGF3n30BytUyogZfHT1AQzHylJ2SZMaj2IoRDt1HEc6Q58q
	 rBxX+XicTkXnQZIheNSiElSCATn6x9wb4gERw85UD0IlgGgARtyEPLq6CsJvvnI8qRzA6
	 vHzFL/kNjGpFkCZDgLa5Fh5bTstFpFht8sPzTDGHokToUIKN+8zTA5eqqPLCKZ51ouw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059462;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dlyM8LZ8160Xk/WGiZ4OTZ6xlqG6xxxO9wME58yDA7Y=;
	b=3CP8FljmfQ/5DVCQgu/BmNpKXVOD7oRKYG6TMHBlD+p1ILA/+1iqfo37jdoZz8ca74Cw
	 FA77qIZt6rYxTJqVztkPb3k85UeY16Jn+NchB/Gua87XQQxQbrY1olf2eiyJf/WwIvZlQ
	 CAmYMje3tJF7bDFkWHivhYU33sdty6h2ExzutKs8vjsMVmG7q9hpTOo6HKQ/B34JcP1yg
	 v5UIfDfCtZER8Nt1f+28iVzR6ciLOrl/vGLivJjYHKgI9HdrdlJFwq7U5OGDMO4ue6zXg
	 IiUke8mqF3Gd8danvp+cMNFNGuu0B1s0K6/Y593VzTWxz6+bDoNlHVf4w02vGljTwzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QwKujzAu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870FE606A681;
	Mon, 30 Nov 2026 17:24:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QwKujzAu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18E6C1F00899;
	Mon, 30 Nov 2026 17:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796059462;
	bh=dlyM8LZ8160Xk/WGiZ4OTZ6xlqG6xxxO9wME58yDA7Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QwKujzAu6vSEe/E0vkW04x3MHNf+ciU9aMzKqyb+5tLwz9pEhsK8QtWqMO5SVCFvI
	 zq8BIi8sfDA1/kmnmY5sLuOZX9+QzqpzZI4vEnuDnhgn1PhSJCVwwIqQ7gCMSNEpfc
	 oTyRfdBqwxmeRzY/nEkDiYeahmVQxibPOdeQsw5eSOHirWDbiP5xRrRsaWT6mlsHaV
	 RmLNwlk/92etEDYqCRuD76NCZj//wi1xkywO+lSffJ8w5WrCfuxyyhmWryHEcbM4dj
	 3NVIEYWF0/kiIM7CM8VAZbbk8IqnC9Nm7frNBivydMQn5Z2ZI5uF9CZX3UNedN0bdB
	 xKdWgFHckFGQg==
From: Jisheng Zhang <jszhang@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v3 02/13] pinctrl: berlin: use u16 instead of u8 for the offset
Date: Tue,  1 Dec 2026 01:03:35 +0800
Message-ID: <20261130170352.12853-3-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130170352.12853-1-jszhang@kernel.org>
References: <20261130170352.12853-1-jszhang@kernel.org>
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

The u8 may not be enough for newer Synaptics SoCs.

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
---
 drivers/pinctrl/berlin/berlin.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/berlin/berlin.h b/drivers/pinctrl/berlin/berlin.h
index 231aab61d415..7e7096842eda 100644
--- a/drivers/pinctrl/berlin/berlin.h
+++ b/drivers/pinctrl/berlin/berlin.h
@@ -17,7 +17,7 @@ struct berlin_desc_function {
 
 struct berlin_desc_group {
 	const char			*name;
-	u8				offset;
+	u16				offset;
 	u8				bit_width;
 	u8				lsb;
 	struct berlin_desc_function	*functions;
-- 
2.55.0

