Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608242;
	b=AQOOygjPuwuBwL/MQqKRtIBdLzPtqlwxu2LN9dkYkYMoxjVhzyynk1HcCJJJ8ozlKtAZ
	 k4HEW2wiPIMja1IwOqc53UlS0E7VzLVJceICIl+76goxMo9QRmfeqU578wx+QpRq+6MIc
	 AVQFAUDSja+DCpnEDh5YbYyTQoMQyRZyMruiI7o9rDuZKLgiNwhPsHApfiGCXEZv9SX7I
	 g9ClZPq284a0C9x+n1fntpIyswyI7+t7JN4LZWTFCDb5o8J7abzIcAifoapQ2Y2KpYrWL
	 32ZY8chBbWvRjEBwc2h4gkifzphsgfuoqXZOW2+y79tXZdme/mCRT7tVo0lFBQEvubA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608242;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XGFTSd83bkKvF0P9aNf8K+bov5Tb/oa3VibBEWaC/Gs=;
	b=dY2pT3F6qSOnXjdkfDZcTrOaGNVcbIQqifZl37dPYbgkAxwMuQC163JZTkpbiKEH4+VH
	 gd4wOKiL+1qBSiRSB8LJ6NWsBGmexUxmsdSXH25Lau0PwoAdndzUPneqNXomNjf6sSIYX
	 qk9hanu31ZAkIYhpVWSIErgf1qxmjc+nGHDX+kFIEhzxAEblX1384DzhRqBX8Yi2C6+5m
	 ZtjND+B8fkzXYNecFY0Zvl9+kmvuzUMJcTpDplTNs20yMo9WmU0DzV8oUooPF0ecdlVef
	 aoK+/lHeXB+/cJ6SYrWWkFjzCGVe9/ZwSgySavztGXSq1wYNdpXkVkTt2leha4L5B/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d0TFDAWO;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VBz6plZs;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0152606A32F
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 01:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0152606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d0TFDAWO;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VBz6plZs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608241;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XGFTSd83bkKvF0P9aNf8K+bov5Tb/oa3VibBEWaC/Gs=;
	b=d0TFDAWOJ8aFshcB3IiBYPptUwW4TKWuNhBFzlfJ2Rb7DibAst0k03vN6a3mYOqigOcyPN
	0JCZS5mkfweMXd1M1nbjDAJFVn/CxPwSMby39lg2y3aZrGDSR+6Vjp8O8FwNzpeRs0qcrW
	80Aq8JSzr8+9QIk9rHRmLjgQacTn0Eo=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-279-VDk6zMoDPLaPPMRjRepT4Q-1; Mon, 7 Dec 2026 01:50:39 +0000
X-MC-Unique: VDk6zMoDPLaPPMRjRepT4Q-1
X-Mimecast-MFC-AGG-ID: VDk6zMoDPLaPPMRjRepT4Q_1796608239
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f32050e72so822168185a.1
        for <linux-clk@vger.kernel.org>; Sun, 06 Dec 2026 17:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796608239; x=1797213039; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XGFTSd83bkKvF0P9aNf8K+bov5Tb/oa3VibBEWaC/Gs=;
        b=VBz6plZsPpB8HF/4UMbnJIFZ/QIsAOPk3fgdux4XRUVzdE/uVpVq1OH6A52h6+Fugb
         In+b6J0F+IVWnT6NY1/X87ra4XLkUOvEmrfEbbXHNxWWePAi1QIC46YfJQVXIiQDD3Nv
         I/dCZ+xTUxw8qZ9QC1oTGKfrZd9ALik6fDOflCo6fKiRkH+evPzFDDoytLzmhDr6Ia46
         kbuN4VgUfqHp7pTB5nVnggBoGxr4kqzRtmJyWc3jEnDlVq6TYF+dd7+nNNU+HDV/zolP
         0bE+pdW1m68yNYKrRNrfTQURkkp+ReV1zqKOBWcKLrMcRlL0pjD2VvC916UcdXKTcN/Q
         Ng7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608239; x=1797213039;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XGFTSd83bkKvF0P9aNf8K+bov5Tb/oa3VibBEWaC/Gs=;
        b=XF1S6U3Rp3P1uFgULQJHJgut9+QfDwAPaJLlZiUJWpSFv5oYzx/di5zygYFfo/dLWX
         wQsgvdo64+JX9Fm3nDB6ZB3EaY0jDGDasVj6ekHOwI5y9UGPK4nIztURufqfitv+kuHR
         qtwU+gt1OjUGh+JJxoqL4zpYdqqMGsyzPOOKjVR6UJaMLrX6rd5VMbjJgwOGfCu4upic
         zUddh/rjItPDXUlBtq+6ABmJN7IZE527Ib+BlVUI3PzUyp4jgwf993HocQC7vQ+qBje1
         6/mJL0mt726Rs1s1x/xY8FJM9otl0zTkYYmgFcpChOfknXO8I07/AXD2V/pWLc9UQ6Uo
         Jx7A==
X-Forwarded-Encrypted: i=1; AL+hErFeXRH9RY+Rb95A6Ax6PE/03mBNokQ7hO32SD2fwFcH8hRLz8j86VEaXS6r6tqOfcIFI5TbRNqDNgE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+W87zLc0v3g3xYJsdBHP7W/N914MxB6AVhVW3gZx76/vcpFXke
	nsYfearyQqNVKkt0RnxOxSfC+Ih8+nMps4irZUNRCQJJoy8GamB0EjfGdk2H7iFOPwjnWgPD3xp
	McB4Yt342Th18E/HFVCWnDBUXt33f5wSGVn7ALQTbR+7AsiFUA7LSjbVVsc9DuA==
X-Gm-Gg: AZFdTZcEj4L5R14nyxP0QIgNznbw61kDi2BIlLkb5DqKMk60jkkXDov+ir06qmQx5+Z
	zqqwPmfJPcdYhTSlxALVuV2OrE7mR6ys8z692ln1C3vYiYd7Tyw+GhAvPkCh7xCJg83gb199V/2
	3b52QhFh5yRO2TaIw8QogG3TGuNNpEcgHDb2jId7Ljt96Nr9PQjgyKoEr1BwZR+Wt6RmwPiEREo
	mzSLqG98fPgANPcKGXYVFwQcBiaGwT1r2zc/S7yeymTS4tI+uCAN+DtAoIrah1x6TtAvDs/FKbU
	RcdpLZrMOkrbPeDO+2cSSmd7au0CLVBUDZHF6kE0S5q+5YlWmXzYiGgwIHtaL37FqgvkYmuYvjw
	G+qny+Nk4UnKB1t2UxgUKDmk9DgqaQizGMRE8eLTIjIRRx7+p+6QiTh8oQ5OjAxC6//RPiMop/P
	R0jgkuHfhSi65huQkxN9KCp7Aj/GoqycJpaH80XV+3oyvFfyHGE+Tedhsc
X-Received: by 2002:a05:620a:1330:b0:93e:c12c:fbba with SMTP id af79cd13be357-94a82f283e8mr1411790585a.71.1796608238548;
        Sun, 06 Dec 2026 17:50:38 -0800 (PST)
X-Received: by 2002:a05:620a:1330:b0:93e:c12c:fbba with SMTP id af79cd13be357-94a82f283e8mr1411789785a.71.1796608238046;
        Sun, 06 Dec 2026 17:50:38 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:37 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:36 -0500
Subject: [PATCH v4 3/9] interconnect: allow sync_state to be called for any
 device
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
Message-Id: <20261206-clk-sync-state-v4-3-5990a685ecc6@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1865; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=ssxml4z9AFw9OW1Xb24UdjP0MBOdP1Zmnnk6jU2+2rE=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK5OCl1y+Nz+c1tviq8/EB6olMQp+fuL+MJXEmuXz
 +mOXyW1tqOUhUGMi0FWTJFlSa5RQUTqKtt7dzRZYOawMoEMYeDiFICJpC5gZPhYvHBuLK+tNN8f
 rod/2q5dXnj3/+wWl6YFiVqpfx1WTfBmZOjmKOMVKY1kWSCSdOzE7r2bZqa+kzT1WbgrZH7XhgV
 OJYwA
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

A single device node can be a provider for several kinds of resources
(clocks, power domains, interconnects, ...) at once, but the driver
core only allows a single sync_state callback per device. In preparation
for allowing a shared sync_state callback to be installed, let's update
icc_sync_state() so that it can be called for devices that are not
interconnect providers. In that case, icc_sync_state() will return
early.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/interconnect/core.c | 28 +++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
index 802f07e806d5..88b9f5552587 100644
--- a/drivers/interconnect/core.c
+++ b/drivers/interconnect/core.c
@@ -1253,12 +1253,30 @@ void icc_sync_state(struct device *dev)
 	struct icc_node *n;
 	static int count;
 
-	count++;
-
-	if (count < providers_count)
-		return;
-
 	mutex_lock(&icc_lock);
+
+	/*
+	 * icc_sync_state() may be called for any device, including ones that
+	 * are not interconnect providers. This happens when a device provides
+	 * several kinds of resources (clocks, power domains, interconnects,
+	 * ...) and a shared sync_state callback is used for all of them. Only
+	 * count devices that are actually registered interconnect providers,
+	 * otherwise unrelated devices would bump the counter and flip the
+	 * interconnect framework into its synced state too early.
+	 */
+	list_for_each_entry(p, &icc_providers, provider_list)
+		if (p->dev == dev)
+			goto found;
+
+	mutex_unlock(&icc_lock);
+	return;
+
+found:
+	if (++count < providers_count) {
+		mutex_unlock(&icc_lock);
+		return;
+	}
+
 	mutex_lock(&icc_bw_lock);
 	synced_state = true;
 	list_for_each_entry(p, &icc_providers, provider_list) {

-- 
2.56.1

