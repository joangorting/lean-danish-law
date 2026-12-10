import DkLaw.Basic
import DkLaw.D.A19530016930
import DkLaw.D.A20260080529

namespace DkLaw.C.A20230116729
open DkLaw

def extRefs_A19530016930_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A19530016930", "30", 0⟩, ⟨"§ 5, stk. 1", "A19530016930", "33", 0⟩, ⟨"§ 70", "A19530016930", "29", 2⟩, ⟨"§ 70", "A19530016930", "88", 0⟩, ⟨"§ 70", "A19530016930", "20", 2⟩, ⟨"§ 70", "A19530016930", "42", 0⟩]
def expectedExtFaults_A19530016930_0 : List ParaFault := []
theorem ext_verified_A19530016930_0 : checkExtParaRefsTo DkLaw.D.A19530016930.law extRefs_A19530016930_0 = expectedExtFaults_A19530016930_0 := by decide +kernel

def extRefs_A20260080529_0 : List ExtParaRef := [⟨"§ 44, stk. 2", "A20260080529", "60", 0⟩, ⟨"§ 76, stk. 3", "A20260080529", "100", 0⟩]
def expectedExtFaults_A20260080529_0 : List ParaFault := []
theorem ext_verified_A20260080529_0 : checkExtParaRefsTo DkLaw.D.A20260080529.law extRefs_A20260080529_0 = expectedExtFaults_A20260080529_0 := by decide +kernel

end DkLaw.C.A20230116729
