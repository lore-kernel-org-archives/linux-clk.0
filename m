Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645541;
	b=vW8UdiFiy/9j6lr8eJyIa/dGJ6PqsF91XZxvfjOnAxLECmRX1M+F8LPAyepSR8144VhY
	 l3h2EbkbkZThCQXsZFeaghbcaSmBFndYFkOGKRm6w67XdolBFqEVS9usrtU/M+iGI9Xxf
	 rLPMRQXD88v+Wi5S6LQSkyaCqj36t0DLBUmvNvG9rEtPTGTqzt4htXarX37lwXC7DY6eU
	 XAKNvvuKnZG40r26rwq9cwxzbVQxQxsTdOAKJOrnxPMDyfj2MUJ3MjS5vl4sBLg+PPA2C
	 RFC2ZQk474KxDhSJZqs66UJGz72RLYtw5V+Ul0ccJMnyGTYhk6voTXdEESR4Q6VRGwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645541;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IYQtmKEXw9oF0c+97kmd80+heOL9rRQgacOlbc/ZUXM=;
	b=fDd0uadCQGqsRM/I4s/HkFzgJzPuA6ORJ3YdiYU8xseCIu6Xw/frtNgjaHOae/ZFM44W
	 vD2LdV6ccfaSCLIiAoDEK/ehcx29QeEbCUf622qxAmWS7MlMI1IGHP+8yKmyAV2EuguSQ
	 4fb2/LvAs6NyJ2EICESaSnFQQDYB/f+gbSMpH+DlNNzriq0uTwbvsmHo2+/PfPXdJvVNR
	 BOIafy/mRKRWDRDB570PCjnPo+DVzRTuqS0kqTGTJHZr/XSrfI/fguCg1WohJUBUc2Jea
	 H6Ck7U0LIe/GdpwqkjXrEjlz5qohOn4/krjNGNd7jzSzXKg8Ezh06TsQ8dNbCrlB7pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WvC9gXtG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jkGuAkhq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B83F3606A321
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 12:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B83F3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WvC9gXtG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jkGuAkhq
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7Arirx3839691
	for <linux-clk@vger.kernel.org>; Mon, 7 Dec 2026 12:12:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=IYQtmKEXw9oF0c+97kmd80
	+heOL9rRQgacOlbc/ZUXM=; b=WvC9gXtGfG8oJxwJbkrg7s8iOx2sWH4JbPyxUl
	JOHk/TidQQTWPh08ToIaaHorhCeAQDq280uEfeBOVP22s889JO9Z/aZLvtqw3tXm
	Rvpwd1Vn1UUOor9ZKvJrXG4C7ykcgWFLCn6s2XFpJ1gLuWwZJDkr6hZUY0CoP0Pk
	T5P7Cq/0PtZ6FxbUa0nUHrajyHw9hLgVT6oOoj7xnLIVvI+tRLktTWCBdOylGo4H
	FK8PuPsvrFXzbrZ6efmkSlqmmpzI34RDi/oXhxGRhC0onHW1sCPpZNpFUJbuctoD
	nOhsU4xV4jOO6iXAsCX60Dz/aLNDldtAh70IP/tfjbJLSTgQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew89e2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 12:12:14 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db1419baffso888671137.0
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 04:12:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645533; x=1797250333; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IYQtmKEXw9oF0c+97kmd80+heOL9rRQgacOlbc/ZUXM=;
        b=jkGuAkhqzSHtQKXIsyQg0M3hiXj6cYqOx/7Tq9TXcLCxESNM2oEI/TMMz96iLp7oPd
         /jkTY90ho9rs5QWQIRK91liK/kpozj7Uy6vwtECeJ22YVF7MDxBI4U6VyK+YASSVBkIK
         Yu6Q0D3dvy6AayRyZmqeBFc3g39NZ+z5uk1WXpe1XRvGHdJq/vMfhca6Qy2SHibpFO2f
         MlXM66uCLzmUZuPav72A3W7vNKG6e76HZVpDCx2AftJKwCkTxE4IkKL2QAz+KycCjsJa
         8so6u4nGePNJItzZOPHQafCLhakHGusDlJ4fj/P2a96EgidwX2Z9QxHFVCK3jNsRJI+d
         MH9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645533; x=1797250333;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IYQtmKEXw9oF0c+97kmd80+heOL9rRQgacOlbc/ZUXM=;
        b=PbP/+JcYwKXB8fKSUS/QinIVLYS5RaWE9akGbfbPVAew8VscnxfHzdiqmfSh8jRfXp
         sLi2M9AcMKqzPUgjmstpQay8NgtA/fE+ENShehfSiE9cvtx4E0lG7BFqAaf70YBTUpql
         OO/D9zSI62NlKWVGA/73uhg8KHOXSk77fqawB0Xjafe6SF8eD9j6nsWTcsoxIztnLii2
         M84J19CzhummNpWNUczTGBxkGQEFv2dlKFnlcToB1dn0/xiZdbeUzR/Yndk5oEfG482H
         ALtLNbogkQeYnHtYN4ixeOMOdBcxwFgeaPvJ64NgzQ35qBnptL4Ycwc/xRtJn56dm3Ij
         75+w==
X-Forwarded-Encrypted: i=1; AL+hErEAVtyM4iGvXCpcFOraFHOC9XErFSgrJpP8mGPZeaK327osz+u1huAJ1jCqJqkTeC+55sADIMY4SMk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHI7dlQl9wLWiSi9+1ZvQXLwWLa0mj+uOTVHjsEM1ILx8J1aQP5
	uZoTTyrtHEzvktZ8tKEK65tLsvmQHbuID0SzZfsxwOKw4BvbppvBtrGFD3ds6+p1TpfX0T3Etsy
	TD4Fj4BwXw17VBVK/FHFYPVWkRhQbwU9Y/wEZWn+9V1bzSym00pT7qH+47nr7y18=
X-Gm-Gg: AZFdTZdqofrrp0XctC2M8e7fECybuIa1F21MMmRXXsv4PdBJr7IP3Gc3yCMeyHhNmYK
	klBQLeIXEYOKFkEK9DvMaMEE14wz7k8RcmWAlfTqpfF9nZvUnxUR/tRm6tBg3YpHn5MXdIKRDEm
	ul73Ycqb0AbhY/wRTJmsZdO+A3ZhChLMM4Pf+3U4ab+FfoGxF+cDcJX3nNTIBppj28nOxtcwJEs
	U1L99+we2aZIpwP/Vqa7f6dFjcdMZuhLLUL/LlzN/LSXx3LLeNNfMeTjOwNQCtBiSRm1TwIqol3
	RvVKRS8qUHiT9htZSDAc5blwuFVZjzhpE9WYBgSVymAm2z4wVGDU167vdo7zvAvaIXY4U3xL0u0
	84nOx03PwBaSHhDj3A65TDz9Xk9XFXRdy87Wp+F6EJAmC4wagnKJt+04m
X-Received: by 2002:a05:6102:2921:b0:7d2:c786:5a95 with SMTP id ada2fe7eead31-7daec74ca6emr8610813137.13.1796645533174;
        Mon, 07 Dec 2026 04:12:13 -0800 (PST)
X-Received: by 2002:a05:6102:2921:b0:7d2:c786:5a95 with SMTP id ada2fe7eead31-7daec74ca6emr8610775137.13.1796645532512;
        Mon, 07 Dec 2026 04:12:12 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm23018856f8f.32.2026.12.07.04.12.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:12:11 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 14:12:05 +0200
Subject: [PATCH RFT v2] clk: qcom: clk-alpha-pll: Fix the rate of Zonda
 PLLs with a negative alpha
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
Message-Id: <20261207-clk-qcom-zonda-signed-alpha-v2-1-79b8bc894007@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32OwQ6CMBBEf8Xs2SW0FayePPkBxpvhUEqBKlBog
 aiEf7egZy+TzGT2zU7glNXKwXEzgVWjdto03tDtBmQpmkKhzrwHGtKYkJCirB7YSVPj2zSZQKe
 LRmUoqrYUyBjfxYLwjFMBntBalevnSr/B5XyF5Bu6Ib0r2S/cpVZq1xv7Wn8YyVr+zbG/cyNBg
 oxE0SFlKd/T/GScC7pBVP6gDrxAMs/zB+/m/z/kAAAA
X-Change-ID: 20261102-clk-qcom-zonda-signed-alpha-33846a18d82a
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Jonathan Marek <jonathan@marek.ca>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Satya Priya Kakitapalli <quic_skakitap@quicinc.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4063;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=ACEqg/bxp8NMAFrzKnP1Fl0nkIzcoouFhzk8xrwpkeU=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrFqKZrrcQkdU04X6a2OgimvSwd71f0lnBIdAWR
 vBYsL5GFYWJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxaimQAKCRAbX0TJAJUV
 Vs+5D/9uHfnToweMUHy73vY4BXyieKay89MVQKvrtLk2DPqDLcQz4ArozfOGVutD38sDSafFo48
 A3UAzI22HiaSr/m85nZh10kdUgij8qZVDvG6a7veIbnAK06CAROhZZzDIkFy16yTvuktVH4vr+H
 GJEch4dDRUnT8NrztNEEvPzPEsYNqq1/k4hyRN67A78hhb/VSM4aagkGHIGt90RYI+xdYpf7Kor
 X8dKWFvm4o408f1jBRPghMPIAgXZicUjNPwCf8oxJ0AqvVXqST3abK3e7fXsCQCdbABnfFxUnt9
 +i7kHepgDIWehA/uJmykaocmH1qU68x0fXP5n7sub9e8yb/I8GFim1db6F8VKU16MSK1x+m9PTx
 /Q1ndp2XWbCxKrwvD5n44PCCnBJep01EqqQrbhI8uLjDyidb3rKDX4PAQ+QsEIF7oG7HMAaCx2V
 4+grcwy/lmWR3q6H+kyIDa54bFgh4r4binSSbsqZ6GDdhOfALaBj4UHoypNnEev0TTcD9fLCHij
 45X4qP3Kgf966tRBPmw3d4LH2pzKJmdWdl1wW3RWd44AHMpAZ1I5EMTKUWY6nHvnhrZ1acBWg/N
 2YpU79V18A62xLSGvXOwgDCx2VgP5tampADmEf475zu+xDzB6DWi4cnOC0L5wx0nWwfoCn5msAs
 zUnkkidKss+H2VQ==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfXy2hvbXRqgfH9
 8axZLjCwRk48v4c/Go4X7Cvoen2KPm3IfOswW45jBDvKxT+ZfJPdX+y5gUQgu55pspCikgbFkDS
 VK41/5qSyA0r2gVxX/O4zNBU7LHhpJg629Duxf/OGCI/BwEL5v7YjPjmMZALjKriG11uEbTd9EF
 QUJdeFD+UXE2r7WhrdmgM7JgxQzdlUT8DJeRAZ3ku74y/7pP2Iq0T8YGWSUfVckwlZH7RqCcBGZ
 154HSoMCkm0G5vsfKYiourWRTxffb2Bcwn/77QP3b85Px1Yvi2yfQe+Ec+BK7HWne+2elFqYt6i
 8GJNCs/zrcXO1fu6wz4Fn2t1E9ggl/0smGXgQ78j3u92mubPJZpGfJkImYwPesqLvFMOm2AUckz
 XnxWr+eAu11VHpoHONFnFyRP0tE2FaRjoQuJJWAs19S1ZcSgMIIVgQprfep6+CQbua2HiNgjjF5
 /PyNFChMXVQpfsfQ1Cw==
X-Proofpoint-ORIG-GUID: A5Pg81wB4QjmVdgrEDuRazRxsjkyZKDN
X-Proofpoint-GUID: A5Pg81wB4QjmVdgrEDuRazRxsjkyZKDN
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16a29e cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=c92rfblmAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=TJ_bevF6DlwBSmyl8QIA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
 a=GvGzcOZaWPEFPQC_NcjD:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX2nwSHsDAzT4i
 PvJOy2RXp5KkWoQ2o5jKn7pjyZk11I2NU1EGxNnkwSaij5fNJpe5kNaKXAVKsrGDBfXjNT/gw4U
 BN5Qm/GvJQsvTdQK2F0aIyqaGyDHYPQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070038

The alpha value of the Zonda and Regera PLLs is a signed fraction.
clk_zonda_pll_set_rate() accounts for that by programming L one higher
whenever the alpha value has its MSB set, but both PLL types use
clk_trion_pll_recalc_rate(), which takes the alpha value as unsigned.
For such a configuration, the rate reported to the clock framework, and
so to all the children of the PLL, is higher than the actual one by the
parent rate.

Add a recalc_rate operation for these PLLs that takes the sign of the
alpha value into account. Use the alpha width of the PLL to find the
sign bit, so that this also covers the Zonda OLE PLLs with a 28-bit
alpha value, which share the Zonda ops.

Fixes: f21b6bfecc27 ("clk: qcom: clk-alpha-pll: add support for zonda pll")
Fixes: 0c31f6a3ab7f ("clk: qcom: clk-alpha-pll: Add support for Regera PLL ops")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-17339f1f-7afb-40a5-96cd-70361917e0f2
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Tested on the X1E80100 CRD, which boots without new warnings, but does
not exercise this change: the registers of gpu_cc_pll0 read as zero
while the GX domain is off, so its rate is reported as 0 either way.

Prepared with help from an LLM-based assistant.
---
Changes in v2:
- Rebased on top of 17b4d47e826a ("clk: qcom: clk-alpha-pll: support a
  28-bit ALPHA_VAL width"), which dropped PLL_ALPHA_MSB. Test the sign
  bit with BIT(alpha_width - 1) instead, so that the 28-bit Zonda OLE
  PLLs are handled too.
- Mask the alpha value to the alpha width before using it.
- Mention Zonda OLE in the commit message.
- Link to v1: https://patch.msgid.link/20261103-clk-qcom-zonda-signed-alpha-v1-1-31559b3b872f@oss.qualcomm.com
---
 drivers/clk/qcom/clk-alpha-pll.c | 32 ++++++++++++++++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/qcom/clk-alpha-pll.c b/drivers/clk/qcom/clk-alpha-pll.c
index 9726e6ea7f5f..bbb6c12f5b10 100644
--- a/drivers/clk/qcom/clk-alpha-pll.c
+++ b/drivers/clk/qcom/clk-alpha-pll.c
@@ -2274,6 +2274,34 @@ static void zonda_pll_adjust_l_val(unsigned long rate, unsigned long prate, u32
 	*l = quotient + (u32)(remainder * 2 >= prate);
 }
 
+static unsigned long
+clk_zonda_pll_recalc_rate(struct clk_hw *hw, unsigned long parent_rate)
+{
+	struct clk_alpha_pll *pll = to_clk_alpha_pll(hw);
+	u32 l, frac, alpha_width = pll_alpha_width(pll);
+
+	if (regmap_read(pll->clkr.regmap, PLL_L_VAL(pll), &l))
+		return 0;
+
+	if (regmap_read(pll->clkr.regmap, PLL_ALPHA_VAL(pll), &frac))
+		return 0;
+
+	frac &= GENMASK(alpha_width - 1, 0);
+
+	/*
+	 * The alpha value is signed, so with its MSB set, it is a negative
+	 * fraction and L is one more than the integer part of the multiplier.
+	 * See zonda_pll_adjust_l_val().
+	 */
+	if (frac & BIT(alpha_width - 1)) {
+		if (!l)
+			return 0;
+		l--;
+	}
+
+	return alpha_pll_calc_rate(parent_rate, l, frac, alpha_width);
+}
+
 static int clk_zonda_pll_set_rate(struct clk_hw *hw, unsigned long rate,
 				  unsigned long prate)
 {
@@ -2322,7 +2350,7 @@ const struct clk_ops clk_alpha_pll_zonda_ops = {
 	.enable = clk_zonda_pll_enable,
 	.disable = clk_zonda_pll_disable,
 	.is_enabled = clk_trion_pll_is_enabled,
-	.recalc_rate = clk_trion_pll_recalc_rate,
+	.recalc_rate = clk_zonda_pll_recalc_rate,
 	.determine_rate = clk_alpha_pll_determine_rate,
 	.set_rate = clk_zonda_pll_set_rate,
 };
@@ -2998,7 +3026,7 @@ const struct clk_ops clk_alpha_pll_regera_ops = {
 	.enable = clk_zonda_pll_enable,
 	.disable = clk_zonda_pll_disable,
 	.is_enabled = clk_alpha_pll_is_enabled,
-	.recalc_rate = clk_trion_pll_recalc_rate,
+	.recalc_rate = clk_zonda_pll_recalc_rate,
 	.determine_rate = clk_alpha_pll_determine_rate,
 	.set_rate = clk_zonda_pll_set_rate,
 };

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261102-clk-qcom-zonda-signed-alpha-33846a18d82a

Best regards,
-- 

Abel

