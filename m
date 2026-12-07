Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608236;
	b=XJFTTMPcXHqfzu9uVWkb+hC9S7PDso+kEVn/QMNjlWinhzeBfD0fG9H2yYIWyAYSZW/m
	 85asDVeMx+CGFlt24Ayx1OI6t/Fpf8hSNsd6syG7l8MhwmbznmYh34ayiC1VQREVxA5fX
	 WYcjy5xiAcGv7TFvL9bUHXDG1/H4aE2nDZ/U+mN1+GR+Ahas4adTWb4UN+1K9Z6lauixx
	 47f3oNJ7RttorQ8q5JrNXq5Bx/HuLqiO5zMvjtI6mPibCdMS7aMxVR0RJj7fvNVsv/6cr
	 fT/vXOKQ9Ts6XV7pA2PB7jF4UW78F3GJZmI1eDlWYD8P0NQhFrsDEzHBcQo3743QYtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608236;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7/N1bFW85kQZx1FHr4UsXe+rWwxDEf6fk86Nqsif0Kc=;
	b=nbK4PBYqGq2WpIzeWBKcJllpb+WW8ANu/9wAAj/038HMHra/MTrzyZhIwv0VvSN9Y8W0
	 ZLtASINpJKzjG3L9FoK1hV8l+aBQM2A7STUjYBW77iLCplsEBQLXV394MoGsAPr4SB55t
	 Obi09MaxOdU43Tzi5yI0H/KoNVg6enUGbcsNE9mk6nX2KilTjnh7PZGPlwedz0iyquE5l
	 co4YWF75zybKoXWXZJBJ1crClGLXv/p+/aIIi2L5Ym8IO5FGQY2ViDm9F63y8qG2b8FWA
	 /zOpxqz9Sm405ORSDZhpuyrK+N2nozpvrxiWEGN3r58cJxBXQv6GWdfPN4swfCbDS5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L04+wgXj;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OcdlEArd;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8351D606A33A
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 01:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8351D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L04+wgXj;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OcdlEArd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608235;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7/N1bFW85kQZx1FHr4UsXe+rWwxDEf6fk86Nqsif0Kc=;
	b=L04+wgXjt0uj2vZgxO5hgd97rzEO2o5XbFWJ1843mkvWs2KX0YD6YqbQWEuih5TvmOcBIm
	H2RSIkFlhMl9vVVNeejh/M3LVonOk61DBeeige4GJrhaoL4xek12VgixuSBRjd376geAZw
	awHNLO2Wis4HfQqdMjzdBPP90Hodl/Q=
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-207-NeWjqTiqO1eAQcjjaafr1w-1; Mon, 7 Dec 2026 01:50:32 +0000
X-MC-Unique: NeWjqTiqO1eAQcjjaafr1w-1
X-Mimecast-MFC-AGG-ID: NeWjqTiqO1eAQcjjaafr1w_1796608232
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-920fb8b9859so91167956d6.2
        for <linux-clk@vger.kernel.org>; Sun, 06 Dec 2026 17:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796608232; x=1797213032; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7/N1bFW85kQZx1FHr4UsXe+rWwxDEf6fk86Nqsif0Kc=;
        b=OcdlEArdxziz1Ia/9iJOMViHRP2+4GwR5L40AeYKQYlwE1RYaRDgI1v/SbXD0mnUaw
         KpU18j8CaLtIJjr9pr2bfAHKsI8FkyfUneI7svSUlGQG75mKC1WnyBLgHXBLWHunExlc
         egjerqY827yfzqLdLRwWSZVB7SrccQZ+Sv970U58KKt8WkrVKBAiMMG9zBrrIpOazqs1
         KqusZZLGStDpBy/LJr15P4Trdty0lA2G/Sc2tqO346kuMqUc5+yUwBX16zQ4QCUPJbKD
         IQakoOabrWkGW6/ATPU/qvorVJg5zBHunlW2WD9Lh0uEPuF7A/7n1M8ae5gsAdking31
         bSUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608232; x=1797213032;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7/N1bFW85kQZx1FHr4UsXe+rWwxDEf6fk86Nqsif0Kc=;
        b=KgDv84QfDYppdKuG9NP+gvpWF6nqQ6Q1S746SzKypQQ2n+sFCNQbtlWsi95xo61FIZ
         FXMTln6JMsI02O/fJukdZEu1JntpDnDRfF612hkTgNX0XEfz2TR6FuSey1TBMtmR+MgS
         CzDLDWWQ0qbhNZnTEpSVybT2pWy1WKy3+TzB2r2bGwgUV7ECaSwZkuBIby+Ss1c0B/QS
         FxWCXExyFhgP6ymX630W94MXxTMyhOwX22ACJOpRkhPnQTfnR+bf4ZXvIynbI2B9LB9p
         rEWjiQoqFgtZsrIbzFUeQYRITuDd5cx6MaD/oK0jzhYo3WeIIosRe1NUvpxcMCkVRnK1
         PPBw==
X-Forwarded-Encrypted: i=1; AL+hErHEyGDZLpPgTx9KEms4dQhhCp1ILsHkQWFy6shtNWlKx7G9Iyud5V9x+Is2rj9zrfsfm51H7X7de+8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Eu6EliPl/7Zi7cYQxph22xFSe9JcXjc1HMQMUZGhUJW44V8Dz
	YfyWh1bSpVwcL7D7uFO1iux+BTSSM9GleHkP057Nn60QxMCznM+zRgOWCBN3rNq4hp4ib0mWo00
	KH4aOF3ZzIp8Ls0RyPtD477Klk2iR4DnLqbMmoEKx4eZ+BBULTUUfd1OmCGC3tQ==
X-Gm-Gg: AZFdTZeR2qs05UuEcyi7A3UVx3A2Vu9nbtm2B2nc5KFlAo/w6lTYpkZhnLMNC3uGDt3
	aEh11jUMX597ab5lbxOhmMEZE5gb14KtI/ojMnUomQyBuNY4CRtvjn38otje5TGFU89YuJZplPh
	oND2x7/m2cY9HMwkC061J8Hs/gDuPPD1fR3lTpeQMcU3ZR7ENjeAHgWYjeAyrXR+dmdhTlJYsHG
	lsO4Fz2Ol+/ASBnBxXKr/b7Nyvlk2wzbDsBuEEKnb9FtKWdsvTtcfQ+fHSU3E1BB7JSDl0lme7Z
	NAYI6iI0w9goc8YF1o+TbXkYyD40GusRZ3qMzroFukSYwV5+HwsuSwzFUxdR1gWqK8lFeuEn8tU
	HNOe3qi0mG2vzpmQmfXsRqa0KHZSbqxKEfuTTFsUMsH7d3cfMVihuZE0mWkPnbXY3RIl+zko0yU
	2z/m2EBdd0f9sZuijEj+3zZy41B+9WfWvBgnzupv5gtRKxUndjzmbprej7
X-Received: by 2002:a05:620a:1720:b0:93e:6620:bde7 with SMTP id af79cd13be357-94a8279b6d5mr1590061885a.20.1796608231909;
        Sun, 06 Dec 2026 17:50:31 -0800 (PST)
X-Received: by 2002:a05:620a:1720:b0:93e:6620:bde7 with SMTP id af79cd13be357-94a8279b6d5mr1590059285a.20.1796608231333;
        Sun, 06 Dec 2026 17:50:31 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:30 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:34 -0500
Subject: [PATCH v4 1/9] clk: implement sync_state support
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261206-clk-sync-state-v4-1-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Maxime Ripard <mripard@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Xuyang Dong <dongxuyang@eswincomputing.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=11550; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=f9F22SoJ/paTHlLNe3H1qCfaJzPqwlMPi3JPKg3EFTI=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBC4vZ00/HPtiWerPJd/TRPmP/Um0yltkp8L+eG7tk
 dkHNNM7OkpZGMS4GGTFFFmW5BoVRKSusr13R5MFZg4rE8gQBi5OAZjIZAtGhmY9Ka0/2h8KNQNl
 FgWY90aybl8/Z7LL2aVxqxX9j17NzmX478PEqfJkgUHsRc6nohK8pnPe79TbxBFsKJ+vK6HgOKO
 EEQA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

The existing support for disabling unused clocks runs in the late
initcall stage, and it has been known for a long time that this is
broken since it runs too early in the boot up process. It doesn't work
for kernel modules, and it also doesn't work if all of the consumers
haven't fully probed yet. Folks have long recommended to boot certain
platforms with clk_ignore_unused to work around issues with disabling
unused clocks.

Let's go ahead and implement a framework-level sync_state callback for
the clk subsystem. There will be several stages of disabling unused
clocks:

- The first phase will be executed at late_initcall and it will only
  disable unused clocks that do not have a struct dev.
- The sync_state callback will be invoked for each clk provider once all
  consumers have probed.

This is based on previous attempts by Saravana Kannan and Abel Vesa
that are linked below.

This change was tested on a Thinkpad x13s laptop.

    [    0.351407] clk: Disabling unused clocks not associated with a device
    [    0.353815] qnoc-sc8280xp 210c0000.interconnect: clk: Disabling unused clocks
    [    0.354524] qnoc-sc8280xp interconnect-clk-virt: clk: Disabling unused clocks
    [    0.355034] qnoc-sc8280xp 1680000.interconnect: clk: Disabling unused clocks
    [    0.355631] qnoc-sc8280xp 3c40000.interconnect: clk: Disabling unused clocks
    [    0.356659] qnoc-sc8280xp 90e0000.interconnect: clk: Disabling unused clocks
    [    7.438005] osm-l3 18590000.interconnect: clk: Disabling unused clocks
    [    7.468504] qcom_aoss_qmp c300000.power-management: clk: Disabling unused clocks
    [    7.787313] qcom-qmp-pcie-phy 1c24000.phy: clk: Disabling unused clocks
    [    8.550242] qcom-qmp-pcie-phy 1c14000.phy: clk: Disabling unused clocks
    [    8.583062] qnoc-sc8280xp 1b0c0000.interconnect: clk: Disabling unused clocks
    [    8.656647] qnoc-sc8280xp 16c0000.interconnect: clk: Disabling unused clocks
    [    9.138892] qcom-edp-phy aec5a00.phy: clk: Disabling unused clocks
    [    9.139034] disp_cc-sc8280xp af00000.clock-controller: clk: Disabling unused clocks
    [    9.247950] qcom-qmp-usb-phy 88f1000.phy: clk: Disabling unused clocks
    [    9.248115] qcom-qmp-usb-phy 88ef000.phy: clk: Disabling unused clocks
    [    9.273304] qcom-qmp-combo-phy 88eb000.phy: clk: Disabling unused clocks
    [    9.299611] qcom-qmp-combo-phy 8903000.phy: clk: Disabling unused clocks
    [   65.389514] qcom-cpufreq-hw 18591000.cpufreq: clk: Disabling unused clocks
    [   65.389651] clk-rpmh 18200000.rsc:clock-controller: clk: Disabling unused clocks
    [   65.625520] qnoc-sc8280xp 1700000.interconnect: clk: Disabling unused clocks
    [   65.625658] qcom-qmp-pcie-phy 1c06000.phy: clk: Disabling unused clocks
    [   65.725678] sm8350-videocc abf0000.clock-controller: clk: Disabling unused clocks
    [   65.739317] qnoc-sc8280xp interconnect-mc-virt: clk: Disabling unused clocks
    [   65.739472] qnoc-sc8280xp 1740000.interconnect: clk: Disabling unused clocks
    [   65.739580] qnoc-sc8280xp 1500000.interconnect: clk: Disabling unused clocks
    [   65.739609] qnoc-sc8280xp 9100000.interconnect: clk: Disabling unused clocks
    [   65.743521] camcc-sc8280xp ad00000.clock-controller: clk: Disabling unused clocks
    [   71.220949] q6prm-lpass-clock 3000000.remoteproc:glink-edge:gpr:service@2:clock-controller: clk: Disabling unused clocks
    [   71.274321] wsa_macro 3240000.codec: clk: Disabling unused clocks
    [   71.278830] tx_macro 3220000.txmacro: clk: Disabling unused clocks
    [   71.282067] va_macro 3370000.codec: clk: Disabling unused clocks
    [   71.286567] rx_macro 3200000.rxmacro: clk: Disabling unused clocks

Note to see the per device messages, you'll need to have
CONFIG_DYNAMIC_DEBUG=y in your kernel config, and the following on your
kernel command line: dyndbg="file drivers/clk/clk.c +p"

Tested-by: Alexandre Mergnat <amergnat@baylibre.com>
Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Tested-by: Neil Armstrong <neil.armstrong@linaro.org> # on AML-S905X-CC, AML-S805X-CC, BPI-M2S, BPI-M5
Tested-by: Xuyang Dong <dongxuyang@eswincomputing.com> # hfp550
Link: https://www.youtube.com/watch?v=tXYzM8yLIQA
Link: https://lore.kernel.org/all/20210407034456.516204-1-saravanak@google.com/
Link: https://lore.kernel.org/all/20221227204528.1899863-1-abel.vesa@linaro.org/
Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/clk/clk.c   | 126 +++++++++++++++++++++++++++++++++++++++++++++++-----
 include/linux/clk.h |  14 ++++++
 2 files changed, 128 insertions(+), 12 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4d2cc86bfbeb..2b983fcda3d6 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1513,14 +1513,39 @@ static void clk_core_disable_unprepare(struct clk_core *core)
 	clk_core_unprepare_lock(core);
 }
 
-static void __init clk_unprepare_unused_subtree(struct clk_core *core)
+/*
+ * Returns true if @core should be skipped during an unused-clock sweep for
+ * @dev.  When @dev is NULL the sweep is the global late_initcall pass; when
+ * @dev is non-NULL the sweep is a per-device sync_state pass.
+ */
+static bool clk_core_skip_unused(struct clk_core *core, struct device *dev)
+{
+	/*
+	 * At late_initcall, skip clocks that belong to a device — they will be
+	 * handled at sync_state time.
+	 */
+	if (!dev && core->dev)
+		return true;
+
+	/* When called from sync_state, only process clocks for this device. */
+	if (dev && core->dev != dev)
+		return true;
+
+	return false;
+}
+
+static void clk_unprepare_unused_subtree(struct clk_core *core,
+					 struct device *dev)
 {
 	struct clk_core *child;
 
 	lockdep_assert_held(&prepare_lock);
 
 	hlist_for_each_entry(child, &core->children, child_node)
-		clk_unprepare_unused_subtree(child);
+		clk_unprepare_unused_subtree(child, dev);
+
+	if (clk_core_skip_unused(core, dev))
+		return;
 
 	if (core->prepare_count)
 		return;
@@ -1538,7 +1563,8 @@ static void __init clk_unprepare_unused_subtree(struct clk_core *core)
 	}
 }
 
-static void __init clk_disable_unused_subtree(struct clk_core *core)
+static void clk_disable_unused_subtree(struct clk_core *core,
+				       struct device *dev)
 {
 	struct clk_core *child;
 	unsigned long flags;
@@ -1546,7 +1572,10 @@ static void __init clk_disable_unused_subtree(struct clk_core *core)
 	lockdep_assert_held(&prepare_lock);
 
 	hlist_for_each_entry(child, &core->children, child_node)
-		clk_disable_unused_subtree(child);
+		clk_disable_unused_subtree(child, dev);
+
+	if (clk_core_skip_unused(core, dev))
+		return;
 
 	if (core->flags & CLK_OPS_PARENT_ENABLE)
 		clk_core_prepare_enable(core->parent);
@@ -1579,7 +1608,7 @@ static void __init clk_disable_unused_subtree(struct clk_core *core)
 		clk_core_disable_unprepare(core->parent);
 }
 
-static bool clk_ignore_unused __initdata;
+static bool clk_ignore_unused;
 static int __init clk_ignore_unused_setup(char *__unused)
 {
 	clk_ignore_unused = true;
@@ -1587,17 +1616,79 @@ static int __init clk_ignore_unused_setup(char *__unused)
 }
 __setup("clk_ignore_unused", clk_ignore_unused_setup);
 
-static int __init clk_disable_unused(void)
+static bool clk_subtree_has_dev(struct clk_core *core, struct device *dev)
+{
+	struct clk_core *child;
+
+	if (core->dev == dev)
+		return true;
+
+	hlist_for_each_entry(child, &core->children, child_node)
+		if (clk_subtree_has_dev(child, dev))
+			return true;
+
+	return false;
+}
+
+/*
+ * Returns true if @dev owns at least one registered clock. Used to skip the
+ * (potentially expensive) unused-clock sweep for provider devices that only
+ * provide other kinds of resources (power domains, interconnects, ...) and so
+ * have no clocks of their own to disable.
+ */
+static bool clk_dev_has_clocks(struct device *dev)
+{
+	struct clk_core *core;
+	bool found = false;
+
+	clk_prepare_lock();
+
+	hlist_for_each_entry(core, &clk_root_list, child_node)
+		if (clk_subtree_has_dev(core, dev)) {
+			found = true;
+			goto out;
+		}
+
+	hlist_for_each_entry(core, &clk_orphan_list, child_node)
+		if (clk_subtree_has_dev(core, dev)) {
+			found = true;
+			goto out;
+		}
+out:
+	clk_prepare_unlock();
+
+	return found;
+}
+
+static int __clk_disable_unused(struct device *dev)
 {
 	struct clk_core *core;
 	int ret;
 
+	/*
+	 * dev_shared_sync_state() calls clk_sync_state() for every provider
+	 * device, including ones that provide no clocks. Avoid the full sweep
+	 * (which runtime resumes every clk provider) for those devices.
+	 */
+	if (dev && !clk_dev_has_clocks(dev))
+		return 0;
+
 	if (clk_ignore_unused) {
-		pr_warn("clk: Not disabling unused clocks\n");
+		/*
+		 * Only show this message once for the providers that are not
+		 * associated with a device, which is the first pass of
+		 * disabling unused clocks. Otherwise it'll show up for each
+		 * clk provider as well.
+		 */
+		if (!dev)
+			pr_warn("clk: Not disabling unused clocks\n");
 		return 0;
 	}
 
-	pr_info("clk: Disabling unused clocks\n");
+	if (dev)
+		dev_dbg(dev, "clk: Disabling unused clocks\n");
+	else
+		pr_info("clk: Disabling unused clocks not associated with a device\n");
 
 	ret = clk_pm_runtime_get_all();
 	if (ret)
@@ -1609,16 +1700,16 @@ static int __init clk_disable_unused(void)
 	clk_prepare_lock();
 
 	hlist_for_each_entry(core, &clk_root_list, child_node)
-		clk_disable_unused_subtree(core);
+		clk_disable_unused_subtree(core, dev);
 
 	hlist_for_each_entry(core, &clk_orphan_list, child_node)
-		clk_disable_unused_subtree(core);
+		clk_disable_unused_subtree(core, dev);
 
 	hlist_for_each_entry(core, &clk_root_list, child_node)
-		clk_unprepare_unused_subtree(core);
+		clk_unprepare_unused_subtree(core, dev);
 
 	hlist_for_each_entry(core, &clk_orphan_list, child_node)
-		clk_unprepare_unused_subtree(core);
+		clk_unprepare_unused_subtree(core, dev);
 
 	clk_prepare_unlock();
 
@@ -1626,8 +1717,19 @@ static int __init clk_disable_unused(void)
 
 	return 0;
 }
+
+static int __init clk_disable_unused(void)
+{
+	return __clk_disable_unused(NULL);
+}
 late_initcall_sync(clk_disable_unused);
 
+void clk_sync_state(struct device *dev)
+{
+	__clk_disable_unused(dev);
+}
+EXPORT_SYMBOL_GPL(clk_sync_state);
+
 static int clk_core_determine_round_nolock(struct clk_core *core,
 					   struct clk_rate_request *req)
 {
diff --git a/include/linux/clk.h b/include/linux/clk.h
index db9cf184fd99..6da587c2462a 100644
--- a/include/linux/clk.h
+++ b/include/linux/clk.h
@@ -862,6 +862,20 @@ void devm_clk_put(struct device *dev, struct clk *clk);
  */
 
 
+/**
+ * clk_sync_state - sync_state callback to disable unused clocks
+ * @dev: the clock provider device whose unused clocks should be disabled
+ *
+ * It is called by the driver core once all consumers of @dev have probed,
+ * and disables any clocks belonging to @dev that are unused at that point.
+ *
+ * If a clock provider doesn't have a sync_state callback, then the framework
+ * will set up clk_sync_state() on your driver's behalf. If your driver needs
+ * a sync_state callback, then that callback also needs to call
+ * clk_sync_state().
+ */
+void clk_sync_state(struct device *dev);
+
 /**
  * clk_round_rate - adjust a rate to the exact rate a clock can provide
  * @clk: clock source

-- 
2.56.1

