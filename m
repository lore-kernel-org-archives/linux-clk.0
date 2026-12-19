Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720127;
	b=atV8/8fKFggY5beomEm1QQ0gFxpkSgY2Yyz+ziuoNaO7QzsEc4Q6q3x94gLRSY45tzyW
	 zuISe8LvOK6tR6drzgpc2trjl+L12PtHY7T5csfoh2/nsXYwzLb9M2+nacKdCHWXFeka6
	 iA8VxK44e4+dsrZ4Vvr0sl7guOKiN7fHUQ6AftSaZL4WZjn2eAo9KnblTZZrJpa2SaAg+
	 wW+VEUagEnvlBWENhR6JOgc+n24K6HmxHNb9ik1z5Yo//RhhrO/tnI1zMVVHzn/kQC6yM
	 SKFY7ontLDmav1FjUZIYyb9IMLvm7FX5HSPebnsHj8Uvg8UcylaTanRr/IuelhZ41lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=bP3RvIvRVqPbjfRo4fm4w0mMNkweimeaDlk09qgXbNE=;
	b=GfiScKhNfW7LgMndEwx4Dq3vw57u1gD6Es6OIGMcqmwNvutAOk8bUG4jCVPkeVoS6ACB
	 WkF+GfAA1y1wwvzuf7KDetsJTooF0GnWkdmS+wl5p1ROePSKgmeZzvFPgiChNfRGeby2R
	 oi9kJr+qD7hGL2z6W+2lMtcIC0UHumOhvXXQM4w3mnTVzJDqHXva9UCzZNxK7Gthh+qG0
	 bp6pyKkxnBNFWviMHmgjyNpMHC/V/l2/NMErg5d2SufZ97eEvjQot5tXXzUnvrxq+cL8C
	 sdwL5g+rJFOipjuHwiCYyML6Diym8ooLfyXGD6cu8WyEdcKH9BVQ/exmW7eJz4Ni3oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQZ0Me41;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0117F606A6B0
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0117F606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQZ0Me41
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-5149d24348dso53371fac.0
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 14:42:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720126; x=1798324926; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bP3RvIvRVqPbjfRo4fm4w0mMNkweimeaDlk09qgXbNE=;
        b=kQZ0Me413ubQd6IJoNQJivkw3FFNvmNjp5q5I5XUQpGRcfZ+FzXMtDV+EvUioU5WU/
         JfVBjimq1GJ7N8XGbAAMypEQi9Xvle/2VxfW+uK5PpPIBV+BR8XleIb90JcW44H2GkTM
         Qxuhk58fvu8Gdoa80rUKPf2VXqFC7Nm+87tMs4cDYN058gHY8ZH3dvK76WAwQ19Vx437
         HQo2uVJ0IwgSVXXBYUKGV2rGwL7h6Pkf0hZBGBPuJwdoc4HNYhiSu4Dtuoc+Grqwuccn
         2Renl26FycsQa5K6mdiVtlKHaRMbCRk6ob8at8Fcqti1vJYxbcDvp4SrmKXdMPsg+Swa
         wdUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720126; x=1798324926;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bP3RvIvRVqPbjfRo4fm4w0mMNkweimeaDlk09qgXbNE=;
        b=cFgULIPqa66ScUJNhon/xYZrYvou6UNMoSDG+ZaO4eOrcjG8ls68apxVZwc/neRPbC
         BsikDPtkZiQFU6PREJ3H6dkl5g5VgDYMyBbLi1L0+Sxg/nKT841AcFgicdi4eIfb88Dz
         pE1Q7Gk/vnG3WCmtNN9fbk3tNvf4adsXZxr2c56eBzCmpix+3RiYp6oEmZyTBgLbbu5p
         ugYcmVZJjRmvXg7wUW+b2Y776Y9zLpdvF/WACIkMBn9H1ju2uEUvgpyfBCB2tuuvkqN2
         fLZ+FscMK+2s1riiJl7tcP4MsW8WfgEmt7HEq0ZUu1xQlrFezbj4713yw9/k1T3xFYBS
         2M2g==
X-Gm-Message-State: AB4q+uFdiYoYC//tDXxatLKOTEHaOURJJ3DPYftHxBGFQuvpz76R4Bhf
	+vbfilztAwNSOerosN+7CO8GuiuYz+ZKFSW4WG0n7gRgCdSUWojTpa9i
X-Gm-Gg: AZFdTZdTJxUSSvT2bTZ4kKrj6btw/PTwcyvLUrN0/os9kVZ3i5ywlydwvVW1TEAHma/
	aBwUr2ry5//Hpe15jkDaDXN6oncoCIacgxxWUvHhJYRfjjixIHJ+gf0fvJVAapqLfiGL9sngW5F
	mwYEQyrSlTp63cF7ZpicyKynHShvYms8cwPS0ATXCWIW+Lm9SV/zq4kFSCIRmdiqkeN0YCqeVlt
	CClzSgIroxZTuTDMXlO3dnWCws3wes5D16vGlk9f53BOE2F4FOJXAK07t+4DydyoZa0I/aqRFuR
	6Rbiir2GGkeQEuLtThw5cop1FsBW2DOToAl8NxCl0hSOSh2LyveqQx+y3pA6MCatuj2k0QW/SWA
	GWRy617g19ibOcH5wPtZA6nMl3cZH9Mqx/iIOl6TKSK8ydDne0GyS2QqPINPaQNRw3oi8BoopZI
	yPr7u8IaCPqDnREF5cJP5lNzuQlKoAOAkbk9rV9xKYyUKAi7gj63SneGdGjuA2B5HU5wYRh4SMK
	zP1K7okC//s9mJONSjj6eb94VIKujZ0Q9iYevy5DFG/12KhkFaAvz+vQI2cx3ki85Ib95wG0keZ
	EdWZxVyuuSW25imchekhQzeIKOXTBFyTDCN/kRSNIu82irtdz70NGO0hLQcETCvLqIlCHGaS37C
	VscPQ+ZIseR2cqj53oYOSLCcGcUMFkg1B+SqyOHK9Zm4TXBtV3fZq5W9tgM0sAFg9I4N9IEyq64
	pYwOqX0MTcy0f9C9UPdYcElprgAyJw141aAwALYz3omapUcmhvflhj1OxSdXgBAFKz7FDp9tGX5
	r8w
X-Received: by 2002:a05:6871:c8cd:b0:475:e235:8fc with SMTP id 586e51a60fabf-5121b877bc6mr2074794fac.26.1797720125997;
        Sat, 19 Dec 2026 14:42:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:47 -0700
Subject: [PATCH v5 16/25] drm/ingenic: Unlock the pixel clock mutex only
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-16-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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

