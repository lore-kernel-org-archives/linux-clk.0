Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436015;
	b=2BeKp0flnlWzkpwrLhv4ahLQr6LsOSn+N2AVhq7JAoLYQOrNe5MkLFpdHjG5IIUFrqEL
	 wa9NuddeKE9P/JCJFg264eOmGXk3z98bi0Z8SHF+t22jpOgfgdL/YFx0Og392FqLBxxhT
	 xZlfH+Quc24iifjD/20l2F05lKO+H7C/mo6VhurH4NUSFL53X80SL1z7KeTiVAlLk4rrr
	 Xw3ye6YXLZwsoKT/X7ryuGhOLOIO+aDtZ5gugfqyN6TtezbUj/bXlp9IlbLk8Cr+TblTO
	 3uX2WP9tQJv2wqDUee/J/mDzSpgvlNAhgtB7WmefQ4enVBr6yb3jvBKDWRWh0HkpEGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436015;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=3kpmRdCyNWXoR2A6Pix84bi2KzhlhIIvxYTtnD1WOsw=;
	b=ZL00mn2x5mKYt9+HGujqBN34BvgdPSgAiciaJpF+hMVqdo6tQJqLuU4TEHa7GOk9s9m1
	 m3zy73radlOcBzxgIiKond9/vN1eYITStiIa4kmoCBYTVLQPhX0/cK7FxvI0W1O3in4gw
	 72197UBpndMfVHroehtDtPSvNKU4c0AP8iQeo3yE/zqF+zgHo+FRbB3xqjqT8W1ctlnYb
	 SQr8HPaXo60UpsyB9XVDIgQ/QW4hEPGgizSDIOS2qs4F4TDEGlyTI5r8W83ups254v9qi
	 urI3iu/4AlyYZMKJD4gG7chmQ9klvZAgbuckpf39qYprfVHfbhfJpFFiG243DxChSbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF71606A31D
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 15:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CF71606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490d59c3edaso132760f8f.1
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 07:46:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436013; x=1798040813;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3kpmRdCyNWXoR2A6Pix84bi2KzhlhIIvxYTtnD1WOsw=;
        b=JeEZTDpJosBaCPQAhijK3o8qL+e9Ggf+z31S4L2YXyBocpY179p/iKgYOtMdCLBhmn
         zB1nA3OA56kY8hnrY/qRUotILiG5AMBwmVWnw/4o4RoGKHvjO55p0qQTg/VjEth1vQys
         2laXZ8e9dis8hi6+wgU08O6ZxIqjQku0Xd6lghDwiVgakWXdabYBzxVjrFHPkns8iabT
         eZzrbUPdhqeurYcPmT6dDpXcjcrBIX86JjT+o9Q2dV9HiOvBi2KM5w1X1tAjJtdHpMns
         7+m7957jWPrw4RN73zeQ+y11kaHh9IgX+e3EBtNcLyeHfn+evfmx4mqE7RTmbyVxDAwO
         aTJg==
X-Forwarded-Encrypted: i=1; AL+hErF1US1yQRLxxEUCWuQW9qK9bfiqR7vchQb3ROSBL0sWM8uA+YvB20dfiDKmG+r1L/leHcPNFmxYCZY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFtCxFS0Ct3wL0dSiDf8cLCUsws5Brdod9ZCtEUhgXTK1SF4zx
	9ZP6fV892OcchZRx1+oV5Iz/FZwt+oW7zvKa4vbGlw4Vsof9Pr7t/sCS
X-Gm-Gg: AZFdTZfzdDpjst1UpaNopwYHRyvfjueXjrpFleXiElPjiVYL6tMjdi45ndcoaGMgWil
	nAxRiWuXiOu6LHY+wDnKpPHlOef2mQ3oFcEeXGJUGfTOUv6FR90lJkVdkcWjSiJwTTEn58EWNhU
	WuNqn6cit4iGNXuerl0V6J994i53MCfW9IkopmrrHxmOmlVtQ33sZDtA7sCVSm/S+fdsBoXa50r
	VZAlbl0Rv7hqheK0VDzJHm2z7uXHTf0toPWMGgyln14ktxWhCxkOmNM6u/E2gIBvbTWi3TqFlIb
	ogUHnkXWCVJscNZ5+u/sOT2wfdYsmUb9aJQqe8e30ve3RPz8CBQC0X3gTU1XK8L5JPNIQ/3LsFC
	hKLEvmxQEsQXuYx6PkUIxy9x9xNgINyK6LtvfQ0hFimes4C694ZbyyzPvwBoKfQ5Wvwhcg0a7dE
	vvXCeqi4yQR2xeRb8awZVu+ZH3p79BJ4CzHqZTFSb6z327VQ1AHMLJ9ac/h/KFu8hHqcT/P7h4y
	0ufoXVbJ8R11T3my4MukKbO2e84Zlc68DGI3nhVvjySPx4uGcYMqv4qkujzLGH0LVVUm1fHf7Tw
	k7vQtz2jvG7QglMFMfeW7OmajxIXCQfFwHr+03p3rItut5xVcy0zijEV0LTMnhyTyiqMjTOd33a
	ujGKm4XZacZbw6OqARUtIiJueVAbkFZ2qdxdm3vuIyQ8VDA==
X-Received: by 2002:a05:6000:2709:b0:4a7:a8f:5297 with SMTP id ffacd0b85a97d-4eb8483ec17mr766742f8f.19.1797436013376;
        Wed, 16 Dec 2026 07:46:53 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm6251570f8f.28.2026.12.16.07.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:46:52 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	Ronald Claveau <linux-kernel-dev@aliel.fr>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [RFC PATCH 00/22] Amlogic T7: display (VPU and HDMI TX) and Mali GPU
Date: Wed, 16 Dec 2026 15:46:50 +0000
Message-ID: <20261216154650.1406363-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
References: <20261213100421.907799-1-tanure@linux.com> <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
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

Hi Neil,

On 12/14/26 09:51, Neil Armstrong wrote:
> It would be better to reuse the current drm/meson by making it more
> modular, try to move the current GX/G12 code into callbacks and implement
> the T7 with this.

OK, I will do that. I compared the registers: of the 81 VPU registers in
the T7 driver that meson_registers.h also defines, 79 have the same
address as on G12A. Only the two OSD scaler control registers moved. So
most of the T7 VPU code is already in drm/meson, and the T7 part becomes
small: the encoder routing through the secure monitor, the per-OSD
colour matrix, the OSD blend and scaler setup, and the video clocks
through CCF.

My plan:
1. A refactor with no functional change: a per-SoC ops structure in the
   match data replaces the meson_vpu_is_compatible() checks in the
   plane, CRTC, VIU, VPP and HDMI encoder code. I can test G12 on a VIM3
   (G12B). I have no GX board, so I would need help to test GXBB, GXL
   and GXM.
2. T7 VPU support as one more set of callbacks.

I would base this on Ronald's CCF series, because it also changes
meson_drv.c, meson_vclk.c and the VPU binding. Is that fine with you, or
should I wait until it is merged?

> Separate nodes, as today for GX/G12.

OK. The T7 HDMI transmitter becomes its own node and a drm_bridge driver
(DRM_BRIDGE_OP_HDMI), linked to VPU port 1 and to an hdmi-connector
node. The HDMI PLL and video clock setup stays on the VPU side, as
meson_encoder_hdmi does today.

Other changes for the next version:
- The T7 HDMI TX PHY has its own register block in the analog control
  area, accessed by MMIO, so I would keep it as a separate PHY driver.
  If you and Martin prefer it inside phy-meson-hdmi-tx.c once Ronald's
  series lands, I can move it there.
- The clock patches (HDMI PLL fix, video, VPU and HDMI TX clocks) go to
  their own series. My vid-pll-div patch does the same as Ronald's
  03/18, so I drop it and use his.
- The cursor plane comes later, as a separate patch.

Thanks,
Lucas
