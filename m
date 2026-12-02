Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215202;
	b=pez8c+dtyO17jBfxt9HNhihSmWhe48gdRB+iAxkZ38LezoiKmkIx2wRMqp11b10z6Lj4
	 46/KQhZNGREGe/pHn5SUlS7/KcUngf6eTf0C0oNfU7fAfyOnHggd77POzwxYe8IYBbEWP
	 lZwcyfxukJjFSGlJgg3Aex9i08UFB9n51I2uuFWsAfOB2JDOKmxgVuqOqsCpFTst8rGFz
	 sfqlSQ2D8fdF9fiTNXkxvy9mCLazTbs9F2mAPKxd/2XkKWLhMJOgEYOrDbcSR6Hanu57M
	 Y7GDCFqath+k9W6kOzoflDARAeU9nvFV6F+KjwD3AuMFim/QjmKcxhWykgBpquxy1mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=pirtp2n4oCZtP2NLZmz8AVk33Ab4TMLwHiVBU0sYrrA=;
	b=v7frVv1Ia2m1HiYXh+V5Atz4TqCDHRfIOUD91wC8C/APYIVmtukWm5ywlyJIZN/9El3u
	 c97+XaYiSgU+5UPFWDih6oifVhTLKz1YST3T06J9ZGf/pwWkfxesruoGuWFSgU3wc8C9C
	 0Xu8WTb/hGA4+lArx87P5KUiavkzfB0B/kkqFTBplcrGZcQs1esGqn41hB/r/CuNS+LQs
	 Haiyao4jDyGGTuL4AD6h+G30fj1pPnDEY6azSP5T6JwkpwEStEwgYYq39uspPYpvClFGm
	 KXMR05D2xZ7RD4zEJAPxahs/F97B+Ep6MQqu2cYydY2Q25VJglaoODixte0C8FkKPqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fMn5Skxi;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D328E606A325
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 12:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D328E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fMn5Skxi
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b497279c25so4660743a91.0
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 04:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796215201; x=1796820001; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pirtp2n4oCZtP2NLZmz8AVk33Ab4TMLwHiVBU0sYrrA=;
        b=fMn5SkxiO0+x5ipYOodokD8DHKXAEswd6pMDEXQPmBsfFmajSRUH1ggS2vNMeRrIDL
         l85dzVfS4/9yxGFgix87gQ2P9Vgpc6uuc7Xl3ncV836V8qPbsqMHqHD1FW2RKn6Ma5X1
         wpwOySkTZcon/Fh5N0p4sBnBrhVOhQJq8XlFeVbVGgHnrv14iofNEpho3Jh4WlZbWz0p
         vMVg7QAv49YmFvllLcMHOqeIiGZEag2J17XdyMtjTHyvsZ2Qyc8qILK3SCwgMzTefcBy
         nqo92IEzrh5+BAhO5WN7SYE+Lydn10nX4cQWsbRflVnCM7qaW1CBIZ3g8+DvDnBR2tjL
         OiBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215201; x=1796820001;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pirtp2n4oCZtP2NLZmz8AVk33Ab4TMLwHiVBU0sYrrA=;
        b=ATw0yvLHgdgguT4s5IRuyzor6X7BrnuPU2HlogclXj3++4n+8cWq0x2uTQGr8zHimb
         L9ukfEtqjH41HZjATFaUwVi1IzSd07d48fSmSmjoNVRyj/TxnHuPXe0RzXKNbOXAjP1n
         PalzjJLMBG1P+Uxb1CSKcwZelHoUz8gGU5VlsIf7ey4DQeGdulW7a4ky/lHa3qeRPHkY
         vbQdg2ikO0AUEHFxDBs0+n34LA7I8AKFc6VbZ/fSEa8RusxTHMF7usa9bwWMoFwgdK3g
         JH9Kk/+DBKWknq1h+VMwaN9BnOubzpN3evKLKYohdSn+vGMUi8eaESeVKNhgpLFwctR9
         /f5Q==
X-Forwarded-Encrypted: i=1; AL+hErHuThgawrjsxODz5yY8pphyQuhMGMnlOLEO1P8jHo0hr9Bns9qXOm+xUNRrL4Gtty8Xde0I4ARJaIk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8T7oHWb6nfCVrMsWGiKS5PS/lI34gWPknKZLAHMkjbUgBDc9gd
	F/i9km2DZ6/CGRsWyGBn3lA+vSAl1wBm31aNDn2M58m5cOeKHvrdraBiTBzFxtp0xoq+pUd3
X-Gm-Gg: AZFdTZcMAlGoHtYuhRqDrg42mpck46evOMqBK4yBFsPcktcPQ3g5WEPEWD6h2iPldid
	muB1IcWV8CsaTLCfOnWfb6TDS5g3DRDrul0jP9ypKs7+3WkMkhIKRuEnNbaNs068pykfoPKT9Xa
	T+J2b2v72WAMOB4gQleA7NqkDssxGSPNqiBxHa/zmEXaJk5yCOOqPqbCoc2N1iECJYaZKZEOaI9
	q6KjaWd3bygrmfMrgXn86YV+KHIWusAk/yqb1Hmkb9TvPAHEgj8wU0w3W4r5JYyyxJB+vtXl/SR
	lShkHzCMj7bPYy4TuEEK0rroVbUc+hCCWpqUEfL26xMWb5vrBwr9z/wDBY56fvBs/PXjGDXiDsT
	GL9PYgNvzwNxr7ndVDEiveMZAgBsq9twe1OGECZidcaEUpTbuwXOJji2ar2coxGRGlVKQ7qKMQ6
	5sFHGZHufgdASPRvOcNyK2xL8gCTzpqyOCR66aFQH8iVnrD5zsoCTGM2Y7EG8dwYeCMZWElcjN1
	ktAz/9T5//BJ2iLU9jVXIN295G9HFTexWPFKnJx+a/qkRtLSSyIQ/KBaXld2gTRFGYDm1diRa00
	/yTozOwB6tJdKuQe00CXlez9MwAb9D+lnQ4=
X-Received: by 2002:a17:90b:4c0b:b0:3b0:a38a:6715 with SMTP id 98e67ed59e1d1-3b41c95dd5emr43192692a91.59.1796215201165;
        Wed, 02 Dec 2026 04:40:01 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecbd0bsm65548156a91.15.2026.12.02.04.40.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:40:00 -0800 (PST)
Date: Wed, 02 Dec 2026 20:39:56 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, sashiko-reviews@lists.linux.dev,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 09/16] drm/spacemit: add Saturn DPU KMS pipeline
Message-ID: <e2c0b2c3-ee2a-44d6-ae2d-7e41beaee6d4@gmail.com>
In-Reply-To: <sashiko-outbox-239612@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-9-ce6cf7988202@gmail.com>
 <sashiko-outbox-239612@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Thomas,

On Sun, 29 Nov 2026 12:54:45 +0000, sashiko-bot@kernel.org wrote:
[...]
> > +	ret = drm_mode_config_create_initial_state(drm);
[...]
> > +	ret = drm_vblank_init(drm, drm->mode_config.num_crtc);

[...]
> [Severity: High]
> Does calling drm_mode_config_create_initial_state() before
> drm_vblank_init() leave vblank enabled on the initially disabled CRTC and
> allow spacemit_crtc_enable_vblank() to race with runtime PM?

[...]

In v2 you suggested calling drm_vblank_init() after the mode config
reset [1], and v4 still has that order.

Although the race Sashiko describes won't happen, I checked the code
and this order does skip drm_crtc_vblank_reset(): the reset runs only
if drm_dev_has_vblank(), which is false until drm_vblank_init() is
called.

So before the first modeset, a vblank wait reaches the driver's
enable_vblank(), and only a check in the driver rejects it. With
drm_vblank_init() first, the core rejects it.

I tend to agree with Sashiko and swap the two calls in v5. What do you
think?

[1] https://lore.kernel.org/dri-devel/f0b2beb9-d0ad-4870-812a-fef530a964c3@suse.de/

Cody
