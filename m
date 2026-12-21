Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860691;
	b=2LetQqh7JG/Y32ljGb36nsP/CVtPAqAyuxflZolPfHi+hfU1jtrhZgfW3ONkeE+tCVIY
	 l23DFubGcVXTFA1Hd0Z6FY2jMP5EelM7RSyOTqSejgUR4VZ+VHnWokdRf854bsM3xxdaV
	 /zonCW+2zaVFG4EfubhFRfV4r9eKnN/z4ssXZW4YMBIVcEkaIaFpRxKXrVWD1rOsXX+XA
	 XdvSsUEPYYLv/uHtBO1IgyxJd1+aL9a0UlAssnAYp0mtIu4jdwIHzy5KJ5YtT1ISnVD59
	 UeVdwFDSYxaiOC/sd0Bx4sU5DxYbd41WXBJHSiIgxOswS1uQoUriw9EInPlieh2sLEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LFoVkc8lVAtqeFsAFAqLxcOIqYcRnt+Wv1F00Jm9W3E=;
	b=0XeeqU5L9Uhr6NB/yuFTvoq7nkA7fH+ZJpP3/niEILiWJNtPsHmWRpd7e1GW4aqHU/Le
	 CcgmmeVL+iAEJOKiJ92uoA+OXaz+w/HAB/vxV4p7E9SiOHXC4GbwKn3kwn38OcNRRbrcr
	 HXDTskHJGW9S7u6s8EFrIHpuAYOsmRSzpBAJHcP+Wbve50n0RJX1D2gukEEI3dQZKAtUj
	 76pfTmyBgWjcYxbAGe30TmqrktQfJ+Bw5WoARJ79a3pgRdbjUlpSGpw8UH0S1KXQZa+gB
	 dOHX0sDuDS6xqLnF9ymB2oSTB+bTfcEthR0R7nFlF3gqY4C2uy93/Uo1UlpBZu3Q3QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bwn2tqf;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7EB606A33F
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE7EB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bwn2tqf
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ac0618b8fso1589144eec.1
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860690; x=1798465490; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LFoVkc8lVAtqeFsAFAqLxcOIqYcRnt+Wv1F00Jm9W3E=;
        b=0bwn2tqf9MMSHc3pyO2GtNMsAz2OwbcCPjKVJPhP2XJveukLUZGtzmzWTYVTl9uShS
         jgCkoAlsxu6nhr2nKEVGmV3vmGjFQziLeZOI6jMkx+N9MQOTl1vva7xM5fpiLqXE8wU2
         henTCgHF44izgx/vHJGjdBT+ybASY0Yso7/yolihJUvx65v/Ddyg7k2UniI9GELWu3u4
         7pvnzvdhjgFG6GcloL5x9/MuuIdgO8LjIFYvtfScL3XyBlK8I9F/qphnyCrJhyJ3m3Da
         ANz+t0xUX9jhhUPaJo0ZugKMba/xPCEr7NfKbH9P9ol45HsFoVTOb+gSeHtbAhxKLk+W
         9Zow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860690; x=1798465490;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LFoVkc8lVAtqeFsAFAqLxcOIqYcRnt+Wv1F00Jm9W3E=;
        b=i32SqEitLRkfAChixzs7XvS7HtLA4VPB7fAJjgSoZerovWTtqfSm+r4ISozWJMj8DH
         bYsd2+sM7JIzkKY2T1RO61SCH3MXX+7oDY1PpE5Z2wtMnT+9hAsCSxyK3O91CHZwHjja
         Dt/3TdCoJZcmyx+9srXueRAK+AIfo5uqJx+yFYwZKNNc8cBkMbQNkYS4cFJxVZSi+cOz
         HsPbHZnv5afCZx/XqG/4q+Q1Ta1oEO1KQHARNSnE0nIZGHSp31cSkjb1XYgfdpb3rO97
         eTSztuzZFekLi8hdA0Keu+pcUh/lw8yBe5gPopuExNc714+wYcYgopwiQAVLHAjk8V/s
         ++tw==
X-Forwarded-Encrypted: i=1; AL+hErFbEUuNyYF1zmF4Ia4nCz8zJ6KPmwk5MCDQeB9zUBCEkkLArLeda2/WBAl+Ueq9D9bwcP6bxg/IwFU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3r+Vo7BW/oMQeerIV5IhnS0P+XNGS96YiOGBnup548iKI61YG
	Wlwk4U/KqWYD/n9SvPZXhCgl1G/dCMGu4wDe/hQ3iadFfL0ZCPNhGPX4
X-Gm-Gg: AZFdTZfyG3I5aYy/xzhZpd+gDRcMrHF8l+5R9qAc/NcliBP/Sv5zSKQDcL/3Gvq2xgP
	uGj4Ez9wUJtAp/RPwv85TMzI1H5umtcmeOScAK+QA10c9n5OpstcyMBps+VeWjF1IXo/KWlsh5S
	3b3K0VgR0Dz3DAycbd27hjG0Kz83ORB7LUA/RcjQxK4Ij4g1ZKLjZjZBccNXJvgChnsBfm4eYAu
	ZEe0MkUUf49lhsrCTXOL2z6g2lCRZzGbLawvpZ4piyIe8b8VubLF4VumrvSzjl+caicPf/BHiB/
	GQUG1Q0LsrzZG9XSHdo43zwhqelWjBYWAWo91v43POq0b8+hKqytQgEn+AKm00mpJEHqJQ/EmzZ
	ftTTm4ZJUdrlgz5Mk10cZgDmyClgJxQVzxMZAQGmig2FKClSD/kvCNg/oSn5nu3zaxNAuZFRT7u
	/j9NEzj9DI9DfJ71eUQiqu6Hl0QSQnZ0zV06Bnw+byG2qroU/4sbIsJ6EOMjmsVAN/+hollFONL
	6PnKLKk6FNABWNW7d8omkDAtTyUsoqwytfkDQ9uyz77XleRh7UVc+dV/tjdkhW28m47bRwbVpuI
	sXfnYkzU5iyt31qjv6gYAUe6X7c/NvOrY+8nd73fVdFcydFLYKv0HECqFClMYjd+
X-Received: by 2002:a05:7300:d0b:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38a9d0406f5mr11015149eec.20.1797860689669;
        Mon, 21 Dec 2026 05:44:49 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:49 -0800 (PST)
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
Subject: [PATCH v2 07/18] clk: mediatek: mt7981: Keep mux parent arrays alive
Date: Mon, 21 Dec 2026 22:43:51 +0900
Message-ID: <20261221134402.3672780-8-akkun11.open@gmail.com>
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

The topckgen and infracfg mux descriptors reference parent-name arrays
marked __initconst. Although CCF copies the names during clock
registration, the descriptors are retained and may be used again if the
provider is probed after init memory is freed.

Keep the parent-name arrays in permanent memory to avoid
dereferencing freed init memory on a subsequent probe.

Fixes: 813c3b53b55b ("clk: mediatek: add MT7981 clock support")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt7981-infracfg.c | 15 +++---
 drivers/clk/mediatek/clk-mt7981-topckgen.c | 58 +++++++++++-----------
 2 files changed, 35 insertions(+), 38 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mt7981-infracfg.c b/drivers/clk/mediatek/clk-mt7981-infracfg.c
index 68a102d21380..ca7efd412539 100644
--- a/drivers/clk/mediatek/clk-mt7981-infracfg.c
+++ b/drivers/clk/mediatek/clk-mt7981-infracfg.c
@@ -22,22 +22,19 @@ static const struct mtk_fixed_factor infra_divs[] = {
 	FACTOR(CLK_INFRA_66M_MCK, "infra_66m_mck", "sysaxi_sel", 1, 2),
 };
 
-static const char *const infra_uart_parent[] __initconst = { "csw_f26m_sel",
-								"uart_sel" };
+static const char *const infra_uart_parent[] = { "csw_f26m_sel", "uart_sel" };
 
-static const char *const infra_spi0_parents[] __initconst = { "i2c_sel",
-							      "spi_sel" };
+static const char *const infra_spi0_parents[] = { "i2c_sel", "spi_sel" };
 
-static const char *const infra_spi1_parents[] __initconst = { "i2c_sel",
-							      "spim_mst_sel" };
+static const char *const infra_spi1_parents[] = { "i2c_sel", "spim_mst_sel" };
 
-static const char *const infra_pwm1_parents[] __initconst = { "pwm_sel" };
+static const char *const infra_pwm1_parents[] = { "pwm_sel" };
 
-static const char *const infra_pwm_bsel_parents[] __initconst = {
+static const char *const infra_pwm_bsel_parents[] = {
 	"cb_rtc_32p7k", "csw_f26m_sel", "infra_66m_mck", "pwm_sel"
 };
 
-static const char *const infra_pcie_parents[] __initconst = {
+static const char *const infra_pcie_parents[] = {
 	"cb_rtc_32p7k", "csw_f26m_sel", "cb_cksq_40m", "pextp_tl_ck_sel"
 };
 
diff --git a/drivers/clk/mediatek/clk-mt7981-topckgen.c b/drivers/clk/mediatek/clk-mt7981-topckgen.c
index 8df0dcfe30c6..4e9368861330 100644
--- a/drivers/clk/mediatek/clk-mt7981-topckgen.c
+++ b/drivers/clk/mediatek/clk-mt7981-topckgen.c
@@ -97,7 +97,7 @@ static const struct mtk_fixed_factor top_divs[] = {
 	FACTOR(CLK_TOP_USB_FRMCNT, "usb_frmcnt", "usb_frmcnt_sel", 1, 1),
 };
 
-static const char * const nfi1x_parents[] __initconst = {
+static const char * const nfi1x_parents[] = {
 	"cb_cksq_40m",
 	"cb_mm_d4",
 	"net1_d8_d2",
@@ -108,7 +108,7 @@ static const char * const nfi1x_parents[] __initconst = {
 	"cb_m_d8"
 };
 
-static const char * const spinfi_parents[] __initconst = {
+static const char * const spinfi_parents[] = {
 	"cksq_40m_d2",
 	"cb_cksq_40m",
 	"net1_d5_d4",
@@ -119,7 +119,7 @@ static const char * const spinfi_parents[] __initconst = {
 	"cb_m_d8"
 };
 
-static const char * const spi_parents[] __initconst = {
+static const char * const spi_parents[] = {
 	"cb_cksq_40m",
 	"cb_m_d2",
 	"cb_mm_d4",
@@ -130,13 +130,13 @@ static const char * const spi_parents[] __initconst = {
 	"net1_d8_d4"
 };
 
-static const char * const uart_parents[] __initconst = {
+static const char * const uart_parents[] = {
 	"cb_cksq_40m",
 	"cb_m_d8",
 	"m_d8_d2"
 };
 
-static const char * const pwm_parents[] __initconst = {
+static const char * const pwm_parents[] = {
 	"cb_cksq_40m",
 	"net1_d8_d2",
 	"net1_d5_d4",
@@ -145,21 +145,21 @@ static const char * const pwm_parents[] __initconst = {
 	"cb_rtc_32k"
 };
 
-static const char * const i2c_parents[] __initconst = {
+static const char * const i2c_parents[] = {
 	"cb_cksq_40m",
 	"net1_d5_d4",
 	"cb_m_d4",
 	"net1_d8_d4"
 };
 
-static const char * const pextp_tl_ck_parents[] __initconst = {
+static const char * const pextp_tl_ck_parents[] = {
 	"cb_cksq_40m",
 	"net1_d5_d4",
 	"cb_m_d4",
 	"cb_rtc_32k"
 };
 
-static const char * const emmc_208m_parents[] __initconst = {
+static const char * const emmc_208m_parents[] = {
 	"cb_cksq_40m",
 	"cb_m_d2",
 	"cb_net2_d4",
@@ -169,55 +169,55 @@ static const char * const emmc_208m_parents[] __initconst = {
 	"cb_mm_d6"
 };
 
-static const char * const emmc_400m_parents[] __initconst = {
+static const char * const emmc_400m_parents[] = {
 	"cb_cksq_40m",
 	"cb_net2_d2",
 	"cb_mm_d2",
 	"cb_net2_d4"
 };
 
-static const char * const csw_f26m_parents[] __initconst = {
+static const char * const csw_f26m_parents[] = {
 	"cksq_40m_d2",
 	"m_d8_d2"
 };
 
-static const char * const dramc_md32_parents[] __initconst = {
+static const char * const dramc_md32_parents[] = {
 	"cb_cksq_40m",
 	"cb_m_d2",
 	"cb_wedmcu_208m"
 };
 
-static const char * const sysaxi_parents[] __initconst = {
+static const char * const sysaxi_parents[] = {
 	"cb_cksq_40m",
 	"net1_d8_d2"
 };
 
-static const char * const sysapb_parents[] __initconst = {
+static const char * const sysapb_parents[] = {
 	"cb_cksq_40m",
 	"m_d3_d2"
 };
 
-static const char * const arm_db_main_parents[] __initconst = {
+static const char * const arm_db_main_parents[] = {
 	"cb_cksq_40m",
 	"cb_net2_d6"
 };
 
-static const char * const ap2cnn_host_parents[] __initconst = {
+static const char * const ap2cnn_host_parents[] = {
 	"cb_cksq_40m",
 	"net1_d8_d4"
 };
 
-static const char * const netsys_parents[] __initconst = {
+static const char * const netsys_parents[] = {
 	"cb_cksq_40m",
 	"cb_mm_d2"
 };
 
-static const char * const netsys_500m_parents[] __initconst = {
+static const char * const netsys_500m_parents[] = {
 	"cb_cksq_40m",
 	"cb_net1_d5"
 };
 
-static const char * const netsys_mcu_parents[] __initconst = {
+static const char * const netsys_mcu_parents[] = {
 	"cb_cksq_40m",
 	"cb_mm_720m",
 	"cb_net1_d4",
@@ -225,23 +225,23 @@ static const char * const netsys_mcu_parents[] __initconst = {
 	"cb_m_416m"
 };
 
-static const char * const netsys_2x_parents[] __initconst = {
+static const char * const netsys_2x_parents[] = {
 	"cb_cksq_40m",
 	"cb_net2_800m",
 	"cb_mm_720m"
 };
 
-static const char * const sgm_325m_parents[] __initconst = {
+static const char * const sgm_325m_parents[] = {
 	"cb_cksq_40m",
 	"cb_sgm_325m"
 };
 
-static const char * const sgm_reg_parents[] __initconst = {
+static const char * const sgm_reg_parents[] = {
 	"cb_cksq_40m",
 	"cb_net2_d4"
 };
 
-static const char * const eip97b_parents[] __initconst = {
+static const char * const eip97b_parents[] = {
 	"cb_cksq_40m",
 	"cb_net1_d5",
 	"cb_m_416m",
@@ -249,39 +249,39 @@ static const char * const eip97b_parents[] __initconst = {
 	"net1_d5_d2"
 };
 
-static const char * const aud_parents[] __initconst = {
+static const char * const aud_parents[] = {
 	"cb_cksq_40m",
 	"cb_apll2_196m"
 };
 
-static const char * const a1sys_parents[] __initconst = {
+static const char * const a1sys_parents[] = {
 	"cb_cksq_40m",
 	"apll2_d4"
 };
 
-static const char * const aud_l_parents[] __initconst = {
+static const char * const aud_l_parents[] = {
 	"cb_cksq_40m",
 	"cb_apll2_196m",
 	"m_d8_d2"
 };
 
-static const char * const a_tuner_parents[] __initconst = {
+static const char * const a_tuner_parents[] = {
 	"cb_cksq_40m",
 	"apll2_d4",
 	"m_d8_d2"
 };
 
-static const char * const u2u3_parents[] __initconst = {
+static const char * const u2u3_parents[] = {
 	"cb_cksq_40m",
 	"m_d8_d2"
 };
 
-static const char * const u2u3_sys_parents[] __initconst = {
+static const char * const u2u3_sys_parents[] = {
 	"cb_cksq_40m",
 	"net1_d5_d4"
 };
 
-static const char * const usb_frmcnt_parents[] __initconst = {
+static const char * const usb_frmcnt_parents[] = {
 	"cb_cksq_40m",
 	"cb_mm_d3_d5"
 };
-- 
2.56.1

