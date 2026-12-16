Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386997;
	b=hyB0b8FVTXXo3ib9jZu2nslvATCLq+pzIOR/u2rka55iskFoTvklVxV12wYhIbiZEok8
	 53Y71hk+jqZxVFleQh8Sqj8ZLm3UXd7VOAaBvlyvzYAt0SWibBzEV3JeLGcLGy/DuXRJ4
	 u+7Z7w4eyDsdvWTrZ9LglLwy7WPVnLDwssSgl9NPaHdEg52lDZCY6f6ivsoKyZMbnUvt6
	 xijC3/QMR6dJBNrBHq+args++pV/qkXiBDEE14obSC0SW0lNG59Ea55XT7BqVcEHQLQ/7
	 t1BqQaO8LX+DHZBzCR7dnYGcCYU7tlQq2S5Nm1jps22Kled+v57xekyIg8ozbrzLGnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386997;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=s+2PCtq3mIucWLX3R4Rx6qKgZdGUVuBs5Hx0e/ecgDM=;
	b=YtcynqzcWjGiahkZoBxQ1561M3yiZy0fsC1A2CEd+DHGWai/U6bgHa0lyoY8bpxBmAV7
	 urdCGMDWPPxmaolyYCFY5GSSIER06veAWJWxCLu+BqvWnCDFLwsPdSzi9NbbbqLLHeZcW
	 Z7dfENdE4LESoHL842wmNIpstotZ53NS7Kge68j/LfHkTUGNEdJoXcxAULv35neUSM4Cn
	 tQawSj5hPF5oRQ9GZsxn+m79wh1+AOEm2heJ12l/GYQ5I/0UhT2TiarYc6ei2u/P3K8iB
	 Qga0OtOzeUCzjblmds7h9LKvFCz+rOjETfXmtQUxsy+snOzSfTuWyJVsLvkcyTvyz/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AGMgdzeA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AdvNq36x;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B5D606A31F
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 02:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34B5D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AGMgdzeA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AdvNq36x
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG244Ng733543
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 02:09:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	s+2PCtq3mIucWLX3R4Rx6qKgZdGUVuBs5Hx0e/ecgDM=; b=AGMgdzeADFqaWSzk
	kRui5DwVumaFHvLoGj6B1Cad1CY6jjBEzcVjpDzhTPkPE/3P8HuC4QDqjwvE/TWL
	/HOOI2RlpZplU1Kc++8eKJJS/LvWdAMwT29c5pt71sJ+7vytm4pfS2TfdL88gGHb
	fUF/XRXPhxwaA90QUOaiKgOQ0NKpXuoT4DWxrDFSkjxQgGt/jsJVhcYCg5tdII1Z
	CGifK0jWv9YVbMuez9zgd8areP9uFBjTEY7ftoRzBFmZQ3ZrMQCSz77kaVUZhX5m
	dpcJ6Y4RQELtl+UAENCkptAf6U+h4B1PGSz7eMn1K2I2ddZ/NdUiazrPqnYdPKAz
	Yl0Kjg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjg0jb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 02:09:56 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so1025403a12.3
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797386995; x=1797991795; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s+2PCtq3mIucWLX3R4Rx6qKgZdGUVuBs5Hx0e/ecgDM=;
        b=AdvNq36xrxsess8kb0LeF3IllH9ZNN2nEjXGVGZFeE3IpilzrGyl/BOjPY6sumhRr0
         NLFlRKCpnsdi8lRap/BgT+GuQ2OKAdBRmQT9rl8FC6DyW5QhUjZCOcFCQav35Z3aR1ww
         c17OGlbFw3Ps5ydB71dEd9544W6KHcyGOSvKZK1A2ogbQxOL0k05outoYHoYMaCMaX1R
         M5UFR5VmLJgrD9/mcZrvsb6Fa6ou9pqnBztbZOJbQos0Guq7RAHb3r8E5K6qZZqC0lDU
         sWQ6M+KoKlUzNil++OySZPDy8PQW6qoSd5lMW+i8TI7ZmtcyA0VQSC6aAKwrwK+SZXHA
         Etnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386995; x=1797991795;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s+2PCtq3mIucWLX3R4Rx6qKgZdGUVuBs5Hx0e/ecgDM=;
        b=1KhLLaW1I0eoi5VOgs7LWCUD6KayuB/2Whm0apUf+qqdvdjl/0BKSp+b19YONEzMZo
         2Jwy+cxldUIpssOuHqBeknJq1tWALiT/h1Gq3P+FK6too7X/ZMQaTukh7sdROG67Q4Zx
         zfNznfig9vGB8ynIiRSEZ2eh0O4+fUKKopFXOpngecm3XxIoEBzqMcw2V8xj0japOsXH
         6ioqJp2suKy14Bit87c114G5wnN3j+iavR8Nka6HBWZf3PtclG9jTW7roPsv/GdARI9d
         8ZRIMs0pWPxGZvvNsqdg0fRtUsJzYuIKMgFlWmD0rJQOCLqLsN5tXyf2JG8anAd6lCxl
         2N/g==
X-Forwarded-Encrypted: i=1; AL+hErG5tslP5+SbgY6D5z0Sj9iTAdccf0ljd8XkU+XXHs6jYPw48qu6HJydFMboDVAHut1DLEqMBlvt5GY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAJaH356kwvnY3J7aLJYgD5zNxjazITz4ndsuU5vDXhPa+k+TZ
	MMBPQTum7byWnGQElLhV1nZUCAbm/sIPFtdwS7LcW/LYr4i0l/nbKPQuVQ1sEPzrNXSwa0VGlx+
	DleY9JPghTLBcu4/EzEOs2GiQMy9z35z3w28jWboVh4JovTSukCU0g/6pgMtN/w6a1rpMg6Y=
X-Gm-Gg: AZFdTZddpmyNFLzjxn+P4XZWl387hGy8qieJ84NiWqwaB3LN9ySTquIKZ1DsJceetgI
	Qehsvt7sXR01gSNSDThMnzCm1XqASRyW+uoiKxeqx48E7KcyV/D0L4HogE2LB8LWbJhBZv0YCgl
	L4WHCjTittwGruI6jlH3VgMzrYWIr77bAaPVw/OQzJAxG+Rji3rIOPYcum3c+Ib1zFDixmC9axO
	RM7GKdcAay7EiSEovHV5pZOfMQYaLh7voMjPtarHIIdZ6p+yAu6sfh7QTtje8Eg7frHEzVVVqdL
	jBGRMgmvzG5tnqwp7D22SGd8IQ6OR3jGJ97/27eGtWuGCvBrexGOjBlhIzJNdioxh0UJPcmM/nz
	xhPgpt/qxS4COnwhfL7zvEemZPb32VeWUAyRYcro1Er9VbH/uUqp8TUnXY7QLi+hiQKnevr7Z5g
	VvcxWnxKI5Jo71
X-Received: by 2002:a17:90b:41:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b94c73a07cmr422970a91.4.1797386995262;
        Tue, 15 Dec 2026 18:09:55 -0800 (PST)
X-Received: by 2002:a17:90b:41:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b94c73a07cmr422951a91.4.1797386994753;
        Tue, 15 Dec 2026 18:09:54 -0800 (PST)
Received: from [192.168.29.32] ([49.43.231.14])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbbedfsm7061839a91.12.2026.12.15.18.09.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 18:09:54 -0800 (PST)
Message-ID: <7e9d128a-c0db-4078-aeb1-78d1b288df6e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 07:39:46 +0530
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] clk: qcom: gcc-shikra: Mark DISP HF AXI clk as
 CLK_IGNORE_UNUSED
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
References: <20261215-shikra-splash-clk-support-v1-1-fa343661a749@oss.qualcomm.com>
 <41cc19c5-2055-4386-83ac-55f3bb290b2a@oss.qualcomm.com>
Content-Language: en-US
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
In-Reply-To: <41cc19c5-2055-4386-83ac-55f3bb290b2a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 2qvWH9iqJ9z-nc_xyyXFjPujmtD5Uj6d
X-Proofpoint-ORIG-GUID: 2qvWH9iqJ9z-nc_xyyXFjPujmtD5Uj6d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwNyBTYWx0ZWRfXxDKZad/M3j+N
 MAqeFi2iz3VfTzwagqXyZtB9o8svSFYOlULgVgS1ao8xFt50ym7Xs5rY54jUPUQinob+ZxbLDgi
 Fi7zk2HEouSvrdP/5pzyMRkWzsjCPNo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwNyBTYWx0ZWRfX5FPYySrYdbmS
 CP/qJ0NJQW7ELJ22CeUdACa99wAklgAUET3FegeCcr6JU/zz+KjCEVJAZm686uzL0cQFW4xx2wa
 d7gmFLjAThgmTUT9yQhTQQABwIQie6xDnR0rUm9XVmNyU2ZK41mllLA8YxGsrH2J/KHXybE1An3
 MUaC5JJ1omI7HFWoOHaIW5V0A++oR6SKrqRsedpsZhAsfDD4wtvbvnW5ngr4sbV3CFpPUVfMgrS
 SPRm9Vd8qwHqpthIRcQ8lyaFc6WchJN4PGWmtbAR3Wz1hk0yoWGsSi9Td7pqGtbqrtGt+GMOeUl
 Xaxet9mCBvRX/G7YaJgPrLv5fQ08G7w4Xe8nMdDTIfvsmNcHUmSjNWh3gD4Qj8OoXh1uNvq7B8w
 vHaiUqGvKGoc6KpDTXEcsvRdc8O7wkehHlSt+wKaSGTN/qvBqWq+1Wq9oqn0a2zc2g79TldGHvC
 cv5M4l8d0iU00P14qSg==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b21f2f4 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=PqePdxWfRigZv6JK1aOqrA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=pGDqv94-vlZJb1X-GGYA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160007



On 15-12-2026 06:56 pm, Konrad Dybcio wrote:
> On 12/15/26 2:25 PM, Imran Shaik wrote:
>> The bootloader enables the DISP HF AXI clock to drive the splash screen,
>> and it must remain enabled until the display driver takes over display
>> management. Mark it CLK_IGNORE_UNUSED so it survives unused clock
>> disablement.
>>
>> Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
>> ---
> 
> This is a band-aid solution. MDSS already takes a reference to
> this clock and some form of sync_state should handle it
> 

I agree, since clocks sync_state support is not present on the 
linux-next kernel yet, added this to support the Shikra display splash 
screen
requirements.

Thanks,
Imran
