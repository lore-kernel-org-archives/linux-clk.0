Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572202;
	b=poTbq+OH41Wlzk/xRZ0PME9zUuvjVLiXNuiVXP87e8231J7VBOIUOYt5tvSk+o3fz02V
	 MQKju4SooQ9CRHKrIfJAl2WA5Js3scIkOlE8NANDrgDYt9HmCEc7zw6sLiezwBC0sYUqx
	 cgaMLxtu2PuLXnra0mFAsUMmc8Za0sWWvzYShbeUUXyXVzQI4/kN3XMPeVZaqwXBMLJe9
	 P3I9FfgtUb3VcgM0uIy55jA9qTdnu70LC6/wdmxIYbcAJtuPnEiFH4a4o22OO1Zqal7tA
	 m6UcGHmhX987D/RLDcIPu02Jri1ZhHtrY4yiqttuv2qUc/7jmM6DYIqQ/Afphf8zt7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wO+Vx/Ag9bwna9M91zWIGAtBOalJbus5KSrcLhYSj38=;
	b=hqIf/zA0a2JDZHhQgAv8ri9fRElJAI6GvDmHSloBVfpO36N9G59gMXxNbxwoEywIaSF1
	 1zktl8pPwLraZe9ZLbh7H8bVO7mTTh9uw9/BOEY6iR7wWDeTD+itOWPmxPLy12cJXALmu
	 PxPsc0iXQhq4Vy0/w1XDfgZUan6K2XQnA4MHEW397m8VN0NQ56Ar3ZsmudF+VTO3OQ3xv
	 SWs5Okioh4aWbB/9Et5L7F3CTPbAKOdh+2weEtdUXLTvKbPKsSDqSVsdGUhRcVWfGjVNC
	 YG1K17isu2KFk+iT4O7X08nQNiqh8uSVdqNNPQ7ct/m9BL0loJr9YrZtrLETX3iSzRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6XM1b1o;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3BEC606A683
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 19:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3BEC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6XM1b1o
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-528ce8fbad4so1932972fac.2
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 11:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572201; x=1799177001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wO+Vx/Ag9bwna9M91zWIGAtBOalJbus5KSrcLhYSj38=;
        b=b6XM1b1oCYV9QuN3mTPoYkalrJeS0M88L/xEku3y9g7lvB9WTH7RVh1pnVjo5c3Nwz
         g+q+qv/HGjzPvAQ6Sbp04COY6POgxxtQSacuRnyQWrOmqWXsQpFXO2mWHAxxY3aJQuF/
         w/BKGW+P04UgehzksghIrOD9QONjL/zklQBZ77HQgwtos8Se1CzE0r8L9gd18xSwn04N
         cNe0fy+lnGseofZ/8Y5B7PWc8SWan1/EHfRLda1KONZ7p9TUEllthLV608kXX1W2YKCg
         bS3Z3a6ZPTYwndB5obuodOh7bzxSatCNQx5iGQqOuCgQ7I4hKiAr921scyshHXfQsOLi
         Hshg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572201; x=1799177001;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wO+Vx/Ag9bwna9M91zWIGAtBOalJbus5KSrcLhYSj38=;
        b=sQevCItUHceTXTNK/4pxugoYwxo5bHb9wAw4iNDcro/PfrcHlF2rmYKOUqFXlKsaox
         IoRlysO+YfWlgA6tvyjsqq3P/dJ7lPHBNQHCQ6hcJdClx17N13vatdK5c70q0W8SpmQI
         4oDABN0wHi9p4a8O6QCH3F5o2MSj4AZJKEkZsNWD0Rgyc0t9/3F9M/eL72ehQ0OhSeY1
         2lh1InJKxss1FBD9y4AwgD71POBRpbTQWoiSuGammQATbrWaHzw0IPP1iRi7ll6tjFoD
         7Xly++SeTb4upw/p9CY4clrkTW3CHLeFntsAaGDtJ3+CfMmOzRogsOssiBkjL+Oppdc3
         /PkA==
X-Forwarded-Encrypted: i=1; AL+hErEzMi8CvBQDo6RNBgJTReKj62XFodYF3LLXD9RvVBv6ZxofbkHkMN3ZCahMhPq40p5kwh1uWU+RpOc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmQmnrhfNwK1RyN3qTGKPPVoxSEjrDOIE7DQDdYUZGMiPXMUOo
	Sb/NQighila46aZ1Zu0mBBC0kKB8uD8j+YctS2NIkfQh0zhuADDe95T1
X-Gm-Gg: AZFdTZcLQdwA1fU0WqD2g9Yd7TuyMkP5tV7owf2AT/tx6kz2fyXEX6/5kn1zzPHK9qD
	vU6MaiA56ztG1+3JXhoXqX7gTZO9wBzoU+wG5QEalIDzbBjlylC6dgcgW2ZCVXpw9Y6Xn2jyI8r
	gNEUJMtalC52KFoPv+QFtBFjr2m6iweoNxZGG6fauR0rgJc6B1ktmhb7f7kaw7M9SMWrJ2ofuBf
	KUUYI2qVcZAV4oZWeK0PMzB7PYp53kvQfjMgnC3SDcnrPEELWy14FjZnqJzWVMVJ8kbvRf0zaKn
	iK3U23kN0B/hTL0BlajbsnAxlWv7te0WDHVFgU14rCVJJV6+XRnlNxp+3gVc2UoXQhdhJBNvb/Y
	fndCGsJlEs8QBr34YWwGLM6jwykIL6taxeY/xMtjqR9693Rkja47OalZTf+rgA5chRhInpN3563
	TCPc2/9yDCYEsNvfCLTZ5frITATa0+a0AaPFnpqUm+V1aBVsg5YosJ3ZZAwzk57/+4Ux1vC+v4A
	/qwiPk5V0Mn7dclnxPpDZjOEjH8sc8ZXth34zfWMV4WiDK1E5JcpFKkSCwYzj4NZjas85baUXKO
	ffJc+eAFfsVOvEsBjxNk5wrYMZD6jVvU+9EzyPI7vzgcdR55HiWmTHWii4H6zPODuBDqUh25+QI
	o4o0uDnMGXl0gibKta2veG1LgJt4CWxHbO7u6Q9c9
X-Received: by 2002:a05:6870:16e4:b0:519:ec90:f3b7 with SMTP id 586e51a60fabf-51a7a5619e3mr19859246fac.57.1798572200557;
        Tue, 29 Dec 2026 11:23:20 -0800 (PST)
Received: from d1e46e331e6e.manatee-basking.ts.net ([199.85.80.190])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5210143ff85sm15767283fac.17.2026.12.29.11.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:23:20 -0800 (PST)
From: James Reilly <jreilly1821@gmail.com>
To: andersson@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	abelvesa@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-clk@vger.kernel.org,
	bryan.odonoghue@linaro.org,
	wenmeng.liu@oss.qualcomm.com,
	James Reilly <jreilly1821@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] clk: qcom: camcc-sc8280xp: Park camnoc_axi_clk_src when disabled
Date: Tue, 29 Dec 2026 19:23:18 +0000
Message-ID: <20261229192318.19-1-jreilly1821@gmail.com>
X-Mailer: git-send-email 2.56.1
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

camcc_camnoc_axi_clk_src uses clk_rcg2_ops, so it keeps its source
selected while it is disabled. Since commit e7b59e1d06fb ("media: qcom:
camss: Add support for VFE 690") the VFE code also scales "camnoc_axi"
on SC8280XP, which moves the RCG from XO to a PLL.

On a ThinkPad X13s running 7.3.11 the camera then works only once per
boot. CFG_RCGR (0xc174) reads 0x207, a PLL0 output, after the camera is
closed, and every later attempt to open it fails:

  titan_top_gdsc status stuck at 'off'
  qcom-camss ac5a000.camss: Failed to power up pipeline: -110

Use clk_rcg2_shared_ops to park the RCG on XO when it is disabled. The
register then reads 0 and the camera can be opened repeatedly.

Since commit b3c9799138d8 ("media: qcom: camss: share VFE clock sources
by the highest rate") the VFE lowers the clock before powering off, which
hides the problem in current mainline. v7.4 and older do not have that
commit.

The problem was found by bisection, and this patch was written, with an
AI assistant (OpenCode with Claude Sonnet 5.6).

Fixes: ff93872a9c61 ("clk: qcom: camcc-sc8280xp: Add sc8280xp CAMCC")
Fixes: e7b59e1d06fb ("media: qcom: camss: Add support for VFE 690")
Cc: stable@vger.kernel.org # v6.18+
Signed-off-by: James Reilly <jreilly1821@gmail.com>
---
 drivers/clk/qcom/camcc-sc8280xp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/camcc-sc8280xp.c b/drivers/clk/qcom/camcc-sc8280xp.c
index e260b2983e4d..f3aa7a6b13ed 100644
--- a/drivers/clk/qcom/camcc-sc8280xp.c
+++ b/drivers/clk/qcom/camcc-sc8280xp.c
@@ -664,7 +664,7 @@ static struct clk_rcg2 camcc_camnoc_axi_clk_src = {
 		.name = "camcc_camnoc_axi_clk_src",
 		.parent_data = camcc_parent_data_2,
 		.num_parents = ARRAY_SIZE(camcc_parent_data_2),
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 

base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.56.1

