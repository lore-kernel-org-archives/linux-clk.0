Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797807531;
	b=3HGbocOuLzWrCo5AMQS87F4BxbF1J9D2bqX4VEzqmHckNGoDPU4RaHUEb7iHJPB12noI
	 q73siJdIR01O+ywNFYJvtn/OC2BdDrTpCznyG7yA7viFN6gVSJwPqWCV0wdv7vp/m/3TT
	 cZRvhsqCd2a8BAuiWOXlQMLJ8AoDqrpWl2I14wUFu/NPCsLSzBuv+noHsGT8m38YWOw+z
	 HXmpCXllPV+9I2Q+050HFvwSbNko2yZVHp1d6LH72wSIDcyxxKytufLzUZwaDveK7KgzE
	 TzkqHVErkoW8wvjHxWr98vsQnlWfc7MWyk62yPUs6UEG4yQfo/CbqmW8dc4kYFCwGTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797807531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XaKo73IdYcpsP/TGIVyIFpmqrcpSCYRmkh6dzfGCT+A=;
	b=d7ilzMa8mhnIbhp/uQQz5nDnAXIeVujKabOABrAnQ9IrLn1F5WYpnCi0QOg5YE2JbmT3
	 +LlFos4DSsGifPlz7NB6FjSkEbRb6nglHHIlPl+d6fLCDHMhMYLSrNo3CNTe8lKRLyfWf
	 9dhK3KJnCtiD/9XhWbbaVUxudOHp4xSyv5zU2HjTxvUZSko+JjscjR1sKG4zjSI76POQW
	 JfqNMbmUKywjBqnuq0hVTbYhZpEhl7ie2bGpz5vCSlHPdKFI64LiiGkR5Se04uJSuJXCP
	 HfHCTxbeuxh5zQE+6m85ePj0dwhye3fMdBASLn+q7xSH6N9bULgCJpyw20DqwEPyxuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="icPe/m9+";
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7311C606A31A
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 22:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7311C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icPe/m9+
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f738ca2b60so788515ad.2
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 14:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797807531; x=1798412331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XaKo73IdYcpsP/TGIVyIFpmqrcpSCYRmkh6dzfGCT+A=;
        b=icPe/m9+8DkT3vveQinieq4e8I2pYg3QuFFZGglvWOxQ1XvSDW6KleBJ+iGFbpl7vj
         CnbvKnxeu8PdFwt8yCTSbpmjr0jOY6oexnYOqfyHS+67m6jf3VULbPEY5yvBvXsWCXpC
         DbU2o12BeBEXwgxKoPNC8Pzgajqv6q40mv7oZB60Id9hZLKVD/cYv+T9T5MiqQyY6C+r
         29XRv6LBX2C+lP2zx6Z7DfVGIc0lbAZV4EsgfrEAqURbu+Y2l7VNaH3EXrpWdTihGIS6
         B2CVX3DiYWm+zkhCFbLFMpB5drs2fuJcfr9XiVKyDuvqWsEDhPcf+b/bgVEM15w6jwUA
         i8hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797807531; x=1798412331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XaKo73IdYcpsP/TGIVyIFpmqrcpSCYRmkh6dzfGCT+A=;
        b=X4vlW59DhGvrGx4AyDTu/Pal3r7z1IcuECfExJqUVY/GGyKWgO1F1JiUhYBS0N/P+W
         S1vb5lh7jiPnfVSl9+vnq62ZPLsgEgYCFAZIBXW6CvPYyQ8rblzWRe+aIN/6YC38LhTB
         pD0lVXbjyfP12F6JMu0LLbXpyfykXa1UGu3N67xOq7ErOQo7/6FYCWHxZ08xzLGbbUth
         pQS39hGDvw8abKJfHgeEnu6qtv1+aU+IvDci95J0KirKfEYMHcGR5S99pUTQqhpi8uPx
         k3C1fQjSHc2GBukcoBhIzZ0leusEsKbuLoQqy6MmUSfvUowrZo671KCzrcYAkV7jgSLw
         plMQ==
X-Forwarded-Encrypted: i=1; AL+hErGu7LYr0X0FuKCZACmhBcKeR/lShlkIs/0KWbceiW0j7xokipbpdW63YpV8kKjfmrwtLgJb28xMECQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUb8RlkZYr2DASHA+GBk8rrS65jVFq2LT0lmLDodWfHXuQNJdP
	WHuYi6zy9uHJw11SDxcwGerB/MO8pukcZPzVoM0z7JgtJ4FeA1DAFtBo
X-Gm-Gg: AZFdTZfNJVXB6tc7mSAO9kiRlTFfb3vJtd+ABXToaTRZW1D/1nmCo8pqFVqbZWJcC/M
	giyAr7kOfP4RG5Rhz1Zy70a5X/1FQS8VvkaEOpyy05Ia7vyI111pvnLwv28QkXVr1324cdwIzys
	rWSRLgtz4cofGgN9g1aF4N1KnPY1WIIIlnclTr4i8ascq96soT67duRjMDHuCMJ0KyyiEm/TnzF
	lSHspiXZVX4oR4QTZwOI0XSvwwKLFjYZpTmdmdINgLGAUSy5eJjEdmjyCH0toqn/sejeDcwJU7Z
	dvLOJ08I/+7Uk3FSgX5FIG0PKWiApQazLisfjJAAS1s3cSsUkU3I965mwu40g9gp9cayS5G+yQv
	ZxuOHKqRSSZZwNP7AYN5nVUvCqDGYr+2nTsx3XP/BMm/nR6p8xdK1i+4YcrrdVPmdvRraMWLJwt
	O87WtMhqOF0FtGrWMWg2dCaKytz2TaKAGjR6XDIkZV6sTkybJBmdywEtibibQZ6FX/uc3DOWFz2
	eqfJfbrZTbWXO0GZtdMKxTG32xF2Dzc/eao4vNHL/itiBtgKeI0yn17ortSR9lLkoP9Up8SnhpI
	wUjfYaZQOmls786Waz0DOPZyv0W/Aju934fVpcn/zEXVStvx3vPrmJu3DMFXTk4jRfTnmajuhUW
	qhiA17K8SfYhCpV4nqdYdPv+jhf+gQGTgxHp6J06/8YWwyMrKe22MNQlFfptwQWGOf+GOSuYScw
	OYI60tmFvgLD9XkxvDTuKS4cybj/inYRFNJvL+iQTouraoDahvl2DxfJfpWB4T00cifldm3VnYb
	MmRDKv1
X-Received: by 2002:a17:90b:384b:b0:3ba:d4e:f344 with SMTP id 98e67ed59e1d1-3ba0d4ef3e6mr2665439a91.29.1797807530711;
        Sun, 20 Dec 2026 14:58:50 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm2806949a91.4.2026.12.20.14.58.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:58:49 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 1/4] clk: mvebu: skip unregistered gates in the gating clock lookup
Date: Sun, 20 Dec 2026 14:58:36 -0800
Message-ID: <20261220225839.275525-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220225839.275525-1-rosenp@gmail.com>
References: <20261220225839.275525-1-rosenp@gmail.com>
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

mvebu_clk_gating_setup() warns when clk_register_gate() fails but keeps
the error pointer in ctrl->gates[]. clk_gating_get_src() then passes
every entry to __clk_get_hw(), which dereferences the error pointer, so
looking up any gate clock after such a failure oopses.

Skip the gates that failed to register. A lookup of one of them now
returns -ENODEV, as for any other unknown gate.

Fixes: f97d0d7aa8f8 ("clk: mvebu: add clock gating control provider for DT")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/clk/mvebu/common.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/mvebu/common.c b/drivers/clk/mvebu/common.c
index 0f9ae5f5cefd..397133d67da3 100644
--- a/drivers/clk/mvebu/common.c
+++ b/drivers/clk/mvebu/common.c
@@ -206,8 +206,13 @@ static struct clk *clk_gating_get_src(
 		return ERR_PTR(-EINVAL);
 
 	for (n = 0; n < ctrl->num_gates; n++) {
-		struct clk_gate *gate =
-			to_clk_gate(__clk_get_hw(ctrl->gates[n]));
+		struct clk_gate *gate;
+
+		/* Skip a gate that failed to register */
+		if (IS_ERR(ctrl->gates[n]))
+			continue;
+
+		gate = to_clk_gate(__clk_get_hw(ctrl->gates[n]));
 		if (clkspec->args[0] == gate->bit_idx)
 			return ctrl->gates[n];
 	}
-- 
2.56.1

