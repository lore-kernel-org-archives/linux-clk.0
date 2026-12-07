Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608259;
	b=HH+2VU7bI2vrJHVYhFql9uNOs4DqcteYkS5LfBTqvp/bsd0DuduZt4yXmpK4nA4x9cps
	 MZjNHSMiGFulhjdYnRGSnYix8pbKuhmMMUzhxvE6w05YJRLoIEeS1UrXE8j/d/gTdduR7
	 yUFvoLUgsgr5yytl2MtWtS3qBHNW/53alWMXU3g+kFa49j8lXbBtsH7qqTdym17fH3THV
	 TsWKu/++/l5/yTWA1CNF/IrPSwTrfBI95adB+WH4YZwS2T5zbioDLTh3CYgzFWznmVmQ1
	 YQEgAPh2MPu2VhuyHbHApLUaU1T0GN57cdy+5zUkPjZ0USzLpqdW+if+F8cSfyEr2zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608259;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=;
	b=SDuQf4BtPBkWd5Wz1OIKNVUnTRg1ySFKnsADsT4/pVTr4DIR6/wRXFu6rH8v7xzrMBwC
	 VTZWYuU0fSm3IgeUtxdg5+BwQ/h0kmOURK4XQLrwUHT4GQ/fal+4xbKJmhtA8sKukbqXc
	 YD7hRLWkTEwpe3bceeyLeHjL6n9dEF6vdtfHG3gPiKdQD7VUlNCqJTez9+YkB/fHZMNvn
	 jheXH/yT1pRT+29a50jOIzfn+rOBhxYAxiveLKzO7usQXuXuSiIKa8m5nwxI3T1roJItA
	 HZSiUKcVgrQcFbwG8V8ZYPm++wbwVjCQ5rCZkYr3U0PRDK45Y73wL8C1urPmGbKifbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dba735RI;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mcMk32Cw;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 047EE606A332
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 01:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 047EE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dba735RI;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mcMk32Cw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608258;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=;
	b=Dba735RIIwI7CSZTSNuScIGyKrnhqyXWpiFQkgwEwJZnvTPnMIqma96UTCx3w8V1eteu3G
	dFr/cQV3ECPVLSgz9m8bXYxB0KaRLHlok0DuHcBYmbt77z2qhHe8gmDbzkodQ9oi6NSS1y
	dJqI4+mpWaBmShtMWLjL44EJPz0ROhA=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-90-l5C7SpnYOq-nBhiL8K6Gig-1; Mon, 7 Dec 2026 01:50:56 +0000
X-MC-Unique: l5C7SpnYOq-nBhiL8K6Gig-1
X-Mimecast-MFC-AGG-ID: l5C7SpnYOq-nBhiL8K6Gig_1796608256
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921e4a71d6cso51678876d6.2
        for <linux-clk@vger.kernel.org>; Sun, 06 Dec 2026 17:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796608256; x=1797213056; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=;
        b=mcMk32CwvG6MNzIMBB/r5Vr31iBjrm9AIqLQKYofps5DPjPG4OhwVmZFbjHbWWmE6p
         AZw0xjVNofGs/vw9cYSywKxi9PrHKSsW08X3atBlCvegSjbVsgGdryR3uZQRioUlCJwm
         ko9KoRu5OAz1vmet9iT00zbc9FZTUT1cWvQ7gI0N8XlOVzo8pMh30Qt3QDJwXFiyN6CA
         B7gq1+dHwmfztE79ILhlOUWBDsUObQYWIrGQgYxmsVwG+ztdKMyK+V83JD3GgPrBfUxx
         XdcFpt5tIvn1OnqUsUSlSPat4f3Zyzvnh/XCDhg1G7NsdylKzgiOxfQB3F1uOu8YefYK
         W+/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608256; x=1797213056;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=;
        b=mxMhBjLfd+aXVTkzOG8amw/YUm9CE+OUJpCP6SbGthKvArH2mxy0ZMHwoC2e1wDB/P
         CS6jotANwkx9Ts7psRKA/V8BivW3qJ7afuOVPLDYYFXQAjFWOxu0jwfsDd/yq11YZBrg
         Bmrl2k46M6UqKYezNrRFuz0r0cU2DuCwK9BDRyIN3V1P+uoMVT0UI8jhnAanlK1OFbTM
         2b9NGyTdzoKPYa1boU7JL12rb0UbK4QkU/PDRCwKdK4ULOPV4IAvavi5+hapuUS2Tnin
         XTliohrLzxlXXgCwziQVZosnBEiOVp6CNk94u+IeSyhj1ddaFJT20kQe4Tgzm9R6I8A+
         LuAA==
X-Forwarded-Encrypted: i=1; AL+hErFlhkrPdsDTVuh8r/Sj+HhM+wH/x6g1fCS0+LplxkSD1aHz+NSEpRAktRK/MVsWWHCypCkrFV1pHDo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sN6KEMwx4JSP53VSm/8zAq3UIb1/tJQ5TPB7cbkz2eoqbCCAq
	Y7u7kEAI1m1L2rT3g+FIoAMQKMFNB855fked8vXeOvcBNC54Ab1cfeXvpuo6V4D/T5Nq3ywu4oD
	Nn8Jx/4np8LhpdBku6vcWH+oWFuWhcs2A9IZchaKh2Wvnr1IJwSP2bbX9mIWU0w==
X-Gm-Gg: AZFdTZeBXpzfSqkuIAG7n69BsThgDFv3/54Q8HlE8cAmzM6864dRNqmpe/xjsks0CGn
	Zk9aMsjuVKnYBcOMF+M6S6Tj8bVyvvRiR2hqBxC+asfzvUkwpNM6Wh55IzCf8xbMmFzobIwQn0P
	FgWpdtqdbtmHuDNfFE2/wcYQae7Rj+6+FLKU1Y0kpuhGCNcYPH7VcHnFCob5DPCT4hKfgv81lEI
	IUxazcJcWK5PQw/zmGDnXplEBokEsTfvX+iDZFQbnoBcCfikxZ9417WkKtHS/hkhH532h/sGBwq
	Rf56qztjT+Cvz+VAKB302o6xXvDaWfnAB4p1m0iUePZvmKj8C/wiCnsSJ7uoK5nsygql6DB8xCO
	uyAgz0hJKyzTVIVktwwnnas8Y2GRyKMNR2UCjQFUo4yBnr+ePvpTqLkiwDCossW1XEPtSKGqDv+
	NYFrQ/NxfiQHBPQXRDhgVxnLfIIa3NdwU9Eu/NxfmjV892NicUbml9C3WX
X-Received: by 2002:a05:620a:272a:b0:94a:b4d:b085 with SMTP id af79cd13be357-94a82676d15mr1277871785a.11.1796608255616;
        Sun, 06 Dec 2026 17:50:55 -0800 (PST)
X-Received: by 2002:a05:620a:272a:b0:94a:b4d:b085 with SMTP id af79cd13be357-94a82676d15mr1277871285a.11.1796608255060;
        Sun, 06 Dec 2026 17:50:55 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:54 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:41 -0500
Subject: [PATCH v4 8/9] interconnect: configure all providers to use
 dev_shared_sync_state()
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
Message-Id: <20261206-clk-sync-state-v4-8-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Maxime Ripard <mripard@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1245; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=S31xnCOz9xauZ3M+xN4gwMnEe3rDF7yPNUYA47ZAChU=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBG6E7lqzJax8+9aJG39x65UcOSYntnTlwalnbyx8n
 6CbzMsg1VHKwiDGxSArpsiyJNeoICJ1le29O5osMHNYmUCGMHBxCsBE5i1lZJjZsudh67SN1RzL
 E2SPHY40/LqOv9qKcZr4/+j0FfrhD3oZGRb0OzL0XEmb6ba9V7nRyGH+fOd9G1a9kA8w1nadxdz
 PxAYA
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Set in the core interconnect framework a sync_state callback of
dev_shared_sync_state(), which is used instead of icc_sync_state() since
a single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core only
allows a single sync_state callback per device. Rather than have each
framework install its own (mutually exclusive) callback, the clk, icc and
genpd subsystems all use this one shared callback.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/interconnect/core.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
index 88b9f5552587..ac719026edc9 100644
--- a/drivers/interconnect/core.c
+++ b/drivers/interconnect/core.c
@@ -1203,6 +1203,10 @@ int icc_provider_register(struct icc_provider *provider)
 	list_add_tail(&provider->provider_list, &icc_providers);
 	mutex_unlock(&icc_lock);
 
+	if (dev_set_drv_sync_state(provider->dev, dev_shared_sync_state))
+		dev_dbg(provider->dev,
+			"already has a sync_state callback; it must call icc_sync_state()\n");
+
 	dev_dbg(provider->dev, "interconnect provider registered\n");
 
 	return 0;

-- 
2.56.1

