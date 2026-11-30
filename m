Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796008668;
	b=yPtTIS2SFd/i8wMsTz5/kBtq3PZFzsp5+/Dp6LvwtXVknhXfGWhfjv6K1Aal1SBUFYro
	 HGbLPj/a6sG4YlQxDTOjEHW5cH1BMVvBC6p9xABilCWhglNOlUDcG40CRiZ+jEouW+TvK
	 KeMRytKjzzfpmtV3cetFWVlRGJDKdK0K8ziRIeNuh2Ae806MhBC6tVnvcZzq7QK5nzB6K
	 +pjLXMLLOkAEBaoa11X7umrb9lYJacyPRRG0ZnBDVIl3L97o71thdhrSMqS3S+E4Uoxgl
	 lhsOmdBIBijXQgIX2wt/QAxPYG0iiPN/I1VDoYPeVI/Cgnw8BD6ep67p5IGqSw0ltuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008668;
	h=DMARC-Filter:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=40ymAHpYLnTBn6ng8ImezszqahH2ijm3glJoXGKSbyM=;
	b=yHHXlNd9ta/kHRtYOo0VlfMFRy+8fU62p19CMnqhmxWrLZqbZZekUuIBLUQHS2yJOnIh
	 tseIPQBdxRBnJNNwCg0EKXS0KHntXHe0c1cXPq6WAXtijA1ZPoDl2xx2+hADXMmZjW/pv
	 0JW3hNPGeeWXxysdcHhyUKvRqzFUxB7jAZwmpuYfBoXTfAM9wC4cGns9IembhJLYmLUK1
	 VVUwJxbhiID5cXsNTyRAemH5R9nYhD/yHf+OtL2IDfWVErGgvp5MzzVSmbExN8NP4yhUN
	 gjgpZrRGs09xXkJ3+G1WhU/usyxxqhIuBmuzRiUa7Tr0HTnvx/vpOcXOJ5ZQVlTl6EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.122
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022122.outbound.protection.outlook.com [40.107.75.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B221D606A31C;
	Mon, 30 Nov 2026 03:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B221D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XHHO+tKsAQAmJ2Ycni+lcTceh9ojrDktlx1q9EFc6ZDka+MHPtgrfkj1I5hpy6Fa0aQm69QioJKd1PWT0S2fZeR4Jjl0FZsc4KcnudhcGCs6JNiSXG4d8j2lXAAtSTKZLCr32wBwmRBbzExu1PFJTXP5LslPoVIWxCNfuDZAGtX68AIBAy/Ur7iV5QVA6QJQjbYi/2XddUtTQwbKEG1WIzLP9/X+TDbYgsd42O/t+btKt0CRQwi3GpTLP9TuEV87xDcp9m5BubRCjmGWQAmiseAtH1A1yhqmFOAElmdIBPo0KvbN6ydlmMhiv4tgXQwQE7mRrdMiHYgbiPE2StlOaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=40ymAHpYLnTBn6ng8ImezszqahH2ijm3glJoXGKSbyM=;
 b=CFHDmllZeCFygapKmkknUECCLm5ndqQ/6rZwNh6UZc85NNxCrn6Z9yMN94IOu0PcTq+pwW/2txyBUF/8yEw18nkbKpzLBW9akYg4yzN9RSGpFJhaDoypmvrKTunUoJii4oyqFWC5xgQZ0rwYWCoC6UGcNZWtJRjaSajIhE2t2fPagPtQf3WsUGJd7+NvC0QbibOrQZ9VvM3CHVVrsxlY9PNl6yZXvSvDPZFZoMlOjmC7S9Y/2Bvfb6BFaVkQy+4pMXvJ8vPlp+wlEMfF+ysJAyAHg/9VK3PCxLsVxEuivf+BM4Qf1XKn8+l7AlE6Wk8J6zwTf4yL4XW92SvUdcwHrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=arm.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from JH0PR01CA0070.apcprd01.prod.exchangelabs.com
 (2603:1096:990:57::14) by KUXPR06MB8509.apcprd06.prod.outlook.com
 (2603:1096:d10:a5::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Mon, 30 Nov
 2026 03:17:43 +0000
Received: from SG1PEPF000082E8.apcprd02.prod.outlook.com
 (2603:1096:990:57:cafe::21) by JH0PR01CA0070.outlook.office365.com
 (2603:1096:990:57::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 03:17:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198) smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 SG1PEPF000082E8.mail.protection.outlook.com (10.167.240.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 03:17:42 +0000
Received: from ubuntu (unknown [172.20.64.99])
	by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 5FAF0427EFC7;
	Mon, 30 Nov 2026 11:17:41 +0800 (CST)
Date: Mon, 30 Nov 2026 11:17:40 +0800
From: Jelly Jia <Jelly.Jia@cixtech.com>
To: vkoul@kernel.org, Frank.Li@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, robin.murphy@arm.com,
	sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
	tglx@kernel.org
Cc: devicetree@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
	joakim.zhang@cixtech.com, radu@rendec.net
Subject: Re: [PATCH v5 0/6] soc: cix: Add the Sky1 AUDSS DMA-350 interrupt
 path
Message-ID: <awzq1NOY6qxQf+ln@ubuntu>
References: <20261120053529.371923-1-Jelly.Jia@cixtech.com>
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
In-Reply-To: <20261120053529.371923-1-Jelly.Jia@cixtech.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SG1PEPF000082E8:EE_|KUXPR06MB8509:EE_
X-MS-Office365-Filtering-Correlation-Id: 1da9b904-985c-4d4c-a655-08df4e907f48
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|7416014|376014|36860700016|1800799024|23010399003|22082099003|18002099003|921020|10067099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	cRI4RGG/J8b8wPcDDhxE2T7ZNFHBi4iH6eAXwNPRvcRACVql30yJ6Dpv/mKXTA9uyr2rhJIua2vPc+bO/hXYjhz7sAclwprlBzeqfboHmsyPwNG6iHehZn0cJAwVIuEY9MibpKPFHIO+HMxJoZtCjndJygBENKsxXPH50rPsm64BgDxRXePKniqwPEv2V8e3NglTozlcRy2MEGbmFa0hhSa7jCcy89sZAGxCcFzZftKQufWEnmogja2AVK9dZpqXJYrb6Yx5PtsOr6gcVd+thf+yLwZ6eLET7lwmZcQSgWJGZaJ8xHrTnGZMUjlF0v11hJ8tcjd88UOIogcuvGIe8QgoVjeVWcUYqtHVbNt/I6SpobOvE/G7zgYlVdv6VvEFE2CqbWoswRqpVAfdKNCJN9DKovV0KIbfxuQ7VfJzMJjnxTfiYJ7QcgMxFVTNCokvToIrHOf86j/t68wPwg/fV/u6zTZSr7T4mCGGGZdobSecgrkGZLDuF+zdloGPPtvv1suf10ZJT7vm5EN24JmnGk+j6vuemrTbXN5ckk/Tjqsrfh6vCAHfv2De3jl4d9b9jDCbUW6F5WT9ETd/MFlw/bhOgBo8wqHoQH+VV7aqOks4+jAaQ72L01MNH3rO8h92lzzqHn7jm5QW99pRtoWqqBadKmnZzUni06Pz0LqQ8TSd6ed5VNHoc3S6BjCmPw1UbxByFgu5AMsDSmHQB2iNbiDh4dHHe0ntjFYTJp0dnxY6bHEClFzeLKsnaDOLSSrS
X-Forefront-Antispam-Report:
	CIP:222.71.101.198;CTRY:CN;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtprelay.cixcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(7416014)(376014)(36860700016)(1800799024)(23010399003)(22082099003)(18002099003)(921020)(10067099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ChiWtK1A2dOXFTlEHMlDkHYWPsOovjuZCLfBAt3jpIUln9D5wJuJLgEJCNO49C18mDCg6HMXRtOMTyhBW3tCaDrAxxDK1mvrKs1pDopMIUckJztoto4WX7tEhU5TOp8Me5SN+Plmh349QkjvoUtFmV+BC8p2AlGOwOXUw5oCj/V3I3nWuC/HT/MEGcFa8T8PTrd+STFyutlPEf53gOyjit5gzm+QpStbIkWRFLCgg23jqb6EoGtEDozNt2MALjL8Cnxtp9WaB6ZN7psXzONmQATijXumfwM732/QCnJ/L9UaDu85+hor3h7b5oWyVv3RcFkWZLxjTSGdw0q20hOB/T6yM2mxLr0B7MTvT+Iy2Ty0/zrvxWg1Geldx+kdAi22K8azhu6GA3YV5PjrJ1LMpm52nSkgqzs4tKUYNzGPFNvWvxFcyMdOf1yzx6cliP9F
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 03:17:42.3843
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1da9b904-985c-4d4c-a655-08df4e907f48
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811;Ip=[222.71.101.198];Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SG1PEPF000082E8.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR06MB8509

Hi,

Gentle ping on this series.

Thanks,
Jelly
