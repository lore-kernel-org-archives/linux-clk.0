Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.114
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796715664;
	b=BVbBiLVbV50tyztKZZNHTKW0ffpvU6zqZNe9AOYCeyFZRbBHm4DY1C+CTxfrtk9BY4qe
	 YMj4NvooY/Y+fiB+RftheplKeXbxgDNu5uMsQfGLNRr17Cp34MSM4Aj23+sF0o8R9y6KA
	 ArWyhC3awYSg1EHgNkPrtPwGGuVf2ebQbkpmc/GpSZESo95xbRm6aE1ZZh2xO2tyMbRUS
	 Ef7GEPok0ykdXLlVQLPrCiZzPvjtoX62yuaMi9LjdDF+cQ8iaK1Fqf+QWnTXNahqR8UrY
	 rW8rdHyupdgAbW2NazumfbNoZuhcO78VQdlsxEhnMqPe64mF4wvus0rGxS+FnLx49YQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715664;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=T41aACx8Az96GOAK5j2zYuSf+SM3HIkgIT27ocqlDRs=;
	b=fA69Y6HRWXAr6YnMBDxnXZxu9JOgLW+UuoCrJC/vaIFEJcM6MyEa4kxLitiA2PLrBmrk
	 Z0rsx6qtNP4BePfPakol6/TALZukjsk41+aomsq26FRqQpLiWmirZ80JlsU5xIaf+Ci79
	 vrap1A/7njeV4DDgdzTXdoc4wk/G57ji7zUFYhR1LUxruKlMtyKorIe7ckO8/4tPc2xW+
	 q8PhlOJX4c07qJmkiwLPIbo1e8VTgMm4bgGiKe+cw6pxeclCkt/CDnK72Kh1Q5QEgROtX
	 zd6iCPZxKT4SVJMk1Bj6Sar9/xhQh0myJfmI+FOPBNtRHPF5tM9LI9/gTjBR7jbv/3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=N923ELfE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.114
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022114.outbound.protection.outlook.com [40.107.75.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D119C606A32D;
	Tue,  8 Dec 2026 07:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D119C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=N923ELfE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NnboXWig9iUVvVYGWYDfDI0H3u1BUOnaWPbOVhG59Jc7gej2oNv5Fcc6qwCLw2nlT8EzLJxO06uAXqpuCOamn3q6zq6nGk1dIdpjYP2MCj5urcUtiTGe3+LrK4rjOMvebiFBmRSx16UrbhYEsEXeS3jOe8zBpm4NpCRDQyg2tDqXGZUoGe35Eldhvg89n4wywncBuduL7Gq67KEYOz1Xgtj1qLYOugA2JAMI3obFWecx3hG6qPcIAHPmskOF2QU5VXcD1pj5aPuBTSVL6jA/i4ezJ87jAE9CTvChlN/x9haXF/eYzz9Xt+byXZGWWVd9JE2S2GL/OPKOYR7WGRvwxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T41aACx8Az96GOAK5j2zYuSf+SM3HIkgIT27ocqlDRs=;
 b=JnGmEqrxAFstrJZT16byl5N6a8XQENEhJQpH9b4jTCc6Qldp1zozcOHPZvg0AWzCtBv8GNJc+iMACwMr+CY8WKSEQoJWAkLLqRuPVqh0+DHVvxyzYuTsn/RWFzPTqGgXB+aqVXXm8fIu1QISMUuAqkZXFOPe2AzRyy+NfHzGPffuGy9Q9RkX50DafTep+7Qq+b3pO5Mt0NUtODvDrC0wz8o2JdJC8ztzJAnbovaK0+VqnZ+HukftX1pkx3BoCdhC4FVQqzH2yjMNRroZI5m+dPAlJTuOv5m/PQzs7ODefxCZnXEC01RAZC9hvkqdP8Wi3bIRDkyWWH/qZOQedHv99A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T41aACx8Az96GOAK5j2zYuSf+SM3HIkgIT27ocqlDRs=;
 b=N923ELfECB3helMIvwqFJpw8QAIkFJYc3eOSHuZAaOtAKTZleXRjVqJZWHtdV8d2ztMgMJWftPXaeNeAJDIZVFkDeE0ZgTmx2c9HKnnc3hsNi2ULch/EQi+Ma7k/1ilET0//+EPh1L+fAn+u68lztWnxKgBPBR4ezcfp4QyovuAuvEi+EXiDFPrG1S4dlOVNj1kHngnjw3TkO2ixoClZYyz6p7X2oxBegBfqHTlpHFckBsRkv5NpC2vLPw45O4FKRegzVKwIGEoZ9esDEIGZNCwF0EgqXoW7H1jZDFORz1O5ZFQC1IFuo8CROlV4qA+ctOOaS59MrG3VJblfWCR/gw==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by JH0PR03MB8602.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 07:41:00 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%3]) with mapi id 15.21.0662.012; Tue, 8 Dec 2026
 07:41:00 +0000
Message-ID: <ea8b5a1c-a40d-4fa5-af7a-a4e3ec65219a@amlogic.com>
Date: Tue, 8 Dec 2026 15:40:56 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC RFT v3 09/13] clk: meson: meson8: Model the PLL
 pre-divider as a divider clock
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-9-f85a4460fd80@amlogic.com>
 <179631186464.3767986.520557412389051118.b4-review@b4>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <179631186464.3767986.520557412389051118.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SE2P216CA0017.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:114::13) To KL1PR03MB7149.apcprd03.prod.outlook.com
 (2603:1096:820:ca::7)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|JH0PR03MB8602:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2918fd72-ca87-466a-ba60-ef9a1404ff1c
request-id: cc77cc26-e8ea-4dd4-063a-08df54fe9a8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|366016|10067099003|56012099006|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|22082099003|18002099003|11063799006|5023799004|4143699003;
X-Microsoft-Antispam-Message-Info:
	Yv8pDRcU5btFcHQ6VBC7bAruKv8zlKI2YekpgNupmQ7Isz26szXdFt14kl+Jttg99GUvdeO9S0wqWvxjCcYyTgeRh9y8JkqN7fujCMTZ5hylAQotSBg6PD8ycb2SndnQwqCF6uzjPhxT2sYW29Df6mm5inco1pVDCgit2w5DIY0I+TkMD0U3ZKtN1f2rlhAxf5xOn286gpcUHdXSkvYZI465L5eri+a3mdPdiLtZMJzeCZDE3HXHokADpvHWvbf9stG/EaUHYivswDvAgB2wJpSVZU8ASUC3uvcp2C84ksADnr546m/7jwD/3gbYT2M5IAYjuqJyxbnU5PRykF7SBJ5FE5J7eKpW8EI+ei23zJPmCoYxjsuZzlihVWzMJ6oCR2ynNQFrsv0KbybNeGGyPoPFZjJ7Sqpp2ZOjp+sNQ4YIg9Vo4xcxDBE8bILrwXG78va2lJiv5hbZQvFMTwRRDFLrCD67rUkUwvnSJHx85TV14MVcp+qTKgo70/IoonPTXjRZwz+foIOvwUSJIPOl/nFUSXPNrrV6ldo/OhEfwN815xfZ/sSidhkHvkW0oZCnzVkyEqLZjkVwdChB8Rokq/t3U92rtXHgOAPlY1phNfdBXUJsXsTYsRe06DLZ5FF72EBpy3W+EIC1tBYVcjZ9WHdt8MjeYvgLnyotq/u7iY8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(366016)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(22082099003)(18002099003)(11063799006)(5023799004)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Mm5Yc2JFZERJR3A4UmQ4RjlOMkh4T2N5R1VEM0xvOXNOQlkza3Nkd0pzcW0v?=
 =?utf-8?B?SEpmZ0pBN1ZNRHlrR2lzK3Y1Wm9SR3VVZ05jTjRnTFFsMzhNY1F5cWs1OEJ4?=
 =?utf-8?B?YVl6elNPaGxYcUN4TDA5OEVKbG1ERm9Rd296V0N3eEdsVmZudEl3a1NLZTFH?=
 =?utf-8?B?WGpkV1ZUL1JNUUpwKzQxc3BISGtESG1ERExUNmZTb1U5Z2RuMVNtaGd2a0Z0?=
 =?utf-8?B?bDBkSjJLR1FKNFJzR2J2QWhYNTZyVitaWFptQ1YzKzdNQWdKRWpzYWxqV3Jx?=
 =?utf-8?B?VnRXdHJpcEUrZGJNUEV6N21PTzhLMmNJZFZXWDc3MTB2NVF4WUx3Y2JaWE43?=
 =?utf-8?B?eFVJMGRza2sxRjUyYWpwTmJnczNKeDJzZmFvc3Q2NTgxT0FWMUgwQ2xpZUFz?=
 =?utf-8?B?Z3M0MUJ1ZkhQb3dyaWh5YlVORmVKcEJORXY5V0NkZkVTQkU5TDlYNm4rQWRT?=
 =?utf-8?B?TGFUcFZUR1dBVnVaRExreUVFMUZ1ZmluV29JWlFnYzV5eDhLWWd5S3lIeGJV?=
 =?utf-8?B?ZmMxdE1rWGZ1VE5QeWIvMm53bGpYS3BFQmpGVno3cUVlV2puWjE2c1QwcmUy?=
 =?utf-8?B?MDhCOS8wU1dDaktadVNPN0ZYU1JOaFNVVStLdDhXUzM5QkdsWVEwRFNBWTEx?=
 =?utf-8?B?Y1kwb3I4VitmUzlTZUhLaG1qdmtFNzg1ZUNmcm8vUWFNTzZTckw5aEMvNnYw?=
 =?utf-8?B?K0JDa1JVU1lIeGcyaWt6d29PUkNXbWFsZExlYUpjWm4veTQ3cTZFZGFyWmZU?=
 =?utf-8?B?dUJUMngxMDZYajV0VnQ4T0F0UWNxM3p4dDluLytWbUlSUnpOSk9QbDNOOUlJ?=
 =?utf-8?B?ZlRCSzRUQ25Id0I0d0Jpc1Q0R2xseFJNaEpHWXNLcVNrYTBSN3k4NXJMalRE?=
 =?utf-8?B?SUxEcjI3bk5BQ2JaRVdiczJRVkh3V1dOSG1INFE3dnUzMUpvZmx0R0xWeFgr?=
 =?utf-8?B?bFFvQzlLeS8xSlVwbnVOMXlDYkVSVUFkS3Y5K2V6S3JIUXNFSGtBcXg4aXFl?=
 =?utf-8?B?bkhaK1J1MVRIL0tmaGVMODFDbXFqRE11N2FIRy91VnN5N212ZFI0dVVnZ0ky?=
 =?utf-8?B?di9kcUplMmVRR3ZHWDArZFNJdFg4RTR5K0hTV05wSWZFRnN0cUtWU2NzTzJQ?=
 =?utf-8?B?RlJRZU1aUHl0dHhZTUg4R1puVUsrRkhwcHRDZUVYY1pMTXVBTUk5eS80T3dj?=
 =?utf-8?B?MnphWDlEUkZ0V2xxb2JqSkNZZnNCT2NFTFlSNlRQa0ZiT0ZZZEt4dHg4d2k5?=
 =?utf-8?B?UTY5Vm9Da3BRamdlMDVQdGRkNTF2dkE0cnV0UndXeTVHa2tzNlE3VXh6WG8v?=
 =?utf-8?B?bzBFdkUzZDJYWWhWMURCRlpRSEtJMExZaFlMb0JWTWdwc2puK2Nkdk50OWtK?=
 =?utf-8?B?NFNxZE1sVWhEdVRpSC8rQmo0L1VRd21XRjNsZ0xwWmRwL0VyNEtwakJqRHky?=
 =?utf-8?B?dVk3eTZ2QURCUDVsMlZZc2x6akRSMm9SSUpJTFpRMWRZTUJRNTlWNXBrTHR1?=
 =?utf-8?B?Vmk5U0tXekxvN2kyM3VQdDlkUXZNV0R6NzYzZmFrcmxYYzE3VDFQT2xQUWly?=
 =?utf-8?B?VEQ4ekNINDg1YStTbXdBRDYzSFE2VS9jdkVMdXpsL0RoZmQ5NEJTVGViSzFU?=
 =?utf-8?B?U3NQQnhOTkJmZFBqdktXQ2hnV0FTekxaVWZ2UW83dFBWNkkrWmtZQ0lQRlNH?=
 =?utf-8?B?YVZta3J4YjBCTGNIQldXajM2L0hpN2FnNzgzODhoVGNqZnc3cGt4eW9DTU53?=
 =?utf-8?B?ZmZOMW5sM1p2QmhsNmhSMjhNb1B3MkpaV0dqTFV3azBTWVZ0cTAzNU9vYUIv?=
 =?utf-8?B?SENjTkErYU5lVWt5OGdQaDJkUUxqMGNUcS9sZklJRGxURkxlcEprMHkrK3Rh?=
 =?utf-8?B?b25JRzF1SGoyd0VEV3FncTI5bnpQNERqUSswVXhZQkR2bXJiMnhLZW56UHBF?=
 =?utf-8?B?NjJ0Wk00MWJUTUplcVFWZDUxalZtaUk2Q005YnZ4VGpPR21nOUllNUZHY0Z1?=
 =?utf-8?B?eEx2WG9vRnlsR21BQnZZSVBEd0dJSEY4aHVTamZZaXJqcUlMRU1mQzc1Y1Jj?=
 =?utf-8?B?dXV4ZjVVNlA1dkY5aTlPanF2LzJXT1BuUEM1bnNNclNQOE84R05uTndRRDFW?=
 =?utf-8?B?TDNvUmV3VmZlMFNuZmhoSjUzM01leVJLREhSVHRCWDFaMS9EOWg1bzl4R2Vv?=
 =?utf-8?B?MFBrU01SeEI4aDJ4cXBuQldIU3ZSNUpLVG81UFYwYUFjeXAzc1VUa3lKais4?=
 =?utf-8?B?cEtkK2o2WU0vREorZVJ0RnEzTC92UFdURTdRU1hub2xrdWM3V0tnc3NEdmRj?=
 =?utf-8?B?cVZKcTkwVmYrdUFLVVZzMW9kQlhjUTBrN3NOM29Edit3aWJiZEZQdz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc77cc26-e8ea-4dd4-063a-08df54fe9a8d
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 07:41:00.2703
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EiC7Cgn/Ml1FTIgC0D5w4WP32btRpxFcY5PJrgkO6nxhQlqUX404bfAb9AC0qJN/zBFaCtTDgRr6CLM8ZMHpBA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR03MB8602


On 12/3/2026 11:31 PM, Jerome Brunet wrote:
> [ EXTERNAL EMAIL ]
>
>> The pre-divider is currently described by a dedicated n parameter,
>> although it is a plain divider between the input clock and the DCO.
>>
>> Model it as a regular divider clock and make it the parent of the DCO.
> Martin, you've been the most active meson8 user. Any chance you could try this and
> let us know what you think ?
>

[ ... ]

>>
>> +/* The GP PLL needs pre-divider 3 to achieve the target frequency 364Mhz */
>> +static const struct clk_div_table meson8b_gp_prediv_div_table[] = {
>> +     { .val = 3, .div = 3 },
>> +     { /* sentinel */ }
>> +};
>> +
>> +static struct clk_regmap meson8m2_gp_prediv = {
>> +     .data = &(struct clk_regmap_div_data){
>> +             .offset = HHI_GP_PLL_CNTL,
>> +             .shift  = 9,
>> +             .width  = 5,
>> +             .table  = meson8b_gp_prediv_div_table,
> You are going to divide by 3 an extra time with table unmodified


Good catch. At this point of the series the table still carries n = 3, so
the pre-divider and the table would both divide by 3:

     24 MHz / 3 (prediv) * 182 / 3 (table) = 485 MHz

The table entry  will be set to n = 1 in the same patch in v4, so the 
pre-divider
is the only one dividing, and the final patch converts the table to a
plain multiplier array.

The same problem exists for the AXG PCIe PLL in patch 4 (table n = 3 with
a /3 pre-divider), so I fixed that one as well.

>
> --
> Jerome

--

Jian

