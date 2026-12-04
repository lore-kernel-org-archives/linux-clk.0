Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394494;
	b=E+lOll7DOoFjbDFAf130w195ybmxm9B5DDgWWZo4vIEeGd00gVDpFRR+ya2wT9Cjq85Y
	 GFtJfgh2kP7k5XYPHavw+xrzUnNR07TQ6OOP0tw6l0wf25Whjiw7cg3dRc2GGNOnkYOwq
	 bdC/U04oqqf/LpC04kTeHgrLJPf7gs93CRCcWb7UV3MsyW47xbIvjH4jngKvrigEnlY1N
	 Y5J37Q3KuQ4NeXCRW/QfTWvX3kuVyyzkkAdI1B/pXYmm25BjwhEkHfRnRtmExY3zGr1eo
	 8Bf+lqZ5gswOH5SAYy+p4WTiKVKwLXAybYU6rgQbGWq+aUM4ybL8JR4GRaAobNiHSjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394494;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dlyM8LZ8160Xk/WGiZ4OTZ6xlqG6xxxO9wME58yDA7Y=;
	b=WvSpezv93KKoxdm30GBbu7FI9Hc2hRbkKCnZEv5yGOETlPtgnnOUL6q81FNUA39+IUxj
	 k4wDidHoJh6Oihbmr0DT8BJCkHOLRfNTFg/eCDZIGff95Pz5ou8lOaW/CogOtOFw53K1d
	 yxiApsrYcQRxNIf9M3Pwdt3e2S5gVjeZZUwLHxI8XNJpjhdfYXVmiGjNE7kJpQkGn4dLW
	 Nf3V/Ct2vq8uw1n/lT6LhlYm/dcpZSxmQU0KRkiYEG0vyzZt5l+HA7gxHFizpUApYxwGO
	 kiOKgi01MiOfuWX0oaOw2cFvL+yU1WPgMBhKiLA6VeaqsK5EbhowtLPXenogPn6aJ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I20+jTSG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 218D0606A333;
	Fri,  4 Dec 2026 14:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I20+jTSG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8F9F1F00897;
	Fri,  4 Dec 2026 14:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394493;
	bh=dlyM8LZ8160Xk/WGiZ4OTZ6xlqG6xxxO9wME58yDA7Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I20+jTSGK6dioKvsWbB1ztthDbIuGR5tAo9okSSB0P2XL3AIsnULCKFb8NHCh/NZy
	 ttRXRvzsnQaaUZagmkJtzP8w5/GEQtFYe8H9kAPZhk3s+1O8Qxn/MRH8EjsbVUWY7d
	 QlX/dwADbSwjMnokstxJS+Xaimjt2ixn5Vu1jZjKTKBHSs3YG1peuHHH5diGMz8HRy
	 IvVd4YY2VkHmtUvaT9oscLoq+8WaKqv9nofNhNG2/OXYM6c0ot/3CGGul8ckjONHmm
	 cnBsrgVnG4fIXCa8Mha8MpVIps639IzJC1F/DWbhsNpqU5Nem0nzRcTLTkfLL22Ahu
	 9aiQGD0VQGZbg==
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
	Philipp Zabel <p.zabel@pengutronix.de>,
	Lee Jones <lee@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	mfd@lists.linux.dev,
	Richard GENOUD <richard.genoud@posteo.net>
Subject: [PATCH v4 02/13] pinctrl: berlin: use u16 instead of u8 for the offset
Date: Fri,  4 Dec 2026 22:07:15 +0800
Message-ID: <20261204140732.31223-3-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204140732.31223-1-jszhang@kernel.org>
References: <20261204140732.31223-1-jszhang@kernel.org>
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

