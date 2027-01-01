Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798826787;
	b=avfD1AGdBgcqSa7qFCTh6KsjTFap9DK/GruNW/kJYqm2IVrjCk2D+2v4QGoZ0oQoTKQK
	 WoJ5646npV0MfVNM5C9F6NOgU/35S/ChQlwtV0ALrHXsIeiL3JFZbvxXBcFkZPYQAGLo2
	 YgXP0gRwD7icLxeozmTNaLbQWqPhqB7qSnFkllE2gTqtOF/4aXWWWSPS4jCPEIuvjmycL
	 q0Zm0iiKestcd5xHD/tE/hd3Yuc9qe9gFADgeJoa5FiVw2zCDQgYuTR7Ze03a1DOW+Cno
	 rp0yy5jYtIi3aUDtWQT7H1bVhuF/XQrOoHbPGChsyP8NKRmbROp6Mi94WdADZD1I2Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ukwe2SJAUD5MWvi14pIIjffXzcpvVivZh5pTpRDG/UY=;
	b=ryZsT20ZrhaWReiau7y85K6nKrcR7dE739Wl4bqttK3cRt/R+pOnCWHIMiw54h6uWkp7
	 JL+Hp4Xjjaf5OL76i1JFN8YxHTeHZNkNKVMuMOEfLtTRrZY1TLMl6AaeVrerPDiFe5kzR
	 UMYKh9ZwtjUDDvltSw7ZwpqWZfYCMLw31GMwT63IQKfFN21141bSIrRa7KP0ddmh/3lFp
	 RK8Y0DLYWDbsumGJ9TJWaHtwveB/o9+i2Q+MPdO6DEAIbJbGddlCDmzSnp3p45/i0Z9UG
	 4rBfO/ZouqYtJIgmcMy4t58RH1tRMVRJOKPZt9ziidBOdkOHEJAAcxp90G2nXO79wqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qf9P7HdQ;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0DD7606A684
	for <linux-clk@vger.kernel.org>; Fri,  1 Jan 2027 18:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0DD7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qf9P7HdQ
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71dff013abaso2533048eaf.1
        for <linux-clk@vger.kernel.org>; Fri, 01 Jan 2027 10:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798826786; x=1799431586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ukwe2SJAUD5MWvi14pIIjffXzcpvVivZh5pTpRDG/UY=;
        b=qf9P7HdQAvRpXB4a8jihlij4ywIKDz3pLvqSwI4zf7epUps47ovNhc9qqUEjCG3IBb
         1F9PfGJDLmFXeRCAuE3mUrPskxnTEZZJcLpSyxgYyEBPAWbDV2jNPDmtCAQ20H4zY4hO
         kdvu64xwmvSo6xz+AfBOsZ3g1Zk91ERtOMhkJMZrHtRckdpLY/U1rZtOGd2ak2372LVI
         kRjM8Cb/vFcCtBQJjRlS5BT4ZoB9S1BHsKkbuxACoA/J14zoxbRskDdqGjk2SzB7pE0j
         RaYTeyYVi5GPRsULPpVDPVu8bNygS5HBAg+X/FkscL8gwI4waU69F0txC8X9+z4TnuHd
         0Few==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798826786; x=1799431586;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ukwe2SJAUD5MWvi14pIIjffXzcpvVivZh5pTpRDG/UY=;
        b=BRC3AWFS88glZsHbVryxu8GcxxnnTmVSbW7fI6kBh2PvIIFOgeepwDO2WAokOAA7Ln
         w0X5hQyNbVS5400OQ9H4TcKda1x3/1jjQ2zKbm9LQpuAhYGY2hoJkReylgcnodhh0cPn
         UnveggdJlDp7RpfC7R2OCOeaYHl4j+BJER39OxRUs8auL2hLsNZQ/ijw8lLNa8taQv+/
         rawedqLNoYZo8gdT+w8BMVKkXmpYbgv5hpY6hNfViL5r3wrkIn3X5S6Gp16OtJD2kexI
         mQRzPzT5Ix6HPukyPYpdNm+i/dbNLS9Po5GLX9LKEENIYYH/SNbbOogwkr5LWdpAaPrh
         EU6Q==
X-Forwarded-Encrypted: i=1; AL+hErFERLOEPax2hU57zIzcSe4jPmjN0gQlGB4bURRzymM9H8+yxClRSIF02hKvf4QzEE0l8RIgUosn3U8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLpY9YZ5npi3QWUuqaKMdH05UMFfrHg2gFNC+fCbVrQNO0FZhF
	0TWk8HbI1MBRs12meHRmruunbP4nx9WVOUWZLxc9CE8JBziWdKA4vvjO
X-Gm-Gg: AZFdTZeEpNQ01pHpgVIqR8COd99jJG/ai3A2UjRY++01QSfmIiv7mcpG5yRKZ3DMvkg
	lkwaWQ4E3drVuSFEqu4a441xQAs1YMvIibnooNwygNnNx1reT5JpPNmtxd4gpthqo8qjx+kHXMo
	DDbjYhb1PAh03Rze3FIfaCFAAq2NO8dWv0S/4HxvVKebHKsSpAHsi026BPY6sZWm5JT5wSb0Fp4
	tz89sFrg8C0JuFaDOTvtjZqX2dp0XqP5AaQxS+f2lYvt8/MMrQCy7hnKq5xETltzi02u+5ABOT4
	fLUgII1vJtDI7W6XBy2u1lPwNav1QbNinD1JMxmbJyxuvTkfK+TX+DOPqR3IIHDjgD4G8W/9aa1
	cHN86EuATAQBxOszVQvOqHFteU5Hiue2zPsV0KcnY04t5+VTjw6DhkJOzsai/OHGvhNNy0pmyyQ
	dfOyuBrbzB8HXHTxUnTWb+eDRv/lC+8YWSrJgy3sBvm80ZRoebJPfIA6l8mEJY6jKUrH7546oo/
	EaxvIzjfzLw7ZHg+uEC8NaUzI0imcn+034zp0PBI/hvm+7h9lzySWsbO4eaG5DrI8WGqnlQvZeT
	1n6rmcDkJlY5FJv/KZg3cAe1BJPmAKwmIZ50cPOfZj9dXEx32fjyHdJIvF4KwJ8ze5Yqsl0UxAJ
	JBi3EPJoDPrpQknej1nUAk2qplaRaYgmKxv/A2hDN/w==
X-Received: by 2002:a4a:ee0b:0:b0:765:f458:5030 with SMTP id 006d021491bc7-765f45853b0mr1886049eaf.12.1798826785709;
        Fri, 01 Jan 2027 10:06:25 -0800 (PST)
Received: from 348f239e03f6.manatee-basking.ts.net ([199.85.80.190])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5142ce364c3sm31160753fac.14.2027.01.01.10.06.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:06:25 -0800 (PST)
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
Subject: [PATCH v2] clk: qcom: camcc-sc8280xp: Park camnoc_axi_clk_src when disabled
Date: Fri,  1 Jan 2027 18:06:23 +0000
Message-ID: <20270101180623.20-1-jreilly1821@gmail.com>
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

Fixes: ff93872a9c61 ("clk: qcom: camcc-sc8280xp: Add sc8280xp CAMCC")
Cc: stable@vger.kernel.org # v6.18+
Signed-off-by: James Reilly <jreilly1821@gmail.com>
---
Changes in v2:
- Drop the second Fixes tag, for the camss commit (Sashiko).
- Move the AI assistant note out of the commit message.
Link to v1: https://lore.kernel.org/r/20261229192318.19-1-jreilly1821@gmail.com

The problem was found by bisection, and this patch was written, with an
AI assistant (OpenCode with Claude Sonnet 5.6).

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

