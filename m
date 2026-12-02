Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252020;
	b=cr+/sMoCb8aC6p6j6rmeXMaYE7XHVqvK3N91MaKAjmzpVzFzCBkyExvayr/DDu2ULHr6
	 ww6Y0w7/qiT+UfSQSXBmlLETSuYi1E8sPXRWZZ4lxzvb3GNdZz291DMgKKaf/Uyu1nb9E
	 47d13maPo+MrJ/BlP2+oxGLwUm5ILN3+kogj5diN/WDg7ylOqkaELcI0AxxTdnbwjnEl9
	 JIZ+A5ooGJDATcS4FDWb1Ecvp4oSF803LzwZkcWmXL9tbxxVu8RiCga8lUGS2VMUPSUao
	 7Vz+ygI44zJpPWsQxwcdDSZfxgSOxC5ywlmd1i69xT3maYhZPggARZ8XyY9b4y9m5NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=KAIcgJzIaafuvKFnyiacFY0CuyMIr77NuVinkaGHd9w=;
	b=dkhy92BASBfb+QjgvCRVWtONnrDUozXoXh+OBD20jHRasQLGx5xXO9dYF9qBIbKZBMAT
	 AFgXeRuzUyyy9U8sF3Zt00Vu6tWICIoi8QQ+MfhoA73nTKCenYb6SQ1OJjECL3aF5k8Xx
	 Prbr0QiK+LDgWV/ZLsxYqbVb0QE9efYWGkVRDBpwbqPTssuc9OyHglmqMCj3FvPJHotAu
	 p7joMmB/7RoY0r1cVY+Ugs9VCG0FRJkW9GPoqPyQxmEneWpLT9/npOcK+19hrZIoWU4tx
	 VABs6ARSxM6Ki11DY2pgd5uii3RtVzvVK7pmMaaHJ+7rMzOJsMmQQqYviW/yVKl2zHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OSq8jCuo;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2EAB606A322
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 22:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2EAB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OSq8jCuo
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b14c80b210so2920086a91.0
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 14:53:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252019; x=1796856819; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KAIcgJzIaafuvKFnyiacFY0CuyMIr77NuVinkaGHd9w=;
        b=OSq8jCuoYlylAfVlK6qPi6mg/tDaxGyutGokwGBkvLT4oVZ87hLcL51oIIxdUbPWIU
         a6mjOYAiVR9cPPZUb+JOs8Hc/Hl3+bmNaayWjKxsi6bDjHXm2PQDgcxV79qARCMaYcuy
         KzmMGNLBwLnoM7nS22SUxbyzLHMLqEd5CKTpib6MYVIpVS2mAkg1tWnV8WF3rfwwFoZR
         6Syki7vGXcVSA1wQDMDGpv0d5KMP6dZdYWsDjqqegf2apD1Qw+6yC7kNYHgBbr8c6HWZ
         mJpcljIHEYnoEqz1B/xiniKCggdjXescljBuJxRpYISZV95tTnvZsK5ZONXYxlOZ+SC9
         cjBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252019; x=1796856819;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KAIcgJzIaafuvKFnyiacFY0CuyMIr77NuVinkaGHd9w=;
        b=zQAbfU6DHMh5JxJZXugAM7qTx7DPVTFDd+XYGdg/PMJ23o8nimJSyuwn2BgnvrLBA3
         WVC0uzFUQ/w1+gYXEpwJpVmB37OaORdDvkWFO9o44paBsQF+JrGoCRL4sC1rGvLRweJa
         cwg5Q1Asb4qgBQGRRwthSymxdGIFg9goXr7KdwZGcvivXULlosuJGa5712OxZcZcWFTE
         Hmt1C1tdjfClDcpY7AxbqGE2XGFS9GZTzsl45/M7fc0ReCzzvf4YNOjW/ROK0vkW1yEZ
         cl4G8+iYeG8YnluNCQGby7zc4kAZ0TBWW4v3vcbg1wlcY79twiTvoacE+yDEhGp4NSYl
         3nOA==
X-Forwarded-Encrypted: i=1; AL+hErEZkfZIatu8VauB/I80PYtnktYBEGeHVc7tQW5U9MCV2KOYbTZ0YJIkd5wQGZcgXpnIMOcChyI7nsU=@vger.kernel.org
X-Gm-Message-State: APuU4Z84UNGGe9PpR685AHaFKUm3mHSBY7if3/L6fS/seRYwX4vT2FfA
	eaTXCVtUcZ8csbubs7DpH/+WTI/l9gvogjH3eC0hhZqV8ZkMWY6oqdPxw2vSixMkC5U=
X-Gm-Gg: AZFdTZdr6yGrRi7SPT5gWxik3gmAlTDr3kJx9kW3iHi5TONbP6Xypj/XHwxudtBKbeM
	fMdyGfz3wshXX38ArS+KIdE9zDV1ff91WiuxWwa2L59sgsmH+30hOFFrn77RKVw4YA4SHFs0ixI
	wMgzMuHLBIM7QWmazYvav266Qi+nANZn1oVvoku44VNc3Jzjmhi9whrBdMGaTcHeVlZcB6BIUx7
	zYoTSclxdw/5GEXT/0wgstFFCS5yoHCoLisRT11v69oVf4NZxpWbVvwfZq5547bvITsd07RW3X/
	ZPwLDBu9s1R4irWXTO2VV2ugk3Rqxx/wOfd9jM+jocWE54UkhPF7hJxWpaAKuuF7qR0KSrS0gmv
	PcpIjXyvxEwJaekU+nC8+pluCNp2I/dDUZXqhAugqJrBpK/+9esMiM/rnWpYXqDg/qcrmEjsbfE
	moJ//RzwMCxk4Z2MqLQe8CpnjcF3KzzDUh/+rlhSEz2nvCt8XgOwktIVxe0JSMm8mNsfUZNaJKq
	3P1TjD5kqrdEuUzAToasHIluoYlLhYzLi2iwArjGBXuOqbKQWPF4zAnZxWYHIfs4ehlrLgwznPA
	Y1kquI+DXiu1FTO8sDUMY+Cb4glm+UfE6fk=
X-Received: by 2002:a17:90a:c106:b0:3b5:728d:2d22 with SMTP id 98e67ed59e1d1-3b5728d2f1amr12451554a91.31.1796252019076;
        Wed, 02 Dec 2026 14:53:39 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7996864sm1163158a91.14.2026.12.02.14.53.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:53:38 -0800 (PST)
Date: Thu, 03 Dec 2026 06:53:35 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 08/16] drm/spacemit: add Saturn DPU hardware backend
Message-ID: <71cab97c-36c9-436d-9de3-7d4c39b611e5@gmail.com>
In-Reply-To: <sashiko-outbox-239607@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-8-ce6cf7988202@gmail.com>
 <sashiko-outbox-239607@kernel.org>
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

On Sun, 29 Nov 2026 12:49:11 +0000, sashiko-bot@kernel.org wrote:
[...]
> > +	irq_bit = saturn_hee_get_irq_bit(INT_CFG_RDY);
> > +	if (irq_raw & irq_bit) {
> > +		saturn_hee_clr_int_sts(a_crtc, irq_bit);
> > +		timer_delete(&a_crtc->cfg_rdy_timer);
> > +		a_crtc->ur_reported = false;
> > +		saturn_hee_enable_irq(a_crtc, INT_CFG_RDY, false);
> > +		handled |= irq_bit;
> > +
> > +		/* The lists are taken: the next vblank completes the commit. */

Will fix this comment in v5. CFG_RDY and VSYNC normally come in the
same interrupt, so the event is sent in this pass, not at the next
vblank.

[...]
> [Severity: High]
> Can spacemit_dpu_online_isr() complete a_crtc->event one frame early and
> dispatch masked interrupts?

Not a bug: the status register shows only unmasked sources, and the
frame that starts at that vsync already shows the new buffer (both
checked on the board).

[...]
> [Severity: Medium]
> Can an in-flight spacemit_cfg_rdy_timer_handler() or a late INT_CFG_RDY
> from a timed-out commit race with spacemit_dpu_run()?

Will fix in v5.

[...]
> [Severity: Medium]
> Does saturn_hee_cfg_ready() immediately fire on a stale underrun bit and
> race on a_crtc->ur_mask_armed?

Will fix in v5.

Cody
