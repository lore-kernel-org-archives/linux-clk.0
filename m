Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540149;
	b=v5zMuMvLvsrVzge4FojjvE2Lk8h3LODfTLEl9bQeF+k3OVjDrAaNto6JQGY6hrbj/KXI
	 0wNVf3787jYEnFYO0qjpIAyIXI51K1dQwXPoW1xoTt3aephg/VDyGukMU/jChu9Wg0if9
	 Jz7vdy9Er/TF7sobtj7Ibo9c3qJEIUgdaUGXF/Xv6RwY23QitBnBIT0pXw2Dn9UoUg4LO
	 0lXQpybsn9P84tu8ciUX1j7Tx/KeIxA7boV8IEgJXOAcLuBFTxD7wyDva/X2Prr8JRWoX
	 q1bZbRTgIWyJ8fIJzWfnXON8JYdWopRP259yfXd1Q1vtd5QBaoRbAMM8IcqPNcok1Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K77K8U7mOH1FpapCx/0cxbTAkMJfAdv/amyqxLX0tJk=;
	b=dcvaZf3DveTWDzqQTJDVwDtccAewwVMqPUirL79+R5O2kROcd0SgpIQ4QKFQF45K+U8j
	 QMxI5JpUhXmekW1KV6GsXsbZSv9KuLy8Ba455eyirA6VXIGMb95DnwbkcFrQcBndfkSS0
	 BlnZ+Psf9P8UKzhY8OunkQndZJ9zyVoVVb60eLUN9+foRS6CncUcs3geXPko3Y2P1bz3j
	 OEPV0iwgfE3w6ncBm5NKIgFlwPfXrCvMVSRR/XphzQJjXkslJnsX6OuotUxg0mWelsuSb
	 fN4UyV64VehtyNimycjahlGPrjKvrLHJ3HR6EqpjMyNMc7BBY2zdBTk+2k/xL4+WaMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5SuCK5i;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAB3606A687
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 20:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BAB3606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5SuCK5i
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-9495c633eb5so71912785a.1
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 12:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540147; x=1798144947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K77K8U7mOH1FpapCx/0cxbTAkMJfAdv/amyqxLX0tJk=;
        b=Q5SuCK5irrGRpT13FZ49g7fuSrfWd0rb4cxDx7Y6gIvGQ5v7Fvk+w4OPQIloJPmmCr
         6MOyI7iZ1wNnbmsNVlGImkrMC5Papshr5ErVeYzcmTmLi5pNgS7iucGj2si6eCk6pGM9
         opquO555k0z2bNaxtz429DnCckn9j+Bzd3NflnxbZSqUQ2TXnjTa56R7s86AvKzhnENO
         YirH7ZfQKVy4xCIJAEipiUDxb2f0RqYLUhyA/3+vZfMepmJLFGCMGTaEZiQGdl6SgP5L
         fFybMQpbx40fOMfUAzTO+B8ymPwG9FByg7h12dacXKob9h3ZxRNzFwVEjMl3IXLgNOpJ
         uq6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540147; x=1798144947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K77K8U7mOH1FpapCx/0cxbTAkMJfAdv/amyqxLX0tJk=;
        b=YtDB69v5l7Au8Et4ylStIsnaUzelRTrFRYyKd0jQdw0mg2zhcoZ/QBTCkuvkRAXoii
         JDJvkAbwfGcf2YcRST3hj+8ciT5LDn/FsB033hKlaZPvLzgWN6zkKQevke5DhpMprBTf
         /6o5MDS2IaRi3nj7gK6IOiVn68ydiUfcUKkrJ1M1FlfZErvDe320fYMQchcvQ/YZ+HhK
         erL2jqU4b4slSpJ38YhSvzyG8hEStNy3ZNgvH8vfWfVlkWoUO7eRPBropQfVxgayre2H
         2Kf3OWwGRHW/fQ13Hv8g3ETipWOGXqocoUKsjDK7pMW21o4gclYae/+vyEpkNp7nD41B
         nROA==
X-Forwarded-Encrypted: i=1; AL+hErEeNeS/b3r4OX4MJ43Rt/Y5zajf+lxjx2gz8WPWXtK8YaBQOVzkb4oM2HR6UH0HdfiTAImKf4aJ9v4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHu7KkcjcRtqSdIxofKYkb6J8D7707ayqdNwXW8GBs5KhMyX86n
	ni0pivXR/m4+SMhxqSr0eytmb+/bVB9GNKdd1hg1bbbYz8k4ZkRw2xUU
X-Gm-Gg: AZFdTZf/H/HnayrQ7XR0kNEEo8EqbgxNt9+qagCZXP1bPgqSx6Lx1cnvJ98PthiaATT
	2Q0CiAFiSlfXCtq5bEHwzVeW8UyXl9K4I64OJgH0Oc1zLIdHwakYgcZXhjchv2IKEnRbX/KlnDI
	l+c/zPKoq94WuWBGS3MlG+Ba9qyYx0fMl8rkAocJNuAy6BRBlt1SThFo9SHgDTiFW53OVc8HYCg
	SP+K/WmRCdgSVO+Q6zYhkr734pjaUvzzTo4fTDR3+IEQtg+ylmtuT0jmoTd5SV2lWao0DxZyRcR
	T9855bPO3+MIwWh9/qvlmpTgkUSh0BVlFXWeB6QjlAKZ6bJ29cua7eG2MHQ/P6p3U8qgtxqlYh9
	9qjeQBN6KarFUPR3Nmulw13wiKVFmpQ0daMoO90ZCqYGsLSRZDRRePZSMPTgsnqdZHtYP2aptNi
	rRoQ4dipSuDUEysJ2NMA+dF7bnatKie05AFyn6GKlReB3KE6YzEXduKbilicFRfs5RAif0YmbzB
	nCh6uI7YkdGa2flNlU+SDQALQn22Tw12r8GVklWj+AR8Bo5jN8GOiF6560VfQGFXnf8hFPb5ar/
	A6kwEEEyGi+iISCkI82i4yiqH/0uCUOmu4L45v/aEsBgkd2DKT0Y5q+404qj1w+vTPUJHK+Raw0
	YZwXz08KBmvNFsS2rOBbqd1Ywanm2+LobO49U+vH4vuAEAgRAy7hgHVTZDV/FLPnqtEMKiQzDnk
	izJsC5RIOOP+9a9G8PecHzzWoqnJR3TnvL1LD9kTnA6YLcbF3lpSGSnhjsF8mXMz6sQzTEdYPuw
	U0mqQ0p7OKI3lfRDP+W26b2/Cl224067sPFzjTAqvIckl7HUylVj4E/PyqzkkB1FFhAd0GLCEvS
	5eb9cGI8cEo=
X-Received: by 2002:a05:620a:410f:b0:94c:99b8:1d4d with SMTP id af79cd13be357-94f11149d39mr591029085a.14.1797540147049;
        Thu, 17 Dec 2026 12:42:27 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5051:1300:ccc9:a930:d3d0:1d4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm448055785a.39.2026.12.17.12.42.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:42:26 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Herman van Hazendonk <github.com@herrie.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] clk: qcom: gdsc: Use devm_pm_genpd_init()
Date: Thu, 17 Dec 2026 15:42:23 -0500
Message-ID: <20261217204223.54227-3-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217204223.54227-1-jesse.casco@gmail.com>
References: <20261217204223.54227-1-jesse.casco@gmail.com>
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

If gdsc_register() fails, the power domains it has already initialized stay
registered with genpd, while devres frees the regmap they use.
gdsc_unregister() does not help, as it only runs after gdsc_register() has
succeeded.

Use devm_pm_genpd_init() to remove the domains both on probe failure and on
unbind. gdsc_unregister() still runs before that, so it only has to remove
the provider and the subdomain links.

Also remove the links when adding the provider fails, as genpd does not
remove a domain that still has subdomains.

Fixes: 45dd0e55317c ("clk: qcom: Add support for GDSCs")
Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
---
 drivers/clk/qcom/gdsc.c | 27 ++++++++++-----------------
 1 file changed, 10 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/qcom/gdsc.c b/drivers/clk/qcom/gdsc.c
index be9c14eb7..7ccf6fc6f 100644
--- a/drivers/clk/qcom/gdsc.c
+++ b/drivers/clk/qcom/gdsc.c
@@ -426,7 +426,7 @@ static bool gdsc_get_hwmode(struct generic_pm_domain *domain, struct device *dev
 	return !!(val & HW_CONTROL_MASK);
 }
 
-static int gdsc_init(struct gdsc *sc)
+static int gdsc_init(struct device *dev, struct gdsc *sc)
 {
 	u32 mask, val;
 	int on, ret;
@@ -522,7 +522,7 @@ static int gdsc_init(struct gdsc *sc)
 		sc->pd.get_hwmode_dev = gdsc_get_hwmode;
 	}
 
-	ret = pm_genpd_init(&sc->pd, NULL, !on);
+	ret = devm_pm_genpd_init(dev, &sc->pd, NULL, !on);
 	if (ret)
 		goto err_disable_supply;
 
@@ -645,7 +645,7 @@ int gdsc_register(struct gdsc_desc *desc,
 			continue;
 		scs[i]->regmap = regmap;
 		scs[i]->rcdev = rcdev;
-		ret = gdsc_init(scs[i]);
+		ret = gdsc_init(dev, scs[i]);
 		if (ret)
 			return ret;
 		data->domains[i] = &scs[i]->pd;
@@ -666,7 +666,11 @@ int gdsc_register(struct gdsc_desc *desc,
 			goto err_pm_subdomain_remove;
 	}
 
-	return of_genpd_add_provider_onecell(dev->of_node, data);
+	ret = of_genpd_add_provider_onecell(dev->of_node, data);
+	if (ret)
+		goto err_pm_subdomain_remove;
+
+	return 0;
 
 err_pm_subdomain_remove:
 	gdsc_pm_subdomain_remove(desc, i);
@@ -676,19 +680,8 @@ err_pm_subdomain_remove:
 
 void gdsc_unregister(struct gdsc_desc *desc)
 {
-	struct device *dev = desc->dev;
-	struct gdsc **scs = desc->scs;
-	size_t num = desc->num;
-	int i;
-
-	of_genpd_del_provider(dev->of_node);
-	gdsc_pm_subdomain_remove(desc, num);
-
-	for (i = 0; i < num; i++) {
-		if (!scs[i])
-			continue;
-		pm_genpd_remove(&scs[i]->pd);
-	}
+	of_genpd_del_provider(desc->dev->of_node);
+	gdsc_pm_subdomain_remove(desc, desc->num);
 }
 
 /*
-- 
2.56.0

