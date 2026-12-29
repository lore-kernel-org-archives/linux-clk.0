Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506114;
	b=rrikFcJOTwCaW+lYZ4vIv4Uu7LR8aRhjc4iRyUhtumoWjZ7gTDyHdTtjwD6DgNozQUSL
	 XhZxuWCOMGee+9PEmkrFUb+vCzNUpiIwBnouusfMxkKGQB93QCRo8MxjEHN6F4rOZtftr
	 scYpJ26U69JbRlXcGx97pbFvv1xxVw0nsJwlu1HxAyMOPswONdo86lujD0FXLuRkzVkR5
	 kcxH4Xsa+DLlhzTXWnrK+rjgSDRBm4lQ6ZD+/cklyCfhUk0fWpEWQKMaqv0rJoktQ0TrG
	 Ei97TqmHRrimujA8/7wKEbKzqv+Xvz+laubQpIcVCP5r6GYUg6qaWlJhyOuc7EC+CHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=WdsxxoJ3X56hojj92O2d1d2rvkCWGAVw0pQSLu0KIn8=;
	b=eSNxNb3EpDNFIp8c0SidFq6/M58A81dSU1shSHlzS/IJZXZ5xPWGWfzegxTsSbwBuQF+
	 fNN/Z1u+nEeYuDa6EvvqEG/VnPfSJXp0h2qwShS9GKQQXv40qa+qkhaQv2EQCvgutQsjg
	 71Z1PlWTLDifxvrMFZoqiwLPrMUk4KU8bOafKFIHnnwjWgB6agXAjxVAJvM1aq3tq+hBV
	 xRNyRwtwdF0H2H5V/YoiaX9LCw7ZiM9d4AJlb7wM687aquy5O0FBl1wLI72ddeJocUw3Q
	 gOGZsEGQ/viLRkLeW/WW5UPXwCCWb25Db3NhnnfSmkFfZWWuS5YCwYjoxUAHTGc2uzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLD7r5BB;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8291260A380F
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8291260A380F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLD7r5BB
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-7255d0d41ccso2996137eaf.0
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 17:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506113; x=1799110913; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WdsxxoJ3X56hojj92O2d1d2rvkCWGAVw0pQSLu0KIn8=;
        b=xLD7r5BBpCLSnmN9pH5eA0tJKd0KI+SkwHTNWll9Qs80NPqfuvPsQiVbHut3oO9/RZ
         qP9roVbzXqiJreLGhoM3pl27WsnQdNmVGt/h2jfjBr2oXmh0aWwsKDx6ifxH3nZ3ukF4
         H2KqyUWaDRsEkg7DkmjW/vyKdwWiL8RKxvqxanF2NwDJG1WCxxyecyyyX4eHmZKZdPaP
         9WBU8vg84BeeRF+gCTB9at6gTdQ9aIM7HSmKJ/NzV4m0U0Nf1EP4DjNrIPZfUaBzf3Tt
         SXPyk5YNCRp2+1Ei3LgZBm3i6p6qJNMvfw9KSde4mGlS+g7rNXC689B+hVxFkc+uLRqg
         yy4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506113; x=1799110913;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WdsxxoJ3X56hojj92O2d1d2rvkCWGAVw0pQSLu0KIn8=;
        b=JKfZ3Y0KxmFGio7gABdWkZddYG4hFKn/zbjsh47mdrT67RValoyXYGvg2FqX8CeQ6o
         zpQmWd00juPdRdHbwKLmIc8iih0djB5uDkncEhPosR4rPa7J/FD6nGGYj1hxotZmc60w
         2cfr9GvOXnh3XiqRz9wR/CbFYxL9QVT457yZRjZUIYS9F5RnE4Up3+K+hLixdvVOsQZ9
         Cs5DChSe83HDhfK4iIaeM13ipH+QOvVqXj6T6KojYVO3kQrIOSF0yTG0+0x8e695hYkw
         iHHW0ZNdnEjEzPpKdIVk7vGvUxYpo8AvDt/v8jpITT0o/yq9/HHe7I7e/rxS7z+rkUug
         7C3w==
X-Gm-Message-State: AB4q+uHjSqwzDaZE/5YeXIo6sEx5E8Td5mV4WzH90bvvpPqXii+/4fUc
	4sItjOhsiC7/u0BQN9l+k2Yr2RVgK5+y5WJhawXeFcf/0wRivWR0o6SC
X-Gm-Gg: AZFdTZd1NUpwcRZiZLZ8CC1ppxLgK/trbgbPG43Hp601a3iva3M9fuR5UwxhFh/LUan
	yxSFeH4cRUEtXV83kwZZB5774YfBDiKtMkC4hZCCE8YjjWsh93Fzh9qFyF9pr0gkExoqcY1d55d
	gQZe1SdXJXItxh2+P+w8+En+LpK/t3NSkLBSH9xIeJv9ZiRnV0jjdoyhfBmM6axZyXOWA+ks8hS
	IKECEhejq5GPsSN3+ZEK2bfGUcAK00gkLvUCXBnm4/jkM/u/CE4jpOfrU65SM+0CJ9Ef0AAUomv
	QTSyMz6nhfzVdML6q3Reiz2xCKmVEKp+38mEnDHaSJmcFg+FVBIe6kj8QQDvsQUbzMMjddQjqJK
	IyKtppwvd/rn5QN+s96JHS+GyJWEnug5v44y4EHY8+zY2uUcCYjLMechw8Ua6xmGSBPtwVZTiLo
	ufEftQkRpHX3lPPJXUzeSiSOnFTokJ177zzxp8jRrq9Xa5AsZ2ElAuOlGfjxyu11Ac+utrm7LRz
	Y/LaR+5P0oBmA43bhCnGU4idO3pgrs+d4xCFecnBD7TDFcX+7JMrFarArcb09hpGf2ZmSm2HoOn
	tVtwcwHkebVXT7OIyysDwVeEuXnT+QHNEfUrJbDUA6yP7PB741z09sURWn1kexjqMAWleiLAIdn
	hW1nyuhqnQRijikzVvg19THs999iNwbpekDL8pOtVrio6lJ70Y//mu+BL2DMVK3j8y7TMWFc2S9
	vEa+zGwDxm/qkpHQrHcsAeG3BcMI7wFEdILZ2ntLacbf8oK2jihbnUqn2mEilTpwOo3QG9JuWxn
	/jW
X-Received: by 2002:a05:6820:60a:b0:71a:e9b1:65e3 with SMTP id 006d021491bc7-73ac78caa26mr17838928eaf.81.1798506113478;
        Mon, 28 Dec 2026 17:01:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:52 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:23 -0700
Subject: [PATCH v6 16/25] drm/ingenic: Unlock the pixel clock mutex only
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-16-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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

