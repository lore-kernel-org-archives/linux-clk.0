Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514551;
	b=yWsJzfSlx4BW8LYlvr9tZapLnlnQ3lIzx+YXeVVtTU5ftH9pLh9bXEiVafL3oX7vq6NW
	 51ntRAPADsG6YrQ5hK7dVfGVG47eaaijePta5/7TVqmsc8Sesufj1kGd2Zf2F9EBJN4Qv
	 FyhYZbsfztEwAHxiIuKec+FYFHRS7WoIUTJAZGV6G4Wdm7z2BNVcfCPvH6sWjQPMnvKlU
	 u7UmCbeJ40MANy/d8GuULpQz/da3uCduXWH6i2p7NFJL647rEXy/pHUh+dFX8vfu3m2Hr
	 n+qpCi4eAbf6s99lHku6Za1doQ394G2mJ2sciuxA23xrMlV9cMrmr7xuUbIetHpSjmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
	b=TPn/bGgPp6ikRcRYime9Q9sVaWDxqhcJgR7+8bjSI7rMx4hi0+j/BuYQAuWAK27Rlwh4
	 jaPodQUhENzvsm2i0sx03XZxEf6YEDU6vFYY/k0zHHB7ed4yWaqs9sv3nttroSOtHO82r
	 nshuV1iv6y1qTAOxrS4jgS3tLpSd114GZsT1m5IwSS+GlEGWLDEVY7P1v7nDYGRctTx4T
	 4XTQ56/nyM6X7JUdajhAnJc3VdTI8FP+xBCHMeJfYYoTXizjBK6isd9rmmqIcLWRuIB73
	 /sfm6dhr+AOnz89638wNbAzePBNmhhyLLu6yPyOZT5NbAHC+9LRSnOv+jS1+ZHmOGdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mFGNzFFl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hq80Z4zI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5770606A686
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5770606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mFGNzFFl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hq80Z4zI
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQqE21023183
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:35:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=; b=mFGNzFFlkLz5Fupv
	JGYyXhNzRANyXAQFs6diYNggtwyl+A8cHjmJ+FGQk/Prxw8ka/mJZdKmPkDSaoaI
	yPhLrhoqy7XwU909H6ebTv3djK6fBLpf7gREMP1N7uEvUVbQZ+vdD9KDqzj10f+I
	Ag2M93OLLpKM2Yj+idQ+9igm4XXGTN/dg2GCTtHTIiCSOhPgry2VsSma4+JHmIZ/
	NamGfV+LSLndnWSmU4rh9aFv9zdyRNHDbEfh6lv0UgdC4Vr74gymuAEfnZQ76sCb
	jrf46x8zbg32c60xbcrEyLVpFsephOQtqJ9N+rX7BvdQ7vvuXrvxXDdV/cVzCMnI
	A5AEDg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn3scj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:35:49 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94c9f66cb38so158989585a.0
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 05:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514549; x=1798119349; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
        b=Hq80Z4zI6NCeeSjaojwDCVsU4Luo+k0cosNKvboz850ZzgozQbhFIQw/uh8RA5E+m3
         ppiZ7h8UIN6/n+vq2Ldx+FbsuygkXTY5mTo9UAtej4Xex6N9Y2RWbXkM4ilyYrtSyQdQ
         SA9rP4mO3c25dWEXhysYnHjwGetkm6KfMM2ZuytweWMjIT83TQQn8Z6ovsij2+XXT3rh
         GB5j2iDM9hhXyD2+6LHWeSB0ZH+8VIfLloBPM47VT6fqa2ARS6Ew8SRXdMXvHTp2GF4E
         e4U7zmzdpg8mfOpHQAIS7bCiWTkTMlKkq5HWzqSS3bzT5VFcooVjfytcB5sacb+AhuPL
         p08A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514549; x=1798119349;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
        b=FNhWRLg7lRaVP0ghv4shMWcqM+Ht2jYrkGNwo4AKExjjPHcDZfoLKDlnT/pPlTqCWw
         acI93C5OKFZKi28cbQmrQjm6ZtY4x7TPJ6HJS/ytD03bkh9BihDu1Bw95NcqdeuUrqG8
         lTda7Af8wBbd54LTrHP7UqB96oPbqvWm/pfNDk9f4olBVxi9OjcOw0foRE6EYpsCUaZj
         Ic+f27DiYAymbjzXEColqn66rQYFV6DVSaeB2hF+BKSPqQuExn+WiydKRupiV4ROkeO8
         3KZv3jtMFJOFXMQNgK+Mm6BNI1nYwZt2l2LX2qETlu2cdvM/CeHjT+6EBUjM+3EuN6qJ
         /LYQ==
X-Forwarded-Encrypted: i=1; AL+hErFg0xuMFjPEImpu7808uJcVbFUIv8t43X5f4QMcdZ2/1X+WG9ukqD8nNkUsdkrnXp1MZ4VGhN+RGZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/fE8fTdBKxUf8Bo2wGibjmTTHskyfoAYWDZqLq1BWJij7i9df
	bRjmwpygqkzZ3hgBvRo2qQ6RmV5anSTtAt9eQ25kVJyl2gW697HXEPmuxYDmIHFcI8OkfJJrAuw
	GOSUEspHpJ7DcherPUoF31E5a40ef1HcPr+4swr0ROtvgBeeRZyxon7qA+VvGymZYItoL6+w=
X-Gm-Gg: AZFdTZfOXFhVOSPtxL+ttKQdhtpQLSjysaYWs2iAV5mOjTH3p8pQRXWAr2ugjclUxIx
	F3eIBxFWweJ97nXt/uyCMfvDyNcRTNHFv7k6n2c3ioTHSDKw+cNN9Cr4Xhk2XNsARE3fP3+Jaqs
	IJcenkoW/NcRDqg1h9VD4JDV5jXB+/WbhU952ruxu07UYGF9fFftrwaPtVXhXn7/SMRGYOtU/PK
	ANT50rK2Y5caHrGlJUbndsIrX/tMcHHJ6or5VW5aiz7cdp7QiirzcDw/zd+S6pq7aW+gcUvuXpK
	h7rnFiXQMA1nGWUUqIcVIWlRvVo0565RqTmtwyOeb2ObEehAwDdBzlkB2lC9lW5dgksOxi1XzJK
	h3K25uovjYaS06ypIxZQGm35lNUeMoGmyO9g+XixwS28sMCTsT6CznvfJlj1Y62df9ZLl+yjud0
	03J//NYno+77G3N8As3IYCql7tU91zZb4eZlvwginuJUKLsvb2BNOVY+ibdoCReoYBx0w6v45N
X-Received: by 2002:a05:620a:2909:b0:94a:7620:2b7d with SMTP id af79cd13be357-94e6df10ab0mr570615985a.33.1797514548827;
        Thu, 17 Dec 2026 05:35:48 -0800 (PST)
X-Received: by 2002:a05:620a:2909:b0:94a:7620:2b7d with SMTP id af79cd13be357-94e6df10ab0mr570608685a.33.1797514548195;
        Thu, 17 Dec 2026 05:35:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:35:22 +0200
Subject: [PATCH 1/7] media: dt-bindings: qcom,msm8996-venus: allow an OPP
 table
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
Message-Id: <20261217-fix-8996-venus-v1-1-f84dc98cad59@oss.qualcomm.com>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=945;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8UR+paELsTmXaxuaMVD2Bd+SerFn8h5+QixTWFchmAk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+UtrfSKhMEUsyv4BufdCRP1pqtR0JnVHl3mY
 JiDdFkcgt+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlLQAKCRCLPIo+Aiko
 1SZyCACp52BAF961Ey/RSkTlvq+MrZAL6V77ojwb3MpvQN8/vnicp+DTwdQTScxnjvG1nY7rDKK
 8WEDOx4kIYSN0W6Lww1LjQyJxLZ16sdCxRZsVduinJ40fhUqFKqjzlOFq136bv49w50wmn/ZBXM
 Giep4UQUIAKY7ijIsZxRIE5pvk3a0+ZSUpR8FL8wcyAOzi5xK4YRy9qVrT/d2oDK6gVpeOyqXwx
 rnFNy/duOVycrVLrVxGbL/Ymao6wbxObknW8jtI8O3VB2o4iGdyo6+kT1YuJR5zQpabRuMsUnfZ
 Hq+Fvz0mLHuoBk//eVjHboeLw/xvWB837oDxfoETJ6Vh7/cC
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 50rxiSU7R_250VCkS-cx2mf75DRUSXym
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX1fh+vNADWqKz
 wDzt1EfH1LHJJVcHecxbCGYVBYEhrE5pfxlYu18lo2DJ1r7mKz/cll0wVvYBk5XP8l9CIimvkS2
 JIbflAAT5TdwfRw/z916Kqh9DUwIv6u7JzcEFjrpOTMA1kRqqFtOiUHL1NT2gtwhhxpNNICWG0r
 aC1lB+dfoMBttN+bChCGP18jHh3IvwewRYnGMyvhgyNmyQGEOIY4eAWQv3Qaq/oGrRvZueHlwc9
 kx3WxvHwHc1cFtt4hj8G8Otb81U2fHU/Jk0OcCJvIVk4wZAuYECML5mz5NBpfDEDKiebCzxizDL
 3wnIpG113cY3Q4W36LTcefGqY5/0kOysLVqq4PW+1elIha41qlvQ254xokZVtRU3tV9/JKbnr0H
 gb2T2Ik7P/j8fc7KSQJ+Vck4UoWBcn2b7qK0kqOlJeHaI8n5bRVQDjzTO47olvL7VLnqAZoV+6P
 +0VCyHgeM9qBNqBVcsw==
X-Proofpoint-GUID: 50rxiSU7R_250VCkS-cx2mf75DRUSXym
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXyAr2A9jwVd7s
 EZ44d2RYW6hoqhvWavwzQ1iaRqRsYpiS1LBXOx8YBqODJeBwWT4NRf0wpF/QmZuXBSuvYdGtPaN
 Ke0sZ0arewIWldwVKF+d7LaZMvakqbg=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23e535 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=YF1FUBKCHCoxf4kldB4A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

The venus core clock rate on MSM8996 needs a matching voltage corner on
the CX rail. Allow an operating-points-v2 table, as the bindings of the
later venus generations already do, so that the core clock rates can be
mapped to CX corners.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml b/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml
index 389b545c9631..84a8cde0008e 100644
--- a/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml
@@ -46,6 +46,10 @@ properties:
   iommus:
     maxItems: 20
 
+  operating-points-v2: true
+  opp-table:
+    type: object
+
   video-decoder:
     type: object
 

-- 
2.47.3

