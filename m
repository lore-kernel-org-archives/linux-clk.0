Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860730;
	b=footU/+wPNTXwpdFjV68FUdOAWWkOrGyE4F/Tw4xJEjbUglJMfA/PfXgOgqbHRT6BgJQ
	 LTEf3NdKgLyb3c6q4KZ4aUrI1T/Z40LQJ007BgIhDtVVpalPn3jOWqUCkTNEgmR85uTgN
	 lrd08ybQLt6Xh/xGQxedU6uWTl5vBHcRHMrfYn1/Xxru+7d1kOAnhYqFQ3bhJF7lgezev
	 oq/+jDwWoz4d2mbj+FyXhIwstfvCZASXuUovoPLSO5DAWvR3+8lztfXo+PBbGU6V8D+oI
	 Jh+ILmkhOfX2Ajq+KLSl8A8bX349bI7Z45DkkUgagdJos7gUvsEQY+U7duqgv+3oaFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6OkpS890DzaoYGkedhlCvi7l3czPLNUwE4jWD17AV+s=;
	b=KPfXqa1qbJCQf90u10JgegMQBz7MePFRWLKglLusN6vX4xzK6PhU5QjtWdaxfsXWPcbX
	 ELRyBkoqSfrpj6a/zzlvol8T9pomErDEm1JVwhKPlSQbdVOWQ1ColuYa6GZGEka0EbRII
	 iXdHj0dpSXAyTHCbSfJ/eYSQBgK2kq2nxWROuSMfBZXhd/3DpnyowS46bgM05DFYclX9l
	 3prPaaEd+e4d8L5k97eHRs+8M0KpO85m8cDJHSl+DZjoSeelpOAHDmv2aqqU/lqhYiCCO
	 odTc7CsntJSS/n4O7v4/HRLuzsHHxu1sq3wvwpXOO8e+7JrfVkU9UdE/FTBvhsC/PqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WiWgteXt;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7163606A681
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:45:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7163606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WiWgteXt
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab585c86aso1400705eec.0
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860729; x=1798465529; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6OkpS890DzaoYGkedhlCvi7l3czPLNUwE4jWD17AV+s=;
        b=WiWgteXtHPwpHucAlCg5ArX+wElR1fbDagMbg1YTanX/Rr5Mi997si8inrvmek+rDI
         /+sBaOCmP1Ste4XBV+qMye7vR2Yq17jMLXCQyi6jbetf+OTWAEWjtx+JCEWVeMS5pU4X
         WCYppawo6lFq2Oi+7J9RodzfUMeIi1RwTP7p9Mi6svJ5HiQVVEANv38GuzTc3B6AIks4
         56BdkNr5HDLikKI9ZSYwHVg3p8mqQY56OnYyix3M8XQUkywmy6AccGZbeoljdrNFJOV2
         Za7DcPzjC20VLFXbVhqjj0SlJjxRk3JRhnzF/qDg5+tI/vHBUOg5zQDE0HbcCaXY6keT
         QhIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860729; x=1798465529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6OkpS890DzaoYGkedhlCvi7l3czPLNUwE4jWD17AV+s=;
        b=CHcp0afgxz53SSeCWSTLNhXVicR57I5392WX/mQRByFWJQWS3y7k7Rcx0yWRPSyYcF
         XjwkWpMEoKssZWIdIXzIvajH63wtnpuc/irTVXfNlxNpwN7RLuV6jzC+zybcZq6GvNUu
         K73GeuhmLTSS0vQ1GtTQaihlfDhlzUnY1TTNjhzxFyhA1+UwMDQiaZ5hpCojrkYZ+AVr
         IQQ0sVVIpY5M2tTnHJZIBYUS2d4Hx1kOIuN5AfyAGiDLAuxdN7rL2hdXD/TMHJgBaLFq
         SlS0A5dX7nJv53WSsPuprDgWRL/sHl3BLKNytKBHxpkUpT7XAll2VpwXz+YajOrbM2xG
         aykw==
X-Forwarded-Encrypted: i=1; AL+hErEnVwEfH1ZXKdC0Y0V2L6dJUNQCPTkhv4tPMJPhM/hNq5jqU9hFkE4a7oRVz1UFUst/TRi0crqnlxg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1QIoKMJenDjA936qIln24Pz7pf3a0I11yzsoYirabTh7HpPFN
	lOIKYh+aekXXz5+7v6nUiEcCAMjiYofE6XymXrkq9t8cx716QIV4uiuS
X-Gm-Gg: AZFdTZcpb2XmgaYtOTvD3EQAjAZ0aUYddhMc5s6VAH0pEL4huag8nhjwFtu/Bak+lbf
	p/XFh9mG7bmoE5qUu4TBmTr8U2KYirGfDCbI+s0u31VhXNfWG4VO3pfQCVhpP+P7XbCQMakWZP/
	pbXc3cJdTMWoP8BtsXDXihfVSsq/s6J93/xGuetFpmmtVeG9wazYKjk9Ud4UFbTg4RedlXlpYTn
	a4D3cprQTFEjzO3vbpECXgFxifIFbqSJuD0tmfrlhoEBYFEIFNiG8JhXCLR7g+IMnob623AsvLh
	nUFdE/bkP6n7MOTR3fd5v6wfxSuGa2eqrT45BAejf3/ems99C4fw0VyJ1bie/i2Q6Y8TTtYpBu/
	KXtsIHRVFLEh9ngP/b9t8Bwttx6p1y7rjWb4cT7clkmLUT3Sbb19jvTMAiwIZ2awhCZK1Y/PUFT
	52LCsgQdFMLMThZQdUR2CLHYXEmDbXtpol3mMe9KyFLhfku76SzSHdmRoZoc7kAAq1NdV6ewbd0
	FPsYXbD8AQtFFdNR1Uf2G8ifbuUBfl+cPpOXc6K0vdfOaaR1UHl6qt4nxPuKSRhZONJU6nLfW/V
	6bAGC9iEPmGmyfG8F9KktaTZF1ME+bvsmdc0ISf3K86DR0tecBYVnwV9Vect4dY=
X-Received: by 2002:a05:7301:2f8a:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38a99fedb33mr10078289eec.4.1797860728694;
        Mon, 21 Dec 2026 05:45:28 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:28 -0800 (PST)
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
Subject: [PATCH v2 17/18] clk: mediatek: Fix MT8173 onecell IDs after common probe migration
Date: Mon, 21 Dec 2026 22:44:01 +0900
Message-ID: <20261221134402.3672780-18-akkun11.open@gmail.com>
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

Migrating the MT8173 infracfg clock driver to the common probe/remove
helpers stopped using CLK_*_NR for onecell data allocation, causing
a out-of-bounds registration due to an missing dummy slot for ID 0.

Add the missing dummy slot so all clock IDs stay within bounds.

Fixes: 8c9dacbf42f1 ("clk: mediatek: mt8173-infracfg: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # MT8173, amazon-suez
---
 drivers/clk/mediatek/clk-mt8173-infracfg.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/mediatek/clk-mt8173-infracfg.c b/drivers/clk/mediatek/clk-mt8173-infracfg.c
index fdd994736e83..2feba32da252 100644
--- a/drivers/clk/mediatek/clk-mt8173-infracfg.c
+++ b/drivers/clk/mediatek/clk-mt8173-infracfg.c
@@ -47,6 +47,7 @@ static const struct mtk_fixed_factor infra_divs[] = {
 };
 
 static const struct mtk_gate infra_gates[] = {
+	GATE_DUMMY(CLK_DUMMY, "infra_dummy"),
 	GATE_ICG(CLK_INFRA_DBGCLK, "infra_dbgclk", "axi_sel", 0),
 	GATE_ICG(CLK_INFRA_SMI, "infra_smi", "mm_sel", 1),
 	GATE_ICG(CLK_INFRA_AUDIO, "infra_audio", "aud_intbus_sel", 5),
-- 
2.56.1

