Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544649;
	b=SSxYTKjBNoPqlMAm4h2FTnIzYjPHftEZneyzRqaxiV/yIL9dhb4Go7ZpjPScYIK8NpK0
	 NNjIN/lixCEgqtWvfPVNTFpivlWpw8r+vHYrMTX/YCBKSrTf7gbDzrPcIsKcYyzAHMGIB
	 Xl5+/obK148oi17YpY46pRjRn9dd984EVvXhGcVLDBHsgd3M0XGPy0yUyuiGzA5kknk8K
	 WLtbJu2m1jRW2ctf9N6DMLMZV3OgweU5+2RfI7/AM3HOsLlEX55h4qe7Ll1PKv5OeP9Br
	 4ZAe/gPRM+LN1iNfaCCKdMvo8GRtXAIjbAPWo9KDc4nYuaaTmlTJNEJ42qd1cuat1RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PaQBBg1MQp9A/Uso+aNtFqHLMTxW3qpA8+XQaxNyPnU=;
	b=RoxtM0SnQ7eRCIlvPrQixalSqgjtuO0eH6mTFDGtDtkqJHn/4ug5H8pAWUEkbVIRRc+G
	 esqo+nYtet75vmDvMMWE+i5QreLcCxD3Tubs6IRXrzhBWRIqcxbjwshK23lhUJmBgw1H/
	 W0G19p+wSk3aFOCiea02wsz6UiW9PlD4IJYUnpmMtaPDTT54oZNFKG9InaxaSkdqahF7r
	 7t+XhwHsOjR1+yUfKrvTIJAh8ORUAoZb9CrlWWdnFlugPzZtcdfV3Zn+KTx3QBTCmzV5u
	 VZQ0rx2CeqeosUIq8cZ66BkY9YYrQVvMH+PVBC5unRJ56zF6X4EbhuWnb/v1smm4wzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bmbtl9Uy;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD93606A684
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 11:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD93606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bmbtl9Uy
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so41855545e9.3
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 03:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544648; x=1799149448; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PaQBBg1MQp9A/Uso+aNtFqHLMTxW3qpA8+XQaxNyPnU=;
        b=bmbtl9UyCb72GYtpo4KOHlqbsgukjcXGQwwDLfP5McnEKb3BXw/YaUglEEY8SAnI0L
         JwJSWWfdawtN2HT1E7HTcDglni9PKESxY4aTDEVfbu1QbwHIXgFdrIFNzFpW0S4eZxZF
         vcGmDAcO6rvZFuXA5vgGV/5PJc2CGcbMMllFQi6PP/oOwJKF3d/4CEWM+8GZLwElmCdr
         TO6SAU8KaVJuotWk9dtJSeV179JBaK9P58MaLpBF8/wC7Xy63axPkHd9wsX6Z70GhCyF
         wLAzk3RlQZDShv6ikBAjWx1j8eDs3jlTz9OwziKGfqaKAl2bAirO27WHETXz3cg0LFi6
         52Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544648; x=1799149448;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PaQBBg1MQp9A/Uso+aNtFqHLMTxW3qpA8+XQaxNyPnU=;
        b=wCIyoULxXG6gFBqas7sUd/BaGQUkj07AlDLyssYay+GA2LfQKQmeBMOIIkUe9M3ogq
         6qzwkIpHnBdr5tSQU/rvjMrlocKkJRN4q8+l1SXm/U7nb2iwKcsarufozJkGO8iGYq24
         VHoyYIfNUQvYHptGAZtjSSpPjigTkLEFtiU2oaUF/EQyqraFLSt9s+4lEKaw7+cVDdiv
         mTCuMWKUPc42sbLoX1CtcY9CT23p40LHAVZfy57CWhm+zPt8YjwlRlG7Pi7jMHBHP3oE
         5Od7WtTyUfk3Y4yrcZ/nYLJQrSoZ9YgYdABPAD9rjQDGup+ZTcF/4usSrJ3c6KRIx0zU
         VKkw==
X-Forwarded-Encrypted: i=1; AL+hErEVDkrXMlH8H/4XC5Y34k5qb6OCv/gLlF5isDEa/RAVCJSTvecgPdevQy5nVp4KzrnmxO/teBLDYlM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpEIoFNUIPFm7RxeWv86+pr5DDyfQNMsLOjfFj+2RwCTarj2fo
	/wHrOKJmWbcuwCU19FvvLVqTf3aCf/dPFzoc7Nqg0D267pH7WAVBYyx50qDG1RqDozw=
X-Gm-Gg: AZFdTZfgREzXzLOKjxFnKDKsR5VpVjV3Ny4eZi9QyqeqRzCx7WwnTYZXpZjpoz4VVJB
	MWJ6HicgixXxxuqxW0GSlhvtpIjqfdRXfc+YQI4VXOtTpHL0O6R8oA6S/Ko16qpPIH0kKUl+FsF
	t8f+be83QQGJTDpHG6NS+uToo2FITx/u1tRM1cs/wOfcwtKT8gByt1OpeUYgvorxP8wLjYudesc
	PU3i2rB+noByCEXGvYNacBRh4H9KweHif5tDVLZ1N60fV49ihxrFN8QdNufE1KbYE8yLJJovFfT
	vpAFMHbUixGwIUVV21YQVmxU4YHhRei1JgsbO8r0dFFUZI5Ms75g0ydYBFjHuokDAd7nBMWeZvA
	QLR8yKAh5xLv13vpu9rSJoAagY53gblB8NURb1RF4pOU+2bbgUE7UYhD9aJcgkSrRnAer6qtmIv
	L4OiMtzyFxLnW/ybvNHKqmT6OGGbewYGRp2p5/LxtdoSaErB5MSkikkYUnx35RZ9gl/T1PaxKrg
	NRk9L3gdb3wHMjcNripLWHR0tptghuTPz/iPmG0pFJm7Ou/YR/hLBoXtkiuPGg+l1li9sL0sFQR
	iJPNjtzcCQZ5M0mNv1liKL9ALuHnnsl+2FyLbBh2dnAEzQos8VXH06nYOAOcCA9OTZP117b0Zc5
	2rIPmaLWZNZ3WvTae3k5DtnJ3QDyuCYgiUNbnXwW8vv85T8OftihKtHKII6ti7He2ffnA+DiJpZ
	fTaFM=
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr367302685e9.24.1798544647839;
        Tue, 29 Dec 2026 03:44:07 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm775495545e9.9.2026.12.29.03.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:44:07 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Tue, 29 Dec 2026 12:44:04 +0100
Subject: [PATCH 1/2] dt-bindings: clock: meson: Add S7 audio clock
 controller
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-s7-audio-clk-v1-1-3e46e97f5e82@baylibre.com>
References: <20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com>
In-Reply-To: <20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Chuan Liu <chuan.liu@amlogic.com>, Jian Hu <jian.hu@amlogic.com>, 
 Jiebing Chen <jiebing.chen@amlogic.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

The S7 audio clock controller derives from the S4 one, but it has no
PDM, eARC RX or audio top clock selection, so it can't use the S4
compatible.

Add a compatible for it. Like on S4, the controller sits in a power
domain and provides resets.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml b/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
index 75ddaf8d8091..a1b32c20c209 100644
--- a/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
+++ b/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
@@ -21,6 +21,7 @@ properties:
       - amlogic,axg-audio-clkc
       - amlogic,g12a-audio-clkc
       - amlogic,s4-audio-clkc
+      - amlogic,s7-audio-clkc
       - amlogic,sm1-audio-clkc
 
   '#clock-cells':
@@ -120,6 +121,7 @@ allOf:
             enum:
               - amlogic,g12a-audio-clkc
               - amlogic,s4-audio-clkc
+              - amlogic,s7-audio-clkc
               - amlogic,sm1-audio-clkc
     then:
       required:
@@ -133,6 +135,7 @@ allOf:
           contains:
             enum:
               - amlogic,s4-audio-clkc
+              - amlogic,s7-audio-clkc
     then:
       required:
         - power-domains

-- 
2.56.1

