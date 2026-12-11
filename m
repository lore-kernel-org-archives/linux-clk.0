Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997528;
	b=d7WMJN61i06ZQTJd8lSOYJTa+u7i+S5kJn7Sahwb5IXYEoez0bYSYyIJGMTOnoTOFX4p
	 lAbcKw6hrVywkvofiPKf/TDXiAFA9IejOTh0Krzd5MZG7xsu1jUL4822HgXsfYjSJVNFU
	 t7cBBSRcHEf7qV89pe1WQmTdxHbBMtu6vRAxDrVVczlcuqwXvIqUU0ZAM634S7M/12UU1
	 9UKwSCs1UVhEqi7aCy7i9uoG5Fxgv4hcU3137oyLFb3m/YMcY7bvEfSGAgjwNTmT76mHL
	 mL3MpvllB/RjO1rC3SRq/IRssNj/eQgYmRhCD+rFdiC5o/wQFrnqDfYuIxKj6/z5uSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wAfhTkJKtKfZKV5P7/YKNwxLOw/dJTSTyj1UnsoIw4o=;
	b=KlsfVmxvjIO6Xb61YrEB07cpd6Sxk91S+SyXArMX1iErZ+hOlAdfWOfh+XPWQlcVIIrZ
	 f4KQW819OyBXg/Aisth5lpd1m5jCSo/KUbC7XVs5B1YzcurnHZ78TQt4EoXoLyBBxSH+Y
	 /p4QoA1LJxXIEOzL1ysgblVNLHXHJnKpAz1YxYqXDyIqsgm8nU7Uue7Qn4VLPfgXs7dyi
	 SdvW3Ki52Cjdroqmh6zQh+umDAvztmG05HvKW6j1Uf3hag8EDL6+yNkGWrV7EvJjiNtd+
	 nXPYjixBCRiS4Ph4WXddEUf/CLMRaJ85VsFBYa6G0FjjImyMzNxyy6XoL0tnCv3MQXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zimGLAUt;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA0EB606A682
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA0EB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zimGLAUt
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso462040f8f.1
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 05:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997526; x=1797602326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wAfhTkJKtKfZKV5P7/YKNwxLOw/dJTSTyj1UnsoIw4o=;
        b=zimGLAUtpXT8oNHqNRCpszz8zCfR6CEOZUsxG6NnYXM0kqL6M0ZbRadYsb2OlANuZt
         dmzc7WruF+boj9Ix57S75m179EMZv+6R+m5mlP+kFTlx8vwTCdDV8uFKLZb02swLTn4f
         tvfrBRREEZO/N/ibgLdoCnwyFw/igYwIpUR0Hb4Q25owmbsgzWuyymONqZH44hXcCINo
         WBvWObgUtzLg4PatHPAJUE2ynFWSRR/CAfpxHJZes5w0Ry2Mhtgz+Efh8s2oaptv8HfO
         +ZPWQxtGUnx8mM8PpTFy3WuvlkJcIW8ds1PKafdmup6RQCT5U/TdrF5oyHXCr22Sm2WS
         oHuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997526; x=1797602326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wAfhTkJKtKfZKV5P7/YKNwxLOw/dJTSTyj1UnsoIw4o=;
        b=yW8ypZM5+HSK5awlHOepHLq6ZZxVD32EXj1WBFa3zdm3sTyLQr0BjxvkoyP5pyhKWI
         SfGwMXGLz0Rc8LomJzcIu9gldYcFXX2MawPyWNLsUurVO8jscZeF9JKwuQgDLvmc8Odu
         PyAkWe0v9TVzxCoqZA2FdJGd+Zo+S6NrJrN6vPfLERrUKVRfIyalsyIpr52Mei+PWA8I
         xVtru47FP5V5LfG02vVHk3CCXt5AbFo3rvb9yINRvkTh7uixkHjhJBhKgPMfxPm+6aes
         UIa+qeaGCkXhYcR4OvHUGr8ddpC/Ct61zd4wkyvBMN6xr57WugpJ9JubC5klJld1mrX5
         ZOLw==
X-Forwarded-Encrypted: i=1; AL+hErF7x0/qUbH3K4P/zlKhbzx8SVl8E9wsDy4XwYZ9/1f7uugOwv8yxbz49wobaEAjVxMP0XXYiG1IjiU=@vger.kernel.org
X-Gm-Message-State: APuU4Z//EQpLCEiEo61fw0N5+1lWLTlbTVL5hWjX9oKv+YpszrrECp/a
	woB80f78Eq/kzkjszNzRPaeLH+uVGwxZCE54aMSbBu/NCHsD4j4XTfv/
X-Gm-Gg: AZFdTZdPf3hOMh/l/3dRVyaderNA1lC2bqVabryn1buxJOcUOTSLgyWGzXIg0ltGpDI
	UD+tRkmRiRsneQSVf4Z0W4qcpsqWEjYV2ruOoVGJ1KFzXi+BQfBsG5Cs34rJTZIi3H/Li2v/lZA
	uAh2ollZk/ErgDJNuNy8ENG31El3Ccb7P1dILoxG4CLv3JibyBnIlVaHt2QUHAXYaZ54jpMSefN
	UbGJPkE/1wKQQnbBWeziwCHYD3TBwi1zwKtUgePKHLawtXU7o7ZgoA2Qjn5tg03ijcPe8/xt1rS
	B+VMLQRVSN1Gkld4whN7RDmxmWhP29GaNmXw84dnl3vLDyUjtSyBOo2hK1XAm8q9vfhCgoWtzs5
	ZBT4K0hMnKioNeRGPpnODLq0wd8tyik3u3Plh9LWBbUHbnopyX8eWFFBPhA2Q6E4WETPDj6ME7q
	dsxGuTytUkfiLOBTLiWq1nlMKkcXXrnhNpl6K1HLDf0QY0aikDWVAabaFFn6gzguZ7ka9aDJKur
	uclHXgl7mptSIsVY2qrlsnsx4B8/h71AtqvZivDPW1Onl11g5xhcQNFOaaIodk+21EugfJwJzNN
	jNuMN92Ra5f8TXCa5kA2h4OVXKq4ngKh0S7HMJOPL/Ts7SGShm8=
X-Received: by 2002:a05:600c:3111:b0:4bc:309d:86a8 with SMTP id 5b1f17b1804b1-4bc309d88b2mr163985e9.9.1796997526070;
        Fri, 11 Dec 2026 05:58:46 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:45 -0800 (PST)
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
Subject: [PATCH v3 3/9] ARM: dts: sigmastar: breadbee: Correct LED names
Date: Fri, 11 Dec 2026 14:58:31 +0100
Message-ID: <20261211135837.1216279-4-angelo.compagnucci@gmail.com>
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

The dt validation stuff whats the names of the leds to match
a regexp.

Prefix the names with "led-" to make the validation happy.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 .../boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
index 99f5a5603dc7d..71da10d9228f7 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
@@ -33,11 +33,11 @@ vcc_io: regulator-io {
 
 	leds {
 		compatible = "gpio-leds";
-		red {
+		led-red {
 			gpios = <&gpio MSC313_GPIO_SR_IO16 GPIO_ACTIVE_HIGH>;
 			linux,default-trigger = "activity";
 		};
-		yellow {
+		led-yellow {
 			gpios = <&gpio MSC313_GPIO_SR_IO17 GPIO_ACTIVE_HIGH>;
 			linux,default-trigger = "heartbeat";
 		};
-- 
2.53.0

