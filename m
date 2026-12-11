Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997531;
	b=iVjOZet7OUtmjg1BqMrC6J/zumY7MwJnp/o9EjPnVlLzMNwxjivl3hjnCAYFJzpy0eQs
	 3jDRilnkJVBi4iV/NDAkjZVZwr7YlhMKrGX3vMeB/lV6ojQtHBvySJBqkSA9Ge+fiytlm
	 wfywyP5eb+NCxi0UgjXplc1vAHth8K8sfViDtu5AH7l7tkrXyVm6JkwKVcXd6M85y3xRj
	 6QyJqOWVQ0qcR7alv5UmzrsYDc0g2jjDt6eGxHw5nCady5xSDObkLdoa5YThDDZ+13R5g
	 UQXW6MoZdCX07nEhpdB7fjD6EB/roJ1ilRfYU1yVGnXt/Yzg8w8A1JaRIW8S+JUaF0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6AwZbUg9Oq8HJ6GZjPE+8+uFXsTj/kt7D6Y2b/88fK4=;
	b=pp+24ABqsObvBytWaQXycLjqZTH1VsuQOdEklhspBttX6s1oR0n3x/o/bd2qHjvVgYyq
	 kply/hZnqKZMAI3cPP5M/aOZcZUaap8h7j1L1845BfH0ik+WRhG/F/CXLLZDFnYWMXctg
	 Z+6d+0/JSBHu/u0jiHpB1BWmGedBIaQkcfYciAlqqFNJ/KMTfbAfWDHJLMMJ6jo3ZRJMr
	 yuRcxEQP4iwR0cJ/GxUG5yXuZTXaHHqq7HzzvLIsKXBwybTdePNCRChe5PYN2Zv9mx+z9
	 XpwhCnwwqqOjv7VOZVkCKRUhFUg2cAbdD/+O7Ervv6cyy3+B80lrTUlWSlwiaBF0jOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KrG4dRY2;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70A7606A68E
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E70A7606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KrG4dRY2
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-49d05d51553so6768265e9.2
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 05:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997529; x=1797602329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6AwZbUg9Oq8HJ6GZjPE+8+uFXsTj/kt7D6Y2b/88fK4=;
        b=KrG4dRY2zB1StlMtSgjq8VXLPGOGWo6pyH+Pe2cvHure3GfLU1hVEMS0/fyMwpOn0u
         Jbu0DIoYSO/mIVIt9thE/OsSJt/IUdlqQXJnL2SlvmdkpNo/3uV/ZiP+PU16H4Sqf/DW
         yiCbH2jXgHVbcW6xUAW0R7r80Yh6qx+vNiN+te7CbhnZUQeKclOmv6hrKs0poeJQ/qau
         8YNObYF/R9jQFY8lwB3z3YnCjH5oAshFaRmavvXZX2F3FYfDZiVI34TTv1LYEVXcSHYf
         WixE1hV3QrXtOhhN+eglwIzQz1rrDbT1sCdWFu6WjxWFPMGTSbG7IkZ5btg3piztmTXv
         BEpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997529; x=1797602329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6AwZbUg9Oq8HJ6GZjPE+8+uFXsTj/kt7D6Y2b/88fK4=;
        b=W2+u4hkoK5j6AXckX4qnkoY53fIg5Y34djJGWobFPmikNnDrW/+hDsdYs+nCzJ+Lkx
         Vx/D24AGA7tV2+iFJ60TBYQBR2tU6xIUw5RY+gMZP7eESycdwuN3N+cHOYxcXTtYmtyi
         oSH8E0oBsOPiXVjVSf5sdjw2w3OS2IgVwjMEgC0GmdSfcGfUF3h+4dRvIWn2bp7NTP9M
         AKJ7R9iAVkd2/Fy9+YgLzeNZPfp21+7W1osPvlbceMIvoSwdRbwTve6Ropu+KoiG17GB
         T2h4vJ0PrYnvYx/1BemekEEpi94LM1B7yIJ7VgZyxl/Uf/fKABaqokk5SuFFCQrnUeGv
         V1Zw==
X-Forwarded-Encrypted: i=1; AL+hErHbHcgB1tptrWk34YvJEAXvW0KJMRKQrcFBGjMJ+ZnWP4lfeAynQ5FVo7/pnkAIeeIzgm+8aq3EPf4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+E6tJnpXcSunufkBimuiMQem0kz7I3iJGxq4gR1pM9nU+8sYoO
	sfPgA/VyzSHSOpFdKL12dM43lCbU3SedlxQmxZI9IzojwNFUS5TfNb76
X-Gm-Gg: AZFdTZcEBZHdgVjlgo9MjiV4qd0aoKBLUxCWuRKXuV6GmWO6rJ8awZSA7GcrEmvlqMY
	yZ8DGquZYmsvRq9/+l7uqNEx81Z6ZKTly7EjU29ruvbm1E/tONeUBCoJfiobHyzdiYhNdjgcgpS
	oCE5MaX5u7xHnvi54hN4fHuvZC7tkfBjbZez9hu+Soa8ioHzz2F0jgn7n2uLMw4VEJ0m5KA1bLQ
	d6KYwmOjeR+Zn2oErdAiaC8IZvns5vMLCgGiMbJX9EgHFjBf+gCAh98S+fNSWRg6gsWtJ/9yGLY
	xS/PGbwIyHuYV0hCCt/xX2jAf1Rtx1QFSc/wWtxq5JV/xpIFCRvWJpK3IxqSh4u7nYVfxmnZTwA
	ryqDyqivTTONjYuvi3Zxzymk/LuEpWjSKi3nYEC+4vtztbEgAr6TfCAcIvGuqzv0AS/po/T0BKU
	7xjgotmMSwd68oW5G9WwTVs/4SQZXm3lr05XfYkHwqU5CQl6uJ5SMrdnuLzupiH9pIaO88GZ+tB
	WHGm7Ca8cpC7cvChf7FNi0yN5Qb2ypcl+wFyqjJI3eCXwN4LyVQHjWzO7lnO01HW2VyijvAnCrx
	zOWgwqEZs9+7rbqp8vBJRHihbDSo7KTc79hNXSSDxMlRLAH6DRA=
X-Received: by 2002:a05:600c:c4a4:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bc27bdc454mr50167445e9.28.1796997529473;
        Fri, 11 Dec 2026 05:58:49 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:49 -0800 (PST)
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
Subject: [PATCH v3 5/9] ARM: dts: sigmastar: infinity: Correct opp table name
Date: Fri, 11 Dec 2026 14:58:33 +0100
Message-ID: <20261211135837.1216279-6-angelo.compagnucci@gmail.com>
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

The dt validation stuff expects the name of the opp table
to match a regexp and it currently doesn't.

Update the name to match the regexp.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi b/arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi
index 441a917b88baf..40e38d9955421 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi
@@ -9,7 +9,7 @@
 #include <dt-bindings/gpio/msc313-gpio.h>
 
 / {
-	cpu0_opp_table: opp_table0 {
+	cpu0_opp_table: opp-table {
 		compatible = "operating-points-v2";
 		opp-shared;
 
-- 
2.53.0

