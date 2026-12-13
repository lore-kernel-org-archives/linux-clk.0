Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156269;
	b=lsojlsbSrFdZZQfIOOyD3qinJ40psfkQvwacV+7CBqlLk2yaSqMcg5b+GYqcEK5Gcd9/
	 rO+Nw/7+aa2GB6F4bZTI1W6FnB8eCgudnw1kPx1CdrMS+CoQn5D7dtqM26qaz91Z/4nkO
	 v8CNQZGW+L7az7HkQb4h/PDJDvA9p+xcBvRXFUAjooxURPWh/ymSnFqkyGd/jVACFA8+G
	 ret1/RZK5V+SGMixHpZLtXLoRcmxCB5E8jDnGQ6zXTWkZjFkN9ehaxlA1O7SHJP9AJZ65
	 VM1tuuJEpFDxxrbuxVoBNq2B+fkd7kpuKf0xoQ9px4SJLuP3ipdCjs0Ksn88FtmAn5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156269;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Vv3oRhl54y3SgAY0u9sCOhPzhyrqZq5hWLJRPe8cNU=;
	b=NypipOyqjoV5D6PGd5UIlw841bUIGQgSspZCOqg5yNyID94opO8wS6YlzelK0r20rFOm
	 DW44LUfg2RmJhPquERNvYEJU9be+mocw4Et8dhmsKw87pcdD/39RfJHmcWsksinRYex4u
	 yFAN+PvLl6cxfucL4zlxUQjus7rjk6B4St25jVSwi5cmLCFILevPFPM7BpcaJcU9tkxlO
	 oT0R+IghaWhxKJb2pgAS8mZixy1JbLVbmYVff1ffpopYrKh8C8Z+n4ANme3aydah1KZSf
	 Aa28PSIv5VyUpyyzCDesX7r5EbpOO94lWbdM1BBWS7A/v53Z7lv94gRZFsQdc3wzmAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517EA606A69C
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 10:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 517EA606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so6732105e9.0
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 02:04:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156268; x=1797761068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Vv3oRhl54y3SgAY0u9sCOhPzhyrqZq5hWLJRPe8cNU=;
        b=Nipoq+ZIaWIy02Vhugmy8TY7/8O8TP+oNCnf7com9sbcNC2mTmeqpeDfCzYUesRaKY
         hTJvNjQ4DvdT5Wvh9C/HlHATRctoPH4B0YX1Iqctp67pVX0OxFCXkcSgib1SBbUk8m4y
         Vd9oIRN1il5NH7krY0aSrpsPr+IekrJFfPyXL8IvsDMk+gfUZ+LMzRJt4/WCg8Fly30+
         hxexGqSHsNDjh8hef5cUedwG+NoXFQoYR4JbsEjI++R6ETCsPOo5HlN16B/Q7unXooTR
         yNIEkTS7ORcBzPg2vU1S5HCyaqs5KuFXmRTSV8sWxlnVZgrDJr5abNAYWeSmatLEKfNz
         DmOg==
X-Forwarded-Encrypted: i=1; AL+hErE39np8f9c3g99UppVCrze+83A+7tzdOl1ZiWjKfaT+L1TIq5eAktYx44q2nfJAUSNd3aiudJa+Hk8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iPlMs9BXKb+hqCI8Jb7EI1sl8+BfGEEKfbtuOMQp3zKM6E3pE
	D8+4KETZO9bOq1GpNjAWhL3CSvf3spLQuLntc23Q6wHPK7Cr5VE/IQnb
X-Gm-Gg: AZFdTZeWPK+h+Ac1Al53CgTCXtt8aKPgllkno6KPlhRZ9MN2AdK1qadcfZcfakwyRXc
	rX8H562ksh8rXYECQRWdwi4ycggVN8IRstUQIpjmeBgETqZasj0So9wBgchCWeRouNROh+fi4FM
	YM+MyLOrZqgTckqsFY0BzFD0SKeJPQgNFgsEgQcptRr17m9mnGCeKKX9zCnN25hO7RLXy2DzOX8
	/n69tJ+8W2wY9aZ5PTS8+VoT5cfI1HSEF1OXBWqlKAT/30IHYAuBCgMkQ/iN/Maq4959/sxEGlA
	jA3pz3MUWpIdj1zhMhcWPwScNvJW/uBivfKUGHuaS1S6l160fMT7vFW5IHOj7RsdykwhkTS6mPr
	3dTskb8ysIgaSFAfQRs++PNK0f6VYQ2JsO/osnAADKFZKGoizWIodmBZmmm+TpbuCFWSgvPNgXQ
	zKNq9Sza9m8rv/QLHC+BFLriDMaKDxM+UVJmd1cDiiu9N36zbEKeBpO0RvB8aT1sPhHUbX+tM0Z
	WVStDHBEvDb5DcOGuvNx1p3J+dCdJ7uTGIJ/kjD0Ae7gEgvBxLGkXymhbkJwCdmVc2vkkVN6ULY
	j4W83GBW86PGwE8KLaexTi0LCqEwpM9gbxNfFdLI9RieGVDsVYj5RTIZpSpDn4V1DIdDTae2DiH
	LQ4SpsTvia3om8g1S8tEuzD+BjpVb/0w1wRoT68ulBBz43g==
X-Received: by 2002:a05:600c:870c:b0:4bb:e25c:ea10 with SMTP id 5b1f17b1804b1-4bc350790a1mr65584685e9.32.1797156267737;
        Sun, 13 Dec 2026 02:04:27 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:27 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 02/22] dt-bindings: mfd: syscon: add the Amlogic T7 system and power controllers
Date: Sun, 13 Dec 2026 10:04:01 +0000
Message-ID: <20261213100421.907799-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

On the Amlogic T7, two small register blocks hold bits that several
drivers need. The system controller holds the secure enable of the VPU
video encoders. The power controller holds the memory power-down bits
of the power domains, which the secure firmware does not switch.

With no binding for these blocks, a driver that needs one of the bits
has to map the whole block itself, and two drivers then own the same
registers. Document both blocks as syscon devices.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..5b811d0fd832 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -41,6 +41,8 @@ properties:
               - amlogic,meson8b-analog-top
               - amlogic,meson8-pmu
               - amlogic,meson8b-pmu
+              - amlogic,t7-pwrctrl
+              - amlogic,t7-sysctrl
               - apm,merlin-poweroff-mailbox
               - apm,mustang-poweroff-mailbox
               - apm,xgene-csw
-- 
2.56.1

