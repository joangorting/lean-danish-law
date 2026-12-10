import DkLaw.Basic
import DkLaw.D.A20200135329
import DkLaw.D.A20240164730
import DkLaw.D.A20260046529

namespace DkLaw.C.B20250148005
open DkLaw

def extRefs_A20200135329_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20200135329", "4", 0⟩]
def expectedExtFaults_A20200135329_0 : List ParaFault := []
theorem ext_verified_A20200135329_0 : checkExtParaRefsTo DkLaw.D.A20200135329.law extRefs_A20200135329_0 = expectedExtFaults_A20200135329_0 := by decide +kernel

def extRefs_A20240164730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240164730", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20240164730", "7", 3⟩]
def expectedExtFaults_A20240164730_0 : List ParaFault := []
theorem ext_verified_A20240164730_0 : checkExtParaRefsTo DkLaw.D.A20240164730.law extRefs_A20240164730_0 = expectedExtFaults_A20240164730_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 1", "A20260046529", "20", 8⟩, ⟨"§ 1", "A20260046529", "20", 9⟩, ⟨"§ 1", "A20260046529", "20 a", 1⟩, ⟨"§ 1", "A20260046529", "20 a", 2⟩, ⟨"§ 8", "A20260046529", "20 a", 1⟩, ⟨"§ 8", "A20260046529", "20 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260046529", "20", 11⟩, ⟨"Indledning (hjemmel)", "A20260046529", "20 a", 3⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

end DkLaw.C.B20250148005
