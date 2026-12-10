import DkLaw.Basic
import DkLaw.D.A19220014930
import DkLaw.D.A20130060930
import DkLaw.D.A20140128430
import DkLaw.D.A20150112329
import DkLaw.D.A20160077829
import DkLaw.D.A20180106929
import DkLaw.D.A20190013229
import DkLaw.D.A20190042629
import DkLaw.D.A20200012129
import DkLaw.D.A20200088130
import DkLaw.D.A20210079429
import DkLaw.D.A20210128429
import DkLaw.D.A20210183629
import DkLaw.D.A20220034130
import DkLaw.D.A20220034230
import DkLaw.D.A20220056530
import DkLaw.D.A20230001129
import DkLaw.D.A20230067830
import DkLaw.D.A20230072230
import DkLaw.D.A20230109129
import DkLaw.D.A20230118129
import DkLaw.D.A20230151029
import DkLaw.D.A20240001229
import DkLaw.D.A20240028029
import DkLaw.D.A20240032830
import DkLaw.D.A20240046029
import DkLaw.D.A20240103129
import DkLaw.D.A20240103629
import DkLaw.D.A20240104029
import DkLaw.D.A20240124329
import DkLaw.D.A20240165130
import DkLaw.D.A20250020729
import DkLaw.D.A20250033129
import DkLaw.D.A20250037029
import DkLaw.D.A20250044729
import DkLaw.D.A20250047729
import DkLaw.D.A20250105029
import DkLaw.D.A20250105929
import DkLaw.D.A20250116429
import DkLaw.D.A20250117629
import DkLaw.D.A20250122129
import DkLaw.D.A20250122229
import DkLaw.D.A20250122829
import DkLaw.D.A20250129429
import DkLaw.D.A20260020729
import DkLaw.D.A20260036429
import DkLaw.D.A20260036629
import DkLaw.D.A20260040229
import DkLaw.D.A20260042029
import DkLaw.D.A20260044029
import DkLaw.D.A20260045329
import DkLaw.D.A20260046529
import DkLaw.D.A20260046629
import DkLaw.D.A20260054429
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260066729
import DkLaw.D.A20260079329
import DkLaw.D.A20260080829
import DkLaw.D.A20260084929
import DkLaw.D.A20260096429
import DkLaw.D.A20260097029
import DkLaw.D.A20260098429

namespace DkLaw.C.A20250150029
open DkLaw

def extRefs_A19220014930_0 : List ExtParaRef := [⟨"§ 7 p, stk. 10", "A19220014930", "6", 1⟩, ⟨"§ 7 p, stk. 11", "A19220014930", "4", 0⟩, ⟨"§ 7 p, stk. 12", "A19220014930", "4", 0⟩, ⟨"§ 7 p, stk. 13", "A19220014930", "4", 0⟩, ⟨"§ 9, stk. 1", "A19220014930", "6", 0⟩, ⟨"§ 9, stk. 2", "A19220014930", "6", 0⟩, ⟨"§ 9 a, stk. 7", "A19220014930", "6", 0⟩, ⟨"§ 9 a, stk. 7", "A19220014930", "9", 1⟩, ⟨"§ 15 a", "A19220014930", "4", 0⟩, ⟨"§ 16, stk. 1", "A19220014930", "4", 0⟩, ⟨"§ 16, stk. 1", "A19220014930", "6", 0⟩, ⟨"§ 16, stk. 2", "A19220014930", "6", 0⟩, ⟨"§ 16 d", "A19220014930", "4 e", 0⟩, ⟨"§ 16 d", "A19220014930", "5 a", 0⟩, ⟨"§ 28, stk. 1", "A19220014930", "4", 0⟩, ⟨"§ 28, stk. 3", "A19220014930", "6", 1⟩]
def expectedExtFaults_A19220014930_0 : List ParaFault := [⟨"§ 16 d", "A19220014930 § 4 e", "missing_para"⟩, ⟨"§ 16 d", "A19220014930 § 5 a", "missing_para"⟩]
theorem ext_verified_A19220014930_0 : checkExtParaRefsTo DkLaw.D.A19220014930.law extRefs_A19220014930_0 = expectedExtFaults_A19220014930_0 := by decide +kernel

def extRefs_A20130060930_0 : List ExtParaRef := [⟨"§ 7", "A20130060930", "14 b", 0⟩]
def expectedExtFaults_A20130060930_0 : List ParaFault := [⟨"§ 7", "A20130060930 § 14 b", "missing_para"⟩]
theorem ext_verified_A20130060930_0 : checkExtParaRefsTo DkLaw.D.A20130060930.law extRefs_A20130060930_0 = expectedExtFaults_A20130060930_0 := by decide +kernel

def extRefs_A20140128430_0 : List ExtParaRef := [⟨"§ 7 n, stk. 1", "A20140128430", "2", 5⟩, ⟨"§ 7 n, stk. 1", "A20140128430", "3", 0⟩, ⟨"§ 7 n, stk. 1", "A20140128430", "7", 0⟩]
def expectedExtFaults_A20140128430_0 : List ParaFault := []
theorem ext_verified_A20140128430_0 : checkExtParaRefsTo DkLaw.D.A20140128430.law extRefs_A20140128430_0 = expectedExtFaults_A20140128430_0 := by decide +kernel

def extRefs_A20150112329_0 : List ExtParaRef := [⟨"§ 7 f, stk. 1", "A20150112329", "2", 3⟩]
def expectedExtFaults_A20150112329_0 : List ParaFault := []
theorem ext_verified_A20150112329_0 : checkExtParaRefsTo DkLaw.D.A20150112329.law extRefs_A20150112329_0 = expectedExtFaults_A20150112329_0 := by decide +kernel

def extRefs_A20160077829_0 : List ExtParaRef := [⟨"§ 6 a", "A20160077829", "19 a", 1⟩, ⟨"§ 6 a", "A20160077829", "46", 1⟩, ⟨"§ 6 a", "A20160077829", "46 a", 1⟩]
def expectedExtFaults_A20160077829_0 : List ParaFault := [⟨"§ 6 a", "A20160077829 § 46", "repealed_para"⟩, ⟨"§ 6 a", "A20160077829 § 46 a", "repealed_para"⟩]
theorem ext_verified_A20160077829_0 : checkExtParaRefsTo DkLaw.D.A20160077829.law extRefs_A20160077829_0 = expectedExtFaults_A20160077829_0 := by decide +kernel

def extRefs_A20180106929_0 : List ExtParaRef := [⟨"§ 7 r, stk. 2", "A20180106929", "21", 3⟩]
def expectedExtFaults_A20180106929_0 : List ParaFault := [⟨"§ 7 r, stk. 2", "A20180106929 § 21", "repealed_para"⟩]
theorem ext_verified_A20180106929_0 : checkExtParaRefsTo DkLaw.D.A20180106929.law extRefs_A20180106929_0 = expectedExtFaults_A20180106929_0 := by decide +kernel

def extRefs_A20190013229_0 : List ExtParaRef := [⟨"§ 7 f, stk. 3", "A20190013229", "6 a", 0⟩, ⟨"§ 7 f, stk. 3", "A20190013229", "6 c", 0⟩, ⟨"§ 7 f, stk. 3", "A20190013229", "10", 0⟩, ⟨"§ 7 f, stk. 3", "A20190013229", "11", 2⟩, ⟨"§ 14, stk. 3", "A20190013229", "4", 5⟩, ⟨"§ 15 k, stk. 6", "A20190013229", "4", 5⟩, ⟨"§ 16, stk. 9", "A20190013229", "4", 2⟩, ⟨"§ 16, stk. 9", "A20190013229", "4", 3⟩, ⟨"§ 17 a, stk. 1", "A20190013229", "12", 0⟩]
def expectedExtFaults_A20190013229_0 : List ParaFault := []
theorem ext_verified_A20190013229_0 : checkExtParaRefsTo DkLaw.D.A20190013229.law extRefs_A20190013229_0 = expectedExtFaults_A20190013229_0 := by decide +kernel

def extRefs_A20190042629_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20190042629", "1", 2⟩, ⟨"§ 5 g, stk. 1", "A20190042629", "1", 2⟩, ⟨"§ 5 h, stk. 1", "A20190042629", "1", 2⟩, ⟨"§ 5 h, stk. 1", "A20190042629", "1", 3⟩, ⟨"§ 16 a, stk. 4", "A20190042629", "1", 2⟩, ⟨"§ 16 h, stk. 1", "A20190042629", "1", 2⟩, ⟨"§ 16 i, stk. 1", "A20190042629", "1", 2⟩, ⟨"§ 16 i, stk. 6", "A20190042629", "1", 2⟩, ⟨"§ 16 k, stk. 1", "A20190042629", "1", 2⟩, ⟨"§ 33 a, stk. 5", "A20190042629", "1", 2⟩]
def expectedExtFaults_A20190042629_0 : List ParaFault := []
theorem ext_verified_A20190042629_0 : checkExtParaRefsTo DkLaw.D.A20190042629.law extRefs_A20190042629_0 = expectedExtFaults_A20190042629_0 := by decide +kernel

def extRefs_A20200012129_0 : List ExtParaRef := [⟨"§ 9 c, stk. 4", "A20200012129", "2", 1⟩, ⟨"§ 9 c, stk. 4", "A20200012129", "4", 0⟩, ⟨"§ 9 c, stk. 4", "A20200012129", "5", 0⟩, ⟨"§ 9 j, stk. 1", "A20200012129", "2", 1⟩, ⟨"§ 9 j, stk. 1", "A20200012129", "3", 0⟩, ⟨"§ 9 j, stk. 1", "A20200012129", "4", 0⟩, ⟨"§ 9 j, stk. 1", "A20200012129", "5", 0⟩]
def expectedExtFaults_A20200012129_0 : List ParaFault := []
theorem ext_verified_A20200012129_0 : checkExtParaRefsTo DkLaw.D.A20200012129.law extRefs_A20200012129_0 = expectedExtFaults_A20200012129_0 := by decide +kernel

def extRefs_A20200088130_0 : List ExtParaRef := [⟨"§ 7 f, stk. 3", "A20200088130", "11", 2⟩]
def expectedExtFaults_A20200088130_0 : List ParaFault := []
theorem ext_verified_A20200088130_0 : checkExtParaRefsTo DkLaw.D.A20200088130.law extRefs_A20200088130_0 = expectedExtFaults_A20200088130_0 := by decide +kernel

def extRefs_A20210079429_0 : List ExtParaRef := [⟨"§ 7 f, stk. 1", "A20210079429", "14", 0⟩, ⟨"§ 7 f, stk. 1", "A20210079429", "26", 1⟩, ⟨"§ 7 f, stk. 1", "A20210079429", "53", 3⟩, ⟨"§ 7 f, stk. 1", "A20210079429", "63", 3⟩, ⟨"§ 7 f, stk. 1", "A20210079429", "67", 0⟩, ⟨"§ 7 f, stk. 1", "A20210079429", "68", 0⟩, ⟨"§ 7 f, stk. 1", "A20210079429", "69", 1⟩, ⟨"§ 7 f, stk. 1", "A20210079429", "70", 0⟩, ⟨"§ 7 f, stk. 1", "A20210079429", "71", 1⟩, ⟨"§ 7 f, stk. 1", "A20210079429", "72", 1⟩, ⟨"§ 7 f, stk. 1", "A20210079429", "77", 5⟩, ⟨"§ 7 f, stk. 1", "A20210079429", "77", 7⟩, ⟨"§ 7 f, stk. 1", "A20210079429", "78", 1⟩, ⟨"§ 7 f, stk. 1", "A20210079429", "98", 2⟩]
def expectedExtFaults_A20210079429_0 : List ParaFault := [⟨"§ 7 f, stk. 1", "A20210079429 § 53", "missing_para"⟩]
theorem ext_verified_A20210079429_0 : checkExtParaRefsTo DkLaw.D.A20210079429.law extRefs_A20210079429_0 = expectedExtFaults_A20210079429_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 7", "A20210128429", "20", 0⟩, ⟨"§ 7 o, stk. 2", "A20210128429", "20", 0⟩, ⟨"§ 7 æ", "A20210128429", "20", 0⟩, ⟨"§ 7 å, stk. 3", "A20210128429", "20", 0⟩, ⟨"§ 8 a, stk. 1", "A20210128429", "20", 0⟩, ⟨"§ 8 b, stk. 4", "A20210128429", "20", 0⟩, ⟨"§ 8 n, stk. 3", "A20210128429", "20", 0⟩, ⟨"§ 8 v, stk. 5", "A20210128429", "20", 0⟩, ⟨"§ 9, stk. 1", "A20210128429", "20", 0⟩, ⟨"§ 9 a, stk. 13", "A20210128429", "20", 0⟩, ⟨"§ 9 c, stk. 4", "A20210128429", "20", 0⟩, ⟨"§ 9 j, stk. 2", "A20210128429", "20", 0⟩, ⟨"§ 9 j, stk. 4", "A20210128429", "20", 0⟩, ⟨"§ 9 j, stk. 6", "A20210128429", "20", 0⟩, ⟨"§ 9 k, stk. 3", "A20210128429", "20", 0⟩, ⟨"§ 9 l, stk. 1", "A20210128429", "20", 0⟩, ⟨"§ 15 o, stk. 1", "A20210128429", "20", 0⟩, ⟨"§ 15 q, stk. 1", "A20210128429", "20", 0⟩, ⟨"§ 15 r, stk. 1", "A20210128429", "20", 0⟩, ⟨"§ 16, stk. 3", "A20210128429", "20", 0⟩, ⟨"§ 16, stk. 12", "A20210128429", "20", 0⟩, ⟨"§ 17 c", "A20210128429", "4", 0⟩, ⟨"§ 17 c", "A20210128429", "4 a", 0⟩, ⟨"§ 30 a, stk. 1", "A20210128429", "4", 1⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20210183629_0 : List ExtParaRef := [⟨"§ 7 o, stk. 1", "A20210183629", "6", 0⟩, ⟨"§ 7 o, stk. 1", "A20210183629", "22 b", 0⟩, ⟨"§ 7 o, stk. 1", "A20210183629", "22 d", 0⟩, ⟨"§ 14, stk. 3", "A20210183629", "1", 3⟩, ⟨"§ 15 k, stk. 6", "A20210183629", "1", 3⟩]
def expectedExtFaults_A20210183629_0 : List ParaFault := []
theorem ext_verified_A20210183629_0 : checkExtParaRefsTo DkLaw.D.A20210183629.law extRefs_A20210183629_0 = expectedExtFaults_A20210183629_0 := by decide +kernel

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 14 g, stk. 1", "A20220034130", "120", 0⟩, ⟨"§ 14 g, stk. 2", "A20220034130", "212", 0⟩, ⟨"§ 14 g, stk. 2", "A20220034130", "120", 0⟩, ⟨"§ 14 g, stk. 3", "A20220034130", "212", 0⟩, ⟨"§ 14 g, stk. 3", "A20220034130", "122", 0⟩, ⟨"§ 14 g, stk. 5", "A20220034130", "212", 0⟩, ⟨"§ 14 g, stk. 6", "A20220034130", "212", 0⟩, ⟨"§ 14 g, stk. 6", "A20220034130", "120", 0⟩, ⟨"§ 14 g, stk. 7", "A20220034130", "212", 0⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20220034230_0 : List ExtParaRef := [⟨"§ 14 g, stk. 3", "A20220034230", "59", 2⟩, ⟨"§ 14 g, stk. 5", "A20220034230", "62", 0⟩]
def expectedExtFaults_A20220034230_0 : List ParaFault := []
theorem ext_verified_A20220034230_0 : checkExtParaRefsTo DkLaw.D.A20220034230.law extRefs_A20220034230_0 = expectedExtFaults_A20220034230_0 := by decide +kernel

def extRefs_A20220056530_0 : List ExtParaRef := [⟨"§ 7", "A20220056530", "7", 1⟩, ⟨"§ 7", "A20220056530", "7", 2⟩]
def expectedExtFaults_A20220056530_0 : List ParaFault := []
theorem ext_verified_A20220056530_0 : checkExtParaRefsTo DkLaw.D.A20220056530.law extRefs_A20220056530_0 = expectedExtFaults_A20220056530_0 := by decide +kernel

def extRefs_A20230001129_0 : List ExtParaRef := [⟨"§ 8 p, stk. 7", "A20230001129", "22", 0⟩, ⟨"§ 12 b, stk. 9", "A20230001129", "22", 1⟩, ⟨"§ 16 k, stk. 4", "A20230001129", "1", 2⟩, ⟨"§ 17 a, stk. 1", "A20230001129", "36", 0⟩]
def expectedExtFaults_A20230001129_0 : List ParaFault := []
theorem ext_verified_A20230001129_0 : checkExtParaRefsTo DkLaw.D.A20230001129.law extRefs_A20230001129_0 = expectedExtFaults_A20230001129_0 := by decide +kernel

def extRefs_A20230067830_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20230067830", "3", 1⟩, ⟨"§ 15 j, stk. 1", "A20230067830", "3", 1⟩, ⟨"§ 15 j, stk. 3", "A20230067830", "3", 1⟩, ⟨"§ 15 j, stk. 4", "A20230067830", "3", 1⟩, ⟨"§ 15 k, stk. 1", "A20230067830", "3", 1⟩, ⟨"§ 15 k, stk. 1", "A20230067830", "15 j", 3⟩, ⟨"§ 15 k, stk. 1", "A20230067830", "15 j", 4⟩, ⟨"§ 15 k, stk. 6", "A20230067830", "3", 1⟩, ⟨"§ 15 p, stk. 1", "A20230067830", "3", 0⟩, ⟨"§ 15 p, stk. 1", "A20230067830", "13", 2⟩, ⟨"§ 15 p, stk. 1", "A20230067830", "14", 1⟩, ⟨"§ 15 p, stk. 1", "A20230067830", "14", 2⟩, ⟨"§ 15 p, stk. 2", "A20230067830", "3", 0⟩, ⟨"§ 15 q, stk. 1", "A20230067830", "3", 0⟩, ⟨"§ 16, stk. 5", "A20230067830", "14", 2⟩, ⟨"§ 16, stk. 9", "A20230067830", "13", 0⟩, ⟨"§ 16, stk. 9", "A20230067830", "14", 0⟩, ⟨"§ 16, stk. 9", "A20230067830", "22", 3⟩, ⟨"§ 17 a, stk. 2", "A20230067830", "61", 0⟩, ⟨"§ 17 b", "A20230067830", "30", 0⟩]
def expectedExtFaults_A20230067830_0 : List ParaFault := [⟨"§ 15 k, stk. 1", "A20230067830 § 15 j", "missing_para"⟩, ⟨"§ 15 k, stk. 1", "A20230067830 § 15 j", "missing_para"⟩]
theorem ext_verified_A20230067830_0 : checkExtParaRefsTo DkLaw.D.A20230067830.law extRefs_A20230067830_0 = expectedExtFaults_A20230067830_0 := by decide +kernel

def extRefs_A20230072230_0 : List ExtParaRef := [⟨"§ 7 f, stk. 1", "A20230072230", "1", 2⟩, ⟨"§ 7 f, stk. 3", "A20230072230", "1", 3⟩]
def expectedExtFaults_A20230072230_0 : List ParaFault := []
theorem ext_verified_A20230072230_0 : checkExtParaRefsTo DkLaw.D.A20230072230.law extRefs_A20230072230_0 = expectedExtFaults_A20230072230_0 := by decide +kernel

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 7", "A20230109129", "37 b", 0⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := []
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

def extRefs_A20230118129_0 : List ExtParaRef := [⟨"§ 9 a, stk. 11", "A20230118129", "3", 0⟩, ⟨"§ 9 a, stk. 11", "A20230118129", "5", 0⟩, ⟨"§ 9 a, stk. 11", "A20230118129", "8", 0⟩, ⟨"§ 33, stk. 8", "A20230118129", "5", 0⟩, ⟨"§ 33, stk. 8", "A20230118129", "8", 0⟩]
def expectedExtFaults_A20230118129_0 : List ParaFault := []
theorem ext_verified_A20230118129_0 : checkExtParaRefsTo DkLaw.D.A20230118129.law extRefs_A20230118129_0 = expectedExtFaults_A20230118129_0 := by decide +kernel

def extRefs_A20230151029_0 : List ExtParaRef := [⟨"§ 16, stk. 9", "A20230151029", "30", 1⟩, ⟨"§ 16, stk. 9", "A20230151029", "35", 3⟩]
def expectedExtFaults_A20230151029_0 : List ParaFault := []
theorem ext_verified_A20230151029_0 : checkExtParaRefsTo DkLaw.D.A20230151029.law extRefs_A20230151029_0 = expectedExtFaults_A20230151029_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 5, stk. 5", "A20240001229", "2", 0⟩, ⟨"§ 5, stk. 6", "A20240001229", "2", 0⟩, ⟨"§ 5 a", "A20240001229", "10", 0⟩, ⟨"§ 5 a", "A20240001229", "11", 0⟩, ⟨"§ 5 a", "A20240001229", "13", 0⟩, ⟨"§ 8 x, stk. 4", "A20240001229", "2", 0⟩, ⟨"§ 8 y, stk. 3", "A20240001229", "11", 0⟩, ⟨"§ 8 y, stk. 3", "A20240001229", "13", 0⟩, ⟨"§ 9 e, stk. 4", "A20240001229", "10", 0⟩, ⟨"§ 9 e, stk. 4", "A20240001229", "13", 0⟩, ⟨"§ 12 b, stk. 2", "A20240001229", "10", 0⟩, ⟨"§ 12 b, stk. 2", "A20240001229", "13", 0⟩, ⟨"§ 12 b, stk. 3", "A20240001229", "10", 0⟩, ⟨"§ 12 b, stk. 3", "A20240001229", "13", 0⟩, ⟨"§ 16 b, stk. 3", "A20240001229", "10", 0⟩, ⟨"§ 16 b, stk. 3", "A20240001229", "13", 0⟩, ⟨"§ 16 i, stk. 9", "A20240001229", "10", 0⟩, ⟨"§ 16 i, stk. 9", "A20240001229", "12", 0⟩, ⟨"§ 16 i, stk. 10", "A20240001229", "10", 0⟩, ⟨"§ 16 i, stk. 10", "A20240001229", "12", 0⟩, ⟨"§ 17 a, stk. 4", "A20240001229", "79", 0⟩, ⟨"§ 27 e, stk. 2", "A20240001229", "2", 0⟩, ⟨"§ 28, stk. 7", "A20240001229", "2", 0⟩, ⟨"§ 28, stk. 8", "A20240001229", "2", 0⟩, ⟨"§ 28, stk. 8", "A20240001229", "10", 0⟩, ⟨"§ 28, stk. 8", "A20240001229", "11", 0⟩, ⟨"§ 28, stk. 8", "A20240001229", "13", 0⟩, ⟨"§ 32 d", "A20240001229", "2", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 7", "A20240028029", "177", 1⟩, ⟨"§ 7", "A20240028029", "177", 3⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := [⟨"§ 7", "A20240028029 § 177, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20240032830_0 : List ExtParaRef := [⟨"§ 7", "A20240032830", "2", 0⟩, ⟨"§ 7", "A20240032830", "3", 0⟩]
def expectedExtFaults_A20240032830_0 : List ParaFault := []
theorem ext_verified_A20240032830_0 : checkExtParaRefsTo DkLaw.D.A20240032830.law extRefs_A20240032830_0 = expectedExtFaults_A20240032830_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20240046029", "1", 0⟩, ⟨"§ 3, stk. 4", "A20240046029", "2", 0⟩, ⟨"§ 5, stk. 7", "A20240046029", "1", 0⟩, ⟨"§ 5 a", "A20240046029", "1", 0⟩, ⟨"§ 5 b", "A20240046029", "1", 0⟩, ⟨"§ 5 g, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 5 h, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 5 h, stk. 1", "A20240046029", "2", 1⟩, ⟨"§ 7 l", "A20240046029", "48 f", 1⟩, ⟨"§ 7 l", "A20240046029", "49 b", 0⟩, ⟨"§ 7 ø, stk. 1", "A20240046029", "69 a", 0⟩, ⟨"§ 7 ø, stk. 2", "A20240046029", "69 a", 0⟩, ⟨"§ 8 m, stk. 2", "A20240046029", "1", 0⟩, ⟨"§ 8 m, stk. 4", "A20240046029", "2", 1⟩, ⟨"§ 9 a, stk. 9", "A20240046029", "43", 2⟩, ⟨"§ 12 b, stk. 5", "A20240046029", "33 c", 0⟩, ⟨"§ 12 b, stk. 10", "A20240046029", "1", 0⟩, ⟨"§ 12 b, stk. 10", "A20240046029", "2", 1⟩, ⟨"§ 13 a, stk. 1", "A20240046029", "25 a", 3⟩, ⟨"§ 16, stk. 17", "A20240046029", "43", 1⟩, ⟨"§ 16 a, stk. 4", "A20240046029", "1", 0⟩, ⟨"§ 16 h, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 16 i, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 16 i, stk. 6", "A20240046029", "1", 0⟩, ⟨"§ 16 k, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 16 k, stk. 6", "A20240046029", "9", 0⟩, ⟨"§ 27 e, stk. 4", "A20240046029", "1", 0⟩, ⟨"§ 28, stk. 4", "A20240046029", "1", 0⟩, ⟨"§ 28, stk. 4", "A20240046029", "2", 1⟩, ⟨"§ 28, stk. 5", "A20240046029", "2", 1⟩, ⟨"§ 28, stk. 5", "A20240046029", "1", 0⟩, ⟨"§ 28, stk. 6", "A20240046029", "73 e", 0⟩, ⟨"§ 30 a, stk. 1", "A20240046029", "25 a", 3⟩, ⟨"§ 30 a, stk. 2", "A20240046029", "25 a", 3⟩, ⟨"§ 30 a, stk. 6", "A20240046029", "25 a", 3⟩, ⟨"§ 33, stk. 6", "A20240046029", "10", 1⟩, ⟨"§ 33 a, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 33 h, stk. 2", "A20240046029", "1", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 7 r, stk. 1", "A20240103129", "13", 4⟩, ⟨"§ 8 p, stk. 1", "A20240103129", "2", 2⟩, ⟨"§ 8 p, stk. 1", "A20240103129", "2", 3⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20240103629_0 : List ExtParaRef := [⟨"§ 7 f, stk. 1", "A20240103629", "7", 1⟩]
def expectedExtFaults_A20240103629_0 : List ParaFault := []
theorem ext_verified_A20240103629_0 : checkExtParaRefsTo DkLaw.D.A20240103629.law extRefs_A20240103629_0 = expectedExtFaults_A20240103629_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 17 a, stk. 4", "A20240104029", "5 e", 0⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 7 o, stk. 1", "A20240124329", "24", 0⟩, ⟨"§ 9 j, stk. 1", "A20240124329", "19", 0⟩, ⟨"§ 9 j, stk. 1", "A20240124329", "19", 2⟩, ⟨"§ 9 j, stk. 1", "A20240124329", "19", 4⟩, ⟨"§ 9 l, stk. 1", "A20240124329", "18", 0⟩, ⟨"§ 9 l, stk. 1", "A20240124329", "19", 0⟩, ⟨"§ 9 l, stk. 2", "A20240124329", "20", 1⟩, ⟨"§ 9 l, stk. 2", "A20240124329", "18", 0⟩, ⟨"§ 9 l, stk. 2", "A20240124329", "19", 0⟩, ⟨"§ 9 l, stk. 2", "A20240124329", "2", 1⟩, ⟨"§ 16 g", "A20240124329", "24", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 7", "A20240165130", "15", 0⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20250020729_0 : List ExtParaRef := [⟨"§ 5 h, stk. 1", "A20250020729", "1", 0⟩, ⟨"§ 7 v, stk. 1", "A20250020729", "4", 2⟩, ⟨"§ 7 v, stk. 2", "A20250020729", "1", 1⟩, ⟨"§ 7 v, stk. 2", "A20250020729", "4", 1⟩, ⟨"§ 7 v, stk. 3", "A20250020729", "1", 1⟩, ⟨"§ 8 s, stk. 1", "A20250020729", "1", 0⟩, ⟨"§ 8 y, stk. 1", "A20250020729", "1", 0⟩, ⟨"§ 16 h, stk. 2", "A20250020729", "12", 0⟩, ⟨"§ 33 h, stk. 1", "A20250020729", "1", 0⟩]
def expectedExtFaults_A20250020729_0 : List ParaFault := []
theorem ext_verified_A20250020729_0 : checkExtParaRefsTo DkLaw.D.A20250020729.law extRefs_A20250020729_0 = expectedExtFaults_A20250020729_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 16 e, stk. 1", "A20250033129", "206", 2⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20250037029_0 : List ExtParaRef := [⟨"§ 16, stk. 4", "A20250037029", "9 a", 0⟩, ⟨"§ 16, stk. 4", "A20250037029", "1", 4⟩, ⟨"§ 16, stk. 4", "A20250037029", "5 b", 0⟩, ⟨"§ 16, stk. 4", "A20250037029", "5 d", 0⟩]
def expectedExtFaults_A20250037029_0 : List ParaFault := [⟨"§ 16, stk. 4", "A20250037029 § 5 d", "repealed_para"⟩]
theorem ext_verified_A20250037029_0 : checkExtParaRefsTo DkLaw.D.A20250037029.law extRefs_A20250037029_0 = expectedExtFaults_A20250037029_0 := by decide +kernel

def extRefs_A20250044729_0 : List ExtParaRef := [⟨"§ 16 a, stk. 4", "A20250044729", "12", 3⟩, ⟨"§ 16 b, stk. 5", "A20250044729", "12", 3⟩]
def expectedExtFaults_A20250044729_0 : List ParaFault := []
theorem ext_verified_A20250044729_0 : checkExtParaRefsTo DkLaw.D.A20250044729.law extRefs_A20250044729_0 = expectedExtFaults_A20250044729_0 := by decide +kernel

def extRefs_A20250047729_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250047729", "21", 1⟩, ⟨"§ 2, stk. 1", "A20250047729", "21", 4⟩, ⟨"§ 5 h, stk. 1", "A20250047729", "21", 4⟩]
def expectedExtFaults_A20250047729_0 : List ParaFault := []
theorem ext_verified_A20250047729_0 : checkExtParaRefsTo DkLaw.D.A20250047729.law extRefs_A20250047729_0 = expectedExtFaults_A20250047729_0 := by decide +kernel

def extRefs_A20250105029_0 : List ExtParaRef := [⟨"§ 15 r, stk. 2", "A20250105029", "1", 1⟩]
def expectedExtFaults_A20250105029_0 : List ParaFault := []
theorem ext_verified_A20250105029_0 : checkExtParaRefsTo DkLaw.D.A20250105029.law extRefs_A20250105029_0 = expectedExtFaults_A20250105029_0 := by decide +kernel

def extRefs_A20250105929_0 : List ExtParaRef := [⟨"§ 8 a, stk. 1", "A20250105929", "26", 0⟩, ⟨"§ 8 f", "A20250105929", "41", 1⟩, ⟨"§ 8 f", "A20250105929", "41", 0⟩, ⟨"§ 8 h, stk. 1", "A20250105929", "26", 0⟩, ⟨"§ 8 s, stk. 3", "A20250105929", "40", 0⟩, ⟨"§ 10, stk. 5", "A20250105929", "41", 2⟩, ⟨"§ 10, stk. 5", "A20250105929", "41", 3⟩, ⟨"§ 11, stk. 2", "A20250105929", "41", 2⟩, ⟨"§ 11, stk. 2", "A20250105929", "41", 3⟩, ⟨"§ 12, stk. 2", "A20250105929", "26", 0⟩, ⟨"§ 13, stk. 2", "A20250105929", "31", 0⟩, ⟨"§ 15 k, stk. 4", "A20250105929", "27", 0⟩, ⟨"§ 15 o, stk. 1", "A20250105929", "43", 0⟩, ⟨"§ 15 q, stk. 1", "A20250105929", "43", 0⟩, ⟨"§ 15 r, stk. 4", "A20250105929", "43", 0⟩, ⟨"§ 16 c, stk. 12", "A20250105929", "18", 5⟩]
def expectedExtFaults_A20250105929_0 : List ParaFault := []
theorem ext_verified_A20250105929_0 : checkExtParaRefsTo DkLaw.D.A20250105929.law extRefs_A20250105929_0 = expectedExtFaults_A20250105929_0 := by decide +kernel

def extRefs_A20250116429_0 : List ExtParaRef := [⟨"§ 16, stk. 4", "A20250116429", "4", 0⟩]
def expectedExtFaults_A20250116429_0 : List ParaFault := []
theorem ext_verified_A20250116429_0 : checkExtParaRefsTo DkLaw.D.A20250116429.law extRefs_A20250116429_0 = expectedExtFaults_A20250116429_0 := by decide +kernel

def extRefs_A20250117629_0 : List ExtParaRef := [⟨"§ 7 p, stk. 2", "A20250117629", "4", 2⟩, ⟨"§ 16 a, stk. 4", "A20250117629", "13", 0⟩, ⟨"§ 16 c, stk. 4", "A20250117629", "14", 1⟩, ⟨"§ 16 c, stk. 4", "A20250117629", "26", 5⟩, ⟨"§ 16 c, stk. 4", "A20250117629", "26", 4⟩, ⟨"§ 16 c, stk. 4", "A20250117629", "6", 0⟩, ⟨"§ 16 c, stk. 4", "A20250117629", "29", 0⟩, ⟨"§ 16 c, stk. 4", "A20250117629", "33", 0⟩, ⟨"§ 16 c, stk. 5", "A20250117629", "14", 1⟩, ⟨"§ 16 c, stk. 5", "A20250117629", "4", 0⟩, ⟨"§ 16 c, stk. 5", "A20250117629", "26", 5⟩, ⟨"§ 16 c, stk. 5", "A20250117629", "29", 0⟩, ⟨"§ 16 c, stk. 5", "A20250117629", "33", 0⟩, ⟨"§ 16 c, stk. 9", "A20250117629", "4", 0⟩, ⟨"§ 28, stk. 1", "A20250117629", "4", 2⟩, ⟨"§ 28, stk. 2", "A20250117629", "4", 2⟩, ⟨"§ 28, stk. 3", "A20250117629", "4", 2⟩, ⟨"§ 33 d, stk. 6", "A20250117629", "4", 2⟩]
def expectedExtFaults_A20250117629_0 : List ParaFault := []
theorem ext_verified_A20250117629_0 : checkExtParaRefsTo DkLaw.D.A20250117629.law extRefs_A20250117629_0 = expectedExtFaults_A20250117629_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 9 c, stk. 4", "A20250122129", "45", 0⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20250122229_0 : List ExtParaRef := [⟨"§ 7 b, stk. 1", "A20250122229", "40", 0⟩, ⟨"§ 7 o, stk. 1", "A20250122229", "40", 8⟩, ⟨"§ 7 y, stk. 1", "A20250122229", "40 a", 0⟩, ⟨"§ 7 y, stk. 1", "A20250122229", "40 c", 0⟩, ⟨"§ 7 y, stk. 2", "A20250122229", "40 c", 0⟩, ⟨"§ 8 b, stk. 4", "A20250122229", "6", 1⟩, ⟨"§ 8 x, stk. 1", "A20250122229", "6", 1⟩, ⟨"§ 12 b, stk. 4", "A20250122229", "40", 7⟩, ⟨"§ 14, stk. 3", "A20250122229", "45", 2⟩, ⟨"§ 15 k, stk. 6", "A20250122229", "45", 2⟩, ⟨"§ 15 o, stk. 2", "A20250122229", "14", 3⟩, ⟨"§ 15 q, stk. 3", "A20250122229", "14", 3⟩, ⟨"§ 32 f", "A20250122229", "9", 0⟩, ⟨"§ 32 f", "A20250122229", "21", 0⟩, ⟨"§ 32 f", "A20250122229", "40", 0⟩]
def expectedExtFaults_A20250122229_0 : List ParaFault := []
theorem ext_verified_A20250122229_0 : checkExtParaRefsTo DkLaw.D.A20250122229.law extRefs_A20250122229_0 = expectedExtFaults_A20250122229_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 3, stk. 7", "A20250122829", "26", 1⟩, ⟨"§ 3, stk. 7", "A20250122829", "27", 2⟩, ⟨"§ 7 p, stk. 7", "A20250122829", "17", 1⟩, ⟨"§ 7 q, stk. 1", "A20250122829", "52", 0⟩, ⟨"§ 7 q, stk. 3", "A20250122829", "52", 7⟩, ⟨"§ 8 q, stk. 5", "A20250122829", "26", 0⟩, ⟨"§ 8 q, stk. 5", "A20250122829", "27", 0⟩, ⟨"§ 8 y, stk. 4", "A20250122829", "26", 0⟩, ⟨"§ 8 y, stk. 4", "A20250122829", "27", 0⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 8 d", "A20250129429", "144", 0⟩, ⟨"§ 8 d", "A20250129429", "299", 2⟩, ⟨"§ 8 d", "A20250129429", "304 a", 2⟩, ⟨"§ 8 d", "A20250129429", "10 b", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 7", "A20260020729", "63 c", 0⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260036429_0 : List ExtParaRef := [⟨"§ 7", "A20260036429", "21", 0⟩]
def expectedExtFaults_A20260036429_0 : List ParaFault := []
theorem ext_verified_A20260036429_0 : checkExtParaRefsTo DkLaw.D.A20260036429.law extRefs_A20260036429_0 = expectedExtFaults_A20260036429_0 := by decide +kernel

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"§ 7", "A20260036629", "34", 0⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 7 p, stk. 7", "A20260040229", "7", 3⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

def extRefs_A20260042029_0 : List ExtParaRef := [⟨"§ 7", "A20260042029", "46", 2⟩, ⟨"§ 7", "A20260042029", "46", 3⟩]
def expectedExtFaults_A20260042029_0 : List ParaFault := []
theorem ext_verified_A20260042029_0 : checkExtParaRefsTo DkLaw.D.A20260042029.law extRefs_A20260042029_0 = expectedExtFaults_A20260042029_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"§ 7", "A20260044029", "18", 0⟩, ⟨"§ 7", "A20260044029", "4", 0⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 7", "A20260045329", "22", 0⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := [⟨"§ 7", "A20260045329 § 22", "repealed_para"⟩]
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 7 f, stk. 1", "A20260046529", "28 b", 1⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

def extRefs_A20260046629_0 : List ExtParaRef := [⟨"§ 7", "A20260046629", "10", 8⟩]
def expectedExtFaults_A20260046629_0 : List ParaFault := []
theorem ext_verified_A20260046629_0 : checkExtParaRefsTo DkLaw.D.A20260046629.law extRefs_A20260046629_0 = expectedExtFaults_A20260046629_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 7 f, stk. 1", "A20260054429", "22", 1⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 7", "A20260064129", "97", 7⟩, ⟨"§ 7", "A20260064129", "100", 0⟩, ⟨"§ 7", "A20260064129", "101", 9⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 7", "A20260064229", "59", 1⟩, ⟨"§ 7", "A20260064229", "89", 5⟩, ⟨"§ 7", "A20260064229", "34", 0⟩, ⟨"§ 9, stk. 6", "A20260064229", "57", 0⟩, ⟨"§ 9, stk. 6", "A20260064229", "58", 1⟩, ⟨"§ 9, stk. 6", "A20260064229", "197", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 7", "A20260066729", "85 a", 2⟩, ⟨"§ 7", "A20260066729", "17", 7⟩, ⟨"§ 7", "A20260066729", "27", 0⟩, ⟨"§ 7", "A20260066729", "85", 5⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 7", "A20260079329", "86", 0⟩, ⟨"§ 7", "A20260079329", "34", 0⟩, ⟨"§ 7", "A20260079329", "87", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"§ 7", "A20260079329 § 34", "repealed_para"⟩, ⟨"§ 7", "A20260079329 § 87", "missing_para"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 9 c, stk. 4", "A20260080829", "84", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 7 p, stk. 7", "A20260084929", "34", 1⟩, ⟨"§ 12 b, stk. 2", "A20260084929", "8", 0⟩, ⟨"§ 12 b, stk. 5", "A20260084929", "34", 0⟩, ⟨"§ 12 b, stk. 5", "A20260084929", "35", 0⟩, ⟨"§ 12 b, stk. 5", "A20260084929", "35 a", 0⟩, ⟨"§ 16 a, stk. 2", "A20260084929", "21", 0⟩, ⟨"§ 16 a, stk. 3", "A20260084929", "4 c", 0⟩, ⟨"§ 16 a, stk. 3", "A20260084929", "17", 0⟩, ⟨"§ 16 a, stk. 5", "A20260084929", "4", 0⟩, ⟨"§ 16 b, stk. 2", "A20260084929", "4", 0⟩, ⟨"§ 16 b, stk. 2", "A20260084929", "4 c", 0⟩, ⟨"§ 16 b, stk. 2", "A20260084929", "17", 0⟩, ⟨"§ 16 b, stk. 2", "A20260084929", "19 a", 0⟩, ⟨"§ 16 b, stk. 2", "A20260084929", "19 b", 0⟩, ⟨"§ 16 b, stk. 2", "A20260084929", "19 c", 0⟩, ⟨"§ 16 b, stk. 2", "A20260084929", "3", 0⟩, ⟨"§ 16 c, stk. 4", "A20260084929", "19 a", 0⟩, ⟨"§ 16 c, stk. 4", "A20260084929", "19 b", 0⟩, ⟨"§ 16 c, stk. 4", "A20260084929", "19 c", 0⟩, ⟨"§ 16 c, stk. 4", "A20260084929", "25", 0⟩, ⟨"§ 16 c, stk. 4", "A20260084929", "26", 2⟩, ⟨"§ 16 c, stk. 4", "A20260084929", "26", 3⟩, ⟨"§ 16 c, stk. 4", "A20260084929", "26", 4⟩, ⟨"§ 16 c, stk. 4", "A20260084929", "26", 5⟩, ⟨"§ 16 c, stk. 4", "A20260084929", "23", 8⟩, ⟨"§ 16 c, stk. 5", "A20260084929", "19 a", 0⟩, ⟨"§ 16 c, stk. 5", "A20260084929", "19 b", 0⟩, ⟨"§ 16 c, stk. 5", "A20260084929", "19 c", 0⟩, ⟨"§ 16 c, stk. 5", "A20260084929", "25", 0⟩, ⟨"§ 16 c, stk. 5", "A20260084929", "26", 2⟩, ⟨"§ 16 c, stk. 5", "A20260084929", "26", 3⟩, ⟨"§ 16 c, stk. 5", "A20260084929", "26", 4⟩, ⟨"§ 16 c, stk. 5", "A20260084929", "26", 6⟩, ⟨"§ 16 c, stk. 5", "A20260084929", "23", 8⟩, ⟨"§ 16 c, stk. 10", "A20260084929", "21", 0⟩, ⟨"§ 16 c, stk. 10", "A20260084929", "22", 0⟩, ⟨"§ 16 c, stk. 12", "A20260084929", "19 a", 0⟩, ⟨"§ 16 c, stk. 12", "A20260084929", "19 b", 0⟩, ⟨"§ 16 c, stk. 12", "A20260084929", "19 c", 0⟩, ⟨"§ 16 i, stk. 8", "A20260084929", "23", 8⟩, ⟨"§ 16 k, stk. 4", "A20260084929", "19", 0⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

def extRefs_A20260096429_0 : List ExtParaRef := [⟨"§ 17 a, stk. 2", "A20260096429", "33", 0⟩]
def expectedExtFaults_A20260096429_0 : List ParaFault := []
theorem ext_verified_A20260096429_0 : checkExtParaRefsTo DkLaw.D.A20260096429.law extRefs_A20260096429_0 = expectedExtFaults_A20260096429_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 9 j, stk. 5", "A20260097029", "1 a", 0⟩, ⟨"§ 9 l, stk. 2", "A20260097029", "1 a", 0⟩, ⟨"§ 9 l, stk. 3", "A20260097029", "1 a", 0⟩, ⟨"§ 12 a, stk. 1", "A20260097029", "1 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 5, stk. 4", "A20260098429", "1", 1⟩, ⟨"§ 5, stk. 10", "A20260098429", "31 d", 0⟩, ⟨"§ 5, stk. 10", "A20260098429", "12 c", 1⟩, ⟨"§ 5, stk. 10", "A20260098429", "12 a", 4⟩, ⟨"§ 5 h, stk. 1", "A20260098429", "1", 1⟩, ⟨"§ 5 h, stk. 1", "A20260098429", "2", 1⟩, ⟨"§ 7 v, stk. 3", "A20260098429", "31 c", 0⟩, ⟨"§ 8 n, stk. 2", "A20260098429", "31 a", 0⟩, ⟨"§ 8 r, stk. 2", "A20260098429", "3 a", 0⟩, ⟨"§ 8 r, stk. 3", "A20260098429", "17", 1⟩, ⟨"§ 8 s, stk. 1", "A20260098429", "1", 0⟩, ⟨"§ 8 s, stk. 1", "A20260098429", "2", 0⟩, ⟨"§ 8 x, stk. 1", "A20260098429", "17", 1⟩, ⟨"§ 8 x, stk. 2", "A20260098429", "31", 0⟩, ⟨"§ 8 x, stk. 2", "A20260098429", "31 a", 0⟩, ⟨"§ 8 x, stk. 2", "A20260098429", "31", 8⟩, ⟨"§ 8 x, stk. 2", "A20260098429", "31 a", 6⟩, ⟨"§ 8 x, stk. 2", "A20260098429", "31 a", 10⟩, ⟨"§ 8 x, stk. 4", "A20260098429", "29 b", 5⟩, ⟨"§ 8 x, stk. 5", "A20260098429", "29 b", 4⟩, ⟨"§ 8 x, stk. 5", "A20260098429", "30", 0⟩, ⟨"§ 8 y, stk. 1", "A20260098429", "1", 0⟩, ⟨"§ 8 y, stk. 1", "A20260098429", "2", 0⟩, ⟨"§ 12 b, stk. 10", "A20260098429", "1", 0⟩, ⟨"§ 12 b, stk. 10", "A20260098429", "2", 1⟩, ⟨"§ 16 a, stk. 3", "A20260098429", "2", 1⟩, ⟨"§ 16 a, stk. 3", "A20260098429", "2", 8⟩, ⟨"§ 16 a, stk. 3", "A20260098429", "13", 1⟩, ⟨"§ 16 a, stk. 4", "A20260098429", "5 b", 4⟩, ⟨"§ 16 b, stk. 2", "A20260098429", "2", 1⟩, ⟨"§ 16 b, stk. 2", "A20260098429", "2", 8⟩, ⟨"§ 16 b, stk. 2", "A20260098429", "13", 1⟩, ⟨"§ 16 b, stk. 5", "A20260098429", "5 b", 4⟩, ⟨"§ 16 c, stk. 5", "A20260098429", "1", 8⟩, ⟨"§ 16 c, stk. 9", "A20260098429", "1", 8⟩, ⟨"§ 16 e, stk. 1", "A20260098429", "1", 1⟩, ⟨"§ 16 h, stk. 1", "A20260098429", "32", 5⟩, ⟨"§ 16 h, stk. 1", "A20260098429", "17", 1⟩, ⟨"§ 16 h, stk. 2", "A20260098429", "31 a", 0⟩, ⟨"§ 16 h, stk. 2", "A20260098429", "32", 0⟩, ⟨"§ 16 h, stk. 3", "A20260098429", "8", 2⟩, ⟨"§ 16 h, stk. 4", "A20260098429", "31 a", 8⟩, ⟨"§ 16 h, stk. 8", "A20260098429", "4 a", 1⟩, ⟨"§ 16 h, stk. 11", "A20260098429", "32", 10⟩, ⟨"§ 16 h, stk. 12", "A20260098429", "32", 11⟩, ⟨"§ 16 h, stk. 14", "A20260098429", "32", 11⟩, ⟨"§ 16 h, stk. 14", "A20260098429", "32", 5⟩, ⟨"§ 16 i, stk. 8", "A20260098429", "32", 0⟩, ⟨"§ 27 a, stk. 2", "A20260098429", "31 c", 0⟩, ⟨"§ 33, stk. 5", "A20260098429", "5", 7⟩, ⟨"§ 33, stk. 5", "A20260098429", "5", 8⟩, ⟨"§ 33, stk. 7", "A20260098429", "1", 0⟩, ⟨"§ 33, stk. 7", "A20260098429", "2", 0⟩, ⟨"§ 33 d, stk. 5", "A20260098429", "5", 7⟩, ⟨"§ 33 d, stk. 5", "A20260098429", "31 a", 0⟩, ⟨"§ 33 h, stk. 1", "A20260098429", "1", 0⟩, ⟨"§ 33 h, stk. 1", "A20260098429", "12", 0⟩, ⟨"§ 33 h, stk. 1", "A20260098429", "31", 0⟩, ⟨"§ 33 h, stk. 1", "A20260098429", "31 a", 0⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A20250150029
