import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20250100129

namespace DkLaw.C.B20230090005
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 8, stk. 1", "A20210112229", "7", 0⟩, ⟨"§ 16, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 16, stk. 1", "A20210112229", "7", 0⟩, ⟨"§ 34", "A20210112229", "5", 0⟩, ⟨"§ 34", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20250100129_0 : List ExtParaRef := [⟨"§ 31", "A20250100129", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20250100129", "24 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250100129", "25 b", 1⟩, ⟨"Indledning (hjemmel)", "A20250100129", "25 b", 2⟩, ⟨"Indledning (hjemmel)", "A20250100129", "27", 3⟩]
def expectedExtFaults_A20250100129_0 : List ParaFault := []
theorem ext_verified_A20250100129_0 : checkExtParaRefsTo DkLaw.D.A20250100129.law extRefs_A20250100129_0 = expectedExtFaults_A20250100129_0 := by decide +kernel

end DkLaw.C.B20230090005
