Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916926;
	b=kTSwQx7NSSZQPO+E6ySR81W+NuAFpidqS5zQr5wFI9S5bX7sDUME8woEWF4BACXCUsDM
	 J2dWwzCcmQmZgZvIBeeY8OYFUmSHj0gFXlN5fIARw516R0wnq313ThY/vLRdhbysS/QJi
	 cBkVqSDsjEGkdEhA0fpasb1HDNEDzBnkAvfdOImk45F7vKoivFjYzG0pg3ttMQocFzxt9
	 pdC+dRWefBPp8qu/CoBpuI5VncUIijFDWbQhfJrJIgzSLqqj+qSDmIgEkBcItQvfPrfDb
	 utyEiKPlCd/KVrRRXHZxIjfKYVwd/wqh8N39Sl+zkPCXzVG5ypDRNuuJnmWYpBaFDtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/1whsI6bqQYG1r56GnK/W8+6juPf8VKKwKRD0SrozN8=;
	b=l4dWC6BYWysOJ8ccMR9xiI2193xqvLWX/1Gs7gLU4k8sr6+xr6WmGQyf+W/k6DnEuWPt
	 czB9krVB76P19o1lbVyCrikdgaS/dcB9M6UzXhaJew2vULP2nckC/GIUiSecfKpvQ8XeU
	 s3dcvVMmls7XeJ/9ax0H9FKRh+pLYDd3cIKpMylDJJd33NeZYRiRF786iO5J+8xQvYYmM
	 u8UegdArLZhHcKTlkD4FG5Sr7hsAKhQT+1ntwdk/5TYhC5sj5YkvawE2UdFEcRifTiOKA
	 YLx6UwOViox/1ya1D1WD3laG0Siv03KVpDcJcF9if7uQPFydqe5yRfOtEEh81Pnsz6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wL8Je2hp;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83ABA606A32A
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83ABA606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wL8Je2hp
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so7708903eec.1
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916926; x=1796521726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/1whsI6bqQYG1r56GnK/W8+6juPf8VKKwKRD0SrozN8=;
        b=wL8Je2hpVT/+5nRxoKye0E3XEMx8ZILhScWR4z7TyAuWu29Z3/XAaV5SRsipqhLBXN
         UOn7/wegsAykKL+k9ILrkZSONkfu9N+PI3jTfRbzqHVbVXpUvgJTYqH3kZNDUJfWfYvP
         2V2P+kSvAJdGf1lmr2i7MVF0iw5bKKOWWXiuIHsUcbwRVzrlMAG0MSY24UKOP8vN88XE
         MLFbb6vqGxqBb/h2eWhOrI9DFnLprK/o/nSLDRJW/9Y4FGqbjly5ybQ0cEYALziBWCsT
         dlREA46eXU4X2PfavmWxsC0LCx6OdfcjzFdYCC96DT0jPF+Pl1wjNp2kB6qJMeTtfxDL
         S0RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916926; x=1796521726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/1whsI6bqQYG1r56GnK/W8+6juPf8VKKwKRD0SrozN8=;
        b=r4JhRzA3GIXb1lVRy3OrZvdT7rhf4NZJAx/jxQbvfNC1qQrcjQwKJ3QnLyLJN8P5o/
         BKCOPytxESodDJyE73k5rG+EfS2QQehD9hr0Ry5+WrNRUkHQNvLJ8enFJ/Wqg9UGVMns
         dfe+ZTVDoPNrZtMQmHKHcOywLTny9gS252ah2ub/dt5LnKBQqRBS2710iyEwCKxAQLGL
         EwESHxaqsXWauulFcirH+/Xi97wJnIkOFBh8TZ+EWtbfCOAOe2uZCdo0TTmDHKsvc3Q8
         OPU0PpPtodgFFnv8nQWO/BwDaFZLoHBgYfa4HO4o7yttqjPe+QavLTrbBctLnlYN/F77
         aZ8A==
X-Forwarded-Encrypted: i=1; AL+hErEV9z0WjdIgXt6yPWBau5DsEpZuwE4opNRsXJY5wsgJ/ENYYVr90Rm/Su4/EJaqF6qXKpIhUJAYhpY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PHup7S0bcurRfKxXg4RXA5KAQI+zrNCrMRp06QyXcvSY9/RrM
	ZmKrL6BepWuYRZ+5KfksNtrsUDlLfSGi8gIebzqD/fJ3RE0LnXZmZUU8
X-Gm-Gg: AZFdTZdmAQWPqJKD0mvIWOX/v+GK7ezeV7kgDJb4P819aRixc7WR5kTmOSnXC2CnQS2
	mHh8tx6TkqxsZ3uQBQ2AqS2LVBx+mjs2jAjRmRER0OX0Vgw+BJZOkCYur1z1mFMTXn6L0drQFJ+
	q7UqWXUZ/TafjjX2HWkcByEaHjW2FM1RrMm6Ec+rzHZnDnDlYqTbOSUh+u080lGH4Uz0Entp19v
	NHzN4584SxR0n3f+ElKvHknb5DtuvYzSPFh+ib6UmQ3Eeo8oyPfX5VYI4/9tdtCpLVrMU8aUx4U
	OIsDndyRzqIlxG2ie6wzlBjKhB6K9tk+w3CKVP1gah+CB31/T8xZKQWxg+mSZY8oHUHUPmUWHfR
	+diEsdw//1FEwwezo3qsy6SOnI1oL9hgW2QyP0QT5Lb0uqbEnrYMBhL5GN+Kv5IQ7UuPgAqK9fm
	2ez4IpmdQ94vp1zO75+2bPzR7NHfH9+C4dh0vUmpl6QJ7eS/ExK9fyxVkrbah0X7XZPIdK+iWJu
	JntavgDGlrD+rRsYJDNcO2p4G0rHTDQZcpDaRYmFYaKby9sNjPRpmatjNIqmvjZ2TKre2zG93Wq
	QbXblM6knPUCIKz/0z+1VFdfo6MH1eHo1e0npH7ZfA==
X-Received: by 2002:a05:693c:8951:10b0:386:b4a1:d92a with SMTP id 5a478bee46e88-386b4a1daa3mr19167968eec.1.1795916925739;
        Sat, 28 Nov 2026 17:48:45 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:45 -0800 (PST)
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
Subject: [PATCH linux-next 24/33] dt-bindings: clock: mt8135: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:36 +0900
Message-ID: <20261129014745.3375923-25-akkun11.open@gmail.com>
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
- CLK_TOP_NR_CLK
- CLK_APMIXED_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_PERI_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8135-clk.h | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/include/dt-bindings/clock/mt8135-clk.h b/include/dt-bindings/clock/mt8135-clk.h
index dad8365a4da3..0693bd0a56d0 100644
--- a/include/dt-bindings/clock/mt8135-clk.h
+++ b/include/dt-bindings/clock/mt8135-clk.h
@@ -101,7 +101,6 @@
 #define CLK_TOP_CCI_SEL			90
 #define CLK_TOP_APLL_SEL		91
 #define CLK_TOP_HDMIPLL_SEL		92
-#define CLK_TOP_NR_CLK			93
 
 /* APMIXED_SYS */
 
@@ -115,7 +114,6 @@
 #define CLK_APMIXED_LVDSPLL		8
 #define CLK_APMIXED_AUDPLL		9
 #define CLK_APMIXED_VDECPLL		10
-#define CLK_APMIXED_NR_CLK		11
 
 /* INFRA_SYS */
 
@@ -132,7 +130,6 @@
 #define CLK_INFRA_MFG_BUS		11
 #define CLK_INFRA_SMI			12
 #define CLK_INFRA_DBGCLK		13
-#define CLK_INFRA_NR_CLK		14
 
 /* PERI_SYS */
 
@@ -181,6 +178,5 @@
 #define CLK_PERI_UART1_SEL		43
 #define CLK_PERI_UART2_SEL		44
 #define CLK_PERI_UART3_SEL		45
-#define CLK_PERI_NR_CLK			46
 
 #endif /* _DT_BINDINGS_CLK_MT8135_H */
-- 
2.56.0

