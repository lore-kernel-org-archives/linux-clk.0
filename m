Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952715;
	b=NXhRidaOA0lYJqHs5Vdt19uCgPbUrvq4VW1TxxZOg/zbrUQlCdsJGz863kN+vFkA5Sg9
	 dLbUlFBVdS0t09cAEd4Sco8C7s/gppRXEsJMFn/VzW5q5H8BfV5xVSmbBZP2TveN6JvGs
	 ikJp+gu1T1z+ySxT4vUgPv57tY2NT/iWJcC3upJr4iHvLc6yKegwhDbaZ4bj0Lmb4inG0
	 ypOB0MkWaOQIxqLnxxv31e++EQxMLGVIFfOF7Sxs29zxxrE4DnfEROxHUeDHNfYTwe96N
	 3mGKbvIgx8jx3mq5AqQdhib/Ffhn3qs1h/eqMtegHBGVM585c+30faac6UAZXIYdxWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952715;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FmTrV4xEzweE+Si/rkRoXiuXCbVNTKqMr/7euQHvtW8=;
	b=xXKaSFVoGGxhmdebq6iUdA9eRalSzGxp511fifCVuxaD/YE0OjNaS2pGRn7QiPauW8U5
	 zjx2Iy+pnRCr3tllBAArrfrsKup8/fyt5LTFQlUoMQiSDpvoId4Cw3n0//8s3s+MqPnuF
	 72vRKVfdbWmgakkFoLfhJJ0i3jUBfZK165Bb9Xy5SF2ao6qHFvpGfZ/YqLT/yb0mVz/pB
	 VezxkhI+e92/eA21/3+gddUFL1evILOBVDLLvW3AASe3P5i0vDv0UiTgeh+tbBoCtzeHb
	 3RBfXG8bKMlco5mjW7qnG5hK5X0kDP57Dx45mZfXv+azpet1XFWzmG5YBCjS3QGZkZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiBeSTqn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uc648VLG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31548606A339
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 15:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31548606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiBeSTqn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uc648VLG
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELSjt1303997
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 15:18:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FmTrV4xEzweE+Si/rkRoXiuXCbVNTKqMr/7euQHvtW8=; b=oiBeSTqnCxrtYfx1
	CDodHeCLBaUR1zM8APgx5n1TDeWdKcxISAjcI5VOpJLYmRf6zkDcfxietbjkBpAU
	yiRTcecm54H8b7bF3H+91kCUkk7qAGvDNj34VEXqhCbx6IXYhA+3IwQFlN70sjSG
	Fhl0IPjhMx/NsI5YjRsJVZZ08o9uLco/BozmhU72xmINfAPl/lPND0ECqSxepyPK
	/MYCiBzH4raQ5lY5VMHeCGM4it49aXyaoRIKHCjtteacRUw1wMKVWRNcrxcNZ8v0
	zOnQM9Flh2mqcv9eZtnc9/WcOsNnm5cPIrXsFiOJxM2IeUjC5mpyERmcXuF9L6rh
	eiEXnQ==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5ta5pv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 15:18:34 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f045c61671so805827e0c.0
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 07:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952713; x=1798557513; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FmTrV4xEzweE+Si/rkRoXiuXCbVNTKqMr/7euQHvtW8=;
        b=Uc648VLGkJJ3Q/rRwgeiW7HZ163wfA928HRj/vlk1PgoJKS+jcUtMI1C7oxhm+wUex
         ZfKfmtvW/JdYwNjQSsFi1+eiiF0BwumOaW+LcvVp0nltZt+tJKhkq3sfvHE4HWfqG8TN
         Vk4KzGKZn66cHsHbV5FJX9go8OTvPGx85ln1arpqwDJ2RjQF67joz4D/wBb6lkmdEeNs
         HMGAh33kxnM+BKpTEDMj+2d0LB04KINopxHkMV0/9p3LfEYGBOn4cghs5Qwox8EBPjxi
         slnuiskXLHjlJahIHNTLn3AMMKR/XoJ2A0HXVBlYgUYG8SSBxRnUvRyYspIOIcecoSaQ
         Am/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952713; x=1798557513;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FmTrV4xEzweE+Si/rkRoXiuXCbVNTKqMr/7euQHvtW8=;
        b=qxn+I/oiLP7owKHifqB/NA0xWefiwzi87cjOnet+nYAn5KM/GBY+yOePbVVL3C0XL7
         ZUwxzetGnPpDGmPobwq6BNyCrwgySji1Vmo22cjbWKAAR3jpGweZ6eGCCPLP6zOqpf+p
         ljAWNKVJ3A5BB9MuKF0Bt7FbTIed6UMuQMEoBBtNM9L13BQLiOsIrSRHgoGb6V2YZIQb
         t8sMb8FtSA5OqFcMISs5gp41mZL9bDx/3VMrulFxvZdYEPrWIAUdr9CGcA7bZH65f+eG
         wp4LrMWZB9VSQ0wDRyPNmtbNM/1EzJyMjRUbGAaRIlqVapXWep2mM+pOq4uFM1l0xIm5
         KEPQ==
X-Forwarded-Encrypted: i=1; AL+hErHSS34BJEvzg01VhdUAczmcsTwRFBWDCKjvoIkG9/nuU5bafd/aBy42py5QGBoo0zpwtSX8CKtopF8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFELCj9cFhp5ELBJn9Yc3tRDmJmvTSuIy0LjI6Dt2qZ7bIH+nIn
	mCRvKFVDLOt65Zml80zyU4YtSJfMQRbxUHXCzXY1jeSbDm/NsWYcWiWt5sWORRYaIOROPj3IJpQ
	ZktpbkTLpA6sjjpDCd3TKBmMZLW5Ogh9y8SZvAixEkG4RVpxRRyW7bU7th6ZXwvo=
X-Gm-Gg: AZFdTZcv6hpVkvcE1iR2EJRrmtF2t5nt+rTOwim/MsBbivVoZrJJZgpII+HvkqzQkGE
	wSP7cpLEaFYMfi867qNpnSTK7kIpxrG+Ob5fblzI5eJszAV94Ab998cTV9Qmxl/PhTeiItn3Juq
	TXSuVj9RJDzbPcKOhLFN33MfReVbbuc3HikaMBKFmTDt+ckR8NZ00gKoEOTKfyzsAKLqvuxQ62m
	KfBeHwz7EGEnjdXJfrB/R+1Rq8oYt35kspNtW21n/8enIq2CsqrFTt1q8GaWoWKTI1Wyzoo3E7L
	wW8NH1lnTyZrGBapHEHmuNoKNMd0mntZC4q3JM9Zxt+dG4XBcD2u9BLPp/HnqqBLCnjAXpt5NC0
	rCcIiQw9OOYDzkQgAi4luMPoez+NPc2R4hkez3Qx7tMegroj8o73NDNyEhCQcF+ZLG1IATvOcez
	AKsZ2B2g==
X-Received: by 2002:a05:6122:d95:b0:5f0:4e69:57ef with SMTP id 71dfb90a1353d-5f1f4bc434cmr841912e0c.8.1797952713313;
        Tue, 22 Dec 2026 07:18:33 -0800 (PST)
X-Received: by 2002:a05:6122:d95:b0:5f0:4e69:57ef with SMTP id 71dfb90a1353d-5f1f4bc434cmr841879e0c.8.1797952712847;
        Tue, 22 Dec 2026 07:18:32 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:69a0:6ab2:3809:175f])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb184sm251412566b.29.2026.12.22.07.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:18:25 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:18:17 +0100
Subject: [PATCH v2 5/5] dt-bindings: clock: exynos850: Remove unused
 DPU_NR_CLK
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
Message-Id: <20261222-clk-samsung-nr-clks-v2-5-331151a43e79@oss.qualcomm.com>
References: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
In-Reply-To: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
        Sam Protsenko <joe.skb7@gmail.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=939;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZbH/cpqYdLFdGFKn79eADaXb2zei03YkCC0/y/vHQss=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKpS/9QFoZQYprO+0TTD7a774BlKalOzRVXq5w
 SyDIk0WKMiJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayqUvwAKCRDBN2bmhouD
 1wKCEACIH5vKAMeUCVSmCgxFcQilPImSaY52gur5wYm0LfR+plfTc+FpRP+pLFFV4QbVgKoliby
 LbudaOKwucy8yJB/0BCD7MDLrl2wuCy6bUzSYaHlJ4mkb9RR1uMtAgfL7NFxYFuaddM2D7MAgyL
 DKqxJWJa5CRxRmC/t3dD3wtRWqoa3nabOzapBCJpu4g95JY/Frnpvie2B5m8w0peN8d6vh1ZT9N
 a2KBpCOZVHcyCNnGUYIhMmI9OoFvG98ntBmLFG2/eEnhUQjjteq4B8coNKY4gmgLv9ahEtleZPY
 hWQM3jfTGPJpvtj+ucljj7tiToJHWNkotKNojcZwmDhqSpOskrQITizBX2PZ1+kawD4XCPI51Z9
 sJwx+5gOZoGzrjpBNLNFvgfbGY0pgg2ll5+YkMnBrVivXQSqrzrAZ5QBwtCw2XOvdCdhhYlz8g8
 yx/HNs5aZOGt37ehs4kb8onmKXVUy7HPx8JTZwYvIxHwi/toLk3n7Qf2HKghKUS0koPUywgLvHC
 ACT7wV4iW4368CB4igBkFyWxfltVE9hnWSAjpeeSjrhv+3ydGkHvNgKpIyExGpRqrhY7DQo2m+c
 aVp/i24K7RfXPtP4kzRtSd94+Uw7WL5hiSXpbwSA8sn3TtcdIQBcknWMktyWoQD+YkygnFkKwmk
 PAlxbjHUO47gHEw==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a94ca cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=hD80L64hAAAA:8
 a=EUspDBNiAAAA:8 a=lkzR6bQTH2s1-7fzx6QA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-GUID: cqg3n6hcTpoXnGB5jK9vPHbGAONNWQW_
X-Proofpoint-ORIG-GUID: cqg3n6hcTpoXnGB5jK9vPHbGAONNWQW_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX7KSasB+mcWhc
 Mdd97bshIBwPougIUPlLAS4d9giRboRCPy2E7rFWGYy42HPU2Mki/rt1c5Tus6IHVOxQiURgqtP
 YTMAZ3I24zB9j5IZRdEzWsmw6MZnswA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX33r68ZCYaCuu
 oWTe05XikMdWzP3iQ976WBfcz19OFRk/R3J0axx5z9iwlKAsQX+PlRg3tyXKmxmd99MmQ78COsQ
 l4COqmAr+t4ESGwzBAgg0HaHxt8d6TqY2L7elcCf1uNs8v18BO6LanaR27z7MDJfktALiJyM6Aa
 4Dn6d45E/iado/EurtbvPqCBdaeht13xbIbFBV+vrEsObb0ZcS/+r7LSflS/MRa6iT7m2+xAbiX
 JP/y0j6hvWfssyLgfyf+A0MdFAOJPwvBfhS+jE2+8ybH2sDTkFEgkN/7Zfk661icEfRTTnEFJBD
 4UH0hvvuADqipNkOVB5V6mM9scBcX0rHPS07oEvQJJvOW324pV2+DErRK3QT/vbXb5K0XuYN0oy
 V6JLt2Gk5GRxYOoFhklUg8oRHiEgtxeS2NHmZFpU4MtFIDEweU53Z2g2213euX8pFEMIHXpKOSF
 nluBHSpGyScVdwvsG5A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220044

Number of clocks of Exynos850 clock controller was moved from the
bindings to driver code in commit 56d62cd46dee ("clk: samsung:
exynos850: do not define number of clocks in bindings"), but one define
DPU_NR_CLK was left alone.  It is not used anywhere and not needed at
all.

Reviewed-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 include/dt-bindings/clock/exynos850.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/include/dt-bindings/clock/exynos850.h b/include/dt-bindings/clock/exynos850.h
index 95285589615a..22b054e7307d 100644
--- a/include/dt-bindings/clock/exynos850.h
+++ b/include/dt-bindings/clock/exynos850.h
@@ -390,6 +390,5 @@
 #define CLK_GOUT_DPU_PPMU_PCLK		8
 #define CLK_GOUT_DPU_SMMU_CLK		9
 #define CLK_GOUT_DPU_SYSREG_PCLK	10
-#define DPU_NR_CLK			11
 
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS_850_H */

-- 
2.53.0

