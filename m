Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156274;
	b=e/p1B0x3vJp+zSfDi/y5lDu/Ej2cac4UDQoGtXQaP1nolXXY4F/ImSJB2cpZwgZmo8xS
	 Q+M7jotBF1ISZO+ZMPOJ028bV2e5QNZ97/8eSh7P4IsdNocqkstsE/uV8kwaNK5K63VYP
	 TDHRDzG7NNiVST7DsW/89wMhYhgNSxalgg7L8AGn9xjvM0ph8XW/ydtNR64y/q2qAYzxG
	 VlOblMAwcVCSYkzkqmFd4abve4o6UsXUmNZja4NXCsh6YVvZqcl6IxbuOmid+lccL49pQ
	 f3scx6hAnCt1xHeGM8CRwIW5JKGmGLLJEYPCIzmTxYq2G3fkL5wfHK51ep1g6auoorA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156274;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rwKaC4A05Om1BI7AiAqT/2GEeC3o0ats6ZF/uIQ7ytw=;
	b=WX27SObhaWEBveihWbcW/A8ZTJX3zLNww8vJj1oMhKgDezrsEbq9Anf3eQrJ0PvbT94D
	 6YJFiIGm5sv6t6AU5s7BTbX4y6z1rPqPC/Eo4qKmjYUMQnYFNIjDgi2oZA93Vy2UQWxZH
	 VEu6GDN6xVRrwf3kEK3v25i+a8MSj5w0ViwJIDc9Sj9pQyJiHnBuJha1dIAamqAxQwsyf
	 MS3B2R59z/HU4kAgwTUjIM2HFsDd11MDl1tyQkcBCnqSEcmCwFqmgOnKxvNL6Mj+IzP6R
	 0prVBe1EObJbTCeGdax9ABHFbKgqEo5d4TFDDDVfW3BP2C3iYpIBKMaxpaR9/BrLvzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0400606A334
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 10:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0400606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc368896a1so7772105e9.0
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 02:04:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156273; x=1797761073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rwKaC4A05Om1BI7AiAqT/2GEeC3o0ats6ZF/uIQ7ytw=;
        b=0OqUwbxrL1TRk1wM0sBc5StHfvHjIfYnsKUEekAkoxbQaqMnaG3O/PWIYtaaOq8O2r
         saWN3eYZ+O50lWhLupNuZsiu1r5ROjfAc4hQbYdvK4buwfgGlAKvn0XGOnJ0yjQTLybM
         3TXf4fWSmx6K2XiK5zuywp0wT3nz9D74L3t96tgO76HklniEzhePs1QdWog2hzTv16aP
         RmmbXCYrfR9fVH8RztQPHzVieUYteb5V8ZPZIPiSNOqJStlVuZcbsm/oh5YobRbjhVLU
         ch7vuMXdXfwTUXOocoK6NEq5PISu3P8kSjd6hD4HADQ589IdemcJfaC4meNK54Deg4eS
         qztg==
X-Forwarded-Encrypted: i=1; AL+hErG5zgkH1V+4IHqkM2Aadi45TfT1rJTMIl0/Hw3FQxm3QNMjthYurRD2pdSh/rToWm1lOJzQMYxyEds=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ugywg0uqkHSpdNUf3/0CLLB4Qv2XGfaYVkLMrWAqS5QP2QvY9
	ClxxlUxIR6N5rRB0htsss5mUkl02Q2om+gEvjlCbjxNwMumozlGdjJrc
X-Gm-Gg: AZFdTZfCQIBqpwHtq7Sk/D4mbwrA1K7NHFuUrqznt5597cusHXHA706k4Rljj9IaoKk
	aH7/3CjaQole9rZXvGQe3VpnDN+7IRcKtuZFHa8dHsrzZawERtJrpW/gbhAD/tv3wHF/4jeT6ws
	iX4uEb4OV1m653m+z5m2BgQpytcRhMa0XjibO7DBUy94a5bmwJ/l9XS4DpvyWZXb72fmDrN714/
	rKhJ2UgOP0kxbCy3p2f7rjtOtP2/SziOm17TG3w33jZH5CsjKN9cPbmjQGkzoMA7XmG1Zjp0Vmt
	uqp2E7ym9BCsAkpzYu+GuWE5hMtOuf+HrZk0l6zfETToKomAhElNlSGdwVLfO5RfKDKZ50du+Xg
	GF4Wb6XoQA4gvPBKXR+uHq0P1VnTOrPutbR/lS1Ww5/LkAJETnRYS5aakjcx0qkgzEgN/sYIHt4
	yse8p/V6Cxld5wBR9qZK1hNAtePQX5fE+G4yP6cNl/n1jV5AtUY7mT6EFQEaHUu1V4hpY6xOUNN
	opyp0DVjaEeiuLKhYAzg/jP1UYv0OQc/+REiCdi6j7iCS8tyYtsWKF6sBWd3QlXFxqBfVjTcg7F
	yOT3rDUfSJkreJeEUYhkvhs/HyDv8xEKWeqXTXYMf+Me0wPyM+GNu8T8YA83++vlEXl9hk20U8D
	3J3cXYe79fpss+eSAk0FAgTb9TDRPnLCnKpFULPnAc1JHAA==
X-Received: by 2002:a05:600c:4e91:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bc34d25218mr63311145e9.16.1797156272991;
        Sun, 13 Dec 2026 02:04:32 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:32 -0800 (PST)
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
Subject: [RFC PATCH 07/22] dt-bindings: clock: amlogic,t7-pll-clkc: add the second HDMI PLL output divider
Date: Sun, 13 Dec 2026 10:04:06 +0000
Message-ID: <20261213100421.907799-8-tanure@linux.com>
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

The T7 HDMI PLL has three output dividers in series, but the clock IDs
only cover two of them. The clock driver needs an ID for each clock it
registers, so it cannot describe the second divider.

Add an ID for it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 include/dt-bindings/clock/amlogic,t7-pll-clkc.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/dt-bindings/clock/amlogic,t7-pll-clkc.h b/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
index e2481f2f1163..25107d720d6e 100644
--- a/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
+++ b/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
@@ -39,6 +39,7 @@
 #define CLKID_HDMI_PLL_DCO	0
 #define CLKID_HDMI_PLL_OD	1
 #define CLKID_HDMI_PLL		2
+#define CLKID_HDMI_PLL_OD2	3
 
 /* MCLK */
 #define CLKID_MCLK_PLL_DCO	0
-- 
2.56.1

