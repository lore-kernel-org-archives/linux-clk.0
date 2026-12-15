Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359761;
	b=Jayj6p7gL4UIaW1KyZManUTWHy2wWaFmTjtVrLKaxKwr0fuejq/BOwP7U15uzOwEaVni
	 oK2vlno+5GFyBvJynMHyBrTF5YXbXuorQGwEdKvg98BoEap6tAWGZWDqLEC5NH6motBPb
	 kJaVXgQ2lmGtNG6sOLAA7WK3H/1thKteQSDl7/H5GBg5TL/YcIs4GYS7SQ97W36N5PVZN
	 jYEA11N8jd8lSiwrpQVx8VxYIjoT5L1gfHQ+JkZZb6ZnDjID3v45wlDgJ7imHziz8XYkQ
	 pldyQ3KaDfR0QcUj4HfnsKoi6hjHlHXsB/A8ePFifgEDey3Pi4dK3kPRxmi1zi743ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359761;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MYz/SbZwzlPQrsPnckLXYZzXEXeY1x6xtQNhZ5KAWLk=;
	b=3EuaFCBh/NrOD2uUb4YXu3sxOR3kIcbXH42sAoIbqUSlozspFLP/iQtp45/3r93bBesG
	 jG/FfTQDY61MOkpqNRUa4lubSkXeJJGUve92YArnVbZYgvQ140cEVI9E9vCBxeNML/Qt5
	 eXCp4KbGYjSaDRqe+Vr+5UnYFySuJdWzC0vKF6GQbSoFHYScsLbCcl1NuJu2JiXqaPk0X
	 cGtCWn3AzO3haUsaqxSBX9DPiik0WM2zl2eWjP5RPxgwWMP1DwzUIMbRnjvEuw87cywTa
	 1pWh+wA1ehNignPC5WvpyguMAve2S4OUgoqrhtlkOfR/fwv5DROHq88f6y0g9Sdz+Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QktTJfuF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YkRQFji9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0154606A31D
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0154606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QktTJfuF;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YkRQFji9
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwxqg3110046
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:36:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MYz/SbZwzlPQrsPnckLXYZzXEXeY1x6xtQNhZ5KAWLk=; b=QktTJfuFkE0AHW9S
	xpwJk0bKVQriI+3SsX/wZNvZUn24RhdqtRWQ6Uwo3y78ukXkeXjkfeNGDXQP/s6P
	/nu5ZMMKRAEl6M6onvzvNiI+gYCYHywixf8RN/+n1PNZGTyvqf73XiDhRVupuW7p
	kXP6/1tHUUq7NGB+1nYIs1/2tZsg4rAM3i+rjYD9/vr5m9qnd4ESB3WWFT/1wkvI
	atgOTkFl/e/BRw92t/0XK1EqaLjvA/n38dPSRi8DVL8jSFHe+EbeeS5thBbDj38D
	wODcf41gRrkOiSJBs3n4+Snvn/ZVUMgoPVKMYqvpBIYrK2YHLc+vD5BkyznU0587
	omO4NA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy43f7e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:35:59 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e0a55e4b4so216008241.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 10:35:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359759; x=1797964559; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MYz/SbZwzlPQrsPnckLXYZzXEXeY1x6xtQNhZ5KAWLk=;
        b=YkRQFji9iKTtOA09AbWwWoz4HyWfLOGdMXdqTdDAaEbNKYvrjWCFNuVzCpUKd3AdQb
         n1FhH0SS8vo8J+zXDPjcq1V4UVp2luxnIvrsuNzJyugWALeXrT2Gu/bShVBs/UaZVzcv
         znvcT9kL0kE/hTMjHhdZfHgKHiKazVSrc4oXNkr/97rNk6J7OZ0NYmwNPkQUVw7XWgiC
         FhhQO96aqXEIDlH+iquQEjXXy9Dro+Sc712dDSFy9LpuRcpYHk8grQcnwUjboZv8J2In
         fHN4T/vbJpm8lFrbTSrKARBqzsKyoB+JWCr1oXki1QLr8OqVjxGQqqEBOst3I8oNQatX
         AyZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359759; x=1797964559;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MYz/SbZwzlPQrsPnckLXYZzXEXeY1x6xtQNhZ5KAWLk=;
        b=GAewooqUXW3PjIFniqYPA5DwseO4LaV5q/yeDZEOwy5cpOZ3JGXm4q5lCyWYu6yKkp
         tHO+QB+JkXINXJrI/le2basTJjznlNSoamV+Z0euZEyLlq8mGlyLT21PlFtKRFBAnADs
         D5zllnuChOSLzrt7GBdduAFNNYHNQ9c4WrWiFVfScRbDj5DQPTXvwVtSszy/DQ8qjVcR
         dleo3ZwYRBkjpkqACvRsnRNOeRbAX3ZvnGX52k44uyN87sH3sFFCxDiaucUI+DRcZ+u6
         K5hm+5/NczaQmcZbZNyxjFXPpNsXhefbUXei4smV3wPy2yu4q+MtfHDen1uiRdm47VfW
         tL6A==
X-Forwarded-Encrypted: i=1; AL+hErFe/ia9V6SkG6VQGd04LhcU/B4scJ2wMGu1f3/T98siJenBeuCe2djNghLHA3JS2knH/Akk2Dz7e1A=@vger.kernel.org
X-Gm-Message-State: AB4q+uE62rL+lHlGu8uJ2KFyoHnO18hEUMRJhRO+z5/CrooQ6HvsC9Bb
	DVNwLfjnF7vAJ2lF24HdBXfB2W21wJJvORO7VRXKvWya7LwQlGRZ5RSo0LRlzBqhTNjcX3Gw9Z+
	EkLeHNZAEICDqMHA34FE1NvasdR0bImHdSuV6Jp9V9Lg3+OUDWybru2JP56huucA=
X-Gm-Gg: AZFdTZeTQUIpeFb+YVBS8BVhORUK2LQYYAyMqY3zWHccjabENv2bAQdfJE6VLNEiVr9
	bVH2n9IOhoLtCof5CW8/Mi7LvLQN4vyJGvFq0X80xNXQ3+/hlMPKQkDh7Hn/4ANIYGiJatbUEz9
	vuUpZVzwCWCrefMvMz/EPQXTFg2BiFVN12Qdvy2/Hyim6gs9oTVstBkTUOM/zOeBVCQVI0V7MDb
	Ni0PqW2Pjy6N5DuB7GKCZWmEM+gM4tfCcVA85w8popUOZ1O0Wu6//sVkKKv7GYli7tJUsZ1qybq
	52GXAUOcInOLM+xdwK2Lr/Dof78utPIADXFzMNdwVuBPGjXwK05iCyOew7ZIU3twi32VyLBVTz8
	Yd1NgpI8VnBwKfhofJRggDeLvqx+UPiNODEHCH/Cmj96/YDM1QDvJEruHITgJS98PfK18ECLDAw
	==
X-Received: by 2002:a05:6102:4bc8:b0:7cc:118e:7bfe with SMTP id ada2fe7eead31-7dbd021cd8emr307136137.19.1797359758707;
        Tue, 15 Dec 2026 10:35:58 -0800 (PST)
X-Received: by 2002:a05:6102:4bc8:b0:7cc:118e:7bfe with SMTP id ada2fe7eead31-7dbd021cd8emr307109137.19.1797359758005;
        Tue, 15 Dec 2026 10:35:58 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b994ad4sm173975f8f.12.2026.12.15.10.35.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:35:57 -0800 (PST)
Date: Tue, 15 Dec 2026 20:35:55 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
Subject: Re: [PATCH v2 16/17] arm64: dts: qcom: maili: Add GPU cooling
Message-ID: <5e6dgs4tdhd5d2f6aaoletawdknwqadxpmvrwsrs23aw5osuuf@eol3j3kew6ky>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b21888f cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=3W1yRxDTcY_M_aWfLUwA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: 3koB58nEVl18c1gGs1jG6kMA6zHKdhlc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX2JOXVn+uGJvF
 lhaJI8eaxTIeQKaJj6UBeYfvuyyoGFRC9UQx2l//9iwJupX+2SoBoQ6RVVaglJvtjbf83DwNWAL
 QMfcgRT5cSd/QOh4QeiPT+/UhExEHQm4TvsTuZfh/+ZrHXSEwBVz/oGvyuVxMVihCpf1U/TJdzG
 SMPb9S4brTl3eLA4M9Bx/8jP8kXPsshJIb40Ywty2dgIbfLUhS6RBov6v6PHCtzMKgRG84FYi3P
 ePZyNTWvVFV/Bwvk/u2tyip40xgK2Jqel5zxm86kgwGs8rvTbrOvFXnYSbZiT607j1N4L5XaxX/
 sMu4tAMxbwiRXDHP06U43MHdv+GR+gVRwnV7dCldsMIAEG4CmllaCAzLNBGI2qyq0aL3CwSE5TK
 HPWcFuLu35cd1YuTH01BihJGCHjWqQFjlqfKNtZ6G2lSMJuNhudWHl7JLjB64IzXrmuvgQIsEpK
 qx8HAYkPz/bjnm8VrpQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX4GyW1q54MDqL
 y9pVG0XM7gqlhbA/btZMtB6VauJGADbRLMQ2xGoQ4fgLQ5aGMIfqfA8WaR0T0ghmFTyDUANb/OP
 esK9Il9/mHGdkeaZTsS7H376FY1NFt4=
X-Proofpoint-GUID: 3koB58nEVl18c1gGs1jG6kMA6zHKdhlc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On 26-12-15 19:00:41, Akhil P Oommen wrote:
> From: Haritha S K <haritha.k@oss.qualcomm.com>
> 
> Unlike the CPU, the GPU does not throttle its speed
> automatically when it reaches high temperatures.
> 
> Set up GPU cooling by throttling the GPU speed
> when reaching 105°C.
> 
> Introduce a passive polling delay to ensure more than one "passive"
> thermal point is considered when throttling the GPU thermal zones.
> 
> Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
