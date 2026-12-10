import DkLaw.Basic
import DkLaw.D.B20220111405
import DkLaw.D.B20240078705

namespace DkLaw.C.B20090117205
open DkLaw

def extRefs_B20220111405_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "B20220111405", "11", 0⟩, ⟨"§ 11, stk. 2", "B20220111405", "12", 1⟩, ⟨"§ 11, stk. 2", "B20220111405", "12", 2⟩]
def expectedExtFaults_B20220111405_0 : List ParaFault := []
theorem ext_verified_B20220111405_0 : checkExtParaRefsTo DkLaw.D.B20220111405.law extRefs_B20220111405_0 = expectedExtFaults_B20220111405_0 := by decide +kernel

def extRefs_B20240078705_0 : List ExtParaRef := [⟨"§ 9", "B20240078705", "27", 0⟩, ⟨"§ 9", "B20240078705", "36", 0⟩]
def expectedExtFaults_B20240078705_0 : List ParaFault := []
theorem ext_verified_B20240078705_0 : checkExtParaRefsTo DkLaw.D.B20240078705.law extRefs_B20240078705_0 = expectedExtFaults_B20240078705_0 := by decide +kernel

end DkLaw.C.B20090117205
