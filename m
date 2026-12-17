Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540147;
	b=vRwVcP/fKfc1c2FxEIbAD1ZRNnl8eCMRKJ5d/2PeVYs7cClzpSpkQhZsFwg+drlLho7J
	 gQxkxlwOmm57JLlygo3t7bM0xeOi1TLKP8LHlu7RPETy+7z4KbA60NftUCXj1pbeUUunk
	 77FRTSstX/TR2O/PEkvGXvayK0Asd+pwFgmOQPJXjnUFG2oWkRYrkKeFORbB8Ns4bK6KK
	 3AgMagswp4rQfx9qgkQ/mR6EcPSk/aZMO7PreQXTXFD/UMqE+nU+lLANiOcnkzodlZ9oI
	 7zNq9Wk1CfdLtWHQ1/Itvgy7wsEmAX6TXZtPd5IreLpd70H6CkIutp1bbAEM/Ld6ZCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BGPGqOs1zzn0+2uuLooARem1r9tIv3v16Sgk4EZRVWs=;
	b=F+WJhrxwj4d8RvLHWXPR8uT15rFw2nkuFJ4saWjPXY6hlwKCSHCm1XG9z0wRb6CCF/bh
	 3netLCa7i0Adygyv69eQctP221mdDNkAATmlKOX9VAnODxCjt0HGa8QXVgVmz4s3QUOtw
	 sCoGsuOKnuLOFlVYnLz6edR3uTFtDk8FBDJPBLz8nL/XIQtLf1Ja/Fr2Mywm8FrwgNq9e
	 RokuvqcLGVXtAqg2EEUnMc3fHfViIYE0c/gnLxq3oByT1sVhT5GZq8AVwe3oRYrN8NbgA
	 oHVq4gG5xqfgSBJbQXAu1MxOUH+8rElBI/wbZoipjm/0kkeL1uWJeC+n7lloigWc4lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IO2lLCXF;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB8C606A31D
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 20:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FB8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IO2lLCXF
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94c9138f7edso132583585a.1
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 12:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540146; x=1798144946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BGPGqOs1zzn0+2uuLooARem1r9tIv3v16Sgk4EZRVWs=;
        b=IO2lLCXFabn7h8JkAugcNeXExDLg9IUlbohCVTQZwU46zzpj2rVc6z50hcVwX8mzsL
         28rcOamvhwi5BU3yG27oaR98lbpVNSpvGJDQ+Z7pYNvRu+1dXRbw6DpeIGsT8Nxz11JD
         62yUUMOd07JhEIQpFbhxho3BlIXsWIfXr6cheqt9YTq+4IMdYIQ6eaTeoBC6WrDAzPTy
         G1MLUW1SYE/kXt+uXIV9NYcbbFXEyZoGVTHUbq/pzE2TIvNQdmCRv7ke5HPv8Czzfzhi
         Q9bieZcerH3uavgTTzdz+Ujg++/1EgjOcf6sBB5QPfbsVFXsk2VbkK0XrWh4/rIvPiG0
         Vz5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540146; x=1798144946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BGPGqOs1zzn0+2uuLooARem1r9tIv3v16Sgk4EZRVWs=;
        b=PFaVMqrpsrxrBw1OWAjKHdtc9MXyaylS3R+Oon1CkTaB1WymnsSWcYe87xHPGmVYyS
         OFCL+hurjMVOT/ikAjvM+iKABwdNKWmqh0jM2vQ9cn+fj6GimK39PQe/8exevn1u/bL7
         rif+bic4XPyFhbN0IFa4EIfcJCXLIw/U6UUovZAVdxNcoTa1V1fw/hBS6dVyeu5cdUT1
         EVKJb7QFiN8V81rxnwg8nzaiPIL6VYrN01oZICYZQ6p5DdyogRa9ALvuBVvBqy+wani/
         8BZod+wT0pvN4Qkkwf/ItN+/SjfU1wRtPTMgFw6PJDKSO8wGNoU++WiripvRZeaV5Oe/
         1SAA==
X-Forwarded-Encrypted: i=1; AL+hErHUh369ybNCE1FWj0maT+SUmPVz48h29FV0Brs1aqQ0UQNPFQ8zxPA5zMq7qtI6bZtnPSc5ZLQrdcA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbNDJfzCCvpVMyysY0sesv02KAXP1v8pn7JHzkoUbQYY3ypGfO
	PUD7PC3LYFaxj6S15BDs7TMgy2c4wuL3jahCDCiBDpRyg3sKmy9ePKwo
X-Gm-Gg: AZFdTZdEhXC4dKHI0MqdKYvIr3hWNRvZ19gBF43QbIZqpdNU7fyw0yuOaI8pXf4Nh4z
	jLmJn4kXjPVBnQxF+kHERB6H7SdP+Xu9bX+aSjuBmXnznnUwtLrpumxneXazsmVy/09H4OTP3W9
	wnkmG2x3DtDMfUtaPIhPPQn56kRuiIVvrY1laG1JyMfS18pFevMhPiIWf7UGH1U3SFf00ZZkNKW
	W705SJIG+O5Z5WItS8YXzhWN9Bunce0MuR0Wj2dQOejimwOC0mi2Phtpkl10l3+7owpRd62AJX/
	Tx2OP0nETtgpaXWHU+ncp8YhX7nULJkgmup5Obw1CTMRIlN8JoMH2PL62cQ5pZiswy4/ns5p/uG
	u85Py72r2/jfF/Lvn/rPvIyCsEaXDXhrH7MwsWH4iZOjjXeblY77cO/pjULZWUIG3bvUMKnifyW
	3b2KmFY/78NUarZw1FVsqyKl8rY4iCD7OlfA8ovowXDdLaRfNw1hCrJCtsHRShvc1leKNF+97Dd
	UMLZzRDXO5OkZ9YqCXTNUddY87VUwYGsPwXpO4k9I9m9Xawn1qSPN8rrOqhk5htnRCvWhJiy7Lh
	YRfS/VssBcUq6aWfg96Xt863reXJaoBaT/ejPjQzDhtbQuz1mUXdwbtvzIrhAhmlSdgquSXOAby
	kgizyxc/qwBefzo8I63Nd+1h6iBbnXDsWmK3fj6iF9Gl0fhijycgwM6phWFA5NywFBdt3QJn1hT
	1EG5WtMLKFil3Njv+EvLMYmKbenyfXwasA0/PXeSGKoIHK19D7g8dAoTZFxhfYemy0QK9n9T8P3
	zhYnDeNs7m4bqUTlqKP5JnLt+ITfiT7agwzTfxBxwQn/2A4hpU/9Dnqy0v3fSNAZg8vlcKwx9yt
	anoRL9FI5q0=
X-Received: by 2002:a05:620a:6589:b0:94b:8a9:7aba with SMTP id af79cd13be357-94f1162180cmr367279185a.33.1797540146191;
        Thu, 17 Dec 2026 12:42:26 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5051:1300:ccc9:a930:d3d0:1d4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm448055785a.39.2026.12.17.12.42.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:42:25 -0800 (PST)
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
Subject: [PATCH v2 1/2] pmdomain: core: Add devm_pm_genpd_init()
Date: Thu, 17 Dec 2026 15:42:22 -0500
Message-ID: <20261217204223.54227-2-jesse.casco@gmail.com>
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

Drivers that register several PM domains have to call pm_genpd_remove() on
each of them when probe fails, and again on unbind. Add a resource-managed
variant of pm_genpd_init() to take care of both.

Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
---
 drivers/pmdomain/core.c   | 31 +++++++++++++++++++++++++++++++
 include/linux/pm_domain.h |  9 +++++++++
 2 files changed, 40 insertions(+)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index 467d6e6e3..5a0d168f8 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -2660,6 +2660,37 @@ int pm_genpd_remove(struct generic_pm_domain *genpd)
 }
 EXPORT_SYMBOL_GPL(pm_genpd_remove);
 
+static void devm_pm_genpd_remove(void *genpd)
+{
+	pm_genpd_remove(genpd);
+}
+
+/**
+ * devm_pm_genpd_init - Resource-managed pm_genpd_init()
+ * @dev: Device that owns the PM domain.
+ * @genpd: PM domain object to initialize.
+ * @gov: PM domain governor to associate with the domain (may be NULL).
+ * @is_off: Initial value of the domain's power_is_off field.
+ *
+ * The PM domain is removed with pm_genpd_remove() when @dev is unbound from
+ * its driver. By then the associated provider must have been removed, and the
+ * PM domain must have no subdomains and no devices attached.
+ *
+ * Returns 0 on successful initialization, else a negative error code.
+ */
+int devm_pm_genpd_init(struct device *dev, struct generic_pm_domain *genpd,
+		       struct dev_power_governor *gov, bool is_off)
+{
+	int ret;
+
+	ret = pm_genpd_init(genpd, gov, is_off);
+	if (ret)
+		return ret;
+
+	return devm_add_action_or_reset(dev, devm_pm_genpd_remove, genpd);
+}
+EXPORT_SYMBOL_GPL(devm_pm_genpd_init);
+
 #ifdef CONFIG_PM_GENERIC_DOMAINS_OF
 
 /*
diff --git a/include/linux/pm_domain.h b/include/linux/pm_domain.h
index 0f2a9bf48..8e9f065b1 100644
--- a/include/linux/pm_domain.h
+++ b/include/linux/pm_domain.h
@@ -326,6 +326,8 @@ int pm_genpd_remove_subdomain(struct generic_pm_domain *genpd,
 int pm_genpd_init(struct generic_pm_domain *genpd,
 		  struct dev_power_governor *gov, bool is_off);
 int pm_genpd_remove(struct generic_pm_domain *genpd);
+int devm_pm_genpd_init(struct device *dev, struct generic_pm_domain *genpd,
+		       struct dev_power_governor *gov, bool is_off);
 void pm_genpd_inc_rejected(struct generic_pm_domain *genpd,
 			   unsigned int state_idx);
 struct device *dev_to_genpd_dev(struct device *dev);
@@ -379,6 +381,13 @@ static inline int pm_genpd_remove(struct generic_pm_domain *genpd)
 {
 	return -EOPNOTSUPP;
 }
+static inline int devm_pm_genpd_init(struct device *dev,
+				     struct generic_pm_domain *genpd,
+				     struct dev_power_governor *gov,
+				     bool is_off)
+{
+	return -EOPNOTSUPP;
+}
 
 static inline void pm_genpd_inc_rejected(struct generic_pm_domain *genpd,
 					 unsigned int state_idx)
-- 
2.56.0

