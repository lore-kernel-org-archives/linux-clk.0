Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916885;
	b=XxsYZ2UlwrLqjPFq3Cp/w5ilasFDrgWNIEZ7p8ITScQvZq+whZ5y1737/irhHleesAWd
	 1I4gojEBn8BEqNXGR3Trvbu+cI8VuwITyO0XnXAgXutZ3a1Liqtx7fVcyzQ3d6RVArP8J
	 81zqx1vEo7AE/Ri4C49158IvG5mhWoqJdq0xQsgO8xIvzWuDbXoIAlHzV/TTBF9KBnnJh
	 rQN+37MzfnrvdggRcaYVYTP6dHUYna14nEP+34VNZk53/Eb9u01UVig5YUYEApMgZ+/dS
	 VF99Y5BML5AFxEsPlsaV/07r5BREa6wYBIMfXKjzR+5BmC/NphFIga33gHUQLokML9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+9fWBD6js12X5Dj7NrUAkvd/lsc4Cts33izoloHwGO0=;
	b=kF2xhSKrk6lwSKICm5i+uNyK1cvKDrO9o/wQlrnN5QUp9Ta187HmuN6Bu7SQQXPWp6s+
	 usY+Ii22+gJwLGnfn/lU4BxIlVOCdumpZTz+A/dFHTtH96mgJgVOUZimwqjdkyvhhmgza
	 aNfeAChNSTNWh31f0wJLEKRPwdIdqYQeO8yPkUnX1hMZ2fHfPWP15bpVqhKw74bMZQjz7
	 E4lYvVLLmcFvu7eE8B8MDygiVd+iQvGTwTmXm8hhj5arBJj3YjEo7jg1H/VCmrxqE68Aj
	 7PRSJrdi3HGvg1b75QaBHweTU3GN5qYkHyTwlHEHwJXVjGB21xSN+FsKNc3GwTqJYLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWRGIPkI;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F206C606A335
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F206C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWRGIPkI
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38431138772so12311340eec.1
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:48:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916884; x=1796521684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+9fWBD6js12X5Dj7NrUAkvd/lsc4Cts33izoloHwGO0=;
        b=UWRGIPkIuozW/LU2urNatEXcg58DKty1UUNRIz3m/4gq7Lc7d6oyNUstLZpYwBj9N6
         r5nYQ4Mzdu3/UKlhOHze3N3i7hyOl38Lb5IG26lFD9XlBXbDTvuWajvt6fEUTIWAHhlP
         wPPN4vhazWSRvED1R/R6iYhmjhtpiQvt/hALNGasKG2mQ/eA2+c68azBBahZn/WbvtMg
         RmkT4hSg4QBK2eikTzjSZHuGt7xHrfeBIFNe1evBT+TjJq3uFU5LcuHV/Lybm4nFEuOs
         xUptwLYzM8IZG0XTdTg5PewRRCwXJLirYbyNYcP3VwXGVOJQ4viYsorTkJQJibZX2cze
         lvTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916884; x=1796521684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+9fWBD6js12X5Dj7NrUAkvd/lsc4Cts33izoloHwGO0=;
        b=xdX+wCLBMNHmlmWkAV9ROdaFhMoY0iyZkexVNccVHeM0i4B51MDfi4YjWCfRGrPR01
         GzmbeA+bLzgEjDB2tFjauChDuAFq07Iy+ukrElJVr/3Nr6bKxTG1lRTMBqhh4ORa5vNz
         A4nWd5yBJN+KTta2LmVvQ1t5R1DzD90fAZ2u2CDIzNKmJm0KpZhOEDHnHnB/WzEo4gwM
         UQPbxKXHHWtfVFmq6C7HZbpe1USUQ+50zSMxGyxg2mLS72CLj9c9yhCe3+0DQEDIh6FK
         m9vwSy25tVeg6kMz/VfoagtImdqqej242fL3mWkX0RI+mF0xz+js8qZ70PFEYZ9HbSB3
         IK9w==
X-Forwarded-Encrypted: i=1; AL+hErEslkX6IA64S0HN4AzNbTQRJmuppgNZugfDY8+KAiF17zhqrpkoTL87uP7e/60uFaFN7/FGEhq4bSA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3J2xF9cl+42s3dn5EcKH5EhTPDnqws+YCWFcUEl/W2iqHEfn+
	mf3ohsGqO2HTVcwfjlVz6RRLiMvOxQmw2P925em+rGqATM9qRJtKaBSK
X-Gm-Gg: AZFdTZdG33WOBUTWHIaP+6Gw4OAibmsLwjJNjJ/+AgQe51TyMHTvCwln57qr9zT2NQs
	b+nmL4hSdBfsaN+QQ9GShhSBvYOA9nZZFefyQjaSWKDN1D9ruuEF5ZMSXRh5sFxdIu5CcEWG2RE
	MkMURCb9dVxGwLf5+emB8C6bdUKtPtjid1N7aS2kiHkXa+oj20ynKT+Fgm9r2jdQhKrq3aDTBGr
	lLIXh9NujyBnwAnxjSeP74Q6CyPqokbM/ym2sdetyxK9OHe8Klrop7gWwocaX3OqFbvzz8e0xLP
	kMgq21nvcGBEm6IEyJ46OLG+0GTyioPh3/PjQT9P7yEak+AUANzMOlfyox3A6Pw0xELV+VOC4rw
	0GkUOll/tXDI/5CeP/acpcTp0sJ34jWz+DmPEeux/gN7teHWZDNgQGfSE0tC6fqrHS8vRkH2apL
	0cqqy86w2i0RT3Ppn+8rz+zqbXwbZJl9apopQ0DYQ7KXVAUYkGQdTN48fOzu00lzQaIMTEJA/10
	orzClqCfqsxsZpn+f1TKD95J/vobbeN9T/hVxff/x5whZPElO1ynqWAX709F9bf08EsAOL+hdK5
	cjG4507JMnoDAAwAlwFGSLTkd3HSe12AKn57Kdif7Q==
X-Received: by 2002:a05:693c:69d4:b0:36c:a154:db1d with SMTP id 5a478bee46e88-3856c6b41eemr28013008eec.4.1795916884067;
        Sat, 28 Nov 2026 17:48:04 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:03 -0800 (PST)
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
Subject: [PATCH linux-next 09/33] clk: mediatek: Reserve missing MT2701 audsys clock IDs
Date: Sun, 29 Nov 2026 10:47:21 +0900
Message-ID: <20261129014745.3375923-10-akkun11.open@gmail.com>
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

Migrating the MT2701 audsys clock driver to the common probe/remove
helpers stopped using CLK_AUD_NR for onecell data allocation, causing
out-of-bounds registrations due to missing dummy slots for
unimplemented CLK_AUD_ASRC11 and CLK_AUD_ASRC12 clock IDs.

Reserve their IDs with dummy clocks in the MT2701 audsys clock driver.

Fixes: 0f69a423c458 ("clk: mediatek: Switch to mtk_clk_simple_probe() where possible")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt2701-aud.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt2701-aud.c b/drivers/clk/mediatek/clk-mt2701-aud.c
index 533d35614661..54659bc2e3d6 100644
--- a/drivers/clk/mediatek/clk-mt2701-aud.c
+++ b/drivers/clk/mediatek/clk-mt2701-aud.c
@@ -82,6 +82,8 @@ static const struct mtk_gate audio_clks[] = {
 	GATE_AUDIO1(CLK_AUD_ASRCI2, "audio_asrci2", "asm_h_sel", 13),
 	GATE_AUDIO1(CLK_AUD_ASRCO1, "audio_asrco1", "asm_h_sel", 14),
 	GATE_AUDIO1(CLK_AUD_ASRCO2, "audio_asrco2", "asm_h_sel", 15),
+	GATE_DUMMY(CLK_AUD_ASRC11, "audio_asrc11_dummy"),
+	GATE_DUMMY(CLK_AUD_ASRC12, "audio_asrc12_dummy"),
 	GATE_DUMMY(CLK_AUD_HDMIRX, "audio_hdmirx_dummy"),
 	GATE_AUDIO1(CLK_AUD_INTDIR, "audio_intdir", "intdir_sel", 20),
 	GATE_AUDIO1(CLK_AUD_A1SYS, "audio_a1sys", "aud_mux1_sel", 21),
-- 
2.56.0

