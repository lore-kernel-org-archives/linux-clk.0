Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156290;
	b=o7rHs1Dch++a958+2TmPcrKrO8D4S7xW+jM801l9IDo7finryXrkJPZQ1eWvZ586q27/
	 fpQibGO6Q7ZUdxAu8RnhLwGLUVWni/KupSGRysN9KSc0dOEhszOgIvtUlKFGaXY8Y6F/p
	 xMOccz6FZSZx7uP3cIIfQz5Km5Uf7HMJ8F06WzWMmCrsRniu5dgnHk6Uzn3zoluMozri8
	 XUKhdAJ89cixAAAiNAz0yN4IBFAVVu2H05m61MYbmhgjhXIbM4jPvAvjeT5vKi2GkgP5m
	 4LEqDVHTzdMECfWhArEc6evA2kiJiq33ter3389+9EHFh7TIiVesgQ4s0XvBU/qw61A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156290;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n27E12vnKtOepGhvFZOLf9QmjE0TPp2ddT/hxgjdDsI=;
	b=x3Gq9DUlRcuw2dJnGoCf8Ess4Yep0l0+sfhrw6JOdrScUtnfJUzIjFMFlDeclhPZeZ0U
	 EN/vzc8vCzGnXKZiEe59NPa5vhm4I3PK9Sk/lM805KLauT28O0jDGj+qmJk+F6lNrg/Ca
	 L5CA0RJrZ/x6I5Tu7Nt7KAD7B5piQiqWyfnObjW4XBcU2V+xkHjBUQjKO42OioY/wl4Lb
	 vUxfHKIZyDZWO+LX4GEktdSKClJqJKwM5mMCQSDvftlGm+bDgXG/CFWju6Ba0Tw4Hs1WY
	 l1CAJ95qYpIg/y0NfmQ5wjZ1xoE2dmzDSlKnNFChsMJ5IsHAora0TKNVGBwJjGzjS4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7F160A3827
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 10:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E7F160A3827
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so18006595e9.3
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 02:04:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156289; x=1797761089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n27E12vnKtOepGhvFZOLf9QmjE0TPp2ddT/hxgjdDsI=;
        b=cACNMGzbH4eFVwuQrYz1LklpgdhcFvveagN7lt4VxhmvLaxu/7e+FQO3V/YTr2SVrI
         PwxiNKhjA94vdP5TFgpqWUp0+Ls0PeQdDFNWxVTMpjsnrl2t/j9BTGDvuV0FBI0PcuuK
         CRv1d7Ir9uUyoixtf9ZzhzvABd13/sI/HMvlO4GUjlUCXgJtyID4fe7Cf8SPGBot+ieu
         FxkAzcdJu3ZUFLl2BtIz+uq7Wok1qvdbjIVi3S+JlaOkkeg5aZofq7mppac72CaR467r
         ByGEtzFas7eGF6bAmi2OZvpQaPRrxKW30AaDde4tJ6sH8RY6MGFTOWZpYMy4r7gYli3B
         h/ng==
X-Forwarded-Encrypted: i=1; AL+hErGDRxNjQVRoa3eFnfc+JQz3el9Rf23Chf2SQbpuRttB1p6jpoZ7J6xVAEvDpo41X+qMqkCdOzDN4Mo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IYuW0PUSJv+Nk7nxHolkZVpRdgw7lpl4XSz/nyahUe0z4MamO
	Gt3C4uk6VTctkBVzg/KTm4B6WNH4QbMdTnX2X8qKO91bcxfEjObT4zf+
X-Gm-Gg: AZFdTZcDhKZNc1ZFCD4Mlqh3u2JVDHYvS1p5usr8SYmzPmYxc5atvJpfPAGIAK/+BXF
	w1uXSmvL4kzIZjjWHHtLOjUAP6Wn1JEsk01mfk83vr5jJOCOihRozFN/vt8fjG570rqqMkI2s/Y
	V5rMtqwLy9VoRSszPhAwIEJprAiFiChhG8HjQ2vOoWcjd5vJVLDzHheucL0maPsF4YsqiJO+0tO
	kJo6YJmE8P9eBu4pvHWNhf66IBENolR6SF+IHFui+2fjD73TopDVi1GOfTeJ7YJiCqBNihxegCe
	0QMqTu0SP0gxrQigFAvKLWv6GUpYCDhlMJEltoPffC8xOjSJgTIPkrvFBZPXCQprDuvXoG1NokR
	qvp2bAqOtaubn9Q+RVamca4mhggnXI3ltLYSEQ8JmBCLLTTMM4XOukQkPC7xam1wv0huK4Q+mEa
	nKoNSRHdEQFUUIZoHpIeYNGBl15W+sTR2Xnp2AURF/3b4qXlyikHN3Ek1sARoM9anhBshXxqwHJ
	kbL1NcZ+jt8LWOpQRp5h2ggme5HLPMBicuykLdEkg7MblVnwbK5f/H36GsVU969mEOSXJu5Gtp7
	9s+/h8Kwh93aIircbPnu8iZNum/5ktjAqoVHg3isRWbSA1E8IZd6G/Q+1Akqkx7Rt+JjurxBFCU
	t0SNlHpVGErr5qGXiAnuhqty2PWHJ+Vu/qTptYyttXoaZRA==
X-Received: by 2002:a05:600c:470d:b0:4bc:2b82:cf2c with SMTP id 5b1f17b1804b1-4bc368c8ddcmr55293805e9.28.1797156289052;
        Sun, 13 Dec 2026 02:04:49 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:48 -0800 (PST)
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
Subject: [RFC PATCH 22/22] arm64: dts: amlogic: t7: khadas-vim4: enable the GPU
Date: Sun, 13 Dec 2026 10:04:21 +0000
Message-ID: <20261213100421.907799-23-tanure@linux.com>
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

Enable the Mali GPU and give it its supply.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 7409f3b51d89..f69a3158c4d6 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -299,6 +299,11 @@ map {
 	};
 };
 
+&mali {
+	mali-supply = <&vdd_gpu>;
+	status = "okay";
+};
+
 &gpu_thermal {
 	trips {
 		gpu_active: gpu-active {
-- 
2.56.1

