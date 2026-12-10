import DkLaw.Basic
import DkLaw.D.A20250154129
import DkLaw.D.A20260043229

namespace DkLaw.C.B20150081205
open DkLaw

def extRefs_A20250154129_0 : List ExtParaRef := [⟨"§ 4", "A20250154129", "5", 0⟩]
def expectedExtFaults_A20250154129_0 : List ParaFault := []
theorem ext_verified_A20250154129_0 : checkExtParaRefsTo DkLaw.D.A20250154129.law extRefs_A20250154129_0 = expectedExtFaults_A20250154129_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260043229", "16 a", 1⟩, ⟨"§ 1, stk. 1", "A20260043229", "152 g", 0⟩, ⟨"§ 1, stk. 2", "A20260043229", "16 a", 1⟩, ⟨"§ 1, stk. 3", "A20260043229", "224", 3⟩, ⟨"§ 2", "A20260043229", "152 a", 1⟩, ⟨"§ 4", "A20260043229", "152 e", 0⟩, ⟨"§ 4", "A20260043229", "152 a", 1⟩, ⟨"§ 4", "A20260043229", "152 e", 2⟩, ⟨"§ 5, stk. 1", "A20260043229", "152 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260043229", "152 h", 1⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20150081205
