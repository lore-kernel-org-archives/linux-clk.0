Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544649;
	b=Wtk223OLRAbsLLny/JgWcmj4l6FjPm7bLq9FT9Smwcsni6F6PH8EmesS/l0JOPwiB0mG
	 U2afAFdTHImJOakfhpVToHOJjs0JzCzymhI/pcIiv+oqV3KG1aFHoiz3YgJD3KdJYBa7U
	 3+1AF2768+rFGQzRmdiuV9v4mngXiwehiEMcybOVBtatYE8aQDF/VJiv9pwjVgoVXvncL
	 0WWMLwKVw5BU3yHrl5++yxYnWqrJeoS7DEKQoFIARPdotpVvjbfBujv6BtQFdV4mlSBOy
	 vY0Ay75cLOXmrtXgPEjYuGTamt313L8mH4wEHrCG0tsBuhVVLIotrWiAe1LPNZollMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=21OTBwmFGBDowCtzk3qFwOVLwnqg8x0kxsEEL2P0RrU=;
	b=4D0kyJc7BRsSMFown3wu/zuPwEBCvVtiR18vEIFuzaZUqV16vibtVirMC84SWaJn0/bn
	 kN2THjRIDvS9wKQkMZ9dFmcriIhw/QGv4EymMs+Rx2YbF/pfUOrLcNgczSgjsXCYuX71h
	 eQFxr6J3WhG6FDCIDfA3yuIloQIwgd9VA/wbwxa6C0z7TsW32hwAwK/5E14RnsbwpQMBI
	 BSZcoQW/lhsbbOTpL3RAe1RhrG7ESsqK5F1n3d2QE4hAt47aey3q7KP64jWHdFlq+NmLr
	 MSHUESsWdrp0tZmAjEPEyD69ddv5AIP7vWZg/0CNDyzVUuJOgV5TetoX8zjCbfH6gOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eXSEmFKZ;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2F9606A31F
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 11:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E2F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eXSEmFKZ
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so44867165e9.2
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 03:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544647; x=1799149447; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=21OTBwmFGBDowCtzk3qFwOVLwnqg8x0kxsEEL2P0RrU=;
        b=eXSEmFKZHtoTa6LsNofOno8V0NKGF1HjeI8hxw31HDYtpUjdreX4D9e55dPEo79001
         zciWlZtHBsypuGXrTyv3dFCE6c5YTyVq2kwHaqZAaZ7FxrHZNzm0xMlCgx8vrktiCmYV
         Wddzno0PviPigtfneZwt4mja+Hj0sW4BO0BhKESqAYv0Bhqj/lLaZVFwg+uCw/jRn2+j
         QMGDQ0t5jXY4v2Xfzf0ON8UoD8nxvaFeky/ZtDqE87Bz9lV5YahjIcHc58JI9T/UmxVQ
         5okPC5hjDrpDep1ck+WOCZmUWh3AgCWfgvFyc239q5006uwlB+Vn1Xq2ldaEU1vg7xsK
         SZsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544647; x=1799149447;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=21OTBwmFGBDowCtzk3qFwOVLwnqg8x0kxsEEL2P0RrU=;
        b=vssufonPMadX/i6dmDPhullMD1gfGOsLaSI7YMYHNADKg/JalwTYYhiWcgwmreDV8Z
         2fqtA/aLxObzWsQ3B4AK5vZpRLVLZhsVu+Zinz75RkVbKN4x9f+dkoVbfHCAWe3BVfy8
         ogUYiFFyBZqPkuOWZTGX93bYsPoMaqcs9MDUW2M1vAv6nhXQ3JfWbnBMUbE+PKDgfoLm
         tJx+aUCIkSkAKW7//WbFERNpelgkTZ2bOQv7QzpVBoNRRvmzB13qLNQ9jI4hM6V1vZlw
         oQBRnAdVJnN5cQRtzQdlyAccerAJKn52fxsdkecIFKbkGZTOEb3/8NpxtEJmSBOOmthU
         1D3Q==
X-Forwarded-Encrypted: i=1; AL+hErEbSKJqkpNDGguhRlOGopBCSfpQMhZuKGzArm95PEbfy1hRnfQ3lzwBZrfzNy8YyBL8j/zdBfION10=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcKHAhfI3Rg12k7ezYaUlmUIrh2bHBm0+KiYS55lPdFuFKaYqO
	ggwdZL5vn4u5TjUMBWGJ5rLQIgOM6H0ac4Mqp08KdNFBZlRhAQUYgKr27g5YSSiQQ7Q=
X-Gm-Gg: AZFdTZctTvwMUuw8wb60yIoKVOuD2SFqMoEeCGe9NM83zZ620zJRLhn8ZMREscndy0W
	sb1MY+BrdI+RlTppK55T+VToEufAYNsjWT7TDmz6kkg1tNtXPn0nEqZLOa5/3mgwyoR2Z/4rw+x
	7Xf9pRRzYVa6Wx4cqaL1E3Jqrsqi2MfRQxucs+kxQwOEtpfP2c9jsuXqBTA7Q9ooanckcoNSOdQ
	ewjg9hI5a8gMnsfb5xXuS4hsfskgW9kSbj83FyQ6LAJo4SLSkpHnIRMalbh4v0BxpFNf9Ipdbrt
	Mo+C4+VSxa2pznycY4OyVmd6bWNLTt71fxTDT4lGeSv6zwGbkhevLWJF5jtDtf4LLERqjXkRme1
	OJ7NnVwrsZEl46X6tPIdreVFB/wRxHvWFPwJur+A9cWZE1KR8B4CWSjhxhlYlvTC+Krdqt3hQ00
	awwf5OH+HKDMBPPEy5vZZ9dxF2q7M0Us4d9ILt/wFmK+4kQdKnieeShW9xmANnVH/s7wjzZHjoW
	3Fqm9PDYyKY+xseiGiLLX2oGSpkB+2/F0YN3h6J6i4RMSoNyqw5gHMuQwcgd/WV4PLMy3gnD5sO
	DD69hsSIU8wBEm2dWKGm1Z7QWs6YxkEmJFxRp8oB6WAZiAMlwWLu1kTdiScNX1kD0bre7f3MnhL
	A4RAzxEvOflP7wHZlTjtIy6qVbDLenSw4+GCsFcc4X1Ek0EDYAiKMQ3EEO0AYE+xKwNwO4X7S9C
	jj4/4=
X-Received: by 2002:a05:600d:2:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bdcf8b1a52mr267959885e9.22.1798544646899;
        Tue, 29 Dec 2026 03:44:06 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm775495545e9.9.2026.12.29.03.44.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:44:06 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Subject: [PATCH 0/2] Add Amlogic S7 audio clock controller
Date: Tue, 29 Dec 2026 12:44:03 +0100
Message-Id: <20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQqDMBBG4avIrB0wEWLxKsWFJn/r1KIloyKId
 zfV5bd4bydFFCjV2U4Rq6hMY4LJM/J9O77BEpLJFtYZaxxrxe0SZGL/Hdh1D4cAW/gSlJJfxEu
 2a/dsbuvSfeDn/4OO4wTvrD6+cAAAAA==
X-Change-ID: 20261216-s7-audio-clk-6b86ede20c3e
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Chuan Liu <chuan.liu@amlogic.com>, Jian Hu <jian.hu@amlogic.com>, 
 Jiebing Chen <jiebing.chen@amlogic.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

This series adds the audio clock controller of the Amlogic S7 SoC
family (S905Y5, S805X3).

It derives from the S4 one, without the clocks of the blocks S7 lacks
(PDM, eARC RX and a few others) and without the audio top clock
selection: its gates run from the bus clock, as on AXG and G12A.

---
Carlo Caione (2):
      dt-bindings: clock: meson: Add S7 audio clock controller
      clk: amlogic: axg-audio: Add S7 support

 .../bindings/clock/amlogic,axg-audio-clkc.yaml     |   3 +
 drivers/clk/meson/axg-audio.c                      | 134 +++++++++++++++++++++
 2 files changed, 137 insertions(+)
---
base-commit: a4b9f7723cd96be08908ebf3928efe5c3a835884
change-id: 20261216-s7-audio-clk-6b86ede20c3e

Best regards,
--  
Carlo Caione <ccaione@baylibre.com>

