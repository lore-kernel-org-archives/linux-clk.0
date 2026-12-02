Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216909;
	b=AqiYcT8l1thWpwMtRXkxvtO9cxuchtGgJc05ZMMrtwKWIbsfhCNtOWwm9rUbCGSYv2U9
	 g12JdxqApAinhSn2+0FGf4LT+dsSQrlnJYB+KwjiRLK4Eldm0sIfS3kxxDPlzeNsdMsKP
	 lzXiJdl6HruirRQ6uLU00zwxwj9NRtcMg70eCKaYK3cCXqFBluR3oiRWBGGC02xJa5+Sa
	 JBTz3GkJXZhu4H7OBVfUBLVwBMfJbmGdywC5bRj2F5BIcO0+N6yqo9WF9uBybLghVC0vG
	 bzvjuxtAYdFiSzzONx6L9f3npna+68Pe6+ZM1fGR9gaWkMn/83ZB7yTHkJAGqpIz7zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=cgf6v3P3sgaB8PIW3avy2Hwl3KA3oKFHkUz9h3yGV3E=;
	b=R/DVWRU4BfeKA8mDWjrpJEkCue8xfSCXVbHWDMATRyJc54UrVnqqPnCTnKt/AL5BLIbE
	 3gQwwRWpZJUd4p8vqA5b+5KBNW+QeKVXAX0N9yV//WvmWOirUXHJosMO9ei8sxJ1sNboC
	 fQegnEZeXVr/D2WUvTNxMn33TmFIUA73ORV3P/kwgZgbI66epny3QFTTiD6MZqbab4lkR
	 NqG/Ilhoko88aXShYBaDT7dLd3erV2geXL/610kbscSd5oTqAPu9vHxyr1D8FOr0n9ZUi
	 8++G5NOQP1YuzhJcD8//XkL8XHV3bbRo52FUoZGtwN35Hd/snDYiRza3KRg8j+Ns8EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VaQkUbKO;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D94B606A335
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 13:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D94B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VaQkUbKO
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f0918f9e8eso37502685ad.0
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 05:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796216909; x=1796821709; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cgf6v3P3sgaB8PIW3avy2Hwl3KA3oKFHkUz9h3yGV3E=;
        b=VaQkUbKOiGMuHKa7fMmVIXBnS6dVE5dZz/6dq9VvAsUQawZAdibpkWutepQWvfRoFQ
         +hGC28tPwJwM3M1ocgPwS7/PodmNexTE71dsb91qgJIP88ltQtV+k6mKOnN7y2q9bsq2
         rpxi6u3BifsvqPwj/wAGFjAPW2BW2AnLSTOBFQJ2ScTgGC3JtP2Sv8uxkCsQC/fBAhHy
         oufBUjZxKdJ2NnZhnJU35FcbwfD2Z4i3UfY96xDHNrcBGh2mtt11o/MmNfCQy+az2xA+
         qqnZakt9nFsqXO1nPoilyp4PuVeCYvan/v1Y3m1+FbcZwXenWrvPGd7YQbXYAXjmY2bR
         OUNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216909; x=1796821709;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cgf6v3P3sgaB8PIW3avy2Hwl3KA3oKFHkUz9h3yGV3E=;
        b=B/v2vq5y7ZKUvJ02dCxED2bd2Zwtdku9dxK4oD9KuhFm8iLhqulf1oEkffxDfKqHDM
         vEVGDBGGw1LJcqxVel70Td/OLHu+vCCMofKAP+L+9Yy5hd9yCKLMGZ99quowf7HwICr3
         mUQwcqILisPs5lX91px6Np4l5eGR1SxT2TUvs+gibGWhBPEzmEHyThXyTB34xBAknLQP
         9km2HOYdqRZRQon4VfW0PjAIeNDMXw1yIXZ2kNQQR3AeF+nm7wJtNmkYXb0aXv8tGG4S
         8+EAAuNA6SAVZTGhpU+Xr7TA5GInfXmjlRdA9Rpr7PDPaVx7uGThCxZn139qmpfIrGet
         nd3A==
X-Forwarded-Encrypted: i=1; AL+hErFpHyZkznz1+Fazk5gA1lA2pW8311Z5GjB8XbaHoP4yvx6jhB9fytbT+Xk+Ptk2bCE5JrAji/8oxeU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+c466HFdOYiLqN+W6xNjiJZ/0Vxb9msMDrHWI2er5wY721rC5Y
	bMTAbT7NvKFGZqgHkyp3a/ukY/4nUGvtTSGvfgzp9nUj1Qhcy3Fw4Bwc
X-Gm-Gg: AZFdTZfxi7JimUCDJ6kGl0VHCPKBSrbOFBAnK4VNmLo7bUVGZfnrD01+5Jbq2bPnQ+Y
	yQKt/YhTWlXMbQIY1SaEpev8LN7BGlQdI16fAMJ1rN2ZPZuYpGu7H+d2+rUMG+Vkqyq3zL/Wkp9
	wgVM7P4CcrcmsCNEqKi3+Mg1z7Bx0gM6LaOh/GBiaCU0QFMiWl7snI4lZ6tPFeLnAaDQVLdGDF2
	LRIY9nX3sa42DDpCnQI+QqnndfjKxDrn4tpl1KwXecoMU20k89FNpv/Vi6pP7bQEcNYPV+4HAt4
	h7Vr4SWgJ09Zvo5r68nw7IuAfeYfQnyzjCiUS7WJCNL0nc5pxDgl+xqqHxiHcQ/238W4HB/ftL0
	oANFhH4tbMnrKKNyw2zFcjjD3cvAIK2p4cQoUQPz+AgISHccftyoyoocnsv6RkPihBmvwkkrHSx
	Rb1732IudhaF8eNCvk7gBlgoW3Z7TFQ/iWUMvWBR5Y9+/N8yuYbTiPO2/O+QCewfJTML1KDFHuE
	XubdrNpEqGy8qyCjaf5hxat/+DZm8uChrgp3K3qhi9ROQn6jiJoquU2P5V0vH3zbCp1M+Mpd8rb
	4CMHf1q8Nb7fyoyqoO+Rarz4iiD/0Ehfqxw=
X-Received: by 2002:a17:903:38c8:b0:2ef:f555:6312 with SMTP id d9443c01a7336-2f03f20362bmr481784695ad.58.1796216908958;
        Wed, 02 Dec 2026 05:08:28 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0742996aesm169976705ad.11.2026.12.02.05.08.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:08:28 -0800 (PST)
Date: Wed, 02 Dec 2026 21:08:21 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 13/16] riscv: dts: spacemit: k3: add display nodes
Message-ID: <a6ed335e-dc19-4503-916b-e0e02b5120c4@gmail.com>
In-Reply-To: <sashiko-outbox-239604@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-13-ce6cf7988202@gmail.com>
 <sashiko-outbox-239604@kernel.org>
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

On Sun, 29 Nov 2026 12:48:08 +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: High]
> Do the clock-names "edp0_pll_pxclk" and "edp1_pll_pxclk" match what the K3
> APMU clock driver looks up for the eDP pixel clock mux parents?

[...]
> Because syscon_apmu does not have a clock named "external_clk", the clock
> core cannot resolve the PHY PLL parent for edp0_pxclk or edp1_pxclk, and
> spacemit_dp_probe() -> clk_set_parent(dp->pxclk, dp->pll_clk) will fail
> with -EINVAL when edp0 or dp1 is enabled.

Not a bug: the names match the clock patch that Jerome Brunet applied
to clk-spacemit (see the cover letter). drm-misc-next does not have it
yet.

Cody
