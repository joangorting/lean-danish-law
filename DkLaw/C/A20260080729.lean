import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20240046029
import DkLaw.D.A20240124329
import DkLaw.D.A20250001729
import DkLaw.D.A20250105429
import DkLaw.D.A20250105929
import DkLaw.D.A20250129429
import DkLaw.D.A20260068029
import DkLaw.D.A20260080829
import DkLaw.D.A20260097529
import DkLaw.D.A20260097629
import DkLaw.D.A20260102429

namespace DkLaw.C.A20260080729
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 4 a, stk. 1", "A20240028029", "126", 0⟩, ⟨"§ 17, stk. 9", "A20240028029", "126", 0⟩, ⟨"§ 17, stk. 9", "A20240028029", "136", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 18, stk. 2", "A20240046029", "85", 0⟩, ⟨"§ 18, stk. 2", "A20240046029", "86", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20240124329", "2", 0⟩, ⟨"§ 18, stk. 3", "A20240124329", "10 a", 0⟩, ⟨"§ 18, stk. 3", "A20240124329", "12 a", 0⟩, ⟨"§ 18, stk. 3", "A20240124329", "29", 0⟩, ⟨"§ 18, stk. 4", "A20240124329", "2", 0⟩, ⟨"§ 18, stk. 7", "A20240124329", "15 a", 0⟩, ⟨"§ 18, stk. 8", "A20240124329", "15 a", 0⟩, ⟨"§ 32, stk. 1", "A20240124329", "49 b", 2⟩, ⟨"§ 32, stk. 1", "A20240124329", "49 b", 3⟩, ⟨"§ 32, stk. 1", "A20240124329", "49 b", 4⟩, ⟨"§ 32, stk. 1", "A20240124329", "49 b", 5⟩, ⟨"§ 32, stk. 1", "A20240124329", "49 b", 6⟩, ⟨"§ 32, stk. 1", "A20240124329", "49 b", 7⟩, ⟨"§ 32, stk. 1", "A20240124329", "49 b", 8⟩, ⟨"§ 32, stk. 1", "A20240124329", "49 b", 9⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20250001729_0 : List ExtParaRef := [⟨"§ 18, stk. 3", "A20250001729", "2 a", 0⟩]
def expectedExtFaults_A20250001729_0 : List ParaFault := []
theorem ext_verified_A20250001729_0 : checkExtParaRefsTo DkLaw.D.A20250001729.law extRefs_A20250001729_0 = expectedExtFaults_A20250001729_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 34 b, stk. 4", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250105929_0 : List ExtParaRef := [⟨"§ 18, stk. 2", "A20250105929", "9", 0⟩, ⟨"§ 18, stk. 2", "A20250105929", "11", 1⟩, ⟨"§ 18, stk. 2", "A20250105929", "59", 1⟩]
def expectedExtFaults_A20250105929_0 : List ParaFault := []
theorem ext_verified_A20250105929_0 : checkExtParaRefsTo DkLaw.D.A20250105929.law extRefs_A20250105929_0 = expectedExtFaults_A20250105929_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 22, stk. 5", "A20250129429", "101 a", 1⟩, ⟨"§ 22, stk. 5", "A20250129429", "114 c", 3⟩, ⟨"§ 22, stk. 5", "A20250129429", "114 d", 0⟩, ⟨"§ 22, stk. 5", "A20250129429", "114 e", 0⟩, ⟨"§ 22, stk. 5", "A20250129429", "114 g", 0⟩, ⟨"§ 22, stk. 5", "A20250129429", "114 j", 1⟩, ⟨"§ 22, stk. 6", "A20250129429", "101 a", 1⟩, ⟨"§ 22, stk. 6", "A20250129429", "114 c", 3⟩, ⟨"§ 22, stk. 6", "A20250129429", "114 d", 0⟩, ⟨"§ 22, stk. 6", "A20250129429", "114 e", 0⟩, ⟨"§ 22, stk. 6", "A20250129429", "114 g", 0⟩, ⟨"§ 22, stk. 6", "A20250129429", "114 j", 1⟩, ⟨"§ 22 a, stk. 1", "A20250129429", "101 a", 1⟩, ⟨"§ 22 a, stk. 1", "A20250129429", "114 c", 3⟩, ⟨"§ 22 a, stk. 1", "A20250129429", "114 d", 0⟩, ⟨"§ 22 a, stk. 1", "A20250129429", "114 e", 0⟩, ⟨"§ 22 a, stk. 1", "A20250129429", "114 g", 0⟩, ⟨"§ 22 a, stk. 1", "A20250129429", "114 j", 1⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "81 a", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "98", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "99", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "100", 1⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "101", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "102", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "104", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "108", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "109", 1⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "110", 1⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "110 a", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "110 b", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "110 c", 1⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "110 c", 2⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "110 c", 3⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "110 c", 4⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "110 c", 5⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "110 d", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "110 f", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "114 j", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "125 a", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "180", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "183", 1⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "183", 2⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "183 a", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "191", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "192 a", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "192 b", 1⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "192 b", 2⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "192 b", 3⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "210", 1⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "210", 3⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "216", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "218", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "219", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "220", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "222", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "224", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "226", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "227", 1⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "231", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "232", 1⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "235", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "235 a", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "237", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "241 a", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "244", 2⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "245", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "246", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "249", 2⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "252", 1⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "261", 2⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "262 a", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "262 b", 0⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "288", 2⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "289", 1⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "290", 2⟩, ⟨"§ 22 b, stk. 1", "A20250129429", "290 a", 2⟩, ⟨"§ 34 a, stk. 3", "A20250129429", "152", 0⟩, ⟨"§ 34 a, stk. 3", "A20250129429", "152 c", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := [⟨"§ 22 b, stk. 1", "A20250129429 § 241 a", "missing_para"⟩, ⟨"§ 22 b, stk. 1", "A20250129429 § 249, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 34 b, stk. 1", "A20260068029", "11 a", 0⟩, ⟨"§ 34 b, stk. 1", "A20260068029", "11 c", 0⟩, ⟨"§ 37, stk. 1", "A20260068029", "59 a", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 2 a, stk. 4", "A20260080829", "77", 6⟩, ⟨"§ 3 a, stk. 3", "A20260080829", "75", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260097529_0 : List ExtParaRef := [⟨"§ 27, stk. 1", "A20260097529", "4", 0⟩, ⟨"§ 38 a, stk. 2", "A20260097529", "27", 0⟩]
def expectedExtFaults_A20260097529_0 : List ParaFault := []
theorem ext_verified_A20260097529_0 : checkExtParaRefsTo DkLaw.D.A20260097529.law extRefs_A20260097529_0 = expectedExtFaults_A20260097529_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 11", "A20260097629", "2 b", 0⟩, ⟨"§ 12", "A20260097629", "15", 1⟩, ⟨"§ 12", "A20260097629", "2 b", 0⟩, ⟨"§ 14, stk. 2", "A20260097629", "17", 2⟩, ⟨"§ 14, stk. 2", "A20260097629", "17", 3⟩, ⟨"§ 14, stk. 2", "A20260097629", "17", 4⟩, ⟨"§ 14, stk. 2", "A20260097629", "17", 6⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

def extRefs_A20260102429_0 : List ExtParaRef := [⟨"§ 22, stk. 3", "A20260102429", "2", 1⟩, ⟨"§ 22, stk. 4", "A20260102429", "2", 1⟩, ⟨"§ 22, stk. 5", "A20260102429", "2 b", 1⟩, ⟨"§ 22, stk. 6", "A20260102429", "2", 1⟩, ⟨"§ 22, stk. 6", "A20260102429", "2 b", 1⟩, ⟨"§ 22 a, stk. 1", "A20260102429", "2 b", 1⟩, ⟨"§ 22 b, stk. 1", "A20260102429", "2 b", 1⟩]
def expectedExtFaults_A20260102429_0 : List ParaFault := []
theorem ext_verified_A20260102429_0 : checkExtParaRefsTo DkLaw.D.A20260102429.law extRefs_A20260102429_0 = expectedExtFaults_A20260102429_0 := by decide +kernel

end DkLaw.C.A20260080729
