Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214659;
	b=ZyjWm7hoq8hEagVu+5O5SOO25yGJ9rMk2VW+BT4vRQypBOm967UzjJbJSDSq41Lqjwkg
	 SxxBwSKp+9Asdy8vBAG+kA32bJpEPQ1SKlTOp/QYnm/QJ4rqzwTTiykQaQbAbXDXOhj6Y
	 jBEPH6loAHXIzGAvnry2rEit0nDp4Zw4dZiLMQjPEGFHIqqNgzR8GjCfgosXnMShUpyQX
	 JI8I8vRu9jM6QNlhqFYKT4UXpSQ8140YaFS09iVYAb2KqHMhF+ZoGpV6cUgUJri1RPeU4
	 glrDohTNkXI+fzXyXsoLDW+HmwbUJn3xSB57C12a/8yiNgGYa56dhj6dk8L75fXsi6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=rIPt8Ty5otAYNJSdn8QSh/5AwTlwKIwvY4J1tfhw2Tc=;
	b=QqpuPo5zFkMKSNPLe4NHKgv4ttmBmN2Mn0CT+gnXVsnSGwEFUEWTLOaiFBS1mrd8vVr6
	 UK6RDx8XH1o1Xt8MRSu0k/WtKZ35wYGSJ04/XGdgJdb9H9jTVw/grvSA2aN4sQ4hAh5rn
	 pi6W7xzIvCSbWOKGUhKE+qQ4DJShS03kzfzAhsGNQgQs5e4tu9GiDItlFMcK3gQbS1kkd
	 x2hI8QW40N8jv79PguBHKCO5/GGw0TT6Dt3T8TWqbqAKR4mVqrxPQnLXfXNNGxN6ge1gW
	 bhLBdGj8mRfOsOJhdAcIgr3iSnI8U4t1bizdsJ0qTem08X8lyzcWgufdwCSfL/tF9ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kp542h30;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB90560A2612
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 02:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB90560A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kp542h30
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-4a451915d8aso1722214b6e.2
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 18:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214658; x=1797819458; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rIPt8Ty5otAYNJSdn8QSh/5AwTlwKIwvY4J1tfhw2Tc=;
        b=kp542h30MF88lrF7sUkyo+roLoVX4TZVSIKjqAGqAjTJM1cujnqEfDztli11g5bCug
         Aqrv5tkboBCCVkuABPpbG5rHt7hAbXLEG3VOu8ItMGtN1Z4X344YXzZb2aXgs3m//JE4
         PPoylZ/WcaqhzDZtmjpHzDord30PJhP8cOcmGg3+5dCPnxZsZLuqcQYKW4+v0w+jW4E6
         e40eyXy3QYVDKDa/LpugfdtFXPJUqQSfeDYMNhoc/OnsnXAnO7P4FrMZPhbL1zrnZI9y
         T1KmYj2PSOyLny9tpAriAh3Q0tw6SmVKVvgIoeJ9K+bu0umVBVHE0s3bmFXke8kmRJSR
         bfMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214658; x=1797819458;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rIPt8Ty5otAYNJSdn8QSh/5AwTlwKIwvY4J1tfhw2Tc=;
        b=OpUxkwoFjRW5L+BOOnteseabk8hB3+TEm8Ly0EGOtJlyWcsOmwu2vLL43TDJAKn04q
         /v1qV5VXvdmHOa+tLzpKrYR0p0IMFd/OJhcWVsGhDXiMW06MurwChHQyVIfCnVwNfzCS
         BZPvq+mF3tyViPF2IBSYTTcWWTfnqzArz7Xh3uGxZfGwkxXm7v1o65PAVnsVg5eC/3jS
         r/wABOG1+onMdHhKHWT9KK/oJiKM9wD7QlH2VVfeG9EIwr8UWMMeQlj3ei4o40gN62Gx
         W/dvOmRizWhQqx7e86oN9WBYBHkk2999iTTpBOOWxr/8gmwnIwRQkLiU/JVXJWJrecyH
         JKXQ==
X-Gm-Message-State: APuU4Z+Jbsi8ll5Z5ul8xVFTq4xXUZAbHGv3dHCzLy2/eZPtJB+GqI7V
	BNV7M70CmXTD4kB49s/ybZuxU1vLhXTeJE8lPGyYr48oMYe6BAOcUV71
X-Gm-Gg: AZFdTZcTcODCH7uFzSkzBr6ki29BZiCeYgsrEilkFgOpPJkAAXZfG3fVXvmdpAdcWWW
	ktgFvLcqdk19MaolrKseeGoCtXoWDZceipyGGlWm56Ukr7igmQdvEHjK/zR0M1VfcQGj7yOjptk
	YbHZ/NzPqIX+pGuA1zwVYcN+7NM65q4YY9rz7bLAThYI/p2lKDfp17qZYhdXjPW+YwnFY6LG6T9
	KBiAmaQwe9hiHM40ZbHR/mZSrB6WXdTsFEEcW7KT03laPudlCOmpZT5Rd9Afd4dG8uZyh+gR/h4
	p9v4Y1aP5FJp10brfz5DZq62czMTQMEdnOxa5BTi0tp+gN1ANqv2wL5kcy7zX6GGhw65lLDDVXf
	LRhg6BfToIWGBWqxW+k0rSTuFiJGjoBKnlYmj4f5TaOnosYFEvSuRT8xS/7Q4mDrjK/IUVDLoOT
	D3UiEs8F5LJCO2FpJDuoX4RVFhiFlbEHmpkXZWx3J7T0OPIm5n8daZp3gYcFoOtK0L8pOdOTVHS
	JvN+9MqOUKvodB2v3FmeJo3p7cohumCp2JAw2MWJt0fLJgG56BxbYln8VuP49Yi75SKQxKK1FQK
	XaUPTyXHyMDQidElBhrEih/Im+Nv8kSnwpGUfD+enH+ToXHqqK+B3JEXveWeyr0Evp7gndXQCWj
	F5x4f63kqRgq9PYhMqPvCrG67yR9S/FeUa822ow2Sok8ZFjqjVEmNrPi+JBUiId1Des5aATDikY
	TETG7Kh0PlynXVt1qttboNuqfhABkGr3bhwcdCvVnc4bPJUQ5nwaybAaoFfrBT1uXIRyRTvFRyz
	EE=
X-Received: by 2002:a05:6808:c2fa:b0:578:f283:2471 with SMTP id 5614622812f47-57fedc59be5mr5864441b6e.46.1797214657730;
        Sun, 13 Dec 2026 18:17:37 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:07 -0700
Subject: [PATCH v3 08/19] clk: tegra: Restore the power domain only after a
 prepared increase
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-8-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Ulf Hansson <ulfh@kernel.org>, 
 Dmitry Osipenko <digetx@gmail.com>, linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If PRE was skipped or failed to raise the performance state, ABORT can
still change it. In particular a nested abort can lower the state
reserved for an outstanding rate increase.

Reserve the change in PRE and remember whether the power domain was
raised. Only restore it for the matching abort. Continue to handle
a provider-reported decrease unless an enclosing change owns the state.

Fixes: b1bc04a2ac5b ("clk: tegra: Support runtime PM and power domain")
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Ulf Hansson <ulfh@kernel.org>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/tegra/clk-device.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/tegra/clk-device.c b/drivers/clk/tegra/clk-device.c
index cef0361aaedd..43bfad350306 100644
--- a/drivers/clk/tegra/clk-device.c
+++ b/drivers/clk/tegra/clk-device.c
@@ -21,6 +21,8 @@
 
 struct tegra_clk_device {
 	struct notifier_block clk_nb;
+	struct clk_notifier_guard clk_guard;
+	bool raised_pstate;
 	struct device *dev;
 	struct clk_hw *hw;
 	struct mutex lock;
@@ -70,15 +72,27 @@ static int tegra_clock_change_notify(struct notifier_block *nb,
 	mutex_lock(&clk_dev->lock);
 	switch (msg) {
 	case PRE_RATE_CHANGE:
-		if (cnd->new_rate > cnd->old_rate)
+		if (!clk_notifier_prepare(&clk_dev->clk_guard, cnd)) {
+			err = -EBUSY;
+			break;
+		}
+		clk_dev->raised_pstate = cnd->new_rate > cnd->old_rate;
+		if (clk_dev->raised_pstate) {
 			err = tegra_clock_set_pd_state(clk_dev, cnd->new_rate);
+			if (err)
+				clk_notifier_complete(&clk_dev->clk_guard, cnd);
+		}
 		break;
 
 	case ABORT_RATE_CHANGE:
-		err = tegra_clock_set_pd_state(clk_dev, cnd->old_rate);
+		if (clk_notifier_complete(&clk_dev->clk_guard, cnd) && clk_dev->raised_pstate)
+			err = tegra_clock_set_pd_state(clk_dev, cnd->old_rate);
 		break;
 
 	case POST_RATE_CHANGE:
+		clk_notifier_complete(&clk_dev->clk_guard, cnd);
+		if (clk_notifier_is_prepared(&clk_dev->clk_guard, cnd))
+			break;
 		if (cnd->new_rate < cnd->old_rate)
 			err = tegra_clock_set_pd_state(clk_dev, cnd->new_rate);
 		break;

-- 
2.53.0

