import DkLaw.Basic
import DkLaw.D.A20130026930
import DkLaw.D.A20190079129
import DkLaw.D.A20210128429
import DkLaw.D.A20240039129
import DkLaw.D.A20240090729
import DkLaw.D.A20250105429
import DkLaw.D.A20250129429
import DkLaw.D.A20250150029
import DkLaw.D.A20260037929
import DkLaw.D.A20260079329
import DkLaw.D.A20260102429

namespace DkLaw.C.A20230039529
open DkLaw

def extRefs_A20130026930_0 : List ExtParaRef := [⟨"§ 46 i, stk. 2", "A20130026930", "46 a", 1⟩, ⟨"§ 46 i, stk. 2", "A20130026930", "46 d", 3⟩, ⟨"§ 46 i, stk. 2", "A20130026930", "46 f", 3⟩, ⟨"§ 46 i, stk. 2", "A20130026930", "46 f", 4⟩]
def expectedExtFaults_A20130026930_0 : List ParaFault := [⟨"§ 46 i, stk. 2", "A20130026930 § 46 a", "missing_para"⟩, ⟨"§ 46 i, stk. 2", "A20130026930 § 46 d", "missing_para"⟩, ⟨"§ 46 i, stk. 2", "A20130026930 § 46 f", "missing_para"⟩, ⟨"§ 46 i, stk. 2", "A20130026930 § 46 f", "missing_para"⟩]
theorem ext_verified_A20130026930_0 : checkExtParaRefsTo DkLaw.D.A20130026930.law extRefs_A20130026930_0 = expectedExtFaults_A20130026930_0 := by decide +kernel

def extRefs_A20190079129_0 : List ExtParaRef := [⟨"§ 23, stk. 3", "A20190079129", "4 a", 0⟩]
def expectedExtFaults_A20190079129_0 : List ParaFault := []
theorem ext_verified_A20190079129_0 : checkExtParaRefsTo DkLaw.D.A20190079129.law extRefs_A20190079129_0 = expectedExtFaults_A20190079129_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 23, stk. 2", "A20210128429", "8 a", 2⟩, ⟨"§ 26, stk. 1", "A20210128429", "7", 0⟩, ⟨"§ 26, stk. 1", "A20210128429", "8 a", 2⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20240039129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240039129", "4 b", 0⟩, ⟨"§ 1, stk. 2", "A20240039129", "5", 0⟩, ⟨"§ 46 b, stk. 3", "A20240039129", "3", 7⟩]
def expectedExtFaults_A20240039129_0 : List ParaFault := [⟨"§ 46 b, stk. 3", "A20240039129 § 3, stk. 7", "stk_out_of_range"⟩]
theorem ext_verified_A20240039129_0 : checkExtParaRefsTo DkLaw.D.A20240039129.law extRefs_A20240039129_0 = expectedExtFaults_A20240039129_0 := by decide +kernel

def extRefs_A20240090729_0 : List ExtParaRef := [⟨"§ 23, stk. 3", "A20240090729", "17 a", 0⟩, ⟨"§ 26, stk. 1", "A20240090729", "17 a", 0⟩]
def expectedExtFaults_A20240090729_0 : List ParaFault := []
theorem ext_verified_A20240090729_0 : checkExtParaRefsTo DkLaw.D.A20240090729.law extRefs_A20240090729_0 = expectedExtFaults_A20240090729_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 39, stk. 1", "A20250105429", "7", 0⟩, ⟨"§ 40", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 2 f", "A20250129429", "101 a", 1⟩, ⟨"§ 2 f", "A20250129429", "114 c", 3⟩, ⟨"§ 2 f", "A20250129429", "114 d", 0⟩, ⟨"§ 2 f", "A20250129429", "114 e", 0⟩, ⟨"§ 2 f", "A20250129429", "114 g", 0⟩, ⟨"§ 2 f", "A20250129429", "114 j", 1⟩, ⟨"§ 39, stk. 8", "A20250129429", "101 a", 1⟩, ⟨"§ 39, stk. 8", "A20250129429", "114 c", 3⟩, ⟨"§ 39, stk. 8", "A20250129429", "114 d", 0⟩, ⟨"§ 39, stk. 8", "A20250129429", "114 e", 0⟩, ⟨"§ 39, stk. 8", "A20250129429", "114 g", 0⟩, ⟨"§ 39, stk. 8", "A20250129429", "114 j", 1⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 23, stk. 3", "A20250150029", "8 m", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260037929_0 : List ExtParaRef := [⟨"§ 23, stk. 3", "A20260037929", "9", 0⟩]
def expectedExtFaults_A20260037929_0 : List ParaFault := []
theorem ext_verified_A20260037929_0 : checkExtParaRefsTo DkLaw.D.A20260037929.law extRefs_A20260037929_0 = expectedExtFaults_A20260037929_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 7, stk. 4", "A20260079329", "23", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"§ 7, stk. 4", "A20260079329 § 23", "repealed_para"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260102429_0 : List ExtParaRef := [⟨"§ 2 e, stk. 1", "A20260102429", "2", 1⟩, ⟨"§ 2 e, stk. 2", "A20260102429", "2", 1⟩, ⟨"§ 2 f", "A20260102429", "2 b", 1⟩, ⟨"§ 39, stk. 8", "A20260102429", "2", 1⟩, ⟨"§ 39, stk. 8", "A20260102429", "2 b", 1⟩]
def expectedExtFaults_A20260102429_0 : List ParaFault := []
theorem ext_verified_A20260102429_0 : checkExtParaRefsTo DkLaw.D.A20260102429.law extRefs_A20260102429_0 = expectedExtFaults_A20260102429_0 := by decide +kernel

end DkLaw.C.A20230039529
