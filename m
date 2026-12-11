Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997537;
	b=qICb3IacMTtjKjFXtrDfkTsGtP91ijKc8tfGLYK97dLm0yUL3rYX0juYlc7CDEsL7wUP
	 PwK1xPF/44BHPsHBRdL0UY8tX9owVjEvF+tnSOrtSFjS+JsFtJRbJpa9IvBOsu1i3m33U
	 Na3+8hdfPA5LBuD2LwP1MY3KEvVKd9ZjKUuTmgmhDhx+DPPYiFV5NiHi5+2JoQ54XU28C
	 W+6oq5JpRVVY81LCxLjShrweSw689r8ZGiQZVOOasyzmYjP4NUewwd/7SH1ex2JMP/e2+
	 Ei787VsRwFBQLGy/RQhvpzzmP9AAcmbfeps/X1IOLX0Y0tLlH3NF3liDpBoA4q6UJzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EMqN+IFNYURMesNr+LjjzQIs+Cme0Z0anVgZfx0xMWc=;
	b=I6uLQX/ZLH3ACj+5XOL3AufBXcx0WOOOI7Yp9Tig7z6RZvYXtQU96SJumPey/urqcDBy
	 RoOkFce0UlZmqQo8HU9rlEsJj81Ha8mB4JJ5BfDbW60mPYJZJA+nE8tgCUsu3ScLcU5rZ
	 PI5mUoUOtY2f7/ZiOjdGQIr4JjiN9WA9WHbE2Hy0Ors+wMwqvnPHGKA7+NPc2jFjxv8Aa
	 AWo+t9I0ZtsyCZZUHINUYcaQEmQUz2ybCuZityZcSwtTVSS/SRa0oAuPjMRMa9Cfhn2Zh
	 Mf1I9qWP+T8hoD2mB01WHEJHH58DYdIpvSSOdcRPi8R8VUFeA1rz4wDL3lZ/LdT6NRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNlgnwPw;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E3B606A6A3
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E3B606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNlgnwPw
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c84abcb549so501222f8f.1
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 05:58:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997536; x=1797602336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EMqN+IFNYURMesNr+LjjzQIs+Cme0Z0anVgZfx0xMWc=;
        b=YNlgnwPw0ZFPdss98ez8jtXuDHSLcWLmXk1MYWg0BoH3iKwX+MQw1GTORMwstx/0Kb
         Z05xbLV3fnFNKPRsTOqnyqClqV5eHkUxRplgPBXnBN4IDTGLERI7zSjmI3uQDmDDY5i1
         LehbVOL8iKMedix4F0CMEBI7tgzJqW5lESrji/jKTb5ZTt2AirHw80s9IH5eEDiGqmxX
         NTuWcHQE2SdQjF3XTrVCmncNwFKNGYimcSr/irl3g1d3pR2HH24TBwP08yHd+jn7KvAs
         8ENifbj57lZVRw/cnSAyrhSJ6pZtAMRyp7wyw3qelFLxakvBhBGzDhrV+W3vfIGcxzec
         1Uzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997536; x=1797602336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EMqN+IFNYURMesNr+LjjzQIs+Cme0Z0anVgZfx0xMWc=;
        b=SK3fAXniOrh00G0QJkdcgnh1Ngw5/en/kun0nojKzdI2Kfb+upVCiURUiZHWEEGygo
         ZBdEwV70EmnWOMaKKEScG+LX6xlfD3wNA38ppgF/d2YBpnTB8Uvm05x8hh7JT2UGEkdS
         GSbkv7DliZG3uJw+VlwSg91+3+RQuf7ap8MDH3/uEaJqbu+TE+hL8dTPcs3gvKDIJKL3
         ULbD3B8dusFQrZEsdgHSN3AmCDg0jUfP/pFhvCOlDyzyrN97y0Wxjeqkxih1iKzZ67Yi
         AnKx5EpNDczGMMcmDFNnuhtQjA2vGP1aP7ZkH+HMUbodwHt5fcwRlpebha/dHR9RoKgC
         1KMg==
X-Forwarded-Encrypted: i=1; AL+hErH+rb+nYfbHX48OftUrDerHzoI1NZyyIIoOquDbI7bfoSpuNW08ut2pdaceMYNFj0KLHLljVIB8NQE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+W7aYj0rNTzvh48Xrh4CFeHEHY/Oz+2CumG1PTBCAn3pFBMClo
	IJwwwtzulZTQDxBxgdFSzQVBJnvDLRVjVXbMuBjP0sPedcsy5td9f7o3
X-Gm-Gg: AZFdTZeM7iqdH13pLvPbGzqJo9eXZ4ikJxJPh4afvynIQcc+FmUBQ+5q25ok+jM7DQs
	x/aJ8T34V55EhDmgz7Tu0O7t0maqzVoBbDOu665Wc7i8aodYo+7QSjj7uREj7BpseyD7+djaWZD
	STdD1kRjYdDVnUbhB2HCOytHpq4UDRGhgDRudDY3mWG+PjEvCgJCCZIx7G1YfFG1xCFQzNXB5y0
	qH/jWAVRetQmhXeGwX6/bFArQPrnSA6rHqeWOahotdTKtEnewv5RvaHcrCz7k1z+ZuhA4yEnuFT
	NYG5oYioz9vGfWnE0eyNIILxwZ3L7juB3LlcjZ+X4VP2sZ0ghnCq+5w12AUEucU6H3p08sI9E19
	wZb8ImlEOQl7ks1rdSwjVHPEXq6L/kc3aoTRqzK1T2Gk+AN8VoSfiZSWfSlhw1nH+TCGlbyeWlB
	uWVGz3tq4hQJo5MsUUiI1Tdhg5NqTiPD1B/33zGDkau0B5XqlaTqfTIfrqlXBnNlspBhFSWoQn4
	PgKH8hUjxKOh3efoTM+8oyIOd+2WpTGP5F4y++F/ih4mUnoSU7PneWzQZplX90wQH4NPPRMVHWw
	7SzHoSTus3i405IWKM0dcqUh/cSjaEcfsvUyPYevRr6n9yEpISU=
X-Received: by 2002:a05:600c:6215:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bc27b66898mr59300755e9.18.1796997535419;
        Fri, 11 Dec 2026 05:58:55 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:55 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 8/9] ARM: dts: sigmastar: v7: Add sizes and ranges to sram
Date: Fri, 11 Dec 2026 14:58:36 +0100
Message-ID: <20261211135837.1216279-9-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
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

From: Daniel Palmer <daniel@0x0f.com>

Add some missing properties to the SRAM node to make the dt
validation happy.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/sigmastar/mstar-v7.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi b/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
index db661e189eec4..e50e4000d1eec 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
@@ -187,6 +187,9 @@ pm_uart: serial@221000 {
 		imi: sram@a0000000 {
 			compatible = "mmio-sram";
 			reg = <0xa0000000 0x10000>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+			ranges = <0 0xa0000000 0x10000>;
 		};
 	};
 };
-- 
2.53.0

