Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678462;
	b=Gy+FpOx9Jiz9OXtMuQVnEHwWb/uAy80klMD/DpQ2KW/n7LIyERmtXgEYx2mGzzFyDkKw
	 /c7zBJe9ExElvpw2wQtmTvSuWvMgLJGNhSyIZwuXS7rz2EEa7YdQ7yNlFny90CKiLuEHk
	 Kg/4IO2gOTP2B+pUkb6cHr1mI3m0OJExId5n+Mi+OrzkxHbBYl1RzlQLQhxAx4SEOWWU3
	 Z2STsARh/jRMhoESniC6GcQCZ1VbAI/QbPN+IWyNSLnbOcQYgiU0PDOURwGLTSd0XQZrC
	 4m2sW43IU2UZpzBeRxW8wfzvYOXjo612nXdDiS2Kdmh5jWlr+u1o8KDAwoDJTaYRomg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=WdsxxoJ3X56hojj92O2d1d2rvkCWGAVw0pQSLu0KIn8=;
	b=NIOY2RrB9/lSxA4YGLGVkGdi+MHuAZvwGngREXCqhMtsDzrIz6w4/2IEjQFLuK7dGi90
	 hBMeaI2p7vTTolFpMF8HVW4c8SiYwiDS9KJOViYwnEFDL4d9TE75dVPFWTGsyXXxydSne
	 ccSkKNuE1nGjJOBaxmB+jHgOAh91iP/nRQmBhaMxh3GBAFTctIrRCWVhOwkzQ+Vjn0Z94
	 3aX6qyK8yERo5SG5lkTu+C7CW5NgXp7kXv48QMJgwQSrh0+09X7fqakCokpzi34fv5Xj2
	 tc6zh93KH408v5ne8P1KUIjLOoEQmf+Lzk/f3gF8ehpZnmTsYfh4U5646Sf7Yi6f0Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hui5jD0Q;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59BD560A260F
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 00:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59BD560A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hui5jD0Q
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-48ed0b68895so5049806fac.1
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 16:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678461; x=1799283261; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WdsxxoJ3X56hojj92O2d1d2rvkCWGAVw0pQSLu0KIn8=;
        b=hui5jD0QzP8qArEMSuC0WhpFOrzN+kecjx4BsyRjgkJsp0f3dQZOE12VJuZjCkoPPc
         l4ntBIG38WqphoN/BHFAGBx5ftFKc2j4TzcPonvcjBf2DPWgo5vJzLyJJMvK7yrbSJOu
         X258xh3pHH4E5eYSylgoIsutKrkboqg9Gok/+r0h7YJ8uSGX4bGHuZfv1xhIcKy81WVg
         KCpMj/ZeqJqLEXoJVTIumLJy34RTKndf9Sgqmk4tFi5MdJKn97xzORS0cMHW2t9StAmv
         /J79WbeQ2uM36kn5caJmkpxXK7s8DB3u06vOBbfDv/5lMHrHxxdEgARXeSdnpAECWf+o
         lLZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678461; x=1799283261;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WdsxxoJ3X56hojj92O2d1d2rvkCWGAVw0pQSLu0KIn8=;
        b=x1zHm7764c3hv/dKo5+WFKLqOILSTGp0tohHMvHzh2n9yagMw1n4AcMbZOatin+DWJ
         oN+PaDMAxWj6WoKVlmhiK5zbmeLH2s4GsJLpZXF9pxoF/GJcG2M5KeMmCgUCeH+wKXgN
         AELrFUjyKqvSfL+iKoj1z5Ebab6bBzGKOwDgmtmfIQ1M/YQKcEr4+tJwWOrqRHntDOPU
         gVYWFC+3YJ+zqiXupC3hV/a1r6LhJn8kQSmiQrGUoXxyJSxrFpb0ktw5iCfgChnVgfOi
         j1vBFMp7I6Ykk8+JB8KVkkuHay7asfCSlBRdNu7mcO7XQGZ1qF1ItngPsJoxOJIxljDu
         NWrw==
X-Gm-Message-State: AB4q+uHa3ollVJqCBPY/wixJ3/zYeRUdJgEkAkpbpYMZJwTIT6rZmlkv
	XfF/WTlVGXdZ16AA5Y2BuYtShPHQtMTUo6KI1Bfd5zswq7l3OL48aOji
X-Gm-Gg: AZFdTZeb2DtT1lLhnOWVEXMSybduCM4ZIDuc3dDzmrvW83UgfE8YaVKFLiNWI9L4MjY
	cmrHG38J6KNgiykCEkNs1htDttTgGhrBjnjmi8+D6J8NKaeMQjmvUP5MoAlRstk33AE194jc1WS
	K2a+AmW9cwrg6aTKvdWEPiqk07Iw5+F24cI9gAOs89ANvC0A/l5TxCX/LUie5NjbifU5WdjBBeY
	K7D0Xby8CedoNEvgEjwAGS2P6gP5Gxrg5IpV/4ZHSHe8UYMvFOjelv7sYrHezsYy+/5iM5xYPjV
	oprBP7bvGAMcEsRV4LxtRwEd4Ut9qIXUzYVZ6eD7vXpACkxoklMeZbgDRch2fSCuJmj6l3R9E9r
	XOcJGMxavZLQvKwy/jc3uuGURGj0xJKElozRXdGl4shqv+tLV4P07mKAksymfgPYhT7cIPqVQ7i
	0IU7vgcfM5vCcNVhYY2a9bQludTb2C2AtpT/k2lNOy74IrNF7YG7yGlOzAvFbZbZ0yPFcjvRqTq
	tyhc05+KD2zikyRlDkovQp3LgoSlPGNihguszagmX+KhspK6v7ODzftj5SBt81jbzsq7cqNYE5G
	fPVMWntptu+GAOrWwQ5NtxP8CztLkw718osgukAGooYXk5i50e8/ZeyP30hOh830KNeK9zGiukW
	tDhYIJ+1MAiVcw6i+W3y70/tB8Z/WUwEej3caxdkgVjFk3Dc+Lbknn+pdUVjqogrds/Fdvl0rIt
	ixA93G/Zd5ICN+Su5hkWwrvFXCOFaQpIQP9DOzzHl6eriHwXmUUsVJaVdErm34oT44m+fzo79WF
	0A=
X-Received: by 2002:a05:6808:6401:b0:4d6:9113:25ad with SMTP id 5614622812f47-589a376b90bmr22165855b6e.48.1798678461390;
        Wed, 30 Dec 2026 16:54:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:43 -0700
Subject: [PATCH v7 16/25] drm/ingenic: Unlock the pixel clock mutex only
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-16-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Paul Cercueil <paul@crapouillou.net>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>
Cc: Simona Vetter <simona@ffwll.ch>
Cc: linux-mips@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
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

