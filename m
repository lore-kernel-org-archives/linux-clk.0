Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997533;
	b=BLWuib2C8Xp1U5kxaKBwbnOmKiiGs+YnggEf32ZI4vIpqopoWdtu7nzWHkT4b9Nn9HKx
	 mU6Sdvjapb/H27WHfcTw3oAsBxA4CNcWlqvR02rhPD637um/WRoa+B/2XCvULo1EVTDHc
	 5hfnf971liQuKuGBcXfO8S2aGEkLImCeV0M0GshOjtjJHdW5cKFXOflG27/eLGjT/3lI+
	 9CdoCMxD2pdLSEsLBEgMibU96QBDpWm1ayhBuqX9vzZYby6812GIkLgSMA+/UL+2mu6g5
	 AE8bOew4xscx0u6nEU3oSK+sI47RT1AQvFGYC2JQ9jzyoWUroGx3f/NF7FIQCbP4Ydw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cpx9rZoOOtFyiZ9r4mKHsHCFVHdoxHuatlorxFbcECo=;
	b=0gmbQskU9Wg6+zjIGn9bztWJ1VpLvZACo6g9sBgz6Tf0fZWiryCzIu9uP2VrRpsEN++c
	 9dNehvD18tJkrxc1yYfnSh0DxhZBzMAgyst3aeQQ+IUz2Wxxr+QaR/Jps308y73HrBIyS
	 rVI0mmVTOc4MyrT2mvH67J2UeusnxdqXXKWnreoNvUqOqgNXZHkqV+u0+J8xKuahd4Jta
	 rOg7djoWRDWnX6PURoyCaLIml9s43RqyntuXcm6yGbnhR1Sua2oGf7lrC522D3QBpYzAz
	 foT5FMki2Gdj2zLZg9uAH3UKm/9N10XrKOjCoTUq4O0zXlHonPV26Rui/lxwqPA0Glw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5clPgBC;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F1D606A68F
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4F1D606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5clPgBC
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc2d6c2339so4819225e9.3
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 05:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997531; x=1797602331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cpx9rZoOOtFyiZ9r4mKHsHCFVHdoxHuatlorxFbcECo=;
        b=T5clPgBCzXTgS4DiMWwTjaaNRdeqJOYiZ+nU8cL+IF7l5PgX8LLPDFa1xn1Xgn3DSD
         yY4BiXlbvjVqWV/C+KZCLZ3LRf3mx4pdOBf84b4LUQ3g1VG/BmFFU02N6VGlEwMrMoUw
         dR/1L/xcNM7xk0yDbIkZ+rAM67YQxUWB3f1GLYqQj2uUtKQqGYM9GZTchKRCboMx96Uo
         a1neDGBNL2A0FXzi+j/J9ekia2p9XE9u2l3+EfnemGOjRIOiwzAkDGA40oSG4Zs00FAg
         uxvw32BRFBSXHH10lQIFohPT074s56SnMDoz3b9Oi40JJQ/L9933HlgKFaUSFhRi+42r
         S7hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997531; x=1797602331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cpx9rZoOOtFyiZ9r4mKHsHCFVHdoxHuatlorxFbcECo=;
        b=YVO8kchDYZVBZBYJWoHSgfE6EnLEdcU2kHRc/iNbqtB653QlGvf1xARwdeYF/Pc1T+
         iwpHvpfsOdG1mOgiW1m30RLkKVE08GLs+Bzd/eWkSQdsYAEhDuGxFoFLCrYkyi/uPc4J
         pEZSzMUE5PRRLqZBKvAs//xGTloY+CyjHxoathbiNnIbBbWEbNh+xSKDCDALm4YdMJQR
         Fs5M6kG2v8jsdLYSoNr0lcl+4Hxs3S5lu+fpPJ2SI3C7ll8ATg+jMesRtgzygSGV8VzO
         iTrQbyfPF7yr/VSmInBzX1PKyPIj5BFWTWXOmdG49TSX49hnlNr0Of+toklUK4sJFmPb
         bvYQ==
X-Forwarded-Encrypted: i=1; AL+hErHHIkzQAelQP+cFUafzBjTfk1Hd5Ctr0VM0vbRYreG7YCwuTYRYdYGJuBKUVHSWPhZhZ3jqV+nft1c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/V/3wfWMbTjgg1tTt6wMs+6SrnC+8EX26LlV2Uuvu0vmmrBQoe
	aCQvPr/QGBW9lLZnK2YZMu6Jq48UhXn6NODJzsn2dPcUHnK1i4lnwj0N
X-Gm-Gg: AZFdTZdNVnybB51S1MOTEfyOCbWHADw0qT1SdHJhLbeOREofdcsVOu/sQ+KTEobS9yo
	8YPZTAEoCDanH5/3vg7JFa5GCjMIC9KvLdZVBbbCwe6nf2gzhk+oOqqXEpfKHYV8VSrM44I50zB
	rglWWuJorW9SUyaFo1WmkXn1j8u1tX51hu6ebnjIjMmMfy+jw4QwzzUicB128xZWHME1G4UFI5u
	TviWkfZkiOgJ1mix8yrfGpqvdtWp68sU/9DcTQrBYxP+BM0DXqHExDBXKXw/GFSFRu5pzD9e0i0
	53EZ9REHUgXZ6U2b+CDAMvUGOOdWnII/1kn/0UcDwj1AMad7qK038mMn+7PIbQkYmqeZXV5dYYv
	S6uya3i1T94EYE5qUMDlcIX/a6b+dsooV8NF3MAVffZeIo/1cwDMM24jy9IAb1zNWbAf+PFhD2b
	T/Wy97g6USpLoFsq+x10gfx+CRpx7VKFSnp8V8bPC+aOpm9KjRswcAcDaak1nB6Xi2Wid9hGlhK
	iN7MElcAWKecAptDcnnCQj9qZKxmRvdy2B6cGZOwfhFC+s4fwA+NzS7hLqyoWH841vDOqjIXjM/
	gVbogbthIh3Tg/9zEflQCnA7phb0TBYKNAzTuJaRzDt5rnHBlwo=
X-Received: by 2002:a05:600c:8519:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bc27a543f3mr53835855e9.35.1796997531150;
        Fri, 11 Dec 2026 05:58:51 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:50 -0800 (PST)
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
Subject: [PATCH v3 6/9] ARM: dts: sigmastar: infinity2m: ssd202d: Correct memory node name
Date: Fri, 11 Dec 2026 14:58:34 +0100
Message-ID: <20261211135837.1216279-7-angelo.compagnucci@gmail.com>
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

Memory node name didn't include the address which was causing
validation for all of the boards using the dtsi.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/sigmastar/mstar-infinity2m-ssd202d.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-infinity2m-ssd202d.dtsi b/arch/arm/boot/dts/sigmastar/mstar-infinity2m-ssd202d.dtsi
index 176e10a298968..74621a7628b21 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-infinity2m-ssd202d.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-infinity2m-ssd202d.dtsi
@@ -7,7 +7,7 @@
 #include "mstar-infinity2m-ssd20xd.dtsi"
 
 / {
-	memory {
+	memory@20000000 {
 		device_type = "memory";
 		reg = <0x20000000 0x8000000>;
 	};
-- 
2.53.0

