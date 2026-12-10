import DkLaw.Basic
import DkLaw.D.A20090149930
import DkLaw.D.A20210068629
import DkLaw.D.A20240025429
import DkLaw.D.A20250099529
import DkLaw.D.A20250125429
import DkLaw.D.A20250129429
import DkLaw.D.A20260045329
import DkLaw.D.A20260068029
import DkLaw.D.A20260079329
import DkLaw.D.A20260094029
import DkLaw.D.A20260097029
import DkLaw.D.A20260102429

namespace DkLaw.C.A20260097529
open DkLaw

def extRefs_A20090149930_0 : List ExtParaRef := [⟨"§ 1 a", "A20090149930", "1", 2⟩]
def expectedExtFaults_A20090149930_0 : List ParaFault := []
theorem ext_verified_A20090149930_0 : checkExtParaRefsTo DkLaw.D.A20090149930.law extRefs_A20090149930_0 = expectedExtFaults_A20090149930_0 := by decide +kernel

def extRefs_A20210068629_0 : List ExtParaRef := [⟨"§ 13, stk. 7", "A20210068629", "5", 1⟩]
def expectedExtFaults_A20210068629_0 : List ParaFault := []
theorem ext_verified_A20210068629_0 : checkExtParaRefsTo DkLaw.D.A20210068629.law extRefs_A20210068629_0 = expectedExtFaults_A20210068629_0 := by decide +kernel

def extRefs_A20240025429_0 : List ExtParaRef := [⟨"§ 12 a, stk. 2", "A20240025429", "54", 0⟩]
def expectedExtFaults_A20240025429_0 : List ParaFault := []
theorem ext_verified_A20240025429_0 : checkExtParaRefsTo DkLaw.D.A20240025429.law extRefs_A20240025429_0 = expectedExtFaults_A20240025429_0 := by decide +kernel

def extRefs_A20250099529_0 : List ExtParaRef := [⟨"§ 1 a", "A20250099529", "39 a", 0⟩]
def expectedExtFaults_A20250099529_0 : List ParaFault := []
theorem ext_verified_A20250099529_0 : checkExtParaRefsTo DkLaw.D.A20250099529.law extRefs_A20250099529_0 = expectedExtFaults_A20250099529_0 := by decide +kernel

def extRefs_A20250125429_0 : List ExtParaRef := [⟨"§ 1 a", "A20250125429", "99 a", 0⟩]
def expectedExtFaults_A20250125429_0 : List ParaFault := []
theorem ext_verified_A20250125429_0 : checkExtParaRefsTo DkLaw.D.A20250125429.law extRefs_A20250125429_0 = expectedExtFaults_A20250125429_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 12 i, stk. 1", "A20250129429", "81 a", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "98", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "99", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "100", 1⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "101", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "102", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "104", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "108", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "109", 1⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "110", 1⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "110 a", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "110 b", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "110 c", 1⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "110 c", 2⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "110 c", 3⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "110 c", 4⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "110 c", 5⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "110 d", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "110 f", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "114 j", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "125 a", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "180", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "183", 1⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "183", 2⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "183 a", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "191", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "192 a", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "192 b", 1⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "192 b", 2⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "192 b", 3⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "210", 1⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "210", 3⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "216", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "218", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "219", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "220", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "222", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "224", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "226", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "227", 1⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "231", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "232", 1⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "235", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "235 a", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "237", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "241 a", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "244", 2⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "245", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "246", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "249", 2⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "252", 1⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "261", 2⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "262 a", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "262 b", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "288", 2⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "289", 1⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "290", 2⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "290 a", 2⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "101 a", 1⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "114 c", 3⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "114 d", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "114 e", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "114 g", 0⟩, ⟨"§ 12 i, stk. 1", "A20250129429", "114 j", 1⟩, ⟨"§ 12 i, stk. 4", "A20250129429", "101 a", 1⟩, ⟨"§ 12 i, stk. 4", "A20250129429", "114 c", 3⟩, ⟨"§ 12 i, stk. 4", "A20250129429", "114 d", 0⟩, ⟨"§ 12 i, stk. 4", "A20250129429", "114 e", 0⟩, ⟨"§ 12 i, stk. 4", "A20250129429", "114 g", 0⟩, ⟨"§ 12 i, stk. 4", "A20250129429", "114 j", 1⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := [⟨"§ 12 i, stk. 1", "A20250129429 § 241 a", "missing_para"⟩, ⟨"§ 12 i, stk. 1", "A20250129429 § 249, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 12 a, stk. 1", "A20260045329", "50", 5⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260068029", "5", 0⟩, ⟨"§ 12 i, stk. 8", "A20260068029", "12 f", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 12 i, stk. 2", "A20260079329", "11", 3⟩, ⟨"§ 12 i, stk. 2", "A20260079329", "11", 4⟩, ⟨"§ 12 i, stk. 2", "A20260079329", "11", 5⟩, ⟨"§ 12 i, stk. 2", "A20260079329", "11", 6⟩, ⟨"§ 12 i, stk. 2", "A20260079329", "11", 7⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260094029_0 : List ExtParaRef := [⟨"§ 31", "A20260094029", "9", 0⟩]
def expectedExtFaults_A20260094029_0 : List ParaFault := []
theorem ext_verified_A20260094029_0 : checkExtParaRefsTo DkLaw.D.A20260094029.law extRefs_A20260094029_0 = expectedExtFaults_A20260094029_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 12 k, stk. 3", "A20260097029", "26 h", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_A20260102429_0 : List ExtParaRef := [⟨"§ 12 i, stk. 1", "A20260102429", "2 b", 1⟩, ⟨"§ 12 i, stk. 4", "A20260102429", "2 b", 1⟩]
def expectedExtFaults_A20260102429_0 : List ParaFault := []
theorem ext_verified_A20260102429_0 : checkExtParaRefsTo DkLaw.D.A20260102429.law extRefs_A20260102429_0 = expectedExtFaults_A20260102429_0 := by decide +kernel

end DkLaw.C.A20260097529
