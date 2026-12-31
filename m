Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678446;
	b=EIU+9JRpfkLbosWZQhYwfKLqxmC6fqCONtBNViMFsjqFnajJbtQ7sdKHmdZEIYqOnZRw
	 vxwrijNeXIefWbHhNTDbag6bnWv9BFG3x+FRfeMMCJZ69diy9jdUMjW10dsRKVXiEyGsy
	 epj+WyRAVV3cN5jPoRV99MaQCwgJHMMxdend+FWetsfg+ipz6G+W7tYECkuisDHPOHM5+
	 gcSagn1jjsWYA4Ihyd6GUaseaPjnV+WHxkwPrmZYSZkjwlnvi40zgwTYw6MO0ZaVWfnft
	 FULApAhaKUsklVKPvtIGzFuR9c9ih0XLQl5/f4uXjzYpzT7ixnjHGLAsNtJcuvm68dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Pmm211OHvNhL13kNHlLDwPFFCzKqf7hy7YYoTsvTJ3A=;
	b=zN+LPAZ0+Qubdrk/AC2VuWTXAwWBPyYy6osgrXs/tj5BzRxN3A9bhWdG0i8JUewmR+Q+
	 cB6rRTFSI9GLPXsfLXE/7bUr78Cy13L2z6aLuMZM6EnusIrcirTjO2sn7ybOUkXYxwa5E
	 Dq3ie6NbsZs2EV0+bTX0CPtUeLEEwgUeUhrpzCQ9GITQQx4ZCXbPjAiupZ+RmJyd236Wy
	 eu8rqcbCeNu3Uu+696cR3bQiXPIVisI5eRAvKOyNM65xQZs1415duqd++TfC4YrgP+LOu
	 ycjpeF6vvcMuxhLpZ1KcLoQtpaWZqOkeEAQijXZgvRMJW84/GMZJ0cgJdPfcZ3JLfDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1lBQLn2;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F8A606A690
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 00:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14F8A606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1lBQLn2
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86662cef137so3954088a34.0
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 16:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678445; x=1799283245; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pmm211OHvNhL13kNHlLDwPFFCzKqf7hy7YYoTsvTJ3A=;
        b=l1lBQLn2euwhg3O5TKepF76ny9crR7gEvPeQ8CnWthQFMdvLkE4ZtbpTztkDLo8T8f
         S+QQDrgPEXUFXbTOvkSAMRXOxtZ5YGi0nF18T5j7dsb/v6Z0aPTXoYf83oNxT1YLPuOI
         8E2Zn53l+O77o33nMlB6jyx+ayXKj1sPD1MP2BtXbEM96E3zMbUZCN95fXDqh8W1Iq7e
         lAcsIxHvIdpXMYhmGhYC1wT0KivksKOIhZz3YAeEw4rX2eSvxSC2gxPVTsup6W4g6Ln7
         0XIgHLUY5MK3LJW/yA6MPV2aZIO9TczB+fUoeslgxk93Ns9/sOYqOBxRpJ8JCPc0emja
         OSKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678445; x=1799283245;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pmm211OHvNhL13kNHlLDwPFFCzKqf7hy7YYoTsvTJ3A=;
        b=KDm4sTVfI8oDl/z1y+77a9lk+2SLvwaNxY7hSDR3ZsUumR2KpAPdk4C9f1Wdph2n0C
         y9EtLL1yRXYOQ/AUirHX6LRK9v2fADxBYU2454OEcE+HWh3261cTSvwVyovoam1oXNak
         f5GI/V4TH5oDyjA0TUlE5Ypq9gmNdvkvXe9BCWT5vtaUmKOHELONtJ0KLQEQE/h1iDJX
         1bvD1o8/DMAUFl2RfX7OUhj/QT+7Mat7eB5aI/hrpKYKZVSRQKrp8EYJ3hNfV5lgcQbc
         YLTZZvmphKVh5vm1+QStZbntReCAkTesinOWzW5bkuinevErBG78pOnF5S/s2BEZ5AeD
         BdNw==
X-Gm-Message-State: AB4q+uEU80XxLW8smIxZ1iun//QBK4A3duv68lrbCI6GnLA4XPt+8IHu
	Llric49P88CIQcen+Ansjl/eJvOImMDnnGNQ1McmLEF+l1ZTRXM17158
X-Gm-Gg: AZFdTZfvGOZmWcCEXbBlJdM3Bjhc/D/VBmtjE8zCQyDV7mzIR8kjdhcB1yfQUzOoK2Y
	zcd7B6Gf0r9xgPl609IksUBcqpQpe2XZrJuL3gaZHlyxtXVBQAd87AkP2BoLS2GLpA3oaRVZFzZ
	uydBepV6Kha9hFrNIfgfaaIzpbA/gStKQZJJHtoznYfSey+XGEPxNP1bcTCAd4I64B52s5zvYOP
	Je/Yx3zDE4zo/WTRnLCkUc9ZplueBVi9TOutDpyxpXNkmvLN4KjOTtfEDAGwrHHG2zVTZAzWcQh
	Nm3uNkNOKc2WTdbVyp4EHb3HzgoDhVZ3LYw0Db55t5adK8Dvn5ExA1AJrbt1NJk/4LSmFQK5Ap2
	wiogL1XQtFL/DFL50i9q5hJMVR6iz4UNLX5RYo51/+yEToTsqP2H4fCTqGfH4hyXGMAZIl+SBFx
	zg8BiHGqLkfbXqXlRD2d88Xjhp2e8mMaZfK3dzUHbuz5ulURFvkcye0aRXCPpdS2FJGsZNqt340
	kv+iPRHFlW7hcK6qp8jF2lpcPKWWYV7CpOzZ6JoTF6EfuiraW98s3MBbXUzbQXUW/rZ8qA6SgNt
	1O+leY+OzQ1Fm22mpnJ2RDUXYW2NRrKcOcleTIdQHQfwH4K1GypavkW8haGxVTHdeLQGAcSyrSb
	FRbsUQ59NKhYyMNuB9bnExspowrGzxgNmelP/+etLtukuuLZrzK15FcC/oA+Y5/hC36PXOOzFz5
	liEEmX97e0lcBM01fuOqMcirQcO0f4A2WFvtRVVNez1VVq+crM2vqagvJAoeHIxXtLslEbmYwHF
	dc=
X-Received: by 2002:a05:6808:300c:b0:567:f627:67eb with SMTP id 5614622812f47-598ef759b61mr1424111b6e.25.1798678445022;
        Wed, 30 Dec 2026 16:54:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:28 -0700
Subject: [PATCH v7 01/25] clk: tegra: do not stop clock change completion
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-1-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Ulf Hansson <ulfh@kernel.org>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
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

