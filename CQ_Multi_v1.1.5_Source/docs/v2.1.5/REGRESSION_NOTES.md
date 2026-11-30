# v2.1.5 regression evidence

Original START failure: unmodified4884.jpg classifiesTEAM while Android reports successful STARTUP. Originalbridge sends only oneSTART and51A/Bpairs during6.3seconds of persistentTEAM; revisedbridge sends2STARTs and51pairs. Independent200/201/235/450/800msdelay sweeps have zerooverlapcancellations. These are deterministic host checks, not on-devicegameacceptance measurements.

Final actualbridge suite:631assertions, including87ignoredSTARTchecks and6START-onlyoverlayproofchecks. A newer greySTART invalidates pendingproof even ifTEAMthenreenables. The observationhorizon crosses actual deferredretrydispatch, and removing the proofepoch guard makes that regressionfail. An overlay briefly coveringSTART invalidatesproof withoutstopping safeA/B; newindependentTEAMframes are required.

Final fullhost suite1098checks; Duelmodule1876assertions; unchangedQuiz2.0.2fullsuitepassedfreshly includinglighting,temporal,andinterpretedruntimechecks. The freshly rebuilt quizJARentries are byteidenticaltooriginals; originalJARbytes preserved.
