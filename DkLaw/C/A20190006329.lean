import DkLaw.Basic
import DkLaw.D.A20190077329
import DkLaw.D.A20210128429
import DkLaw.D.A20230039529
import DkLaw.D.A20250060329
import DkLaw.D.A20250129429
import DkLaw.D.A20260064129
import DkLaw.D.A20260066929
import DkLaw.D.A20260068029
import DkLaw.D.A20260079329
import DkLaw.D.A20260080829
import DkLaw.D.A20260095329
import DkLaw.D.A20260097029
import DkLaw.D.A20260102429

namespace DkLaw.C.A20190006329
open DkLaw

def extRefs_A20190077329_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20190077329", "18", 2⟩]
def expectedExtFaults_A20190077329_0 : List ParaFault := []
theorem ext_verified_A20190077329_0 : checkExtParaRefsTo DkLaw.D.A20190077329.law extRefs_A20190077329_0 = expectedExtFaults_A20190077329_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 10 c, stk. 8", "A20210128429", "7", 0⟩, ⟨"§ 10 c, stk. 8", "A20210128429", "8 a", 1⟩, ⟨"§ 10 c, stk. 8", "A20210128429", "8 a", 2⟩, ⟨"§ 10 e, stk. 3", "A20210128429", "7", 0⟩, ⟨"§ 10 e, stk. 3", "A20210128429", "8 a", 1⟩, ⟨"§ 10 e, stk. 3", "A20210128429", "8 a", 2⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20230039529_0 : List ExtParaRef := [⟨"§ 10 c, stk. 2", "A20230039529", "7", 4⟩, ⟨"§ 10 e, stk. 1", "A20230039529", "8", 1⟩, ⟨"§ 10 e, stk. 1", "A20230039529", "10 b", 1⟩, ⟨"§ 10 e, stk. 2", "A20230039529", "8", 1⟩, ⟨"§ 10 e, stk. 2", "A20230039529", "10 b", 2⟩]
def expectedExtFaults_A20230039529_0 : List ParaFault := []
theorem ext_verified_A20230039529_0 : checkExtParaRefsTo DkLaw.D.A20230039529.law extRefs_A20230039529_0 = expectedExtFaults_A20230039529_0 := by decide +kernel

def extRefs_A20250060329_0 : List ExtParaRef := [⟨"§ 5, stk. 4", "A20250060329", "8", 0⟩]
def expectedExtFaults_A20250060329_0 : List ParaFault := []
theorem ext_verified_A20250060329_0 : checkExtParaRefsTo DkLaw.D.A20250060329.law extRefs_A20250060329_0 = expectedExtFaults_A20250060329_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 10 i, stk. 1", "A20250129429", "101 a", 1⟩, ⟨"§ 10 i, stk. 1", "A20250129429", "114 c", 3⟩, ⟨"§ 10 i, stk. 1", "A20250129429", "114 d", 0⟩, ⟨"§ 10 i, stk. 1", "A20250129429", "114 e", 0⟩, ⟨"§ 10 i, stk. 1", "A20250129429", "114 g", 0⟩, ⟨"§ 10 i, stk. 1", "A20250129429", "114 j", 1⟩, ⟨"§ 10 i, stk. 2", "A20250129429", "101 a", 1⟩, ⟨"§ 10 i, stk. 2", "A20250129429", "114 c", 3⟩, ⟨"§ 10 i, stk. 2", "A20250129429", "114 d", 0⟩, ⟨"§ 10 i, stk. 2", "A20250129429", "114 e", 0⟩, ⟨"§ 10 i, stk. 2", "A20250129429", "114 g", 0⟩, ⟨"§ 10 i, stk. 2", "A20250129429", "114 j", 1⟩, ⟨"§ 10 j, stk. 2", "A20250129429", "101 a", 1⟩, ⟨"§ 10 j, stk. 2", "A20250129429", "114 c", 3⟩, ⟨"§ 10 j, stk. 2", "A20250129429", "114 d", 0⟩, ⟨"§ 10 j, stk. 2", "A20250129429", "114 e", 0⟩, ⟨"§ 10 j, stk. 2", "A20250129429", "114 g", 0⟩, ⟨"§ 10 j, stk. 2", "A20250129429", "114 j", 1⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 8, stk. 5", "A20260064129", "78", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 8, stk. 5", "A20260064129 § 78", "missing_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260066929_0 : List ExtParaRef := [⟨"§ 10 b, stk. 1", "A20260066929", "30", 0⟩]
def expectedExtFaults_A20260066929_0 : List ParaFault := []
theorem ext_verified_A20260066929_0 : checkExtParaRefsTo DkLaw.D.A20260066929.law extRefs_A20260066929_0 = expectedExtFaults_A20260066929_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 22, stk. 2", "A20260068029", "64 a", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 10 d, stk. 2", "A20260079329", "23", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"§ 10 d, stk. 2", "A20260079329 § 23", "repealed_para"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 10 c, stk. 1", "A20260080829", "41", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260095329", "7", 0⟩, ⟨"§ 5, stk. 1", "A20260095329", "8", 0⟩, ⟨"§ 10 a, stk. 4", "A20260095329", "7", 0⟩, ⟨"§ 10 a, stk. 4", "A20260095329", "8", 0⟩, ⟨"§ 10 b, stk. 3", "A20260095329", "7", 0⟩, ⟨"§ 10 b, stk. 3", "A20260095329", "8", 0⟩, ⟨"§ 10 d, stk. 6", "A20260095329", "7", 0⟩, ⟨"§ 10 d, stk. 6", "A20260095329", "8", 0⟩, ⟨"§ 12, stk. 2", "A20260095329", "7", 0⟩, ⟨"§ 12, stk. 2", "A20260095329", "8", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260097029", "46", 0⟩, ⟨"§ 4, stk. 3", "A20260097029", "46", 0⟩, ⟨"§ 4, stk. 5", "A20260097029", "46", 0⟩, ⟨"§ 4, stk. 7", "A20260097029", "29", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_A20260102429_0 : List ExtParaRef := [⟨"§ 10 h, stk. 1", "A20260102429", "2", 1⟩, ⟨"§ 10 h, stk. 2", "A20260102429", "2", 1⟩, ⟨"§ 10 h, stk. 4", "A20260102429", "2", 1⟩, ⟨"§ 10 i, stk. 1", "A20260102429", "2 b", 1⟩, ⟨"§ 10 i, stk. 2", "A20260102429", "2 b", 1⟩, ⟨"§ 10 j, stk. 1", "A20260102429", "2", 1⟩, ⟨"§ 10 j, stk. 2", "A20260102429", "2 b", 1⟩, ⟨"§ 12 a, stk. 1", "A20260102429", "2", 1⟩, ⟨"§ 12 a, stk. 3", "A20260102429", "2", 1⟩, ⟨"§ 12 b", "A20260102429", "2", 1⟩]
def expectedExtFaults_A20260102429_0 : List ParaFault := []
theorem ext_verified_A20260102429_0 : checkExtParaRefsTo DkLaw.D.A20260102429.law extRefs_A20260102429_0 = expectedExtFaults_A20260102429_0 := by decide +kernel

end DkLaw.C.A20190006329
