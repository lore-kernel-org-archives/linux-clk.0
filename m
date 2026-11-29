Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916951;
	b=UwXMzDIiN0beyNXolo19ur1bBDI/ZtwhLwEtCn1a7j6BMO5kX8OwoCciH38XBttmM+cq
	 T+buzhchy+MmeFhqLkbZTNBe/yupeiSphwoBxlHnw6Q9PpddHI8s9DDOQT3hx6N013hvk
	 sFkLaXY7w3112q3ZYaTzMyuVBoQkYZd/DNTkFasCrkxWCoesPJCIul+ofALmhjJ1o7QvP
	 b46kcjJK9mMsgdNrF7tleK0yeu4oe2LE0eI7KMM67AASdnQyOq2jqFdgemgLg90XXbZpt
	 47eHO+6JTcbayjNDgcKH+YY9AU73JyaKdR07vx2Ks+qbsTRBV+5w+VvySEPUqZk1/xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=efcsUJs10pKd7xBb4Vhm70nkt2vvo1YdPKexwxObP34=;
	b=Ypqlxhto+gylfLEE8HmKKe8oEEUDPXkbyJEn9wPqF9HEb6oWaB6CrHvaucDdE90A4L9X
	 qaqURv4u0Z6qIX2zuYWQWiZ1egKwsICtzUHsWcoPDCClYGpidssH9P/HOo1udH2sFhg8p
	 hhL2Ps4MRKaB+nfLYEsN8qoTBVG2Tuw6CCFK6gBx+L1o5faHH9QtNQ4R2F61Md3TgKTis
	 JNnttMYlZjPSAkRCl2B76RVNJK7TzzZX52sBvnQ3RknwlHFc6eoAECV8tOSD+lQ+ZCksb
	 wYtyq1x9/Wr8GgSmorKarALtdtAy19D6EpIWx/MvJXPk7Ael7luG4YOoX0cf4EpBhIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wOftVeYy;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C012606A6AE
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C012606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wOftVeYy
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386bd881d39so854183eec.1
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916950; x=1796521750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=efcsUJs10pKd7xBb4Vhm70nkt2vvo1YdPKexwxObP34=;
        b=wOftVeYyNIb2wvkfELDsSo7J18SzhHIZq4vDJiU/PsSCP4WcbNlgG4iATIv2xjxWVj
         t+HStZHy3wnwYvaTz2yTZWR6oikmuzXjZDa04ImAYvUK9W0+dHiX6SWBfp6qW23zM/nf
         ADV2BfRL4k1UL6CBlHS9DSFQkUrOtcKni/8tq2E1SkI4hiv8k34Xz35LZFsakzUQUJC/
         tyhDcdnSVKSXMckfp9e7YDD/zxOAGIXdzoDOoUqTvjMXjDi+mfFOLAS77wiN6wYm5nhx
         nPwhu7tUVjppum543mxOYq3CK/hVlhrMPiOxL/813itcputUFIfLSlcPDvT5s1AKD/6U
         tzuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916950; x=1796521750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=efcsUJs10pKd7xBb4Vhm70nkt2vvo1YdPKexwxObP34=;
        b=RTf78Ga/k+htlaXLDouf/gAhMpFwQ9Y8B9yUngafvwEF/vZjdRxUqbo1hyQf/rd/dj
         2vb6zzmSNOfv030CtEe/PEcDJjiV+fOk9DS27D6f6OyT6TE2VcEgrqfADsxU2yhLpffH
         77IofXhZAiPmDdlk6PBICGEfUacdaLAHBZ9kZE495l4AOFGabecPKA272UjFjO9mTlut
         2G79kzJAIeFh1tV/HtDEtJwUYeoAOJBeT+GMMY7pijfODGV8Hf9kPJbV6D88XH2BXzk7
         uVRIkUy254GguMt9YuGeKjaScwTW/9NX3lrS0xGEZzM6F2a1yx86U2bsc1qt94j+UElo
         zKXg==
X-Forwarded-Encrypted: i=1; AL+hErHJxVYOMYHO+Ox0VGODgzxuvubRYQPXmyxlILN4EhZr9H0jvY5f9ll2Uoa4h2e5XvL1rjIUOS05B4A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LpXIaAfdhzoc+wpG4XXTQfCfs0tv/uFaxn2e4tFAgJFxyRy3r
	waXUVdzXeDOVZn29KSFo0FEWJVnV85j9sS69bJ7r4lNR4P/ag/c1Wm1o
X-Gm-Gg: AZFdTZdytilTz9I4Y53FVGqMUavcNiI4IedPiBi+wmCie0Vrm0icdIlya08WiiFu8r6
	TPVH78JypsMOQGXtqX5LwrkHZ8vjTOnWuK1ZcDKYRZxmmZMgSd1B1wfwe+a6lQDyACdHItunGm1
	DbV8WtS7cIqWf5jF5Uq9RdERndLG6xCUb88FstKEp3GpsmI4poFCIEzy9cNLSgWqwtNlTjB2S4m
	IED7rBm5PVbMgwoguCu+DuRBZ+qeinTpla/+w+F+E2aZbwDtEKYrFz+2O8NcpCDfyyUe1xKU67F
	HHH2oWEyhZE9rMl9t4AldOMHPxYzIiyAoP04c36ubSUEpsteQdCflyOV2QW7+0gWr3OUu0sYr2o
	Ryzl2FAfpXScpbPoLmOEfNmrVYlWhZKqt6SZmSb2X545O1Pay2LKnuWNNMkPyCPEonA8Ejyfr4b
	TcnGCMrCwPR/VHWKLUwITR+eVm9SEsaULhW1lDG06thpFqv4bZ48N8+6twHjk3vBAA7HpxSW7Oe
	YG8zQ4V7HrdZgOMldt5R+EFfh0X0p8xupJFkIV3t4A+mtqmzGaYE47a+3VROveZL5UIxUihSAgK
	WZE+ZCAEjW1fresNc3uwY2W7T22J/B8xRDYMD1yLfg==
X-Received: by 2002:a05:7301:418a:b0:381:3b6:6c3d with SMTP id 5a478bee46e88-38571417ca8mr44317113eec.35.1795916950430;
        Sat, 28 Nov 2026 17:49:10 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:49:10 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 33/33] dt-bindings: clock: mt8516: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:45 +0900
Message-ID: <20261129014745.3375923-34-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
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

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_IFR_NR_CLK
- CLK_AUD_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8516-clk.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/include/dt-bindings/clock/mt8516-clk.h b/include/dt-bindings/clock/mt8516-clk.h
index 816447b98edd..4f8a35cf987e 100644
--- a/include/dt-bindings/clock/mt8516-clk.h
+++ b/include/dt-bindings/clock/mt8516-clk.h
@@ -25,7 +25,6 @@
 #define CLK_IFR_I2C0_SEL		2
 #define CLK_IFR_I2C1_SEL		3
 #define CLK_IFR_I2C2_SEL		4
-#define CLK_IFR_NR_CLK			5
 
 /* TOPCKGEN */
 
@@ -223,6 +222,5 @@
 #define CLK_AUD_DAC			10
 #define CLK_AUD_DAC_PREDIS		11
 #define CLK_AUD_TML			12
-#define CLK_AUD_NR_CLK			13
 
 #endif /* _DT_BINDINGS_CLK_MT8516_H */
-- 
2.56.0

