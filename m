Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214649;
	b=yweKqi6FK/HC+DfOki5+3TVXrk0FAodPVZQRoipau1Z5chQuuUxkqyweSTOsMX1G6WyK
	 QW4JfiZnQF8cTRPKXpXwFS7+afZmzy1QNAIhYcwVOp6nNT/NOMwFSyBqlIXZa+VZMBGgO
	 V3Vuy6ZpR13obL3EzPkUYSpcNNoPLIhAGXXcED1AVZQgnfu/Wssr70MCyIYoLZITXEGd1
	 qvzTNAKYI0jFcpY7os5pQd/X+z+d8BZL4OG7cW3OyOhyqreQkitYKPX/w+OZqqBJQc0Zl
	 VwW/zfklKwNEI1ZJhh5lb5TDpuATKECPG4rzfQsOZIYbUGfTskyZITjJLT5fwKjp8hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
	b=wrUcLcYoxcbzr9KUJ2SECvSptMgxyGEZSbM/hzSpEuOTKi9oubg8FoAJ+df243pf5VQy
	 reK/GFFK3Z0Q5UCQ+/kZ/B8xteFhWYoo2XTKHq1oUaEU5SvhkAdRqZg23WZKj4zfyQiy3
	 +W3Ki1QaOy07qWYAWDJ4AFdWgYirM7lKREHYh6fOkAvj79A2CKLbmdq0l4ZtDxlqvSs0p
	 wL6dbukchqL4XSnBKx+6gfyOdYdHaUlVWb9IfCs+BLkdAPZ9RIT3o9YltedYBnoWp13OX
	 80iD0ku38rE1Cp56m8a/yHFQUBqCbEn07sx4zQgoLxHvrx/WCp4wGY1zWqt7i/B8YdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wgzYoLsK;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA384606A69C
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 02:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA384606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wgzYoLsK
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4af173320f9so1677187b6e.2
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 18:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214648; x=1797819448; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
        b=wgzYoLsKMU5svQKz+he87yB/uZ5vTVaP3Fngv4wGRUM10g2cUIpPs9yS0j3XeljrzF
         hmq+PxJGkRLrHLP9m+Fs6bAs3wgd/EI1JldNtcORZaZWP3VUf28lGv7Z061CLhzuN0Jy
         AmoS5U650nmADpiZjyGmbjon91QWVbDZfxtNdmgqar1GmPsxYqnxvS3oI/fnm0iq9ioJ
         WaR5xXf+B1p8m2LCXKV/mMYj8AkvJ3e4wBHgON03LlXx9wqm0JduUW4EQYUVQ6znAALD
         urWCRoSV+WFuCDnqSvxeklmz8PnwpSNYbwci5okoA7nowgrul7C2fOZpecIdH1mx0RVW
         Ou8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214648; x=1797819448;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
        b=hXXe/YLxdLkqkEZbX2Qp39SNClTW99ksr10BIjWvCsLhd73Pync8925LJBDhf3dXxh
         66CV5sq8qGk6lMNv/9w2IF0TOKwXNCvrdC7HvR3jUMgvIB9lyDWkbYeetvzK25jLzz4R
         IJTyJnL0r36pAxk3N3kWtBcos0zjvKNHmmA87MPs8g605Cyc/sktw1mUyRMuHCmulQfU
         kqmfAnnYfrQhj3KOpRBbEkXR0Bfs56Vqoqmx5jH3P4Zy0wj3Hh/7otd9JgTaH1BMONBf
         PR/bgxZcLGzS6jXcpFSEcEEGf5XCedahM3Rg1eyYcq0i99S4mZEII074S39CgSJ7Jtpv
         Zqiw==
X-Gm-Message-State: APuU4Z9M+P4c7mMGIRK9mvigijDLbsfJlIDoS2HJsEXkrcNK3z21Vnhi
	yKvRLZg+kpaitIE/vWcjlzzTwL6b4f6V3wegcyh5qD8nwscdf2dUMzXn
X-Gm-Gg: AZFdTZfFT9F/XaoljsgmAxZu7qTuW3pEQOSyoLETBFu/0HQ0JIxmzgNAatqxGNUGobU
	KZxH5pyPIyNlevmnuTnd3g3GRgiDB5wW6S3fA7WNJuxtw+eXDPoQoUMWRegEc8Zin4g8Swp+I36
	kpP2CfwqdXH5dJAY2wEzhmDjpU37cVD3j6ednWMQAi+Sw5NYCC2WitFhld8wiVkBPWhgWIE6MJU
	JAtNBpG3XqMWY6kfffYCqdgjh2we4ypCC9xpi/lIG4ig//n6vgkgNZkgMNYZNLvs3BlrWSeEWCM
	0xCmtYyO6DUevjkpDaHe64IaM+Z5wadJKeSvxHj8wpjwRGgwEmhhtheXOkbJE20On5nnybj3oWm
	18+hCB2aYZfDpRJ3AR4P/1pLoGBOnBag/0N7C+NULtzjm5WVPSNfPCWiya5A7StnkZOF3T3RIN4
	THoMyj/6C6OImYdS1R/LUhCFR69v1o+7lNY4PRTlM520cC/FdJ40pzvn3Is428bvO+8q3qwFQNf
	SR/bFaWbVjeHPAkBJj5VmOHMFqhZoH2mS2oAkMwPw0g9CVF/BN6w8LzoDZh1B64mPSPB4YLS+FT
	VkNyOpvPSaVZM3/7mxr2I447RixekQEJIjn/Jeq308RHZ4+O3QjZ+0QNWuUTWQP9fSC2xP6Sbkh
	oCALnA6Md2l7O6F9RKloaTr9kpl+j0stRPyG9FlBGhospBH8CU6PMuHMQAKBRi9yuXh+8pxrA9b
	SEEYo72ArUqH1fMtPttWmwddR6WOP00uzyKSyku7yAFPMpiBMcb5NIsnBx7szj6IP6LUW5xE7Z+
	6uW7tDnXf8r466Zde9xN7A6
X-Received: by 2002:a05:6808:6904:b0:567:e716:dd53 with SMTP id 5614622812f47-57fedc8257cmr6296789b6e.46.1797214647826;
        Sun, 13 Dec 2026 18:17:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:00 -0700
Subject: [PATCH v3 01/19] clk: tegra: do not stop clock change completion
 notifications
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-1-c1028917ac0d@gmail.com>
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

If setting the power domain performance state fails after a clock
change is committed or aborted, later notifiers on the same clock
can miss their completion event. In particular, a consumer that
prepared for a rate increase can be left waiting for its abort.

Only PRE_RATE_CHANGE can veto a change. Keep returning the OPP error
there. Report a failed POST or ABORT update on the clock device and
let the notifier chain continue.

Fixes: b1bc04a2ac5b ("clk: tegra: Support runtime PM and power domain")
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Ulf Hansson <ulfh@kernel.org>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/tegra/clk-device.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/tegra/clk-device.c b/drivers/clk/tegra/clk-device.c
index 0183b1547f13..cef0361aaedd 100644
--- a/drivers/clk/tegra/clk-device.c
+++ b/drivers/clk/tegra/clk-device.c
@@ -88,7 +88,15 @@ static int tegra_clock_change_notify(struct notifier_block *nb,
 	}
 	mutex_unlock(&clk_dev->lock);
 
-	return notifier_from_errno(err);
+	if (msg == PRE_RATE_CHANGE)
+		return notifier_from_errno(err);
+
+	if (err)
+		dev_err_ratelimited(clk_dev->dev,
+				    "failed to set performance state after clock change: %d\n",
+				    err);
+
+	return NOTIFY_OK;
 }
 
 static int tegra_clock_sync_pd_state(struct tegra_clk_device *clk_dev)

-- 
2.53.0

