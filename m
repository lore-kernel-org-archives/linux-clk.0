Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916921;
	b=0iT27zgZls1dUcaHxq0vcXvTkl+Noj3O6CogY6mbWZ8fwHYNUyXPYINX6GtXW+c7jUcl
	 M+BKZKH2B3IcVmVl3us0OYaP00LcPEpAmm+FauMr2gUaLM37nHYj8lM8iXALi/cVIxpbO
	 ff3FV0IJogQb9T5VsY/1XZtAya7dYNEFtKUaU78Gd+jJ/VkYO1XQ0Q5kIvEKRd+5z3N71
	 X1a5g+ZysIa3KWrvu1WbLHKnfFa+OiSu1k6jCPAhC/aIhyfNAmOnx/OyVieJgVyL5ewSt
	 UTs8I8UYCjncFCcRbwu5/SoYFZ71TERJrzxSwHv7gEaPhkqlG+VEsnbl87oJ5qqbn5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SoIK+pGyTF/yB6+ncd+7RFRH+m8FzRAqw9a6v/kQYAo=;
	b=ezcI6l4jJN/GPZ+AyRqOK0H7kIzZc0uUrruh4TTNVo5s1zSS3iTk92g2LjMMzXPz+Odh
	 cEqXJu8ftcqoFiXkf9Idpabmw5Ma1bPUgcvK9y9fGjFm9+SVEBR7ywq70WiMVzG5z7EOM
	 cp5YfksticR7yT/KAGIcjMsn0IXbQ7zxBf2pzJpg5Xk3iq6cHZqtPk+Fgl7tu8wNO6F0q
	 y0AOaSaAhAWdFUvgD3mDV4nte6lhvLUaWD+tyj5n1SUXyJMr3l49/viaTbSmRYqwi9bsn
	 sFL3bvojCapVPYvgGSx+pg4WKQG1yFkDUf26IADUvYNDEwOIpzuK7BQkDoVh7XRqcSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=et7ha0sc;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F293A606A32D
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F293A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=et7ha0sc
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so853674eec.1
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916920; x=1796521720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SoIK+pGyTF/yB6+ncd+7RFRH+m8FzRAqw9a6v/kQYAo=;
        b=et7ha0scJvFTsJjd6tGSoUWMVxXY+LFPhSDN/Hn7CEkXtmI9Z2Wo/LaEoA5d4x0cts
         YiYzyRj2RNXONdMNOOxZVY/MhUXL09RNVsJlyhUwfkoAh5uycOi8rP9Y8Ns7oZM5E1sB
         XL5OCQwy0EhbgBMI6FFQUN4mw/rKwePUaO9WIaaFwC8COPQzzOPM9xudSNIx2D/1fofK
         NZDgGXEBEeRtVIqBAGl65X2IF6SuOyF1ZYsJwCo/sS2Z7na1Myi44NHBCUAJghaLOhUo
         V3gGbPfndW3CCwi5kmOGEJTpdmWa6x6XCWmPzXzfzCpiJW797NcaTJQ89d5SqlUORF3w
         uFOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916920; x=1796521720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SoIK+pGyTF/yB6+ncd+7RFRH+m8FzRAqw9a6v/kQYAo=;
        b=2lKc4vKIKLfJ+TdMEEkNDjm2NjDtjQKx++Z+yYohgga3P/hbw5hMDCdjl5Ja+s034C
         no/XOMtHUID3UJ4sKV/hPVJ5rNSrrL1479Xbp/c9gmvHV6P44+D8uNGfebqWfjO6ybm6
         o+4HYd6GkEqFZ+RLKF6675R4AqvRtiOn0W675bf/fpBLqUH/c8RoFCZnbM9sSJp7KPEI
         FWgnG6U12uvgPCWI8rR3+sTygU7fTdynz5urP4spyUNsE//YbEV4NVB+xUS2fa8P2cpG
         X8FlsBNo7ftltooxTQShWIq69el3XPBdzlmSD4pMKGRvocShuzf1yP8KuuiiZY1g5zHi
         BCHQ==
X-Forwarded-Encrypted: i=1; AL+hErECB0xjlA5Ol9z9XtYnEX/pMVheeJ0H6BrGF8/mV2kVRIK0IrVLc7Fsrz9ARUiPFQzWRUUTsmr9wkg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oKDNGRLRbILYZtzbWw7PvUOvneSIxrfJTxDW9wHDn2Qa2JaRo
	4Eb2Gu0QrZy+KZCED/AdEBHebY28TcyFPh5buwUMCQU36ikNjezYmgeW
X-Gm-Gg: AZFdTZf4mSxDSWUTFaau37J4NY9X/+WRAEFa1AYEalt4mjfONsRaxW6a18uR24CKU/C
	4SWH+nD42zjFthiqzBXaZLfY/uV7MvCsiZYS1N4WmSObJ7OgxDaBYNnZm64osarvh7z960NCp0c
	bGwGRX2xEaetyKQOVmCYFWqg7np4EcgSKtfuZVqo0ArPRsuo8bR3uvPvKZb+2YsQq+OYRxmv6Qp
	84GbAXdBAFPsLA44IRtdzrqdyLIuEzCWj3O876a8AwBCi8TmztjN2A6eZqUOA3bHkqN1W4Y6T/z
	PwT5bERH8ssWxEbHD3zPnnABzVJruYIgPJbVIQu28e1lZrO/Eu+FL0rJwxWLHziG/ZVMEtmjEo9
	oteNzLgofguWn+MTNoTTrKX3Bdt8Hzc0hD2aqaKPhRZd6WnpS2ikkMeSB/EBwND//EJ1pjdrrxQ
	QPpnPHKQB1hxtujM/3w8zE5An9atT8JuSENwklDOlSvjv6GCaBRb2FTBY9uldTx/PPPgVpXOQUJ
	6DyjOUN1baPgyxrANOjD4Oc3oH9XNKpY69RuPQa/9KL8+tEKrToD9dE4vCkWYST+LC7wgcoPARK
	NDU44tBMQjqO5/9Q24Ub1A91ezFzdPSy31spxnKtlw==
X-Received: by 2002:a05:7300:bf27:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-3856c9a7dd1mr32202146eec.3.1795916920186;
        Sat, 28 Nov 2026 17:48:40 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:39 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 22/33] dt-bindings: clock: mt7629: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:34 +0900
Message-ID: <20261129014745.3375923-23-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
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

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_SSUSB_NR_CLK
- CLK_PCIE_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt7629-clk.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/include/dt-bindings/clock/mt7629-clk.h b/include/dt-bindings/clock/mt7629-clk.h
index ad8e6d7f0154..6c7acebda6e1 100644
--- a/include/dt-bindings/clock/mt7629-clk.h
+++ b/include/dt-bindings/clock/mt7629-clk.h
@@ -168,7 +168,6 @@
 #define CLK_SSUSB_SYS_EN		3
 #define CLK_SSUSB_MCU_EN		4
 #define CLK_SSUSB_DMA_EN		5
-#define CLK_SSUSB_NR_CLK		6
 
 /* PCIESYS */
 #define CLK_PCIE_P1_AUX_EN		0
@@ -183,7 +182,6 @@
 #define CLK_PCIE_P0_AXI_EN		9
 #define CLK_PCIE_P0_MAC_EN		10
 #define CLK_PCIE_P0_PIPE_EN		11
-#define CLK_PCIE_NR_CLK			12
 
 /* ETHSYS */
 #define CLK_ETH_FE_EN			0
-- 
2.56.0

