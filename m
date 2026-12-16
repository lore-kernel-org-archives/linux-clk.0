Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383548;
	b=SuXTRbzYPuj/Eg2R2sQHUQwujvsQtYTOyZUZgsmMstzKsbJiAlXCqWEDHs9hrnE76ABR
	 1AWI+EkpVJsYlYFkCjLy6QwJXTDISet028pmGHhzgZVxTO48DmKrYHCezEYUmQ+knMjOs
	 TlQ4hZyXMPEuTgqNE6JqBokBzUcjeClXPgcOCJaKthk3DUCuV9iB+2iJk3xaLoZ6cDcsh
	 f4wj/jBd5HHOpmXG2b08rExOni2wBV02DVEUCv1E9qXT0y1qV4GrVj4BK3/mDZ3Eut2TT
	 J7dv365Mgj282/vsxvNW13uGxgSXcbvznvrToAS+ktEScS/3k/VP0PgEp99YnGfx3HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
	b=wivD9ZFqlK7PyS2Pgmps6lkugZeC1ubd0j2bLEX+T1QRYsVEGEiXX/2D1NVAtVajeo8y
	 NZMPiBKk1yF51eIr/kAuG9YjSmWc5RV5Y2JQp9M5KTJvLINSCnyYyDrdMa/sB0MS5j8cq
	 JfIZBbIbiBIV4fThtWy/GKXlscZPrZ4u1/Kpy8MNE+HDh2J1SXEK0/pv72fiZTX+qiydD
	 xf7yAY01iwNwdVbacDSTI1xGXA5vdkmfzF6WpWfS9PZp0O04jMEbL2BwJl2BceFObLEKE
	 VrJmhgqV+ehIZTmATk5koCummRc/5L+zXxBsWae3eYqSqhVyZVOT5pV9EPuAIt1Vw5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cpqoNdAy;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48308606A331
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48308606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cpqoNdAy
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-57f86354295so582076b6e.3
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383547; x=1797988347; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
        b=cpqoNdAyH57GdZ93/1ZUQnzB8PoJcLHfhmMvUHAhJ+gaaWERhi31SQgviypL/Mv33S
         oiAb/yHcL1gxUiZ8QE1Q4go3A3rBeopNoQUR+4/81w0Y+qpKEcwn/uuu6ETc86pCURns
         cbgH1g/qtNQQv0bYPRJIQCOCVMUPXmpXXrC9MrVbNgilbOCf0fjJg+jlkweDLMNkQg8w
         GFijZg/1y2OAAGwGijwAzWOUIDxbXaTwt0wKzHQDiB4MNoT3JUuN5Ov8G/FPAgfTZHON
         o9IguwKcq5Juu65PU1ubM4dBfTEgTutnIPsvOcDYgB0CoTsBjgr2zrsj5GjG0xA31F9Y
         NIuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383547; x=1797988347;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
        b=cW9YBT4mE3gVHbbDm+BWt3mqzuv10iJS3XabLF0YWzszfPy9XgbVohry+m0o0RDIpB
         bH7uJuJa15GpAYB3OkOzUywek0AJ96A+auAdI8iuzKj3hYavmCLfAqjTuEFt+Bx/iWk9
         5C1Mv8DnsoclrolXwMZR4YoixBz6olIvbMoRWJwPrqSafGenRqD3epBJUqVHmr/hqz6h
         aXtJItgVlE79zXVZ9ALLhW1VKpZ5n9Zw1/Y+4GhJBbW1LDrAzZMn4P+rZC6CayzpModq
         S9wORibInQk1CrrxyLQo8FHfjue39R+eW1X0JCrtfRXyD1Xg2udL/qs5JybUSuBLGZ78
         opww==
X-Gm-Message-State: AB4q+uHvgwTg0kdQP1hQXNAx3ClhnJLd6ahqCbd5fFP9m8RubbVFggEM
	9looTzbnZNunxs4Fgy+8ZEgCJ1e8oIaAmQHeC9r3B1kCG7URVwLPcH2B
X-Gm-Gg: AZFdTZdUYkR8pPk+eDcVZytwgrb4uhRNCUuwjJWYGez769UBIa4Y1LKsyGya/n4wcbI
	OBVX0FPeLlYrNJrEBSZ74YcuM5OntsRs5E5f+DxvbNNY0kE0jLUxUBdhAIcePCR52yrPUWsKAgY
	iFYNbDIDwONNGEzjYWjGcLyZwuBdfvfncv6EGBC8nLgCC0zOISg366y8i3NnQsOCInIMP5dozfi
	PPfckAfaKNozDfC5pJkJDXsPTAZyTQqU/FB0/XWA5CXBe77R673T8T/zChdijBT38W9uMyQE7Qz
	+XgiV91uBWQcAZKKmtTuRS2YC1GOVn/Ukhh5+5BK4T/tC69+riDVzl/aTDU8RQnkiJgMJrO9cP5
	IOQTWt1Jn30vFD6e0oe/0jwk2YUDqbW22b0r7gclYROWhCxMoGpOyE/3vxUdF5DS8XZpSeJwetq
	+0/jl9FdwLQXnOaYRgSDynoaWVIMDFIo8vBXtLmfL3vwBxbrAv5ESA4EuvHVrQNcLxuX4xqa30D
	4vys+uT+S/E6aRv2FDTFdKzvzFcVCUXitsvWdl6xm50pZEKumJt/n3gWRrJc/gE1lvnIOjP+KzX
	zdkqTrHo2LFAxkG4DtIcn7DHRTixbx24+WElmhS3Eq4damaaQ715GClcBp+gX+hxCgHi+JqaLNV
	+0q6oQ07V6hi+N3cTCL/7o11mmIimmY5W/vtFWiTZF5mUKfqyHtCsk2TiHU7yfRIgxxi4l/jYdB
	PTp4S00lWQtzuunZdWNigeUNFB9NLHw37VwR0jBZOuUvd9bKhih+CdR6AmD6n1PaB63jqP4/DhI
	04=
X-Received: by 2002:a05:6808:3c4a:b0:571:a186:d6b9 with SMTP id 5614622812f47-581e55fbd43mr1510695b6e.13.1797383547231;
        Tue, 15 Dec 2026 17:12:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:12 -0700
Subject: [PATCH v4 01/20] clk: tegra: do not stop clock change completion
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-1-fbef37de800e@gmail.com>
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

