Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860725;
	b=nJiK4gaubrwZn3m2hQ7KDUcojCpGzhl+EnIOtSz2SlgWX1nuJBn8OhlP6guONYgyD6J5
	 ftCe4Opy+qiViERXz09aUtSZaR6Qm7AKY1+IkufjD/z5MGzyENnb8eBNAhVc4p9zWU2s1
	 taeTFmqR5bFye7YM8ASFMp0ODKwJrluD/26L/X5AwdrH/MPov64lt1l/nUGDDShY2uREr
	 ZcnNaPlhiyPWncGs3tDwfvPHOPPlgMDZcamskyTX8anHdwt/wrfbSgJTBkfF2Kh7Ftauc
	 GXNOhvYeTz8rFe2piBdzyeNDToKr6ZoF2x1sSYmlOvohOvMitVibrXbk6cz3g0Jwnqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cekF/wU1UGP0ju5+KYHRTHCmrH7OmOcFsfIgltoKlUY=;
	b=cd/mUlsB9iJ1+acCG+lrSS7lezMAuvhLkjCiJszqhKVtYmPqxBKzWgG2jJGhnWfo680a
	 t87bd1krgFKH66PVmwqjQ5oK8vy1aNqXKaZIQ0L/FYmZixjnWyTzX9apsc7AnHkxTvJEf
	 2VjtcNhsmfeELgZgXgfERGyWgwmtWdBXBhh8HNVJySwgvQQcY7bhjuHrbZ8klDEbLREt0
	 a6gOjcUl+8JJg8W4R8TwfTSghH+AYMkDC3cKKr44GaxMasQznR76MSfmICAZ71SqqSbmC
	 VjMuhSSgGV9kHj8fQafMbkYQPIAUxwuBZxbdyBVeID9mlSR0wvmRwI9WcJVbr1+sbVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gCHwC5PO;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 919A1606A681
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 919A1606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gCHwC5PO
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38aa42d64daso2984175eec.0
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860725; x=1798465525; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cekF/wU1UGP0ju5+KYHRTHCmrH7OmOcFsfIgltoKlUY=;
        b=gCHwC5POkqi6s6STWzt2X65FGTI7rn81zqbaRFh0qPCBs+i+a8CGVZxS77/dw+NISG
         /XSjMz3LZsjPlgPV3FWqJExeOG8xO3hia+dif81UDig007EY1PEWWuqXsZNvoehA7nSi
         vTekuERgJ8PXPF8N1wUSkygP8RWhlv1OwS9/BtAPqxf/NN0md1suZBpI0qXhjxcfX14E
         25culEP+VzSVW1bsTr2FS95i4L7+0FD0V4Cc2R72knQ9+SYRRl1PCRwwmv+tFmFbI51O
         2X3hI7wWI3AJEciU+O00ZjFnRV3H4Es2FgKc8ba6TSN2QcSDRqpKl8k2amMhxJ5puiOE
         G/DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860725; x=1798465525;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cekF/wU1UGP0ju5+KYHRTHCmrH7OmOcFsfIgltoKlUY=;
        b=yFtaZ1Cr8mZkDB7pfXAZ5UIp61sW4dpSdp36fL3/vL8cDXewY15yUXcxPC29W0xRDn
         AL4UK5ZR5aptoIjP64NM1ZtLMi8NipgiXWJIo1uhN27gqBd5EpjlajcTJjP1REd1PlxS
         Wgtou6xyT6HaHgBojN9tCze/YReTAjwp4ek4WG2+qekhUiljPwzVHAOeFbD8DiuS4Nov
         7fC07disDVHoUukRcXw9FSkAgniXyRJQ32XgDckdsWeKOiReByExicsiCKjfawILUVVC
         57ia4NAPBSsievYt9ohKkBvAnakUXwhyyQ2E3zkHqBdH6F+6KBuXKPxvBiGlPlc4r4sV
         Kc2A==
X-Forwarded-Encrypted: i=1; AL+hErF+3TXaZVrzBIjUsjFJSjQ+lySsSyw+xvuAtchxPXXajWYkkUP4fZT7uTJqvteDsqaoL76trlFz6fk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0DIt/9zSLGpkkWG785RClgLyp94OgGNa3fBHqe7AENlxAey4I
	6YN23/H9xzT7qqIMEnN4SdcM/Y8A4EjiHz9B/mRo8TTkm1IbxZxMl73t
X-Gm-Gg: AZFdTZdBpPOsIMbeXoRpBQcfHiqKlxiyV4jWn+fFTzDGbJhT8ZfamSQc91mi+0qyIUC
	OOQd/ayUmpxkzU0eRvSygsT2a9d2mQSQM0IpDkmIwarRFdcuY7IJRtXJNdQV161YFJN4VkYdFro
	DcMs7mCNscu4fKHOv+0jhEpyfX1NXhoS0C9fg7wX8/HKj1mmFktM9CIUPLMIX4hKSwod78Kiv9+
	Er9HsPQc+gd5PW/n1UB2xBp5RS+lBdS0MEmS9GAefOfKX1mz/q1We1r4th3oYjorWIK6hJktTnQ
	J4IUs6kRYK1b73RXoj4W32EVpTeegkTIXRgpfQ6EwNJA/HWHufOfBJDGGivFUpmQclsWtOzNv9N
	XyHgMndt3ky1zsGE06+cLfTC1ldeQ0+SLR+gjDlz+BpBFu3BT78vZ8GFFe+Aukm7SPlb5ZIWPAH
	xD5zx1lcRJkQeFGvrBy2uf5SEnnbq23Lz2zNgfKk1pSJ6fLPCt3Wbg1I+nDpdCMY8osCpi3hzif
	QQ9Hqq4nFjVeUsJZFt685Jly+ybWl/uAUmyEY1DoGTJF90QmW7bAg7xf1d3I8QWgPRM86laaO67
	p24sUd+NgseWOMbQPXK4rzFv97bieIDQH1dDZDqqjugaR+tqvtlKIbO4j5AOAYY=
X-Received: by 2002:a05:7300:3244:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a9d0b3032mr10171968eec.30.1797860724509;
        Mon, 21 Dec 2026 05:45:24 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:24 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 16/18] clk: mediatek: Fix MT8135 onecell IDs after common probe migration
Date: Mon, 21 Dec 2026 22:44:00 +0900
Message-ID: <20261221134402.3672780-17-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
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

Migrating the MT8135 apmixedsys clock driver to the common
probe/remove helpers stopped using CLK_*_NR for onecell data
allocation, causing an out-of-bounds registration due to a missing
dummy slot for ID 0.

Add the missing dummy slot so all clock IDs stay within bounds.

Fixes: 3dba20de43a0 ("clk: mediatek: mt8135-apmixedsys: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8135-apmixedsys.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt8135-apmixedsys.c b/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
index fe868417de48..2de7ed9b1510 100644
--- a/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
+++ b/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
@@ -11,6 +11,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 
+#include "clk-gate.h"
 #include "clk-mtk.h"
 #include "clk-pll.h"
 
@@ -47,7 +48,13 @@ static const struct mtk_pll_data plls[] = {
 	PLL(CLK_APMIXED_VDECPLL, "vdecpll", 0x304, 0x31c, 0x80000000, 0, 21, 0x2b0, 6, 0x0, 0x308, 0),
 };
 
+static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+};
+
 static const struct mtk_clk_desc apmixed_desc = {
+	.clks = apmixed_clks,
+	.num_clks = ARRAY_SIZE(apmixed_clks),
 	.plls = plls,
 	.num_plls = ARRAY_SIZE(plls),
 };
-- 
2.56.1

