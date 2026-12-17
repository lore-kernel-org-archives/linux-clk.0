Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479829;
	b=ps+L6Y7WCI6qMMA2ozennx/LPoH6th3nZecvHN13sIG67agST95Ya/C2oumbHU1YxvVQ
	 ssZD3EJ+CV1HomCvdC3Y7VyGw1mMZmQQCqIDNXlTfynHrPvPwJtrzkIj3kpCW/2PQoHao
	 OcGkP8O7ZDO+1czdZyszsHVQxrVuFvWAfx63+5uYChn7KbqIhsrtHHmn+TnTuRbhRIuq0
	 tZ3GfaotfwV5T7yircNp2K6YJLWy8/28SfYFqpxQzGPm5Fd7pxfKfD6WcDlXbtwrQ2d5+
	 a2ETM2TlaccL1Pe4EP5PnmAeSuFP435rTrU1VwdbzPxF0X4KV5u3Bl2KL3lRJYHDMWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aMTL7ySGvZTZa8mtQI6YW8cZPzNDuPZ4c6OqH1Jb6X0=;
	b=11vtwgZ4y6wKMfzn/x2ZjlUFD4u3ZKCqHot+XI4ldDpBnM5ylHpKO501RHycT1hoM/dl
	 XlyMlvpZ9yaQS3Fmu2sVZowB4QdY4v3iRy9wNfToUpQp4erLGFinItDdWeSAcJshFFuSZ
	 MaNfP+f58jPLia++LdoZnK4tIQkfcI+gtQhQOpUtWpwBJLieg9Mg1CHJCrXgW5nhWH+dj
	 CNO2dunSieV2INLvXr9x0MzuXZzuF4gwHAZWjW5tGib5NKczZ5ZwxxGU7jkNBfyMFfnHH
	 NYNCUrEg8muj6TWA2zCtKfiXfI97HzNHpt0wk+ZeOY9RKloa6HtobFKrwUKz2MsqEwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgFd55dd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N1YI7Ktw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D97A606A321
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D97A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgFd55dd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N1YI7Ktw
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b2Oo1317874
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:57:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aMTL7ySGvZTZa8mtQI6YW8cZPzNDuPZ4c6OqH1Jb6X0=; b=kgFd55dd+DdW1KXT
	emxRzW7ACp5yATUls05R7oqsPoNpraMUv3FocuW+6yt4eC5J8QSLfzrapPZGk1VV
	kLzG8CI2lcNLxHYS4dpjPKtmrr0H+6rRkj1CXcPkSeGTg5BKnvMh6/ZSulTeGbzm
	zUZ7zM/zL2XE/JPoJrlPQCV4uYmc1T/JOxNAP5PibpSQxXcRj6cs/yetq/qjswDm
	cxB4uPT2k+A6kQytrHSyeTaZCVfv/l7oSHNNNHH8702L08UkmS8SpfTOyy8tAs5i
	uLUHz/yBTNgbT9zbGdoNN+LAc0EQfMW/ORAho53NRfZoIi1E6Tk2ts5zCl6/vmzO
	tibVOg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cgqk4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:57:08 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e119cacab1so234775b3a.0
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 19:57:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479828; x=1798084628; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aMTL7ySGvZTZa8mtQI6YW8cZPzNDuPZ4c6OqH1Jb6X0=;
        b=N1YI7KtwJxjZWlhnCfSNrWDD0I9VRRsV7WyklSV/8JodCbDFyoLYzE7755uGT7moMu
         gjE5dKrUO3FZFQUB4l5UpuRQwHmDT/uuhsHqpC6iMhoBLtji9D/vdNpZua2QYoxmFjWC
         G6vNMY/uTBIKHuOSi+f5mlSs/RJF6Tn/71cvvT2nNhEI+iIlKUo+E2fS85fq8UFFMCZy
         GJtt1ERneSglbDpt33YWduntIW1c1nrA8TznLQGmtxtmoviUdhVididHvP0b5CvAjn1Z
         ELwqFUIXepLxSYp+ck21uDB/96ABJ76xpBLsYJQalOjj2CUUWpdkW0U26ds9i/Bn3VcN
         ZvIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479828; x=1798084628;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aMTL7ySGvZTZa8mtQI6YW8cZPzNDuPZ4c6OqH1Jb6X0=;
        b=rQnSU5J+bSxpYColMTXQOJNT49Fy13NSibKiXJozwPRy5ei8vfhMxkpDswXLe+yMD8
         B8egNG1giSGj4ZUkS3F+/D/AY/Us+ULUW+yLArg8bzuKtD3WpvV/T98fCcin62KsJrxu
         9jEFIKBV7uKFCaCJylhu/lbQWmHK9j/PZbR1d9bmNe+UfqnliYnUBrS1017UkfA2JMC0
         aehsono9p3E8PJ7Jj1XUF7C/CV8QoyNYRqNCI97D9u1No7L/ACvQtOVIlwsfPDxO8nDZ
         S11so4998KEDhpgHWDum1E29VLF/kHsFNTfz5B0wZ77oNUH4gc9MUfzWgHiqy6+BJ5dZ
         Hd6w==
X-Forwarded-Encrypted: i=1; AL+hErEVmwa4STnA3j6ECdsfty0iuYXxevQyNnDQQ95QS2NBHMgy7wEOUNkxBC1boFBEcGgmk+YZSirvN9g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVftwfQL0qUWTQLD3h3015nj1/FInrgyh+J3dAU3nUVHqk0bCg
	C72h4Iaha6BX0eXPsnFX639fEgJFEZUwef50cC8UO9VD3dhcH7DTOmqjrW96yKZDlD/s7cbGORh
	8ji+8osVxg1wYwYGuak4jvy5/cxyjrBRPVJffqsuAFuAGV0Dx8KnydDwebdBRPSU=
X-Gm-Gg: AZFdTZfMB4dwm+gZWX25t56Uz+pTgLw5eKNeQ/wEbhQA4jubenIeS89x7wHyFtP287A
	kd1jfQKm25ys9AWs6q6F4YPxVd7+/i9y6/KBqXES51aw3ZfvqcP+Q+Ebx9g/Lhu3VjaMYlZ6/Hu
	bvZMh2bMaJBhInq7qq2xFoN+X1AJeI6JhQ/8NtA37OLTpVKUacBeO46P8BIMAkF+Mmoo5AFMQAv
	jeUPaPMCN5idbu5C3etF/EZNCW/JEvwsRyYnciq7JCgrV+shVJiWENVC49qvbb7kpMEilfpf47o
	cT+HIUX8fLcP2pNTtL3LeAgM2r7LRNpo3jz2H4OE8pS/reHsAQfgXVrZ5NY8gG31hXXDlGt8/Fl
	5Q1tzmtA4dlaXYEyVhVUCg8LYcDmYLUmJWnVxcDYpVJS3IKsN5rnmjFsD9NxclJaapfmrKwJfC7
	KURmfSrzYd
X-Received: by 2002:a05:6a00:988:b0:8dc:8857:49d5 with SMTP id d2e1a72fcca58-8f20ff3d54bmr366671b3a.14.1797479828079;
        Wed, 16 Dec 2026 19:57:08 -0800 (PST)
X-Received: by 2002:a05:6a00:988:b0:8dc:8857:49d5 with SMTP id d2e1a72fcca58-8f20ff3d54bmr366636b3a.14.1797479827599;
        Wed, 16 Dec 2026 19:57:07 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.57.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:57:07 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:10 +0530
Subject: [PATCH 08/12] clk: qcom: gxclkctl-kaanapali: Add support for Seca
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
Message-Id: <20261217-seca_clocks-v1-8-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
In-Reply-To: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX6JnzjlprAG9v
 l+arE4M+2h6BKaYABhLkyhvDYNfgyFo40JL/JgRREWyv+831SzrwEqYJaNVBKoYbDM9W1r9KwhY
 nEKRjOQ9TPFsKiSfD+ZuvwJZY7FkQrc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfXzTLaIt7eTCJf
 t2125T5QY84qhUKR7CR70ZLisI0zP4xrz+Pl92tIstqPPdL56IRd9/KXPS6pB7IGaIaL45DkYFW
 PGBaSxmERGJ37ZE5zr1ARqTsHXNSnI6lO6lbfnopkBy9DdVq6G+0cFWWSSFreCZMtkrlQDxz2df
 CJoGsPhrmLSYQLzAiFAscgIK1PJ9N+iyrKqFj4EOo7czYDA3BZPAxszHro31EwNFtevAaYtgj1e
 1aA+egrhCePLrSABLi+nQ2tR/QDp5v9Hhq0dxVdvxyamuVOHXSddVUtPIEpcZ7EZwCXZfTp+kiv
 ObPMgOOXuaN1RppwGob0G8lb5PKTNWBHcWZxCI50cF0eMWsJ9qIyYM+oHHfnVM7GR1gWD31bibO
 9xlggp29ofb5vteS/A5nkMNwJVHhz2tWozz1BDlNHCsVgA1ygVgoEMY5VZsBRGodqRDy2CQbfRJ
 nNC3lOb4N27b6hmrXYw==
X-Proofpoint-ORIG-GUID: m8CgNBeeS1lvr5x6fAaWrRf7GCMN2soz
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b235d94 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=JNwPRTsG3bbizOLTzEAA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: m8CgNBeeS1lvr5x6fAaWrRf7GCMN2soz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

The graphics GX power domain controller on the Qualcomm Seca SoC is
register compatible with the Kaanapali GX power domain controller and
exposes only the GX GDSC, with no SoC-specific differences. Add the
Seca compatible to the match table so the shared driver binds to it.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/clk/qcom/gxclkctl-kaanapali.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/qcom/gxclkctl-kaanapali.c b/drivers/clk/qcom/gxclkctl-kaanapali.c
index 8b71dc66ebbd6d1b5fc238cce28dc0fc109bcb9d..6d9813ccdedb791c1737ff035855b1bbf029bf91 100644
--- a/drivers/clk/qcom/gxclkctl-kaanapali.c
+++ b/drivers/clk/qcom/gxclkctl-kaanapali.c
@@ -55,6 +55,7 @@ static const struct of_device_id gx_clkctl_kaanapali_match_table[] = {
 	{ .compatible = "qcom,glymur-gxclkctl" },
 	{ .compatible = "qcom,kaanapali-gxclkctl" },
 	{ .compatible = "qcom,milos-gxclkctl" },
+	{ .compatible = "qcom,seca-gxclkctl" },
 	{ .compatible = "qcom,sm8750-gxclkctl" },
 	{ }
 };

-- 
2.34.1

