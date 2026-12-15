Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375647;
	b=nrMTqOIV3NP5cqrXKTbr//F3mRwLjNiMybhzK2CuZtAGL2tCZfBbTvEUUEtzTMpXstO8
	 AmDDDXOvtNLgZqidaJEsKKuOTCOI0VlRpjgzXGaB+1LbcS7ZRLJEoqMAn4g+DktFDi59n
	 CPHFsLv7nXRxmS41ImeLfMEYPYu0EeqxhuMeyTWfe9pCcz+1IuQ3RMUv/D5eYwHxEq5V4
	 TU6O9xGG/xLrHe4e1inRqhKgA0sNFjKJayh5nY7SMcgzf61AvQYBZJwE4bF4U7ofxrtU2
	 dY2IFoyUAEJxZOWSgaFKgNrAifdvX1JMRZcz53IYrMPfnwYSpD0XgkeIQy6KuM13jOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375647;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4lOubShrO8WbFVpO27vIYKUop98mK90amIvf6w4iXhg=;
	b=0SOt4MgudTKp1j92hCSE84onDENXezrirGs5G4V4tWVR8ac5vWbzBdrLslt8Hj4OQ292
	 KX12V3mXwAT/os78cShGSEtWWefdtiuhBNc2XA33q2bMlWFlSQqkxZWdkem9CmB6XoSwA
	 Isn+Uelzvm/6sDP3rQdcrBk/1FJYsje51IN7gsP4swjStma+NBPnUNKtJ/RnmegTFy+zE
	 EhmTgxO0DbXlqHRTwmkBuYZR7eg4nJUV7L58xPJA+KYHnD6gaviS1OTt8Pu3e88uFJO/2
	 7eGiCZ5quMXi6MR2EMRMLF2b/xQvKQydzLAA5Hg3QQzKBbfYQs/u1jVc4zoEluzl4hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DB0606A33E
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 23:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DB0606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso10674555e9.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:00:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375645; x=1797980445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4lOubShrO8WbFVpO27vIYKUop98mK90amIvf6w4iXhg=;
        b=dEauZDVzw9nV5FXhI9MSa2ZqGuy1LVEl3D8PTa5/6Q/eBPxpLXuwkSa9nog/H+IKf2
         p3w1RZmhRJM+hKjCVgGaUPuS59a9UU1On4K3h39zPIhlnUpbDwD+Oi6oS/vr+jzEuFpA
         c95uwBazSwA9iMCi1FcNOrurClBQQjC0I/2kRat2AzclaXBzVl3k47D4ZSRCiM/2mFqm
         z+vRo1Mrk2nuTUPIuBjn5Y5kFi8AYZ/JPBPYcM9HsuHCfmMfCs3Y//6TteFAujOFDXpc
         CND1AYFPYwWotpRelVIfeTMo/1uHR3MvI0xFxKf4LdhuyswsgiNd/EYTMr1QPx86NQc8
         /hCg==
X-Forwarded-Encrypted: i=1; AL+hErHShLanvo93pKVndtbjDJi9mshcg9ZYvtDwMKMSIJbtBRILdaPBNRsr0xBMc8YBVhzce+PfyyHoBUg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDJVAUatRSk1AD4TgD6HvyXlNT9gmIGTbDu1CjNEL9FsKJmdhT
	5eBX3vrYI0aTwnTL1+SUG9ymU3NjAuz5iJCJ0N1rnSfYcqspw2aG9wH9
X-Gm-Gg: AZFdTZdOI4958YR2fmnw3Kt4iRhnmYouVs31pzOhlvbrvWsl3OfVjdkOo6DgKmVke/i
	qWn6jnya5cuSkj+adu81lDSZ/5jCPUYVpkTgdsUAWZHVmxRt/bVM3OTMoCj36Bzpb8ZEwF2MYH4
	4Q/J3UGYwWNA1j7Oq6lCKwavX3OG9+bTwqTYZeVb9eITP+5ZA4PWxzgSfNM3/ctjUjI+G+jvg8X
	emDfZCtjMtybJo2M99R/iVein6GYiUdhkjUAOA0mwtZNC460r7WdzXHnkTXJfo6FpDPJf8CoSvO
	aYCIoTJjcb7++B9lZg8i2UTduMS8Z6UuwieA6wTpkWdFMGPr5hBiZG28OHBawU0mcrnUM4xSTnq
	Sy00yWH/inSbv0ZKncqf2PPdSdE9xWChjNfLKwkmQuBt8o79sj4njknF5W35agT1emlktpbL4d3
	GqaEyJCUarvEYAVdyBl04xWlcEa4TtHqTCC2MK4xBLIFQKV2jud+G6fD8lU42dAHN2p4Vz89QkA
	OjL5+ePOr9bHiRjvxS9KhmkhNPzSk6g/VtRU2KC+AdwR+pJayyHRCD9XYdJk2C8tWf4wTFaxNvB
	4T3eOoKrEarm3PisTYLcwS9kpIraw3SL3LfAgoeu9+djD+KgJ69IJ3C4LA3V+pGe+00nvw797jE
	GzlgcN6VdzW1zg15tmzAcuZG0
X-Received: by 2002:a05:600c:c0c6:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bd92d06f8fmr11036925e9.6.1797375645361;
        Tue, 15 Dec 2026 15:00:45 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:44 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 3/7] phy: amlogic: phy-meson-axg-pcie: add T7 support
Date: Tue, 15 Dec 2026 23:00:33 +0000
Message-ID: <20261215230037.460215-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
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

The driver always asks for an analog PHY, which T7 does not have, so it
cannot probe on T7. Treat the analog PHY as optional and match the T7
compatible.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/phy/amlogic/phy-meson-axg-pcie.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/amlogic/phy-meson-axg-pcie.c b/drivers/phy/amlogic/phy-meson-axg-pcie.c
index 63d2ffe2fee7..f880d7bd796f 100644
--- a/drivers/phy/amlogic/phy-meson-axg-pcie.c
+++ b/drivers/phy/amlogic/phy-meson-axg-pcie.c
@@ -148,7 +148,7 @@ static int phy_axg_pcie_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->reset))
 		return PTR_ERR(priv->reset);
 
-	priv->analog = devm_phy_get(dev, "analog");
+	priv->analog = devm_phy_optional_get(dev, "analog");
 	if (IS_ERR(priv->analog))
 		return PTR_ERR(priv->analog);
 
@@ -168,6 +168,9 @@ static const struct of_device_id phy_axg_pcie_of_match[] = {
 	{
 		.compatible = "amlogic,axg-pcie-phy",
 	},
+	{
+		.compatible = "amlogic,t7-pcie-phy",
+	},
 	{ },
 };
 MODULE_DEVICE_TABLE(of, phy_axg_pcie_of_match);
-- 
2.56.1

