Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383574;
	b=vGRisPszwS7VF/fCn1KnlGcHweIK9Xd7lazVC6YWLzEyUa4mcef/UVg6DXQwEiHRQDXv
	 f4Ta2lo2KviPDVckQldrr0ab7PYlyUpCGcciLPTB7sEVBBiA3PCyrO6UoW+H1L2n3fdr2
	 0d+KBMl6tpMoAxlzcqnVZjZCrQvl2S2dvD95T/7st1r8Eca5ddd2N8OpYzCwmYyS7gJpH
	 J8B8k8QSGr0nDm+HUgI5kAKDxQxGwyDXnto+nPMB04DG+DdR9cwOCIuAvPacyYc1N5E/S
	 rffx+/PFUI/w3/wd2HGfW3YqPhkxcSYEmeJHjKhtQTbJCVlZYZtSbtedZf5RXuC+Epw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=bP3RvIvRVqPbjfRo4fm4w0mMNkweimeaDlk09qgXbNE=;
	b=QKyWJS5hfL4216u6D19dzN6eMXNLsJVZdbGhg9jiRaI1ODT1NYCUZOwzOeQPy4JWIkE1
	 4a+gbA3WcOZtw2SXKx6hgRLoTJNviRQ/Rhuhzbs59J5iJOICkc5EMqAZ6qoa7KkD0EebY
	 Era8N2oC0/6VBhuhwkzLhK/jbmUm1LAfxVpmE3CkTSldoSZgfDTKjmpRFxVq+/ettqojB
	 om05dPni57TE1XZtYW2p8h2w7RViAnqjDqDgQVsjBnWULXa718OTcxR4mZIu8N+xHdaB4
	 +hfrOHz4My2rzI878scJEesGC9qEoYpIKZuEl2f59uV9scj0Pu43fY7M3MWjSurBBkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAKUfAFm;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA735606A69C
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA735606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAKUfAFm
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-4a451915d8aso826016b6e.2
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383573; x=1797988373; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bP3RvIvRVqPbjfRo4fm4w0mMNkweimeaDlk09qgXbNE=;
        b=UAKUfAFmCK1jHYr1BanSAfW0l9XsZ9YXgvl8bjWBV9CQir4xBqSkdeJFJHPzC9KMKn
         jhQWK3vwXubbe9yQOszivCCydloQeGaqZAFqTuGmeRjOIY49Z1IImaHYAZDa9UwUABE2
         /rlkUVxDkpeIn0GHI/49JYQM8gnjW+cFZH83+uQD0A8BcRvkS0kEZpI4Bfy1jE/NPnEB
         Vda+FO+gPP3DP6P8TiH2V1m3AY6cf1Lc5C/ZyuI2TLnGZnlETyaf+0X132pzQI5leoFM
         djiavBMxH/zyfbqtI7aOEu25t2DDF/T5pA2dhsiU+7r63cpe8YaswKTwi3tSlEqpV2np
         yNLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383573; x=1797988373;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bP3RvIvRVqPbjfRo4fm4w0mMNkweimeaDlk09qgXbNE=;
        b=IlYqQED+ZUALhhoyvvMI3PT49DQjSttxsnrga5QH9rKO6k1IOGc5fbaYKDWjJwZR8b
         YjM8ZcqMtke2NAlE6U5sWWTfhdvkh7HBfzzEXPv6E8rfE38lmR0NNwqP0pHI/JhZtp9L
         XBL15/zvzWhor3d1xzo3SZFxvUL/Iw5eNA8B5ujxtZGOGKV2/748enZeFIT1X3ijZP3P
         QYuSbxiaBEqMO0G/ixFE1MK/QNVR6NxgXdoiAyQQOWZdPjUY7evupU8i8mi1Faxrd9Qw
         8FkcHObUM58DR6uLZg48K2zQeHNx3jjUp3fbYWahWyuig8qRBWJm5WknLZF2phuMr84z
         ZBZQ==
X-Gm-Message-State: AB4q+uEJ/zdRl/4cDnuEx0fkawTOu480k28xz4otO6JEuJBM7GuAJXxm
	ujWJue3eo0oX3Kdqf1cHwbVOMqTjPCu6yIS18DMEkIBAvJVcoIa3I6Ft
X-Gm-Gg: AZFdTZcdPbreqswnS0ZyBi3Uz53Tlh5RKLcLP012V4xYeDJwNlMhziyhh6kyanePDh3
	RBibPuT9vH9tWy4leCUFrbe3gMvE/3XMlKkl0p5+M6nHTvJk83OHEzI0PC3rm2OIy4N1KxJCjdk
	TtKPywcV5/FaD/Ix177J6aG7tjsopJSulQDW74bIxfnl20M/Z3XZfsm2TGCdwDcKijLQ5OYsmk2
	Q6rKIBe5bdgOLzSPndOQLgSlVffEF5H4A6ztmLJzp1pMbg4yRNE1zzUKm8oj9NPnTVQs5k4t6mX
	Rv2x7bU288o+va4zpspe0VNGAQmJNDyGhDNqjWV48mn64CvCBNRJrUMp5hlqkSP7vUmvs1ViA21
	0VVXwk/4ACxAeWs54HwXJYzBML2uHqf+8b+womcRyLaulYmuHlYXDVNWI+XxafPGMBGu7zMaYf3
	cI0tzA2zm8ENBdwP1FrE1GPo21RUIF3JTji1MQedajiSYsfXt9108LrkVVhaB3Ke19L7KifVpd0
	XkFcxPnQ/BBWvHeY/uAfPVdGFnQRKkT6eafNXJl+xwVbkydJFc6uAYwvqJfRpx2lZhr5BPHpvVs
	cmeDHWrV4dRoWassIqllnUrjjvvqOheA96J5eqTfpvYrIpL3oO91eNqzC9PN2Ci4+4IJYN9fcz8
	4zDRB6yo1FmPfeIOcQI+fBe47i2KjGSeRrSeb+IlT/5Y/fAO2KRhiyWp1wTGZRmBa/o38bHFFOC
	RQXe2o6f8ZG0VukXB1pSOecVwNinc6KMUwh4JkdOFKAJZwf9sLCK1iLdyIqN/mgdY8cIlprYyFT
	rI=
X-Received: by 2002:a05:6808:2389:b0:573:1dfa:f0cf with SMTP id 5614622812f47-582426e0bbfmr602980b6e.51.1797383572962;
        Tue, 15 Dec 2026 17:12:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:25 -0700
Subject: [PATCH v4 14/20] drm/ingenic: Unlock the pixel clock mutex only
 after preparation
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-14-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Paul Cercueil <paul@crapouillou.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-mips@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.17-dev

If an earlier notifier vetoes a change to the pixel clock's parent,
the Ingenic notifier can receive ABORT without receiving PRE. It then
unlocks clk_mutex even though it never acquired it, possibly while
an atomic commit holds it.

Reserve the change before locking the mutex and waiting for vblank.
Reject nested preparations and unlock only on a matching POST or
ABORT.

Fixes: 33700f6f7d9f ("drm/ingenic: Reset pixclock rate when parent clock rate changes")
Cc: Paul Cercueil <paul@crapouillou.net>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>
Cc: Simona Vetter <simona@ffwll.ch>
Cc: linux-mips@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/gpu/drm/ingenic/ingenic-drm-drv.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
index 625ec76cf04d..9eec6ad61d4c 100644
--- a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
+++ b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
@@ -116,6 +116,7 @@ struct ingenic_drm {
 	struct mutex clk_mutex;
 	bool update_clk_rate;
 	struct notifier_block clock_nb;
+	struct clk_notifier_guard clk_guard;
 
 	struct drm_private_obj private_obj;
 };
@@ -218,13 +219,20 @@ static int ingenic_drm_update_pixclk(struct notifier_block *nb,
 
 	switch (action) {
 	case PRE_RATE_CHANGE:
+		if (!clk_notifier_prepare(&priv->clk_guard, data))
+			return NOTIFY_BAD;
+
 		mutex_lock(&priv->clk_mutex);
 		priv->update_clk_rate = true;
 		drm_crtc_wait_one_vblank(&priv->crtc);
 		return NOTIFY_OK;
-	default:
-		mutex_unlock(&priv->clk_mutex);
+	case POST_RATE_CHANGE:
+	case ABORT_RATE_CHANGE:
+		if (clk_notifier_complete(&priv->clk_guard, data))
+			mutex_unlock(&priv->clk_mutex);
 		return NOTIFY_OK;
+	default:
+		return NOTIFY_DONE;
 	}
 }
 

-- 
2.53.0

