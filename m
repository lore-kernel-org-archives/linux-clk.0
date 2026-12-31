Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683365;
	b=oJ+FKryDGxu5j0bvqjCEi7MFHK3+rOU3uMViEJvVBdlOzyvtooCcaB9tq6VWJ+ziyD5u
	 /Ihj3BtSXLl4N3+K+4I57TA4QJDbK6NpTo9k4zdS976ZMoBbPGwqS6mVzq/JhDx8q2x8E
	 JR0SzWitFovruxZMvz9162GIpg+sReBB8d7tBFsitrlO/SJBZGKd2Su7pVeyKNtWiMhIp
	 OwqBS2P+Ycnwz9cA0Hik7C2QG/ddLKRtlNsg0oC9Z9hpchBBd8lCqwMfAGP0H2rn1Zc6V
	 lKLmUXNwyidThiw95CZQ59THZjurIYkIxncVyEcuwHrV+HXlHRDXOUKysROUkpyXfrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IhJpXX6HYhYUmbb6t3spmf0F+7Rm1FTkYb1HnpnEKcc=;
	b=CyjLTsqCIbkWGS1lCsqvOsmkuQGEfXNm+oHVSD7zd/6uscw3WfrCCISKPI3M3lFSDHyv
	 O5laZqYJRpNfhGnsjecJtgzXVDPLoNoeZPqx3IiL3nmOACvOUmWblcELkLXDDRj8YByHE
	 OjBHAi+ybz2yNPnOtZozHawIw66nRVsF8P9Z9wHT+VWrDGL10UMGU/k7SusKYkM2OPQiF
	 blMQ+YaAyuL0agTpnRjrLnrsoclf5jnp+gv44ipj5MsqB0xsNBcrKNFNQb7D41GykpvLK
	 FHor4vjp+iQbvzxolXze0Ga5SJtZPXUJh66OThuW5QSmHQKeTpPsgryd7X0fGzL3uiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FHcVT5lp;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 068AF606A696
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 02:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 068AF606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FHcVT5lp
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5602618c178so91913711cf.1
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 18:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683364; x=1799288164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IhJpXX6HYhYUmbb6t3spmf0F+7Rm1FTkYb1HnpnEKcc=;
        b=FHcVT5lpu4NSAVicPH/JhxIgZtmEOtufFgfy5E0/8iGfMyl4vRBB+9I/VmJ0bvtyVh
         q4MysOQDM7/E00kWaerXrevg9/HcpcuEM7jgtR+dWgKFhwSOhb5VPbsNtSoxrZGtmj+d
         AbA6XDjtR7rC45dTlhEaKFOx76/oS7IQO2wZ8dCsRP/DCfLSQWFKFHt6rhUnVd/9fOQB
         opoQYqpHHSU/YabZ0GJSoSXfBTvkUVKZRW/IIytoaRdvJ6Y4UKYa6i8DCyj7M6thfs7S
         BkOTZsu8ERAMDMUz97J2y0DjDpfGJOXEme6/368kHObcpsoJiTAw7EpRtwOoNSh003wb
         vrGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683364; x=1799288164;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IhJpXX6HYhYUmbb6t3spmf0F+7Rm1FTkYb1HnpnEKcc=;
        b=vn50BkRy2XGcD1/RtcyYynoCTcnXfYvyuA5BGOzCRs6LMY+PqHnWdN3GzVm/f6p4fv
         H7rIRiazHugXvY3Kamre6nRAKKjzOoyE6VG+tOsPqZ/az4lKTdjNV1w5I9NSdlgfJK3o
         JrWIGtbE1s+a6RtvOGRTSY560dS8RZM5JwfqCf9RMhYkpcC/fDEqPZALF/Qw7VhSs6oc
         iVwEgQ1Kewkojrm/E8ingPodGLoV7FDyaabdoYeMiMKf2XM2umoLTx3Bm55rVrG4bgec
         XIaYhh0okkcP1Va+JFceWii2eCfdlZ/2reRQ4r2vbvJujSt29sGP+M7U8OddqRD2LKwD
         Tokw==
X-Forwarded-Encrypted: i=1; AL+hErGBnFU01+ACkgRtDbHHqRrwafTUMMVpAqaN+TRCZZEVcb13Po3PCCYTUjlYidiqvb6w/8eppUgWMug=@vger.kernel.org
X-Gm-Message-State: AB4q+uG34Cy6HPnyFk2LjayPim1gpSGQlQHLvK82QA6q+4utvOXKIWy1
	9i8FDC50vJV955V9WK+xpJE69usZJVd0m/Ad4sb9Cs414DOm5cj680Sa
X-Gm-Gg: AZFdTZe9gzEejR0qLj1/6xdc89cxif3Woi7vKJ4dy8s9wWIa7FIHNmjOGpFhzmjKlHM
	kHTB2r19F9WsqIAzKR4t7i9I9NMXuvPj0Ex/35JuFtFH0QJr+AxyC223zOt9JB1xc1ohTsBoHrb
	QrT6JSGl+GaOqna1AFAvvrTDP/aF7w1U4vRR9Hc2oyUewcnrNG0ZIh353GqoHbF+N7vnAuEnPER
	b5ymF15lOXH8MJNOwbGH5aZlMLEpHXUWb3gXIsQQK6K7nXphQrHCLbEVLzNqJEyhywQRiiOFUuu
	IjPIAC0fLej6XzGlrK+82tQsHythXGk/irG37sCw+y4DuOaGMFautQBFr55QLNe7cbjfEhrTkV2
	j9ZdU6w0Sh5nACz5C5ZkyPbDK37x6fQAN/xTMXnQ5RNr0K9oEWDFowhxw/iw6XE9W40IwmdZKkZ
	aJ1FLA3KxQkXPL7DhbSevnTW/z6XJ0/6GLEt7SIwZnXdsx7A2qi+bFvdFj47QnGj6pf8SO4voH/
	2oBbN0Ma+m+xXmfBuk9xhH6LYwvNvULYI59EfhTkYF6QiZuazQiMJJBXC87q5p8WxF5waU42N9X
	sz0Z2cIzzc74WLu74cntvggpcAmEu6ZGsZz+UQE+Rx5mqxAE67zUCWoshSYpVnlRtIh7O9IXEv/
	r+ZvCMfaixR/sTrvxDwE1ceHWEfzgPBWB6pTtzkfovCVMe9F6KrwVeQA1xsnJ
X-Received: by 2002:ac8:5a03:0:b0:560:82f8:2a81 with SMTP id d75a77b69052e-5608f4e1933mr488047151cf.23.1798683364047;
        Wed, 30 Dec 2026 18:16:04 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5609110ba1esm208872751cf.26.2026.12.30.18.16.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:16:03 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: brgl@kernel.org
Cc: krzk@kernel.org,
	s.nawrocki@samsung.com,
	cw00.choi@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	luka.gejak@linux.dev,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] MAINTAINERS: Add an entry for the Exynos modem power sequencing driver
Date: Wed, 30 Dec 2026 21:15:50 -0500
Message-ID: <20261231021553.365721-5-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231021553.365721-1-trijalsaha2012@gmail.com>
References: <20261231021553.365721-1-trijalsaha2012@gmail.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an entry for the power sequencing driver of the Exynos Modems 5300 and
5400, and for the bindings of the modem PMU and the S5910 clock buffer.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 9e46e382292d..ea193d22d96b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25323,6 +25323,16 @@ F:	Documentation/devicetree/bindings/mailbox/google,gs101-mbox.yaml
 F:	drivers/mailbox/exynos-mailbox.c
 F:	include/linux/mailbox/exynos-message.h
 
+SAMSUNG EXYNOS MODEM POWER SEQUENCING DRIVER
+M:	Luka Gejak <luka.gejak@linux.dev>
+M:	Trijal Saha <trijalsaha2012@gmail.com>
+L:	linux-pm@vger.kernel.org
+L:	linux-samsung-soc@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/clock/samsung,s5910.yaml
+F:	Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml
+F:	drivers/power/sequencing/pwrseq-samsung-s5300.c
+
 SAMSUNG EXYNOS TRUE RANDOM NUMBER GENERATOR (TRNG) DRIVER
 M:	Łukasz Stelmach <l.stelmach@samsung.com>
 L:	linux-samsung-soc@vger.kernel.org
-- 
2.98.0

