import DkLaw.Basic
import DkLaw.D.A20020071029
import DkLaw.D.A20040028130
import DkLaw.D.A20050030330
import DkLaw.D.A20180114329
import DkLaw.D.A20210112229
import DkLaw.D.A20240116229
import DkLaw.D.A20250000529
import DkLaw.D.A20250005230
import DkLaw.D.A20250020629
import DkLaw.D.A20250129829
import DkLaw.D.A20260040229
import DkLaw.D.A20260043229
import DkLaw.D.A20260046429
import DkLaw.D.A20260063929

namespace DkLaw.C.A20250033129
open DkLaw

def extRefs_A20020071029_0 : List ExtParaRef := [⟨"§ 279 a", "A20020071029", "5", 0⟩, ⟨"§ 299 a", "A20020071029", "5", 0⟩]
def expectedExtFaults_A20020071029_0 : List ParaFault := []
theorem ext_verified_A20020071029_0 : checkExtParaRefsTo DkLaw.D.A20020071029.law extRefs_A20020071029_0 = expectedExtFaults_A20020071029_0 := by decide +kernel

def extRefs_A20040028130_0 : List ExtParaRef := [⟨"§ 313, stk. 1", "A20040028130", "15", 4⟩, ⟨"§ 313, stk. 1", "A20040028130", "15", 5⟩, ⟨"§ 313, stk. 1", "A20040028130", "33", 2⟩, ⟨"§ 313, stk. 1", "A20040028130", "34", 0⟩, ⟨"§ 313, stk. 1", "A20040028130", "36", 0⟩, ⟨"§ 313, stk. 1", "A20040028130", "40", 0⟩, ⟨"§ 313, stk. 2", "A20040028130", "15", 4⟩, ⟨"§ 313, stk. 2", "A20040028130", "15", 5⟩, ⟨"§ 313, stk. 2", "A20040028130", "33", 2⟩, ⟨"§ 313, stk. 2", "A20040028130", "34", 0⟩, ⟨"§ 313, stk. 2", "A20040028130", "36", 0⟩, ⟨"§ 313, stk. 2", "A20040028130", "40", 0⟩, ⟨"§ 314", "A20040028130", "15", 4⟩, ⟨"§ 314", "A20040028130", "15", 5⟩, ⟨"§ 314", "A20040028130", "33", 2⟩, ⟨"§ 314", "A20040028130", "34", 0⟩, ⟨"§ 314", "A20040028130", "36", 0⟩, ⟨"§ 314", "A20040028130", "40", 0⟩, ⟨"§ 314", "A20040028130", "313", 1⟩, ⟨"§ 316", "A20040028130", "17", 0⟩, ⟨"§ 316", "A20040028130", "12", 0⟩, ⟨"§ 318, stk. 4", "A20040028130", "15", 4⟩, ⟨"§ 318, stk. 4", "A20040028130", "15", 5⟩, ⟨"§ 318, stk. 4", "A20040028130", "33", 2⟩, ⟨"§ 318, stk. 4", "A20040028130", "34", 0⟩, ⟨"§ 318, stk. 4", "A20040028130", "36", 0⟩, ⟨"§ 318, stk. 4", "A20040028130", "40", 0⟩, ⟨"§ 318 q, stk. 4", "A20040028130", "33", 2⟩, ⟨"§ 318 q, stk. 4", "A20040028130", "34", 0⟩, ⟨"§ 318 q, stk. 4", "A20040028130", "36", 0⟩, ⟨"§ 318 q, stk. 4", "A20040028130", "40", 0⟩, ⟨"§ 318 q, stk. 5", "A20040028130", "15", 4⟩, ⟨"§ 318 q, stk. 5", "A20040028130", "15", 5⟩, ⟨"§ 368, stk. 1", "A20040028130", "312", 0⟩, ⟨"§ 368, stk. 1", "A20040028130", "313", 0⟩, ⟨"§ 368, stk. 1", "A20040028130", "318", 0⟩, ⟨"§ 368, stk. 1", "A20040028130", "318 q", 0⟩, ⟨"§ 368, stk. 1", "A20040028130", "3", 0⟩, ⟨"§ 368, stk. 1", "A20040028130", "36", 4⟩, ⟨"§ 368, stk. 1", "A20040028130", "37", 0⟩, ⟨"§ 368, stk. 1", "A20040028130", "38", 0⟩, ⟨"§ 368, stk. 1", "A20040028130", "39", 0⟩, ⟨"§ 368, stk. 1", "A20040028130", "318", 2⟩, ⟨"§ 368, stk. 1", "A20040028130", "318 q", 2⟩, ⟨"§ 368, stk. 1", "A20040028130", "44", 0⟩, ⟨"§ 368, stk. 2", "A20040028130", "312", 0⟩, ⟨"§ 368, stk. 2", "A20040028130", "318", 0⟩, ⟨"§ 368, stk. 2", "A20040028130", "318 q", 0⟩, ⟨"§ 368, stk. 2", "A20040028130", "41", 1⟩]
def expectedExtFaults_A20040028130_0 : List ParaFault := [⟨"§ 314", "A20040028130 § 313", "missing_para"⟩, ⟨"§ 368, stk. 1", "A20040028130 § 312", "missing_para"⟩, ⟨"§ 368, stk. 1", "A20040028130 § 313", "missing_para"⟩, ⟨"§ 368, stk. 1", "A20040028130 § 318", "missing_para"⟩, ⟨"§ 368, stk. 1", "A20040028130 § 318 q", "missing_para"⟩, ⟨"§ 368, stk. 1", "A20040028130 § 318", "missing_para"⟩, ⟨"§ 368, stk. 1", "A20040028130 § 318 q", "missing_para"⟩, ⟨"§ 368, stk. 2", "A20040028130 § 312", "missing_para"⟩, ⟨"§ 368, stk. 2", "A20040028130 § 318", "missing_para"⟩, ⟨"§ 368, stk. 2", "A20040028130 § 318 q", "missing_para"⟩]
theorem ext_verified_A20040028130_0 : checkExtParaRefsTo DkLaw.D.A20040028130.law extRefs_A20040028130_0 = expectedExtFaults_A20040028130_0 := by decide +kernel

def extRefs_A20050030330_0 : List ExtParaRef := [⟨"§ 279 a", "A20050030330", "4", 3⟩, ⟨"§ 299 a", "A20050030330", "4", 3⟩, ⟨"§ 318 h", "A20050030330", "4", 3⟩]
def expectedExtFaults_A20050030330_0 : List ParaFault := []
theorem ext_verified_A20050030330_0 : checkExtParaRefsTo DkLaw.D.A20050030330.law extRefs_A20050030330_0 = expectedExtFaults_A20050030330_0 := by decide +kernel

def extRefs_A20180114329_0 : List ExtParaRef := [⟨"§ 279 a", "A20180114329", "21", 3⟩, ⟨"§ 299 a", "A20180114329", "21", 3⟩, ⟨"§ 318 h", "A20180114329", "21", 3⟩]
def expectedExtFaults_A20180114329_0 : List ParaFault := []
theorem ext_verified_A20180114329_0 : checkExtParaRefsTo DkLaw.D.A20180114329.law extRefs_A20180114329_0 = expectedExtFaults_A20180114329_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 24, stk. 3", "A20210112229", "5", 0⟩, ⟨"§ 24, stk. 3", "A20210112229", "7", 0⟩, ⟨"§ 112, stk. 2", "A20210112229", "5", 0⟩, ⟨"§ 112, stk. 2", "A20210112229", "7", 0⟩, ⟨"§ 346, stk. 2", "A20210112229", "5", 0⟩, ⟨"§ 346, stk. 2", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"§ 8", "A20240116229", "4", 0⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := []
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

def extRefs_A20250000529_0 : List ExtParaRef := [⟨"§ 139 c, stk. 6", "A20250000529", "11", 1⟩]
def expectedExtFaults_A20250000529_0 : List ParaFault := []
theorem ext_verified_A20250000529_0 : checkExtParaRefsTo DkLaw.D.A20250000529.law extRefs_A20250000529_0 = expectedExtFaults_A20250000529_0 := by decide +kernel

def extRefs_A20250005230_0 : List ExtParaRef := [⟨"§ 149 a, stk. 2", "A20250005230", "33", 0⟩]
def expectedExtFaults_A20250005230_0 : List ParaFault := []
theorem ext_verified_A20250005230_0 : checkExtParaRefsTo DkLaw.D.A20250005230.law extRefs_A20250005230_0 = expectedExtFaults_A20250005230_0 := by decide +kernel

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 37, stk. 2", "A20250020629", "24", 0⟩, ⟨"§ 144 a", "A20250020629", "1 a", 0⟩, ⟨"§ 146, stk. 4", "A20250020629", "1 a", 0⟩, ⟨"§ 146, stk. 4", "A20250020629", "144", 0⟩, ⟨"§ 146, stk. 4", "A20250020629", "32", 0⟩, ⟨"§ 150, stk. 3", "A20250020629", "24", 0⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := [⟨"§ 146, stk. 4", "A20250020629 § 144", "missing_para"⟩]
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 229, stk. 5", "A20250129829", "192", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 118 a, stk. 1", "A20260040229", "99 a", 0⟩, ⟨"§ 118 a, stk. 2", "A20260040229", "99 a", 7⟩, ⟨"§ 139 b, stk. 5", "A20260040229", "7", 2⟩, ⟨"§ 139 c, stk. 2", "A20260040229", "7", 2⟩, ⟨"§ 139 c, stk. 2", "A20260040229", "7", 3⟩, ⟨"§ 139 c, stk. 2", "A20260040229", "7", 4⟩, ⟨"§ 165, stk. 1", "A20260040229", "35 a", 0⟩, ⟨"§ 165, stk. 1", "A20260040229", "35 b", 0⟩, ⟨"§ 220, stk. 3", "A20260040229", "88", 1⟩, ⟨"§ 350, stk. 1", "A20260040229", "143", 0⟩, ⟨"§ 350, stk. 1", "A20260040229", "144", 0⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 63", "A20260043229", "9", 1⟩, ⟨"§ 63", "A20260043229", "1", 3⟩, ⟨"§ 63", "A20260043229", "30", 0⟩, ⟨"§ 63", "A20260043229", "31", 0⟩, ⟨"§ 63", "A20260043229", "33", 0⟩, ⟨"§ 63", "A20260043229", "33 a", 0⟩, ⟨"§ 166, stk. 2", "A20260043229", "9", 1⟩, ⟨"§ 166, stk. 2", "A20260043229", "1", 3⟩, ⟨"§ 166, stk. 2", "A20260043229", "30", 0⟩, ⟨"§ 166, stk. 2", "A20260043229", "31", 0⟩, ⟨"§ 166, stk. 2", "A20260043229", "33", 0⟩, ⟨"§ 166, stk. 2", "A20260043229", "33 a", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 63", "A20260043229 § 9", "repealed_para"⟩, ⟨"§ 166, stk. 2", "A20260043229 § 9", "repealed_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046429_0 : List ExtParaRef := [⟨"§ 5", "A20260046429", "3", 0⟩, ⟨"§ 71, stk. 1", "A20260046429", "45", 0⟩]
def expectedExtFaults_A20260046429_0 : List ParaFault := []
theorem ext_verified_A20260046429_0 : checkExtParaRefsTo DkLaw.D.A20260046429.law extRefs_A20260046429_0 = expectedExtFaults_A20260046429_0 := by decide +kernel

def extRefs_A20260063929_0 : List ExtParaRef := [⟨"§ 5", "A20260063929", "2", 2⟩, ⟨"§ 325, stk. 1", "A20260063929", "3", 0⟩]
def expectedExtFaults_A20260063929_0 : List ParaFault := []
theorem ext_verified_A20260063929_0 : checkExtParaRefsTo DkLaw.D.A20260063929.law extRefs_A20260063929_0 = expectedExtFaults_A20260063929_0 := by decide +kernel

end DkLaw.C.A20250033129
