import DkLaw.Basic
import DkLaw.D.A20250154129
import DkLaw.D.A20250154229
import DkLaw.D.A20260043229

namespace DkLaw.C.B20220080605
open DkLaw

def extRefs_A20250154129_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20250154129", "18 a", 3⟩, ⟨"§ 3, stk. 3", "A20250154129", "33 a", 5⟩, ⟨"§ 3, stk. 3", "A20250154129", "33 b", 5⟩]
def expectedExtFaults_A20250154129_0 : List ParaFault := []
theorem ext_verified_A20250154129_0 : checkExtParaRefsTo DkLaw.D.A20250154129.law extRefs_A20250154129_0 = expectedExtFaults_A20250154129_0 := by decide +kernel

def extRefs_A20250154229_0 : List ExtParaRef := [⟨"§ 1", "A20250154229", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250154229", "5", 3⟩, ⟨"Indledning (hjemmel)", "A20250154229", "14", 2⟩]
def expectedExtFaults_A20250154229_0 : List ParaFault := []
theorem ext_verified_A20250154229_0 : checkExtParaRefsTo DkLaw.D.A20250154229.law extRefs_A20250154229_0 = expectedExtFaults_A20250154229_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1", "A20260043229", "16 a", 1⟩, ⟨"§ 1", "A20260043229", "8", 1⟩, ⟨"§ 6, stk. 2", "A20260043229", "152 g", 13⟩, ⟨"Indledning (hjemmel)", "A20260043229", "152 h", 0⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20220080605
