import DkLaw.Basic
import DkLaw.D.A20250109730
import DkLaw.D.A20260084229
import DkLaw.D.B20170084405

namespace DkLaw.C.B20260069105
open DkLaw

def extRefs_A20250109730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250109730", "2", 0⟩]
def expectedExtFaults_A20250109730_0 : List ParaFault := []
theorem ext_verified_A20250109730_0 : checkExtParaRefsTo DkLaw.D.A20250109730.law extRefs_A20250109730_0 = expectedExtFaults_A20250109730_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260084229", "42", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_B20170084405_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "B20170084405", "2", 0⟩, ⟨"§ 2, stk. 2", "B20170084405", "4", 0⟩, ⟨"§ 2, stk. 2", "B20170084405", "20", 2⟩]
def expectedExtFaults_B20170084405_0 : List ParaFault := []
theorem ext_verified_B20170084405_0 : checkExtParaRefsTo DkLaw.D.B20170084405.law extRefs_B20170084405_0 = expectedExtFaults_B20170084405_0 := by decide +kernel

end DkLaw.C.B20260069105
