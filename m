Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383555;
	b=PCSbPzMmPjPSOJL4f03BtWUI+y8mwcfBQtEiZaCvR7ks37f9Ef+iPRvxP+N95lpwhuUz
	 sbFvic26qduiUZ0Dg+Ciar0sMXAvRtU22RQ2lQvGXr88TseVMFu6GTYWa1aEvAh+jEhmQ
	 nIWASghdMEjIejo/cWoxCClBvgwgM8CRhmazvSScdgTEIBeargzQ0LzJbJIQW/zhNVtPx
	 /uwAvdOsUbCPXZ00HF8nskVO6ge+xUYONp2K5fg5oIapsEE216uXcGJ/wXFBxignlnpKt
	 A7lmcd4WUxVAoqYNv1No/a/UjI97P94T2k+JycQXKHdqYKqKBBf/4oDypGlh51uUOLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
	b=4JFkwNrE5BiJrzqxtfsbIjv47mN6cRhbsWE+6o1u4Q8wIWqApZFo8ZeuCWO4S5qn5k0C
	 dpgcSCR3FVQMC86NjIYBev8Zshj79Y3Sh5NwJgguNvWMc4vtDGtpbLLUciX/r5dsI49/J
	 +7YwibD3uHYfUqxrjb6WAa0Jg6RtzduZ/iKm27XMKAWUupgjZ1tjW/V5Ul5lb2yFFeg67
	 kqFKHFEeGN05W8YbtwVrAMtohUKMvwvoAG0CU1vCrW7y6k6ONFO2bLtOinu9WRnxOws6c
	 YZL/gKyNEpKj7Q/dWED7PiO/TYyHtioIeLlgwW3fNEM3i671VNlf9HZ8CL3BbzyvkdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x4phbtHo;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1494606A331
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1494606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x4phbtHo
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4a85c656c58so861886fac.3
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383554; x=1797988354; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
        b=x4phbtHo3rCg/nlTqNpb6Co8XXnb3TpduBrcjOme91uqxKO1exXBmUIAtV0i4fbD64
         ttDiDzD1Cg5jcMSNYqQIBqWdF1nf6uIHkN9mJnk/b8DqmefwKnFwlJcZERg0iDbwNTGj
         cmEk3Pwmvakwx1PSWFAJZ7yOkx7A38lahxkBUSH2Mljl8qJ4ZUnsfnHr2+g1HwT1N+6K
         ujakbSvYgw7k2Idg0QeNHhsYsDkNjOLFKPe+9mA6nk7dbdmCRD9fZG5hMgytyv/qgZqq
         Ol2TOt0SMhzz4PWiuUgZUfUi/oZSbzJhd9D+gn435pikI49Cl/5qQXP2NdgP7KMrSjV5
         1wEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383554; x=1797988354;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
        b=Bwo5xOLlCQwWwck6+I11Zoaej39L12aHsuXDdlJQsjx7JDKwDiuAPV6nDa14FF5zyc
         EvaFR4M1tOaZf2uzQHcIRWCtQrHWD/eMwz0b4XI0kKQYRP7frrIcI6rPfkhDyZrELpLC
         pJRUt03MiJw7pNkGcX1lw27TedtGx1R35TqALFnsJEN6+8fbpNHnP/jeGutgyWSS2SWv
         AePJ3bmwKiEZpumFA6cBl+qRoD7WDu1FjNEfxZTExmSrHPk1riAjAWic13zvA9P1cuX/
         bVQoqY5kz+gPSBXlmqpxx6uhfBsjXC9elEHYBJiinxii9n6lFcTf8GwOSXHAv1N7lAqF
         JRbg==
X-Gm-Message-State: AB4q+uGwpEq3FaKkgnxao1aqYKaHosuyE8WLJLt7b+ygQUrudO9XSANR
	BVmk2x5ypNkoGcDIg2BIRz2Zzcj+gylnpORMTdJBhjC2dmzUkqp4h20P
X-Gm-Gg: AZFdTZdBLvrQ6MduSTZMh5qwvi7Qn3BXknSQBpKlY+4VqwyRW+x5DfIK07VkpVYiNNC
	BdTYdBrf5LSraP3CVlzAqWwHkVLAr1I+ylSaW8bwU59/L1RiB6l5YyXPWzI3UcBuuZOKOkCsDEf
	JwcfTXOn0C04rwRJgWlKT9eKl4PdskQLxQvx3FeZpke4RAhzgdePc7cqOGcM0uEYrIfqP7OXUiT
	XSrg/2mJ0NUx8w0RjJhPbztFdlZAKduky+6slrt3Z6GBPvOsIjzvinADYC7CtGQEH0mWm5/Vi8e
	O5AN6CobWVzkuq9a2+L1CkpOP0SZFBPfh9HNbxoiF1ayn9ankQ2cxlkaXJLMlmz/lh7PQ35x/vc
	zDgom+cD5nWc2fJXhBb7JHiZuGLASvwTHbKGO6SjVBQdFt8AJMOu4KKWeigDOjl6CBgbsdrSLxa
	0SZ8lS6gwDsPdiXw+Xw+P1RYzJjI1ngs4emh4JJtq+pXiGzXdE+LDf5QDcVPs4RMP+qUdWJ8eKM
	4DtcYgcoY/ULlIcHWBxSaTNgUrrFZmk8AZ+Xa3wVc392AIwltAf9MDIqtnqk72WGFPB6qBwGJgP
	obJGnnyBrZ1B1XYdWNJLxqm7K6plyIKLMg7mI8SYeg9mIU5JuMyBwFIoAo4KA5EIcczWbn5Z+1B
	50b9ES1z/d3zsgXElEgO+lpIXgPZId+h3FMq41vMlNIBGY1d7P14Yz8B9CMcPs2pJaYL4nXuks/
	cEkizy5jSlwVJMdGVJpTJDBEQXBlp7yUGbsbnB6fosInUTavS157h/L7XhY3REes22gsThqBgx/
	R0=
X-Received: by 2002:a05:6871:5293:b0:4b7:1343:cf37 with SMTP id 586e51a60fabf-508c217e880mr1368926fac.18.1797383553763;
        Tue, 15 Dec 2026 17:12:33 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:32 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:15 -0700
Subject: [PATCH v4 04/20] soc/tegra: pmc: unlock only for a prepared PCLK
 change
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-4-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If an earlier notifier vetoes a PCLK change, the PMC receives ABORT
without having taken powergates_lock. Unlocking it can release a mutex
owned by another task. A nested change must not release the lock held
for its caller either.

Reserve the change before locking and only unlock on its matching
completion. Keep the rate cache up to date under the same mutex when
the provider reports a reparent without a preceding PRE.

Fixes: e57a243f5d89 ("soc/tegra: pmc: Query PCLK clock rate at probe time")
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/soc/tegra/pmc.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/tegra/pmc.c b/drivers/soc/tegra/pmc.c
index 721e9596b07d..87f2ca6cb720 100644
--- a/drivers/soc/tegra/pmc.c
+++ b/drivers/soc/tegra/pmc.c
@@ -451,6 +451,7 @@ struct tegra_pmc_soc {
  * @domain: IRQ domain provided by the PMC
  * @irq: chip implementation for the IRQ domain
  * @clk_nb: pclk clock changes handler
+ * @clk_guard: identifies the clock change holding powergates_lock
  * @core_domain_state_synced: flag marking the core domain's state as synced
  * @wake_type_level_map: Bitmap indicating level type for non-dual edge wakes
  * @wake_type_dual_edge_map: Bitmap indicating if a wake is dual-edge or not
@@ -499,6 +500,7 @@ struct tegra_pmc {
 	struct irq_chip irq;
 
 	struct notifier_block clk_nb;
+	struct clk_notifier_guard clk_guard;
 
 	bool core_domain_state_synced;
 
@@ -2593,15 +2595,25 @@ static int tegra_pmc_clk_notify_cb(struct notifier_block *nb,
 
 	switch (action) {
 	case PRE_RATE_CHANGE:
+		if (!clk_notifier_prepare(&pmc->clk_guard, data))
+			return NOTIFY_BAD;
+
 		mutex_lock(&pmc->powergates_lock);
 		break;
 
 	case POST_RATE_CHANGE:
+		/* A provider can also report a reparent without a PRE. */
+		if (!clk_notifier_is_prepared(&pmc->clk_guard, data)) {
+			guard(mutex)(&pmc->powergates_lock);
+			pmc->rate = data->new_rate;
+			break;
+		}
 		pmc->rate = data->new_rate;
 		fallthrough;
 
 	case ABORT_RATE_CHANGE:
-		mutex_unlock(&pmc->powergates_lock);
+		if (clk_notifier_complete(&pmc->clk_guard, data))
+			mutex_unlock(&pmc->powergates_lock);
 		break;
 
 	default:

-- 
2.53.0

