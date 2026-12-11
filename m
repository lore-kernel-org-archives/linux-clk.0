Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994038;
	b=LiAjzg0Yt6WlfbeyP4gTflyeefsrZlzGtF514H75q8VcgjhloCKnvPhMVEyXvaWS5N7r
	 WhN82hirbVPUlmQTCov+Q/xhV3XPK+rasOeARK651RTBIff0bC31LC3Gsrisw/I0Hq9jB
	 M069sW36MUkYPK6IhySQqR34oXGMsxGGetVJBAwuR9kUA5o3jSt7k7sCV037xd8U7grhY
	 Rw4tUKOMlQ4ppq1H6a6YqxHrctCUOQYJzuqOD3OwRetHRP4Oic49IRsfO0ilM8DmFOScc
	 sN91pZ50XTGK0D8nDz01T0yHVj+JhUvfqS/NumLc6/JfZpntvhfF7cc8RWoUC1nTJZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994038;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3cKX3qgX2wdbQ4cDdxnSuVYDVpiChItdKyzlo2t77So=;
	b=nEhSnD+Dd8CSouoU7SIVgU4MSgQDFL9WwBdQ8WTKn9UZhfAuzoTXmXUhs4Qu241HAmrt
	 MOsjuxf2af5z8VhOSy9zH0yAG69ihtftCjF/LYJYbGVZ2P5XIiBdL0TOK5/PKSWca/IcH
	 EhEUGehph7PWqAoqpts3X925J58771dtwUkFpoRwnE/EaEKm8NKSI8aT8ZFv16fLlTtBU
	 wiidMoXS98doVWwXxzTC8+VP2VjZULifB4TN3PkGhrpcHh6JPRaYoZWePAAg1rFEYpbou
	 wnRgzTzjqsT8fS4yYamcs6u2r3Npm8nchUKy0uEBfuge7abp5VKInCI7u1Y3lFJQ4Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pKKjv3Oe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="QGYCwk/X";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2D6606A32F
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A2D6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pKKjv3Oe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QGYCwk/X
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p55C1483855
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:00:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=3cKX3qgX2wdbQ4cDdxnSuVYD
	VpiChItdKyzlo2t77So=; b=pKKjv3OeyAULB3v2J2d5TAWhbexnhpgAzwI9/qE3
	06aWWt0Jwr7eUsax0Er+ftXexlkYxt+gW9ollu+G1l4C3TtbYOrsiidmflcGCuWf
	Zxmdmvf3WuzZbQ3c98vdPBQErVUUVgxlskR5x0LvoNBaixwfqiyWes3+3nhWlG3d
	9KgMJAw8zC5IPLoJgZdwSt0BLXSH6UaCB26uC4NC23PxwCfS6a+c3w7a1uZLWjcg
	Vps3uhTsZI/xS4SJAoergx2pNX6GsCi4xZGeGD1qVD0zdBDubTfh4QDQfx+jYCAa
	3onqOa/W7BFsbIBFJKbV3jRIYYQtR00qsmTckfs8JuwCnQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhbkq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:00:36 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-537548d4bc0so22853481cf.2
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 05:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994036; x=1797598836; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3cKX3qgX2wdbQ4cDdxnSuVYDVpiChItdKyzlo2t77So=;
        b=QGYCwk/XdrK3S8lcFrafRiUzGAnMLq8yItL8q5d526rarKbBFsm7Mbdp4iXNSO0pUU
         +e8znISx96S14WjBi5cCiBT77YO0YfIKhVfkdKrPhs/uJemtlc7Er99bqcC4WTCawxjr
         s1Met6grgaX+WPyzg8ZeF6IjK+Sqwb+97WLRQCaoV9C8zOH45Be9kj4msCv4EwWh4qL8
         HslvYVZJ8sOre6fST5MjIJq2VQIM8KapGI0wmMHEPi7313EQtGhwzyJ0P0n6sDTta9KM
         hyw2zCaM4/KfzO0cTGSRynpb3OxFINKQgy622h9nOkhL9m3pHK7TBNp2U8ZSfM83ku5m
         A8Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994036; x=1797598836;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3cKX3qgX2wdbQ4cDdxnSuVYDVpiChItdKyzlo2t77So=;
        b=2DJk0XpFq6Q7H+jh3kPVoV6W+i8Ry1LO2sqtOOLIeHSxhWAt7mOCGWqr2/p+zT0rfL
         +XRur1tftQZB8AiyKPBuiePzPdKn28tkohC+FQ4QDS9TJdRJV71yl8zN6gYAhxK2ZNCa
         pAthqjBmEpL5iLg0DdtV9tbNUxquz/rxZfDsADTsJp96UUDKhr7f8Sb65T0ZZHRT3hC3
         oLTHEE8bdA9o0kU4LSfdf+gqOWtEhzEvRgTEFqan3pZhkmmAh/Dpxw3xSxAuUCrpsrvB
         HJKcgZYgj6yaf71tD+rZUUUeOH4ImDlV3RjSx1WXfgeYawT0FQ7UsuTH6UzvGB4K2hHX
         yFmw==
X-Forwarded-Encrypted: i=1; AL+hErGL0YBGxzOorg9902LDVLVSKFtG8nxgfnLSfBQa9RuhLcMXeCdI2ZplU9Soo93JDQmqSPP9JSjpYYY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+T/UIuDbhgc3MEkKefQ/jXZLb9mL0CC/JVMNwCPi7ztCDQCOaD
	wwSXqbrS+orQesjnf5IH7bzygR9gYUZw8Mk9U2AVHhIUypZOk9r2Yr2G4RQfzVgA5QOrvsjwqm+
	PkxLo1HfNVoxBxe6DEAZGyzF560tnCbCSaM0Zbd8bAXyGaWfLHfViQVfmZtcX6RA=
X-Gm-Gg: AZFdTZdL8bRrvdpE7d9+2WfxxcxY7YWK4/r0I29n9cN9ZxZuSTr/eAXytlNP2xUhu7z
	ceHEWcz6I7rlyUeY6689vUZpRLLliueXf51LY7NMMrEcc46rY+SoqNJTDhGyDZ2HripQ4517kqh
	Xn1xhMAzuXrrLFWE9SMoyJ25cwdAbnaAo8nstANSYNtmg9TswbrZ7RkcSJ83qq2V6iAAAnpOWmI
	mPLWxs0dxL7ifMV9vKtd6f+oQ0MvoLDZuM9YusHik9Bdo9rxNdTT8MrXx7qug97+Ui7nKkZ0Yh+
	sOKCDvkPWnBMXoDUblEwMdITLAlKWwA9ixb1VZi998fHBBj6VI++ILw7CzPk8GFRVTE42iwAsN3
	c0hbbDKXu/3rovcvxOOpzjng1dGy3Ma2kSUJ7HEDXxQRDPDURnup1bC1Ekws8wTCTtXIIJdWrNg
	==
X-Received: by 2002:a05:622a:a586:b0:55d:bcec:fd23 with SMTP id d75a77b69052e-55e98fa9878mr42751171cf.10.1796994034393;
        Fri, 11 Dec 2026 05:00:34 -0800 (PST)
X-Received: by 2002:a05:622a:a586:b0:55d:bcec:fd23 with SMTP id d75a77b69052e-55e98fa9878mr42749801cf.10.1796994033540;
        Fri, 11 Dec 2026 05:00:33 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee118sm4815690f8f.8.2026.12.11.05.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:00:32 -0800 (PST)
Date: Fri, 11 Dec 2026 15:00:30 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH v2 3/9] clk: qcom: gcc-qcs615: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
Message-ID: <xbkrnl532p7nv6gjzfberxf24ckbhtad47nwglq6f4yhku7ci5@tff6e3aydin2>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-3-9d9ef2e48434@oss.qualcomm.com>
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
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-3-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-GUID: AgBEKAXgVzgnRyHyMST74UFPco04LcoO
X-Proofpoint-ORIG-GUID: AgBEKAXgVzgnRyHyMST74UFPco04LcoO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX+6uQQzra5npC
 IUS9Xqmr9e5gI4/UixheuFWaDv1VOyUMvD9r5ok9S1k0oJFjNJGaVHrNNjh9r9LrADxmmFvb3yV
 uQbi6sWWCFLpeWj7a3b9WN5YmvhqjoTdL7kHsAeDmE5DQeJRLTzYUwSZrN9HCr51ZbJpDoSp65J
 rUW4IvSi9QDlB/kr3O58e12VWO527kyUQIjxGhF9OzrfGaQ2zok/Z/GM/TLPczCO417tXiY1WIl
 b05zfnfoG9+Xp8Y5MBugWw7muYKOxmboTRqQawf7jS57qeir9ILMrJYvjHMI1zVWA35Ofnpe3bQ
 3am1xmHg9rNuLjXoxlIy3WiIZV4nvfArH8aBeokI+lX5l4Gvj22NbtnXtqKOSXWqmZXJhThCAVA
 YAUTmWOhzTuu+9HVEE9Hq0XORNwLkvQIH4hBSVjMSlngoN3UVVmUg0FkcO0bIdiS4DN3cDyt9b6
 DrZOn8E83eq4DC4I0mg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX9tx0KRaPwX6R
 crpkvomcQXZR0Ewjfu1AIqd0VlgVSrdIu53U2eobrb4DhM6VRU2ODeAuRejzTWGny6RghCGULv/
 sLQ+q2kxI9hGw6I6qyovv3qAn6350JQ=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bf3f4 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 26-12-08 09:15:54, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
