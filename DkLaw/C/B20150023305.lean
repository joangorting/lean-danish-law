import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20250100129

namespace DkLaw.C.B20150023305
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20210112229", "5", 0⟩, ⟨"§ 3, stk. 4", "A20210112229", "7", 0⟩, ⟨"§ 6, stk. 3", "A20210112229", "5", 0⟩, ⟨"§ 6, stk. 3", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20250100129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250100129", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20250100129", "18", 2⟩, ⟨"Indledning (hjemmel)", "A20250100129", "27", 3⟩, ⟨"Indledning (hjemmel)", "A20250100129", "27", 2⟩]
def expectedExtFaults_A20250100129_0 : List ParaFault := []
theorem ext_verified_A20250100129_0 : checkExtParaRefsTo DkLaw.D.A20250100129.law extRefs_A20250100129_0 = expectedExtFaults_A20250100129_0 := by decide +kernel

end DkLaw.C.B20150023305
