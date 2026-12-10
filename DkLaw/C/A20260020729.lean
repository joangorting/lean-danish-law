import DkLaw.Basic
import DkLaw.D.A20050008829
import DkLaw.D.A20110090329
import DkLaw.D.A20140043329
import DkLaw.D.A20140045929
import DkLaw.D.A20190092829
import DkLaw.D.A20200090830
import DkLaw.D.A20220034130
import DkLaw.D.A20230151029
import DkLaw.D.A20240043529
import DkLaw.D.A20240057229
import DkLaw.D.A20240165130
import DkLaw.D.A20250099529
import DkLaw.D.A20250125429
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260043229
import DkLaw.D.A20260064129
import DkLaw.D.A20260068029
import DkLaw.D.A20260079329
import DkLaw.D.A20260089629
import DkLaw.D.A20260097529
import DkLaw.D.A20260098229

namespace DkLaw.C.A20260020729
open DkLaw

def extRefs_A20050008829_0 : List ExtParaRef := [⟨"§ 128 a, stk. 3", "A20050008829", "2", 1⟩]
def expectedExtFaults_A20050008829_0 : List ParaFault := []
theorem ext_verified_A20050008829_0 : checkExtParaRefsTo DkLaw.D.A20050008829.law extRefs_A20050008829_0 = expectedExtFaults_A20050008829_0 := by decide +kernel

def extRefs_A20110090329_0 : List ExtParaRef := [⟨"§ 59, stk. 10", "A20110090329", "67", 0⟩, ⟨"§ 79", "A20110090329", "19", 0⟩, ⟨"§ 151, stk. 1", "A20110090329", "63", 0⟩]
def expectedExtFaults_A20110090329_0 : List ParaFault := [⟨"§ 79", "A20110090329 § 19", "missing_para"⟩, ⟨"§ 151, stk. 1", "A20110090329 § 63", "repealed_para"⟩]
theorem ext_verified_A20110090329_0 : checkExtParaRefsTo DkLaw.D.A20110090329.law extRefs_A20110090329_0 = expectedExtFaults_A20110090329_0 := by decide +kernel

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 178, stk. 3", "A20140043329", "28", 1⟩, ⟨"§ 178, stk. 3", "A20140043329", "28", 3⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 75 i, stk. 7", "A20140045929", "5", 1⟩, ⟨"§ 75 i, stk. 7", "A20140045929", "5", 2⟩, ⟨"§ 82, stk. 3", "A20140045929", "5", 1⟩, ⟨"§ 82, stk. 3", "A20140045929", "5", 2⟩, ⟨"§ 156 c", "A20140045929", "5", 1⟩, ⟨"§ 156 c", "A20140045929", "5", 2⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20190092829_0 : List ExtParaRef := [⟨"§ 20, stk. 7", "A20190092829", "26", 0⟩, ⟨"§ 27, stk. 4", "A20190092829", "85", 1⟩, ⟨"§ 28, stk. 1", "A20190092829", "39", 6⟩, ⟨"§ 51, stk. 7", "A20190092829", "86", 1⟩, ⟨"§ 51, stk. 7", "A20190092829", "86", 2⟩, ⟨"§ 51, stk. 7", "A20190092829", "86", 3⟩, ⟨"§ 53, stk. 3", "A20190092829", "85", 2⟩, ⟨"§ 54, stk. 4", "A20190092829", "85", 4⟩, ⟨"§ 54, stk. 4", "A20190092829", "86", 8⟩, ⟨"§ 56 a", "A20190092829", "85", 4⟩, ⟨"§ 58 c", "A20190092829", "86", 8⟩, ⟨"§ 63, stk. 3", "A20190092829", "4", 3⟩, ⟨"§ 63, stk. 4", "A20190092829", "4", 3⟩, ⟨"§ 63, stk. 4", "A20190092829", "88", 0⟩, ⟨"§ 63 b", "A20190092829", "23", 0⟩, ⟨"§ 63 d, stk. 2", "A20190092829", "90", 1⟩, ⟨"§ 63 e, stk. 1", "A20190092829", "85", 1⟩, ⟨"§ 63 e, stk. 1", "A20190092829", "90", 1⟩, ⟨"§ 74 a", "A20190092829", "78", 0⟩]
def expectedExtFaults_A20190092829_0 : List ParaFault := [⟨"§ 54, stk. 4", "A20190092829 § 85, stk. 4", "stk_out_of_range"⟩, ⟨"§ 56 a", "A20190092829 § 85, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20190092829_0 : checkExtParaRefsTo DkLaw.D.A20190092829.law extRefs_A20190092829_0 = expectedExtFaults_A20190092829_0 := by decide +kernel

def extRefs_A20200090830_0 : List ExtParaRef := [⟨"§ 40, stk. 2", "A20200090830", "20", 0⟩, ⟨"§ 40, stk. 2", "A20200090830", "23", 0⟩]
def expectedExtFaults_A20200090830_0 : List ParaFault := []
theorem ext_verified_A20200090830_0 : checkExtParaRefsTo DkLaw.D.A20200090830.law extRefs_A20200090830_0 = expectedExtFaults_A20200090830_0 := by decide +kernel

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 27 a, stk. 2", "A20220034130", "6", 4⟩, ⟨"§ 27 a, stk. 4", "A20220034130", "120", 0⟩, ⟨"§ 27 a, stk. 4", "A20220034130", "46", 0⟩, ⟨"§ 27 a, stk. 4", "A20220034130", "48", 0⟩, ⟨"§ 27 a, stk. 5", "A20220034130", "42", 0⟩, ⟨"§ 27 a, stk. 5", "A20220034130", "44", 5⟩, ⟨"§ 27 a, stk. 6", "A20220034130", "54", 1⟩, ⟨"§ 27 a, stk. 6", "A20220034130", "54", 2⟩, ⟨"§ 27 a, stk. 8", "A20220034130", "59", 0⟩, ⟨"§ 27 a, stk. 8", "A20220034130", "62", 0⟩, ⟨"§ 27 a, stk. 9", "A20220034130", "120", 0⟩, ⟨"§ 58 d", "A20220034130", "1", 5⟩, ⟨"§ 143 q", "A20220034130", "1", 5⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20230151029_0 : List ExtParaRef := [⟨"§ 27, stk. 7", "A20230151029", "6", 0⟩]
def expectedExtFaults_A20230151029_0 : List ParaFault := []
theorem ext_verified_A20230151029_0 : checkExtParaRefsTo DkLaw.D.A20230151029.law extRefs_A20230151029_0 = expectedExtFaults_A20230151029_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 168 b, stk. 4", "A20240043529", "103", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 63, stk. 5", "A20240057229", "19", 1⟩, ⟨"§ 119 a, stk. 3", "A20240057229", "15", 2⟩, ⟨"§ 119 a, stk. 4", "A20240057229", "15", 2⟩, ⟨"§ 119 a, stk. 8", "A20240057229", "15", 2⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 54 a, stk. 1", "A20240165130", "47", 0⟩, ⟨"§ 58 a, stk. 1", "A20240165130", "47", 0⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20250099529_0 : List ExtParaRef := [⟨"§ 51, stk. 2", "A20250099529", "24 a", 1⟩, ⟨"§ 51 a, stk. 4", "A20250099529", "65", 0⟩, ⟨"§ 62, stk. 1", "A20250099529", "65", 0⟩, ⟨"§ 175, stk. 1", "A20250099529", "46", 0⟩, ⟨"§ 175, stk. 1", "A20250099529", "40", 1⟩, ⟨"§ 175, stk. 2", "A20250099529", "46", 1⟩, ⟨"§ 175, stk. 4", "A20250099529", "46", 3⟩]
def expectedExtFaults_A20250099529_0 : List ParaFault := []
theorem ext_verified_A20250099529_0 : checkExtParaRefsTo DkLaw.D.A20250099529.law extRefs_A20250099529_0 = expectedExtFaults_A20250099529_0 := by decide +kernel

def extRefs_A20250125429_0 : List ExtParaRef := [⟨"§ 78, stk. 5", "A20250125429", "74", 3⟩, ⟨"§ 78, stk. 5", "A20250125429", "76", 4⟩, ⟨"§ 78, stk. 5", "A20250125429", "77", 2⟩, ⟨"§ 78, stk. 5", "A20250125429", "79", 2⟩, ⟨"§ 89 b, stk. 1", "A20250125429", "74", 3⟩, ⟨"§ 89 b, stk. 1", "A20250125429", "76", 4⟩, ⟨"§ 89 b, stk. 1", "A20250125429", "77", 2⟩, ⟨"§ 89 b, stk. 1", "A20250125429", "79", 2⟩, ⟨"§ 91, stk. 15", "A20250125429", "11", 2⟩, ⟨"§ 91, stk. 15", "A20250125429", "11 a", 1⟩, ⟨"§ 92, stk. 4", "A20250125429", "11", 2⟩, ⟨"§ 92, stk. 4", "A20250125429", "11 a", 1⟩, ⟨"§ 92 a, stk. 1", "A20250125429", "130", 0⟩, ⟨"§ 92 a, stk. 1", "A20250125429", "13", 0⟩, ⟨"§ 92 a, stk. 1", "A20250125429", "11 a", 0⟩, ⟨"§ 92 a, stk. 2", "A20250125429", "19 a", 1⟩, ⟨"§ 151, stk. 1", "A20250125429", "11 a", 0⟩, ⟨"§ 151, stk. 1", "A20250125429", "11", 2⟩]
def expectedExtFaults_A20250125429_0 : List ParaFault := [⟨"§ 92 a, stk. 1", "A20250125429 § 130", "missing_para"⟩]
theorem ext_verified_A20250125429_0 : checkExtParaRefsTo DkLaw.D.A20250125429.law extRefs_A20250125429_0 = expectedExtFaults_A20250125429_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 63 d, stk. 4", "A20250129429", "152", 0⟩, ⟨"§ 63 d, stk. 4", "A20250129429", "152 c", 0⟩, ⟨"§ 63 d, stk. 4", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 30, stk. 6", "A20250129829", "564", 0⟩, ⟨"§ 30, stk. 6", "A20250129829", "563", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 124, stk. 1", "A20260043229", "16 a", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 58 a, stk. 1", "A20260064129", "108", 0⟩, ⟨"§ 58 a, stk. 4", "A20260064129", "174", 3⟩, ⟨"§ 59, stk. 6", "A20260064129", "141", 0⟩, ⟨"§ 59, stk. 6", "A20260064129", "57 c", 1⟩, ⟨"§ 63, stk. 3", "A20260064129", "107", 0⟩, ⟨"§ 63, stk. 3", "A20260064129", "109", 0⟩, ⟨"§ 63, stk. 3", "A20260064129", "110", 0⟩, ⟨"§ 74, stk. 3", "A20260064129", "108", 0⟩, ⟨"§ 115, stk. 4", "A20260064129", "108", 0⟩, ⟨"§ 143 i", "A20260064129", "140", 0⟩, ⟨"§ 161, stk. 2", "A20260064129", "5", 1⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 59, stk. 6", "A20260064129 § 57 c", "missing_para"⟩, ⟨"§ 143 i", "A20260064129 § 140", "repealed_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 178 a, stk. 1", "A20260068029", "11 a", 1⟩, ⟨"§ 178 a, stk. 1", "A20260068029", "11 a", 2⟩, ⟨"§ 178 a, stk. 1", "A20260068029", "11 a", 4⟩, ⟨"§ 178 a, stk. 1", "A20260068029", "11 a", 5⟩, ⟨"§ 178 a, stk. 1", "A20260068029", "11 a", 6⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 59, stk. 7", "A20260079329", "16", 2⟩, ⟨"§ 59, stk. 7", "A20260079329", "16", 1⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 161, stk. 2", "A20260089629", "74", 2⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

def extRefs_A20260097529_0 : List ExtParaRef := [⟨"§ 175, stk. 5", "A20260097529", "1", 1⟩]
def expectedExtFaults_A20260097529_0 : List ParaFault := []
theorem ext_verified_A20260097529_0 : checkExtParaRefsTo DkLaw.D.A20260097529.law extRefs_A20260097529_0 = expectedExtFaults_A20260097529_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 59, stk. 6", "A20260098229", "78", 2⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.A20260020729
