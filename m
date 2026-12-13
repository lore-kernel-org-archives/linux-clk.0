Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156287;
	b=0OvYYYkKN4KObkU29iLiobEWYF0FLKFRBbpKQHrCXv010bekjlMLxIH6TUThSaFhJpPa
	 6oSO6tlViA8RPjV4C01C8GF3zFDfFmogXJs29Of/qsr+qfCQvTQtB8sfpT0i7uydzHsPM
	 me3jikF3uLI9zWLiaEZ4S21XLs7kHwroWlxQJ0CGJTkHC2f6Hny/C64+FUM3oNiMXvJkS
	 2K31pPiYDMe/1QAug2Ey+QoGkkOS5XZrDLa9uiFITQkAP7K144VimKTrqfpO4I/S9Vz/X
	 53RInIia8hDKbGiWsw8Ub+sXUo5OfQiow0K9dkGyetCjUMR9qaXuMvKxqrJz09r9NQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156287;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r48xEZKkDA9Hc9FpyWW9a9tmbEcaNJgGropUxLn44mI=;
	b=naMs24sdet0Iits1mJAi9QdRP6bnENgrY932ZknFV2TzoLa06rUN6uLZQ/4hkBechjRP
	 p65LMsVH0mLM1iynfpF8f5cdipLQSBuW/rsvnsF+PyfkwrDqykY5Hot/R0p2Euo6CEabf
	 kcwKO7Wh+wzFQlFiMiNdnRL+xBnpAQS81QCmrZhmkRpKQdWnP0/rfEm3f3ylAaknBYJ07
	 fKyfoI5vWRJyC/tEV3X37tBpHIAE9LMl+hcECKyTyOVUfulBZEbproEFNEuwmednUbAVF
	 tmpvFCJ8njWr7/na97YB1hTkio51GKIZV2HBnolwdRw0YOXfEo/GjhW3HOlbaU1eTuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB3660A3801
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 10:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CB3660A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso16445645e9.2
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 02:04:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156286; x=1797761086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r48xEZKkDA9Hc9FpyWW9a9tmbEcaNJgGropUxLn44mI=;
        b=FfN6jspdyoe9l3Z2KLs2eK8OgDDupopOji8kHe1dzjbJxQeRY7O1TPQ2ETmUAZRRov
         Qp1JQW1iQjdPzmbilRsRKjIwU6sA8KyCE9CKc1NjzhIGj5s4+fhXODKZQCt/lXQ9ppo/
         BurDwf2+qPblWnUPphliEDVYqrnl+O7q3xOWuuEIGaFATp94/nsCspaOFVKqTLCfx1bs
         iii8tYUMpuFJqcq01Rv1uRYjAgogZVrbypg0Qz5eMfdIEdQNEhZC4InrTLYPsKQYUU6l
         boixU3AXo6QDGZnjssb5KrcANVqY08LvRWzj1jJwjLBjQswnot9ET/StkmidWbEUiMUn
         +J4g==
X-Forwarded-Encrypted: i=1; AL+hErFhOd6OKhMZScbB00OL57VnmPi1CxDFQGp+M4c4Y7XolAj/L8t8u+oaGOm0CXI4OA6HMpG0gYrfMdM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TUwWaSgqVPf6FTMIQzLLhkjpTmoVd46zVLACNWwNJa8m0aaDR
	U3+J9eZvgSuM1OY/6wadLIM/dgsaHhpt/CYtTxvn5STAww+vyvI9US54
X-Gm-Gg: AZFdTZfJQ4NeYUWuZ/RYCvxh5s27BjrsUWDs0FwoGEIxF9+/ioC6PXeSBvyp3gWGWa2
	1UgzJonieOlaJmeHevPKp7zByN8Rfm7w+V04cu0cSVxKh8Duls9CYeL9qsjlswpiZWsR7sKo69t
	NIfKL7zjpavtk6iLZ45ehpboSpPbsEGoGVWSUz1Jj0c3fdNGLqkxO8t+qg2QDjxwV9ec53lxt1M
	JERJGQTK71Vb9y81JQ16eDBgUeI+Ie07mssTOaPXL0vAGPQSv96GKp9jJvCiNIAwIfNZ4Yx6kxL
	f1SW8uwXMUD+hhnkg0GMOrDtI/Wwq/EKvM7Mt7tmBbNdAU1AeVWhQDNeHeJpn+SBByH/jUujj/6
	/W8LFqEwfiXw7QN4/HbWHqg39l6C6GVmlBlHl5JT5KY0ms/84cu2I2K23WRnAx+h4tNPVgbVdAD
	683oAVQ8UlYdNbS1pkBZLMEhxlFrNPFxB5guZU05x2ynSf8PSmUPsOlwKcGjXLOPPwjzeIn/SVo
	hlPbpLM3jx9BBkK76IIYlQqCPXdZfbJwO1e6pakAEQLVf5ovinX79NIEGUihiggKhEpxy22b0UB
	SlUldcZjPlZZpI9eWugSYIWWEnYdGsLtRZ19WqlmLAmVvud8J0i9t9k1lh+X0CAr2lTY1IHxAcY
	7a2NHrI39cXgRKtsjirfob4DI
X-Received: by 2002:a05:600c:5397:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bc9068fde4mr24910885e9.19.1797156285892;
        Sun, 13 Dec 2026 02:04:45 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:45 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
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
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 19/22] arm64: defconfig: enable the Amlogic T7 display driver
Date: Sun, 13 Dec 2026 10:04:18 +0000
Message-ID: <20261213100421.907799-20-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Build the T7 VPU and HDMI TX driver and its HDMI TX PHY driver as
modules, for the HDMI output of the Khadas VIM4.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 2b815cdf0b63..ab5d84911fd3 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1027,6 +1027,7 @@ CONFIG_DRM_MEDIATEK_DP=m
 CONFIG_DRM_MEDIATEK_HDMI=m
 CONFIG_DRM_MEDIATEK_HDMI_V2=m
 CONFIG_DRM_MESON=m
+CONFIG_DRM_MESON_T7=m
 CONFIG_DRM_MSM=m
 CONFIG_DRM_MXSFB=m
 CONFIG_DRM_IMX_LCDIF=m
@@ -1654,6 +1655,7 @@ CONFIG_PHY_NXP_PTN3222=m
 CONFIG_PHY_SNPS_EUSB2=m
 CONFIG_PHY_XGENE=y
 CONFIG_PHY_SUN4I_USB=y
+CONFIG_PHY_MESON_T7_HDMI_TX=m
 CONFIG_PHY_CADENCE_TORRENT=m
 CONFIG_PHY_CADENCE_DPHY=m
 CONFIG_PHY_CADENCE_DPHY_RX=m
-- 
2.56.1

