Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860699;
	b=UU1q3eQaUOuIPe0VCgXqtyOWCwv8MwPx7OD7aexTgUdxrS7ZvonrPSQagdA9QW+o8PbO
	 Oz0Zq0x9i7fZeTbLP/3P9AtlsKDAHc8v4LO4RGMpX1oN3Fa97MB0H/sGJc/SvNZOR2rM/
	 sWr1bgC2+DqOANP87PJGOXgCBIlGEEQF4w1TpqAvYwvZbvpPo1EtENOtEXQPBc8seI89K
	 YvzQA3If7RrS4Wu1wjJRKi/VfQC4ChqWJ/uzhceUXZuwQ1uu27uf7ba7uVO+PDWF70+XG
	 o11MqpJef1qo23/+Zy3vBrXy0T/hDg9sPooTEq00pe9V4ljG92mvk+7n4C8SDmEzHsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cswzl+RtUJkvBbXdIj7PLs8UKNAfLOYDzqHovqbIzDQ=;
	b=OsBL1QcKx0e3yKwUPAIRARknFD1b8LI7m7m0/VvPnZ6gtWY6aQI6Sq6ix8CckoKvC1oG
	 xlQ/GOt+08tgf9aprwr+WGTc26bU9FUAI1HhttemWc4ZNDNmlSlkE9vDlO+Lo0XeV49mU
	 lrMvm9RRibxNzJPTPtSlvwib7pLhVfVRhLVLGGbVyxj9qhUbhY/i9PTHIq7tONBhhZgBk
	 AXtm8qeqMq0l8YiztOmm6030DmJy6qXO8FCd8/rH7kEqaOVp846fQpXb8CFIIgW4XPl8u
	 XNVPVukprBQVwYGDr6ISfe1esOv4fFU1V0kJekqgBdwsXzazuqpTa8twB4tquvy75mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5OiNptt;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E5CC606A33E
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E5CC606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5OiNptt
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386bd881d39so8950356eec.1
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:44:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860698; x=1798465498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cswzl+RtUJkvBbXdIj7PLs8UKNAfLOYDzqHovqbIzDQ=;
        b=W5OiNptt2Mc7bGJ5vZprFlSB116ZRWENE23EytucQL/ldey1VePrd94FuDKeSb+3gu
         Me5lsZSd6G4lt1A56bOuoFQ2Q0Sd+tuxYkucAdz01RUAvHvWlrLo0vGcBLIPYlHHMoed
         AxHGyGmvpZPtBvEtNTlPd+ugoxgIL7nxyIRnylC0k/S+NXud+ygHNJRQEVDakUcuBWrK
         P7RSJnc+jonKE0NhDfshTiXWjkcREopup27+LFjBdaDcG/lYLeMryUfcjdry52q6+eU9
         oO8M2j3RKIBuz1i8+22c1VIA9di66dypcASEGywKTXcEsTwZfcdnQBqO48Fl2PPY7nhX
         LhGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860698; x=1798465498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cswzl+RtUJkvBbXdIj7PLs8UKNAfLOYDzqHovqbIzDQ=;
        b=aKuqlLhdxlOwTRClg3LVv+mbsPElmgx6vr4JMZSy7GatEfekbBjg/AGwWjeVOiGueE
         xzInNCtQ9zRQJrWXuDbsb86gPwnGMwWzVA4WiVt1dhqUC0MvMqNZ8XFiPDJ29xs1keUS
         TLecwOF9a9cu9e/qnSu8+c5kUqcl4DqcbWyRejvRgx8JOK3P/2Sxpf4HSmIPpcSs78of
         ttehqwAcTbNMvO7eYhwO09gK10gbfnCEnyFARs2bbi6zo5oUFwsRmdSlL3fqkoMeYJWE
         vJXO9K9ORyZTISjyfXtUZaY+NotS2eIdP9ja4Pepnp6wQY8sLmjjPhQbs71gaHZHj/0t
         10tA==
X-Forwarded-Encrypted: i=1; AL+hErHQdUhMEOKEjxxna82NCLXMXfwF5Ta8opgq248SxQhbTD9X3/HJAb3BwDLXvdBCElKhkmGyDczI800=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvUVEezsfD50u1jEB4Prt+Nh1yBFu5hUYWcn7OMERIo4aCsatC
	c6pbSRtQUC/Hp7pXYu1uVWzw1G2EGiic9yi7iPpjAPnPO9Qsgl9G7uvx
X-Gm-Gg: AZFdTZeMWtpNKGMXtc6o9sXE2AAvNINNKNSxLtpjKraBaJfvAO6c1Jl4yDgoLP61ayn
	Zn5Md70+6OWCQ5FMI7mo+jQZTLHtXDPlxWbob4f35IiajkSUtq8b9lfbeuDxFOFYdckn7yDsQu1
	TQvaZX/AVtufCGxeDCtnSnLih7uNHkcyvE2kKR9siiFwXrWeKxbRzN3XmXuDx7lM6GOiNnHqlFK
	vOg2PnDpn1uJgYeUO2meQbKA7zI0Nd4h4WuQ8ZTMM3BAbyc7pM/TjZq49RB/+6zf9gTcm2jxF9I
	I763CmVR0pi7ZgbUC9CO6c7dPUGubzdc576VqoH4qHPWy6xkbkmwyyKJjM/2laixLBrSi0dTMlj
	YRSbNBDwzPGevf9/4wErGoSbqNcxcifYc2SsvUfKuBnuz4IBOyCuhQ9ZdGBsPDIvTxHFlrVrPkB
	dWGtMySvIU09beUa8808GEC4Z8JivbqogaT40eulilL0eLIYwXz2g9+Q9lQx3YUPGSm5M+wX26q
	Zb3YcyYxVGQBcD/ajRrj+7lagxC06Qi+luclqQHIDaOTmK9FnNGh85kgLntMErrsOVhaEqFP232
	wGln+2FFJYBbtcHA0fW31Z/dboVqLEzVzITrNIiBp4Jukamd1aVMQpbV6gBi+w==
X-Received: by 2002:a05:7300:2149:b0:38a:5525:9f9b with SMTP id 5a478bee46e88-38a9cfa7b94mr11634106eec.20.1797860697682;
        Mon, 21 Dec 2026 05:44:57 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:57 -0800 (PST)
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
Subject: [PATCH v2 09/18] clk: mediatek: mt7988: Keep mux parent arrays alive
Date: Mon, 21 Dec 2026 22:43:53 +0900
Message-ID: <20261221134402.3672780-10-akkun11.open@gmail.com>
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

The infracfg mux descriptors reference parent-name arrays marked
__initconst. Although CCF copies the names during clock registration,
the descriptors are retained and may be used again if the provider is
probed after init memory is freed.

Keep the parent-name arrays in permanent memory to avoid dereferencing
freed init memory on a subsequent probe.

Fixes: 4b4719437d85 ("clk: mediatek: add drivers for MT7988 SoC")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt7988-infracfg.c | 37 +++++++++++++---------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mt7988-infracfg.c b/drivers/clk/mediatek/clk-mt7988-infracfg.c
index 13ffa9d88e24..938cd65e96b4 100644
--- a/drivers/clk/mediatek/clk-mt7988-infracfg.c
+++ b/drivers/clk/mediatek/clk-mt7988-infracfg.c
@@ -21,36 +21,43 @@
 
 static DEFINE_SPINLOCK(mt7988_clk_lock);
 
-static const char *const infra_mux_uart0_parents[] __initconst = { "csw_infra_f26m_sel",
-								   "uart_sel" };
+static const char *const infra_mux_uart0_parents[] = {
+	"csw_infra_f26m_sel", "uart_sel"
+};
 
-static const char *const infra_mux_uart1_parents[] __initconst = { "csw_infra_f26m_sel",
-								   "uart_sel" };
+static const char *const infra_mux_uart1_parents[] = {
+	"csw_infra_f26m_sel", "uart_sel"
+};
 
-static const char *const infra_mux_uart2_parents[] __initconst = { "csw_infra_f26m_sel",
-								   "uart_sel" };
+static const char *const infra_mux_uart2_parents[] = {
+	"csw_infra_f26m_sel", "uart_sel"
+};
 
-static const char *const infra_mux_spi0_parents[] __initconst = { "i2c_sel", "spi_sel" };
+static const char *const infra_mux_spi0_parents[] = {
+	"i2c_sel", "spi_sel"
+};
 
-static const char *const infra_mux_spi1_parents[] __initconst = { "i2c_sel", "spim_mst_sel" };
+static const char *const infra_mux_spi1_parents[] = {
+	"i2c_sel", "spim_mst_sel"
+};
 
-static const char *const infra_pwm_bck_parents[] __initconst = { "top_rtc_32p7k",
-								 "csw_infra_f26m_sel", "sysaxi_sel",
-								 "pwm_sel" };
+static const char *const infra_pwm_bck_parents[] = {
+	"top_rtc_32p7k", "csw_infra_f26m_sel", "sysaxi_sel", "pwm_sel"
+};
 
-static const char *const infra_pcie_gfmux_tl_ck_o_p0_parents[] __initconst = {
+static const char *const infra_pcie_gfmux_tl_ck_o_p0_parents[] = {
 	"top_rtc_32p7k", "csw_infra_f26m_sel", "csw_infra_f26m_sel", "pextp_tl_sel"
 };
 
-static const char *const infra_pcie_gfmux_tl_ck_o_p1_parents[] __initconst = {
+static const char *const infra_pcie_gfmux_tl_ck_o_p1_parents[] = {
 	"top_rtc_32p7k", "csw_infra_f26m_sel", "csw_infra_f26m_sel", "pextp_tl_p1_sel"
 };
 
-static const char *const infra_pcie_gfmux_tl_ck_o_p2_parents[] __initconst = {
+static const char *const infra_pcie_gfmux_tl_ck_o_p2_parents[] = {
 	"top_rtc_32p7k", "csw_infra_f26m_sel", "csw_infra_f26m_sel", "pextp_tl_p2_sel"
 };
 
-static const char *const infra_pcie_gfmux_tl_ck_o_p3_parents[] __initconst = {
+static const char *const infra_pcie_gfmux_tl_ck_o_p3_parents[] = {
 	"top_rtc_32p7k", "csw_infra_f26m_sel", "csw_infra_f26m_sel", "pextp_tl_p3_sel"
 };
 
-- 
2.56.1

