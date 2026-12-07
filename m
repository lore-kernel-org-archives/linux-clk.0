Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608238;
	b=B0SLz+DN1/XT/ODFWOd1LnMzdTsP9dNCdc5XyQhER+uLh/nZYUpDPY6Z48sY6+Vn7chB
	 VL1lXaDr8rMjaYggIKQG77dj5wk6OdU+O9b81jp0eOoUBd/U4eoxlRLa2B3+/vR3mGi7L
	 +P9iISOJvS3L/5cRALiCTYhk5NKtifcEUxJwNPcxq5e1mK9lad5dyfTSaPjC4E9GwtqrO
	 SDXUbvTDaYMip7QqWZR4xeTaVWJ/ozYHw9v1zDwq+5QP8kKaHhArZmrCce8a2UuMAfeYn
	 kVCLNCfsXCSJ45ikbAdCwk7MFYI1AJ123u4gKNOlEOidrsNBpQiWJ1i+4AmUvfzWeIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608238;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=e9YRTsVb20/Wf4FbZ8l+pZId7ZXSzBUWLTfOZMX37Bc=;
	b=ascLa78BTYM3IKaToOGphotPao33r9vGwTQBL/m6bkALerdSrePpjbpSzrCjAU8f5RFC
	 vjkhBqqHtIhGUNNIAaFrM9nkz2PBceQ9uSb+rTWk35RUEYRFuS5hD0vKMgYyMCw34GSsA
	 0Om3AkQ5gYAsxWq4DYHI3zI546kSnl8384fPYJ1gOeMRueIBywT2Gp0OQvA6PfwxGwJzE
	 b5YhK8Z5PLQLRJjYD+sFAU6QeQF60GGu+Z9lsHc0x8cGySe9+iqI9yh9lqq7IZB9mEEZe
	 aJfb7vJFF3Y7VnmTZswUN9mlgcPXlbiOwW8W1NixjncFKruvmbs67Encq4ona7kk5mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J01QOA5b;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Qb6xzGs3;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E73606A33A
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 01:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E73606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J01QOA5b;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Qb6xzGs3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608237;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=e9YRTsVb20/Wf4FbZ8l+pZId7ZXSzBUWLTfOZMX37Bc=;
	b=J01QOA5bxfWNf8yAQe0vpSO565mppfsmSK5M5euf/PPNLZQONdAq36JZIdlYzvog4+fsnG
	YZ1hWkvN1DHskWfOEHYGKVHo+cMnQKwr8/O8vRzguu35S9G/VgcfGE9/V05fF+yrn3z5//
	UW5wldtMXm8zZidLuhkH3HJgIPf8oEQ=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-43-fA6XYGbeOI206tyJ_838Ag-1; Mon, 7 Dec 2026 01:50:35 +0000
X-MC-Unique: fA6XYGbeOI206tyJ_838Ag-1
X-Mimecast-MFC-AGG-ID: fA6XYGbeOI206tyJ_838Ag_1796608235
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f1f2fafeaso313126885a.2
        for <linux-clk@vger.kernel.org>; Sun, 06 Dec 2026 17:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796608235; x=1797213035; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9YRTsVb20/Wf4FbZ8l+pZId7ZXSzBUWLTfOZMX37Bc=;
        b=Qb6xzGs3yl1u/EpZg+3RX2P6H4MoWPuyTWKkfBdwmarwWbA0xx+bX0DU4CFoWBXqdW
         y1SFxI240pBfCzwE5ghHNF+j/qP2atPcSfHTOuDs8D+Gz3lUrf6QjrbqbyQrnsJHQbwP
         QUZchVXwN/Jafj+iOb/8n/YfPe9sL7YjivnX7GZ8jBJlkgyDxHv4xnvV+fneurqzoI/2
         Nk1K3BfUodUWJmiqCo5e8rC8sFCzGfdrAVFhtpw1lhAJOwNOIcjOjyd67PQ2xlr3zd62
         XtAFel/f/U02zuPK72TQe9kSnqShnsWkd01b+TqUrh7xWkbxaRXzt2tZH5JfMB2h4Y1A
         fKTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608235; x=1797213035;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e9YRTsVb20/Wf4FbZ8l+pZId7ZXSzBUWLTfOZMX37Bc=;
        b=G+opnmsBotPXiyoOmSWAgTwXCaVQsSD/M3JvQlDUXcGbeBBl+PqyYVJ3cNE2QPbkHe
         BY1R43yWdUBul3viYKCZ0lvvmZ3/HqBoP8Q5i6n7Wg9PrnGJw6Np9EouKOw0Hhi523Ju
         mLJALBye99Rxgy6pjfXBKpqZYK1V1eWVp8E+NeurxEetRxIj/8OmR3L7Uu8/N/mdiehu
         +4WHJ1ei1nfPdRyAl3VgyX8wdjCUCBtE8+c31KiEzYh9L+zt7AaA/0DI/G3HyDpcPfIn
         hP8pBKNF7qNMtOVe8425jVAN9RqKIYAY1yC7QvZsaV6prw0F/7OuLiUYVNgsp1ucnC6k
         7Ivw==
X-Forwarded-Encrypted: i=1; AL+hErEcVVokwvE3kNfzO2v9xfQoAf4bgrR3fX1UHHD/HRxfy05i2uggjjVOMkSsEuZh6dGhdFRamop3jw8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CeMoxVr6TN50UBM/9jR6QvHNUb6SnIo1EhgEuoxOZ7+yx/0FH
	gpnQxd/WSA0frO2cGCVhgRhxnfZCffY3ZGr4D00dYIMIzu5Z1MTbPGutunotZbWHuSNFA85Zv7Y
	RwB4S9QSFy/PoInHLNcGuc/yTMMGaSw/2ZyOUArrAVGSp6JjgsAqBX+wn35qaxw==
X-Gm-Gg: AZFdTZfml0nrz9WNEG0fNEByABi+zb4qgJmyt80gcBa9oeQuqZ97SX2XloFaQC9aTKk
	vkq9GmeSdgowHNagB34gsuy9EdDft2AZOjybkOvbSOp/5xQ6Arm+hehYhvzsYPNHIGkfs7rEeca
	kKYh5icR4uYgOM09pfZgfFzoXiqS94//07zYIxB0vMZC1+C2jGjpFKvGeOBxPVQ5cDSXd/pvjOH
	NsyGUyLn3kQQ2E047+20C+GGg5GbO5aTxBARAZa2TWdRNXEWjzt9nDRq/XpjbdAiXarpucmbHcq
	a3/5kPHel2RmD/gf4FKZZSdG++7qR9duIpuD5RfGJRYkVmtSRwadmGrpccEjl0R1085cgSlRpph
	Hcgj43KGLabp8mH7a2M8lLd1fhSS4LEoyGFtCUjWlbGrQv0Wj3/T1r1WUa3j6hLzqKapvuksA52
	5fHnKzxPtuuDY/Rq5JkXoe6Ujd47XsWcFV4aMVMKBs2ap26N9b2PSl3/pR
X-Received: by 2002:a05:620a:4591:b0:949:9aab:9fc1 with SMTP id af79cd13be357-94a8279b69bmr1341791885a.20.1796608234972;
        Sun, 06 Dec 2026 17:50:34 -0800 (PST)
X-Received: by 2002:a05:620a:4591:b0:949:9aab:9fc1 with SMTP id af79cd13be357-94a8279b69bmr1341789785a.20.1796608234551;
        Sun, 06 Dec 2026 17:50:34 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:34 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:35 -0500
Subject: [PATCH v4 2/9] pmdomain: core: export genpd_sync_state()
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
Message-Id: <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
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
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1952; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=yXFPrBxlJSwK9J2J3LHM/kbV9arY64DEMfHMDPTU/N8=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK4oJR5PuX1EnO2TccBNpd2THu+9IvbUlT/s2qzMx
 0sm9s3Z21HKwiDGxSArpsiyJNeoICJ1le29O5osMHNYmUCGMHBxCsBEzM8zMsz+kfBh7cXDZjbz
 8mZO9599psbmVvUF+9yEmLVTnE/1MEQy/NNynqbH6N43Jadi49lDm00Kc35OW+KbqMhZccb9w9O
 da7gB
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

A single device node can be a provider for several kinds of resources
(clocks, power domains, interconnects, ...) at once, but the driver
core only allows a single sync_state callback per device. In preparation
for allowing a shared sync_state callback to be installed, export
genpd_sync_state().

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/pmdomain/core.c   | 3 ++-
 include/linux/pm_domain.h | 3 +++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index 964e44c2f78f..fb40827895df 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -2780,10 +2780,11 @@ static bool genpd_present(const struct generic_pm_domain *genpd)
 	return ret;
 }
 
-static void genpd_sync_state(struct device *dev)
+void genpd_sync_state(struct device *dev)
 {
 	return of_genpd_sync_state(dev->of_node);
 }
+EXPORT_SYMBOL_GPL(genpd_sync_state);
 
 /**
  * of_genpd_add_provider_simple() - Register a simple PM domain provider
diff --git a/include/linux/pm_domain.h b/include/linux/pm_domain.h
index 14e0e346c610..709f53bd63e3 100644
--- a/include/linux/pm_domain.h
+++ b/include/linux/pm_domain.h
@@ -340,6 +340,7 @@ int dev_pm_genpd_set_hwmode(struct device *dev, bool enable);
 bool dev_pm_genpd_get_hwmode(struct device *dev);
 int dev_pm_genpd_rpm_always_on(struct device *dev, bool on);
 bool dev_pm_genpd_is_on(struct device *dev);
+void genpd_sync_state(struct device *dev);
 
 extern struct dev_power_governor simple_qos_governor;
 extern struct dev_power_governor pm_domain_always_on_gov;
@@ -437,6 +438,8 @@ static inline bool dev_pm_genpd_is_on(struct device *dev)
 	return false;
 }
 
+static inline void genpd_sync_state(struct device *dev) {}
+
 #define simple_qos_governor		(*(struct dev_power_governor *)(NULL))
 #define pm_domain_always_on_gov		(*(struct dev_power_governor *)(NULL))
 #endif

-- 
2.56.1

