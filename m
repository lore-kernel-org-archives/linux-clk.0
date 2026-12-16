Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383561;
	b=AHSR0AW8POehwtdGOxs2Q1CSf8Glh7ZRFFXW0Qoh3TM9BNWqzstsdSuygmOjD7Gmdo+c
	 WKIw98bG5K83I3GzZJhGWG4GLJDp5iWNc0qbaavereHB4s3hpHwU6HLWbxHUqL2TxsCqG
	 d17Mg6fijP1poXsGjuPOVOmiHUPWaYN7kHnRApuZJ3AzKqfO0l+Ysl2j8TmiSPgErrjtX
	 a3U9/WLqfDvAzS9axp0L12W8Udkn12jsqsghR8HCJB34pFh1OU+f5sO0li/OuhkeZ2wIh
	 kHV67mHvSdLhn9Hxzy8q9huqGEQ/htCWUpEo7L7ZFBYfi2lsQl3IXedbLO4rS9MTaQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=rIPt8Ty5otAYNJSdn8QSh/5AwTlwKIwvY4J1tfhw2Tc=;
	b=byLHttWsArITMOto5Ww2evcvBPH2q68JdUhI0kcT9FtHLLLxby4fBW1uqjxQClDEdVsw
	 maTEl3imFnesOZ1qq4V5LTwOH1NUhdcqfOk6d8yymk+y+2/ozvyhA53z7+QPqIf80d3SU
	 0/52qnZr+cqdYdyceawwkN6vB838ZjiQL8hygIAnusir1/pQM3f6BjHc3aVOc0NT7ubob
	 atm8DW8Lv8nYmGyEQyAxgXLDES4fipzSlgYlWa6VfUNYwFEZyXTuaUh2b82xx3IV1UZq0
	 2dB+idX3O07AcU0t6s4dxJHVkppOdKUUuTMSISweqagctvmxUYkdLw0+GSSOa94aE0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rhsahe1z;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755CF606A31D
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 755CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rhsahe1z
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-490d838b425so835184fac.3
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383560; x=1797988360; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rIPt8Ty5otAYNJSdn8QSh/5AwTlwKIwvY4J1tfhw2Tc=;
        b=rhsahe1zvIxx8o+EPbwkLHlw4Iu2h5a1GgAAGIIJhxA0EFMZDBBq0+llgaXHM3Uk7K
         EpCUOjsCxTecf1f5bDV9qBlA1CTcsiUgFT8dCfsgZ33ZkzyUhRXctpzgkyML2oKyVgw8
         5bhGQ9MLiNBXP2Li1xu8uZmh7kUrZUc6Msmku2Q/zxVAKqjfJRO/Vhlf9owVWAwTTUon
         JVc5TEXLikxAW1M47MNTk41oQLaWqeoIOJrXRZMC7bfX5LE51U/7jAReTSnctPk9R/OZ
         JZ3eOr7otjMPnxwvhZmN3EromqB1cEIT/FBa+ut1UUYQqC+8MJV/rOwmr3I89EkB88yR
         856Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383560; x=1797988360;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rIPt8Ty5otAYNJSdn8QSh/5AwTlwKIwvY4J1tfhw2Tc=;
        b=Vk3vh1o6udemG/MiHaKSLNhZW4Uzii2fgaVnV7aCBiAOzLlnSzb9rGPJPuypiuo8kf
         WJVsJpccax5iSCsBrUY6TRoIqLWHIVBacrKHyGVFfMcmH666Bq2FXcu8T+VSNu9rRKoi
         m2difB0vgGfgF4/VzlyoDhlPVPEJrkWMgUeW9JxLbLRLmqg2o7UxCGevmmFV1HACrkGI
         KlPUKz9/h1q8RBPB+QMyGkbOF5IVaVmPRSgvacnrewLAuS2kBvP3MqVzmuun2Peiopw+
         n1rlq/h5pXR+DYM/0NIVmsas4R8EKOtQmvXZjZdF9ZDdTimQrGRP3MjJKUNtiK+vNfgf
         eCLg==
X-Gm-Message-State: AB4q+uF8H1hF9ILPMr8MZGBXMsGKkYkhkw1JufLsCQh3RVqYvKwF1x1Q
	Ap/Ye5xWtoJBYMZtEzh98MvJUY/PEP6qdyPKaap4WJi0RDpUKQwWLDeL
X-Gm-Gg: AZFdTZdK7ggh9KGBEMMD2vUXM4mdEw7UWRmIGoehoh/BUF9PITzIDKxOGseXQVzNuQJ
	1nuaWpiWOcuql26MVvkIhg0hKSUQ98/tHlvOP7DachzgaQZQcyJ6qkgPqmMRcfJAAfhxn3PEuUe
	fHjn+hRldHx8960ZMvOmbARIJy7exqtWk8gIxOOafo1mQgc4Gf9ZPLDz6KjrrKDb5O7itFoI8gd
	lyr4PxHSt978MMgHwmrbm5Qa54RQlnvVhXANA85daH/K5nqVFRJFpVJMp7EoA6dEnaYaZZlMVsM
	1yTxNnRPjLiYVDxZISZXS2nTfPZ9sGoy88MCFstQQH0YOk21mPVbtW7cjKs8oFTY3TQyR22FRTw
	AGX2SGe8LODlgAzNy3A07F4Kul507sJaEWpGVuEKc8GLYj3P4zSbCROq6aQXqkGjSPh1HJayB9s
	M0+bRb3W71232811rgaTmcv8DXGOcIsc+LTl5VU3AMAn3/OC9FpOugbVMJzUiKBkUhG3oEYk1yq
	5grR2vvOwc4LCl+T4sS9V2BQbspUCRoPBjpFsfockG8gkKK8CcrXJ7jTrh/FWMxPLP8Nb8wpjSZ
	XrnE+DPPQR7yzP5t8t2pk8TWHgV35yqsYk3IyaTusHSBt0BbSTfC2BnmvnKLpEhHRAe5zukcvL3
	WeYE4E32SomNZvTTuXW2ZsE1WAVp1cmKTGH72+irASS0qk4tgjKEdvAjPBadL+kOFMnn3mexQl6
	OKo6M5xra3j0f4FaqQLPzs7ZHxsDF/ZmEoaqWNl343z4FClmMZENqJAQcwhEbxJXzInGY2WL3bE
	6A=
X-Received: by 2002:a05:6871:e7c5:b0:475:a1ec:961e with SMTP id 586e51a60fabf-50922f1cdaemr767635fac.32.1797383560501;
        Tue, 15 Dec 2026 17:12:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:19 -0700
Subject: [PATCH v4 08/20] clk: tegra: Restore the power domain only after a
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-8-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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

