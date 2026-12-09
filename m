Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835237;
	b=dNlDdxsLXN6+59yOMtFMhvLp12fdknPdx51Tyw4XUIiLRmEg1PJofZodphhSQoSqNU0N
	 /3JL0xYP+Uwr681mkvzF+HBxNLmZEIdXDHO1RaFDkRCENHFQfpIz/TJ89hesiJm+KcX+2
	 AAydVH5sLsWGk1NzsIzdVP5Jkobn3hgsmr7+bYcpWNnBGCi1/tfcBR/jewAhFPQXf9w8e
	 RnNXnlYqBtG1qg9py4uMz9qxqcV4TvT4vX5JDEcW0ZLpuDFAO4k72TEXEUsUVoldDvEmA
	 WcKv8bwP0432UhlqxW/B0Dwf9Gv9SrvYm1Made4ph2RdNQNcOwUOVRyFxRv0MGjRg4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=xHAQz36F9PldNmK7QGtV4Z28ob6RK2g2NFRnY3lyH0Y=;
	b=ad2hCjZWkz/tM3BeVDSOvlI8sU3pAV26KIRwljN3Ks1groHmy/Ghz+A64IZeGTuXEH5Q
	 b0mpCJaK49qp790n+/9GSP8ntf4WjxcuGh0QdruviVc9whFJNwIl2SLexPsogOAo77sEW
	 vj6fLwNWX7akvBdXotfbGski80ujOzxbo7SlUpF98siA7dwsUFN7x1lip62Tt9Y76E+4d
	 JEWdLLTIFaW80bL21MOepRMSqqF+Jljd0NaTxtov0JjOtPsBk6IO4TZCQ2UD4L2OQNqJ0
	 uT8xFZg1C38RuX5027xmsVO1kIby8ujuXNhRgcrr7BZHbMmP0IJO8g044KGeM5rQfOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bcZ4XQYT;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E01606A32F
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 16:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3E01606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bcZ4XQYT
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso10278395e9.3
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 08:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796835235; x=1797440035; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xHAQz36F9PldNmK7QGtV4Z28ob6RK2g2NFRnY3lyH0Y=;
        b=bcZ4XQYTam43h1OwPuKsFzjJZNF50bOBmG/2KpgQOg3ayarcBVPBBwCPyAV89g+kUY
         1bKlot71VSU4hxYgFMrHW5D0mFjoVIeLp/1QmKjsZ8XJGra8Ck2822aLndNcXECkfU6p
         P8MTnftd5jl27yJUmMmou8eJXIPg6ZUQ90l7ZmPGr1iTShHWEcvtQPrWbMyKlQqQJxit
         ZOGM3Cz3ebtMBNn04y2WQ3gUChjQ+t/dedSDMX7ihsr/zHwdd3V3XapAgcdgYGTZGPLX
         2vhbjiJbGs3ey9Qmb2x8A98XCp/uLsE4k3aXhjkspD+bJd977HwKe8sLG5N1qvhs0KSf
         7IGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835235; x=1797440035;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xHAQz36F9PldNmK7QGtV4Z28ob6RK2g2NFRnY3lyH0Y=;
        b=gknysI5tTYdpIDZCRO9G0GNdegt5LU7xiiMGA3nhjItTI0vpulqQmYehS7zRFXvUQE
         pPmPorDdjB084EwWLvMRc799PNKYk9AE1fqOZZcRR9qSHxujicb6YoCv3J8ulxexuWaW
         /UlTNZ9lHSPdpuL+c0mPK2Tt5x3mhb1rMGvbkQRaicyjAdDEaW5EDCIabsN0BXMkQXwm
         K80pxADjS+sNUZlJdTPJxCzoPLWg6nx8KX//5VkKiD9YJv9i1bvQqIKE5Apv5Lx1TTnl
         wrmJPKpNYTNM396m4cmo/RTLbEy+edECyKxYcTm43xNMHffgcFxUT2I0rpdb0d/W8RDf
         R7sQ==
X-Gm-Message-State: APuU4Z8G/8vROpbjBEcSZ+tpSPOEmPEncarPZtCXhD0OAI74FcYiFNRM
	laA6mlcG9+D/U0/z6X628d1Xk17kyYDIsWruCnHnuhK/fizk3gTWoohKhLMHYhTYTOA=
X-Gm-Gg: AZFdTZeOgKvqW8dcqtynylCfAkKiAyoHzbeEN80pxUcY+aJuNuOyUQ80kmAP259x16p
	X6xzg7sPpecLYWupGDnLDTwr+qW3UFqhYoQhjT7n+7YQkCjsrWdoq/HY0ooyDepxAaUsDOigoN+
	GSCRrIvhjmyv6barqJn1/VyPrmUiusA5/d698bBoyNdF7xiiZyKLk0p/mvKmtro7LCIdmrnZFTe
	pNRS7TfG4NSnrv0u7MsOBRyt29TLQaQQ4SNd5d0x+ZDP/huS8OUt7t/o6vtN7yrSAP85fF1xoWn
	r0IISSL2P3nGUXQl+Kxj8zaM0lfb+IYhvTGp44tSdcaVZ/1t27X6V3TIDMUp2A+qEOosutbErfb
	wox3m9llqqy2eyZr3Vn8nrn48KsInlo5EJAKzYWFzT3IZ5MCkAXQBS1E45lwO26BvCEjL0H5YxS
	NjF86eLurHG168ROaEyTeMsntBOJUhUCEwomphaAl0rx6zCqX/VYKneTmzkxncqOj6HWcqiBI0G
	+Rr51NwQ5c42oNEFyiFg++YrNg1ke4TekYJ1hw93dfw8kBZ73e3UmctCUiC+IYyMgf6i5WAKZTr
	VqdrcPOuzQXgGUrsf/KfBVcM29tzwLHGQl3wRKNnd4stUaEuZqreisyqdyPOBmf4c4iD2Q==
X-Received: by 2002:a05:600c:4eca:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bc0ed4beffmr67957715e9.34.1796835235177;
        Wed, 09 Dec 2026 08:53:55 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02867144csm7539043f8f.22.2026.12.09.08.53.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:53:54 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Brian Masney <bmasney@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Changhuang Liang <changhuang.liang@starfivetech.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261128083554.2993-1-changhuang.liang@starfivetech.com>
References: <20261128083554.2993-1-changhuang.liang@starfivetech.com>
Subject: Re: [PATCH v1 0/2] Add System-1 CRG for JHB100 SoC
Message-Id: <179683522756.3916230.18314415840802127385.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:53:47 +0100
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=326; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=VNypHeAP0UY9TatG0Y8kmWMaf4jpdlSDV8EioDEkrWs=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmS7QsD9j/cwKDc6jXRaqH9LfF181M+S7czZ06YJ2BRw
 vgyuH9/RykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACby4zbDH/4a9Sy7I/8L/B8b
 Pq6ZvWdJw3+DMwbZBjZBb72/hXped2Zk+FERovDZmuvdNCmJak3DQ5tvXvHeNGGVYei++Be6N/+
 pMwEA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

Applied to clk/linux.git (clk-starfive), thanks!

[1/2] clk: starfive: Add JHB100 System-1 clock generator driver
      https://git.kernel.org/clk/linux/c/f9e3c645d92a
[2/2] reset: starfive: jhb100: Add System-1 reset controller support
      https://git.kernel.org/clk/linux/c/81385ceba340

Best regards,
--
Jerome

