Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720109;
	b=36Ukz6VWnJQ3QuI3hkaZXliTfXggp6tGxk9w7UyuQnVsvNAc43VW8LH4Llw+iHdkf+Fp
	 3CiarNEwQVyfPl84JFqFRE3ftvlKFz9H2P/GU2uDrmsmzx8VPBF8YjPwzst0bIaj/hi8t
	 zQSWJ994MWmEuOdkiHa3GQqO/w/+90/LpvMjBGk9WDaZwLZR3/LFh4jY9TQ7cZhS6Bxd6
	 8p9jtJVcSU8oSiF1gHP1ULUSbKqwepCpuNt4zH+rsudd2gN0RnWGDLVMZO7XX2nFm7WPc
	 xyjibeH+fwxw3pEI4HBDGB3z/YmhggtjcwASiF9egpO/4FavhxwYoQ+dzA0wIb4SpSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
	b=Des4QKkIYcGyCXgoN2tF1BTV5ADfTVFBimDRSsPLZ2kmRT0MSOXsy4G9+BQfnJwb+J+/
	 Nl4hFuGhqR6BH1bjIzbvRIDor/sqOGRGBW2TWAkW6eN52IwqsaUfxKnifPAg12sxQs7lL
	 9p/nk+2k8f8VYx1VlTz7C6T8K9WrBLmbaD7G+lpwKBqfgxxtNwcivdlJdJikN5lG6bSdh
	 IWhFfxPORPAEa18J3Z3jaeFAiLg7ItdR0dpNeMJKFgr6rH+14TgdW/Mt3v9LO1///2SWA
	 uKyHnRiTZ6NFrJA2yoBAV5/nvAgLkfu6suwqrdwb7CEHp25arDb5lt9jJFOQZDqeKfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pln0kN8Q;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D8E606A684
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17D8E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pln0kN8Q
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-702fd86d674so2809626eaf.2
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 14:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720108; x=1798324908; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
        b=pln0kN8Qq87uSRXamyvOcW9RxUnSezAExxUkUCdq9WTo3XsPgN4HMPxZHsnHzJ9Dof
         8midLZALaszl23f7rfdyIIbDitmsivc0QV+UBgZKI5RhZf/HubEOhGJv5NyiElsIYfSf
         9PCXzgPNg8D6MMiJ9ubc+OHzFds54Rg/MwWhMiNNhlgF+a+j81E6EqzysqDp2w0vC1il
         Vr//AG3buDNojehc41fKMJl/2p3+uusexMNepF81OttHYnQBzBXql0okPdXQwcnq85/R
         PzYjJBSMX7rrfryQJuTmt/GV12zdzwlGJ1X2k5T2+5iXvguE8E7dbAke7bjebU0kXubq
         /YcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720108; x=1798324908;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
        b=OxkSPshhkpOUGf4/+tkDNAL1UZvj1WBEItYtDBU1cCQVnfN7JHdIUZo81BO+0QNFzt
         5VXqFCyJLTUdKViVmFVByHmUGMQG7/5fRX5DBgupmG9WVtmTlQ6sYRy59NFzNFnycc5X
         gxNEc4S1ABBFZDIjpCDxH7rtNWEAL6/89Npg5OBGY573A3EtWQRFAW6nhy021vhDlZFr
         6BjcFeqHqU0+NXDJEYxIhbS9+HCOqnVUq7lIodIzeGhG+Fwaa5smtd4Y1rXRxVxxLSgh
         Wkiw1OiJ+VDc1MEtZmsb3zXCAPtdYlrBsDk8dZmpX/vb2BApPJabH5WrodBvYcMxweto
         6XPg==
X-Gm-Message-State: AB4q+uGeL0SsuxRjXfuAOtdtdyBeP89lf1QBB8D3AD7Tt8TOI3R71emx
	MUeVcLjr2gSvYMBidmyImMzar2f+Ye3olOGh1GDsPiRsP57xKz2hm6pz
X-Gm-Gg: AZFdTZeaHHDUZhoIAhj6KmQYdJhxBQntaBLKWfiVr2cA3J8kjopMEItyv6yyTIETiGg
	reqLV3cZVkHRFo68W/ZpPfvlNREAvVq80pjlPOZkDsfUHv8in3FbljHfIxN4qWx8el2R0ZZ54cD
	qlN0SFIxApXmjxJHojw1qeXXLOS9mwOMEhGN1QrAClDDgTrnFOyc6skIcA9OQ9xHU6O3CzNaVdh
	3/mlHPFwc9Xbg6ZnWwlXfKZs5llKtYS1b3ICuCBwSxrJZhdBmN9jxVFSe55gayeMRAQxCmkBBcr
	q+s4WKhQaSdqlBLhhnmr7w74NzEaA8E10nq1PeWotpf05IrAqtU1LLgzRUm6vhWbG43zl1OAd2a
	GrZMGI4WbnGGH/EaRnLw2tGVe/Ilr9F4Gc+HnaO7j2BRVm78zYavgZdxTLe2IHQqbhaf8ZBh0g/
	cM9CBXkx1IFKlS4XeXuRhxqrwUDXihvh1IM23+gChNVszKZ+LO0xuidiAKKSDkVzXYZ0PLU7Smb
	y8tHNHHTC15rXMrWiiJke9of1J9MI6KfhSI0HPLxTZYY6BZV/qQE5tbau77FolksJBaNewDCDvS
	bdHGgTs0zqYUogazvWAHLnJ458YJkM2PALzF1TSWEeZibz8xvu5xZKiM7YgQk5Jp45ZJ07kWucS
	rnBQkFiqb+6tO6qQCpt7Jc2hx9GYRTXgetnIx7tOkZ8Sgfq7Vs/Z83rakF7JMRoND/feTlwV8bV
	ztUOQBwxUKN5yLmBR2qbpwBgtT3ADxc2S/XiyAt6+ACBeoTOrES0q2z4ssQgitOclT0jYj0KDT4
	HVV
X-Received: by 2002:a05:6820:c2c2:10b0:71e:299:a604 with SMTP id 006d021491bc7-72ec8b4369emr1324057eaf.62.1797720107947;
        Sat, 19 Dec 2026 14:41:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:32 -0700
Subject: [PATCH v5 01/25] clk: tegra: do not stop clock change completion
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-1-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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

