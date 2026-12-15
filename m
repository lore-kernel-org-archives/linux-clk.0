Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336068;
	b=wAlGF+96ZBWwqeokn8gyzMV0D6rYMaoI4Y31qtGpuUIpI2vWe9biJIIkWI5VbQbG5+1J
	 8pHh+fl+U7h8BXtavPPWS+v79yrb+aOzvCWPVi5Be9Xhet+voqKKftVYkvn20QJvwcr+j
	 D6Bdf/y6C0hjDUzz8kwylhr2kF/95gLODxKR2Znwwa1bRwIk8o2r7Uq5Mku+ce9NTAZ+t
	 DkY/6tRwASGCMvP5o68pYzVffRDO79diBoccD5BUuAbKoDUgTQDAr0YQtMG8iN4s7giEC
	 rpnqWOJ+ck8N39SAWi1BaPZWhGh1htvXHbrjcIDxMD9O1XkDUuDaZ3ODWpLwGdH3WEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336068;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+k6fQ3EpCbIfQd6gTTK/ZgqvwKG2E9Zp4dlQ1x2SrO0=;
	b=uUtvh0Ou4h0phk0kjzbOCHpuNzWAFPG3NbgCiNLczTb15X6JDwmucM8G26QcjRVSdXRX
	 X4T4AjYO4LuQtMW75eM6lD8FtbQGaZm7D96TrAzs3ZrhdwUsflRpONfzwBtc39z8i3KiQ
	 1DilEoNN4k4mQ6sm6vkp9btzmfZ3KKWSr69neFWdbor0QRwpi2KlnWADRNQOiISu/B8sO
	 tvbJlmzioxDZdsP6JXYbY/YVWGQyR8zFfLR8yrR3VxEh2UR9jAafUDZPJ3uN6Xo937rj7
	 RBr3ujzfs0C4bGgSSJBtAt5cYGRkrcLVHeXOdjLqm0wKgroTFLABJVXsSF4xvV2g/jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D4AY7oj9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U+Qi68cG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39891606A321
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 12:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39891606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D4AY7oj9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U+Qi68cG
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAcXse4029521
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 12:01:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+k6fQ3EpCbIfQd6gTTK/Zgqv
	wKG2E9Zp4dlQ1x2SrO0=; b=D4AY7oj9p/+jZjN5HBzXZuB0W2t4G4qA0d83MsoM
	kYo+Vb4fdyPPrbMKHARV6FZdoNWFk8hdHGCBKMlP04hBWVVbyu3HglUZ23cUN4An
	lZqsbNolnIVEoEEkmFpy5oZ+mtCq44pDxIbWVUUXzulpJrr/Umpe4Lnz3zMPAv+h
	6PPpxDZouuoc7mFrWqIPlsvDwemaRsa8EajFkG08H4xhxQCkTcauGe1ZmlR8BYLG
	wifQoHEwd40G7WhDX7/UdEZ0juN/gGJq1nvmN80oLCA7n1psb2vN5C1NG72tNfap
	EO8fP6TLkp441GrwhIgn0bZiAvmIxOdKC6wUuJfWlji/CQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09pgj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 12:01:07 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-91c6c1e082bso17456916d6.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 04:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336066; x=1797940866; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+k6fQ3EpCbIfQd6gTTK/ZgqvwKG2E9Zp4dlQ1x2SrO0=;
        b=U+Qi68cGx7OoNWYWP8kDaI0KNxU0ZPeUpFuDtpJBwAtk9IyCdNNMAWVonN6S/JxyPx
         maTmJtlN5hjoIpAeXrq2KvVZDOndqvkWR4AlNeVLtyOHAa8/epZvRnU98uCwHxgl9A2v
         5YXK6Wj9X3ZnB1cAhqOA9VnjpEJN0D0JZ4jAb9s8uwbn4kEWAIwnI40Dr98cAqUdA0Iu
         sr8pwKsocno1+SaQmOQI4bKSZyatqIS0fAJ3fZNuEP+oul3kHoZ3PCP2ByJeBGwQPlIl
         3qbxU/HYXElQfnilxxlAfp+ibcbTyEmQcOcOrxX3ae4EcKahbgnUB8gu7FkBCgl/SGlI
         mfvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336066; x=1797940866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+k6fQ3EpCbIfQd6gTTK/ZgqvwKG2E9Zp4dlQ1x2SrO0=;
        b=PqMp07E4NqkkQLnb7rkYp9QAqP1P+D+eB0SH9rI0/2s2VJMqCuPzTgp0JjsVjZKzce
         3fj1J7cpBsx6B14GCCNBZx58d+ls9Z79terpv/JZeWECVU0ZT/t3p5mo3KlVu+tIIPrd
         tqu1J7CX1B3OToJKz1sUV5gxGj+FeXt6p8XQ1AAbyQjvaVGCeXHsVgBrODYAYv1n4WCD
         PAPc7CtMsCg8PH8AeRFv4VS517mo3vwPUDNeMjehox+6MyzXKLr9chOHOicDuuW0Kbdt
         KCD/h/BePXMOZIo0wvXS43Mzd8M2uMzv7qvjwy/fhTf8OvpSy/+GAF3Fni7I0mbtm8iK
         s22A==
X-Forwarded-Encrypted: i=1; AL+hErFxbDru4IK8pxSu+HsnBLqsxzHzzXxY/PTEVP+kGrep4LuedFLokWQW5ySFUHITKywTN3+2B7St2g4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEz+E1CU21pAxuViIwD26VWZgbB2zCicmIKXdWO/0TQgUpsfnck
	mBsPj5BJCBTwLtEp3e0n3SDMR5W5TKrx4+amdiCkGOfM6sinrkIEJk2YZUSndQhPeKGm8IzZ5KW
	j+IMecdKj2J1pqUFQyd0rzY9UHCwdCGljbgCb8HlEBv5aBxORUd8Zgtwymds5vR8=
X-Gm-Gg: AZFdTZceiKOeKX2o3m2E5HwxLgUggLXamCRxQ+Z+yvfn94KtJ68weYB7T1Xf0I68hrv
	CHmhEWmuKQSZEQHeGMN4QabRfU42Akb59DKnua2SAkPIOAaiXxW3Tjqt/M29CJ18Ov/nKUMnNgR
	yH8DQ+7TfIcxHebhVBdnp/QwHa3chJ1v4ekL7Bx4E0XppEUsNV3dY3V+ywuabM3Gq9J2aKHraXj
	dD6MqmTcl3fwPDNjzvEgGcHCyV18lDSKAzhs0U10EFSHKvUwHb8P2CE2rZNkreRpiU//RcJZ/8F
	JLHfIDbzaH3XlvNPfMzqSF1kxDZdoKa5nePJqJdeN9EFk7v0dDNV7e4vb25MqRjRrF1AmzU69Bd
	Z4okTmgUnnBB6Frc2gK2bU3WqATohEt0w/6yPDZyTdTL2IJ7q/Qsxe2GgVqZtk2dWRA8S7BXa
X-Received: by 2002:ac8:5995:0:b0:55c:22b:6b2 with SMTP id d75a77b69052e-5602fff3097mr37200511cf.7.1797336066214;
        Tue, 15 Dec 2026 04:01:06 -0800 (PST)
X-Received: by 2002:ac8:5995:0:b0:55c:22b:6b2 with SMTP id d75a77b69052e-5602fff3097mr37199841cf.7.1797336065558;
        Tue, 15 Dec 2026 04:01:05 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e9eac2asm2816069f8f.32.2026.12.15.04.01.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:01:04 -0800 (PST)
Date: Tue, 15 Dec 2026 14:01:02 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
Message-ID: <p7uly5cyijuc4qv7hebai2mfkntjzxfpaaexwuf73nv7safpwf@o5d2zuelxetu>
References: <20261214-topic-sm8650-el2-clks-v5-0-02f2fde714b7@linaro.org>
 <20261214-topic-sm8650-el2-clks-v5-2-02f2fde714b7@linaro.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-topic-sm8650-el2-clks-v5-2-02f2fde714b7@linaro.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX8eykA2t4k+ll
 u48zRsyd4UuVkI/qrlZ1qXv2ySSIKLeI6kTd3o9iWmwL3jkscBaoGk37CrIEK5B9SodcV7KUnkn
 hKEjudBbqD/sxmslr1H55mEpIqbUNxA0qUD8IRnJCtblNgYJx+lkgAuCkhOgYdaleFi/FNN5Osy
 k+kF7NMjnryAQAQskAN2CLme+kuL9MY7dzE3XY7zy91uAhLXFKYobn8mbvMLbu4mRr8IyFeFRJo
 4DsFCDye7WPJGXxKrMN76gJuqqDHvLhlUxPhaUUjb0sQNjyho2ZspG5KTevgUbSUs4mLJcR7+0+
 xT6d9gv+UV1b6eingZ5jNpSVXR7dVpDau6Q0yrKhJCLb2i0ZGhwdaw6E1knoE/2k8ZBIwFkr2my
 J2ibkHCMUn42ggUszj79bQuIcHfbJl+BgcBYVHdL0OSDAHFqC2P5GFOYZUzy3btIBU1tqmQRzSJ
 J9Hje7Nl895bULV0uDg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b212c03 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=Piwy3_x8gJv8BfUlGC0A:9 a=CjuIK1q_8ugA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX6Jlo0z5+FoQh
 +m3AjEYR6odAWa8TtRFREYrScrru1sFuLPHcg09Yuq/gCa9CsM6XNdLdIyAl6alInGunWw+/bF1
 /5reouuN4aPpqSwcm8YOY+3pvPljOFg=
X-Proofpoint-ORIG-GUID: 93d_DY92aHw-g19doifagiHrraAU9AVi
X-Proofpoint-GUID: 93d_DY92aHw-g19doifagiHrraAU9AVi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150047

On 26-12-14 18:44:58, Neil Armstrong wrote:
> Without the ADSP firmware, the LPASS clocks (MI2S bit clocks, codec
> macro MCLKs, LPM memory clocks...) must be controlled by Linux.
> 
> Add drivers for the SM8650 LPASS HM, core, audio and AON clock
> controllers, the HM, audio and AON controllers. With the audio
> and AON keeping their iface clock enabled while in use.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>

I'm a bit worried about what Sashiko is saying about the CCF
prepare_lock related ABBA deadlock.

The patch itself looks good to me otherwise, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
