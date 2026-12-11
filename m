Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997529;
	b=3Snh6DkNZzSgKUVXjoxx32Pged3dFe8WHlWcvHsvV4PRfm2zdQPV8YROJfR5OEAFvy8o
	 6/5WqmPwqrGP0KM2hCEN1wiT+1ffIeNrIAvxSvLg12cDWAc0GHcPTF92MiSwMkWJ0Eu6u
	 UwHYL9W9g3HgvteM2DbgE8LYYyjLFhpauwQBhOez2BMjpqnQ0uVTRqB0wx8XX9dRl0L98
	 8mdnvCf664AWOYG/spUFJFLHxN/++rMhB12H+4XBY35Bac2q4cRjbk23MJGe/qBn9y1Hj
	 mIU2oTMezJX8k+KZXiVIPYXyaMMsozRMHcbVAL61WUGF4REKVe4+uZtC/HWucLH7cpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NsmtBKeSqBP925SKgMHdxnNOCeCbZZBCm0Oy9kJAc08=;
	b=y8c9S/4MYGDaiE+n0cVXkCQgtmIjaCVI5O1QddswntDiUhx3qp7CdQtkeLlS5mhMrO0v
	 O/PFMIISLI/R36nY1fIiYwlwTUntriG9LjNUbKBPB2SSnxmO3tpy7VDCYHu4ycM2y8m2z
	 LHYxNlyc3pcnJ4xi86Q+kd4oD1Wg3UzeZgSvpbIP8zCk0ZCTlfU0+p7vZ88LUcUJFXwW3
	 4ZISVGC6phC3J4BCKcBwUOlQVfCRauBEKDB1wjEx190z6f4ai3inJXxP5Q/38OBKPIcKs
	 kN6Eyy7A2Mb6RPlHnxGXHhNvj0v06tH6wAxbSmOdTXRbaj3jg05RnhtDPNHy139vL2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4m5DQc+;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F544606A681
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F544606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4m5DQc+
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc20334795so8506585e9.3
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 05:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997528; x=1797602328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsmtBKeSqBP925SKgMHdxnNOCeCbZZBCm0Oy9kJAc08=;
        b=u4m5DQc+/LRemo/CHMyVqkwI0FGC9QRGEi/HvlRC76BrW2sAel2jSeu7Vtl/sSXswY
         UawRovrooWMoYIOcLxZM56IXFVvffMtCcJXk9Df9iopW1fOl3t6Jc65CuJlTbYEjQ1jq
         UidiTU/R/FMxzBCpbA/1cgQZJC/ueCd53q7GLwsli01J15QdtnJNQik5dGm35HrTiwd/
         bcWpUgUsC5NohzY82Q9fsuQGZGKKuUGEtUV7z6uTpNEBehuNaLnvpnASbnA6v+OoSy0v
         LBWyLkzqLUwUtVHGOYDm/u4Ar1oCZUcB2K0i3wAIt0MgYs9e7dgXJwORP62wh+sFACPg
         ki6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997528; x=1797602328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NsmtBKeSqBP925SKgMHdxnNOCeCbZZBCm0Oy9kJAc08=;
        b=YqU0J57zYpjv+q2KkTcWro/pb5APWbiVaYr5Y8NZV3lGJZnrwJBJUaMEbRMgfxyVUr
         tb7HpoI5pImrPbyFNVM/44LpCUEN27USpYwwV+9QnPfQxggVTm2rK+RmRERIYrWMnCD5
         35vC470Nd6/HT4OjkkdB8EKneO6JA8SV9bgQnta6fyrLX49gT717Ryah5aB9BmroA+D6
         H4qU8FpIqY0sng0aCcXBj72vJIw2wkpt0uwsWBEU9Zt3Smb0t8uS1IDWXVA84q/ANfBW
         NlscLPSy1ZFxM0Yr0SmQGpFuNOwRBZfuBBO6361VTbTr6mz8tC70YDgDe+ywDYJK1Wsk
         xKrQ==
X-Forwarded-Encrypted: i=1; AL+hErElZ9v9X3CaP9YRrahDi7jIpEjOWs8xQe2L9d/ONQvOM+/qvWgghLSu/hWVDN9q7/SWgZQdmqODNgk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HZNpRICOH7PQJ9gaOq6WnKwmuTHz7deRGALsSziQ2JzS/lrmT
	yDGynuZ3MI39IsdpnpMH2ctKw+/Vrj6kYo6O38nwsns55e7YdYzyA7Aq
X-Gm-Gg: AZFdTZfMRUlE8XZYODe+L++k6zJS9blksxBePco8BA1Dfba/fpRczj9xaMSgDJ6XUXw
	8FG/SgU+5YWHhfZmURF3A9QYpepxo5wsKDOvSidmKEQMf4cjIUJBn6/hFi1Zu5Vp3mRNXRzD6ND
	eNOz57OqdUy8aKCI1steUdlyes6KPulHd/hTKMbSAGgT4l/AgHOfAcm6Pib4cP8eRmK3skohoR5
	/6PU9WMcm9S0K0TB99LU0AhxwZp9CtobTINfwVYs4OvqtrQFFkw54qkuBhdj73OAi1WH402WJUC
	Jra8EWUUD097GJ5B6VipBD6yCeeCSIoPl/dWeyXttbFTWbJ92CEfiIFR1HjqTqu5Dr8c3tH6Mo3
	QNYd5Jy9z7RAWcOuUNHPz6MQROL8wocPQK4Ecx0Wv095QEarpmtir2/g5x/FG6FB1XglwxKrKn9
	NzkjtZPMUVnBwpYIFbt1QCKoQ+YAwjPb1VfFp6EqZhyMyFX5yZXlgyWYTi7RCNxHtwOchlN+cgc
	kyijiLLL1OnhXPiXiduacsb2Bos/uNzy0OBMCpPYEQPsMSEnjoi124EY22MWag7BZzFemvV9267
	7MXv5BFhWKIA4ZzzqB25lHRDbCJW96Bbst9iqnbu3ZHWDP3Qtnc=
X-Received: by 2002:a05:600c:860b:b0:4bc:2600:b6e6 with SMTP id 5b1f17b1804b1-4bc27ba7409mr50061575e9.31.1796997527756;
        Fri, 11 Dec 2026 05:58:47 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:47 -0800 (PST)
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
Subject: [PATCH v3 4/9] ARM: dts: sigmastar: breadbee: Switch from "activity" led trigger to "cpu"
Date: Fri, 11 Dec 2026 14:58:32 +0100
Message-ID: <20261211135837.1216279-5-angelo.compagnucci@gmail.com>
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

The activity trigger exists but is not documented in the LED binding.
A patch was sent to document it but wasn't accepted.

The intention of the LED is to show if the system is busy or not
so the cpu trigger is good enough so switch to that to clean up
the warning.

Link: https://lore.kernel.org/all/20210923065500.2284347-4-daniel@0x0f.com/
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
index 71da10d9228f7..0f03f471a344c 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
@@ -35,7 +35,7 @@ leds {
 		compatible = "gpio-leds";
 		led-red {
 			gpios = <&gpio MSC313_GPIO_SR_IO16 GPIO_ACTIVE_HIGH>;
-			linux,default-trigger = "activity";
+			linux,default-trigger = "cpu";
 		};
 		led-yellow {
 			gpios = <&gpio MSC313_GPIO_SR_IO17 GPIO_ACTIVE_HIGH>;
-- 
2.53.0

